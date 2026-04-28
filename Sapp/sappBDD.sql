-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1
-- Généré le : mar. 28 avr. 2026 à 15:26
-- Version du serveur : 10.4.32-MariaDB
-- Version de PHP : 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `sapp`
--

-- --------------------------------------------------------

--
-- Structure de la table `articles`
--

CREATE TABLE `articles` (
  `Id` int(11) NOT NULL,
  `Nom` varchar(100) NOT NULL,
  `Type` varchar(50) NOT NULL,
  `couleur` varchar(30) NOT NULL,
  `Prix` decimal(6,2) NOT NULL,
  `Image` varchar(255) NOT NULL,
  `Description` text DEFAULT NULL,
  `Stock` int(11) NOT NULL DEFAULT 1,
  `Taille` varchar(5) NOT NULL,
  `Genre` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `articles`
--

INSERT INTO `articles` (`Id`, `Nom`, `Type`, `couleur`, `Prix`, `Image`, `Description`, `Stock`, `Taille`, `Genre`) VALUES
(1, 'Casquette USA Vintage ', 'Accessoire', 'Gris', 22.00, 'CasquetteUSAVinatge.jpg', 'Le finish qu\'il manquait à ton fit. Cette casquette gris anthracite au denim washed et délavé avec sa broderie drapeau américain et son inscription USA sur la visière — elle a ce caractère usé et authentique qu\'on ne peut pas fabriquer, seulement vivre.\r\nCoupe dad cap classique, visière courbée et tissu patiné : elle s\'adapte à tout. À l\'endroit, à l\'envers, ou légèrement de côté — peu importe, elle claque. Parfaite pour compléter un look streetwear ou skate sans trop en faire.\r\nOld America vibes, 100% street attitude.', 5, 'M', 'Mixte'),
(2, 'Chaine en Maille Gourmette en Or Jaune', 'Accessoire', '', 120.00, 'ChaineMailleGourmetteOrJaune.jpg', 'Le bijou qui change tout. Une chaîne Cuban Link dorée aux maillons épais et brillants — sobre dans sa forme, loud dans son impact. Celle qu\'on remarque sans qu\'on ait besoin de la montrer.\r\nPortée seule sur une peau nue ou layerée avec d\'autres chaînes, elle transforme instantanément n\'importe quel fit. Jersey ouvert, tee-shirt blanc ou même hoodie — la Cuban Link pose le game à chaque fois.\r\nUn classique du streetwear et de la culture urbaine. Pas d\'excès, juste de l\'or.', 62, '', ''),
(7, 'Baggy Oversize', 'Bas', 'Jeans', 654.00, '1769944886174-BaggyOversize.jpg', 'Le baggy qui définit le fit. Ce jean coupe ultra-large au denim washed vintage avec ses délavages naturels et ses nuances de bleu-gris terreuses, c\'est la pièce centrale autour de laquelle tout le reste s\'organise.\r\nTaille haute, jambe XXL et tombé impeccable — il s\'assume pleinement sans chercher à en faire trop. À porter avec un tee-shirt blanc oversize rentré à l\'avant, une paire de Jordan ou des Converse, le fit se construit tout seul.\r\nInspiré des 90\'s, ancré dans le présent. Le basique qui n\'en est pas un.', 1, '', 'Masculin'),
(8, 'Jordan 4', 'Chaussure', 'Blanc', 665.99, '1770286463127-Jordan4.jpg', 'Une silhouette qui n\'a plus rien à prouver. Les Air Jordan 4 White Cement sont tout simplement l\'une des sneakers les plus iconiques de l\'histoire — et elles le savent.\r\nColoris blanc et gris ciment avec les détails noirs signature, la semelle visible Air, le filet sur les flancs et le jumpman en évidence : chaque détail est une déclaration. Ces Jordan 4 élèvent n\'importe quel fit, du plus simple au plus travaillé. Jogger cargo, baggy denim ou même short de basket — elles s\'imposent à chaque fois.\r\nPas besoin d\'en faire plus. Les OG parlent d\'elles-mêmes.', 1, '41', 'Masculin'),
(9, 'Jersey Baseball \"Los Angeles\"', 'Haut', 'Blanc', 50.00, '1770287144580-ChemiseBaseball.jpg', 'Le jersey baseball qui envoie du lourd. Coloris blanc cassé avec des finitions noires tranchantes, l\'inscription \"Los Angeles\" en lettrage script sur la poitrine et les numéros sur les manches — tout est là pour construire un fit propre et impactant.\r\nCoupe oversize, boutons pression et bandes contrastées sur les bords : ce jersey s\'assume autant sur un terrain que dans la rue. À porter ouvert sur un tee-shirt blanc, avec un baggy et des sneakers, le combo est inarrêtable.\r\nDu pur sport-culture distillé en une seule pièce. LA vibes only.', 1, 'S', 'Masculin'),
(11, 'Bandana Bleu nuit ', 'Accessoire', 'Bleu', 18.99, '1773587042555-BandanaBleuNuit.jpg', 'Iconique et intemporel, ce bandana bleu nuit aux motifs ethniques blancs est la pièce accessoire qui finalise n\'importe quel fit. Porté autour du cou, noué dans les cheveux ou accroché à ton baggy, il apporte ce détail old-school qui fait toute la différence.\r\nSon imprimé graphique aux vibes western et aztèques s\'intègre parfaitement dans un style streetwear, skate ou même y2k. Simple, efficace, no bullshit.\r\nUn classique qui ne se démode pas. À porter sans hésiter, à toutes saisons.', 1, 'S', 'Mixte'),
(12, 'Hoodie Zip Washed Noir Graphic', 'Haut', 'Noir', 199.99, '1773588121035-HoodiesNoir.png', 'La pièce sombre du dressing. Ce hoodie zippé noir au washed effet vintage avec son graphic délavé sur le devant dégage une énergie brute et underground qu\'on ne trouve pas partout.\r\nCoupe oversize, capuche profonde, poche kangourou et finitions côtelées — tout est pensé pour le confort et le style. Porté fermé ou ouvert sur un tee-shirt graphique, avec un baggy et des sneakers chunky, il installe une ambiance à lui seul.\r\nDark, raw, authentique. Pour ceux qui n\'ont pas besoin de faire du bruit pour être vus.', 1, 'M', 'Masculin'),
(13, 'JNCO Baggy Jean Graphic Noir', 'Bas', 'Noir', 57.80, '1773588192285-JupeJean.png', 'Le jean qui ramène les 2000\'s en force. Ce baggy JNCO en denim noir washed avec ses graphics tribaux et couronne brodés sur les cuisses, c\'est une pièce de collection pour tous ceux qui vivent la culture Y2K jusqu\'au bout.\r\nCoupe ultra-large, taille mi-haute et détails graphiques blancs aux vibes tattoo et old-school rap — il s\'assume sans compromis. À porter avec un crop top, un baby tee ou un hoodie oversize, les sneakers plateforme ou des boots, le fit parle de lui-même.\r\nRare, iconique, Y2K certified. Pour ceux qui savent.', 1, 'XL', 'Féminin'),
(14, 'Christian Audigier Jean \"Statue of Liberty\"', 'Bas', 'Noir', 456.00, '1773588295119-JeanStatutLibertÃ©.png', 'Du vintage qui a de la gueule. Ce jean Christian Audigier en denim brut noir avec sa broderie Statue de la Liberté en bleu turquoise et son lettrage script doré sur la fesse — c\'est une pièce qui raconte une histoire, celle du streetwear luxe des années 2000 à son apogée.\r\nCoupe droite légèrement flare, denim épais et costaud, surpiqûres contrastées et artwork brodé XXL — chaque détail crie l\'authenticité d\'une époque où les jeans étaient des œuvres d\'art portées. À associer avec un tee-shirt blanc simple pour laisser le jean prendre toute la place, ou un hoodie sombre pour un contraste qui claque.\r\nY2K luxe, pièce collector, energie New York. Introuvable ailleurs.', 1, 'S', 'Mixte'),
(15, 'Bonnet \"Whatever\"', 'Accessoire', 'Marron', 26.33, '1773588414961-Bonnet marron.png', 'L\'attitude en un mot. Ce bonnet marron chocolat avec son inscription \"WHATEVER\" en jacquard beige crème aux lettres graffiti — il dit tout sans que t\'aies besoin de parler.\r\nCoupe slouchy décontractée, tombé naturel sur le crâne et coloris terre chaud : il s\'intègre parfaitement dans un fit automne-hiver sans effort. À porter avec un hoodie oversize, un cargo ou même un manteau vintage, il pose l\'ambiance instantanément.\r\nNonchalant, assumé, whatever. Exactement le vibe.', 1, '', 'Mixte'),
(16, 'Polo Sweat Rayé Marron & Crème', 'Haut', 'Marron', 69.99, '1773588509880-MariniereMarron.png', 'Le mix parfait entre preppy et street. Ce sweat polo aux larges rayures marron chocolat et crème avec son col boutonné — il joue sur deux registres à la fois et gagne les deux.\r\nCoupe oversize relaxed, manches longues et finitions côtelées aux poignets et à la taille : il est aussi bien pour traîner que pour sortir. À porter avec un baggy denim, un cargo ou un jean slim, il apporte cette touche college-core qui s\'intègre parfaitement dans un fit streetwear actuel.\r\nVintage dans l\'âme, moderne dans le fit. Une pièce qui tourne toute l\'année.', 1, 'M', 'Masculin'),
(17, 'Casquette \"BlackRedd\" Vintage Western', 'Accessoire', 'Rose', 25.36, '1773588671140-CasquetteBlackReded.png', 'Elle a vécu, et ça se voit. Cette casquette BlackRedd au tissu sable et gris ultra-washed avec ses broderies western — logo script marron, tête de bison rose, inscriptions \"South\" et \"Indian\" — dégage une énergie ranchcore et vintage qu\'on ne trouve plus facilement.\r\nVisière effilochée, surpiqûres usées et détails multicolores : chaque centimètre raconte quelque chose. À porter avec un baggy, une flanelle oversize ou un crop jacket en denim pour un fit western-street qui sort vraiment du lot.\r\nRanchcore meets streetwear. Une casquette avec du caractère et du vécu.', 1, 'L', 'Féminin'),
(18, 'Jersey Polo \"23\" Bleu & Crème', 'Haut', 'Bleu', 24.62, '1773588794511-Tshirt23.png', 'Le jersey qui fait le travail sans effort. Ce polo sport crème avec son numéro 23 bleu marine oversize, ses bandes contrastées sur les manches et son col V boutonné — il fusionne l\'énergie du terrain et l\'esthétique Y2K dans une seule pièce.\r\nCoupe relaxed légèrement cropped, parfaite pour être portée rentrée à l\'avant dans un baggy denim ou laissée loose sur un short cycliste. À layerer avec des chaînes en or, des bracelets stackés et un sac Y2K pour un fit complet qui envoie — exactement comme sur la photo.\r\nSport-glam, Y2K certified, niveau 23. Le fit qui se monte tout seul.', 1, 'L', 'Féminin'),
(19, 'Lunettes Wrap Around Noires', 'Accessoire', 'Noir', 15.00, '1773591223515-Lunette.png', 'Le dernier détail qui verrouille le fit. Ces lunettes wrap around full black aux verres teintés et monture enveloppante — elles ont cette allure futuriste et froide qu\'on retrouve sur les plus gros fits du moment.\r\nInspirées des années 2000 et remises au goût du jour par la scène street et rap, elles s\'imposent sur n\'importe quel visage sans demander la permission. À porter avec un hoodie sombre, un jersey sport ou même un look monochrome — elles ferment le fit et coupent court à toute discussion.\r\nY2K futuriste, regard de glace. No face, no case.', 1, 'M', 'Masculin'),
(20, 'Pack Bonnets Graphic Metal ', 'Accessoire', 'Blanc, noir', 35.00, '1773591484958-PackageBonnet.png', 'Les deux coloris, zéro compromis. Ce pack de deux bonnets noir et blanc avec leur logo brodé en typography metal underground — c\'est le duo qui couvre tous tes fits sans jamais se répéter.\r\nCoupe cuffed classique, maille serrée et broderie dark arts en frontal : ils s\'intègrent aussi bien dans un look grunge, punk street que dans un fit streetwear sombre ou minimaliste. Un jour le noir, le lendemain le blanc — ou les deux stackés pour ceux qui savent vraiment.\r\nDark energy, double impact. Un pack, une décis', 1, 'S', 'Mixte'),
(21, 'Pack Bagues Skull Dark Silver', 'Accessoire', 'Gris', 32.00, '1773591609733-Bague.png', 'Le stack qui parle pour toi. Ce pack de cinq bagues en argent vieilli aux motifs skull, cercueil, main squelette, crânes et pierre noire — chaque pièce a son propre caractère, ensemble elles construisent une main qui impose le respect.\r\nÀ porter toutes en même temps pour un full stack dark et lourd, ou sélectionnées une par une selon l\'ambiance du jour. Elles se marient parfaitement avec un hoodie graphique, un perfecto ou un fit tout noir pour une touche gothic-street qui ne passe pas inaperçue.\r\nNo rules, full dark. Pour ceux qui portent leur univers au bout des doigts.', 1, 'XL', 'Mixte'),
(22, 'Sacoche Cross Dark Noir', 'Accessoire', 'Noir', 69.00, '1773591839032-Sacoche.png', 'L\'accessoire qui complète le fit sans en faire trop. Cette sacoche noire avec ses trois croix gothiques argentées en façade — elle emprunte les codes du luxe underground et les pose dans un format streetwear 100% fonctionnel.\r\nBandoulière réglable, fermeture éclair sécurisée et format compact : elle passe partout, en bandoulière croisée sur la poitrine ou portée sur l\'épaule. À associer avec un hoodie dark, un fit tout noir ou même un look plus coloré pour créer un contraste qui accroche le regard.\r\nGothic-street, chrome energy. Le petit sac qui fait grand effet.', 1, 'M', 'Masculin'),
(23, 'Pack Bracelets Studs & Spikes Noir', 'Accessoire', 'Noir', 13.00, '1773591935307-bracelet.png', 'Le wrist game au max. Ce pack de bracelets en cuir noir avec leurs clous pyramides, rivets ronds, spikes et maillons chaîne argentés — chaque pièce est une déclaration, ensemble elles construisent un poignet qui parle avant toi.\r\nÀ stacker en totalité pour un full punk-street assumé, ou portés deux par deux pour doser l\'intensité selon le fit. Ils s\'associent parfaitement avec les bagues dark, un hoodie graphique ou un perfecto pour un look qui joue dans la même énergie du début à la fin.\r\nPunk, rock, street. Le stack qui ne demande pas la permission.', 1, 'L', 'Féminin'),
(24, 'Sac Hobo Cuir Noir Vintage', 'Accessoire', 'Noir', 46.00, '1773591988106-Sac1.png', 'Le sac qui élève n\'importe quel fit. Ce hobo bag en cuir noir vieilli avec ses boucles métalliques argentées et son tombé naturel froissé — il a cette allure 2000\'s luxe qu\'on retrouve sur les plus beaux fits street-chic du moment.\r\nForme demi-lune souple, bandoulière fine réglable et détails boucles en façade : il se porte à l\'épaule ou en croisé pour un rendu différent à chaque fois. À associer avec un baggy denim, un trench vintage ou un fit tout noir pour un contraste texture qui fait mouche.\r\nY2K luxe, dark feminine energy. Le sac qui fait le fit sans essayer.', 1, 'L', 'Féminin'),
(25, 'Chaîne de Pantalon Croix Argentée', 'Accessoire', 'Gris', 9.99, '1773592066207-ChaineDePantalon.png', 'Le détail qui transforme un fit basique en statement. Cette chaîne de pantalon argentée à triple rang avec pendentif croix gothique — elle se clippe sur la ceinture et tombe sur la cuisse avec ce mouvement métallique qui attire l\'œil à chaque pas.\r\nInspirée des codes punk et skate des années 90-2000, elle s\'adapte sur un baggy noir, un cargo ou un jean washed pour ajouter cette dimension hardware et dark street qui fait toute la différence. À combiner avec les bagues studs et la sacoche croix pour un fit 100% cohérent et bien construit.\r\nPunk, gothic, street certified. Le petit accessoire qui change tout.', 1, 'M', 'Mixte'),
(26, 'Collier Croix Gothique Argentée', 'Accessoire', 'Gris', 9.99, '1773592116391-chaineCroix.png', 'Une pièce qui a de l\'âme. Ce collier avec son pendentif croix gothique aux pointes effilées, gravures tribales et détails arachnéens en argent vieilli — c\'est bien plus qu\'un bijou, c\'est une pièce d\'art sombre portée au cou.\r\nChaîne fine box chain argentée et pendentif XXL travaillé dans les moindres détails : il se porte seul pour laisser toute la place au pendentif, ou layeré avec d\'autres chaînes pour un neck stack dark et impactant. Sur un tee-shirt blanc, un hoodie noir ou une chemise ouverte — il prend toute la lumière à chaque fois.\r\nGothic luxury, dark energy. Le bijou qui définit un univers entier.', 1, 'L', 'Masculin'),
(27, 'Sneakers Low White Rope Lace', 'Chaussure', 'Blanc', 128.00, '1773592167831-Chuassure3.png', 'Le détail qui change tout. Ces sneakers low-top full white avec leurs lacets tressés façon corde nautique, leur languette oversized et leur patch brodé — elles jouent la carte du blanc immaculé avec un twist créatif qui les sort complètement du lot.\r\nSemelle basse, construction en cuir perforé et touche liège sur le talon pour casser la monotonie du tout blanc : elles s\'associent aussi bien à un baggy washed, un cargo beige ou un short de basket pour un fit clean et soigné du sol au plafond.\r\nPure, bold, détail-obsessed. Le blanc qui n\'a jamais été aussi intéressant.', 1, '38', 'Féminin'),
(28, 'T-Shirt \"Chicago 36\" Dragon Blanc', 'Haut', 'Blanc', 19.99, '1773592378226-TshirtChicago.png', 'Le tee qui pose le fit dès qu\'on le voit. Ce t-shirt blanc oversize avec son graphic dragon rouge et noir, le numéro 36 en gothic lettering, l\'inscription \"Chicago\" en façade et \"Patience\" brodé sur les manches — c\'est une pièce qui raconte quelque chose à chaque centimètre.\r\nCoupe large et décontractée, parfaite portée loose sur un baggy washed ou rentrée à l\'avant dans un cargo noir. Le contraste blanc et rouge claque autant en solo qu\'en layering sous une veste ouverte ou un hoodie zip.\r\nStreet art meets sport culture. Pour ceux qui portent leur patience comme une force.', 1, 'XS', 'Masculin'),
(29, 'Hoodie \"Ruthlessness\" Gris Metal', 'Haut', 'Gris', 45.29, '1773592428799-PullGris.png', 'Le gris qui n\'a rien de neutre. Ce hoodie gris chiné avec son logo metal blanc dans le dos aux lettres épineuses et son petit branding discret sur la poitrine — il joue sur le contraste entre le coloris clean et l\'énergie dark du graphic.\r\nCoupe oversize bien tombée, capuche profonde et tissu épais bien lourd : il est aussi confortable qu\'impactant. À porter avec un baggy washed gris ou noir pour un fit monochrome maîtrisé, ou comme pièce centrale d\'un look plus construit avec des accessoires dark.\r\nSoft outside, ruthless inside. La dualité en un seul hoodie.', 1, 'L', 'Mixte'),
(30, 'T-Shirt \"Los Angeles 32\" Dragon Vert Forêt', 'Haut', 'vert', 18.99, '1773592485802-LosAngeles32.png', 'Le coloris qu\'on attendait. Ce tee oversize vert forêt avec son graphic dragon doré enroulé autour du numéro 32, l\'inscription \"Los Angeles\" en gothic lettering et les numéros sur les manches — il sort du lot sans même essayer.\r\nLe vert profond et l\'or se marient parfaitement pour une énergie luxe et street à la fois. À porter loose sur un baggy noir ou un cargo kaki pour jouer sur les tons terreux, ou avec un jean washed pour casser la palette et laisser le tee prendre toute la place.\r\nLA energy, dragon gold, vert immaculé. Un tee qui commande l\'attention.', 1, 'XL', 'Mixte'),
(31, 'Ensemble \"Chicago 26\" Bleu Ciel', 'Accessoire', '', 150.00, '1773592549081-EnsembleChicagoBleu.png', 'Le fit tout-en-un qui assure à chaque sortie. Cet ensemble deux pièces bleu ciel et blanc avec ses graphics Chicago, croix noires et numéro 26 — hoodie zippé cropped et jogging large assortis, tout est déjà pensé pour toi.\r\nLe hoodie zip avec sa capuche blanche contrastée et le jogging aux bandes latérales blanches et lettrage vertical \"CHICAGO\" sur la jambe : chaque pièce fonctionne ensemble ou séparément pour multiplier les combinaisons. À porter complet pour un fit coordonné qui claque, ou splitté avec un jean washed ou un baggy noir pour deux looks différents.\r\nSport-street, coordonné, Chicago certified. Le set qui fait le travail du début à la fin.', 1, 'M', 'Masculin'),
(32, 'T-Shirt Double Manches \"Darkness\" Beige & Noir', 'Haut', 'Blanc', 22.69, '1773592626227-TshirtJaune.png', 'Le faux layering qui trompe tout le monde. Ce tee oversize beige avec ses manches longues noires intégrées aux graphics tribaux blancs et son papillon gothique \"Darkness\" en façade — il donne l\'illusion d\'un double layer sans l\'effort, et le résultat est redoutable.\r\nLe contraste beige chaud et noir profond crée une tension visuelle parfaite entre le soft et le dark. À porter avec un baggy noir ou un cargo pour rester dans la même énergie, ou avec un jean washed clair pour laisser le tee dominer le fit entier.\r\nDark butterfly energy, faux layering maîtrisé. Une seule pièce, deux univers', 1, 'M', 'Masculin'),
(33, 'NewBalance White & Silver', 'Chaussure', 'Blanc', 229.69, '1773592711579-NewBalance.png', 'La dad sneaker qui modernise tout. Ces runners blanc et argent aux panneaux mesh, overlays sculptés et semelle chunky crantée — elles ont cette silhouette 2000\'s gonflée et technique qu\'on retrouve sur les fits les plus soignés du moment.\r\nConstruction multi-matières, logo latéral en relief et semelle épaisse avec relief agressif : elles apportent du volume et de la texture à n\'importe quel bas de fit. À porter avec un baggy washed, un jogging coordonné ou même une jupe courte pour le contraste sport-féminin qui marche à tous les coups.\r\nY2K runner, full white, chunky certified. La paire qui finit le fit proprement.', 1, '42', 'Féminin'),
(34, 'Pack 3 T-Shirts Racing & Moto Graphic', 'Haut', 'Gris, noir, blanc', 56.00, '1773592783021-PackRacingTshirt.png', 'Trois tees, trois univers, une seule énergie. Ce pack regroupe un noir \"Racing Car\", un gris \"Motivation\" moto wings et un blanc \"Speed 97\" aux graphics racing rose — chaque pièce a son propre caractère mais toutes parlent le même langage : la vitesse, la rue et la culture motorsport.\r\nCoupes oversize dos graphiques bien chargés : le noir pour les jours dark, le gris pour les fits casual bien posés et le blanc pour casser les codes avec le contraste rose et drapeau à damier. À tourner selon l\'humeur, à stacker avec un baggy, un cargo ou un jean washed pour des looks toujours différents.\r\nRacing culture, trois fits en un seul achat. Le pack qui ne laisse aucun jour sans style.', 1, 'L', 'Mixte'),
(35, 'Sneakers Low \"Monogram\" Blanc & Navy', 'Chaussure', 'Blanc', 89.00, '1773592831453-ChuassureBasseAdidas.png', 'Le bas de fit qui change la donne. Ces sneakers low-top blanc et navy avec leur imprimé monogramme all-over, leurs trois bandes signatures et leurs lacets chunky oversized — elles fusionnent l\'ADN skate et le luxe streetwear dans une seule silhouette.\r\nConstruction cuir perforé et textile monogrammé, semelle blanche propre et détails navy profond : elles s\'imposent aussi bien sur un fit monochrome que sur un look plus coloré pour ancrer le tout. À porter avec un baggy washed, un jogging ou un cargo pour un rendu soigné du sol au plafond.\r\nLuxury street, monogram energy. La paire qui pose les bases.', 1, '36', 'Féminin'),
(36, 'Sweat Crewneck Bicolore Noir & Gris', 'Haut', 'Noir', 69.69, '1773592893116-PullNoir.png', 'Le classique revisité. Ce crewneck noir avec ses panneaux latéraux gris contrastés et son logo ovale embossé en poitrine — il joue la carte du sport-vintage avec une sobriété qui fonctionne sur tous les fits.\r\nMatière polaire texturée bien épaisse, coupe oversize boxy et construction bicolore raglan : il a cette énergie 90\'s sportswear qu\'on retrouve dans les archives des plus grandes marques. À porter avec un baggy noir ou un cargo gris pour un fit monochrome maîtrisé, ou avec un jean washed pour casser le look sans effort.\r\nVintage sportswear, clean et efficace. Le sweat qu\'on remet sans hésiter.', 1, 'L', 'Masculin'),
(37, 'Pull Tricot \"Cross\" Noir', 'Haut', 'Noir', 90.00, '1773592944757-PullNoirCroix.png', 'Le knitwear qui a du caractère. Ce pull tricoté noir avec ses croix gothiques all-over en jacquard ton sur ton — discret de loin, impactant de près. Le genre de pièce qui révèle ses détails à ceux qui regardent vraiment.\r\nMaille épaisse et texturée, coupe oversize tombante et motif croix répété sur tout le corps : il s\'impose autant en pièce centrale qu\'en layering sous un long manteau ou une veste oversized. À porter avec un baggy noir pour un fit monochrome dark, ou avec un jean washed pour créer un contraste qui laisse le pull prendre toute la lumière.\r\nGothic knitwear, luxe underground. La pièce froide de la saison.', 1, 'S', 'Masculin'),
(38, 'T-Shirt Double Manches \"Stay Wild\" Noir & Blanc', 'Accessoire', 'Noir, Blanc', 15.49, '1773593008142-TshirtStayWils.png', 'L\'énergie brute en une seule pièce. Ce tee noir avec ses manches longues blanches intégrées aux croix graphiques, son portrait visage flou en façade et l\'inscription \"Stay Wild — Unleash Your Inner Wild\" — il parle à ceux qui comprennent sans qu\'on ait besoin d\'expliquer.\r\nLe contraste noir et blanc est chirurgical, le faux layering est impeccable et le graphic portrait donne cette dimension artistique et underground qui sort complètement du lot. À porter avec un baggy washed, un cargo noir ou un jean sombre pour laisser le tee dominer le fit du début à la fin.\r\nDark art, inner wild, deux manches une âme. Pour ceux qui restent sauvages.', 1, 'S', 'Masculin'),
(39, 'Ensemble \"New York\" Blanc Gothic Cross', 'Accessoire', 'Blanc', 156.66, '1773593130849-EnsembleBlanc.png', 'Le blanc qui n\'a rien d\'innocent. Cet ensemble deux pièces blanc avec ses croix gothiques ornementées et son lettrage script \"New York\" sur les manches et les jambes — il joue sur le contraste entre la pureté du coloris et la darkitude des graphics.\r\nHoodie zip cropped oversize et jogging large coordonnés : chaque pièce fonctionne ensemble pour un fit total look impeccable, ou séparément pour doubler les combinaisons. Le rendu blanc et noir crée une tension visuelle propre et affirmée qui s\'assume à chaque occasion.\r\nNew York energy, gothic luxe, full white statement. Le set qui fait parler de toi.', 1, 'XS', 'Féminin'),
(40, 'T-Shirt Rap Graphic \"Active Lifestyle\" Noir', 'Haut', 'Noir', 12.33, '1773593199174-TshirtRappeur.png', 'Le tee qui rend hommage à la culture. Ce tee noir oversize avec son portrait rappeur full print, ses chaînes en or, ses bagues et l\'inscription script \"Active Lifestyle\" — il capture l\'essence du rap culture et du street game dans une seule image.\r\nCoupe large et tombée, impression photo haute définition qui occupe tout le devant : il suffit d\'un jean washed, d\'un baggy ou d\'un cargo pour construire un fit solide autour. À porter avec une casquette snapback et des sneakers pour compléter l\'hommage sans en faire trop.\r\nRap culture, active lifestyle, street certified. Pour ceux qui vivent le mouvement.', 1, 'XL', 'Masculin'),
(41, 'Veste Track Bicolore Navy & Crème', 'Haut', 'Bleu', 666.66, '1773593334256-VesteBBoadjia.png', 'Le layer qui finalise tout. Cette veste track navy et crème avec ses panneaux contrastés raglan, son col montant et son petit branding brodé en poitrine — elle a cette énergie sport-vintage des années 90 qu\'on ne se lasse pas de porter.\r\nCoupe oversize légèrement ballon, fermeture zip full length et poignets élastiqués : elle se porte aussi bien ouverte sur un tee graphic que fermée pour un fit coordonné. À associer avec un baggy washed, un jogging ou un jean pour un look college-sport qui fonctionne en toutes saisons.\r\nRetro track, clean et polyvalent. Le layer qu\'on attrape sans réfléchir.', 1, 'XS', 'Féminin'),
(42, 'Pack Snapbacks \"Compton\"', 'Accessoire', 'Noir', 56.00, '1773593488885-PackCasquette.png', 'Trois coloris, un seul message. Ce pack de snapbacks avec leur broderie \"Compton\" en gothic lettering déclinée en noir, blanc et camo — chaque casquette rend hommage à la culture West Coast avec une présence qui ne passe pas inaperçue.\r\nVisière plate, fond structuré et fermeture snapback classique : elles s\'adaptent à tous les fits et toutes les têtes. Le noir pour les looks dark, le blanc pour les fits clean et le camo pour casser la monotonie d\'un outfit monochrome. À tourner selon l\'humeur, à collectionner pour ne jamais manquer d\'option.\r\nWest Coast certified, Compton forever. Le pack qui couvre tous les fits', 1, 'XL', 'Mixte'),
(43, 'T-Shirt Rap Graphic Washed Noir', 'Haut', 'Noir', 5.99, '1773593552267-TshirtT4.png', 'Le tribute tee qui s\'impose. Ce tee noir acide washed avec son portrait rappeur full print tête baissée, la chaîne Cuban Link au cou et la signature script en bas — il capte l\'essence d\'une icône dans un format oversized brut et authentique.\r\nLe washed acide donne ce rendu délavé et vieilli qui rend le tee immédiatement premium sans effort. À porter avec un baggy washed assorti, un cargo ou un jean sombre pour un fit cohérent de la tête aux pieds. Une casquette snapback ou un bonnet pour finir le tout.\r\nIcon tribute, washed premium, rap culture forever. Pour ceux qui connaissent.', 1, 'XL', 'Masculin'),
(44, 'Ceinture Cuir Noir Boucle Sculptée Argentée', 'Accessoire', 'Noir', 65.00, '1773593605064-CeintureNoir.png', 'Le détail qui signe le fit. Cette ceinture en cuir noir lisse avec sa boucle ovale argentée au logo sculpté — sobre dans sa forme, premium dans son exécution. Le genre d\'accessoire qu\'on remarque sans savoir exactement pourquoi le fit est aussi bien construit.\r\nCuir fin et souple, boucle métal argenté poli avec son design graphique fluide : elle s\'intègre sur un baggy, un cargo ou un jean sans jamais forcer. Visible juste ce qu\'il faut, assez distinctive pour faire la différence.\r\nClean, luxe discret, détail qui compte. La ceinture qu\'on met et qu\'on oublie plus.', 1, 'S', 'Mixte'),
(45, 'T-Shirt Double Manches \"Discoveries\" Los Angeles Noir', 'Accessoire', 'Rose', 36.00, '1773593648376-Tshirt.png', 'Chargé à bloc. Ce tee noir avec ses manches longues blanches aux flammes, son portrait rappeur entouré d\'étoiles roses, de roses et l\'inscription \"Discoveries — Los Angeles\" en gothic et script rose — il concentre toute l\'énergie du rap West Coast en une seule pièce.\r\nFaux layering noir et blanc, graphics full front ultra-détaillés et coloris rose qui vient casser le tout : il s\'assume seul, sans avoir besoin d\'accessoires pour exister. À porter avec un baggy noir ou un jean washed pour laisser le tee prendre tout l\'espace qu\'il mérite.\r\nLA rap culture, discoveries energy, flames & roses. La pièce qui parle avant toi.', 1, 'S', 'Masculin'),
(46, 'Hoodie \"Lowkey Street Aesthetics\"', 'Haut', 'Rouge', 99.99, '1773593781522-PullRougeVoirure.png', 'Le rouge qui impose le silence. Ce hoodie rouge vif avec son graphic voiture de sport blanche, l\'inscription \"Lowkey Street Aesthetics — Speed\" en script et les détails techniques dans le dos — il parle la langue du motorsport et de la rue dans la même phrase.\r\nCoupe oversize bien tombée, capuche profonde et graphic dos XXL qui occupe tout l\'espace : il se porte de dos pour laisser le design s\'exprimer pleinement. À associer avec un baggy noir ou un cargo pour contraster avec le rouge, ou un jean washed pour un fit plus décontracté.\r\nSpeed culture, street aesthetics, rouge immaculé. Pour ceux qui roulent vite et s\'habillent mieux.', 1, 'S', 'Masculin'),
(47, 'Hoodie Zip \"Dangerous\" Rouge Skull', 'Haut', '', 99.99, '1773593822755-HoodieRougeCroix.png', 'Le rouge qui fait du bruit. Ce hoodie zippé rouge sang avec son graphic double skull, croix gothique et inscription \"Dangerous\" en gothic lettering — il joue dans un registre dark et intense qui s\'assume sans compromis.\r\nCoupe oversize, capuche profonde et artwork full front qui se révèle entièrement une fois le zip ouvert : deux crânes encadrés de branches noires et de serpents sur fond rouge cramoisi — le genre de pièce qui définit un univers à elle seule. À porter ouvert sur un tee noir ou fermé pour un impact maximal, avec un baggy noir ou un cargo pour ancrer le fit.\r\nDangerous energy, skull gothic, rouge infernal. Pour ceux qui n\'ont pas peur de prendre de la place.', 1, 'S', 'Masculin'),
(48, 'Baggy Jean Noir \"Angel Wings\"', 'Bas', 'Noir', 129.00, '1773593871281-BaggyAile.png', 'La pièce qui vole au-dessus du lot. Ce baggy noir en denim avec ses ailes d\'ange brodées en strass et fil argenté sur la cuisse — il combine la brutalité d\'un jean XXL avec une touche d\'art qui le rend unique.\r\nCoupe ultra-large, taille haute et tombé impeccable jusqu\'au sol : il prend tout l\'espace sans demander la permission. À porter avec un tee blanc simple pour laisser les ailes dominer, ou un hoodie sombre pour un fit dark et cohérent. Les wings argentées captent la lumière à chaque mouvement — impossible de passer inaperçu.\r\nDark angel energy, strass & denim, wingspan maximal. Le baggy qui élève le fit littéralement', 1, 'L', 'Masculin'),
(49, 'Jogging \"Cross\" Rose Brodé', 'Bas', 'Rose', 26.00, '1773593919421-PantalonRose.png', 'Le rose qui a du caractère. Ce jogging rose bubble avec ses croix gothiques brodées ton sur ton dispersées sur les jambes — il joue sur le contraste entre la douceur du coloris et l\'intensité des motifs pour un résultat inattendu et ultra cohérent.\r\nCoupe large et confortable, taille élastiquée avec cordon et broderies en relief texturées : il se porte aussi bien en fit complet avec un hoodie rose assorti qu\'en pièce unique avec un crop top blanc ou un tee oversized noir pour créer un contraste qui claque.\r\nSoft outside, gothic inside. Le jogging qui réconcilie le rose et le dark.', 1, 'XS', 'Féminin'),
(50, 'Jersey \"Los Angeles 88\" Camo Nature', 'Accessoire', 'vert', 17.00, '1773593980975-LosAngeles88.png', 'Le jersey qui sort de nulle part et prend tout. Ce tee jersey camouflage nature avec son imprimé feuillage all-over, le lettrage \"Los Angeles California 88\" en blanc et ses multiples patches \"Different\" et \"I\'m Satisfied\" — il fusionne le realtree camo et la culture sport américaine dans un résultat qu\'on n\'a pas vu venir.\r\nCoupe oversize sport, imprimé sublimation full body et détails patches qui rajoutent de la profondeur à chaque regard : il s\'assume seul sans avoir besoin d\'accessoires pour exister. À porter avec un baggy noir ou un cargo beige pour laisser le jersey dominer, ou avec un short de basket pour rester dans l\'énergie sport.\r\nRealtree meets LA culture, 88 forever. Le jersey qui se fond dans la nature et ressort dans la rue.', 1, 'L', 'Masculin');

-- --------------------------------------------------------

--
-- Structure de la table `panier`
--

CREATE TABLE `panier` (
  `Id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `article_id` int(11) NOT NULL,
  `quantite` int(11) NOT NULL DEFAULT 1,
  `date_ajout` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `panier`
--

INSERT INTO `panier` (`Id`, `user_id`, `article_id`, `quantite`, `date_ajout`) VALUES
(9, 3, 43, 1, '2026-04-09 12:24:24'),
(23, 2, 9, 1, '2026-04-28 10:51:35'),
(24, 2, 29, 1, '2026-04-28 10:52:40');

-- --------------------------------------------------------

--
-- Structure de la table `stats_ventes`
--

CREATE TABLE `stats_ventes` (
  `Id` int(11) NOT NULL,
  `article_id` int(11) NOT NULL,
  `date_vente` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `stats_ventes`
--

INSERT INTO `stats_ventes` (`Id`, `article_id`, `date_vente`) VALUES
(1, 33, '2026-04-09 13:20:17'),
(2, 49, '2026-04-09 13:20:20'),
(3, 43, '2026-04-09 14:19:45'),
(4, 22, '2026-04-11 12:25:49'),
(5, 43, '2026-04-21 09:25:58'),
(6, 49, '2026-04-27 15:56:51'),
(7, 9, '2026-04-28 10:51:35'),
(8, 29, '2026-04-28 10:52:40');

-- --------------------------------------------------------

--
-- Structure de la table `stats_vues`
--

CREATE TABLE `stats_vues` (
  `Id` int(11) NOT NULL,
  `article_id` int(11) NOT NULL,
  `date_vue` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `stats_vues`
--

INSERT INTO `stats_vues` (`Id`, `article_id`, `date_vue`) VALUES
(1, 49, '2026-04-09 13:16:58'),
(2, 50, '2026-04-09 13:20:10'),
(3, 42, '2026-04-09 13:20:13'),
(4, 39, '2026-04-09 13:20:15'),
(5, 33, '2026-04-09 13:20:16'),
(6, 43, '2026-04-09 13:21:47'),
(7, 36, '2026-04-09 13:21:52'),
(8, 33, '2026-04-09 13:21:57'),
(9, 44, '2026-04-09 13:28:25'),
(10, 41, '2026-04-09 13:28:35'),
(11, 43, '2026-04-09 14:19:08'),
(12, 27, '2026-04-11 12:25:23'),
(13, 22, '2026-04-11 12:25:48'),
(14, 43, '2026-04-21 09:25:41'),
(15, 43, '2026-04-21 09:25:57'),
(16, 49, '2026-04-27 15:56:38'),
(17, 43, '2026-04-28 10:42:48'),
(18, 43, '2026-04-28 10:48:59'),
(19, 42, '2026-04-28 10:49:56'),
(20, 9, '2026-04-28 10:50:08'),
(21, 9, '2026-04-28 10:51:34'),
(22, 2, '2026-04-28 10:52:06'),
(23, 7, '2026-04-28 10:52:12'),
(24, 19, '2026-04-28 10:52:20'),
(25, 46, '2026-04-28 10:52:26'),
(26, 29, '2026-04-28 10:52:39'),
(27, 28, '2026-04-28 10:57:50');

-- --------------------------------------------------------

--
-- Structure de la table `users`
--

CREATE TABLE `users` (
  `Id` int(11) NOT NULL,
  `username` varchar(20) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` varchar(10) NOT NULL DEFAULT 'Clients'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `users`
--

INSERT INTO `users` (`Id`, `username`, `password`, `role`) VALUES
(1, 'admin', 'admin', 'admin'),
(2, 'User', 'User', 'client'),
(3, 'AAA', 'AAA', 'user');

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `articles`
--
ALTER TABLE `articles`
  ADD PRIMARY KEY (`Id`);

--
-- Index pour la table `panier`
--
ALTER TABLE `panier`
  ADD PRIMARY KEY (`Id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `article_id` (`article_id`);

--
-- Index pour la table `stats_ventes`
--
ALTER TABLE `stats_ventes`
  ADD PRIMARY KEY (`Id`),
  ADD KEY `article_id` (`article_id`);

--
-- Index pour la table `stats_vues`
--
ALTER TABLE `stats_vues`
  ADD PRIMARY KEY (`Id`),
  ADD KEY `article_id` (`article_id`);

--
-- Index pour la table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`Id`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `articles`
--
ALTER TABLE `articles`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=52;

--
-- AUTO_INCREMENT pour la table `panier`
--
ALTER TABLE `panier`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT pour la table `stats_ventes`
--
ALTER TABLE `stats_ventes`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT pour la table `stats_vues`
--
ALTER TABLE `stats_vues`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT pour la table `users`
--
ALTER TABLE `users`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `panier`
--
ALTER TABLE `panier`
  ADD CONSTRAINT `panier_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`Id`),
  ADD CONSTRAINT `panier_ibfk_2` FOREIGN KEY (`article_id`) REFERENCES `articles` (`Id`);

--
-- Contraintes pour la table `stats_ventes`
--
ALTER TABLE `stats_ventes`
  ADD CONSTRAINT `stats_ventes_ibfk_1` FOREIGN KEY (`article_id`) REFERENCES `articles` (`Id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `stats_vues`
--
ALTER TABLE `stats_vues`
  ADD CONSTRAINT `stats_vues_ibfk_1` FOREIGN KEY (`article_id`) REFERENCES `articles` (`Id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
