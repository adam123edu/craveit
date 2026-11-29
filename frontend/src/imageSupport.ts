import type { RestaurantCardData } from './types/restaurant'

// Example images from Unsplash.
const imageGroups = [
    { pattern: /carbonara|pasta|spaghetti|linguine|tagliatelle|penne|rigatoni|ravioli|lasagn|pappardelle|gnocchi|fettuccine|tartufo/, images: [
            '1693609930472-cf329a4d691b',
            '1600345968497-bb0c69de64f8',
            '1649263746184-1caa94023fe9',
            '1655349201068-df8ff56f8a40',
            '1588013273468-315fd88ea34c',
            '1611270629569-8b357cb88da9',
        ] },
    { pattern: /pizza|margherita|vesuvio|capricciosa|calzone|quattro formaggi|diavola/, images: [
            '1579751626657-72bc17010498',
            '1590947132387-155cc02f3212',
            '1573821663912-569905455b1c',
            '1716237389458-be18cf75fafe',
            '1513104890138-7c749659a591',
        ] },
    { pattern: /råbiff|tartare|tartar/, images: [
            '1623962470284-f6850cb9f528',
            '1770210627300-d4fa9b75dbb7',
            '1676664778856-b48a7d87d831',
            '1661331312661-150b7338aeef',
            '1676447580213-62c10ea1d7b3',
        ] },
    { pattern: /burgare|burger/, images: [
            '1757834787931-ddd70f3379a5',
            '1551782450-17144efb9c50',
            '1460306855393-0410f61241c7',
            '1561758033-d89a9ad46330',
        ] },
    { pattern: /ramen/, images: [
            '1779453873118-0321c47aa1fd',
            '1602273660127-a0000560a4c1',
        ] },
    { pattern: /sushi|nigiri|sashimi|maki/, images: [
            '1553621042-f6e147245754',
            '1579871494447-9811cf80d66c',
            '1617196034796-73dfa7b1fd56',
            '1512132411229-c30391241dd8',
            '1579584425555-c3ce17fd4351',
            '1611143669185-af224c5e3252',
        ] },
    { pattern: /taco|burrito|quesadilla|enchilada/, images: [
            '1599974579688-8dbdd335c77f',
            '1613514785940-daed07799d9b',
        ] },
    { pattern: /kebab|shawarma|gyros|falafel/, images: [
            '1530469912745-a215c6b256ea',
            '1638537125835-82acb38d3531',
            '1699728088614-7d1d4277414b',
        ] },
    { pattern: /sallad|salad/, images: [
            '1600335895229-6e75511892c8',
            '1505253716362-afaea1d3d1af',
        ] },
    { pattern: /pannkak|pancake|cr.pe/, images: [
            '1587314168485-3236d6710814',
            '1593424718424-cf4d83f3def1',
        ] },
    { pattern: /dessert|tiramisu|cheesecake|glass|gelato|brownie|panna cotta/, images: [
            '1761637604927-e3656dc81383',
            '1759146233677-292a2f1a2236',
            '1495147466023-ac5c588e2e94',
        ] },
    { pattern: /tikka|masala|korma|vindaloo|biryani|paneer|butter chicken/, images: [
            '1585937421612-70a008356fbe',
            '1728910156510-77488f19b152',
            '1682862279256-b2a9e4f3d22c',
        ] },
    { pattern: /thai|wok|curry|pok[eé]|bowl|tom yum|tom kha|satay|pho|dumpling/, images: [
            '1788016487976-83c66e2d602c',
            '1655091273851-7bdc2e578a88',
            '1679541946014-a47f1ec0dc1a',
            '1763647818427-326fa8e6699f',
        ] },
    { pattern: /räkor|scampi|hummer|musslor|skaldjur|krabba|shrimp|lobster/, images: [
            '1785304968643-e73c3ad004d3',
            '1765100479761-2359e22fbe16',
        ] },
    { pattern: /lax|torsk|röding|fisk|salmon|tonfisk|seabass/, images: [
            '1467003909585-2f8a72700288',
            '1668839746861-d66c73802a47',
        ] },
    { pattern: /entrec.te|oxfil.|ryggbiff|steak|biff|ribeye|sirloin/, images: [
            '1615937657715-bc7b4b7962c1',
            '1761138785048-9dae4abb0a0c',
        ] },
]

const restaurantImages = [
    '1552566626-52f8b828add9',
    '1578474846511-04ba529f0b88',
    '1766832255363-c9f060ade8b0',
]

function imageUrl(id: string): string {
    return `https://images.unsplash.com/photo-${id}?q=80&w=600&auto=format&fit=crop`
}

export function selectResultImages(
    restaurants: RestaurantCardData[]
): (string | undefined)[] {
    const usedImages = new Set<string>()

    return restaurants.map(restaurant => {
        const dishNames = restaurant.matchedDishes
            ?.map(dish => dish.name)
            .join(' ')
            .toLowerCase() ?? ''

        const group = imageGroups.find(group =>
            group.pattern.test(dishNames || restaurant.reason?.toLowerCase() || '')
        )

        const candidates = [
            ...(group?.images.map(imageUrl) ?? []),
            restaurant.imageUrl,
            ...restaurantImages.map(imageUrl),
        ]

        const selected = candidates.find(url =>
            url && !usedImages.has(url.split('?')[0])
        )

        if (selected) {
            usedImages.add(selected.split('?')[0])
        }

        return selected ?? undefined
    })
}