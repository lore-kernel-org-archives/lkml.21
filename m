Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796221036;
	b=ylpY+dCCXV7v8vmThBGM540nAnDr5O47OfpeJ4CxP0BJ8yjMpTgzEibai+qsQjp3oFRS
	 SeMOjoYVuvrrW4HItE/zDqY3bskhchGS/YZxeL5ychV+K2+Qopj2AysBzq7zHtR7lXVej
	 foWFoBI57nUmhq8+tkL7kA3W0KLgIeytZu91pojidPVMS/COtoYHgBlRRIRFeC1zI5F1s
	 hxryuLmevRr5YOCHNa9bbOI8JOu8JHqzyjTLqbHPmtsQCpewhY8Q3jlHqOgd+5WCS/rZ9
	 B0JPBPJDNNqZ+NqaUb9tNcISxXDhfZIFI4DSdLn8e1cgr4pl8hmDEaofep9BnmlxYgQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221036;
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
	bh=fv/vow3Q5yMuT1t+KEgpRdCrhP/yOvB81i2bZxu4+40=;
	b=TI0xxwDQTx9/JJtAZ62rg424VSwWQrxO5limTH7PlmTtwL5/dlXviu6zBoL3OwivQz+I
	 ctxhQgS/s2x8QoTzREifQsSd2rVsVDGUfpNo5q/9VbmgroO2Ox6q7XEJObsMlEDZxwLO7
	 T5wNAiJHDJqH5tn2m5ld43icrtYBP+f0klSb9CoPDv+t+kSIFRW48qcPAOrV5hk7UEUiP
	 WuCof/ZfD6spPnpJoDl307M66tPjF/7Zs4W0wzvs/HjZZZr7flqZqOUmWxyQuAbOcSHPK
	 ubrqMetvbIS6QQfSQ+X1pJ6o9/a3YzYznaGWlfel4Rrx/PPYqJsChoKCme6JSEhbW7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=MYMm3ImW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.46
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011046.outbound.protection.outlook.com [52.101.52.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3F90606A335
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 14:17:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3F90606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=MYMm3ImW
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iTEpcMr/mZi+GdEREkoicg+l1zpxmQdrKvyeUAYSbxDLFEnwHkq8CtaGiDVcA/q1LZ9I9kaCoIvNSMvyab+DQs/x89n+JTMlzknwGj16jjbtvFo/9NzxHhW2VT3obQZRSfIjXajzzuNgs9ZGjs+UIWQIKnJfPkx6ssQLwNA2RVqnLazY1Fub/gEORztvWzbZ7MECpP7dRn1IVBBuP5PrEeO7l1YYs4RM9vvbfOBDl+TxDbvy6koVwPwchXLSziMmmyyinTcwXxJ9wt1XLKF2p81YHvySMRS5TNeilCgBWUtoiEOixqcD0cXt5YkfTUWxapjrXN79xGwIZlyE+XDexw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fv/vow3Q5yMuT1t+KEgpRdCrhP/yOvB81i2bZxu4+40=;
 b=L2qwRaezafC8/7bCr+hI9fWPOmoQZjAwZhWOFrqDcG++8hqYH1jf98AApvpq68uIyBs4+J06WPPZo037pRhbOA8ZNF9vSFxAZw56o+juPP8+hw8q9TbD7Oua8b4mpYmSbzO9y85RuSYvQIxHGEnoETfWfJjnYgsFvEIVPnf8oA2uGYQ1eKPvVjKNCk4l7ZN1KqcrgSq2ikUH2uN3ZtB2VeJYZ3jToRANb1+JzHv+FJa6Vii9vTQ2axuJyOTURtu061Vf5zxNz/TuftXf7U1trnNznGKIPBKnJSNpNGGx31jHlXmEqkqN2i2lGNU9FTnezOjiyjqynjiqXQErd29H3w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fv/vow3Q5yMuT1t+KEgpRdCrhP/yOvB81i2bZxu4+40=;
 b=MYMm3ImWWgjfUDFGRhNgU8ARRbyW9ZMeGLV/7PnY89YJ3Idwq+HpllqsyN3yY8TrplSQ7Y2JqgvPFN+evDdik619P9qIy5Yj12apzc4JYssew6a3nYP6vahuQ3hcujCxLQhS7WJOuRAFXYXve9B0cxNh32RHJmvEAVkHdPUiZAU=
Received: from BN9PR12MB5259.namprd12.prod.outlook.com (2603:10b6:408:100::17)
 by MN2PR12MB4288.namprd12.prod.outlook.com (2603:10b6:208:1d2::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 14:17:10 +0000
Received: from BN9PR12MB5259.namprd12.prod.outlook.com
 ([fe80::122c:cca7:c2b3:90ed]) by BN9PR12MB5259.namprd12.prod.outlook.com
 ([fe80::122c:cca7:c2b3:90ed%6]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 14:17:09 +0000
From: "Garg, Shivank" <shivankg@amd.com>
To: "rppt@kernel.org" <rppt@kernel.org>, "byungchul@sk.com"
	<byungchul@sk.com>, "rakie.kim@sk.com" <rakie.kim@sk.com>,
	"vbabka@kernel.org" <vbabka@kernel.org>, "harry@kernel.org"
	<harry@kernel.org>, "ying.huang@linux.alibaba.com"
	<ying.huang@linux.alibaba.com>, "riel@surriel.com" <riel@surriel.com>,
	"david@kernel.org" <david@kernel.org>, "akpm@linux-foundation.org"
	<akpm@linux-foundation.org>, "matthew.brost@intel.com"
	<matthew.brost@intel.com>, "surenb@google.com" <surenb@google.com>,
	"gourry@gourry.net" <gourry@gourry.net>, "ziy@nvidia.com" <ziy@nvidia.com>,
	"jannh@google.com" <jannh@google.com>, "liam@infradead.org"
	<liam@infradead.org>, "joannelkoong@gmail.com" <joannelkoong@gmail.com>,
	"mhocko@suse.com" <mhocko@suse.com>, "ljs@kernel.org" <ljs@kernel.org>,
	"lance.yang@linux.dev" <lance.yang@linux.dev>, "joshua.hahnjy@gmail.com"
	<joshua.hahnjy@gmail.com>, "apopple@nvidia.com" <apopple@nvidia.com>
CC: "Rao, Bharata Bhasker" <bharata@amd.com>, "kinseyho@google.com"
	<kinseyho@google.com>, "dev.jain@arm.com" <dev.jain@arm.com>,
	"linmiaohe@huawei.com" <linmiaohe@huawei.com>, "kmanaouil.dev@gmail.com"
	<kmanaouil.dev@gmail.com>, "fvdl@google.com" <fvdl@google.com>,
	"usama.arif@linux.dev" <usama.arif@linux.dev>, "weixugc@google.com"
	<weixugc@google.com>, "linux-mm@kvack.org" <linux-mm@kvack.org>,
	"rientjes@google.com" <rientjes@google.com>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v3 2/3] mm/rmap: split try_to_migrate_hugetlb_one() out of
 try_to_migrate_one()
Thread-Topic: [PATCH v3 2/3] mm/rmap: split try_to_migrate_hugetlb_one() out
 of try_to_migrate_one()
Thread-Index: AQHdgYOe9HhS0bhXkUOpO7GSdltKyLdJzJcA
Date: Wed, 2 Dec 2026 14:17:09 +0000
Message-ID: <594ab821cc50fa7d54010c2c9f8e447b3d9a23a4.camel@amd.com>
References: <20261126-migrate-rmap-batch-v3-0-4112998fb472@amd.com>
	 <20261126-migrate-rmap-batch-v3-2-4112998fb472@amd.com>
	 <d9be1276-f380-4413-a27c-076072d2b2f7@kernel.org>
In-Reply-To: <d9be1276-f380-4413-a27c-076072d2b2f7@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BN9PR12MB5259:EE_|MN2PR12MB4288:EE_
x-ms-office365-filtering-correlation-id: 8cf9b737-8606-481a-7626-08df507ef3e5
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|22082099003|18002099003|921020|38070700021|10067099003|56012099006|261028144727099003|261102123227099003|261021123027099003|261021121427099003|261022105027099003|261022075727099003|261026121527099003|261026140227099003|261009223027099003|4143699003|11063799006;
x-microsoft-antispam-message-info:
 Lffk2JkzlQZCNk+D5Y717hotT3VGkpXd8Co+tegKmH+bmBb6QYIXwSkQ0OcKWd1JEMCy9du3geCzWxbJJYt0SjRV4xP+w5VJ1NMUjnGCyrZ+BTwHGekQHC2Cu9wy9coP0UNOe/ZX74iriNZSfafgscJkjw3xEnwMs+kGFNGdmFqqaqwHYoFkSqOn3lhSKmVeSe6AJl+0bWKdejkPoisIW40fPJllvFIO2lSYCDek9QhG09zFrZs20SLB4fSkThNvXCOR+zBTtD8CQNL+HM+28YQudO2kq9q4itpuuanQK+ydiPUx+njUgDle2AgCQ+92/LEkTtxQtvr6lq4HMUVg9fLcSMmLjmyjP6GTNamOkPr82gII7oI31gzThieVppba+7ETGefuHgJWlLxUwh1l+Id57jWV5XNqgF3Ngjbobuwgx3A7nHjLTb4vYwxOxrJ70Z7lHwrB1VJK4nykQQsdeXsfknPL1grRijyKkqXBHwMXP9rA5H6Y1YleS4H479UsVEFeYVqGZD4/piQS+CEYbfLYoIt/HHx8Wfp1+WyGtGQvSWAXSOBV/7zC3UJFc8LKSIxd4lrC928h5qBGzcfDJlcDnSF5okdzCBpnUJ8t0jr5BwNmFxctws8YWD5O0QnYcsSB0ienVwhXQXDzaKGMqH6LYO/JAHT20B2pogCQpnBDyAo9W7zikNPK3J5I5ugICRnCGug9d0gN8BfhS23re9D29reeX/CB1kAwKFf66U8k18vCTqRDlNHlgdMQGD10
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN9PR12MB5259.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(22082099003)(18002099003)(921020)(38070700021)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003)(261009223027099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?cVVZd0hQeUg1ZnlhR1VxNFVuanJlUXdiOHd2RnRNdWszYkYwZzE4RlBIUVBF?=
 =?utf-8?B?V1c0ckk2b0pFQThpNmZxd3VUZlhtUnpSU0xVek5sTVJuZmxHeXFKdG1IQjZN?=
 =?utf-8?B?RDhaY3RQZzE1N1VKMmtiaUlsaVpieEp3eXc5Skdvc2pnRlFlVkgrUUVBMmVm?=
 =?utf-8?B?SFRMTEExN2RZeEs3a0xja0dkeHpmdUJDZFhPdzVKeWhxUWhhMFNKNXZUTmZ5?=
 =?utf-8?B?cG5ldVNGclBxZ01vQUxkcVExN3VDeFBHRjNWT0hsUDROZDZ3RFQzMnR6dmVa?=
 =?utf-8?B?UnBwZUhyZ3dRcXJMVGpXLzJUa1ArMUs2VmJ2UytBZzA5c2ZGY3hFN29FUThi?=
 =?utf-8?B?ZXFobE10S3lHNDYzczBzRG80TUNoRUVWZGNSUEVTVFczMFByaDFXaUxUTXpM?=
 =?utf-8?B?QlNhWDhPeFVZUEZFNlVKaTVyZmNneWlXOHRZRDY4Smw0d3V1MEI1ay9hZ3do?=
 =?utf-8?B?TWtPL01XQUpTS0x2NmE1MnhibVl2QWU0bk1LWlkrRzNWaDVFY0hlTnhTQ1Ni?=
 =?utf-8?B?UmxxMlNtaUtlZzdJWUhVUHpRVDFET1dESEdDRjA3RVVZZ3hSMHg0MnlqK1Z5?=
 =?utf-8?B?OFViZjZYeU5sVm4rNGhQcURvbnJGVDd3TEptRzM4cHBxRDNCQSs4VldTV28y?=
 =?utf-8?B?TVBSeTZCbE1QcFRobWwvZGhpc1BXUTRXYzRRY1RlM2lNckpJckdvS3kzc3Bu?=
 =?utf-8?B?UURYZUxTRHRDRk9VTVZhOFd0Q3pVSnUybTBzQ2U4TGQxRUs2aVJGbmF2RzNC?=
 =?utf-8?B?di95SktzT3JYQVoyQ01EdlVBallNckF0RmNKeVRVbXZKVXl3Tjg5M0QxcFhC?=
 =?utf-8?B?WnpBK0dRVTVmb2lmK2Rld05mTGVuNjFINVFBYWx1TUJkUTc4VkJmY2tNalFl?=
 =?utf-8?B?VVVzUE5kR0RzdExQMk0rRkRhWHN0T0ZMVnJTUWZEZlM1Zit5ZlVZTGhubllN?=
 =?utf-8?B?U1Y4ek9MZVdsK29COEFHYmlVdkZOTmpYbGdjcUtRN01QVlVKQkdMTFBMQ2R0?=
 =?utf-8?B?NHFvbEorMTFZbHdxQnlCTzlPeWc3VlBudGtKSEdONWFxMmtIS3h3ZDZGL3Fu?=
 =?utf-8?B?WnQxdVM5dXk5RFZJQTkvNVIxRS9HNS82QmY4d0gzZnpRQVBqMENTYXpyQmk0?=
 =?utf-8?B?WE5CNGtZRW9FL2c4eU83TlpmUW81eVhBaThkRjJBNlJjNHRZUTFXVXBJUWxT?=
 =?utf-8?B?TzVlR2VoUG9JNjRSeGtnZ204M1FQYUtzdGRTVHNSUHZaWm1JTGp3RkVlSkdn?=
 =?utf-8?B?RWN1MWFJMzgza2czMWR5bURyWnhROTNPeWxXdk9mT0UxMnYycWxkTHpaNDUv?=
 =?utf-8?B?S21mMzM1c0FaSUltVWxSQ2xxUWorQWtiOXdwdzFXc2RLUnRqTzBQVndnUXFF?=
 =?utf-8?B?N1dVTzkzMFlxeFUzVmc2NEJsU2NtRlV3SC82TUNSZFplQlFFL3dxN01MS3RJ?=
 =?utf-8?B?R0Nhd2FMVFk0ZWdOOGU2S01iOU4xc1BoUVJVdndqWVVieDcwTlY4eDhWQ0Ro?=
 =?utf-8?B?MWlNVHNOSW1Takl1cGxFVHp4NU5RbFNNWmtjOHNidTZNSW4wQks4TEF3V1E4?=
 =?utf-8?B?VGlaMHVnVmZlTWZ4SFgwcWROUEFEWU1oUmhIVFIxZk9ONjlFVzcyU3JXTGtX?=
 =?utf-8?B?VUxWb1NVbEJmajBteTRZRDRhU29tU0RiYitITlhaR3ZrMTZwS05yYTlzUVlU?=
 =?utf-8?B?aURWVmdBM3hZeGRvMCs2N1VRTVZZeG9ma3pFblRBRzVGTHdLU0dyZmFzL2xQ?=
 =?utf-8?B?M2NzTDdwRkNpVHQ0UnpVejVOUUlFalZBZXplRFo4ME9aM1JDeUdJbm84Qnl2?=
 =?utf-8?B?RXI1S25kems5bXpVVnVsQ0RYdzBDa1FmVjV3U0JUZkdHSFdjRHNFTzZuRnJ4?=
 =?utf-8?B?VDhmZ2dRM0d5VnlvNzZ5MXljMWppZUJ1WlhwN1BnVkFZdmgvaExveE42aGxK?=
 =?utf-8?B?cHBMdjlLSjJyZjdUS1VVVnhkWE9CYkhmREVPYnB5d29ic1RRUTZ4K1Flbm4y?=
 =?utf-8?B?U2pMbWRFM3huUllVM2dVVllhN3NncUp2c29YVW56SmxDN0RYdTFpZ1ZOeVc1?=
 =?utf-8?B?d3lxNnh5RHF2QWVxQnl1cmJZSVdtREQwRnByMi8vSUVmTlN3OHhTTEtnUTVm?=
 =?utf-8?B?YU5QSUxEZDZKbkoydkhuUmlsbUdFb0pLRVhzU0xVekRLTUo5Ky83N0IyWHQx?=
 =?utf-8?B?WWZha0ljVEd5OFUzSmRidGI0RjdIcjJVNEh0YzgremRJTnhQdWhvSFhOTEJs?=
 =?utf-8?B?enF0bjdiZlVjdVlKNEpWSS9qV2gxSG5QaUdMdGNoRm5IVkNWYkhrQU1wS0tT?=
 =?utf-8?B?WHFOMmYwRGx1anFiaEg2K2RXRE5tOWZBZHhkQ1hGTkV3Uzl5aS9idz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <4140A962E28E4145A71A7FF0B11BCD1E@namprd12.prod.outlook.com>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 8cf9b737-8606-481a-7626-08df507ef3e5
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 14:17:09.6975
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ipkK48QM+Woofa2OmCQ+mErwiApULFp4Gp6naavy42mZdyacnGkmHZhsw8YZL164btmrPLBB/4NFj3sIV0amVw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4288

T24gVHVlLCAyMDI2LTEyLTAxIGF0IDEyOjAzICswMTAwLCBEYXZpZCBIaWxkZW5icmFuZCAoQXJt
KSB3cm90ZToNCj4gT24gMTEvMjYvMjYgMTA6NTMsIFNoaXZhbmsgR2FyZyB3cm90ZToNCj4gPiB0
cnlfdG9fbWlncmF0ZV9vbmUoKSBpbnRlcmxlYXZlcyBodWdldGxiIHNwZWNpYWwgaGFuZGxpbmcg
dGhyb3VnaCB0aGUNCj4gPiByZWd1bGFyIFBURS9QTUQgbWlncmF0aW9uIHBhdGggd2l0aCBmb2xp
b190ZXN0X2h1Z2V0bGIoKSBjaGVja3MNCj4gPiBzY2F0dGVyZWQgYWNyb3NzIHRoZSB3YWxrLiBT
aW1wbGlmeSB0aGlzIGJ5IG1vdmluZyBodWdldGxiIGhhbmRsaW5nDQo+ID4gaW50byBpdHMgb3du
IHJtYXBfb25lIGNhbGxiYWNrLCB0cnlfdG9fbWlncmF0ZV9odWdldGxiX29uZSgpLg0KPiA+IA0K
PiA+IEZldyBtaW5vciBjaGFuZ2VzOg0KPiA+IC0gU2luY2UgaHVnZXRsYiB1c2VzIHNlcGFyYXRl
IGNvdW50ZXJzLCB1cGRhdGVfaGl3YXRlcl9yc3MoKSBpcyBub3QNCj4gPiBuZWVkZWQgZm9yIGh1
Z2V0bGIgcGF0aC4gQWxzbywgdXNlIGh1Z2VfcHRlX2RpcnR5IGluc3RlYWQgb2YgcHRlX2RpcnR5
DQo+ID4gLSBObyBQVk1XX1NZTkMgZmxhZyBpcyBuZWVkZWQgZm9yIGh1Z2V0bGINCj4gPiAtIGh1
Z2V0bGIgZm9saW8gaGFzIHNpbmdsZSBtYXBwaW5nIHBlciBWTUEsIHNvIG5vIGxvb3AgaXMgbmVl
ZGVkLg0KPiA+IC0gQ29udmVydCBWTV9CVUdfT04gdG8gVk1fV0FSTl9PTl9PTkNFIGFuZCBub3Qg
dXNlIGlycmVsZXZhbnQgV0FSTiBjaGVjay4NCj4gPiANCj4gPiBTaWduZWQtb2ZmLWJ5OiBTaGl2
YW5rIEdhcmcgPHNoaXZhbmtnQGFtZC5jb20+DQo+ID4gLS0tDQo+ID4gIG1tL3JtYXAuYyB8IDI1
MSArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKy0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLQ0KPiA+ICAxIGZpbGUgY2hhbmdlZCwgMTQ0IGluc2VydGlvbnMoKyksIDEwNyBkZWxl
dGlvbnMoLSkNCj4gPiANCj4gPiBkaWZmIC0tZ2l0IGEvbW0vcm1hcC5jIGIvbW0vcm1hcC5jDQo+
ID4gaW5kZXggMzA0NTgxODU2ZDY3Li5mZTg3ZGYwNmZhMDYgMTAwNjQ0DQo+ID4gLS0tIGEvbW0v
cm1hcC5jDQo+ID4gKysrIGIvbW0vcm1hcC5jDQo+ID4gQEAgLTI1NTMsNiArMjU1MywxMzggQEAg
c3RhdGljIHB0ZV90IG1ha2VfbWlncmF0aW9uX3B0ZShzdHJ1Y3QgcGFnZSAqcGFnZSwgcHRlX3Qg
cHRldmFsLA0KPiA+ICAJcmV0dXJuIHN3cF9wdGU7DQo+ID4gIH0NCj4gPiAgDQo+ID4gKy8qDQo+
ID4gKyAqIFJlcGxhY2UgdGhlIGh1Z2V0bGIgcGFnZSB0YWJsZSBtYXBwaW5nIGZvciBmb2xpbyB3
aXRoIG1pZ3JhdGlvbiBlbnRyaWVzLg0KPiA+ICsgKg0KPiA+ICsgKiBAYXJnOiBlbnVtIHR0dV9m
bGFncyB3aWxsIGJlIHBhc3NlZCB0byB0aGlzIGFyZ3VtZW50Lg0KPiA+ICsgKi8NCj4gPiArc3Rh
dGljIGJvb2wgdHJ5X3RvX21pZ3JhdGVfaHVnZXRsYl9vbmUoc3RydWN0IGZvbGlvICpmb2xpbywN
Cj4gPiArCQlzdHJ1Y3Qgdm1fYXJlYV9zdHJ1Y3QgKnZtYSwgdW5zaWduZWQgbG9uZyBhZGRyZXNz
LCB2b2lkICphcmcpDQo+ID4gK3sNCj4gPiArCWNvbnN0IHVuc2lnbmVkIGxvbmcgaHN6ID0gaHVn
ZV9wYWdlX3NpemUoaHN0YXRlX3ZtYSh2bWEpKTsNCj4gPiArCURFRklORV9GT0xJT19WTUFfV0FM
Syhwdm13LCBmb2xpbywgdm1hLCBhZGRyZXNzLCAwKTsNCj4gPiArCWVudW0gdHR1X2ZsYWdzIGZs
YWdzID0gKGVudW0gdHR1X2ZsYWdzKShsb25nKWFyZzsNCj4gPiArCWJvb2wgYW5vbl9leGNsdXNp
dmUsIHdyaXRhYmxlLCByZXQgPSB0cnVlOw0KPiA+ICsJYm9vbCBhbm9uID0gZm9saW9fdGVzdF9h
bm9uKGZvbGlvKTsNCj4gPiArCXN0cnVjdCBtbV9zdHJ1Y3QgKm1tID0gdm1hLT52bV9tbTsNCj4g
PiArCXN0cnVjdCBtbXVfbm90aWZpZXJfcmFuZ2UgcmFuZ2U7DQo+ID4gKwl1bnNpZ25lZCBsb25n
IHBmbjsNCj4gPiArCXN0cnVjdCBwYWdlICpwYWdlOw0KPiA+ICsJcHRlX3QgcHRldmFsOw0KPiA+
ICsNCj4gPiArCXJhbmdlLmVuZCA9IHZtYV9hZGRyZXNzX2VuZCgmcHZtdyk7DQo+ID4gKwltbXVf
bm90aWZpZXJfcmFuZ2VfaW5pdCgmcmFuZ2UsIE1NVV9OT1RJRllfQ0xFQVIsIDAsIHZtYS0+dm1f
bW0sDQo+ID4gKwkJCQlhZGRyZXNzLCByYW5nZS5lbmQpOw0KPiA+ICsJLyogSWYgc2hhcmluZyBp
cyBwb3NzaWJsZSwgc3RhcnQgYW5kIGVuZCB3aWxsIGJlIGFkanVzdGVkIGFjY29yZGluZ2x5LiAq
Lw0KPiA+ICsJYWRqdXN0X3JhbmdlX2lmX3BtZF9zaGFyaW5nX3Bvc3NpYmxlKHZtYSwgJnJhbmdl
LnN0YXJ0LCAmcmFuZ2UuZW5kKTsNCj4gPiArCW1tdV9ub3RpZmllcl9pbnZhbGlkYXRlX3Jhbmdl
X3N0YXJ0KCZyYW5nZSk7DQo+ID4gKw0KPiA+ICsJLyogVGhlcmUgaXMgb25seSBhIHNpbmdsZSBt
YXBwaW5nIGluIGEgVk1BLiAqLw0KPiA+ICsJaWYgKCFwYWdlX3ZtYV9tYXBwZWRfd2FsaygmcHZt
dykpDQo+ID4gKwkJZ290byByYW5nZV9lbmQ7DQo+ID4gKw0KPiA+ICsJYWRkcmVzcyA9IHB2bXcu
YWRkcmVzczsNCj4gPiArCXB0ZXZhbCA9IGh1Z2VfcHRlcF9nZXQobW0sIGFkZHJlc3MsIHB2bXcu
cHRlKTsNCj4gPiArCWlmIChsaWtlbHkocHRlX3ByZXNlbnQocHRldmFsKSkpDQo+ID4gKwkJcGZu
ID0gcHRlX3BmbihwdGV2YWwpOw0KPiA+ICsJZWxzZQ0KPiA+ICsJCXBmbiA9IHNvZnRsZWFmX3Rv
X3Bmbihzb2Z0bGVhZl9mcm9tX3B0ZShwdGV2YWwpKTsNCj4gDQo+IERvIHdlIGhhdmUgc3VjaCBh
IGNhc2UgZm9yIGh1Z2V0bGI/DQo+IA0KPiANCj4gPiArDQo+ID4gKwlwYWdlID0gZm9saW9fcGFn
ZShmb2xpbywgcGZuIC0gZm9saW9fcGZuKGZvbGlvKSk7DQo+IA0KPiBIb3cgY2FuIHdlIGV2ZXIg
bm90IGJlIGF0IHRoZSBoZWFkIHBhZ2UuDQo+IA0KPiANCj4gTGlrZWx5LCBtb3N0IG9mIHRoaXMg
c291bGQgYmUgdmVyeSBzaW1pbGFyIHRvIHdoYXQgd2UgaGF2ZSBpbg0KPiB0cnlfdG9fdW5tYXBf
cG9pc29uZWRfaHVnZXRsYl9vbmUoKS4NCj4gDQoNCkFncmVlZC4gU28gSSBjYW4gZGlyZWN0bHkg
dXNlIGZvbGlvX3BhZ2UoZm9saW8sIDApIG9yICZmb2xpby0+cGFnZS4NCg0KdHJ5X3RvX3VubWFw
X3BvaXNvbmVkX2h1Z2V0bGJfb25lKCkgY292ZXJzIGJvdGggY2FzZSB3aXRoIHRoaXMNCglWTV9X
QVJOX09OX09OQ0UoIXB0ZV9wcmVzZW50KHB0ZXZhbCkpOw0KCVZNX1dBUk5fT05fT05DRShwdGVf
cGZuKHB0ZXZhbCkgIT0gZm9saW9fcGZuKGZvbGlvKSk7DQo+IA0KPiBXaGljaCByYWlzZXMgdGhl
IHF1ZXN0aW9uIGlmIHdlIGNhbiB1bmlmeSBzb21lIHN0dWZmIHRoZXJlIGluc3RlYWQ/IEl0J3Mg
KmEgbG90Kg0KPiBvZiBjb2RlIGR1cGxpY2F0aW9uLg0KPiANCj4gSnVzdCBuZWVkIHRvIHRlYWNo
IHRyeV90b191bm1hcF9wb2lzb25lZF9odWdldGxiX29uZSgpIHRvIGluc2VydCBtaWdyYXRpb24N
Cj4gZW50cmllcyB3aGVuIGFza2VkLg0KPiANCj4gU291bmRzIHJlYXNvbmFibGU/DQoNCnllcywg
bWFrZXMgc2Vuc2UuIEknbGwgZG8gdGhpcyBpbiBWNC4NClRoYW5rcyBmb3Igc3VnZ2VzdGlvbi4N
Cg0KQmVzdCByZWdhcmRzLA0KU2hpdmFuaw0K
