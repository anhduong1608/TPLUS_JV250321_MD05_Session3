package model;

public class Student {
    private int id;
    private int age;
    private String name;
    private String address;

    private static int idCount = 1;



    public Student(int age, String name, String address) {
        this.id = idCount++;
        this.age = age;
        this.name = name;
        this.address = address;
    }

    public Student() {
        this.id = idCount++;
    }

    public int getAge() {
        return age;
    }

    public void setAge(int age) {
        this.age = age;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getAddress() {
        return address;
    }

    public void setAddress(String address) {
        this.address = address;
    }
}
