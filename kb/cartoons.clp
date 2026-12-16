(deftemplate question
   (slot id)
   (slot type)  ;; single/multi
   (multislot options)) ;; option symbols 

(deftemplate answer
   (slot question)
   (multislot value)) ;; always a list (single: one element)

(deftemplate solution
   (slot id))

;; removing answered questions
(defrule close-question
   ?p <- (question (id ?i))
   (answer (question ?i))
   =>
   (retract ?p))

;; nothin matched and no question is waitin for answer
(defrule no-match
   (declare (salience -10))
   (not (question))
   (not (solution))
   =>
   (assert (no-solution)))

;; Questions

(defrule ask-source
   (not (answer (question source)))
   (not (question (id source)))
   =>
   (assert (question (id source) (type single)
            (options video-games movies celebrity animals something-else))))

(defrule ask-nintendo
   (answer (question source) (value video-games))
   (not (answer (question nintendo)))
   (not (question (id nintendo)))
   =>
   (assert (question (id nintendo) (type single) (options yes no))))

(defrule ask-r-rated
   (answer (question source) (value movies))
   (not (answer (question r-rated)))
   (not (question (id r-rated)))
   =>
   (assert (question (id r-rated) (type single) (options yes no))))

(defrule ask-animals
   (answer (question source) (value animals))
   (not (answer (question animals)))
   (not (question (id animals)))
   =>
   (assert (question (id animals) (type multi)
            (options cats rodents dinosaurs ducks bears monkeys
                   cows abominations other-animals))))

(defrule ask-theme
   (answer (question source) (value something-else))
   (not (answer (question theme)))
   (not (question (id theme)))
   =>
   (assert (question (id theme) (type multi)
            (options giant-robots post-apocalyptic space swords-and-sorcery
                   military-and-law cowboys none-of-these))))

(defrule ask-want-to-see
   (answer (question theme) (value $? none-of-these $?))
   (not (answer (question want-to-see)))
   (not (question (id want-to-see)))
   =>
   (assert (question (id want-to-see) (type single)
            (options kids computers outrageous undead
                   understandable unintelligible))))

(defrule ask-educational
   (answer (question want-to-see) (value kids))
   (not (answer (question educational)))
   (not (question (id educational)))
   =>
   (assert (question (id educational) (type single) (options yes no))))

(defrule ask-awesome-way
   (answer (question want-to-see) (value unintelligible))
   (not (answer (question awesome-way)))
   (not (question (id awesome-way)))
   =>
   (assert (question (id awesome-way) (type single) (options yes no))))

;; final solutions

;; video games
(defrule conclude-super-mario-show
   (answer (question nintendo) (value yes))
   => (assert (solution (id super-mario-show))))
(defrule conclude-zelda
   (answer (question nintendo) (value yes))
   => (assert (solution (id zelda))))
(defrule conclude-pokemon
   (answer (question nintendo) (value yes))
   => (assert (solution (id pokemon))))
(defrule conclude-sonic
   (answer (question nintendo) (value no))
   => (assert (solution (id sonic))))
(defrule conclude-mega-man
   (answer (question nintendo) (value no))
   => (assert (solution (id mega-man))))
(defrule conclude-street-fighter
   (answer (question nintendo) (value no))
   => (assert (solution (id street-fighter))))

;; movies
(defrule conclude-rambo
   (answer (question r-rated) (value yes))
   => (assert (solution (id rambo))))
(defrule conclude-robocop
   (answer (question r-rated) (value yes))
   => (assert (solution (id robocop))))
(defrule conclude-highlander
   (answer (question r-rated) (value yes))
   => (assert (solution (id highlander))))
(defrule conclude-real-ghostbusters
   (answer (question r-rated) (value no))
   => (assert (solution (id real-ghostbusters))))
(defrule conclude-extreme-ghostbusters
   (answer (question r-rated) (value no))
   => (assert (solution (id extreme-ghostbusters))))
(defrule conclude-james-bond-jr
   (answer (question r-rated) (value no))
   => (assert (solution (id james-bond-jr))))

;; celebrities
(defrule conclude-chuck-norris
   (answer (question source) (value celebrity))
   => (assert (solution (id chuck-norris))))
(defrule conclude-mister-t
   (answer (question source) (value celebrity))
   => (assert (solution (id mister-t))))

;; animals
(defrule conclude-thundercats
   (answer (question animals) (value $? cats $?))
   => (assert (solution (id thundercats))))
(defrule conclude-swat-kats
   (answer (question animals) (value $? cats $?))
   => (assert (solution (id swat-kats))))
(defrule conclude-biker-mice
   (answer (question animals) (value $? rodents $?))
   => (assert (solution (id biker-mice))))
(defrule conclude-danger-mouse
   (answer (question animals) (value $? rodents $?))
   => (assert (solution (id danger-mouse))))
(defrule conclude-chip-n-dale
   (answer (question animals) (value $? rodents $?))
   => (assert (solution (id chip-n-dale))))
(defrule conclude-cadillacs-and-dinosaurs
   (answer (question animals) (value $? dinosaurs $?))
   => (assert (solution (id cadillacs-and-dinosaurs))))
(defrule conclude-extreme-dinosaurs
   (answer (question animals) (value $? dinosaurs $?))
   => (assert (solution (id extreme-dinosaurs))))
