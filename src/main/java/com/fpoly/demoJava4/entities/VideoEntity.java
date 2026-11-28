package com.fpoly.demoJava4.entities;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.Table;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@AllArgsConstructor
@NoArgsConstructor
@Data
@Entity
@Table(name = "video")
public class VideoEntity {
	@Id
	@Column(name = "id")
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	private int id;
	
	@Column(name = "title", nullable = false, columnDefinition = "NVARCHAR(255)")
	private String title;
	
	@Column(name = "description", nullable = false, columnDefinition = "NVARCHAR(MAX)")
	private String description;
	
	@Column(name = "video_url", nullable = false, length = 1000)
	private String videoURL;
	
	@Column(name = "thumbnail_url", nullable = false, length = 1000)
	private String thumbnailURL;
	
	@Column(name = "approval_status", nullable = false)
	    private int status;

    @Column(name = "poster", nullable = false, length = 255)
    private String poster = "";

    @Column(name = "views")
    private int views = 0;

    @Column(name = "active", nullable = false)
    private boolean active = true; // mặc định active

	@ManyToOne
	@JoinColumn(name = "channel_id")
	private UserEntity userEntity;
//	Chỉ đến khoá ngoại trong db
// 	Luôn đi cùng với joincolumn 
//	Giá trị bên trong joincolumn là tên cột khoá ngoại
//	Khi gặp khoá ngoại thì bắt buộc sử dụng 
	
	@ManyToOne
	@JoinColumn(name = "category_id")
	private CategoryEntity categoryEnitity;
}
