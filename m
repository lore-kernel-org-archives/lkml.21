Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=59.120.207.196
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796364946;
	b=NFcX5aNgDVapQkXfPy3wpQdiB4lsxObzyauyBw2v+tpOZtxy4FXdQ9XSLQFmhNzoxW+1
	 P+8xPf3uZbUaXwEoZN2nnLmENnrWlKVg60gzQE+yHbUjGCI0ervH2cLHgxu0CJ/Njev4h
	 jF2FGh2lpvQt8/OBwLM2xxxx5ZaD2CYsJfL1xJ1LUevLyyXG3ap1aJnF1c3za2Pqyv8US
	 jhV/uBiiDRjsx+IB8r44eB9THrf2/A2ZsT8LQIucfiq9xqHL1dK0zdUJh+xr3nP7Yzw+V
	 VpSpAmViJ0YnaQ7WFV1uZLifa9GEzfrd4XFQkSz3aCn5Yxb3vXe8ePFHPE1vcKRHlKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364946;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:X-UUID:X-CID-P-RULE:
	 X-CID-O-INFO:X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:
	 X-UUID:Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-originating-ip:x-tm-as-product-ver:x-tm-as-result:
	 x-tmase-matchedrid:x-tm-as-user-approved-sender:
	 x-tm-as-user-blocked-sender:x-tmase-result:x-tmase-version:
	 x-tm-snts-smtp:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=y2c0Hk4gWSFeIVrSY7PcufuiHpNstkTw9SsII33Dh9g=;
	b=vPfZWrUg1t175+id1qICsupYPDMf2ZK4EtrWkUutHsejZbSbUTX8f/CA27m1xPR6UYep
	 G6FNFPxTe4bpRs6XoH1Qaqkbv144B0MGoaiPVZL/PE/3sf9DTu/7RKNqWef9iLnlajEJc
	 +ORYjSgVMffgEkGyndg58sao2Sl+IOcPxDPIn/d9m5jEmjVkCn4/cgZJ2PUnNC/mzqI6C
	 MxjF5n/grt2Wu+56ydlCU9cv1rnyF3eJ5fW4+tuNX4xNhNxam4OrkOJcI7HqHC4U30cuW
	 CcorQJnvSHkz4jj5Y1jrz4T6H+wy9xi5VscnfyQlJjB1fq5LkLEsPDVu32GrFS+zcqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=compal.com;
	spf=pass smtp.mailfrom=compal.com;
	arc=none smtp.remote-ip=59.120.207.196
Received: from tpecef22.compal.com (exmail3.compal.com [59.120.207.196])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E25D0606A336;
	Fri,  4 Dec 2026 06:15:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E25D0606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=compal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=compal.com
X-UUID: 203cd1a8efaa11f1a87c2323a98e90a4-20261204
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.20,REQID:7a8a0e9c-ad89-41e2-b929-278dfdfde3f8,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:291e20b,CLOUDID:1ef7ba31-f289-4656-bb36-27baf4489f11,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|836|865|888|898,TC:-5,
	Content:0|15|50|99,EDM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:n
	il,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 203cd1a8efaa11f1a87c2323a98e90a4-20261204
