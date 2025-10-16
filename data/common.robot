*** Variables ***

################ WEB UI #####################
${BASE_URL}           https://tmdb-discover.surge.sh
${BROWSER}            chrome
${DRIVER_PATH}        ${EXECDIR}/webriver/chrome/chromedriver.exe
${WAIT_ELEMENT}       15

############### API ###########################
${API_URL}            https://api.themoviedb.org/3
${API_KEY}            ${None}