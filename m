Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=59.120.207.196
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496410;
	b=Kirp9u29f4qpkJNqdVO0QCBCjs6VbA0c+FzO4ukb4zxkOaz/O4jTzW2iRMf36NbB6my7
	 wMOK1Yfj2NKOGbawqNkayK1NJqONfxwXMLtE4c4of/LeXIQlSy66g0l8JfbYp7zAbIr0P
	 BjyZ46G/Ft/8za4t7jycjHobbnOx28R69ISLF+roZhP8jtpx1ok9FqYea1ICPmC5RCmGF
	 3kOxCcEWqDcRtbOqVSUw/hmMkSSzBf0On/i+5EFX+xYf5jHe8mnEyi5tbucdbyDKarZbC
	 Xxm4Na0gJZMU5jmRnh/S/njYUveZ4AuW8S5C88GrzBJL1X8wILTDmLnnzrLokeOm0Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496410;
	h=DMARC-Filter:X-UUID:X-CID-CACHE:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:
	 X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:X-UUID:
	 X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:
	 X-CID-RHF:X-UUID:Received:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-originating-ip:x-tm-as-product-ver:x-tm-as-result:
	 x-tmase-matchedrid:x-tm-as-user-approved-sender:
	 x-tm-as-user-blocked-sender:x-tmase-result:x-tmase-version:
	 x-tm-snts-smtp:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=kRsJaf6Lh49bg6n+/iAUBisWQ5vevkHlLUT8/DfyluQ=;
	b=aUCACG1GN3i8KcgP+K70b7wfOBLe6Emnoxfv0BmMhwXrouoPgaujHfcRdIyXDkq8IEXF
	 J2Dps2Z+j+l6nuShP+PKdNT7svXbRiq1L83Vdb4Oq7WjK2Fe2VSsR4NorJCn8gp4dHeVD
	 Hcxaq86m3zFcJJBbbJ7KncbuKAj6LAO6FMdY2yCfLnhDvbVnRPOipivFMi5wSjfC08Iv1
	 YQDBz0/FyrJYCZQLPHcxT3Jz9yz13k6u0QY6vNGluyV3YMqI569nwWLX9Arizr4MAmPE/
	 5f1LBRp1p+Ogex6QcNQY5CgGRHy4KfUvdTELqytPw1A2r54/9IXSYNzqYhs7TD0cnkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=compal.com;
	spf=pass smtp.mailfrom=compal.com;
	arc=none smtp.remote-ip=59.120.207.196
Received: from tpecef21.compal.com (exmail3.compal.com [59.120.207.196])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F39CC606A32C;
	Thu, 17 Dec 2026 08:33:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F39CC606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=compal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=compal.com
X-UUID: 8092e192f9f411f1b2470fb4f881575f-20261217
X-CID-CACHE: Type:Local,Time:202612171616+08,HitQuantity:6
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.20,REQID:2aac2310-2898-4265-8512-32db612818ef,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:291e20b,CLOUDID:eba7e8cc-f14d-4915-b97a-72e083d17f88,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|160|836|865|888|898,TC
	:0,Content:0|14|51|99|100|102|152,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:
	0,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,
	BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 8092e192f9f411f1b2470fb4f881575f-20261217
