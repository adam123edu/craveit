package se.edugrade.java25.recommendation.model;

import org.springframework.stereotype.Component;

import java.util.List;

@Component
public class RestaurantCatalog {

    private final List<RestaurantOption> restaurants = List.of(
            new RestaurantOption(1L, "Riche", "Stockholm", "Franskt / Svenskt",
                    "Köttbullar 315 kr, Steak tartare 215 kr, Biff Rydberg 545 kr, Toast Skagen 315 kr, Crème brûlée 130 kr"),
            new RestaurantOption(2L, "Kvarnen", "Stockholm", "Svenskt",
                    "Kvarnens köttbullar 275 kr, Pytt i panna 270 kr, Isterband 260 kr, Gubbröra 185 kr, Biff Rydberg 425 kr, Crème brûlée 125 kr"),
            new RestaurantOption(3L, "Ai Japansk Restaurang", "Uppsala", "Ramen, sushi, japanskt",
                    "Shoyu Ramen Kött 129 kr, Lax Teriyaki 149 kr, Yakiniku Don 149 kr, Bentolåda 189 kr, Sushi 30 bitar 289 kr, Kimchisallad 49 kr"),
            new RestaurantOption(4L, "Amazing Thai", "Uppsala", "Thailändskt, soppor",
                    "Grön Curry 199 kr, Gul Curry 199 kr, Gai Nam Daeng 189 kr, Chu Chi Gong 219 kr, Bed Pad Cha 229 kr")
    );

    public List<RestaurantOption> all() {
        return restaurants;
    }
}
