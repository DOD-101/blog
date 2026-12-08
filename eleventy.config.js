module.exports = function (eleventyConfig) {
  eleventyConfig.addPassthroughCopy("src/style.css");

  eleventyConfig.addCollection("posts", (collectionApi) => {
    return collectionApi.getFilteredByGlob("src/posts/*.md").reverse();
  });

  eleventyConfig.setChokidarConfig({
    usePolling: true,
    interval: 100,
  });

  return {
    dir: {
      input: "src/",
      output: "_site",
    },
  };
};
