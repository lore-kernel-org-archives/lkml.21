Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.148.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796211392;
	b=UoQ+Ptu+p8niB/7zNw22U1pCrwQtc9zMAdL6DnJehqRyZ+4dEoi3dNiZXr/AcXXv2NNA
	 g1laOXOo1GA/x7R2ZvKbApOiGCpeyNnJqHyI3CXbIxx+yrbSuA2LHZpzaf/bcrDcAZAES
	 Mqkx1/Iy+Nm3FniVaeKYQjgb0SiURuW0A5yIbv6H9bvJgzGJR6eHzsbf/BDGHzWs/Ya05
	 +wN/5EQJ2NniJid7TpxhEkShjweae291KKaYoCCUi0Pbdrk7aOyelqpv3II/TIyz8Pyc9
	 bMUzeiONixaomzDps54Be7TsiRpCi0aUaFukBJzYfEfgsXcTB8xEza4Ca5Sch8SavWQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211392;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:Received:From:
	 To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:References:
	 In-Reply-To:Accept-Language:Content-Language:X-MS-Has-Attach:
	 X-MS-TNEF-Correlator:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:
	 x-ms-exchange-antispam-messagedata-1:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version;
	bh=BembnmpmVNV/GM4VM4KUi9CluOuUViKmQB69JhRaWzo=;
	b=GLpOZ+SHFlhZJCdXfHng0jOPoMumnXDs6IC0FNCuyqKMqHY61od9uF83bUaQSkYqSNQc
	 CEk+0WFwUcExpE6hFyBmCgSZKriPZ6LTcWnoPD2aqzfG6fEGPOvPo7tgtY3SKSseUZTkA
	 qrawTYgtUciBKDT+drNjyq/H0VY52eW2bXK6mbEwL5rdmfZQgbmbHEb6UkXcaE9qYfNke
	 fQTd6E2ViuTa3kMq5p+wsX/cJ8WhuH85NSM90+jNb4+/08iEaOXV99Uq7KJYFh1YBcy+s
	 Du2Dwuzr7a2JO2rqmzsg1D6cnHDIGiAqJ0KjLQPi5G7qVhDo+saM+JgHb1zGwlYCX7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=marvell.com;
	spf=pass smtp.mailfrom=marvell.com;
	dkim=pass header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=selector1 header.b=nSqJDl7s;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.148.174
