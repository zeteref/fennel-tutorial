local fennel = require("fennel")
table.insert(package.searchers or package.loaders, fennel.makeSearcher())
