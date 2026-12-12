Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.34.181.151
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797108447;
	b=lSodNxjN3mi3iavjgLBB8JFcZ2dAWuyxeoKV9/W0DW734JK8T5q6ymgxBrus5mRywzIl
	 gRMA/dgexK4m588feihcGdIjE9uPA/M1+TuwaIpdj1BmJ9MGvm9W6rJvY4FICp7ldcVtd
	 esY9RrS8VMmU0/Nee/rSGiCrR8AHhnORJ3p4i+JSq3SOxEEzklb911cJaSjj+OXYPRh36
	 x73eVNy2KjGeYZWZdmkrCSD4zx7ClbzRM3AZrD6VIv+Q+xVzAoic12z8jXyOI35xYVRhM
	 tQz3hUuJS37Lj5PpcJCf8O3Y2NzQvPHSKjY41nEWpsnfLG/jomwRe4cC1UsGxjlTX3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797108447;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=otQdQqXDLP+oDwC4M5PpFixtKD3GkfspwMAgBG9q+aQ=;
	b=zhYVs3ryLZmk4n0duPFBlhIdoFinqebyDj14g0rpvEKPzs5TRfYZyiDxeRQb57v8c95l
	 /6suRTvIs0E2sIiX4eiFTDigj4rZHBJci6WCEfQVccqVSlI8VDyWs+IVQEkxdHBJp16tX
	 luW2QL6oOoTB7xrUxxdCgwmX/Ktmgs+UEzd+PNhdtYxWZPdMLk9XpB9O96hTF3/YZJF3d
	 c9daQyuM7zOQAkLxtGQNP9bzMOqU3rHVw2L2G7r657jRmYaajUthCHzRlcBhkHv0yFZdp
	 M6WiZlG4jQ1wauwUQ4jkeNUfejSaBZqDV5st1RZ3+ITmif/6l/SxxkKzTVN0oV4ZpQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b="fH4TX/t8";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.34.181.151
Received: from pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.34.181.151])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3A4A606A31A;
	Sat, 12 Dec 2026 20:47:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3A4A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=fH4TX/t8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797108446; x=1828644446;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=otQdQqXDLP+oDwC4M5PpFixtKD3GkfspwMAgBG9q+aQ=;
  b=fH4TX/t88Q0jxZMCRs5SEjBlglriXWdBGdigULzZ0WI2pDL1izLPjmQk
   2WlpvJkIJhzPKZ9RKSsxYCy/vesXdztSF16mmB0T29nDEmyk5mduAwrbB
   5ik6AVJkHudZnil9XF4s3KzJ8m2MPDmwNslw0YBsbVdU5acfh9UqcCGL4
   qTsNZtKTdW+6uPdYcQJTaiSGIfR6uRhWeS4p7xZkA4g0o9EvXo0RlKf1v
   xZT9OAPptpGwJKA4GhQvdWxf1doW20+bjqwcr1nKkjA+W/DZwje1sO8Fy
   So84ndP4zlzShsYXdJKoAyRPcxbM5maYj4cDI/peMMgyUoNMlK4qf35JQ
   Q==;
X-CSE-ConnectionGUID: PNfXS5ZtTk+eiNbj7uBCfQ==
X-CSE-MsgGUID: LCqzSOK0Tui4ZCcYbSWfww==
X-IronPort-AV: E=Sophos;i="6.29,96,1794873600"; 
   d="scan'208";a="36780547"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 20:47:24 +0000
Received: from EX19MTAUWB002.ant.amazon.com [205.251.233.111:4192]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.42.165:2525] with esmtp (Farcaster)
 id cf84ad5e-065a-4cb1-995a-6ce9d47cb13f; Sat, 12 Dec 2026 20:47:24 +0000 (UTC)
X-Farcaster-Flow-ID: cf84ad5e-065a-4cb1-995a-6ce9d47cb13f
Received: from EX19EXOUWA002.ant.amazon.com (10.250.64.216) by
 EX19MTAUWB002.ant.amazon.com (10.250.64.231) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 20:47:23 +0000