Received: from mx0b-0016f401.pphosted.com (mx0a-0016f401.pphosted.com [67.231.148.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3A3E606A331;
	Wed,  2 Dec 2026 11:36:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3A3E606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=marvell.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=marvell.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=selector1 header.b=nSqJDl7s
Received: from pps.filterd (m0045849.ppops.net [127.0.0.1])
	by mx0a-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26oKTk1838987;
	Wed, 2 Dec 2026 03:36:16 -0800
Received: from bl2pr02cu003.outbound.protection.outlook.com (mail-eastusazon11021106.outbound.protection.outlook.com [52.101.52.106])
	by mx0a-0016f401.pphosted.com (PPS) with ESMTPS id 4ja74mjku7-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 03:36:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SwXZP9ZhyLvs4aKmXOFHderG//+mGjhE4H0qHtq4aI0zWoUcP/jDg9Wdtr4KhgtBFMQbV+z50VxDbL+EGsAiDIyWb8gpyxQzkoGDNNsfjZe/Ucunq88pGunB0UQOapHl6tCLD6D/WK9eTUst0dckXlrWtOiCPhWeoGi4JtmRHNT6sE/5XkvqXukOFtq+OGoK+UA40NudfqzuPOrrSWDBDagtVFtrdKio5edLIhNC8gn/YeJfVbUdNyJb23H5MeNzpFHCcLuHji/OX956bVe5XkOhZ5laq7BEEbEW0FLpjqBtnXwFR1yFd30yyPN34e4no6wRPzGSyrR5cHRBmsO00g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BembnmpmVNV/GM4VM4KUi9CluOuUViKmQB69JhRaWzo=;
 b=pb6WxElP8jjqSbQrHid6ydHNJtiXXCLFHEDC2rgrAfZi4hGQHP1RiOzx5oZaWTDx3INCKTWR8eb1nkGlDxcHkMdfQI77f6LGpqz17b9ox2EjFMDjt+Ee3roM+96RVZVCRkOp0iHkxE901IrGgZ6dkbddhLi/dvZvWSxVPlX4Dgt9saweTfShRiXF+7XODjwLTt6gexAY49UoCI8wS2f37HXCDIqQGEQtNs10eDDAYu/mg6n3KQzYvtjaSEoYm4CCYSctNL4XyVbZ247z6L1Jo748j9jxhjWVhPdviS79KuM0BZ+dgmmgzmZZASy69nfvQnuehecTDp38JrT9IXNETA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=marvell.com; dmarc=pass action=none header.from=marvell.com;
 dkim=pass header.d=marvell.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BembnmpmVNV/GM4VM4KUi9CluOuUViKmQB69JhRaWzo=;
 b=nSqJDl7sBhuz8QMr1YNp/OCP86/arhAbOSuYn/Qvw2DHfQBR+vdbWAwzP/uDhCn2owp4WhOSvqJTzvLaAQuPyxxkHcoR7IOplL7hVFKulciDzEG4CsMIr/bKXqMbXjY4GZaBaojvwmFMBmvzUt40er6WUnjDT199pKM22gEtEgk=
Received: from BL1PPFB0715B38B.namprd18.prod.outlook.com
 (2603:10b6:20f:fc04::dbb) by SN7PR18MB5386.namprd18.prod.outlook.com
 (2603:10b6:806:2e1::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 11:36:11 +0000
Received: from BL1PPFB0715B38B.namprd18.prod.outlook.com
 ([fe80::4ebf:8c2a:aee9:bcf3]) by BL1PPFB0715B38B.namprd18.prod.outlook.com
 ([fe80::4ebf:8c2a:aee9:bcf3%4]) with mapi id 15.21.0662.007; Wed, 2 Dec 2026
 11:36:10 +0000
From: Elad Nachman <enachman@marvell.com>
To: Aibing Chen <chenaibing@cmss.chinamobile.com>
CC: "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [EXTERNAL] [PATCH net-next] net: prestera: size the firmware
 version buffer
Thread-Topic: [EXTERNAL] [PATCH net-next] net: prestera: size the firmware
 version buffer
Thread-Index: AQHdghw3G1S499Dh/kSXbq4eS/l+CbdJndkg
Date: Wed, 2 Dec 2026 11:36:10 +0000
Message-ID:
 <BL1PPFB0715B38B330D5A0DEB0343205D25DB4C2@BL1PPFB0715B38B.namprd18.prod.outlook.com>
References: <20261202051549.927-1-chenaibing@cmss.chinamobile.com>
In-Reply-To: <20261202051549.927-1-chenaibing@cmss.chinamobile.com>
Accept-Language: en-US, he-IL
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=marvell.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BL1PPFB0715B38B:EE_|SN7PR18MB5386:EE_
x-ms-office365-filtering-correlation-id: accb50e0-e822-4057-6004-08df50687695
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|1800799024|10070799003|376014|366016|22082099003|18002099003|3023799007|4133799003|38070700021|261021135927099003|56012099006|261022113327099003|261021123027099003|11063799006|261022115727099003|261022075727099003|261022105027099003|261026130827099003|261026135527099003|261026140227099003|261026121527099003|261028144727099003|261021133027099003|261102123227099003|261021121427099003|261021130227099003|261009223027099003|10067099003;
x-microsoft-antispam-message-info:
 itXGwA2u7Y4aiieGwfxpQilIDqD9WsnNo1i+es9nsjv0+rj86055u66KIaCiXY2tylglN+Rnl0HWxyJxKeSb/9ZiKFP2s06UvZMrsk+DzlgTFBk6Oxkq0gjMZedk5snmO6kWicSjHNbMfv//5no3HAqz+jxa9o9efJqONtVg0Fpzjha/RG5Z8f4lwXE3a6BhsjN1qHbCQkCK4qrIq73YF6HdTN0p172mt+/WchWvunkkYDi4P/y5Cwf8vRe6ihs8J8bSkJccXWZXtU8mUfHU/8B2GLAYfHd5WKFZDrSWfiWmyB8yqGPr3LLT2wLGAtYfdz/eKEi39ofUFu1qffWbZ/NxJUwD3NTpsJ4t1LE0SZKssyrRYbQcymyxQ1VwxaOllkFC6xrCOhlq5VSyhMzirY3wv0AD6mX6i/dHNZx8OKHYBCKv0EJnBFbBT5fgYBBmbzlUmGCN9XdBskMPOcvmvmux+pt5ODk2G/MzTpvqe0b+EqJqOTRqdpxc3vIFCIXaVKulOWmK8OleWnIeiuxvakUVTOlra3NNKmJIME8tHxNv3yzOzPVLfu8jYv26wyW4hXTlJawRIzXa2YnOuhsBBozl4ssQnKx5Fg6NwfC2irMus5yDA/ZXmM2C8uAwn3GDRbH8ozgNBZ2bzbj+JsZuTMq1ImdV4alPmgjbcjD/Pfs=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PPFB0715B38B.namprd18.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(10070799003)(376014)(366016)(22082099003)(18002099003)(3023799007)(4133799003)(38070700021)(261021135927099003)(56012099006)(261022113327099003)(261021123027099003)(11063799006)(261022115727099003)(261022075727099003)(261022105027099003)(261026130827099003)(261026135527099003)(261026140227099003)(261026121527099003)(261028144727099003)(261021133027099003)(261102123227099003)(261021121427099003)(261021130227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?clVhaE50bGpYSGFLR2Nycy9tSGQyMTdGUzQrb29MNVBWTzFwZFVVRGZxSlkx?=
 =?utf-8?B?WUY5emViV1F3eU81WThOS0tyNGxzUmVWaUhsblhzS2h2ZjlhdnNWRFZpOU5t?=
 =?utf-8?B?WjhmUG8xdkcrdHpETW9vcnZEaElUZHg0WW5jdEkvNXhKUVZ1Zk5HUS9DRURJ?=
 =?utf-8?B?MGNKNlpzZkgyVVlsUjNZaVlzR0wvTytnd1pqSmNPSkIxcU03Zy95Q1ZPUjhQ?=
 =?utf-8?B?QTNOU0dpRkZDYzAwQVI0b1h4ZzVNUS94SEZqTWtwWWRVbVBNeDNhazJiQW5C?=
 =?utf-8?B?UlY3VVBURXNnbjJTQzFIQkF5RGl5eHVJb0s5RE92VG1hend6YmVlS1o1L29M?=
 =?utf-8?B?d3RtVUJpNWxmZ3RjRnVDZmZSMlN1VldLQkJ5YzlwNTZYYTZZQUdmMFl1U2No?=
 =?utf-8?B?NXNSRGtNdW1KbzU3YkxTdnpldWM4RE5jYUFodlJ6Ti92KzdTczBWVWZDMDBn?=
 =?utf-8?B?T0lmS2xkWWREbkx2OGk4N3lESUZhelhxc3lwcGFyOFpBMDA4ZTRTOEFyem1v?=
 =?utf-8?B?cXJteEJlUXlvVzVyK0pFc3Z0dTVWRlNXaGJIQnJ6eGVMOU5jYkxHZ0NTaTl6?=
 =?utf-8?B?VmtxL2I5SFRBSk5xd3BBQ2FobWwrbUU1MmJueUZGNytsVEhIcnJwWFRhOCth?=
 =?utf-8?B?bXpwdHN3SjB2Tm5IM1RZRzlteEJSaEtxQkRxQ1h5ZXNNa2dCdmNKRDd4ZFJy?=
 =?utf-8?B?TDBlVzBObFJhY0ZqV2Rhdk1KQi9kUzR1QU1qYUpGS3RRU0k4dzh2NVVKMGtl?=
 =?utf-8?B?WkRjeGhibDA1aVNKUVRkNUJ1S1ZCaWRzenB5TzlnTG5FeHhlS2lWVDc5TXBX?=
 =?utf-8?B?dTVMVlBsYkE2SzdzQjR4OWdBcExGNEVMRUV3ZnZkcnhFclg2bDZYR0JuejhS?=
 =?utf-8?B?TzRWOVFXVXdVci9WakRVWVRCZEd3ajJkazlQbkExMVVzcVlpUlVjbEkwdWt4?=
 =?utf-8?B?VWVTTXRBWVdTZEFnV1lWU1BJM0Jzb3BlMmNBZ2U0TG9lemZjek55M0hXcEY5?=
 =?utf-8?B?ZHg0NjkwZTV2WFFMa1RJWkJuWmVqYnRoSFBSb1pydHoraTdaNHlMcnFQNXBz?=
 =?utf-8?B?dzRuNGRlbHQ2NzFSRi9ITzhhVUw3TjR5MUFaNm9Uc0Fldy9zZU9ORnJaL1ho?=
 =?utf-8?B?MWpGVlpmN0ZJZXRrbGhnSFptbUlTVVdjODM4ang0L1J2Tllka21FOUkxL3Zn?=
 =?utf-8?B?dzFQNWxnRkFETmQ2QWFiU2VWblB6eStvV1JUNUxDWXRaNEVuRWtGMXdDVHhD?=
 =?utf-8?B?RDhkdTdSUk91dlJOazIwc1pUdGtUeDhWMjNyVEtsY3JYOFBtbTArTG1WUjNn?=
 =?utf-8?B?aVF1Rm1LYmpmUFFZMkZoa1ZNc04yc21mMWl2aUd4RlFJaWZEQk9JaG41Zkxa?=
 =?utf-8?B?M0ZQMWthWnlaZWNwcEdhODZzamRFRzZMRkpRYThoK2VGVlZLUFQ5WjdBNFVh?=
 =?utf-8?B?dEFXblI5SzdYS3J3TnBaTlpDT3NOcEtXanU3bHNMNTdUSGE2NEE2QmFsUUdF?=
 =?utf-8?B?Qnk1VUoxbXpLcFdqYUloWm53eUZSUHRKVk1PZzFZVTA4cTB6enZvZjQ5cUgz?=
 =?utf-8?B?MThmOEpBTXljQktVWHBkTjNqZWtOUnZwN3lXR2RKRG9BNkY1SExQSmZlc203?=
 =?utf-8?B?NDJyVHFaRWJ6dVVqSklQUTVHYTl1Rm8ySS9rbzVYRWpwbzhEbEgxK2RXR0ty?=
 =?utf-8?B?VlQySkxlZUtKekE5aVdqZnFEVk5VT2t3a2JTSkVwOU9uenQvRkVZMXdrNG15?=
 =?utf-8?B?RytuTGF5NnA1RmJ1M2J6MnJjTWpHbUJDajFVQW9oQ3pwcTBBM2h4Yk1mNlBN?=
 =?utf-8?B?azdnQml6V25uS09MOXRNRUlRY0hZTWNpSytZUlhZSUIxNmN4YVlQWjRPODZC?=
 =?utf-8?B?ZXlNUWVxbmFyR2pYWHhESHp2TzI4MGlPdFRFd0p3U1MrbzhNeGFPT2xZNXNZ?=
 =?utf-8?B?MVNsN2hNS0RwbDRESGhBUkRtVUMvSUdJYXFlVEZmYVRrdHQvYjVqTnNvekY3?=
 =?utf-8?B?bnRDQjB6UkdIMjlocEprWEhDcVZKNVBGSDgrdjN0OURqdmdFWUpXK0FvQ1U3?=
 =?utf-8?B?bjRpVlUvcVcycndMM1UzYlVwcHdxbVZWUjd1aHB0YzJqaURVUGI1WWRHRTFU?=
 =?utf-8?B?dTRKUzRWRk0vMFJMZlFWR1dFNHNQU0h6aHVzNnZzQUNmemQ2eHVuTVFOT0Vi?=
 =?utf-8?B?WENRZkM5UTBLM0ZFSTM4RER5dmkrV2d2c3hqWisvdE1hT3cwMXhRWWdJdnli?=
 =?utf-8?B?bk5wb3MyRXhZVjFsU2NNREd4NHk3TzdNMi9vTi9qd3ZqWWpTRTBkSDROY3hr?=
 =?utf-8?B?ZUEvNFJveG5iTHdFalBOQVJ6aXlZNnlXQmNmRUxRUmp0cUxXazdMd0xBdWI2?=
 =?utf-8?Q?UYxPe9rmpE97JsSrz0PkBkdwROTFYQUYehVnWXGGXmqJ+?=
x-ms-exchange-antispam-messagedata-1: OiEMbrltXdREcA==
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
X-Exchange-RoutingPolicyChecked:
	Yij37CthPXSxuAvNvkz+zYvQtlA/cArXAFmlqKK4bIpsXuCHTzl9q/HKgC7u/xFldS1CYvSEZzxEA8VaQvzTBPnWoashhAYSALSejyWtSGJRTTr6mKfbQ5vr4jwd+DmdLgw24CZ6+1O2minND3j4GEYwEQchBd0Qq4rYBtDc8kO91uEAxxl5QoyJeDS3A1lPRWmMPc6Pj6gYSCf7+ejYPDmYQnN+NKD3Y7vEW8cRrbn+S2DkYfTCysgCZtVkqlJtzGzaBRzOMmMyp0Ms/o3Qa+nBqVQbkOxw1dTJwu67fmifRma+a/EWmnZk3E5D3jkzxRxc4dkCiS40YrcdBXw7Hw==
X-OriginatorOrg: marvell.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BL1PPFB0715B38B.namprd18.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: accb50e0-e822-4057-6004-08df50687695
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 11:36:10.6197
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 70e1fb47-1155-421d-87fc-2e58f638b6e0
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Kc0CBHBiO1YDfPOongAJtaF3fTF4SgxDDymkLS6rDKo7zZ7q3nbXYpphaJIxUTEZh2WfOFd3E58cE56N+UByZA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR18MB5386
X-Proofpoint-GUID: 96i8i_TrAgVXWFN6demWzIEIF5g_fzQA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0NSBTYWx0ZWRfX2paywGaA0iSd
 rWfOp/Po4ZKxDxUF/Ndp/KBQTrRnk5CtRvwqeEHrImJmRXGeCQ9O81cgLlgFlLUacMI9ayKrq9x
 UHVnzt/z+fRjfMHhm0Hq7w1CcnHh2ec=
X-Proofpoint-ORIG-GUID: 96i8i_TrAgVXWFN6demWzIEIF5g_fzQA
X-Authority-Analysis: v=2.4 cv=etJKXYpX c=1 sm=1 tr=0 ts=6b1002af cx=c_pps
 a=8AR2Or5FcovIRbB7TUUKGA==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=-AAbraWEqlQA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=l0iWHRpgs5sLHlkKQ1IR:22 a=EAYMVhzMl8SCOHhVQcBL:22 a=QyXUC8HyAAAA:8
 a=VwQbUJbxAAAA:8 a=R5C9hjxsAAAA:8 a=M5GUcnROAAAA:8 a=yXsAsn2zjgPAbiKYXGUA:9
 a=lqcHg5cX4UMA:10 a=QEXdDO2ut3YA:10 a=OBjm3rFKGHvpk9ecZwUJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0NSBTYWx0ZWRfX6ubTRrg/tixg
 ZolqLidntuvoXDiVuqs8rdclZUr/Pp0qwKofBf+NR1oW12KT0PaMe1D8Coj416NgiKDxgf3cz6V
 VIHoJ0/gF3bVWuOOJkYJcf6vOgelUE3NYeGvSgxWeltZExDlI1BJYHF1+PyYAGlniJ+/0uywoRF
 yTWcSKOF3754fIvPLf07zfExmPY3Y3GlsTdv1RnX3Zp4lmPJC3N1cXUnvK/zOLroiKoWw42aUxV
 t2gi6D5A/8KhoYNj8ddCOYL8MODzEPEjvnTIU6nd1G9LLTW3trrprVWu49RFw+Tz2N/f6H5Lje4
 1RABFk71khztEn5yImCL8JLNyN5yiSt5Lx2vOK94nRQSNnIumP+d03Medp0v6TSevgBLNVKRPTZ
 5DNWywq8nScFSYqa9YpahjSa2S1JkwBibSlt9pOEjs9A7F0kTnP9wSIqmvKZeFikloen/stscPG
 IAVxOMt6S9SARTpt6rg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01

PiBwcmVzdGVyYV9kbF9pbmZvX2dldCgpIGZvcm1hdHMgdGhlIGZpcm13YXJlIHJldmlzaW9uIHdp
dGgNCj4NCj4gICAgICAgc25wcmludGYoYnVmLCBzaXplb2YoYnVmKSwgIiVkLiVkLiVkIiwNCj4g
ICAgICAgICAgICAgICAgc3ctPmRldi0+ZndfcmV2Lm1haiwgc3ctPmRldi0+ZndfcmV2Lm1pbiwN
Cj4gICAgICAgICAgICAgICAgc3ctPmRldi0+ZndfcmV2LnN1Yik7DQo+DQo+IGludG8gYSAxNiBi
eXRlIGJ1ZmZlci4gIFRoZSB0aHJlZSBmaWVsZHMgYXJlIHUxNiwgc28gZWFjaCBjYW4gcHJpbnQg
dXAgdG8NCj4gZml2ZSBkaWdpdHMgYW5kIHRoZSBmb3JtYXQgY2FuIHByb2R1Y2UgMTggYnl0ZXMg
aW5jbHVkaW5nIHRoZQ0KPiB0ZXJtaW5hdG9yLiAgZ2NjIHJlcG9ydHMgdGhpcyBpbiBhIFc9MSBi
dWlsZCwgYW5kIENPTkZJR19XRVJST1IgdHVybnMgdGhlDQo+IHdhcm5pbmcgaW50byBhIGJ1aWxk
IGZhaWx1cmU6DQo+DQo+ICAgZHJpdmVycy9uZXQvZXRoZXJuZXQvbWFydmVsbC9wcmVzdGVyYS9w
cmVzdGVyYV9kZXZsaW5rLmM6MzU5OjQzOiBlcnJvcjoNCj4gICAgICclZCcgZGlyZWN0aXZlIG91
dHB1dCBtYXkgYmUgdHJ1bmNhdGVkIHdyaXRpbmcgYmV0d2VlbiAxIGFuZCA1IGJ5dGVzDQo+ICAg
ICBpbnRvIGEgcmVnaW9uIG9mIHNpemUgYmV0d2VlbiA0IGFuZCAxMiBbLVdlcnJvcj1mb3JtYXQt
dHJ1bmNhdGlvbj1dDQo+DQo+IFRoZSB2YWx1ZXMgY29tZSBmcm9tIHRoZSBkZXZpY2UgZmlybXdh
cmUgYW5kIGFyZSBzbWFsbCBpbiBwcmFjdGljZSwgYnV0DQo+IGdjYyBhbmFseXNlcyB0aGUgZnVs
bCB1MTYgcmFuZ2UuICBTaXplIHRoZSBidWZmZXIgZm9yIHRoZSB3aWRlc3Qgc3RyaW5nDQo+IHRo
ZSBmb3JtYXQgYWxsb3dzLCAiNjU1MzUuNjU1MzUuNjU1MzUiLCBzbyB0aGF0IHRoZSByZXBvcnRl
ZCB2ZXJzaW9uIGNhbg0KPiBuZXZlciBiZSBjdXQuDQo+DQo+IE5vIGZ1bmN0aW9uYWwgY2hhbmdl
IGZvciB0aGUgdmVyc2lvbnMgc2VlbiBpbiBwcmFjdGljZS4NCj4NCj4gUmVwb3J0ZWQtYnk6IGtl
cm5lbCB0ZXN0IHJvYm90IDxtYWlsdG86bGtwQGludGVsLmNvbT4NCj4gQ2xvc2VzOiBodHRwczov
L3VybGRlZmVuc2UuY29tL3YzL19faHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvci8yMDI1MDExMTA2
NDYuYUd4Wjk3VWctbGtwQGludGVsLmNvbS9fXzshIUNSVm1Ya3FXIVR1bHowbk9fVERoTnZxSjdS
TTFCZENjSmE4WEQ3X3lBcjJVWFZ1WHhFRGsxSFNzR3k0eDIxSHBGSmtlWHhPNDJzVzVSZHdWbUcw
bkdpQXBmSEZKbEZCMmhWZmckDQo+IFNpZ25lZC1vZmYtYnk6IEFpYmluZyBDaGVuIDxtYWlsdG86
Y2hlbmFpYmluZ0BjbXNzLmNoaW5hbW9iaWxlLmNvbT4NCj4gLS0tDQo+ICBkcml2ZXJzL25ldC9l
dGhlcm5ldC9tYXJ2ZWxsL3ByZXN0ZXJhL3ByZXN0ZXJhX2RldmxpbmsuYyB8IDIgKy0NCj4gIDEg
ZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQ0KPg0KPiBkaWZmIC0t
Z2l0IGEvZHJpdmVycy9uZXQvZXRoZXJuZXQvbWFydmVsbC9wcmVzdGVyYS9wcmVzdGVyYV9kZXZs
aW5rLmMgYi9kcml2ZXJzL25ldC9ldGhlcm5ldC9tYXJ2ZWxsL3ByZXN0ZXJhL3ByZXN0ZXJhX2Rl
dmxpbmsuYw0KPiBpbmRleCAzM2RlYTEwMWIuLmQ1YTA0YTRiYiAxMDA2NDQNCj4gLS0tIGEvZHJp
dmVycy9uZXQvZXRoZXJuZXQvbWFydmVsbC9wcmVzdGVyYS9wcmVzdGVyYV9kZXZsaW5rLmMNCj4g
KysrIGIvZHJpdmVycy9uZXQvZXRoZXJuZXQvbWFydmVsbC9wcmVzdGVyYS9wcmVzdGVyYV9kZXZs
aW5rLmMNCj4gQEAgLTM1NCw3ICszNTQsNyBAQCBzdGF0aWMgaW50IHByZXN0ZXJhX2RsX2luZm9f
Z2V0KHN0cnVjdCBkZXZsaW5rICpkbCwNCj4gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
c3RydWN0IG5ldGxpbmtfZXh0X2FjayAqZXh0YWNrKQ0KPiAgew0KPiAgICAgICBzdHJ1Y3QgcHJl
c3RlcmFfc3dpdGNoICpzdyA9IGRldmxpbmtfcHJpdihkbCk7DQo+IC0gICAgIGNoYXIgYnVmWzE2
XTsNCj4gKyAgICAgY2hhciBidWZbc2l6ZW9mKCI2NTUzNS42NTUzNS42NTUzNSIpXTsNCj4NCj4g
ICAgICAgc25wcmludGYoYnVmLCBzaXplb2YoYnVmKSwgIiVkLiVkLiVkIiwNCj4gICAgICAgICAg
ICAgICAgc3ctPmRldi0+ZndfcmV2Lm1haiwNCj4NCj4NCg0KUmV2aWV3ZWQtYnk6IEVsYWQgTmFj
aG1hbiA8ZW5hY2htYW5AbWFydmVsbC5jb20+DQo=
