Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797874770;
	b=3qmWKeBwT1G2VgIGAaTRsnsl8kRlwh1eIR7H7sUOM6WYwQdjB0CnyxwSKOQyTqV3nMdA
	 2zrtl/HlauaJwsHOIPNStb/qHqs/Kq7ynTl8Cv9OVNL2QRTI27aXijpswNf33HHQcSuuK
	 aOua/tEkcqTe9dwEPWG7bMHO0FVPy/vQ0E/GmaO4IQ9CKdiZqNU3Dl+XYN+Ee2acvxZJh
	 I1/wnmetOqJRsKb+HCuLVWd/WNEHy1SoJvZ+o5e1yFZi0+FekiEfAj9OAzTYfDsPsWTLn
	 ZYbTzfpMZQk18DLva8nM/R0StQ8wD1UD4J1TxqjXJMlJj8+UA3BLlJ3jDMt/sP8MqKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874770;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=eqYxJaUU8GB0GkuiYU0F01+A8hwhflFt0ZtAPeNgkfg=;
	b=N2DdPXI+bguY0++xPSDk+ie/+2jw9cLKQvmEd/gjREzBlwBkIDq/qeo0mRzdCBt9cb9+
	 gk4JRaxzVJrOwjQ+1o0Fl8gZ9JZJdJRvsTpqDKN6wJWxdCPuz1+iAbngqAc2N93mzIy/6
	 wkOieHF0B+yz2qy/wBtCvnw7rUN0uBm64PSsR1YqCGH7JdFMyeKFT12LqJLhkC4FL8XQ7
	 RylgoPuzap23il+6JZsgL7NardS748AtQ0w6VNuulkVlQ2QCLmahu4ra5SzD+AByg1Wjc
	 /TYdwNadjKr+h1nxP1d7Z3D5EM0yZmB+gCfUXEARFH+8QbP4mxCDmeeewbqfMsT8Ryw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=cSO2PxPh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.4
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010004.outbound.protection.outlook.com [52.101.61.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19B4861464BB;
	Mon, 21 Dec 2026 17:39:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19B4861464BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=cSO2PxPh
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nAya0acEA1geGAnEWHinAsUh6gj5xk2Sy2tgg4JU7dadVS9x4V2wdwuMCpjDZLIuhrWCrUN4CPTyXQepjbahCdiYk8Ft5/SGy87xRA7ITfFxGUUa4c4ZsDcmmuJVkL3wzkQ0q47G/gWwcxFejzxBI+isD03vptjKoGX20CHE2x23sl1rawfjPMGXfboiTafKZaIZ5JpE5oN7YVYq4gn0A7QeVTLIVGSO8xpqZaVQMLtfLaNPzDEVnRQAczwBvGDwsZ0ELDbGw71BfwoJeuOfSNqskapkEqxCdqvyprEbBPsOyeq4+hZKZvYK7oFfZ3EdXDRmQ7Pu95LRdJsRM1hCIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eqYxJaUU8GB0GkuiYU0F01+A8hwhflFt0ZtAPeNgkfg=;
 b=D3cPdHD8ocKYjTbNKSsCqYUF6H2Hj/3im/fZb43g4bfecOcBTxkXXakmC++FYpx4wQ8m7BkNPhITQNursbHw/4o5If2IJgn7HR+2yhkePbjInywNRk5Bjjvc1YjWlrDdAy/JJmoSF9RboW/ptB0/3iYE0HVHDM8P63Atri7M1lB/h6BOSqEnfx9KLiFHkCeytwl35qfsAIYblan1bsqEGEMTbsDAbXuMEi9nOFYZFKKV1QSecTcis/18LIdPhssDpKZGRcijiLfiVY27brBM6RMrdzjsTr+R/Pkvsp/BB8J+IndtXbg5m9V4+7rSKEA+bDgJQvw4nXSNQ0S6N6W2ug==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eqYxJaUU8GB0GkuiYU0F01+A8hwhflFt0ZtAPeNgkfg=;
 b=cSO2PxPhrO/jMjD0ipCe9fLbt3A20nXQsJsL+nGo7rRPVjO7jOp0Je1tF4QQ6zoCUHV4ERpxdNT4j0t9al0Rncj5ch4Dy846Yqba31YATCzvp3hhkqR65lKyES6/g6erU6Zv4hSNhMnNniRFQ0M+s0gK/Z8ULzW2ZaNlBAQVUvI=
Received: from BN9PR12MB5259.namprd12.prod.outlook.com (2603:10b6:408:100::17)
 by SJ0PR12MB6710.namprd12.prod.outlook.com (2603:10b6:a03:44c::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 17:39:24 +0000
Received: from BN9PR12MB5259.namprd12.prod.outlook.com
 ([fe80::122c:cca7:c2b3:90ed]) by BN9PR12MB5259.namprd12.prod.outlook.com
 ([fe80::122c:cca7:c2b3:90ed%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 17:39:24 +0000
From: "Garg, Shivank" <shivankg@amd.com>
To: "pfalcato@suse.de" <pfalcato@suse.de>, "david@kernel.org"
	<david@kernel.org>, "broonie@kernel.org" <broonie@kernel.org>,
	"greg@kroah.com" <greg@kroah.com>, "graf@amazon.com" <graf@amazon.com>,
	"ankur.a.arora@oracle.com" <ankur.a.arora@oracle.com>, "ljs@kernel.org"
	<ljs@kernel.org>, "arnd@arndb.de" <arnd@arndb.de>
CC: "sashal@kernel.org" <sashal@kernel.org>, "vbabka@kernel.org"
	<vbabka@kernel.org>, "linux-next@vger.kernel.org"
	<linux-next@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "rppt@kernel.org" <rppt@kernel.org>,
	"akpm@linux-foundation.org" <akpm@linux-foundation.org>
Subject: Re: linux-next: build failure after merge of the char-misc tree
Thread-Topic: linux-next: build failure after merge of the char-misc tree
Thread-Index: AQHdkWbZFEM52qidGUWGcUdb8/WMsLdnwZ8A
Date: Mon, 21 Dec 2026 17:39:23 +0000
Message-ID: <49a7382d95c06a96d1f537f80cfa27ec36686c00.camel@amd.com>
References: <aylRLzGVXHE_k7th@sirena.org.uk>
In-Reply-To: <aylRLzGVXHE_k7th@sirena.org.uk>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BN9PR12MB5259:EE_|SJ0PR12MB6710:EE_
x-ms-office365-filtering-correlation-id: 3c7c46b7-ddf0-4cc4-6682-08df5f895a4c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|7416014|10067099003|261028144727099003|261026140227099003|261026121527099003|261022105027099003|261021123027099003|261009223027099003|261021121427099003|261102124227099003|261102123227099003|56012099006|38070700021|11063799006|260925021911599003|260925022911599003|260925021311599003|22082099003|18002099003;
x-microsoft-antispam-message-info:
 8EnowgvTsGb9Vduxfvx8OWQdWJHF102GjAr0eZjv3HwcoVL9bSmw2hhgSclBo7NdIGyFQAm/NYqGRo/z8HrQz3hrCr8Q9tEbvCbHGZnbBuXWBVcBr3tv49suhOCorlz2ACChx0PflDOUDUWrJSPGTs0DxOgJZSAKygLIMO/Wa2eb398F/HQzsHjFi3UDI+Uuvh+DHmNy/deyUMk7nd+aDiao4qXzlJ04bcb963nsC1dbfJyp8X23gbJeMEmbGCG7y9hcKjXoRaR3hy2zKFuO9Z/7ewwUH/SlYbMCt/xUgAXqCiWHuRUq/iG//2mVcF1/M9LruNbCSqaTBhspsdkx9CI6D4+/YEKdsT2zYiaFSw8rTZT27CY71YUPzIxPyoWnEiIBMv0F9brttrUcJ/adgj6WJNteVfhump4HulbhaTLTdTlWD96QdRN4IffVHw7Tq5NP9tCOchUC9tG3EKBh8loDPr8TDBEPpCDX4t06YSLCur0r4f35c9HbNyVK+f1wV6A5XJxf8mMYFHsl6QPdiYTCqWb4cDu/tjDwCP6o+fb86j4IoJOHAXBKzkJsmse2lVuhOjz2n7RVvvicCO2T38mGCUCuHsqH68cqJ05U4IQnUyfObndWAd5wV2fsR92qzeDauwfNKoyySk4GY3GKYtJDZ9Kl1xFWxQ7OSJ56yLw=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN9PR12MB5259.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(7416014)(10067099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261021123027099003)(261009223027099003)(261021121427099003)(261102124227099003)(261102123227099003)(56012099006)(38070700021)(11063799006)(260925021911599003)(260925022911599003)(260925021311599003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?Z2xuSkk4MjB4M2p3SDRFTTBFZ015Qm9MbDQvcVJZMFA0NnU4MnlESXdES2ZR?=
 =?utf-8?B?K1VWeVpSeXNvMjhvaENxOStGQW1OTG95blhXM1ZNWldyMHZuQVkvL0xaWUw0?=
 =?utf-8?B?K1pmT3Fwc28wdXhtTGUydEZ6c3ZKS3lEdnpoNG00WEd4cG5hWFViTUJNQW5U?=
 =?utf-8?B?Q2pNc29aOWtuZ3JwQ0pydk11LzNGUHE3WmdiY0JjMWVpMUNaTVJOUXppSGVr?=
 =?utf-8?B?SVUrVTJCbTNQdzY3S2JQUElwVTluOGF2ZjNySGdOdU9Kb01VQ2VRQS9Ld3Fv?=
 =?utf-8?B?WmdmZ2FINnlGRzJaZFRkTDNPQkZrVHNKVjhJZW5IcFQ1bVluYWJOK1QrTmxD?=
 =?utf-8?B?V25sTlZQS3Z5WFdEVEdyOUt1MnBXRStFV1oxUU5VQzN2YldHN2R5eVRqS2N4?=
 =?utf-8?B?WEU2Z0YzdHpMRzRrbTB3ckJsQ1FmNTFiTWVHZEd4SlBxdmtVWU8vSENZZmNh?=
 =?utf-8?B?dDhCdHA2U3BUVkxwcCtUV3JodGZaWjN0ZVFDT3RWVGFqbklRejREQWNWUnph?=
 =?utf-8?B?ODRQTFQ0SzkxWUxtWHNCNTEwN29EbjZVaU5FRFMrMHlhdzM0RDZQMlFiRXk1?=
 =?utf-8?B?Mjg5RnJ0aFp4b3owaGMvRW9mVmN4RnN4b2xLUDdTQndUR09SbkZGSGlhZ1A1?=
 =?utf-8?B?TnUrZU4rUTlSclhKVVgzMHc5TTZxc1k1c2UybUpOQXg3bkJUMWNDQXI0UG1u?=
 =?utf-8?B?bFZqWnJGSG9LUncyZVBwM3VZNVZtR3paVzVPSm9FU21MU1JMYVprU0dtUU0w?=
 =?utf-8?B?ZWRpWUFnSElLK09QMGF2SnBHeVREODVqMENqKzhMYk1qREVmUkx2eUVUcnJM?=
 =?utf-8?B?SWRIbzVLb29IbzdHWmpHUU1weGlZcnZldnpac2tnUDZXY0taa1dUVWtrM0tj?=
 =?utf-8?B?dHFPNzlTQk00MXlwWlk0NWYwcWg0WXBuMklmTHdLaDByMEo5ZEhMZ2w3L1Vh?=
 =?utf-8?B?cE90SFcydlQxTzFPWE1JdE1YSXNaVG8yUSsrR0FudjZJSzVlKzhuY0ZSaUJp?=
 =?utf-8?B?VEtWN3RwWmNVRGtNZktEY2hBUkVHRVBTSmw2YU4rRndidG55VmZQWVNRN1lH?=
 =?utf-8?B?OTlIazlOWHk0MDhBSzZzYnFqTUpJZXArMHkxZm94dWZ4SWw5UmlaUWp6T2RE?=
 =?utf-8?B?eUEwQ2p4RElXNWRBQkFSOHFCV3F3SzRWeHJmY3U1dTdhTHNRbXBXd09lSjMx?=
 =?utf-8?B?UG1seXFXYjNmdTZDUUhmMFhJRnVjR1dPeFoxbW9TZFFaREJhQ3Q3RHEwZDZU?=
 =?utf-8?B?NlRza3k3aHJ0TVFqT3hhYU1XSFFRbHJwMXFScmF0Uys3TzI1WlZ2ZjdFcTdD?=
 =?utf-8?B?S3Q0TDF2MGtFQjNOUjNCL0JGek5Wd1JSL2h4L0hOeHRxbjVTN0JXazdCWjVU?=
 =?utf-8?B?Ymg5MWhwcjB4cU9xK0Z0OTQ5RkRTcUZ5aEYwcURlRERRMzFjdGg2bzJPOC9V?=
 =?utf-8?B?akJRRzFXTVJQM3Y3dkZxK0w3OTk0NTF3Y1BKeGcvTm9NTUVKQ3JaTmhMUHdj?=
 =?utf-8?B?ZHNuN2xoaisybWJDZ2dESzE2eE9taDZ6MEc2N3k5QlY5S3hYMmVSSElHK2lO?=
 =?utf-8?B?bUsrZUIwR0ZKVVVUcU0vYlRMWkdORWdZTngzVVBDVk9SeXZLVXRCOGNJQ0Jq?=
 =?utf-8?B?Rnp4ZnNXaEF6dkp1UHpQZmdDSTZDTkVzQkc4ZThvK084cHI2MXNuRHhTWjJM?=
 =?utf-8?B?NjFVeXE3bThheGR1VHRLbVp1ZEsxRlR6eTJHa3o1QTdoVzVySytRamJZeUV1?=
 =?utf-8?B?amgrSE9xL0x6UmgvUUxMaWp1WUpNSllPa1pCYkI3eHI5OGJzc0Y1MDFQYkc4?=
 =?utf-8?B?M09lK1lvKzVxWXRnUGpaRElNRG1QUjdUZVRLaEZYaFY4OFhWYXl4ZHZ2bHZ3?=
 =?utf-8?B?YzIrcGV1V1haZnRlckN1UUM3Q2lKcXBqSkg0UmVGSW5ycUM4TXJXeXc0YXZK?=
 =?utf-8?B?b1J4OTNhcG9Mb29Vd0kzVXR1c1J5WU5YcUQ4VVpINUd6L3VGZTNtODZvSmho?=
 =?utf-8?B?bGEvcG84SU8zSkYvdjJwZCsweVVmd3llTnEwSmpUbE82L0o5ZW5ONTVDWVVu?=
 =?utf-8?B?RnhFaUJSNWE5NzZ1V2pmYmdnNDQ0cDFTYkNpY2RnamtFeE1TQkpUUmw2SHVH?=
 =?utf-8?B?aURiRWlVR3QzdzI4bk5uWE8welNnNUlKWjVWYVZRQjhLQkR1L0VsSFdDWWVr?=
 =?utf-8?B?T2gyWTFpaHU0Ui9yYno4dkt1b1BmeU5uMmRvczhoQlhLenFPem84UloyYlFS?=
 =?utf-8?B?TXd5SG0yNmxsMnduVzMzNXBzbmRVUERLemcxVTFxYmIrenNTdXJ5eFAyNTFC?=
 =?utf-8?B?dm1IbXZxN0wyQ1RtTTBkQmhkQmNRanNIblYrM3A0emZPUXJZU1dpQT09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <19DE20D49C2B9D409627F5F1D21F1D97@namprd12.prod.outlook.com>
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
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BN9PR12MB5259.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3c7c46b7-ddf0-4cc4-6682-08df5f895a4c
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 17:39:23.9968
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: OgNotodNViCdsC2G22EyA7HK1g9ft09BFuQPkwBpXrz+pcj5I/2kArOjExRCEbX9dus0hUBiGt5Rt3lpQOTFlQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB6710

T24gTW9uLCAyMDI2LTEyLTIxIGF0IDE2OjE3ICswMDAwLCBNYXJrIEJyb3duIHdyb3RlOg0KPiBI
aSBhbGwsDQo+IA0KPiBBZnRlciBtZXJnaW5nIHRoZSBjaGFyLW1pc2MgdHJlZSwgdG9kYXkncyBs
aW51eC1uZXh0IGJ1aWxkICh4ODZfNjQNCj4gYWxsbW9kY29uZmlnKSBmYWlsZWQgbGlrZSB0aGlz
Og0KPiANCj4gL3RtcC9uZXh0L2J1aWxkL2RyaXZlcnMvdmlydC9uaXRyb19lbmNsYXZlcy9uZV9t
aXNjX2Rldi5jOjQ1MDA6ODogZXJyb3I6IHVzZSBvZiB1bmRlY2xhcmVkIGlkZW50aWZpZXIgJ1BS
T0NFU1NfUEFHRVNfTk9OX1BSRUVNUFRfQkFUQ0gnDQo+ICA0NTAwIHwgICAgICAgICAgICAgICAg
ICAgICAgUFJPQ0VTU19QQUdFU19OT05fUFJFRU1QVF9CQVRDSCk7DQo+ICAgICAgIHwgICAgICAg
ICAgICAgICAgICAgICAgXg0KPiANCj4gQ2F1c2VkIGJ5IGNvbW1pdA0KPiANCj4gICAyZGJhOTcz
NTljZDc4IChuaXRyb19lbmNsYXZlczogQWRkIE5FX0FMTE9DX01FTU9SWSBpb2N0bCkNCj4gDQo+
IGludGVyYWN0aW5nIHdpdGggY29tbWl0DQo+IA0KPiAgIGJhOWVjMjEyZjU4MzkgKG1tL21lbW9y
eTogZHJvcCBQUk9DRVNTX1BBR0VTX05PTl9QUkVFTVBUX0JBVENIKQ0KPiANCj4gZnJvbSB0aGUg
bW0gdHJlZS4gIEkndmUgZml4ZWQgdGhpcyB1cCBpbiBhIHdheSB0aGF0IGJ1aWxkcyBiZWxvdyBi
dXQgSSdtDQo+IG5vdCBzdXJlIHRoYXQncyBhIGdvb2QgaWRlYSwgYW5kIHRoZSBjb21tZW50IGFi
b3ZlIHRoZSBmdW5jdGlvbg0KPiBkZWZpbml0ZWx5IG5lZWRzIGEgcmVmcmVzaCAtIHRoaXMgbmVl
ZHMgc29tZSBhdHRlbnRpb24uDQoNCkhpIE1hcmssDQoNClRoYW5rcywgdGhlIGZpeHVwIGxvb2tz
IHJpZ2h0IHRvIG1lIGFuZCBtYXRjaGVzIHdoYXQgSSBkaWQgaW4gYmE5ZWMyMTJmNTgzLg0KDQpT
YXNoYSBwb3N0ZWQgYSBzbGlnaHRseSBkaWZmZXJlbnQgdmVyc2lvbiBbMV0gYW5kIHdpdGggdGhl
IGNvbW1lbnRzIGZpeGVkDQppbiBbMV0uICBJJ2QgY29tYmluZSB5b3VyIElTX0VOQUJMRUQoQ09O
RklHX1BSRUVNUFRJT04pIGNoZWNrIHdpdGggU2FzaGEncw0KY29tbWVudCBhbmQgZHJvcHBpbmcg
dGhpcyBzZW50ZW5jZSBmcm9tIGNvbW1lbnQ6DQoNCiAgKiBQUkVFTVBUX0RZTkFNSUMgdGhlIG1v
ZGVsIGNvbWVzIGZyb20gdGhlIGNvbW1hbmQgbGluZSwgc28gdGhpcyBhc2tzIGF0IHJ1bg0KICAq
IHRpbWUgcmF0aGVyIHRoYW4gdGVzdGluZyBhIGNvbmZpZyBzeW1ib2wuDQoNCldlIGRvbid0IG5l
ZWQgcHJlZW1wdF9tb2RlbF9wcmVlbXB0aWJsZSgpIGNoZWNrIGFuZCBDT05GSUdfUFJFRU1QVElP
TiBjaGVjayBpcw0Kc3VmZmljaWVudCBiZWNhdXNlIFBSRUVNUFRfRFlOQU1JQyBrZXJuZWwgYWxz
byBoYXZlIENPTkZJR19QUkVFTVBUSU9OIHNldC4NCg0KWzFdIGh0dHBzOi8vbG9yZS5rZXJuZWwu
b3JnL2FsbC8yMDI2MTIyMDE0NDMzMy4yNjI1NjEyLTEtc2FzaGFsQGtlcm5lbC5vcmcNCg0KPiAN
Cj4gRnJvbSBiYjc2MWNhNWYxNzQ1YTZiNzE5MzdiYjZlNzViMTc0MjA1MGI5NDU1IE1vbiBTZXAg
MTcgMDA6MDA6MDAgMjAwMQ0KPiBGcm9tOiBNYXJrIEJyb3duIDxicm9vbmllQGtlcm5lbC5vcmc+
DQo+IERhdGU6IE1vbiwgMjEgRGVjIDIwMjYgMTY6MTI6MTkgKzAwMDANCj4gU3ViamVjdDogW1BB
VENIXSBuaXRyb19lbmNsYXZlczogRml4IHVwIG1lcmdlIHdpdGggbW0NCj4gDQo+IC90bXAvbmV4
dC9idWlsZC9kcml2ZXJzL3ZpcnQvbml0cm9fZW5jbGF2ZXMvbmVfbWlzY19kZXYuYzo0NTAwOjg6
IGVycm9yOiB1c2Ugb2YgdW5kZWNsYXJlZCBpZGVudGlmaWVyICdQUk9DRVNTX1BBR0VTX05PTl9Q
UkVFTVBUX0JBVENIJw0KPiAgNDUwMCB8ICAgICAgICAgICAgICAgICAgICAgIFBST0NFU1NfUEFH
RVNfTk9OX1BSRUVNUFRfQkFUQ0gpOw0KPiAgICAgICB8ICAgICAgICAgICAgICAgICAgICAgIF4N
Cj4gDQo+IFNpZ25lZC1vZmYtYnk6IE1hcmsgQnJvd24gPGJyb29uaWVAa2VybmVsLm9yZz4NCj4g
LS0tDQo+ICBkcml2ZXJzL3ZpcnQvbml0cm9fZW5jbGF2ZXMvbmVfbWlzY19kZXYuYyB8IDYgKy0t
LS0tDQo+ICAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDUgZGVsZXRpb25zKC0pDQo+
IA0KPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy92aXJ0L25pdHJvX2VuY2xhdmVzL25lX21pc2NfZGV2
LmMgYi9kcml2ZXJzL3ZpcnQvbml0cm9fZW5jbGF2ZXMvbmVfbWlzY19kZXYuYw0KPiBpbmRleCBl
MTMxNTAyNTYwNjgzLi41Yzg5MjExNjkzNDdkIDEwMDY0NA0KPiAtLS0gYS9kcml2ZXJzL3ZpcnQv
bml0cm9fZW5jbGF2ZXMvbmVfbWlzY19kZXYuYw0KPiArKysgYi9kcml2ZXJzL3ZpcnQvbml0cm9f
ZW5jbGF2ZXMvbmVfbWlzY19kZXYuYw0KPiBAQCAtNDQ5MywxMSArNDQ5Myw3IEBAIHN0YXRpYyBp
bnQgbmVfemVyb19zcGFuKHZvaWQgKmFyZywgc3RydWN0IHBhZ2UgKnBhZ2UsIHU2NCBvZmYsIHU2
NCBsZW4pDQo+ICAgKi8NCj4gIHN0YXRpYyB1bnNpZ25lZCBsb25nIG5lX3plcm9fc3Bhbl9wYWdl
cyh2b2lkKQ0KPiAgew0KPiAtCWlmIChwcmVlbXB0X21vZGVsX3ByZWVtcHRpYmxlKCkpDQo+IC0J
CXJldHVybiBORV9aRVJPX1NQQU5fUEFHRVM7DQo+IC0NCj4gLQlyZXR1cm4gbWluX3QodW5zaWdu
ZWQgbG9uZywgTkVfWkVST19TUEFOX1BBR0VTLA0KPiAtCQkgICAgIFBST0NFU1NfUEFHRVNfTk9O
X1BSRUVNUFRfQkFUQ0gpOw0KPiArCXJldHVybiBJU19FTkFCTEVEKENPTkZJR19QUkVFTVBUSU9O
KSA/IE5FX1pFUk9fU1BBTl9QQUdFUyA6IDE7DQo+ICB9DQo+ICANCj4gIC8qKg0KDQpXaXRoIGNv
bW1lbnRzIGZpeGVkDQoNClJldmlld2VkLWJ5OiBTaGl2YW5rIEdhcmcgPHNoaXZhbmtnQGFtZC5j
b20+DQoNCg0KVGhhbmtzLA0KU2hpdmFuaw0K
