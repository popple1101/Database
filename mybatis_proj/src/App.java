import mybatis.dao.MybatisBuyMapperDao;
import mybatis.dao.MybatisProductDao;
import mybatis.dao.MybatisReCustomerDao;
import mybatis.vo.CustomerVo;
import mybatis.vo.ProductVo;

public class App {
    public static void main(String[] args) throws Exception {
        MybatisReCustomerDao dao = new MybatisReCustomerDao();
        // int result = dao.insert(
        // new CustomerVo("hongGS4", "홍길순4", "hgs4@a.com", 24, null));
        // System.out.println("insert result : " + result);

        // System.out.println(dao.selectByPk("hongGS")); // 있는 PK 값
        // System.out.println(dao.selectByPk("hongGSS")); // 없는 PK 값

        MybatisProductDao pdao = new MybatisProductDao();
        // System.out.println("insert result : " + pdao.insert(
        //         new ProductVo("SOJU84", "S1", "소주84병", 168000)));
        // System.out.println("insert result : " + pdao.insert(
        //         new ProductVo("Beer84", null, "맥주84병", 168000)));
        // System.out.println(pdao.selectByPk("SOJU84")); // 있는 PK 값
        // System.out.println(pdao.selectByPk("SOJU85")); // 없는 PK 값
        // System.out.println(pdao.searchByKeyword("소주")); // pname으로 검색
        // System.out.println(pdao.delete("SOJU84")); // pcode
        // System.out.println(pdao.update(new ProductVo("SOJU84", "S12", "소주", 84000)));
    }
}