Received: from sdmg11.sdbg.compal.com [(10.113.168.9)] by tpecef21.compal.com
	(envelope-from <jackbb_wu@compal.com>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1496265366; Thu, 17 Dec 2026 16:33:14 +0800
X-UUID: 7d5429b4f9f411f1907ca11d1ee29896-20261217
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.15,REQID:e10b29c7-baa5-4842-ab68-a83ec9977765,IP:0,U
	RL:0,TC:0,Content:50,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:50
X-CID-META: VersionHash:e276073,CLOUDID:0dcfe8cc-f14d-4915-b97a-72e083d17f88,B
	ulkID:nil,BulkQuantity:0,Recheck:0,SF:80|81|82|83|102|110|111|160|836|865|
	888|898,TC:-5,Content:3|15|50|99|-30,EDM:-3,IP:nil,URL:0,File:130|132|133,
	RT:0,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP
	:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 7d5429b4f9f411f1907ca11d1ee29896-20261217
Received: from sdbmbx13.tpe.compalcomm.com [(10.113.2.137)] by sdmg11.sdbg.compal.com
	(envelope-from <jackbb_wu@compal.com>)
	(Compal Mail Service with TLSv1.2 ECDHE-RSA-AES128-SHA 128/128)
	with ESMTP id 1603229327; Thu, 17 Dec 2026 16:33:09 +0800
Received: from SDBMBX13.tpe.compalcomm.com (10.113.2.137) by
 SDBMBX13.tpe.compalcomm.com (10.113.2.137) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Thu, 17 Dec 2026 16:33:05 +0800
Received: from SDBMBX13.tpe.compalcomm.com ([fe80::fba0:8cce:ba05:6207]) by
 SDBMBX13.tpe.compalcomm.com ([fe80::fba0:8cce:ba05:6207%11]) with mapi id
 15.02.2562.058; Thu, 17 Dec 2026 16:33:05 +0800
From: "Wu. JackBB (GSM)" <JackBB_Wu@compal.com>
To: =?big5?B?V2VuLVpoaSBIdWFuZyAotsCk5afTKQ==?= <Wen-Zhi.Huang@mediatek.com>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>, Sergey Ryazanov
	<ryazanov.s.a@gmail.com>, Johannes Berg <johannes@sipsolutions.net>, "Andrew
 Lunn" <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
	"Jakub Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	=?big5?B?U2hpLXdlaSBZZWggKLitpGi9bik=?= <Shi-wei.Yeh@mediatek.com>,
	=?big5?B?TWluYW5vIFRzZW5nICi0v7nFwkUp?= <Minano.Tseng@mediatek.com>,
	"Matthias Brugger" <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>, Simon Horman <horms@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
	"Yu. Robert (GSM)" <robert_yu@compal.com>, "Chang. Jeff (GSM)"
	<Jeff_Chang@compal.com>, Eric Dumazet <edumazet@kernel.org>
CC: "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "linux-mediatek@lists.infradead.org"
	<linux-mediatek@lists.infradead.org>, "linux-doc@vger.kernel.org"
	<linux-doc@vger.kernel.org>
Subject: RE: [PATCH net-next v15 1/6] net: wwan: t9xx: Add PCIe core
Thread-Topic: [PATCH net-next v15 1/6] net: wwan: t9xx: Add PCIe core
Thread-Index: AQHdjf1WTGhVBawUNki8vT/IsCid4rdg5B17
Date: Thu, 17 Dec 2026 08:33:05 +0000
Message-ID: <51aadd998831417fa3e4441b7c79dab8@compal.com>
References: <20261209-t9xx_driver_v1-v15-0-14d1ca382e75@compal.com>
 <20261209-t9xx_driver_v1-v15-1-14d1ca382e75@compal.com>,<JH0PR03MB780710484EDC7FF2C7DDFB59DA5D2@JH0PR03MB7807.apcprd03.prod.outlook.com>
In-Reply-To: <JH0PR03MB780710484EDC7FF2C7DDFB59DA5D2@JH0PR03MB7807.apcprd03.prod.outlook.com>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-tm-as-product-ver: SMEX-14.0.0.3239-9.1.2019-30386.004
x-tm-as-result: No-10--10.054000-8.000000
x-tmase-matchedrid: tkB2VEODQ1cuv++HU7VXryRFbfQbCufdN0X64jGy2dbsEpKlvft9qgXQ
	/FHYuDw+He/Upp/4ecRtVWnZex/TYtKRE65aapCPLCUZCoB5ayhMcXTtIy+r5LdQknz6f/hFSkz
	4oiO7IAuXWGr9cJmgVFuz8RZ81JM9H+6T9yph9YRgFLgE7TxyQzrXh1RlDGfghE17EBM1S6J4rZ
	uYvUmyxjf8MHPNq3cEyrzRjZhtElOvngkjHjojpGwZG2qI2OBsWa6vTkKxwrLRSbyPS2HFdyJsZ
	0L4JGotA5sjMuzcYBZ5MplrLPgz95rNoit7uwW7rC9QjLSEp8Si1+hGBJaCT1+FZ6osY68QtexY
	btI/Upg=
x-tm-as-user-approved-sender: No
x-tm-as-user-blocked-sender: No
x-tmase-result: 10--10.054000-8.000000
x-tmase-version: SMEX-14.0.0.3239-9.1.2019-30386.004
x-tm-snts-smtp: 1D3B574054A7F27A17AAD298C5B2A50E1D921653DC3240F4A263CAEF9254F4DD2000:8
Content-Type: text/plain; charset="big5"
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

T24gVGh1LCBEZWMgMTcsIDIwMjYgYXQgNDowNCBQTSBXZW4tWmhpIEh1YW5nDQo8V2VuLVpoaS5I
dWFuZ0BtZWRpYXRlay5jb20+IHdyb3RlOg0KDQo+IEkgdGFrZSBpdCB0aGUgbGluayBjaGVjayBp
cyBwbGFjZWQgaGVyZSwgcmF0aGVyIHRoYW4gYmVmb3JlIHRoZSBmaXJzdA0KPiBNTUlPIGFjY2Vz
cywgc28gdGhhdCBpdCBjb25maXJtcyB0aGUgZGV2aWNlIHN1cnZpdmVkIHRoZSB3aG9sZSBpbml0
DQo+IHNlcXVlbmNlICh0aGUgcG9zdGVkIE1NSU8gd3JpdGVzIGFib3ZlIGNhbid0IHJlcG9ydCBh
IGxvc3QgbGluaykgYmVmb3JlDQo+IGJ1cyBtYXN0ZXJpbmcgYW5kIGludGVycnVwdHMgYXJlIGVu
YWJsZWQuIE1ha2VzIHNlbnNlIHRvIG1lLg0KPg0KPiBSZXZpZXdlZC1ieTogV2VuemhpIEh1YW5n
IDx3ZW4temhpLmh1YW5nQG1lZGlhdGVrLmNvbT4NCg0KWWVzLCB0aGF0IGlzIHRoZSBpbnRlbnQu
IFRoZSBoYW5kbGVycyBhcmUgYWxyZWFkeSByZWdpc3RlcmVkIGF0IHRoYXQNCnBvaW50LCBidXQg
ZXZlcnkgaW50ZXJydXB0IHNvdXJjZSBzdGF5cyBtYXNrZWQgdW50aWwgYWZ0ZXIgdGhlIGNoZWNr
Lg0KDQpUaGFua3MgZm9yIHRoZSByZXZpZXcuDQoNCkphY2s=