Received: from SJ0PR08CU001.outbound.protection.outlook.com (10.250.64.168) by
 EX19EXOUWA002.ant.amazon.com (10.250.64.216) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57
 via Frontend Transport; Sat, 12 Dec 2026 20:47:23 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fiMl/bdL63x1uYr+tvKineoBTgouGp8SGQ2Kykqbc9/oX4tBZD5eC4T7tawJr8aJxCwU+9JEBhxGKdkEKNW3uiBPJovuO0WPKQY3NhcJaoQMc0g4KX3Kh8jAmzLDgU5W4HeEoxos4nLX1bANRI+RVsYTwFEt+O7ZEbDtRddn5KDqaBTYCqWrUL8lZ2jaaI389q8f/h8sHhxf7hv387lqOPb6UY+MJB5Kqa0d2XYYVOFUzAPD1404RkJV1QKIdNYNHyudR5KMluUZn/GMl9HXYXSQfS3WdRJaUkzW/jSoWWBsHluDYo69SiWDbW+C+wbpVa4SnC3Vjqa66w7ewKFbpg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=otQdQqXDLP+oDwC4M5PpFixtKD3GkfspwMAgBG9q+aQ=;
 b=Ktr1WDBce5/962gMAayaFqFj1sLKbaLf07ge2qCVGMfU4i3oAASLukRHu5jNCRuxF4P3ipuNgeKS0juio8AtAaVO1Qyq5IxtTyWtbQv6AG5yNB9KRjQVFNEVpB3+ahxnUJYC86FwhKiNQwZh8agOyiDOdw28tSHYTTeTh5QP9746YaL5crnv0UbpifsGzrmS74Tp9Tdunk2FJ5k8pFqLSPYP1+o8WMyNneUV77Wqa5rei/E0nlC2JhmO7tpSXzP9QIwjQuYAHXctfnVQh3taERgHod6pYX0q82dCqJhPGdsMuY71Hp7Ve5jjt1XZ3gjSyDzsAwbParX5EVl2NKwMhA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amazon.com; dmarc=pass action=none header.from=amazon.com;
 dkim=pass header.d=amazon.com; arc=none
Received: from BY3PR18MB4722.namprd18.prod.outlook.com (2603:10b6:a03:3c9::19)
 by SA1PR18MB4533.namprd18.prod.outlook.com (2603:10b6:806:1e0::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sat, 12 Dec
 2026 20:47:21 +0000
Received: from BY3PR18MB4722.namprd18.prod.outlook.com
 ([fe80::e307:5f61:2694:b219]) by BY3PR18MB4722.namprd18.prod.outlook.com
 ([fe80::e307:5f61:2694:b219%4]) with mapi id 15.21.0709.005; Sat, 12 Dec 2026
 20:47:21 +0000
From: "Farber, Eliav" <farbere@amazon.com>
To: Borislav Petkov <bp@alien8.de>
CC: Tony Luck <tony.luck@intel.com>, "Shenhar, Talel" <talel@amazon.com>,
	"linux-edac@vger.kernel.org" <linux-edac@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH 0/2] EDAC/mc: Add device-managed edac_mc_alloc() and
 edac_mc_add_mc()
Thread-Topic: [PATCH 0/2] EDAC/mc: Add device-managed edac_mc_alloc() and
 edac_mc_add_mc()
Thread-Index: AQHdinn8a5uU1HjCIk+9Ndv6vCk72Q==
Date: Sat, 12 Dec 2026 20:47:21 +0000
Message-ID: <BY3PR18MB4722AB57AEA07F010C8C3F22C6522@BY3PR18MB4722.namprd18.prod.outlook.com>
References: <20261212183112.11059-1-farbere@amazon.com>
 <20261212191622.GAax2dhu_aQ6eQ1uo_@fat_crate.local>
