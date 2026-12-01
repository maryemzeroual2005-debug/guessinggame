all: README.md

README.md: guessinggame.sh makefile
	echo "# Jeu de devinette en Bash (guessinggame)" > README.md
	echo "" >> README.md
	echo "Devinez combien de fichiers se trouvent dans le repertoire courant : \`bash guessinggame.sh\`" >> README.md
	echo "" >> README.md
	echo "- **Date et heure d'execution de make :** $$(date '+%Y-%m-%d %H:%M:%S')" >> README.md
	echo "- **Nombre de lignes de code dans guessinggame.sh :** $$(wc -l < guessinggame.sh | tr -d ' ')" >> README.md

clean:
	rm -f README.md

.PHONY: all clean
