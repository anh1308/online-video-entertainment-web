package com.fpoly.demoJava4.entities;

import java.util.ArrayList;
import java.util.List;

import jakarta.persistence.CascadeType;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.FetchType;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.OneToMany;
import jakarta.persistence.Table;
import jakarta.persistence.Transient;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@AllArgsConstructor
@NoArgsConstructor
@Data
@Entity
@Table(name = "users")
public class UserEntity {
    @Id // Primary key
    @Column(name = "id")
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;

    @Column(name = "email", length = 255, nullable = false, unique = true)
    private String email;

    @Column(name = "password_hash", length = 255, nullable = false)
    private String password;

    @Column(name = "full_name", nullable = true, columnDefinition = "nvarchar(255)")
    private String name;

    @Column(name = "avatar", length = 500, nullable = true)
    private String avatar;

    // New fields required by assignment
    @Transient
    private boolean active = true;

    @Transient
    private boolean admin = false;

    @Column(name = "role", nullable = false)
    private int role = 1; // 1=user,2=channel,3=admin

    @Column(name = "status", nullable = false)
    private int status = 1; // 1=active,0=locked
    @Column(name = "channel_request_status", nullable = true)
    private Integer channelRequestStatus = 0; // 0: None, 1: Pending, 2: Approved, 3: Rejected

    public boolean isActive() {
        return this.status == 1;
    }

    public boolean isAdmin() {
        return this.role == 3;
    }

    public Integer getChannelRequestStatus() {
        return channelRequestStatus == null ? 0 : channelRequestStatus;
    }

    // Relationships
    @OneToMany(mappedBy = "user", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<ChannelFollowEntity> following = new ArrayList<>(); // channels this user follows

    @OneToMany(mappedBy = "channel", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<ChannelFollowEntity> followers = new ArrayList<>(); // users following this user as a channel

    @OneToMany(mappedBy = "user", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<FavoriteEntity> favorites = new ArrayList<>();

    @OneToMany(mappedBy = "user", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<ShareEntity> shares = new ArrayList<>();

    @OneToMany(mappedBy = "user", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<CommentEntity> comments = new ArrayList<>();

    @OneToMany(mappedBy = "userEntity", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<VideoEntity> videos = new ArrayList<>();
}