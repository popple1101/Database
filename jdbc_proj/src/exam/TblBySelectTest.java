package exam;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import util.OracleConnection;

public class TblBySelectTest {
    public static void main(String[] args) {
        selectByPK();
        // selectBuyCustomerId();
    }

    public static void selectByPK() {
        String temp = System.console().readLine("구매 번호 입력 >>> ");
        String sql = "SELECT * FROM tbl_buy WHERE buy_seq = ?"; // buy_seq 컬럼 조회하기
        Connection connection = OracleConnection.getConnection();
        try (
                PreparedStatement pstat = connection.prepareStatement(sql); // 자동 close
        ) {
            // 매개변수값 전달하기
            pstat.setString(1, temp);
            // 실행한 결과 행집합 ResultSet 타입으로 참조하기
            ResultSet rs = pstat.executeQuery();
            // 결과 행 있으면 가져오기(1회) - 컬럼값들 출력
            while (rs.next()) {
                System.out.println("**** 조회 결과 컬럼 값 출력 ****");
                System.out.println("고객 ID : " + rs.getString(2));
                System.out.println("상품 코드 : " + rs.getString(3));
                System.out.println("구매 수량 : " + rs.getInt(4));
                System.out.println("구매 날짜 : " + rs.getDate(5)); // 또는 rs.getTimestamp(5)
                System.out.println();
            }
        } catch (SQLException | NumberFormatException e) {
            System.out.println("selectByPk 예외 : " + e.getMessage());
        } finally {
            OracleConnection.close(connection);
        }
    }

    public static void selectBuyCustomerId() {
        String customerid = System.console().readLine("구매 내역 조회 고객ID 입력 >>> ");
        String sql = "SELECT * FROM tbl_buy WHERE customer_id = ?"; // customerid 컬럼 조회하기
        Connection connection = OracleConnection.getConnection();
        try (
                PreparedStatement pstat = connection.prepareStatement(sql); // 자동 close
        ) {
            // 매개변수값 전달하기
            pstat.setString(1, customerid);
            // 실행한 결과 행집합 ResultSet 타입으로 참조하기
            ResultSet rs = pstat.executeQuery();
            // 순차적으로 결과 행 가져오기(n 회) - 컬럼값들 출력
            System.out.println("조회 결과 유무? " + rs.next());
            while (rs.next()) {
                System.out.println("**** 조회 결과 컬럼 값 출력 ****");
                System.out.println("결과 : " + rs.getString(1) + '\t' + rs.getString(2) + '\t' + rs.getString(3) + '\t'
                        + rs.getInt(4) + '\t' + rs.getDate(5));
                System.out.println();
                rs.next();
            }
        } catch (SQLException | NumberFormatException e) {
            System.out.println("selectByPk 예외 : " + e.getMessage());
        } finally {
            OracleConnection.close(connection);
        }
    }
}
