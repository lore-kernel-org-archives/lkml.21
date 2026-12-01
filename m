Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.126.78
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796092174;
	b=OKbebfokESNrN2wLA9ngyMhxcTu4povG94qIROpph+TVHM8EqziL+r/ZpH2nRBc2I6wp
	 /qVUqjODrn2xtLQQ5RYiAWluZfcVMcRmjkc1KFxQxgMLWn4bVAfbfqQ492tcKMHgeOE2+
	 ylBJhIlV610smeZb1BKvXZ/cHtoGKg6fTi5WxPt0he0TbfilzYmEHLxtCPUC7DLRKCCsg
	 W1NDlQ8Kwj11QSRAge5g98rvL/415p0M+Vf9ZpH6yOcfaEee1y1v0FiU0Os3zNmMvrPvS
	 gG1lj4h+byM4dvRMsCgmAPU7OnDL4zztTFbrmeF28HwQi7MNyVq7M7CpYO9M6g+VGzQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796092174;
	h=DMARC-Filter:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=jxBIGLHnF+T1J/C4jwcoqLq6ZbSWYlmy+zSy8RuHJD8=;
	b=qxHgDTCRKbhRTqpJFEePsyUAtNtLAb0kkO3jsNTajT1zUg3kmbt/5fS/9ubO1/8kGU0H
	 0T243UvWXkOdc8qhTa6jNKoCpfirU0BgAHXuP8Kf9JLeuHqY700CeOZVzm4R/Ksd9TcbE
	 t0Azho/gqaQry2FPidDmgmpzafxw6buyzsIdZvUXU5Up6X0uRj1Y4KXB1P6DJvf+FCnxh
	 vec3vwlXVhh6C5wZiZWvoG8bAYi6Kq+uAPIsLcc1EniVahFUH37sTsvY2Ta3wQx6M8awn
	 APTOfLAkohA1T4kXxDopPen6wHoukjqoH8H86vFiIKTH8OnAVcv1soSvXqBsRhtx1qg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.126.78
