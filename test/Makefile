.PHONY: sample clean

sample: sample.json

sample.json: sample.html ../chat2json
	python ../chat2json sample.html > sample.json

clean:
	rm -f sample.json