In-Reply-To: <20261212191622.GAax2dhu_aQ6eQ1uo_@fat_crate.local>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amazon.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BY3PR18MB4722:EE_|SA1PR18MB4533:EE_
x-ms-office365-filtering-correlation-id: 1046dcd9-86ac-403e-68e0-08df58911ea4
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|4143699003|11063799006|261021123027099003|261022105027099003|261021121427099003|38070700021|22082099003|18002099003|56012099006|261026140227099003|261026121527099003|261102123227099003|261028144727099003|10067099003;
x-microsoft-antispam-message-info: 7xCUbjTjpRE5YI7txT10cPxPuaiW4coLq7DvC7P2B2J8D8H6MAIcXQmqOAvwF5Dk47sbhy53/6ri37M8gCN8vGMI3MMKkBbbYmnUJguq8vui0NpwbPoQ2cDr1e5nllfPPEdjsOIa7vTLInfMHjl5IlrwED+fsGsoiZnafH6ZMF3EFBp5KSQNc42unpckOQIEsDdOVGa68G+cdTzgrpNPXPM5T9wKmkQFKuhMT/fDzRFsTSOIJaJMg7k2Nyr0AaoHecG2Rt7wOG1hZlHbK/pqir+1DlAP7G/Sd4bLPQkkrjfAZdvgliYlx5a0YyjfvcfarIjwzek9Uj29KUgJC5fuAfzfEFlqlO8iRA6oqTqF0O2eAe/7K+A8/tWAAO9CxZ6MFaIPAm0VFxMpyUseA4hlEmjK8UEFX2rG9SA7e4NbBA+sZDmW8whe8UnGosP+Rq8JOfnSUYISGPfw0ozepyOHFJPpVmOG8N7yAX/E7rIQNRq6YwojWNQuV72ODkHD+6YQ/sfuYAVv1tfrUBkkC4dFX2eL8uVhpjNSIPDRhuuVYlvezwxwV3PKLLz5ARiWA4tqdT4cLPnU9j297lmFibm83lwhp3P5QKANWTvUwQiCk0uQMRidrdvELmqi+F4Z8kCXN8sPXP+nQd8ebR+MTTAifQmWwxELGtHRRQQ3BROu2Mkqqtro2HJTXPjhszL8eFLzQ6KRfwkMcwlxrp5OKa+VY8Eam3DxtloqaY7peYHB5ZQ=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BY3PR18MB4722.namprd18.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(4143699003)(11063799006)(261021123027099003)(261022105027099003)(261021121427099003)(38070700021)(22082099003)(18002099003)(56012099006)(261026140227099003)(261026121527099003)(261102123227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?NTFWOUhkakU3SU9sOEtOT2poaWI0MjJuS3F5S1plc3ZyTDJZZG5KRkxMTkdi?=
 =?utf-8?B?NHR0TGp4VFJoN2hTOXY5c21ScmhTaDFFWVJwTjhocmREaEx3WEM4R1hjaTFP?=
 =?utf-8?B?ak10NEpkZ2F3Ymx4Nms4R3FSK2tQREZkeFpYUjl0S2ZHV3pnbHdsd0h0dWFR?=
 =?utf-8?B?NHF2VCtvWG4rbEQxN0dPc0J3dkdhU2I4djM1U0laNWtJbzkwbWZPd1lYcUJ4?=
 =?utf-8?B?VW15TGRHZitSY1ZxWEJ4Y0lQMUQxK2MvdlM1cmMzSVFXbWxEMlIyZU1GNVZO?=
 =?utf-8?B?SGttNGhGOVRFYnRadFFuOVZtV1ZnNG10RGdNWXQycE9Md0cyRnhVSGZPaDVx?=
 =?utf-8?B?RkdEZUc0MkJBcGhERmdXbG1RaFdoQnAvRnVhUzdUZXVVWC9sZDZCRWVUUTdx?=
 =?utf-8?B?bWNFbWpyODJleGxVTjlVbmo0QmwzRUs5R1F0NXkyRHdBNHF3VDNyeTNjdklk?=
 =?utf-8?B?M3MrNW8zRUZUZzc5RXRGT1NJODlpeVBvVFhyeUpOUEMrclVQeEI0eURMK2xC?=
 =?utf-8?B?azJLS0crUitRekIvLzM4Qi9RY0lvZFg5Y1JySm1Nd3pzM0EwalVzWUM5SUdk?=
 =?utf-8?B?VHQ2eXVzQlpJUXRVdTJGS29vR0NjcjF4Y2JzSUNRSmJ6N1V5MnBlMFZRd2pF?=
 =?utf-8?B?M0k2MFR1WlVlNm5BM1UrcGg0WFp0Nmo1TDFrSEpxSmpkdnhMditRbGtSYU56?=
 =?utf-8?B?OWVOMVVhTFZKblF3M3o5Z0FOemhlNEpvcVlGMUp1dTdqbzhaLzI3SVZkTDhl?=
 =?utf-8?B?K3JhN1RmSHpjdjVuYzI4eUlVUjVyS3A1QStoN0VIaTBYSGwwY3ZXUm9GOU14?=
 =?utf-8?B?cjlsaUN5M29ZS1EzSUE0clR0T1ppblBONG01WERJbU1lcmh1Q0xrK3pnSmln?=
 =?utf-8?B?Mm1PMU83bElHTHVGbTZmMjlmdlpoTUZBcFBBL3NVdWVqWitxZlFvRytPcXJB?=
 =?utf-8?B?bTMxd1VTblVBd0VVUFRIMWF3M2hLenp0d3dnaTN0ZSs2WUdEMGd5VlVqbTYx?=
 =?utf-8?B?cUFabXhqYytvdjVESGhEbUFWMy9qY2t2NzdiQWZ2K3hGaGlYcG1VRmR6b2Y3?=
 =?utf-8?B?OURsVW5ySTV1UlQ2M21aZkpQYU5jeTBtSFpMazVWMTBOS0FGQ3dFT2NFNXY3?=
 =?utf-8?B?TTVhaVdud2x6eGw4NU15Z0xvaktwWWNxdllNc3o5NTBpRlNrNmhJS3Izaytu?=
 =?utf-8?B?QjdDK2U5b1dCNHY1T05DNy9QK21Lc2M4VkpKSVk2TzVDUHZsc3Jva2lPK1Ja?=
 =?utf-8?B?UmRycUdQTmllMVBoNlkzM001Z1dsRnhVdlBMRTRxWWthcFFlKzdEVUlDWW5I?=
 =?utf-8?B?aDBBeFlLN1lQTlQrYjJoMkJoUFlXaldnR0NjM0ZwTlBIRUVqQTRaMFdVODhK?=
 =?utf-8?B?TnFlUVZPRTN1U2FReklmbnkxUzFlZ3YyMmw5SlZuTnkxMm5tT0tTdmtINGQw?=
 =?utf-8?B?Wm8vekR2STRJdnEyWU1tTEI5WDUzblFLOE11U2JlcjNJY3o4UUErQkFOS1I4?=
 =?utf-8?B?blRINmJhQWJOVEZicU1tZzluZkRTWFZ6dUJHYlBDRml1a2tOM01ZN0VreFNh?=
 =?utf-8?B?MnhsWG1GZm93SWVmcWlNcDJCUDlDR2NCbFdha0phUnRlc2gvbkJYZXI2VnMv?=
 =?utf-8?B?b2l6UmNuOVhJNk5PcWxSVlVOM0RFcXJTcGpuYUNwM0tSK3BRMnl2SU9sK2cz?=
 =?utf-8?B?cGFrQVJDNnlMQk40b0VOMzFJa3N0T3N3dUNzOGorUDJGRitDTzFndnQxY29v?=
 =?utf-8?B?RkJ4UVFXVWFISlZFUER4NFJ5ZEZXWVF4RG44SjlWU3diQXBYRDNLY256VGRv?=
 =?utf-8?B?aFlNbHZRcWl2dVd6NVpoam5hTE5KQnFzUWlPdG1sWDFyTktCc3ZQY3AySk1v?=
 =?utf-8?B?d3JNRjBRVXg4OWVLZ3ppaThWS29GdVd3Y0lIOFhoY0padUloVjRmUVZZKytD?=
 =?utf-8?B?dUpJUlk3d2kybTRJT0NmYnNiMkJwMmF0VktXVHBlbm1ybjFHeXF6dFp5eVd5?=
 =?utf-8?B?ajhYLzdQU2h1b1YzbC9ISDg2L2tNVXRSR0VEZFVocUNMWEpGUTlteFR3ZWFT?=
 =?utf-8?B?Vms2aE4xNFM4UUd2MVNxZzFsWHFXTHNFRVU0M3RyTDF1TDZBMlVrcHdDZXZt?=
 =?utf-8?B?WXJyaHdON0ZOSWV3S0ZZbFFkbkxnc2xsQXhrT0pQK0p0SEFMenNiVW56cUV2?=
 =?utf-8?B?TDlCeXorMm5mRnJTRzlWZ0VNMmFtZDdRQlpTV1l2d2dId2ZDTysvNHNSdDhB?=
 =?utf-8?B?VmpUYXlGUkFMRm11cnlSRytqTndUVy9YVUVyVFRkWnZ4ZW9XUUROcFpTQy9k?=
 =?utf-8?Q?Hka/WeZHwb2A1QqRUG?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: JFgcMxk99iLiNqPJ0Qtw14hOBe6z75D1tTYOm2TDTufgCUMzeu6jbSwcd753tj9pU7X5mJRsjXCG4lCCv6/XEw4s62tiwUYGLB6Fdlm4Cu0tW0EuJgb4rYQQi3VCJa4TrL4gonOeJW/J1KOIp8gPnTKMrs1wZxXhFqE/MkWOEMWHIkPunHLaNR/WoX+T3ivfhDhGSUF+Mox5HGnHA4mSoqEhOzGPN8jhs7enaM84qX2sOV0490PLlT9DV6CTmZOEj536AbGBpioma8GeCxkmQELp1vuxJ45gAOwJnW2eWoGRn4wjNXKc51kafXhG7v7xQZ0yl7rvlskWMTfr6YaQ2Q==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BY3PR18MB4722.namprd18.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1046dcd9-86ac-403e-68e0-08df58911ea4
X-MS-Exchange-CrossTenant-originalarrivaltime: 12 Dec 2026 20:47:21.6969
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 5280104a-472d-4538-9ccf-1e1d0efe8b1b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 7IdLTuwzEsy6a75XqY6SSFy7NuoNrsZKWVHnwQPquMW0sVUIRfpOE7mAJQAVnjmSiTHGYZ2FN0kjN/vM2zJhCg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR18MB4533
X-OriginatorOrg: amazon.com

T24gU2F0LCBEZWMgMTIsIDIwMjYgYXQgMDc6MTY6MDBQTSArMDAwMCwgQm9yaXNsYXYgUGV0a292
IHdyb3RlOg0KPiBPbiBTYXQsIERlYyAxMiwgMjAyNiBhdCAwNjozMToxMFBNICswMDAwLCBFbGlh
diBGYXJiZXIgd3JvdGU6DQo+ID4gVGhpcyBzZXJpZXMgYWRkcyBkZXZtX2VkYWNfbWNfYWxsb2Mo
KSBhbmQgZGV2bV9lZGFjX21jX2FkZF9tYygpLCB0aGUNCj4gPiBkZXZpY2UtbWFuYWdlZCB2ZXJz
aW9ucyBvZiBlZGFjX21jX2FsbG9jKCkgYW5kIGVkYWNfbWNfYWRkX21jKCksIGFuZA0KPiA+IHVz
ZXMgdGhlbSBpbiBhbF9tY19lZGFjLg0KPiA+IA0KPiA+IGFsX21jX2VkYWMgcmVnaXN0ZXJzIHR3
byBkZXZyZXMgYWN0aW9ucyBvZiBpdHMgb3duIGZvciB0aGlzLCBvbmUgdG8gZnJlZQ0KPiA+IHRo
ZSBtZW1fY3RsX2luZm8gYW5kIG9uZSB0byByZW1vdmUgaXQgZnJvbSB0aGUgRURBQyBjb3JlLiBJ
dCBpcyB0aGUgb25seQ0KPiA+IGRyaXZlciB0aGF0IGRvZXMsIHNvIGl0IGlzIHRoZSBvbmx5IG9u
ZSBjb252ZXJ0ZWQgaGVyZS4gVGhlIG90aGVyDQo+ID4gZHJpdmVycyBzdGlsbCBjYWxsIGVkYWNf
bWNfZGVsX21jKCkgYW5kIGVkYWNfbWNfZnJlZSgpIGZyb20gcmVtb3ZlKCkgYW5kDQo+ID4gZnJv
bSB0aGVpciBlcnJvciBwYXRocy4gSSBkaWQgbm90IHRvdWNoIHRoZW0uDQo+IA0KPiBJIGNhbiBr
aW5kYSBzZWUgdGhhdCBmcm9tIHRoZSBkaWZmcy4NCj4gDQo+IFdoYXQgSSBjYW5ub3Qgc2VlIGlz
IHRoZSAid2h5Ii4NCg0KVGhlIHdoeSBpcyB0aGUgdXN1YWwgb25lIGZvciBhIGRldm0gQVBJOiB0
aGUgZHJpdmVyIGRvZXMgbm90IGhhdmUgdG8NCnVuZG8gdGhlIGFsbG9jYXRpb24gYW5kIHJlZ2lz
dHJhdGlvbiBieSBoYW5kLCBzbyByZW1vdmUoKSBhbmQgdGhlIGVycm9yDQpwYXRocyBnZXQgc2hv
cnRlciBhbmQgY2Fubm90IG1pc3MgYSBzdGVwLg0KDQpGb3IgYWxfbWNfZWRhYyB0aGlzIHJlbW92
ZXMgaXRzIHR3byBwcml2YXRlIGRldnJlcyBjYWxsYmFja3MgKDIxIGxpbmVzDQpkZWxldGVkLCAz
IGFkZGVkKS4gVGhlIGhlbHBlcnMgYWxzbyBnaXZlIGZ1dHVyZSBkcml2ZXJzIGEgc2luZ2xlDQpw
cm9iZS10aW1lIGNhbGwgaW5zdGVhZCBvZiByZW1vdmUoKSBhbmQgZXJyb3ItcGF0aCBjbGVhbnVw
Lg0KDQpBbWF6b24gYWxzbyBoYXMgYW5vdGhlciBFREFDIG1lbW9yeSBjb250cm9sbGVyIGRyaXZl
ciwgZm9yIEREUjUsIHRoYXQNCmlzIG5vdCB1cHN0cmVhbSB5ZXQuIEl0IG9wZW4tY29kZXMgdGhl
IHNhbWUgdHdvIGNhbGxiYWNrcywgc28gaXQgd291bGQNCnVzZSB0aGVzZSBoZWxwZXJzIGFzIHdl
bGwuDQoNClRoYW5rcywNCkVsaWF2DQo=
