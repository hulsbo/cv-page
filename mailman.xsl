<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="3.0" exclude-result-prefixes="#all">

	<xsl:output method="html" html-version="5" encoding="UTF-8" indent="yes"/>

	<xsl:mode on-no-match="shallow-copy"/>

	<xsl:template match="/">
		<xsl:apply-templates select="curriculumVitae"/>
	</xsl:template>

	<xsl:template match="curriculumVitae">
		<html class="bg-blue-100">
			<head>
				<title>
					<xsl:value-of select="meta/title"/>
				</title>
				<meta charset="UTF-8"/>
				<meta name="viewport" content="width=device-width, initial-scale=1.0"/>
				<link rel="icon" type="image/x-icon" href="{meta/favicon/@href}"/>
				<link href="{meta/css/@href}" rel="stylesheet"/>
				<link rel="preconnect" href="https://fonts.googleapis.com"/>
				<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin="anonymous"/>
				<link
					href="https://fonts.googleapis.com/css2?family=Barlow+Condensed:ital,wght@0,100;0,200;0,300;0,400;0,500;0,600;0,700;0,800;0,900;1,100;1,200;1,300;1,400;1,500;1,600;1,700;1,800;1,900&amp;family=Bebas+Neue&amp;family=Press+Start+2P&amp;display=swap"
					rel="stylesheet"/>
			</head>
			<body class="flex-col justify-items-center lg:m-10 m-3">
				<div class="bg-blue-50 p-5 pt-10 shadow-lg rounded-md max-w-screen-lg">
					<!-- header -->
					<div class="header flex flex-wrap items-center px-12 pb-10 lg:justify-between justify-evenly gap-10 lg:gap-20">
						<div class="flex flex-col lg:flex-row items-center gap-4 lg:gap-12">
							<div class="image rounded-lg border-8 border-double border-emerald-700 w-36 overflow-hidden">
								<img src="{meta/photo/@src}"/>
							</div>
							<div class="flex flex-col lg:items-start items-center gap-1 lg:gap-0">
								<p class="font-extralight text-lg">
									<xsl:value-of select="personalInfo/name"/>
								</p>
								<p>
									<xsl:value-of select="personalInfo/role"/>
								</p>
							</div>
						</div>
						<div class="flex flex-col flex-nowrap gap-1">
							<div class="flex mb-1">
								<img class="mr-2 w-[18px]" src="./src/graphics/location.svg"/>
								<p class="hover:underline">
									<a href="{personalInfo/location/@href}" target="_blank">
										<xsl:value-of select="personalInfo/location"/>
									</a>
								</p>
							</div>
							<div class="flex mb-1">
								<img class="mr-2 w-[18px]" src="./src/graphics/linkedin.svg"/>
								<p>
									<a class="hover:underline" href="{personalInfo/linkedin/@href}" target="_blank">
										<xsl:value-of select="personalInfo/linkedin"/>
									</a>
								</p>
							</div>
						</div>
					</div>

					<div class="flex flex-col-reverse gap-3 lg:flex-row lg:gap-0">
						<!-- competences -->
						<div class="bg-emerald-950 rounded-md lg:rounded-r-none px-8 pt-2 pb-8 text-white lg:w-60 firstCol">
							<h2 class="text-lg tracking-widest uppercase my-5">
								<xsl:value-of select="competences/sectionTitle"/>
							</h2>
							<div class="flex flex-wrap gap-8">
								<xsl:for-each select="competences/competenceGroup">
									<div class="border-gray-500 border-2 border-dashed rounded-lg p-2 lg:p-0 flex-auto lg:border-none">
										<h2 class="mb-3 font-bold text-center lg:text-start">
											<xsl:value-of select="@name"/>
										</h2>
										<ul class="flex flex-col gap-1 items-center lg:items-start">
											<xsl:for-each select="item">
												<li>
													<xsl:apply-templates/>
												</li>
											</xsl:for-each>
										</ul>
									</div>
								</xsl:for-each>
							</div>
						</div>

						<!-- main column -->
						<div class="bg-slate-200 flex-1 rounded-md lg:rounded-r-md px-8 py-2 secondCol">
							<!-- profile -->
							<h2 class="text-lg tracking-widest uppercase my-5">
								<xsl:value-of select="profile/sectionTitle"/>
							</h2>
							<ul class="mb-5 list-inside flex flex-col gap-1">
								<xsl:for-each select="profile/highlight">
									<li class="flex gap-3">
										<img src="./src/graphics/check-mark-in-circle.svg" class="self-start mt-1"/>
										<xsl:apply-templates/>
									</li>
								</xsl:for-each>
							</ul>

							<!-- experience -->
							<div class="my-5">
								<h2 class="text-lg tracking-widest uppercase my-5">
									<xsl:value-of select="professionalExperience/sectionTitle"/>
								</h2>
								<xsl:for-each select="professionalExperience/position">
									<div>
										<div class="flex justify-between mb-1 mt-5 gap-4">
											<h2 class="font-extralight italic">
												<xsl:value-of select="title"/>
											</h2>
											<h2 class="font-extralight whitespace-nowrap">
												<xsl:value-of select="period"/>
											</h2>
										</div>
										<xsl:for-each select="summary/p">
											<p class="text-justify my-2">
												<xsl:apply-templates/>
											</p>
										</xsl:for-each>
										<xsl:if test="item">
											<ul class="flex flex-col gap-1 mb-2">
												<xsl:for-each select="item">
													<li class="flex gap-3">
														<img src="./src/graphics/bullet.svg" class="self-start mt-2"/>
														<span>
															<xsl:apply-templates/>
														</span>
													</li>
												</xsl:for-each>
											</ul>
										</xsl:if>
									</div>
								</xsl:for-each>
							</div>

							<!-- physical -->
							<div class="my-5">
								<h2 class="text-lg tracking-widest uppercase my-5">
									<xsl:value-of select="physicalOutdoor/sectionTitle"/>
								</h2>
								<ul class="flex flex-col gap-1 mb-2">
									<xsl:for-each select="physicalOutdoor/item">
										<li class="flex gap-3">
											<img src="./src/graphics/bullet.svg" class="self-start mt-2"/>
											<span>
												<xsl:apply-templates/>
											</span>
										</li>
									</xsl:for-each>
								</ul>
							</div>

							<!-- education -->
							<div class="my-5">
								<h2 class="text-lg tracking-widest uppercase my-5">
									<xsl:value-of select="education/sectionTitle"/>
								</h2>
								<xsl:for-each select="education/degree">
									<div>
										<div class="flex justify-between mb-1 mt-5 gap-4">
											<h2 class="font-extralight italic">
												<xsl:value-of select="title"/>
											</h2>
											<h2 class="font-extralight whitespace-nowrap">
												<xsl:value-of select="period"/>
											</h2>
										</div>
										<xsl:if test="issuer != ''">
											<h4>
												<xsl:value-of select="issuer"/>
											</h4>
										</xsl:if>
										<xsl:for-each select="summary/p">
											<p class="text-justify my-2">
												<xsl:apply-templates/>
											</p>
										</xsl:for-each>
									</div>
								</xsl:for-each>
							</div>
						</div>
					</div>
				</div>
			</body>
		</html>
	</xsl:template>

	<!-- keep simple inline markup from XML -->
	<xsl:template match="b">
		<b>
			<xsl:apply-templates/>
		</b>
	</xsl:template>

	<xsl:template match="i">
		<i>
			<xsl:apply-templates/>
		</i>
	</xsl:template>

</xsl:stylesheet>
