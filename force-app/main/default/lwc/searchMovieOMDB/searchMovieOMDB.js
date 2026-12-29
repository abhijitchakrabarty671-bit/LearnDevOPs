import { LightningElement,track } from 'lwc';
import getmovies from '@salesforce/apex/SearchMoviebyOMDBApi.getmovies';
export default class SearchMovieOMDB extends LightningElement {
    @track typeValue;
    pgnoInput ="1";
    searchInput;
    delay = 5000;
    displayTimout;
    isResult = false;
    isLoading;
    @track searchResult =[];
    isModalOpen = false;
selectedMovie;

handlePosterClick(event) {
    const imdbId = event.target.dataset.id;

    this.selectedMovie = this.searchResult.find(
        movie => movie.imdbID === imdbId
    );

    this.isModalOpen = true;
}

closeModal() {
    this.isModalOpen = false;
    this.selectedMovie = null;
}


    get options() {
        return [
            { label: 'Movie', value: 'movie' },
            { label: 'Series', value: 'series' },
            { label: 'Episode', value: 'episode' },
        ];
    }

    handleTypeChange(event) {
        this.typeValue = event.detail.value;
    }
    handlepgNoInput(event)
    {
        this.pgnoInput = event.detail.value;
    }
    handleSearch(event){
        this.isLoading =  true;
        this.searchInput =event.detail.value;
         clearTimeout(this.displayTimout);
        this.displayTimout =  setTimeout(()=>{this.seachMovies();},this.delay);
        console.log('searchInput : ',this.searchInput);
    }
async seachMovies()
{
let searchOutput = await getmovies ({movieName : this.searchInput, searchType :this.typeValue, pageNumber : this.pgnoInput})
this.isResult = true;
this.isLoading = false;
    console.log('OUTPUT : ',JSON.stringify(searchOutput));
    if(searchOutput.Response ==="True")
    {
        this.searchResult = searchOutput.Search;
    }

}
}