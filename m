Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.22
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796118369;
	b=I6clLD3GbReb4IgPNpvuLO93vJE5n1GKHQHBX+Zn0h2V5seaSdQT/xbFdcanye9lSw9U
	 Jvl/7ZiAtFoywJQD3s+yXXzl5fEQU1nVRaRUWPsNfSnH6x7fNJ5Wo9PsBq/m6RUZIqYuw
	 pB3/n+ashdPAIwFaxKbQpxJp7Lkc9WnqIEALb/mBfB0Lxc1z4XuGqTPjApBs4y3vbhLdZ
	 rlX+nxYctJJI7g2alNhJpJg3IO8Kmaj9VKYhhGZIB6eb0rL2YtNc1aFjDfQL0XzE2qPVn
	 +d75JYxMXbQzzh7AdT5G3sxUH9RKzAkT8eDxSTyZaiuRW7Xc++pmBxkcDNnezhwG79Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796118369;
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
	bh=XHwqxFuM05sj+Mgp2U3en6D1692ZGddj5YTqc7BSudI=;
	b=u7R660eP1NiJ4fMkau+JrFXb/VMctOTUyA/37fUJwNpZEwcZrMytVoPBlGjsnhfyJb4Z
	 tAf71x0wktLBsB4/6rJ29mXJ/zbDUYFBzYWbAsTg9bvjqDI7lgsHd9pqtE7pky/eU3Dcd
	 AvT3T1g8fiE6uAsehDeNL4tEB/wr43fePBUMUayF33XRFUumxg7tZ0Na4q8zzKRo7bGzd
	 88M/LpI3n+lS7xG1bUXrztICuEbOEY48pJ9HFYshpBvPuDqmG3Avupl2/BU/2B8Y+TPoD
	 qUgNFGp+iww6p4IlcAfDvqn/h8zY7vZmqVfu6SXJ3ZboBIZrNcgkRVojSoFaCDFWyHA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=YHV6ngqu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.22
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012022.outbound.protection.outlook.com [40.107.200.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CD77606A336
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 09:46:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CD77606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=YHV6ngqu
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ujdjh/8SLlCXpH8ncfwI0KtcXg61VUY8yitel/m5d25SGC2mkDQ0gphJvTQdFMTkgHzIkul7qmnYVo7X+Vb/QhH3oDOSWCD0gLCwkhlwbkwHAmADLeIT4jp3BTMZ4E1giSWsa+5/JfRHcKpom2LfXvzQ8+77WRbhq3mGuLyRDHGLzjMN/g6PKMuztNEAQiADqVVFs1YAwLrQwypmMcnokDqQDa73lcoaYmS85Fopytch6qEgkQwIGesummhlkEhHVR5yJKZKtAO+Y7pgh24f+zZkGZgLcMi4/CVa45cb0jRwYRYEArLdhxV5CxlI11K19SkIPfVNY1wW+wz7v9QPjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XHwqxFuM05sj+Mgp2U3en6D1692ZGddj5YTqc7BSudI=;
 b=SZ6yaxs3Udlp8qErl1NLS3kmw0yJXzK7N13dBOyy8s+cFEox6NgjcmHc9PBFZpf5IB88VrlwYgCITuKy6vtyEDIizXPxx7qVX0874Aa9rtubHqQe6eROm8waK60xC43akEZYabPqVbJqJ1xCnMHRA/owvjN19xLiD76lr2jeGSppo4+giZFk/N2Ca2/ptIPlUZIe/IbGZKeYJDtOy053BFOwN1Xk+/iX5B7zSH9JShO2gvQR4GJheNmzQDp9/NoQhm7PtyFAqU+O8TwXc2PjV3lqsHiWtCSy3rGtUkn9oSkl397YsSJ/86qImS/VJ2YzVsKovDUjUJ5T8Mf/G2YXUA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XHwqxFuM05sj+Mgp2U3en6D1692ZGddj5YTqc7BSudI=;
 b=YHV6ngqukzgNfy7/B+Nz3tuoGUUKhoV1liuHE+0oTk7ojX0h3oZrBmGE8DZ4FawuBXj/mcwKb4TAfHULv+m4xQgUtrdRRBlLht9U7MlJWC6qzx0D4EQSkFQvwnjUEAsR6XqGBERgEWa2eMAuOmoCTcuPnwjhn5L0Z9puffgh/Xs=
Received: from BN9PR12MB5259.namprd12.prod.outlook.com (2603:10b6:408:100::17)
 by CY8PR12MB7217.namprd12.prod.outlook.com (2603:10b6:930:5b::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 09:46:04 +0000
Received: from BN9PR12MB5259.namprd12.prod.outlook.com
 ([fe80::122c:cca7:c2b3:90ed]) by BN9PR12MB5259.namprd12.prod.outlook.com
 ([fe80::122c:cca7:c2b3:90ed%6]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 09:46:04 +0000
From: "Garg, Shivank" <shivankg@amd.com>
To: "ravis.opensrc@gmail.com" <ravis.opensrc@gmail.com>
CC: "ying.huang@linux.alibaba.com" <ying.huang@linux.alibaba.com>,
	"riel@surriel.com" <riel@surriel.com>, "usama.arif@linux.dev"
	<usama.arif@linux.dev>, "david@kernel.org" <david@kernel.org>,
	"mhocko@suse.com" <mhocko@suse.com>, "joshua.hahnjy@gmail.com"
	<joshua.hahnjy@gmail.com>, "rientjes@google.com" <rientjes@google.com>,
	"kinseyho@google.com" <kinseyho@google.com>, "kmanaouil.dev@gmail.com"
	<kmanaouil.dev@gmail.com>, "lance.yang@linux.dev" <lance.yang@linux.dev>,
	"weixugc@google.com" <weixugc@google.com>, "liam@infradead.org"
	<liam@infradead.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "gourry@gourry.net" <gourry@gourry.net>,
	"jannh@google.com" <jannh@google.com>, "Rao, Bharata Bhasker"
	<bharata@amd.com>, "byungchul@sk.com" <byungchul@sk.com>, "rppt@kernel.org"
	<rppt@kernel.org>, "dev.jain@arm.com" <dev.jain@arm.com>, "surenb@google.com"
	<surenb@google.com>, "fvdl@google.com" <fvdl@google.com>,
	"matthew.brost@intel.com" <matthew.brost@intel.com>, "rakie.kim@sk.com"
	<rakie.kim@sk.com>, "harry@kernel.org" <harry@kernel.org>,
	"apopple@nvidia.com" <apopple@nvidia.com>, "ziy@nvidia.com" <ziy@nvidia.com>,
	"vbabka@kernel.org" <vbabka@kernel.org>, "linux-mm@kvack.org"
	<linux-mm@kvack.org>, "ljs@kernel.org" <ljs@kernel.org>,
	"linmiaohe@huawei.com" <linmiaohe@huawei.com>, "akpm@linux-foundation.org"
	<akpm@linux-foundation.org>, "joannelkoong@gmail.com"
	<joannelkoong@gmail.com>
Subject: Re: [PATCH v3 0/3] mm/rmap: batch the unmap of large folios during
 migration
Thread-Topic: [PATCH v3 0/3] mm/rmap: batch the unmap of large folios during
 migration
Thread-Index: AQHdfYv+t6pVMGPrNEeWmPwbbof5d7dHEFqAgADmGoA=
Date: Tue, 1 Dec 2026 09:46:04 +0000
Message-ID: <ce3acf3fe914950ad80fb66e14b3f2864f405cd6.camel@amd.com>
References: <20261126-migrate-rmap-batch-v3-0-4112998fb472@amd.com>
	 <20261130200227.82773-1-ravis.opensrc@gmail.com>
In-Reply-To: <20261130200227.82773-1-ravis.opensrc@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BN9PR12MB5259:EE_|CY8PR12MB7217:EE_
x-ms-office365-filtering-correlation-id: 36624467-05f2-44b3-9817-08df4f8feaa1
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|7416014|376014|23010399003|1800799024|4143699003|22082099003|18002099003|11063799006|10067099003|56012099006|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261021121427099003|261009223027099003|261102123227099003|38070700021;
x-microsoft-antispam-message-info:
 0hNOogx9sFZIK+cv6N7zJw5Cz2Xw0WYbuWoZmY5hEbL6CdjMoVEKAEdlCFh+GP3V6tgbIJ6zGZLtC3qrn7FzSRd5LyO+BboqPzxbceUcVEgHIqLzfpfzkoRoXy5Ylhn76hyAM6+WRETPSlOpS8BMEQ/7/n9VhkMX2biQPWj5Xi+d1mCvizyhz4cHIv5+JTSdWmMpppgDRJS+qWcai7A0hBCRLIsALJSgHAdhgAKQmvvjfgVd6rrQIR/MIySxDSdulR6QbF7nAbvHhFSNeO+GGl7phMrxKx3jj7vjQsXIaZ0sCqKGwJTYL3vrop2QQTZ4QAziBimUWF4xBM3J4GQHeZqRbRGGbL9Hudke8pBp/KeC5dL8bn26bI+3Od6k52aCOs22PqUNr7FXn6T/j04X7l9PRafxZZFzGfsKGnKI0eC1r5SN/mITE+1IzHC2GoiH4J1H8zr2nwpGkDMKloDqafHBW3t0nZCisI2kFPaiuqG0cneGpoAatlz/7L5Esq8lKiRBSkgl9JRuUYezPIk8av9i/v+wOoDf3GfZqKCcQAzdZvE75Iao3XqtnFSH3wPoO9Lgv5yPeGELj9VMGgJtvHb1GBoVHqjUR37oVwrMppKy0AOYL6ElXJtUyJhFzFsixi+t6fXZOMhxxLKPME0ag1OmdUtfpIeRRcDO/TbD9I6AirAGTel9+4slT0ZOq/MVJ+mNJQpxNlRkVYJoSarqIlsJhvBM9MdRegPwFfc+XJg=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN9PR12MB5259.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(7416014)(376014)(23010399003)(1800799024)(4143699003)(22082099003)(18002099003)(11063799006)(10067099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261021121427099003)(261009223027099003)(261102123227099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?bkVRQnlRYnlwa3FGV2VWdFFjalBIS2J5bk5BaXJXdGJXUVUxR1FSdlJSbFlN?=
 =?utf-8?B?bThhbDhSNFFzbEZlaGQ5OC94UmttejdJcEpHcVVyTXpHNnJDNWZSWldldmg5?=
 =?utf-8?B?MFJPYm40dHFqcGNnZWo4Z080NWJJT0VTQ0ZLK2VhcTVNWXZXZnUwemZlQnNn?=
 =?utf-8?B?cDFzUitrNHlwaGVkWlBJa2VjcndXSTZKZTg3RXJkWDhva2N2OU1ZUlJzUW5j?=
 =?utf-8?B?K2ZiSVdKWis5elh0NHBIMGs4bk5ramdkNXkvdGh4SHI2MmtMK09UNVJxSit5?=
 =?utf-8?B?ZnVhMlRXUjhQckViZmZvRC8xcDlDb0Z1NWgySnBkMjlTbVVrQWZhRDB6VVpB?=
 =?utf-8?B?bEwwb1c2bDQxeVNaWVZjTlNLeFJDZmFNUytpL1pkcDFEc1BndE1tcS82QzNp?=
 =?utf-8?B?WHJSd3IrK2FqeFJTUW4zcS94Qitpc1NITFZDMEZPZy9QdXJUcTRkNEZUbnhy?=
 =?utf-8?B?TUxEaTlja01vM09mU0ZkeW5GbG5jOXJmU2YrZTl0V0NuV0lPcFhCSGEzMzBH?=
 =?utf-8?B?clBjclQvWGIreUlrMEhlc3ZyeEkwN2tqREw5RVBaZzJWT0RzN1pvQnhadm94?=
 =?utf-8?B?OC8zd2JOTkJwdUY4QS9oNDRteDd0TU5HWW5VS3lsZUY1emFzMXpBMWVJcG9Q?=
 =?utf-8?B?NGJyeVlPZ2gwSWJCMk8zVTlWUmR2Tldra3ZZWGVCOGt6cXc0M1FlMm1nMlpD?=
 =?utf-8?B?aHV0MmtkS0NLRGM2YUc3emR0VitKN09VZHo3WWJFMTNSOFRDSjlkNThsRVdM?=
 =?utf-8?B?QU5JQng5WE5IOGU5bWIwSTJDWHpDdVF1SlByYU11WFVOY2NaREFlamdXTHlF?=
 =?utf-8?B?Z3Y0UGpBOFpMb2Q3UWpNWERhL2dsUTE3cVBEeWIyc3JRNDFzZGtwcXRvSmx2?=
 =?utf-8?B?YWpmWXE2Nmp0a0dMUDJyVm9SVkpndU9JelRMUVR1eWw5WXVTTXJDMFZmZlBN?=
 =?utf-8?B?NFBPNjhSRXhDdlFkOW5qWkk5S1NJdUpxNkRPNjFlMnc3MFdvWFh1QjVKdHdw?=
 =?utf-8?B?cENNYlMzOSt1NFo5SThLTVdkMVBUUmRLTEJHV1ZOZnQyNThOckovZEorUmZZ?=
 =?utf-8?B?clVaSGd3cnNKTTZSaTBBSlZ4clU1MUVqVlBVbTlQQ2NDTldYejJxL2l3UzBN?=
 =?utf-8?B?UjdKQi8rU1d0b01KemsraklCOTNmUitSTDNaWlo2di9wSzBrQUkxRUlqS3lC?=
 =?utf-8?B?ci9YYVVUeXhwbS8wSTlNbnBsV0xORVkwZjM2Um4rUmIrL3FpTnFNM21FQ3Rq?=
 =?utf-8?B?SzZIYXZmLy9aWHM5R3UyUjgvbVVIeDc2QlBHRU9Sb1F1dTQwS3hkenlIdkJJ?=
 =?utf-8?B?VGJNOTBWb3IrSFhPNGNlUXp5SWpqM1JTYkxxMExobExaLzNFMGdzZlBRK1Aw?=
 =?utf-8?B?MTNlNnJicEdiMHNnV1BrK2pPMEJ0ZmxZNGJFOVprblp2YjFBOFJEa2NoZUdK?=
 =?utf-8?B?blZYeEZPUzBaNytPRFZtLzBFd05tbGcvNWQxMWxHUlQyTVpML2VqWTJPM2h5?=
 =?utf-8?B?TGwrZnUzaTFUWm1nRDlhZVBvaVpRU1QzV1ZjdWMxQm5lazBHV2kra3d0K25J?=
 =?utf-8?B?NUFZdGhNR054UklaQll4dW1YbzdpMis4RElSQkZhV2hXNmtJZXlvVVE4dVpl?=
 =?utf-8?B?VEpEaE10eFJJUUcydnlwbkl2VnB2ZzdlZGdYOC9vWDIwSkdZUDZ4MlZGWVVp?=
 =?utf-8?B?SXNKclBmZjNCSDZlTXZSM2gzUGFPelh4TGpBVTltNGJXOTQ3SU9tRFNreXVG?=
 =?utf-8?B?SW95UGpYVFpBNEc1dDlwTW9KbHlyM0FTaExoN08yZ2cvWnY3RjFpOEw5QWlk?=
 =?utf-8?B?Tmk1ZEZKRU5hbUFZdmRHMml5dmR2MFFaWW5WWW9NRzVoUDBacEYxeklsTGVH?=
 =?utf-8?B?OWpIYmNVQkNaRHhBOWwwQmZweWREQjFOd0NPeHk3bzdXRFlrMWRONGZZTVhk?=
 =?utf-8?B?S1BaUTlVbCtBaDJHMmpKZG91RFlVMGxMeVRNV1VlcFEyMXorRTRxQkUyajlu?=
 =?utf-8?B?ckhWRXZiQUEvR1QvMmQ3VUtzWVRCUHNjKzhSYm5tUGRxcklYcXhxSCs1Njkz?=
 =?utf-8?B?OHpCU2ZuSmNjZFgzREpMR0JsczFYcUY5SVBmcitHR3BWUkFMQjU1Z3ByRDlX?=
 =?utf-8?B?cTBaMzVHT3gwOWtHK0NBcHNPNDhUTmJiWXRmVXlEV01wUGNuV2RxenFrc2l3?=
 =?utf-8?B?dFVEeUVjYjQwejRDQ3I3S1QyMzNiR3VacEwzM2t3dzB6TXJjRVFEOUdVMkxi?=
 =?utf-8?B?Qy9zcTVvcDFkSEdISHFBUlcyMklNSHV3Z3VDUnpQVXlScmthaFMvU2tpNmZ3?=
 =?utf-8?B?cmtqMEVpUnhoNUt0aklpbmVtRTN0d2JRcjhDQWViT2ZoZWREY2hxQT09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <3E01CC400D8A2B4BA630376A498D99B1@namprd12.prod.outlook.com>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 36624467-05f2-44b3-9817-08df4f8feaa1
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 09:46:04.4712
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 2J3FVhngnuRywz+W8Nd+F4NRysN2e3otnx7Q+Ln5aPoVx16uM6eW1Z1lEK2+NwOLcPsBtF2j87e4YOTLQcgYFQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7217

T24gTW9uLCAyMDI2LTExLTMwIGF0IDEyOjAyIC0wODAwLCBSYXZpIEpvbm5hbGFnYWRkYSB3cm90
ZToNCj4gT24gVGh1LCAyNiBOb3YgMjAyNiAwOTo1MzowMCArMDAwMCwgU2hpdmFuayBHYXJnIHdy
b3RlOg0KPiA+IFRoaXMgc2VyaWVzIGxldHMgdHJ5X3RvX21pZ3JhdGVfb25lKCkgY29udmVydCBh
IGJhdGNoIG9mIGNvbnNlY3V0aXZlIFBURXMNCj4gPiB0aGF0IG1hcCB0aGUgc2FtZSBsYXJnZSBm
b2xpbyBpbiBvbmUgZ28sIG1pcnJvcmluZyB3aGF0DQo+ID4gdHJ5X3RvX3VubWFwX29uZSgpIGFs
cmVhZHkgZG9lcywgd2l0aCBzb21lIHJlZmFjdG9yaW5nIG9uIHRoZSB3YXkuDQo+IA0KPiBIaSBT
aGl2YW5rLA0KPiANCj4gSSB0ZXN0ZWQgdjMgb24gYW4gQU1EIEVQWUMgc3lzdGVtLCBtaWdyYXRp
bmcgYmV0d2VlbiBEUkFNIGFuZCBDWEwNCj4gbWVtb3J5LiBUaGUgZ2FpbnMgaGF2ZSB0aGUgc2hh
cGUgb2YgeW91ciBaZW41IHRhYmxlLg0KPiANCj4gSG93IEkgdGVzdGVkDQo+IC0tLS0tLS0tLS0t
LQ0KPiAtIEFuIEFNRCBFUFlDIHN5c3RlbSB3aXRoIERSQU0gYW5kIGEgQ1hMIFR5cGUgMyBtZW1v
cnkgZXhwYW5kZXIsDQo+ICAgYm9vdGVkIHdpdGggbWl0aWdhdGlvbnM9b2ZmIGFzIGluIHlvdXIg
cnVucy4NCj4gLSBCYXNlIGtlcm5lbDogeW91ciBiYXNlLCBtbS1jb3JlIGZvci1uZXh0IDUxOGNi
Y2NiNThlNCB3aXRoIERldidzDQo+ICAgdjUgWzFdLiBFYWNoIHJlc3VsdCBjb21wYXJlcyBpdCB3
aXRob3V0IGFuZCB3aXRoIHYzLg0KPiAtIG1vdmVfcGFnZXMoKSBvZiAxIEdpQiBvZiBhbm9ueW1v
dXMgbWVtb3J5LCBvbmUgbVRIUCBzaXplIGF0IGEgdGltZSwNCj4gICBiZXR3ZWVuIERSQU0gYW5k
IENYTCBpbiBib3RoIGRpcmVjdGlvbnMuDQo+IC0gR0IvcyA9IDEgR2lCIC8gd2FsbCB0aW1lIG9m
IHRoZSBtb3ZlX3BhZ2VzKCkgY2FsbC4gRXZlcnkgd29yZCBpcw0KPiAgIGNoZWNrZWQgYWZ0ZXIg
ZWFjaCBtb3ZlLg0KPiANCj4gV2hhdCBJIHNhdw0KPiAtLS0tLS0tLS0tDQo+IE9uIHRoZSBiYXNl
IGtlcm5lbDoNCj4gDQo+ICAgZm9saW8gfCB3aXRob3V0IHYzIHwgd2l0aCB2MyAgICB8IGdhaW4g
ICAgfCB0cnlfdG9fbWlncmF0ZSgpIG1zDQo+ICAgLS0tLS0tKy0tLS0tLS0tLS0tLSstLS0tLS0t
LS0tLS0rLS0tLS0tLS0tKy0tLS0tLS0tLS0tLS0tLS0tLS0tDQo+ICAgNEsgICAgfCA0Ljc3IEdC
L3MgIHwgNC44MSBHQi9zICB8ICswLjkgJSAgfCA0Mi41IC0+IDQxLjYNCj4gICAxNksgICB8IDcu
MjggR0IvcyAgfCA4LjM2IEdCL3MgIHwgKzE0LjggJSB8IDM1LjIgLT4gMTkuNA0KPiAgIDY0SyAg
IHwgOS4xOCBHQi9zICB8IDExLjE4IEdCL3MgfCArMjEuOSAlIHwgMzQuNCAtPiAxNS4zDQo+ICAg
MjU2SyAgfCA5LjY2IEdCL3MgIHwgMTMuMjIgR0IvcyB8ICszNi45ICUgfCAzNi4xIC0+IDYuNA0K
PiAgIDFNICAgIHwgMTAuMTUgR0IvcyB8IDEzLjU0IEdCL3MgfCArMzMuNSAlIHwgMzIuOSAtPiA2
LjANCj4gICAyTSAgICB8IDE3LjYxIEdCL3MgfCAxNy4zMCBHQi9zIHwgLTEuNyAlICB8IDAuMzMg
LT4gMC4zMg0KPiANCj4gLSB0cnlfdG9fbWlncmF0ZSgpIHRpbWUgZHJvcHMgdGhlIHNhbWUgd2F5
IGFzIGluIHlvdXIgcHJvZmlsZS4NCj4gLSAyTSBpcyBQTUQtbWFwcGVkIGFuZCB1bmNoYW5nZWQg
d2l0aGluIG5vaXNlLg0KPiANCj4gV2l0aCB0aGUgY29weSBvZmZsb2FkZWQgdG8gRE1BLCB0aGUg
YmF0Y2hpbmcgbWF0dGVycyBtb3JlLCBhcyB5b3VyIHYyDQo+IGNvdmVyIGV4cGVjdGVkLiBGb3Ig
dGhpcyBJIHVzZWQgYW4gb2ZmbG9hZCBrZXJuZWw6IHRoZSBiYXNlIGtlcm5lbA0KPiBwbHVzIHlv
dXIgb2ZmbG9hZCBzZXJpZXMgdjYsIHdpdGggZGNibSBob2xkaW5nIGl0cyBETUEgY2hhbm5lbHMg
d2hpbGUNCj4gb2ZmbG9hZGluZyBpcyBlbmFibGVkIChyZXN1bHRzIGluIFsyXSwgY29kZSBpbiBb
M10pLCBvbiBhbiBBTUQgU0RYSQ0KPiBlbmdpbmUuIE9uIHRoZSBvZmZsb2FkIGtlcm5lbCwgQ1BV
IGNvcHkgYW5kIERNQSBjb3B5LCBlYWNoIHdpdGhvdXQNCj4gYW5kIHdpdGggdjM6DQo+IA0KPiAg
IGZvbGlvIHwgY29weSB8IHdpdGhvdXQgdjMgfCB3aXRoIHYzICAgIHwgZ2Fpbg0KPiAgIC0tLS0t
LSstLS0tLS0rLS0tLS0tLS0tLS0tKy0tLS0tLS0tLS0tLSstLS0tLS0tLQ0KPiAgIDI1NksgIHwg
Q1BVICB8IDkuNzMgR0IvcyAgfCAxMi4zMSBHQi9zIHwgKzI2LjUgJQ0KPiAgIDI1NksgIHwgRE1B
ICB8IDE1LjUzIEdCL3MgfCAyMy44MyBHQi9zIHwgKzUzLjUgJQ0KPiAgIDFNICAgIHwgQ1BVICB8
IDEwLjA4IEdCL3MgfCAxMi42NiBHQi9zIHwgKzI1LjUgJQ0KPiAgIDFNICAgIHwgRE1BICB8IDE2
LjIxIEdCL3MgfCAyNS41NCBHQi9zIHwgKzU3LjYgJQ0KPiANCj4gVGhlIG9mZmxvYWQga2VybmVs
IG1vdmVzIHRoZSB3aG9sZSAxIEdpQiBpbiBvbmUgYmF0Y2ggKHY2IDUvNSksIHNvDQo+IGl0cyBD
UFUgbnVtYmVycyBhcmUgbm90IGNvbXBhcmFibGUgd2l0aCB0aGUgYmFzZSBrZXJuZWwncyB0YWJs
ZS4NCj4gDQo+IFRlc3RlZC1ieTogUmF2aSBKb25uYWxhZ2FkZGEgPHJhdmlzLm9wZW5zcmNAZ21h
aWwuY29tPg0KPiANClRoYW5rIHlvdSBmb3IgZGV0YWlsZWQgdGVzdGluZyBhbmQgbnVtYmVycy4N
Cg0KQmVzdCByZWdhcmRzLA0KU2hpdmFuaw0K
