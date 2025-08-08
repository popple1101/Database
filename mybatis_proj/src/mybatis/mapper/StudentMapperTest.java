package mybatis.mapper;

import mybatis.vo.StudentVo;

public class StudentMapperTest {
    public static void main(String[] args) {
        // StudentMapperDao dao = new StudentMapperDao();
        // System.out.println("insert result : " + dao.insert(new StudentVo("2024999", "윤", 24, "서울시")));

        StudentMapperDao dao = new StudentMapperDao();
        System.out.println("insert result : " + dao.insert(new StudentVo("2024990", "최구영", null, null)));

    }
}