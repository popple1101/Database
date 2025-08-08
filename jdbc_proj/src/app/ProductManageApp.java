package app;

import java.util.List;

import dao.TblProductDao;
import vo.ProductVo;

public class ProductManageApp {

    public static void main(String[] args) {
        System.out.println("========== 상품 관리 App ==========");
        boolean run = true;
        while (run) {
            System.out.println();
            System.out.println("""
                    선택 메뉴
                    1. 등록
                    2. 조회
                    3. 변경
                    4. 삭제
                    5. 검색
                    """);
            String menu = System.console().readLine("메뉴 선택 >>>> ");
            switch (menu) {
                case "1":
                    ProductVo vo = new ProductVo("LGLAPTop", "C1", "LG그램64GB", 125500);
                    TblProductDao dao = new TblProductDao();
                    int result = dao.insert(vo);
                    break;
                case "2":
                    String pcode = "JINRMn5";
                    dao = new TblProductDao();
                    vo = dao.selectByPk(pcode);
                    System.out.println("조회 결과 : " + vo);

                    break;
                case "3":
                    vo = new ProductVo("LGLAPTop", null, "LG그램32GB", 505500);
                    dao = new TblProductDao();
                    result = dao.update(vo);
                    break;

                case "4":
                    dao = new TblProductDao();
                    pcode = "LGLAPTop99";
                    result = dao.delete(pcode);
                    System.out.println("delete result : " + result);
                    break;

                case "5":
                    search();
                    break;

                default:
                    System.out.println("없는 메뉴 입니다.");
                    break;
            }
        }
    }

    private static void search() {
        System.out.println("\t :: 상품 검색 ::");
        String keyword = System.console().readLine("검색어 입력 >>> ");
        TblProductDao dao = new TblProductDao();
        List<ProductVo> list = dao.searchByKeyword(keyword);
        for (ProductVo vo : list) {
            System.out.println(String.format("%10s\t %2s\t %20s\t %8d",
                    vo.getPcode(),
                    vo.getCategory(),
                    vo.getPname(),
                    vo.getPrice()));
        }
    }
}
