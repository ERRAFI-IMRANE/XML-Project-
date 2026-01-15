<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <xsl:output method="html" />
    
    <xsl:template match="/">
        <html>
            <head>
                <title>Travel Agency</title>
                <link rel="stylesheet" type="text/css" href="style.css" />
                <script type="text/javascript" src="js.js"></script>
            </head>
            <body onload="main()">
                <h1>Travel Agency</h1>
                    
                    <div class="menu">
                        <a href="#" onclick="main()">Home</a>
                        
                        <div class="dropdown">
                            <button class="btn" onclick="showBulgaria()">Bulgaria</button>
                            <div class="dropdown-content">
                                <a href="#" onclick="showBansko()">Bansko</a>
                                <a href="#" onclick="showHisarq()">Hisarya</a>
                                <a href="#" onclick="showLeshten()">Leshten</a>
                            </div>

							<div class="header-actions">
								<a href="login.html" class="login-button">Login</a>
							</div>
                        </div>
                        
                        <div class="dropdown">
                            <button class="btn" onclick="showAbroad()">Abroad</button>
                            <div class="dropdown-content">
                                <a href="#" onclick="showGreece()">Greece</a>
                                <a href="#" onclick="showSpain()">Spain</a>
                                <a href="#" onclick="showMexico()">Mexico</a>
                            </div>
                        </div>
                        
                        <a href="#" onclick="showLists()">Passenger Lists</a>
                        
                    </div>
                    
                    <div class="sort">
                        <select name="sort" id="sort" onchange="newSelection()">
                            <option value="excursionContainer">Sort By</option>
                            <option value="excursionDescendingContainer">Price: High to Low</option>
                            <option value="excursionAscendingContainer">Price: Low to High</option>
                            <option value="excursionNameSortContainer">By Name</option>
                        </select>
                    </div>
                    
                    <xsl:apply-templates />
                    
            </body>
        </html>
    </xsl:template>
    
    <xsl:template match="/agency/catalog[@id='all']">
        <div id="excursionContainer">
            <xsl:for-each select="/agency/catalog/excursion">
                <div class="excursionInfo">
                    <p id="excName"><xsl:value-of select="name" /></p>
                    <p class="img"><img src="img/{@id}.jpg" /></p>
                    <ul id="info">
                        <li id="country">Country: <xsl:value-of select="/agency/countryList/country[@id=current()/@countryId]/@name" /></li>
                        <li id="region">Region: <xsl:value-of select="/agency/regionList/region[@id=current()/@regionId]/@name" /></li>
                        <li id="desc">Description: <xsl:value-of select="description" /></li>
                        <li id="dest">Destination: <xsl:value-of select="destination" /></li>
                        <li id="dates">Dates:
                            <ul>
                                <xsl:for-each select="dates/date">
                                    <li><xsl:value-of select="." /></li>
                                </xsl:for-each>
                            </ul>
                        </li>
                        <li id="price">Price: <xsl:value-of select="price" /> BGN</li>
                        <li id="program">Tourist Program: <xsl:value-of select="touristProgram" /></li>
                    </ul>
                    <div style="clear:both;"></div>
                </div>
            </xsl:for-each>
        </div>
    </xsl:template>
    
    <xsl:template match="/agency/catalog[@id='sortedAscending']">
        <div id="excursionAscendingContainer">
            <xsl:for-each select="/agency/catalog/excursion">
                <xsl:sort select="price" data-type="number" order="ascending" />
                <div class="excursionInfo">
                    <p id="excName"><xsl:value-of select="name" /></p>
                    <p class="img"><img src="img/{@id}.jpg" /></p>
                    <ul id="info">
                        <li id="country">Country: <xsl:value-of select="/agency/countryList/country[@id=current()/@countryId]/@name" /></li>
                        <li id="region">Region: <xsl:value-of select="/agency/regionList/region[@id=current()/@regionId]/@name" /></li>
                        <li id="desc">Description: <xsl:value-of select="description" /></li>
                        <li id="dest">Destination: <xsl:value-of select="destination" /></li>
                        <li id="dates">Dates:
                            <ul>
                                <xsl:for-each select="dates/date">
                                    <li><xsl:value-of select="." /></li>
                                </xsl:for-each>
                            </ul>
                        </li>
                        <li id="price">Price: <xsl:value-of select="price" /> BGN</li>
                        <li id="program">Tourist Program: <xsl:value-of select="touristProgram" /></li>
                    </ul>
                    <div style="clear:both;"></div>
                </div>
            </xsl:for-each>
        </div>
    </xsl:template>
    
    <xsl:template match="/agency/catalog[@id='sortedDescending']">
        <div id="excursionDescendingContainer">
            <xsl:for-each select="/agency/catalog/excursion">
                <xsl:sort select="price" data-type="number" order="descending" />
                <div class="excursionInfo">
                    <p id="excName"><xsl:value-of select="name" /></p>
                    <p class="img"><img src="img/{@id}.jpg" /></p>
                    <ul id="info">
                        <li id="country">Country: <xsl:value-of select="/agency/countryList/country[@id=current()/@countryId]/@name" /></li>
                        <li id="region">Region: <xsl:value-of select="/agency/regionList/region[@id=current()/@regionId]/@name" /></li>
                        <li id="desc">Description: <xsl:value-of select="description" /></li>
                        <li id="dest">Destination: <xsl:value-of select="destination" /></li>
                        <li id="dates">Dates:
                            <ul>
                                <xsl:for-each select="dates/date">
                                    <li><xsl:value-of select="." /></li>
                                </xsl:for-each>
                            </ul>
                        </li>
                        <li id="price">Price: <xsl:value-of select="price" /> BGN</li>
                        <li id="program">Tourist Program: <xsl:value-of select="touristProgram" /></li>
                    </ul>
                    <div style="clear:both;"></div>
                </div>
            </xsl:for-each>
        </div>
    </xsl:template>
    
    <xsl:template match="/agency/catalog[@id='nameSorted']">
        <div id="excursionNameSortContainer">
            <xsl:for-each select="/agency/catalog/excursion">
                <xsl:sort select="name" data-type="text" />
                <div class="excursionInfo">
                    <p id="excName"><xsl:value-of select="name" /></p>
                    <p class="img"><img src="img/{@id}.jpg" /></p>
                    <ul id="info">
                        <li id="country">Country: <xsl:value-of select="/agency/countryList/country[@id=current()/@countryId]/@name" /></li>
                        <li id="region">Region: <xsl:value-of select="/agency/regionList/region[@id=current()/@regionId]/@name" /></li>
                        <li id="desc">Description: <xsl:value-of select="description" /></li>
                        <li id="dest">Destination: <xsl:value-of select="destination" /></li>
                        <li id="dates">Dates:
                            <ul>
                                <xsl:for-each select="dates/date">
                                    <li><xsl:value-of select="." /></li>
                                </xsl:for-each>
                            </ul>
                        </li>
                        <li id="price">Price: <xsl:value-of select="price" /> BGN</li>
                        <li id="program">Tourist Program: <xsl:value-of select="touristProgram" /></li>
                    </ul>
                    <div style="clear:both;"></div>
                </div>
            </xsl:for-each>
        </div>
    </xsl:template>

    <xsl:template match="/agency/catalog[@id='greece'] | /agency/catalog[@id='spain'] | /agency/catalog[@id='mexico'] | /agency/catalog[@id='bansko'] | /agency/catalog[@id='hisarq'] | /agency/catalog[@id='leshten']">
        <div>
            <xsl:attribute name="id">
                <xsl:choose>
                    <xsl:when test="@id='greece'">GreeceContainer</xsl:when>
                    <xsl:when test="@id='spain'">SpainContainer</xsl:when>
                    <xsl:when test="@id='mexico'">MexicoContainer</xsl:when>
                    <xsl:when test="@id='bansko'">BanskoContainer</xsl:when>
                    <xsl:when test="@id='hisarq'">HisarqContainer</xsl:when>
                    <xsl:when test="@id='leshten'">LeshtenContainer</xsl:when>
                </xsl:choose>
            </xsl:attribute>
            
            <xsl:variable name="filterType" select="@id" />
            
            <xsl:for-each select="/agency/catalog/excursion">
                <xsl:if test="($filterType='greece' and @countryId=2) or 
                              ($filterType='spain' and @countryId=3) or 
                              ($filterType='mexico' and @countryId=4) or 
                              ($filterType='bansko' and @regionId=1) or 
                              ($filterType='hisarq' and @regionId=2) or 
                              ($filterType='leshten' and @regionId=3)">
                    
                    <div class="excursionInfo">
                        <p id="excName"><xsl:value-of select="name" /></p>
                        <p class="img"><img src="img/{@id}.jpg" /></p>
                        <ul id="info">
                            <li id="country">Country: <xsl:value-of select="/agency/countryList/country[@id=current()/@countryId]/@name" /></li>
                            <li id="region">Region: <xsl:value-of select="/agency/regionList/region[@id=current()/@regionId]/@name" /></li>
                            <li id="desc">Description: <xsl:value-of select="description" /></li>
                            <li id="dest">Destination: <xsl:value-of select="destination" /></li>
                            <li id="dates">Dates:
                                <ul>
                                    <xsl:for-each select="dates/date">
                                        <li><xsl:value-of select="." /></li>
                                    </xsl:for-each>
                                </ul>
                            </li>
                            <li id="price">Price: <xsl:value-of select="price" /> BGN</li>
                            <li id="program">Tourist Program: <xsl:value-of select="touristProgram" /></li>
                        </ul>
                        <div style="clear:both;"></div>
                    </div>
                </xsl:if>
            </xsl:for-each>
        </div>
    </xsl:template>
    
    <xsl:template match="/agency/passangersList">
        <div id="passangersContainer">
            <xsl:for-each select="/agency/catalog/excursion">
                <h3><xsl:value-of select="name" /></h3>
                <xsl:variable name="excId" select="@id" />
                <xsl:for-each select="dates/date">
                    <h5>Date: <xsl:value-of select="." /></h5>
                    <xsl:variable name="date" select="." />
                    <ul>
                        <xsl:for-each select="/agency/passangersList/passanger[excursionId=$excId and excDate=$date]">
                            <li><xsl:value-of select="firstName" />&#160;<xsl:value-of select="lastName" /></li>
                        </xsl:for-each>
                    </ul>
                </xsl:for-each>
            </xsl:for-each>
        </div>
    </xsl:template>
    
</xsl:stylesheet>