(defrule conclude-dino-riders
   (answer (question animals) (value $? dinosaurs $?))
   => (assert (solution (id dino-riders))))
(defrule conclude-ducktales
   (answer (question animals) (value $? ducks $?))
   => (assert (solution (id ducktales))))
(defrule conclude-darkwing-duck
   (answer (question animals) (value $? ducks $?))
   => (assert (solution (id darkwing-duck))))
(defrule conclude-count-duckula
   (answer (question animals) (value $? ducks $?))
   => (assert (solution (id count-duckula))))
(defrule conclude-talespin
   (answer (question animals) (value $? bears $?))
   => (assert (solution (id talespin))))
(defrule conclude-gummi-bears
   (answer (question animals) (value $? bears $?))
   => (assert (solution (id gummi-bears))))
(defrule conclude-care-bears
   (answer (question animals) (value $? bears $?))
   => (assert (solution (id care-bears))))
(defrule conclude-space-monkeys
   (answer (question animals) (value $? monkeys $?))
   => (assert (solution (id space-monkeys))))
(defrule conclude-moo-mesa
   (answer (question animals) (value $? cows $?))
   => (assert (solution (id moo-mesa))))
(defrule conclude-tmnt
   (answer (question animals) (value $? abominations $?))
   => (assert (solution (id tmnt))))
(defrule conclude-street-sharks
   (answer (question animals) (value $? abominations $?))
   => (assert (solution (id street-sharks))))
(defrule conclude-gargoyles
   (answer (question animals) (value $? abominations $?))
   => (assert (solution (id gargoyles))))
(defrule conclude-smurfs
   (answer (question animals) (value $? other-animals $?))
   => (assert (solution (id smurfs))))
(defrule conclude-snorks
   (answer (question animals) (value $? other-animals $?))
   => (assert (solution (id snorks))))

;; themes
(defrule conclude-robotech
   (answer (question theme) (value $? giant-robots $?))
   => (assert (solution (id robotech))))
(defrule conclude-voltron
   (answer (question theme) (value $? giant-robots $?))
   => (assert (solution (id voltron))))
(defrule conclude-transformers
   (answer (question theme) (value $? giant-robots $?))
   => (assert (solution (id transformers))))
(defrule conclude-spiral-zone
   (answer (question theme) (value $? post-apocalyptic $?))
   => (assert (solution (id spiral-zone))))
(defrule conclude-exosquad
   (answer (question theme) (value $? space $?))
   => (assert (solution (id exosquad))))
(defrule conclude-silverhawks
   (answer (question theme) (value $? space $?))
   => (assert (solution (id silverhawks))))
(defrule conclude-thundarr
   (answer (question theme) (value $? swords-and-sorcery $?))
   => (assert (solution (id thundarr))))
(defrule conclude-he-man
   (answer (question theme) (value $? swords-and-sorcery $?))
   => (assert (solution (id he-man))))
(defrule conclude-conan
   (answer (question theme) (value $? swords-and-sorcery $?))
   => (assert (solution (id conan))))
(defrule conclude-gi-joe
   (answer (question theme) (value $? military-and-law $?))
   => (assert (solution (id gi-joe))))
(defrule conclude-mask
   (answer (question theme) (value $? military-and-law $?))
   => (assert (solution (id mask))))
(defrule conclude-cops
   (answer (question theme) (value $? military-and-law $?))
   => (assert (solution (id cops))))
(defrule conclude-galaxy-rangers
   (answer (question theme) (value $? cowboys $?))
   => (assert (solution (id galaxy-rangers))))
(defrule conclude-bravestarr
   (answer (question theme) (value $? cowboys $?))
   => (assert (solution (id bravestarr))))

;; something else - what do you want to see
(defrule conclude-magic-school-bus
   (answer (question educational) (value yes))
   => (assert (solution (id magic-school-bus))))
(defrule conclude-captain-planet
   (answer (question educational) (value yes))
   => (assert (solution (id captain-planet))))
(defrule conclude-bionic-six
   (answer (question educational) (value no))
   => (assert (solution (id bionic-six))))
(defrule conclude-mighty-max
   (answer (question educational) (value no))
   => (assert (solution (id mighty-max))))
(defrule conclude-jonny-quest
   (answer (question educational) (value no))
   => (assert (solution (id jonny-quest))))
(defrule conclude-reboot
   (answer (question want-to-see) (value computers))
   => (assert (solution (id reboot))))
(defrule conclude-jem
   (answer (question want-to-see) (value outrageous))
   => (assert (solution (id jem))))
(defrule conclude-skeleton-warriors
   (answer (question want-to-see) (value undead))
   => (assert (solution (id skeleton-warriors))))
(defrule conclude-mummies-alive
   (answer (question want-to-see) (value undead))
   => (assert (solution (id mummies-alive))))
(defrule conclude-david-the-gnome
   (answer (question want-to-see) (value understandable))
   => (assert (solution (id david-the-gnome))))
(defrule conclude-inhumanoids
   (answer (question awesome-way) (value yes))
   => (assert (solution (id inhumanoids))))
(defrule conclude-aeon-flux
   (answer (question awesome-way) (value no))
   => (assert (solution (id aeon-flux))))