Received: from sdmg11.sdbg.compal.com [(10.113.168.9)] by tpecef22.compal.com
	(envelope-from <jackbb_wu@compal.com>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1334258798; Fri, 04 Dec 2026 14:15:38 +0800
X-UUID: 1c07e46aefaa11f1907ca11d1ee29896-20261204
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.15,REQID:58ebb4c5-09f7-4219-80f7-b599615af584,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:e276073,CLOUDID:3d1ec2e1-43f2-411b-86cd-4d367782e911,B
	ulkID:nil,BulkQuantity:0,Recheck:0,SF:80|81|82|83|102|110|111|836|865|888|
	898,TC:-5,Content:0|15|50|99,EDM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS
	:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,A
	RC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 1c07e46aefaa11f1907ca11d1ee29896-20261204
Received: from sdbmbx13.tpe.compalcomm.com [(10.113.2.137)] by sdmg11.sdbg.compal.com
	(envelope-from <jackbb_wu@compal.com>)
	(Compal Mail Service with TLSv1.2 ECDHE-RSA-AES128-SHA 128/128)
	with ESMTP id 1305709326; Fri, 04 Dec 2026 14:15:31 +0800
Received: from SDBMBX13.tpe.compalcomm.com (10.113.2.137) by
 SDBMBX13.tpe.compalcomm.com (10.113.2.137) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.56;
 Fri, 4 Dec 2026 14:15:27 +0800
Received: from SDBMBX13.tpe.compalcomm.com ([fe80::cc21:35af:fde7:7d28]) by
 SDBMBX13.tpe.compalcomm.com ([fe80::cc21:35af:fde7:7d28%11]) with mapi id
 15.02.2562.056; Fri, 4 Dec 2026 14:15:27 +0800
From: "Wu. JackBB (GSM)" <JackBB_Wu@compal.com>
To: "netdev-bot+sashiko@kernel.org" <netdev-bot+sashiko@kernel.org>
CC: "loic.poulain@oss.qualcomm.com" <loic.poulain@oss.qualcomm.com>,
	"ryazanov.s.a@gmail.com" <ryazanov.s.a@gmail.com>,
	"johannes@sipsolutions.net" <johannes@sipsolutions.net>,
	"andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>, "davem@davemloft.net"
	<davem@davemloft.net>, "kuba@kernel.org" <kuba@kernel.org>,
	"pabeni@redhat.com" <pabeni@redhat.com>, "wen-zhi.huang@mediatek.com"
	<wen-zhi.huang@mediatek.com>, "shi-wei.yeh@mediatek.com"
	<shi-wei.yeh@mediatek.com>, "Minano.tseng@mediatek.com"
	<Minano.tseng@mediatek.com>, "matthias.bgg@gmail.com"
	<matthias.bgg@gmail.com>, "angelogioacchino.delregno@collabora.com"
	<angelogioacchino.delregno@collabora.com>, "horms@kernel.org"
	<horms@kernel.org>, "corbet@lwn.net" <corbet@lwn.net>,
	"skhan@linuxfoundation.org" <skhan@linuxfoundation.org>, "Yu. Robert (GSM)"
	<robert_yu@compal.com>, "Chang. Jeff (GSM)" <Jeff_Chang@compal.com>,
	"edumazet@kernel.org" <edumazet@kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>, "linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "linux-mediatek@lists.infradead.org"
	<linux-mediatek@lists.infradead.org>, "linux-doc@vger.kernel.org"
	<linux-doc@vger.kernel.org>
Subject: Re: [PATCH net-next v14 1/6] net: wwan: t9xx: Add PCIe core
Thread-Topic: [PATCH net-next v14 1/6] net: wwan: t9xx: Add PCIe core
Thread-Index: AQHdg7bboFK1Iaxt4UOQlSnKJG+jIw==
Date: Fri, 4 Dec 2026 06:15:27 +0000
Message-ID: <8438a51cfc5746c289c89458432b8017@compal.com>
References: <20261202-t9xx_driver_v1-v14-1-08ebc870ea94@compal.com>,<179629119600.3146.12340573869676520153@kernel.org>
In-Reply-To: <179629119600.3146.12340573869676520153@kernel.org>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-tm-as-product-ver: SMEX-14.0.0.3239-9.1.2019-30360.005
x-tm-as-result: No-10--8.310100-8.000000
x-tmase-matchedrid: OcgHo5wAKs4uv++HU7VXryRFbfQbCufdN0X64jGy2dZJTOxleK2tZuZd
	NI5cmL7EsdzeBfTA9wKaQZgzvMO2wr0Bjp90HfWyN8p8TeI8dTfDhdTz71dT7Jbnok73nmRgrn7
	EitKy734CrYxQ0beBiaCPQRSqHA11+f1v71xAsKQftZuMZfm2SYYvRkePEUAegWl+IkIeOg9jG9
	3chn7caNqqokyDaAdkvkLwFYZ6ulntnKX3cozCp6niWcyxO9yF7dPAJIBRcp2XYoGYte3R6lGwo
	gsb32RHxSF1GR5tX14oPAmMcP1Un4GfLhi28x4YDUrmqwp4edD1VGQ8lr6yrg+bXnHKG3yVJPlT
	eUnhPwqs0m4CN4NCDVo7GmCOJYd1+LH4VPpSV+vvY/f+HiCrksuKH36cdqLIJoC10E4kIWNhLbi
	ZqwgxVvfmS0OXlHfOWJ2e/o908FQjNaRwxdP7kAvB74JfsGZv/CgXf8em1kRtLiYKODH9EdUFU9
	k3WNyhffeEz7PBAYdXZTa8hnBGAboEaed5Mw+R3Yzqr3OuqCIHgYhVdo4whQ==
x-tm-as-user-approved-sender: No
x-tm-as-user-blocked-sender: No
x-tmase-result: 10--8.310100-8.000000
x-tmase-version: SMEX-14.0.0.3239-9.1.2019-30360.005
x-tm-snts-smtp: 8B2671C2BFA49D04B50C318F34493D63657A2637EBCAC9CE623C1EAA3C6C361B2000:8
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

VGhhbmtzIGZvciB0aGUgcmV2aWV3Lg0KDQo+IElzIDEgcyBlbm91Z2ggYWZ0ZXIgYSBzdWNjZXNz
ZnVsIE1SU1QuX1JTVD8gSW4gdGhhdCBjYXNlIHBvbGxzIGlzDQo+IE1US19QTERSX1JFQURZX1BP
TExTLCB3aGljaCBnaXZlcyA1MCB4IDIwIG1zLiBPbiB0aW1lb3V0IHRoZSBjb2RlIG9ubHkNCj4g
d2FybnMgYW5kIHN0aWxsIGNhbGxzIHBjaV9yZXN0b3JlX3N0YXRlKCkuDQo+DQo+IGRyaXZlcnMv
cGNpL3BjaS5jIG5vdGVzIHRoYXQgZGV2aWNlcyBtYXkgZXh0ZW5kIHRoZSBwb3N0LXJlc2V0IHBl
cmlvZDoNCj4NCj4gICAgIC8qDQo+ICAgICAgKiBEZXZpY2VzIG1heSBleHRlbmQgdGhlIDEgc2Vj
IHBlcmlvZCB0aHJvdWdoIFJlcXVlc3QgUmV0cnkgU3RhdHVzDQo+ICAgICAgKiBjb21wbGV0aW9u
cyAoUENJZSByNi4wIHNlYyAyLjMuMSkuICBUaGUgc3BlYyBkb2VzIG5vdCBwcm92aWRlIGFuIHVw
cGVyDQo+ICAgICAgKiBsaW1pdCwgYnV0IDYwIHNlYyBvdWdodCB0byBiZSBlbm91Z2ggZm9yIGFu
eSBkZXZpY2UgdG8gYmVjb21lDQo+ICAgICAgKiByZXNwb25zaXZlLg0KPiAgICAgICovDQo+ICAg
ICAjZGVmaW5lIFBDSUVfUkVTRVRfUkVBRFlfUE9MTF9NUyA2MDAwMCAvKiBtc2VjICovDQo+DQo+
IFRoZSBwb2xsaW5nIGFsc28gc3RhcnRzIGFzIHNvb24gYXMgdGhlIEFDUEkgbWV0aG9kIHJldHVy
bnMuIFRoZSBjb3JlIHdhaXRzDQo+IDEwMCBtcyBhZnRlciBhIHJlc2V0IGJlZm9yZSBpdCBhY2Nl
c3NlcyB0aGUgZGV2aWNlOyB0aGlzIGNvZGUgZG9lcyBub3QuDQo+DQo+IFRoZSBjb21tZW50IGFi
b3ZlIHRoZSBsb29wIHNheXMgYSBjb25maWcgd3JpdGUgdGhlIGRldmljZSBkb2VzIG5vdCB0YWtl
DQo+IGlzIGxvc3QuIFNvIGlmIHRoZSBtb2RlbSBob2xkcyBvZmYgcmVhZGluZXNzIHBhc3QgMSBz
IHdpdGggUlJTLCB0aGUNCj4gcmVzdG9yZSB3cml0ZXMgYXJlIGxvc3QuIFRoZSBCQVJzIGFuZCB0
aGUgQ29tbWFuZCByZWdpc3RlciB0aGVuIHN0YXkgYXQNCj4gdGhlaXIgcmVzZXQgdmFsdWVzLCB3
aGlsZSB0aGUgUENJIGNvcmUgYmVsaWV2ZXMgdGhleSB3ZXJlIHJlc3RvcmVkLiBBDQo+IGxhdGVy
IGJpbmQgb24gdGhlIHNhbWUgcGNpX2RldiBjYW5ub3QgcmVhY2ggdGhlIGRldmljZSdzIE1NSU8u
DQo+DQo+IENvdWxkIHRoZSB3YWl0IGZvbGxvdyB0aGUgY29yZSdzIHRpbWluZz8gQWx0ZXJuYXRp
dmVseSwgY291bGQgdGhlIHJlc3RvcmUNCj4gYmUgc2tpcHBlZCB3aGVuIHRoZSBkZXZpY2UgbmV2
ZXIgYmVjYW1lIHJlYWR5Pw0KDQpUcnVlLg0KDQpXaWxsIGZpeCBpbiB2MTU6IHdoZW4gdGhlIHJl
c2V0IGlzIG5vdCBzZWVuIHdpdGhpbiB0aGUgY3VycmVudCAxDQpzLCByZW1vdmUoKSBrZWVwcyBw
b2xsaW5nLCB1cCB0byB0aGUgNjAgcyB0aGUgUENJIGNvcmUgYWxsb3dzLCBmb3IgYXMNCmxvbmcg
YXMgUENJX0NPTU1BTkQgc3RpbGwgcmVhZHMgYXMgYW4gZXJyb3IgYW5kIHRoZSB1cHN0cmVhbSBw
b3J0DQpyZXBvcnRzIHRoZSBsaW5rIGFjdGl2ZSwgd2hpY2ggaXMgd2hlbiB0aGUgZGV2aWNlIGNh
biBzdGlsbCBiZSBob2xkaW5nDQpvZmYgd2l0aCBSUlMuIElmIHRoZSByZXNldCBpcyBzdGlsbCBu
b3Qgc2VlbiwgcmVtb3ZlKCkgd2FybnMgYW5kIHNraXBzDQpwY2lfcmVzdG9yZV9zdGF0ZSgpIGlu
c3RlYWQgb2Ygd3JpdGluZyB0byBhIGRldmljZSB0aGF0IGhhcyBub3QNCmFuc3dlcmVkLiBObyBm
aXhlZCAxMDAgbXMgZGVsYXkgaXMgYWRkZWQ6IGJlZm9yZSB0aGUgcmVzZXQgaXMgc2VlbiB0aGlz
DQpjb2RlIG9ubHkgcmVhZHMgY29uZmlnIHNwYWNlLCBhbmQgdGhlIFBDSSBjb3JlIGl0c2VsZiBy
ZXN0b3JlcyByaWdodA0KYWZ0ZXIgYW4gQUNQSSBfUlNUIHJldHVybnMuDQoNClRoYW5rcywNCkph
Y2sNCg0KcHctYm90OiBjcg==
