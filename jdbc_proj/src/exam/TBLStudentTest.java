package exam;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import util.OracleConnection;

public class TBLStudentTest {

    public static void main(String[] args) {
        // updateAddress("2025100", "서울시 구로구 구로동");
        addStudent();
    }
    public static void addStudent() {
        String stuno = System.console().readLine("학번 >>> "); // not null
        String name = System.console().readLine("이름 >>> "); // not null
        String age = System.console().readLine("나이 >>> "); // null 허용
        String address = System.console().readLine("주소 >>> "); // null 허용

        if (stuno.length() == 0 || name.length() == 0) {
            System.out.println("필수 입력입니다.");
        } else {
            if (age.length() == 0) { // null 허용
                age = null;
            }
            if (address.length() == 0) // null 허용
                address = null;

            insert(stuno, name, age, address);
        }
    }

    private static void updateAddress(String stuno, String address) {
        String sql = "update tbl_student set address = ? where stuno = ?";
        try ( // try with resources : 자동 close
            Connection connection = OracleConnection.getConnection(); // db 연결
            PreparedStatement pstat = connection.prepareStatement(sql); // sql 준비
        ) {
            connection.setAutoCommit(false);
            pstat.setString(1, address);
            pstat.setString(2, stuno);
            pstat.executeUpdate();
        } catch (SQLException e) {
            System.out.println("SQL 예외 : " + e.getMessage());
        } // finally 없음. 자동 close 구문
    }

    private static void insert(String stuno, String name, String age, String address) {
        Connection conn = OracleConnection.getConnection();
        PreparedStatement pstat = null;
        String sql = "insert into tbl_student(stuno,name,age,address) values (?,?,?,?)";
        try {
            conn.setAutoCommit(false); // ✅ rollback 을 위한 설정. true면 sql문자이 실행되자마자 즉시 커밋됨. 되돌릴 수 없음.
            // ✅ 직접 commit 을 해야 테이블에 반영. '오라클'은 commit 은 자동, rollback 은 명령어로.
            pstat = conn.prepareStatement(sql);

            pstat.setString(1, stuno);
            pstat.setString(2, name);
            pstat.setString(3, age); // setInt(3,null) 불가. 오라클에서는 문자열을 number 타입으로 자동캐스팅
            pstat.setString(4, address);

            pstat.executeUpdate(); // 이 커넥션 방식은 commit 을 직접하지 않아도 close할 때 커밋을 수행합니다.
            int text = Integer.parseInt(name); // rollback 테스트할 NumberFormatException 예외 발생

            System.out.println("1개 행이 저장되었습니다.");
        } catch (SQLException | NumberFormatException e) {
            try {
                conn.rollback();
                System.out.println("롤백 했습니다.");
                System.out.println("insert 예외 : " + e.getMessage());
            } catch (SQLException el) {
            } // 오류 발생시 : insert 명령이 테이블에 반영안되도록 rollback 합니다.
        } finally {
            OracleConnection.close(conn); // close가 없으면 세션이 유지. commit 안됨.
            try {
                if (pstat != null)
                    pstat.close();
            } catch (SQLException e) {
            }
        }
    }
}
/*
열린 순서: Connection → PreparedStatement → ResultSet
닫는 순서: ResultSet → PreparedStatement → Connection
*/