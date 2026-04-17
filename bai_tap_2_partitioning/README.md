# Bài tập 2: Database Partitioning (SQL Server & Spring Boot)

Thư mục này chứa môi trường để thực hành Database Partitioning với SQL Server.

## 1. Khởi động Database
Mở terminal tại thư mục `bai_tap_2_partitioning` và chạy lệnh:
```bash
docker-compose up -d
```

## 2. Nạp dữ liệu cấu trúc (init.sql)
Vì SQL Server không tự động chạy file trong entrypoint như MySQL, bạn cần nạp script bằng tay.
Sau khi container `mssql_partition_demo` chạy, mở terminal và chạy lệnh sau để thiết lập bảng:
```bash
docker exec -it mssql_partition_demo /opt/mssql-tools18/bin/sqlcmd -S localhost -U sa -P "YourStrongP@ssw0rd!" -C -i /scripts/init.sql
```

## 3. Kiến trúc Spring Boot (Hướng dẫn code đính kèm)
Để demo với Spring Boot, bạn có thể tạo một project Spring Boot cơ bản.
Logic điều hướng `Horizontal Partitioning` thực hiện trong Service:

```java
@Service
public class UserService {
    @Autowired
    private UserMaleRepository maleRepo;
    
    @Autowired
    private UserFemaleRepository femaleRepo;

    public void saveUser(UserDTO dto) {
        if ("MALE".equalsIgnoreCase(dto.getGender())) {
            UserMaleEntity male = new UserMaleEntity();
            // set logic...
            maleRepo.save(male); 
        } else if ("FEMALE".equalsIgnoreCase(dto.getGender())) {
            UserFemaleEntity female = new UserFemaleEntity();
            // set logic...
            femaleRepo.save(female);
        } else {
            throw new IllegalArgumentException("Invalid gender!");
        }
    }
}
```

Chúc bạn hoàn thành tốt bài tập 20 phút này!
