package com.BookingPage.model;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class Movies {
    private String moviename;
    private int price;
    private String category;
    private int rating;
    private int seats;
    private String image_url;
    private String trailer_url;
}
