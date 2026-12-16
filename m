Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.1.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797427184;
	b=lMYLCdtrwzrPh1iZiJLXNLsZ4aB/eaKfcIBjAJ6Z66Z13K/FBhkcwaauL6j6+iE4/ipt
	 2QkCaUoXCaXdwgwkjIXgsf1oqtKXFXn/39NZLf/PZ/eLwgjpEWy86zPNX0ePUDslZQZaw
	 7NzDkZackjF2qpl28BEzuLgqwc6DV0rCIhWoVaDoF3HzWgVRQO2VqknJTe01mMatdl13f
	 9XQPvVBpWYXtCcbWXVEsf+VDhTMPzuRc8SoAQkTLIytHpv+Zj8rmhtyYxT9zoKj8a1RnF
	 zL91iWEesxsFNotzxZ3y0PVfRB8BXG0Su4zltsMIhxaZ2qeQzK/eQD6RIF9EwA9L5IQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427184;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=t1fmSXgHRcXturfA7xkRk4XDzrx2Uq1VakFSihqY2b0=;
	b=URmXxdkEhmteQFwhvVxZQmMmn+Lr6AfHa2rwBy0gdBKiJ1xUVYeCcYJH83NMwQlnMW/D
	 6ex2+ONohSalu3AZFoyoVkfqlafX9xRlpnVHFmJ1QMWcDTZsYZSa5hXv6Lh/7xFXHKVQZ
	 /MsF3u/AgIZ7HTyL4hAKdUDhg7SK6SNANPr0l2BJ0P9AU1ku16wgie6osVhK9QwI0cL9c
	 x3PPuDoG7GTZy+nvTjgv7q6iBV7CyoHTiABLmin+tMuwEQKUevVwFjAY/hhkBQCJuDa1Q
	 k2Ipe07Ygs0OIgL+j2EfvwCA10l1aWpeWKoLa1GY94CBx0yzIVqM1SfdzhCYwGhm+aQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=dY5HB5hJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.1.2
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazolkn19011002.outbound.protection.outlook.com [52.103.1.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0C14606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:19:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0C14606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=dY5HB5hJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=v8f/a6xd34x6zNlzkYiKUOWWRuTdbzN2763tNEUXM7zsW2nQqjP0GgI71Dvm15RqWzFH+Fvo98CTdYL/tfwQgZ0LFZ9H50+EfBIHc0D8jYn1gnThafgyH/eL19DKOBiUvuY+KrnPVWp0cxuFC3p1syoYd46KRbQnAwj5lPIzzfuRKpLrtxPWAyJ02NldITZ9VQWinc0aFoNjPz7IOY2HJzSRkhgnvX60ZrTnh3IIcfxg/fPXLb7AzsD2/C+VaFWt/uh4Vjl04IdW91uN6eGOYldG3dxXhHQO7eyqT8hpZRmz4Pl37YfPonmuNZY8QLtn1W1zLofHaqi8+EraqTUAtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=t1fmSXgHRcXturfA7xkRk4XDzrx2Uq1VakFSihqY2b0=;
 b=tRmpdk0DOpSlbU6dN4xEEz8gdONh4/g3HMKc27A2/UKTzX6jwe2oKW6IwyLbh7C2vFmbSh5g/J6J1T0SUv6LnvOXWSlQT+r3yEvf3UpuiR8tUvHVwI2QavLHmfIkqBD4fRwTUbOGn/Ufif1fmby+rVbjlBUA3coD2ExCY4q8eGIl4HTt+JgQV2ely5uy93andRq/yo90LFN1XloJZJaoqqfLPYQ+Li80maB8mGAmhpD0xlQYM7mriXhOHV5pkNRgG6DZlXqD6Q3DsY8/uEagSTSi+h050rzraGot4v6/0cVtA7Tfs9Qie/WGdvwpc9xZpgWEH+ZaOnfLiMh18YPPCw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=t1fmSXgHRcXturfA7xkRk4XDzrx2Uq1VakFSihqY2b0=;
 b=dY5HB5hJ+Os9n5JZQeZKgeMhTV82sVaY5WDeLL3Rn+7VJdsRow3e/isrjlleahJQkfkE4p7OhuD9yKIV36rTGauWf3RRVLJR7GqP3iDK5JkmTgex/CsN87TFRfJcjp8+SqSyLY5cAAt4AbddLqUOnmVRx3e1f9452uC15A+5RODm7mLvA1BZTrQ+dqZjIm3YSyorKbmVyiN7+t4CQr/YRR4qDQk5OkasZT7AkX5nB+lw0wRi+jNE915Wei5eL2CY41HlJgNwphmdNJJsbYkxJg+K04Mmy0NnDe6D1fTc78iZKfbWHsEJf/QaqURe3cDhm7Xms8zSz6eV5NG2Y+PbIQ==
Received: from DM5PR20MB2134.namprd20.prod.outlook.com (2603:10b6:4:b1::39) by
 DS0PR20MB5757.namprd20.prod.outlook.com (2603:10b6:8:136::19) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.18; Wed, 16 Dec 2026 13:19:41 +0000
Received: from DM5PR20MB2134.namprd20.prod.outlook.com
 ([fe80::e2cb:726e:b28:262f]) by DM5PR20MB2134.namprd20.prod.outlook.com
 ([fe80::e2cb:726e:b28:262f%5]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 13:19:41 +0000
From: chan luna <NicoleBarnes6102@outlook.com>
To: "pjw@kernel.org" <pjw@kernel.org>, "palmer@dabbelt.com"
	<palmer@dabbelt.com>, "aou@eecs.berkeley.edu" <aou@eecs.berkeley.edu>,
	"alex@ghiti.fr" <alex@ghiti.fr>, "linux-riscv@lists.infradead.org"
	<linux-riscv@lists.infradead.org>
CC: "akpm@linux-foundation.org" <akpm@linux-foundation.org>,
	"baoquan.he@linux.dev" <baoquan.he@linux.dev>, "rppt@kernel.org"
	<rppt@kernel.org>, "pasha.tatashin@soleen.com" <pasha.tatashin@soleen.com>,
	"pratyush@kernel.org" <pratyush@kernel.org>, "kexec@lists.infradead.org"
	<kexec@lists.infradead.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: [PATCH v2 1/2] riscv: kexec_file: validate section index before
 reading section name
Thread-Topic: [PATCH v2 1/2] riscv: kexec_file: validate section index before
 reading section name
Thread-Index: AQHdjV/p77rGayE8fUm30b+nVKrwhg==
Date: Wed, 16 Dec 2026 13:19:41 +0000
Message-ID:
 <DM5PR20MB2134B1E40E291896354A1452D25E2@DM5PR20MB2134.namprd20.prod.outlook.com>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM5PR20MB2134:EE_|DS0PR20MB5757:EE_
x-ms-office365-filtering-correlation-id: 69e7e96b-20f8-44a1-b76e-08df5b773e3b
x-microsoft-antispam:
 BCL:0;ARA:14566002|24071999003|15030799006|19101099003|4140399003|25010399006|39105399006|15080799012|20031999006|19110799012|8060799015|31061999003|8062599012|41001999006|24121999003|22091999003|41105399003|40105399003|260806224601699006|261005200801699003|11120399003|261007181701699018|26121999007|102099032|440099028|3412199025;
x-microsoft-antispam-message-info:
 =?gb2312?B?a0htcm1oRjA1VERZUkxiZEg5V1paSEUxNGs3TmFwMWZTNWV4SU5ZakJWMlhB?=
 =?gb2312?B?QVNvdTZoNzNpemRJODBvY0EvS1UwZVBiZEdsbWtOK2FiRlYxLzd4U085ZEc4?=
 =?gb2312?B?NFA5RTBMWHJOWWRyOGZMYmU4SlRwbFJmNERWZHBDdzFUTXM3KzExS0t6VGVt?=
 =?gb2312?B?VjdYVDlzMWZIQkRQVzN4YndnTU9NTHJKYno2bkJBTWVxd1M2dEpZYzdFdTlT?=
 =?gb2312?B?SXhoZUtXYWtQeEJ5dkpaNTRadkpFN2cvL1M4V3ZiaitiamN5MCsydmhVdzBR?=
 =?gb2312?B?VWs0WlRtaFpSSkYyb2xkeGRIMWd1clhuYVBxQVRBQkg1a05HNjNoc1kwaGpU?=
 =?gb2312?B?VnVDV0hLRFZ1TE4xY2xwd2NmY3ExVVZ3OFJIRkJvZitWbDAvQnFoUHEyU1ZM?=
 =?gb2312?B?K2JLWUdWb1FLdEdFY3M4RzNyb3dGbm8wSTc2NjhEb2hSVzNXN0dtL1F1WnJx?=
 =?gb2312?B?Y3lHNTl2MUYybG5QNVE3Q0xUWGc2NlIxU2o4T0V5RUVqdEhrdXduSkh6cXJm?=
 =?gb2312?B?UmNCV1ArWlV1QmRaTjJoUm5EN1RuczJXM203STd2dk53Y2xETkFjd2hOL2l6?=
 =?gb2312?B?Sm5tK1NlbC9LdHJldFhpUU5Rclo5Z1NYV1JNZXlwOTZDdFJBelQxaEJFVTRx?=
 =?gb2312?B?eXNpSXJwUUlTd2I2VE1aalBIT0I4WHdvejBsOEtzalJ2aTFyT24rNStZb2Zs?=
 =?gb2312?B?dmErVGtRTWdwNDMzNXdDYzRWemRKSHp6WmNIVUVIUitOMVU5VCt4b0ZWR0l6?=
 =?gb2312?B?SzVrVndoSGgrdC8zeG9OcjhZVXEzUmVGaThob2ZvWjJMQTRmR2IybXhIa2ps?=
 =?gb2312?B?dnlabGFJSUlVOElsM0I0V1B1MnNvaUFXbDExYXRQVEZ6SkpBTkpXbUpyOVE3?=
 =?gb2312?B?RjJkbEs2R2VHL2YzTkVvRU96cmlPTDBHVGUxejNhVnNJYTlMNU82T2I3cGsy?=
 =?gb2312?B?N1JPSmlKYkFlUGIxcFM1SzFidnlVN0ZrZ3NuWlJtMUNNS0d4blE2WWpBWGtw?=
 =?gb2312?B?MUN2TDJFbmdmOXNOMTNzS0Q3a1RLd3o4RHpIYU1CclJMYWdwV2luUzN1b0ps?=
 =?gb2312?B?bXJ1Q1dLRnc5WC9rQjRTaDNKTjVMd09GdlVxZUlJSnA1V01pdS92dFJwWlA1?=
 =?gb2312?B?dk4vYzcvQjlEZHo2Rm81TGx3NTRzaTZsZmtoK0U5SVYydVdhdUJ1bDZ4K2Jx?=
 =?gb2312?B?K3MzeU9memRPVTVjNTBQVjl0bzNOQ0tUMGwzWVM4d3UwNk9CYld3Mm56ZnJw?=
 =?gb2312?B?ZUhPZEdtaVZBUEVUVTB6WjZOaFYrTzhUUXNFMWJYSXJ5ZFE1MUQrc2Z3VHVW?=
 =?gb2312?B?ZmgxZENPbVI1WkZ5enFQTE8yQTlRT1dHUXFBVkVLcFM4b0oyMXNCNmh6dStH?=
 =?gb2312?B?TGpWRjg0a0I0WnJuQTVjc2dYS24zT25EM3R4UytqT0UzSzZmYUhlNDgwZ0Rw?=
 =?gb2312?B?bEp2Z3R0TzlhQjFMWnlWWVZHOHl0Tk84UnhNaHNIckhtNHBtU0gyK1hRY2ov?=
 =?gb2312?B?RFlNQ2RqeEdoZitYL3JxQjczaktDbDB6RjBWTGt6RDZaUXM5QzUwNkw5ZVVR?=
 =?gb2312?B?djhGTGJrUXVDVXdiVnhBRGVoMkRuK3YrdkJqYk1USk9vVnlDMElPV3g2NzBH?=
 =?gb2312?B?YjZPUURPU2d1UnZOOWtDTzVJNVNiMXJGS1hJQ0ZpUzFQN1ZMWHNCMmpWL3k1?=
 =?gb2312?B?am1pYnRMRzVMa0VuYWprdkMzR3NJYU9aOExPTGZjNVVaY3haZk5hNytTbFk2?=
 =?gb2312?Q?lDpX/HoBcQ1uxfj5S8=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?gb2312?B?SFVaYnF5RS9hcVNBNCt0UDg3Y3VLVWEwY0JxOFdYbDQzbUtZSHd0Y1MrQTFY?=
 =?gb2312?B?RFRJb2dqaWJ5UnZPc3NlRmVPejJVVVQzMkZSOGUxaVBKUFpOSldNRzJSWDd2?=
 =?gb2312?B?MlJCMkZGT0F0a0p5QXd6VnFNOHU4dyttcUNGZCtSa3lMdnlhUDdzc1VSZER0?=
 =?gb2312?B?allCdTgrZnVFVnpMc2gzUWw4WWp5T1FYdGtLczhPK3JXVlovRExuSDFFeHhu?=
 =?gb2312?B?Sm9iR3psS3laTHRKY3JwR2dUYlVyRWI0Vno2Yk11SCsyem9QTitMa21YelYy?=
 =?gb2312?B?M3NpelYzSmoxYTlmd053bW8yVDdzUlNiN09XMTluMmorbCs2S1daMUZIWENX?=
 =?gb2312?B?VXFjaTBkdmxxdDVJdm9ldjJNM2hWS0R3aUlncnpyTjlhT3R1bXhOdWhKZWNz?=
 =?gb2312?B?VGE1YWZ3YWZqUHJYMTBDbGxoSWtEY2gyUi9tZjVUZ2FyMTFGZFZUZTNyRklv?=
 =?gb2312?B?aFVkNURjUUNlaFBkMjVoekR5REl2RjhDSFJHM1JYenNVK2c1TWszd3lDRFBm?=
 =?gb2312?B?K3lHbTJKRU0wVXhFOXlhejFRMEthTGc4a1ViMSt6bkNESXozQVZpRHNFRmlB?=
 =?gb2312?B?aXNhbkEvNU9mcWpEYStNSGNnbHVYcmFaeDJtVnlxL0ExVG1xREkzbHQ5ZG15?=
 =?gb2312?B?MzZaT012YlhSaU9IQnhrSWo5MjZ0YUR5WnNaOGJKM01IMUx3aU1vMXJ6RldT?=
 =?gb2312?B?R2FHbHF0SXdoWWYrOUxLUHB1cVZMNll5L0Q4YW94dTJLd1dUell4NWJrU0R6?=
 =?gb2312?B?MjZLU1dFcjFENUlpMDRWNVhDR1dkUGJCajh2S3NSZXYyVmpsdkxiMTlUUXdz?=
 =?gb2312?B?WTBRYnFwUHNERjhaK0R3Y0MrSVRFSlB4ZVF1ZWxoblZDSnZ6SmpQbitzczNL?=
 =?gb2312?B?bGdtQ211YTNKRmRvK2tUaUNtYnk2dEU2QzNvUm5rUmNhdHBydVJyNldDTzBv?=
 =?gb2312?B?MWltRCtuRHhzdjJtZ0NvWGRyVDNLdmlCRUhWeE1oVlpkM2lXWWx2L3FsOU41?=
 =?gb2312?B?bnVaemg3REozNk5oTFFzRElQS1NRT3dCdnNSS0UxdzRmanFPWmswNkc1QXJJ?=
 =?gb2312?B?alNya2d3Y3A4RlVYM3VaK2E4ZHBpTWJBU3h1VGpqMnh0SURwcGRTUVZjNlpU?=
 =?gb2312?B?RFF4ZjV2cU5XOVB3czdobDlWLzNEZGF3VDRwZElNMUg1ZU5DbXlYZ241WkVx?=
 =?gb2312?B?eHBJeWxJVnRJQ1lLSEd0TCtvbXFxQ3pXNDhPQUtmK21hSmdXanNlT0IyU21z?=
 =?gb2312?B?SGVrMlJlRE5NYTZNb2pTVXJWWHZHeGZxNjE4RzR1L255WXlLTGk4aHlpcVEy?=
 =?gb2312?B?aHBneUx5MTNFL0ZhQ2daeGhYWXl2bjFoY2V5S0thcEdWWS9BQ2dweVVwNkNu?=
 =?gb2312?B?UmJ6RXJGTjNBT25HM1l1VFlZYi9hQUpINy9YZFVxRXVGMTNEZHJCb1BncXVm?=
 =?gb2312?B?SkF6bHkvcm5wcHI5QzBhT2c2Um92N2FJcVlaekdVYjhRc3I0YklhRUdyeGFF?=
 =?gb2312?B?eUU1M01RU1VPZCs2Sm9aTjNuV0prd2QwdG8wbkZPQW82VlFXVnZhL2grUDUr?=
 =?gb2312?B?dWNrT21jaG1MZFg5eU5VWTl6K3BxZ0FDTXR3Qy95S1VvSDBIVkJlNUdRMmZw?=
 =?gb2312?B?b2RtWVExUTJNODdEMHNuWDU0Z0pGODQ1cUg2S1pHWDlTYjFteE5YVTVQRkpa?=
 =?gb2312?B?ckN6YXVYK29TbHNJeWltNGV4RXIrTXNKSy9RRmFvRlZhT2JqVmxVdm9SdlRD?=
 =?gb2312?B?TGZVZmt4Z3p1citrVlBaTlkxMWRRUkpCWXdkZXdZTk05elZ1V21VSk9tZEsv?=
 =?gb2312?B?R0h1VG5pSXJUc3kwNkNMT0RJcWFnL0RXTjJ4ckY3OHgyRURJY3Fud0lOVUlC?=
 =?gb2312?Q?lMXY+2Qj4obbq?=
Content-Type: text/plain; charset="gb2312"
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
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM5PR20MB2134.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 69e7e96b-20f8-44a1-b76e-08df5b773e3b
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 13:19:41.2753
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR20MB5757

RnJvbTogbHVuYSBjaGFuIDxuaWNvbGViYXJuZXM2MTAyQG91dGxvb2suY29tPgoKV2hlbiBzeW0t
PnN0X25hbWUgaXMgMCwgYXJjaF9rZXhlY19hcHBseV9yZWxvY2F0aW9uc19hZGQoKSByZWFkcwpz
ZWNoZHJzW3N5bS0+c3Rfc2huZHhdLnNoX25hbWUgYmVmb3JlIGNoZWNraW5nIHN0X3NobmR4LiBG
b3IgU0hOX0FCUwpvciBhbiBpbmRleCA+PSBlX3NobnVtIHRoaXMgcmVhZHMgcGFzdCB0aGUgc2Vj
dGlvbiBoZWFkZXIgdGFibGUuIFRoZQppbi10cmVlIHB1cmdhdG9yeSBoYXMgbm8gc3VjaCBzeW1i
b2wsIHNvIG9ubHkgYSBtYWxmb3JtZWQgcHVyZ2F0b3J5CnRyaWdnZXJzIGl0LgoKTW92ZSBzeW1i
b2wgbmFtZSBsb29rdXAgaW50byB0aGUgb3V0LW9mLXJhbmdlIGVycm9yIGJyYW5jaCBhZnRlcgpo
YW5kbGluZyBTSE5fQUJTIGFuZCBjaGVja2luZyBzeW0tPnN0X3NobmR4ID49IHBpLT5laGRyLT5l
X3NobnVtLgpVc2Ugc3RydGFiICsgc3ltLT5zdF9uYW1lIHdoZW4gbm9uLXplcm8gYW5kICI8dW5u
YW1lZD4iIG90aGVyd2lzZSwgYW5kCnJlbW92ZSB0aGUgdW51c2VkIHNoc3RydGFiIGxvb2t1cC4K
CkZpeGVzOiA4MzhiM2UyODQ4OGYgKCJSSVNDLVY6IExvYWQgcHVyZ2F0b3J5IGluIGtleGVjX2Zp
bGUiKQpTaWduZWQtb2ZmLWJ5OiBsdW5hIGNoYW4gPG5pY29sZWJhcm5lczYxMDJAb3V0bG9vay5j
b20+Ci0tLQpDaGFuZ2VzIGluIHYyOgotIEFkZCBGaXhlcyB0YWcuCi0gTWF0Y2ggYXV0aG9yIGFu
ZCBTaWduZWQtb2ZmLWJ5IG5hbWUgYW5kIG1vdmUgdGVzdCBub3RlIGJlbG93ICItLS0iLgoKVGVz
dGVkIHVuZGVyIFFFTVUgdmlydCB3aXRoIEtBU0FOIGFuZCBhIHRlbXBvcmFyeSBLVW5pdCB0ZXN0
IGNvdmVyaW5nCnVubmFtZWQgU0hOX0FCUyByZWxvY2F0aW9ucyBhbmQgb3V0LW9mLXJhbmdlIHNl
Y3Rpb24gaW5kaWNlcy4KCiBhcmNoL3Jpc2N2L2tlcm5lbC9tYWNoaW5lX2tleGVjX2ZpbGUuYyB8
IDIyICsrKysrKysrKysrLS0tLS0tLS0tLS0KIDEgZmlsZSBjaGFuZ2VkLCAxMSBpbnNlcnRpb25z
KCspLCAxMSBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9hcmNoL3Jpc2N2L2tlcm5lbC9tYWNo
aW5lX2tleGVjX2ZpbGUuYyBiL2FyY2gvcmlzY3Yva2VybmVsL21hY2hpbmVfa2V4ZWNfZmlsZS5j
CmluZGV4IDI2Y2QyYThiZDAuLmVkZTE5Y2Q3MWMgMTAwNjQ0Ci0tLSBhL2FyY2gvcmlzY3Yva2Vy
bmVsL21hY2hpbmVfa2V4ZWNfZmlsZS5jCisrKyBiL2FyY2gvcmlzY3Yva2VybmVsL21hY2hpbmVf
a2V4ZWNfZmlsZS5jCkBAIC0xMzMsMTUgKzEzMywxNCBAQCBpbnQgYXJjaF9rZXhlY19hcHBseV9y
ZWxvY2F0aW9uc19hZGQoc3RydWN0IHB1cmdhdG9yeV9pbmZvICpwaSwKIAkJCQkgICAgIGNvbnN0
IEVsZl9TaGRyICpyZWxzZWMsCiAJCQkJICAgICBjb25zdCBFbGZfU2hkciAqc3ltdGFiKQogewot
CWNvbnN0IGNoYXIgKnN0cnRhYiwgKm5hbWUsICpzaHN0cnRhYjsKKwljb25zdCBjaGFyICpzdHJ0
YWI7CiAJY29uc3QgRWxmX1NoZHIgKnNlY2hkcnM7CiAJRWxmNjRfUmVsYSAqcmVsYXM7CiAJaW50
IGksIHJfdHlwZTsKIAotCS8qIFN0cmluZyAmIHNlY3Rpb24gaGVhZGVyIHN0cmluZyB0YWJsZSAq
LworCS8qIFN0cmluZyB0YWJsZSAqLwogCXNlY2hkcnMgPSAodm9pZCAqKXBpLT5laGRyICsgcGkt
PmVoZHItPmVfc2hvZmY7CiAJc3RydGFiID0gKGNoYXIgKilwaS0+ZWhkciArIHNlY2hkcnNbc3lt
dGFiLT5zaF9saW5rXS5zaF9vZmZzZXQ7Ci0Jc2hzdHJ0YWIgPSAoY2hhciAqKXBpLT5laGRyICsg
c2VjaGRyc1twaS0+ZWhkci0+ZV9zaHN0cm5keF0uc2hfb2Zmc2V0OwogCiAJcmVsYXMgPSAodm9p
ZCAqKXBpLT5laGRyICsgcmVsc2VjLT5zaF9vZmZzZXQ7CiAKQEAgLTE1NSwyMyArMTU0LDI0IEBA
IGludCBhcmNoX2tleGVjX2FwcGx5X3JlbG9jYXRpb25zX2FkZChzdHJ1Y3QgcHVyZ2F0b3J5X2lu
Zm8gKnBpLAogCQlzeW0gPSAodm9pZCAqKXBpLT5laGRyICsgc3ltdGFiLT5zaF9vZmZzZXQ7CiAJ
CXN5bSArPSBFTEY2NF9SX1NZTShyZWxhc1tpXS5yX2luZm8pOwogCi0JCWlmIChzeW0tPnN0X25h
bWUpCi0JCQluYW1lID0gc3RydGFiICsgc3ltLT5zdF9uYW1lOwotCQllbHNlCi0JCQluYW1lID0g
c2hzdHJ0YWIgKyBzZWNoZHJzW3N5bS0+c3Rfc2huZHhdLnNoX25hbWU7Ci0KIAkJbG9jID0gcGkt
PnB1cmdhdG9yeV9idWY7CiAJCWxvYyArPSBzZWN0aW9uLT5zaF9vZmZzZXQ7CiAJCWxvYyArPSBy
ZWxhc1tpXS5yX29mZnNldDsKIAotCQlpZiAoc3ltLT5zdF9zaG5keCA9PSBTSE5fQUJTKQorCQlp
ZiAoc3ltLT5zdF9zaG5keCA9PSBTSE5fQUJTKSB7CiAJCQlzZWNfYmFzZSA9IDA7Ci0JCWVsc2Ug
aWYgKHN5bS0+c3Rfc2huZHggPj0gcGktPmVoZHItPmVfc2hudW0pIHsKKwkJfSBlbHNlIGlmIChz
eW0tPnN0X3NobmR4ID49IHBpLT5laGRyLT5lX3NobnVtKSB7CisJCQljb25zdCBjaGFyICpuYW1l
ID0gIjx1bm5hbWVkPiI7CisKKwkJCWlmIChzeW0tPnN0X25hbWUpCisJCQkJbmFtZSA9IHN0cnRh
YiArIHN5bS0+c3RfbmFtZTsKKwogCQkJcHJfZXJyKCJJbnZhbGlkIHNlY3Rpb24gJWQgZm9yIHN5
bWJvbCAlc1xuIiwKIAkJCSAgICAgICBzeW0tPnN0X3NobmR4LCBuYW1lKTsKIAkJCXJldHVybiAt
RU5PRVhFQzsKLQkJfSBlbHNlCisJCX0gZWxzZSB7CiAJCQlzZWNfYmFzZSA9IHBpLT5zZWNoZHJz
W3N5bS0+c3Rfc2huZHhdLnNoX2FkZHI7CisJCX0KIAogCQl2YWwgPSBzeW0tPnN0X3ZhbHVlOwog
CQl2YWwgKz0gc2VjX2Jhc2U7CgpiYXNlLWNvbW1pdDogMDdhYTRiMDJiZWVlNGE0NTdmNGQ5NmIz
YTI2ZDFhNTFmYWEyNTM4Zgo=