Received: from TYPPR03CU001.outbound.protection.outlook.com (mail-japaneastazon11022078.outbound.protection.outlook.com [52.101.126.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF5AA606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 02:29:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF5AA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lJILmfdT8Prq0fsdL2LQKBnuLHhW/o3b9JSe03zUONpFcazLyeYlRjWWgCjME31Y5HHYzmrmeP1YV14TSbKfLmEEkb+AczXAyni4xERBqNtCR1P4+Tbkc9ILehW0j/8DKn6ujclY9RhzYG4tJbe7D9YHy+vqStuUc/eW9SlXUCUSoPkzlS1ZoNxfeVy5YDKJtgmKBnBXK5ZJ6gHy77Md5dSXQ3oR6kM6B/M0Tguj/Uiw6cdzHOqUS2uVVWG0eXgwguupzYMs7yltVAnskei1K9B6GzbpWHhO0CmvSNpWuerzcdXEVOgktPqdpGmQqANX5H71zW/XxZFKM5fOGlVhBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jxBIGLHnF+T1J/C4jwcoqLq6ZbSWYlmy+zSy8RuHJD8=;
 b=BIM/8gQ37kP/fQEXDBIqhDSGndr/9Jvtb808SckxZYuEJYrUM75CCuzkQ/KooBwBHWqea6NDoZuC57uoSkbpGHGhQa3vF8weATC1vRdbeGZT3FYDJoWeHnzdE5/LmY+Koz8PggWPad2I1UhwI/mKSGXWHApck3HfrCPy/lPkZG61c/NJgwzAZsn4NnyxHTgtfN6OPA3j2B6nFdbXrkhICh4SECaoQalJLc7N/7w5e3u+yZKiHDh/b7BQS2zYsi+myoklEP2P1b+aGMSZp/xNgkSZm5fI25RXXFd6/mFYrknYS0pS8y/OAJOzXAD6yvtg7MzpzfAcU1Gx7xnXLE2YDA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=cixtech.com; dmarc=pass action=none header.from=cixtech.com;
 dkim=pass header.d=cixtech.com; arc=none
Received: from JH0SPRMB0074.apcprd06.prod.outlook.com (2603:1096:990:63::5) by
 TYUPR06MB5909.apcprd06.prod.outlook.com with HTTP via P2P; Tue, 1 Dec 2026
 02:29:29 +0000
Received: from JH0SPRMB0074.apcprd06.prod.outlook.com
 ([fe80::d5a:16db:d97c:df7a]) by JH0SPRMB0074.apcprd06.prod.outlook.com
 ([fe80::d5a:16db:d97c:df7a%5]) with mapi id 15.21.0688.001; Tue, 1 Dec 2026
 02:29:29 +0000
From: Luo Liu <Luo.Liu@cixtech.com>
To: Luca Ceresoli <luca.ceresoli@bootlin.com>
CC: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
	<mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, Liviu Dudau
	<liviu.dudau@arm.com>, Russell King <linux@armlinux.org.uk>,
	"dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>, Ayan
 Halder <Ayan.Halder@arm.com>, Andrzej Hajda <andrzej.hajda@intel.com>, Neil
 Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>, Jonas Karlman
	<jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, Kory Maincent
	<kory.maincent@bootlin.com>, David Airlie <airlied@gmail.com>, Simona Vetter
	<simona@ffwll.ch>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, cix-kernel-upstream
	<cix-kernel-upstream@cixtech.com>, =?utf-8?B?V3V5aSBTaGVuICjmsojmrabkuYkp?=
	<wuyi.shen@cixtech.com>
Subject:
 =?utf-8?B?5Zue5aSNOiBbUEFUQ0ggdjUgMi8yXSBkcm0va29tZWRhOiBVc2UgZHJtbV9t?=
 =?utf-8?B?b2RlX2NvbmZpZ19pbml0KCk=?=
Thread-Topic: [PATCH v5 2/2] drm/komeda: Use drmm_mode_config_init()
Thread-Index: AQHdgMFApFDQzELwqEmu03a/W13evrdG32gAgACVWiA=
Date: Tue, 1 Dec 2026 02:29:29 +0000
Message-ID:
 <JH0SPRMB00745BCBB78C562D01D95B67F54D2@JH0SPRMB0074.apcprd06.prod.outlook.com>
References: <20261130115213.843515-1-Luo.Liu@cixtech.com>
 <20261130115213.843515-3-Luo.Liu@cixtech.com>
 <179605981489.15431.6597478078060426403.b4-review@b4>
In-Reply-To: <179605981489.15431.6597478078060426403.b4-review@b4>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=cixtech.com;
x-ms-traffictypediagnostic: JH0SPRMB0074:EE_|TYUPR06MB5909:EE_
x-ms-publictraffictype: Email
client-request-id: e3534739-25ee-44e5-ab79-32e055e47121
request-id: 082d57c6-2b38-414f-664a-08df4f52ed32
x-ms-office365-filtering-correlation-id: 082d57c6-2b38-414f-664a-08df4f52ed32
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|42112799006|376014|38070700021|56012099006|10067099003|261028144727099003|261102123227099003|261026121527099003|261021121427099003|261026140227099003|261022075727099003|261022105027099003|261009223327099003|261009220027099003|261009221727099003|261009223027099003|261009221227099003|18002099003|22082099003|4143699003|6133799003;
x-microsoft-antispam-message-info:
 RiWJEusN2PQ/vu3u316r1PeBPmwbv0LgQL4OSlJ5211xIIZapmFtir8zDT8H4TliQ965uw/jyXGS3fyDM68tMNTL1MB3xeI5dY0y7pr3pOuf6AqO1NAEksfxTWPLuAL3TXyBY3318bQyso8M1gvgsD72qWSlJYqNsBH5tYaaUcWfR8weAhyT36kamtbX/QAdzODQl8FaP47ebrRZuqEbYBsbnL+k4sxylwvpvNboTLJvo/O7SlHqAGYngvipEmAmHdqEiBYlpre2IffMY2/V9nClDkotxBB9OX92o62bl+0822+Gf2Kq4rQSUaFq+zEZjDb6YcLrYs4cQQwkJGvayvAH0P8u6G21SaSwd1N5uvzvgXqXNvTBM/pleXgjzgchOLefFqFJFiXNQ5tmFm4nI0dPWZCCVE7gMf+Hz8xKMQnH5XO9jj8+Rl3lzOIzMeflvL3fF42YuJtoClWNu1yIr/nNuY+stBNOweag1hCkqpp0BBlgm0Z0ukaM6ncToQqlk/HsftQn3fEczq38H4sLFGCUCw8aEvT4cLzgh5NbSnJXXIk0HtvbpYtJ0oSIQM71SSAvJYzAWX+3UWVlGxCti5F1vp3AfnzrHPZUS9id714/DsmSX/3UtXosWX89Ar9Z+njMSiUtHisAQzlb0dyWuxrAc+sQGgdGhBRWzRqDrGQ=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:zh-cn;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(42112799006)(376014)(38070700021)(56012099006)(10067099003)(261028144727099003)(261102123227099003)(261026121527099003)(261021121427099003)(261026140227099003)(261022075727099003)(261022105027099003)(261009223327099003)(261009220027099003)(261009221727099003)(261009223027099003)(261009221227099003)(18002099003)(22082099003)(4143699003)(6133799003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?TDdjTWF6dkFZcnh5ZzJ5T3hsVitaSnJLQ1VnUDRpZTJGMkJOVGVEWG0xeGlD?=
 =?utf-8?B?MHFQekdwTjI2bHk5cU9PQlM2VEpCbGdONXVBWDdWSnR0bHFvVXZFSjJJYkM5?=
 =?utf-8?B?bUN5WE5rK0J4QzBJVmdSRjlzRzVQbFZ0ZkdkZXdGRGsyVnF2MWMwZ0tRYnJx?=
 =?utf-8?B?em52Q1BsU0kvYW9MOEJwTWJVVzdxZWNzbER1LzN4SFpPaVRoRkpreEIrWVps?=
 =?utf-8?B?QXlsQmhYUTBYd0thamt1S3k4WjUxcE9wM3krd1ByUEI0cURESm9OVGQzWVZr?=
 =?utf-8?B?WEF6YmNYMXFuckwxSUs5RHlWbmVud2crWEZ4QlJXL3hVZlVwcWgwa1dWSW9C?=
 =?utf-8?B?NmRVUVdkNXJOZVc3V3BhakFyRVQ0d1pBbzQyTVgrMzJneThzSWlKS3hOcUta?=
 =?utf-8?B?a1Vpc3hlMUlhN3VrYU83dENGckRBZjNqWE5pRzJvMzQ1WXFWYjVFOW1rTEZo?=
 =?utf-8?B?cTJmcXVNQW5TeWVMNlh5Q1VSQlhObDlOcDZaMjgvNHBFejNvRVEzSUtIUW83?=
 =?utf-8?B?NldPb0NiU0o1N1lsSGd0V25UUzJJWDVOczNvbVdoV0Y2ZWFSU3dGUjlNVXZl?=
 =?utf-8?B?dTJjSDBCdWJ2bjRNNE02Qkc5WktqWTV6LzJBdUxxdWEvT21obCtjajd5MHFM?=
 =?utf-8?B?VjcxblN0aDZjcGtpempQWkRMcmRMNkczU3o2RzdTOWVFWS9sOFJCZWxQbTAw?=
 =?utf-8?B?REFlQWp1UFNrZ1ZSbDVWYzRDeU9JU3ZLdVFKRjlybTJZYzBtMjdSRTdlbENs?=
 =?utf-8?B?b0ZmQnQweXRTaTJLdmhFQXQ3cFl5dDJNakJoVndLVTlwNnlrZm1RazgxRDg3?=
 =?utf-8?B?dEVNK0lnMnR0QjR6TmRvZy9rdElXdDVyanR3K2tXMDV3R3VyZVBnRUJOcU1B?=
 =?utf-8?B?WDRhbmdObnd0c1pnb3VZaGxJa29kNjIzSkdsWWNqMW1PcWEwcDgzbzNaZFBM?=
 =?utf-8?B?bUYzNWhXaGw0R0d1Q0h1dGRhdWlFVkJpcjZJcEg2L0hYYW5vbWN6YnBTdnJq?=
 =?utf-8?B?dEQ0aG0rWVNta05FRi9ZRlhMUVh6c1JaZk5iUkN0dFJFMlloeTA0cUlleWtW?=
 =?utf-8?B?QUJjR3NtRExLaHEwVFNrQmVYRmF6NDlhbWU2ZmNKSFVRL2Fqd2FmNy82UFV4?=
 =?utf-8?B?K1d2b2RSOEM4ZU1kZmFaSWNxVGVJcUM2T3c2Um8vdDNQb2lyemg0WnBldlgr?=
 =?utf-8?B?Tk9DOVhqdE5aQnFQWER4aVlvZGlBYWY4Y01mOEdLeXh2WWJoWWkxbHBEZHVN?=
 =?utf-8?B?V3FoYUIrcytmbi9idFhsYVMyYTBFTys4b3dCRUVDMEU2TktGakpLdUxEYmhF?=
 =?utf-8?B?T29kMmh1VVo2ZUxLR0VjdEdhU3k3ZUdCVnRkRTVJa1B1QVowVWNNQ1MxQWhu?=
 =?utf-8?B?LzdXQmNQeEFPRDZ0UmVuQ0lQVURTTi9tZEJRNGJTZng0QWdsZS8rYU5sdWFT?=
 =?utf-8?B?UVZqbUlVUnNHTm8vcUthMWtBOHY2ZWR3Y0tuRTdyKzUwVUtjeGJ1MUYvV2ZP?=
 =?utf-8?B?c3loQkdDTi9zTTFWN3EzUFFPWTFDbG9RWUZqSmUvMDB5S1RrNk9JOXdUKzlF?=
 =?utf-8?B?WGNmYjZCM2ZMNk1mNmxEYjJkN1ZYRjA0SDV3YVl2c3lmU3c5Y0ZDNTE5NG11?=
 =?utf-8?B?RXpqTzZoMW01Mkg4TFlhVEpFRUZvcEVJSDhSU2pxN2V0OVBvcVJ2MEZhQXpG?=
 =?utf-8?B?TzQ3TXhGbWJhbnp0RVlnK2MwSzM1bld2a3JEUk5YVUF4dloySysyR0JraFZI?=
 =?utf-8?B?L1dFMnAraGx3TWhXU3NZTHVVbXBaeThvUEJNcGVtV1E3OHA0UnllYWtlU1hX?=
 =?utf-8?B?d2QxVjFNdUtpQkNBaVU1czlvWG40NjBHQmRjVW84ODRsUUJmTHlHeGxyRi9O?=
 =?utf-8?B?c3FwZEVSKzkxRnRtKzU5Y0VscXl1Y0p4SVBkKzBSdDlxR1MySVlTQ3A2Q3hX?=
 =?utf-8?B?TnFxbDRRVFd4dHE0NGJjT1FSVHJ6RDRVWGwzSlNQbEZyQ01RdjlXZElBSGFP?=
 =?utf-8?B?TDNFSjlDNnFjSXBKYWx0dUMrYVlGWWtNQ2NOSW44M3dsUE9Od1NycldFK3Av?=
 =?utf-8?B?dG5nZU1NNjZVd1A5SGZSSiswUHdnQlVDT3l5Skw5aFEvK2tHUjYyN2RKSDVL?=
 =?utf-8?B?YWYrdG1URGJXUktYOU9sL0orblRTcU05ZUx5ZnJrSGRKZDIxbDNsdVlJcVhv?=
 =?utf-8?B?aHlCRldocjdjZ2pJbkhGd1lJbnJIOFp5TnJDNVZUWFZNWVVmT0ZSSzRiUHhn?=
 =?utf-8?B?ZG1HSkRnM281anZCQndpaE1vU3VMQUFRY3lINUR2cDc1MDZxV3lzcWFlQTYz?=
 =?utf-8?Q?wFSzJKVB36+I+O9J17?=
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
X-OriginatorOrg: cixtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: JH0SPRMB0074.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 082d57c6-2b38-414f-664a-08df4f52ed32
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 02:29:29.5199
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 0409f77a-e53d-4d23-943e-ccade7cb4811
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Q5iTahM7CVxaFqVoTSLOIexyDRM+qcvNcgXmmovn9YK17iK2dX/l+pTeKduxsOGPe8U6Y9euWcIpcrcZtkXQZQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYUPR06MB5909

SGVsbG8gTHVjYSwNCg0KCVRoYW5rIHlvdSB2ZXJ5IG11Y2ggZm9yIHlvdXIgcmV2aWV3IGFuZCBz
dWdnZXN0aW9ucy4gICAgDQoNCj4gLS0tLS3pgq7ku7bljp/ku7YtLS0tLQ0KPiDlj5Hku7bkuro6
IEx1Y2EgQ2VyZXNvbGkgPGx1Y2EuY2VyZXNvbGlAYm9vdGxpbi5jb20+DQo+IOWPkemAgeaXtumX
tDogMjAyNuW5tDEy5pyIMeaXpSAxOjMwDQo+IOaUtuS7tuS6ujogTHVvIExpdSA8THVvLkxpdUBj
aXh0ZWNoLmNvbT4NCj4g5oqE6YCBOiBNYWFydGVuIExhbmtob3JzdCA8bWFhcnRlbi5sYW5raG9y
c3RAbGludXguaW50ZWwuY29tPjsgTWF4aW1lDQo+IFJpcGFyZCA8bXJpcGFyZEBrZXJuZWwub3Jn
PjsgVGhvbWFzIFppbW1lcm1hbm4NCj4gPHR6aW1tZXJtYW5uQHN1c2UuZGU+OyBMaXZpdSBEdWRh
dSA8bGl2aXUuZHVkYXVAYXJtLmNvbT47IFJ1c3NlbGwgS2luZw0KPiA8bGludXhAYXJtbGludXgu
b3JnLnVrPjsgZHJpLWRldmVsQGxpc3RzLmZyZWVkZXNrdG9wLm9yZzsgQXlhbiBIYWxkZXINCj4g
PEF5YW4uSGFsZGVyQGFybS5jb20+OyBBbmRyemVqIEhhamRhIDxhbmRyemVqLmhhamRhQGludGVs
LmNvbT47IE5laWwNCj4gQXJtc3Ryb25nIDxuZWlsLmFybXN0cm9uZ0BsaW5hcm8ub3JnPjsgUm9i
ZXJ0IEZvc3MgPHJmb3NzQGtlcm5lbC5vcmc+Ow0KPiBMYXVyZW50IFBpbmNoYXJ0IDxsYXVyZW50
LnBpbmNoYXJ0QGlkZWFzb25ib2FyZC5jb20+OyBKb25hcyBLYXJsbWFuDQo+IDxqb25hc0Brd2li
b28uc2U+OyBKZXJuZWogU2tyYWJlYyA8amVybmVqLnNrcmFiZWNAZ21haWwuY29tPjsgS29yeQ0K
PiBNYWluY2VudCA8a29yeS5tYWluY2VudEBib290bGluLmNvbT47IEx1Y2EgQ2VyZXNvbGkNCj4g
PGx1Y2EuY2VyZXNvbGlAYm9vdGxpbi5jb20+OyBEYXZpZCBBaXJsaWUgPGFpcmxpZWRAZ21haWwu
Y29tPjsgU2ltb25hIFZldHRlcg0KPiA8c2ltb25hQGZmd2xsLmNoPjsgbGludXgta2VybmVsQHZn
ZXIua2VybmVsLm9yZzsgY2l4LWtlcm5lbC11cHN0cmVhbQ0KPiA8Y2l4LWtlcm5lbC11cHN0cmVh
bUBjaXh0ZWNoLmNvbT47IFd1eWkgU2hlbiAo5rKI5q2m5LmJKQ0KPiA8V3V5aS5TaGVuQGNpeHRl
Y2guY29tPg0KPiDkuLvpopg6IFJlOiBbUEFUQ0ggdjUgMi8yXSBkcm0va29tZWRhOiBVc2UgZHJt
bV9tb2RlX2NvbmZpZ19pbml0KCkNCj4gDQo+IFtTb21lIHBlb3BsZSB3aG8gcmVjZWl2ZWQgdGhp
cyBtZXNzYWdlIGRvbid0IG9mdGVuIGdldCBlbWFpbCBmcm9tDQo+IGx1Y2EuY2VyZXNvbGlAYm9v
dGxpbi5jb20uIExlYXJuIHdoeSB0aGlzIGlzIGltcG9ydGFudCBhdA0KPiBodHRwczovL2FrYS5t
cy9MZWFybkFib3V0U2VuZGVySWRlbnRpZmljYXRpb24gXQ0KPiANCj4gRVhURVJOQUwgRU1BSUwN
Cj4gDQo+ID4gZHJtX2JyaWRnZV9jb25uZWN0b3JfaW5pdCgpIGNyZWF0ZXMgdGhlIGNvbm5lY3Rv
ciB3aXRoDQo+ID4gZHJtbV9jb25uZWN0b3JfaW5pdCgpLCB3aGljaCBkb2VzIG5vdCBhbGxvdyBh
IC0+ZGVzdHJveSBob29rIGFuZA0KPiA+IHJlZ2lzdGVycyBpdHMgb3duIGNsZWFudXAgYWN0aW9u
IGluc3RlYWQuIENhbGxpbmcNCj4gPiBkcm1fbW9kZV9jb25maWdfY2xlYW51cCgpIGV4cGxpY2l0
bHkgZHJvcHMgdGhlIGNvbm5lY3RvcidzIGxhc3QNCj4gPiByZWZlcmVuY2UsIHNvIGRybV9jb25u
ZWN0b3JfZnJlZSgpIGVuZHMgdXAgY2FsbGluZyBhIE5VTEwgLT5kZXN0cm95DQo+ID4gcG9pbnRl
ci4gVGhhdCBoYXBwZW5zIG9uIHRoZQ0KPiA+IGtvbWVkYV9rbXNfYXR0YWNoKCkgZXJyb3IgcGF0
aHMsIGFuZCBvbiB1bmJpbmQgYXMgc29vbiBhcyBubyBvdGhlcg0KPiA+IGNvbXBvbmVudCBob2xk
cyBhIGNvbm5lY3RvciByZWZlcmVuY2UuDQo+ID4NCj4gPiBMZXQgRFJNIHJlbGVhc2UgdGhlIG1v
ZGUgY29uZmlndXJhdGlvbjogc3dpdGNoIHRvDQo+ID4gZHJtbV9tb2RlX2NvbmZpZ19pbml0KCkg
YW5kIGRyb3AgdGhlIGV4cGxpY2l0DQo+ID4gZHJtX21vZGVfY29uZmlnX2NsZWFudXAoKSBjYWxs
cy4gVGhlIG1hbmFnZWQgY2xlYW51cCBpcyByZWdpc3RlcmVkDQo+ID4gYmVmb3JlIHRoZSBjb25u
ZWN0b3JzIGFyZSBjcmVhdGVkLCBzbyBpdCBydW5zIGFmdGVyIHRoZSBjb25uZWN0b3IgY2xlYW51
cA0KPiBhY3Rpb25zIGFuZCBmaW5kcyBhbiBlbXB0eSBjb25uZWN0b3IgbGlzdC4NCj4gPg0KPiA+
IFRoZSBtb2RlIGNvbmZpZ3VyYXRpb24gdGVhcmRvd24gbm93IGhhcHBlbnMgYWZ0ZXIga29tZWRh
X2ttc19kZXRhY2goKQ0KPiA+IGhhcyByZXR1cm5lZCwgc28ga29tZWRhIGNhbiBubyBsb25nZXIg
cmVseSBvbg0KPiA+IGRybV9tb2RlX2NvbmZpZ19jbGVhbnVwKCkgZGV0YWNoaW5nIHRoZSBlbmNv
ZGVycycgYnJpZGdlcyBiZWZvcmUNCj4gPiBrb21lZGFfa21zX2NsZWFudXBfcHJpdmF0ZV9vYmpz
KCkgd2Fsa3MgbW9kZV9jb25maWcucHJpdm9ial9saXN0IC0gdGhlDQo+ID4gYnJpZGdlcyBhcmUg
cHJpdmF0ZSBvYmplY3RzIHRoZXJlIGFzIHdlbGwsIGFuZCBmaW5hbGl6aW5nIHRoZW0gYQ0KPiA+
IHNlY29uZCB0aW1lIHdoZW4gdGhlIGVuY29kZXJzIGFyZSBjbGVhbmVkIHVwIHdvdWxkIGNvcnJ1
cHQgdGhlIGxpc3QNCj4gPiBhbmQgZnJlZSB0aGVpciBzdGF0ZSB0d2ljZS4gU2luY2UgdGhlIGtv
bWVkYSBwcml2YXRlIG9iamVjdHMgYmVsb25nIHRvDQo+ID4gdGhlIHBpcGVsaW5lIGNvbXBvbmVu
dHMsIGZpbmFsaXplIHRoZW0gYnkgd2Fsa2luZyB0aGUgcGlwZWxpbmVzIGluc3RlYWQgb2YgdGhl
DQo+IHNoYXJlZCBsaXN0Lg0KPiA+DQo+ID4gU2lnbmVkLW9mZi1ieTogTHVvIExpdSA8THVvLkxp
dUBjaXh0ZWNoLmNvbT4NCj4gDQo+IEJhc2VkIG9uIHlvdXIgZGVzY3JpcHRpb24sIGl0IGxvb2tz
IGxpa2UgcGF0Y2ggMSBicmVha3Mgc29tZXRoaW5nIGFuZCB0aGlzIHBhdGNoDQo+IGZpeGVzIGl0
LiBTaG91bGRuJ3QgdGhlIHR3byBwYXRjaGVzIGJlIHN3YXBwZWQsIHdpdGggdGhpcyBvbmUgZmly
c3QgYXMgYQ0KPiBwcmVwYXJhdGlvbiBzdGVwIGJlZm9yZSBzd2l0Y2hpbmcgdG8gdGhlIGJyaWRn
ZSBjb25uZWN0b3I/DQo+IA0KPiBBbHNvLCB0aGlzIHBhdGNoIGRvZXMgbm90IGFwcGx5IGR1ZSB0
byBhIHRyaXZpYWwgY29uZmxpY3QuIFBsZWFzZSBlbnN1cmUgeW91IHJlYmFzZQ0KPiBvbiB0b3Ag
b2YgZHJtLW1pc2MvZHJtLW1pc2MtbmV4dCBiZWZvcmUgc2VuZGluZyBmZWF0dXJlIHBhdGNoZXMu
DQo+IA0KPiBPdGhlcndpc2UgbG9va3MgT0suDQoNClNvcnJ5IGZvciB0aGUgY29uZmxpY3QsIEkg
d2lsbCByZWJhc2Ugb24gZHJtLW1pc2MvZHJtLW1pc2MtbmV4dCwgYW5kIEkgd2lsbCBhbHNvIHN3
YXAgdGhlIGZpcnN0IHR3byBwYXRjaGVzIGFzDQp5b3Ugc3VnZ2VzdGVkLiBQYXRjaCAyIHdpbGwg
YmUgcmV3b3JkZWQgYXMgYSBwcmVwYXJhdGlvbiBmb3IgdGhlIGNvbm5lY3RvciBzd2l0Y2gsIHNv
IGl0IG5vIGxvbmdlciByZWFkcyBhcyBhIA0KZml4IGZvciBhIHByb2JsZW0gaXQgaW50cm9kdWNl
cy4NCg0KQmVzdCByZWdhcmRzLA0KTHVvDQogDQo+IEx1Y2ENCj4gDQo+IC0tDQo+IEx1Y2EgQ2Vy
ZXNvbGksIEJvb3RsaW4NCj4gRW1iZWRkZWQgTGludXggYW5kIEtlcm5lbCBlbmdpbmVlcmluZw0K
PiBodHRwczovL2Jvb3RsaW4uY29tDQoNCg==
