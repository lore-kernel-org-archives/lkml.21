Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=59.120.207.196
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796364970;
	b=Sj92TM/91fgovpCsSWb1Db0op1QmHXOLLOw0r7+dZslJI7j9Ddezo4rzdD/Iwn+5B7jJ
	 NdJQnRcMb1ImYk0epdCO+QjreOBLEnGiDvyNnd6vgCg4IcMvBz1WgrRnhfUdXaAs5+Q0B
	 euMWvV91kJ58vaz7UC2dOdrxfNkVCNqPEdUxjzKRVF0y2q45bS3hWiUDr58jik2GwLLmZ
	 qIE6vbe+IHAS8UhphOUCnBytNXhBHSY2bf5ZpEd0alePI6D8PJE38NLezGdlkoxIctsT2
	 5L4Jbh5tpqmsGYiJ1DKUxbSaPl0GYDJOd9fVsq9KO3EgWAelFYFrG3ZFe8est7s5Z8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364970;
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
	bh=v5gdcxLimqtVJdXvZAy5zFBdK6VSjWabOBn0G7jIlMw=;
	b=nryeLPhT5Cw88m7cmmZZWWYtFoD/as30Ed3jiW+BAPRgquJGNfiZBKtYPiEU5Y1SvVDo
	 PYBSDUDRB3wGEHSKpYtqHD29IuUfEI0qHLHKBW872n3MkI1hlzjMFBZOxF4lmdk1/DkKj
	 WPzK80Utuu6rVUedYwll6wL3d89gSAs9BU8cSzYol491D4zrgwt5kt7t2ODulFeUM1Ta7
	 Xj5YmhS/Li9aEYzcLDJeglVnaTe+65eAtOWuPRXA9KUtHk/O6isoThLjLEpa/pmk9BycK
	 XVXFK4ZycSch5hCaA2I6tfxf2d3Fa6MEDwUXzCiEILEIZzUKj99FZZhTLoGNwjD/BjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=compal.com;
	spf=pass smtp.mailfrom=compal.com;
	arc=none smtp.remote-ip=59.120.207.196
Received: from tpecef22.compal.com (exmail3.compal.com [59.120.207.196])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD3BB606A333;
	Fri,  4 Dec 2026 06:16:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD3BB606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=compal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=compal.com
X-UUID: 2f8f20e8efaa11f1a87c2323a98e90a4-20261204
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.20,REQID:8a82250c-3941-4627-bb44-2e67a19e7fcb,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:291e20b,CLOUDID:ea205357-6724-4767-9286-8113e8d98af5,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|836|865|888|898,TC:-5,
	Content:0|15|50|99,EDM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:n
	il,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 2f8f20e8efaa11f1a87c2323a98e90a4-20261204
Received: from sdmg12.sdbg.compal.com [(10.113.168.10)] by tpecef22.compal.com
	(envelope-from <jackbb_wu@compal.com>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1531490735; Fri, 04 Dec 2026 14:16:04 +0800
X-UUID: 2cbe9ec0efaa11f1ac5ad32317dbfffb-20261204
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.15,REQID:5c335bac-db24-44fb-a5ed-b2659cb8e9e0,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:e276073,CLOUDID:cb96721a-ae4c-4a2b-b1c4-72e411efd0c9,B
	ulkID:nil,BulkQuantity:0,Recheck:0,SF:80|81|82|83|102|110|111|836|865|888|
	898,TC:-5,Content:0|15|50|99,EDM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS
	:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,A
	RC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 2cbe9ec0efaa11f1ac5ad32317dbfffb-20261204
Received: from sdbmbx11.tpe.compalcomm.com [(10.113.2.135)] by sdmg12.sdbg.compal.com
	(envelope-from <jackbb_wu@compal.com>)
	(Compal Mail Service with TLSv1.2 ECDHE-RSA-AES128-SHA 128/128)
	with ESMTP id 135349545; Fri, 04 Dec 2026 14:15:59 +0800
Received: from SDBMBX13.tpe.compalcomm.com (10.113.2.137) by
 SDBMBX11.tpe.compalcomm.com (10.113.2.135) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.56;
 Fri, 4 Dec 2026 14:15:58 +0800
Received: from SDBMBX13.tpe.compalcomm.com ([fe80::cc21:35af:fde7:7d28]) by
 SDBMBX13.tpe.compalcomm.com ([fe80::cc21:35af:fde7:7d28%11]) with mapi id
 15.02.2562.056; Fri, 4 Dec 2026 14:15:58 +0800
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
Subject: Re: [PATCH net-next v14 6/6] net: wwan: t9xx: Add AT & MBIM WWAN
 ports
Thread-Topic: [PATCH net-next v14 6/6] net: wwan: t9xx: Add AT & MBIM WWAN
 ports
Thread-Index: AQHdg7bt2/lD0/0S+kqooxlttgiuSQ==
Date: Fri, 4 Dec 2026 06:15:58 +0000
Message-ID: <1ce10a2977f04ba9ac8f4649e8784be6@compal.com>
References: <20261202-t9xx_driver_v1-v14-6-08ebc870ea94@compal.com>,<179629120355.3146.3262911149272753703@kernel.org>
In-Reply-To: <179629120355.3146.3262911149272753703@kernel.org>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-tm-as-product-ver: SMEX-14.0.0.3239-9.1.2019-30360.005
x-tm-as-result: No-10--19.191900-8.000000
x-tmase-matchedrid: MNuf9DEQWdguv++HU7VXryRFbfQbCufdN0X64jGy2dZJTOxleK2tZuZd
	NI5cmL7EsdzeBfTA9wJdtKojvxWHEjlKfCk2bc0iRYNhzuZZjRDPaW4rD8GWjPshUAxDzp4903J
	/eOdEoQlZx3ZmX9P1OGkNY8eWk3ws0UyPLwMhwoCFhGp9GNPDrbsXVhBSg7MstNSRZt9rrcab+y
	69fKuf79avEXs46UOMzIBi5/0KPeIa/xISmuc7x+JbdCLdPrwJexd6SR339H/l/FGuOvpQeTasl
	HciyNgLuUoCWCJ+eE20sLUMo8GPICUqUY9Zmo1DujYpdCy9VlJBqFX02wvtD12TMSYoqccgco9d
	EwyePTl+luRbPZHXlWoW/VlOBAIdbsT0kBZNrmWB6IZi8zuiXuuWoq1nPmg2Vc6oxg15iGYRLjq
	oJJt/9frDHrB5YKTLXFAIRSIiEKJxg7svMtapLt1uiB6GvLgQEjwQsDdchs2LADIP+HEIvG+OOV
	+GMO7MKjzR3ONWZUA23dW+gVHI6u2B5Sy5Iat695zMAVm7c8A=
x-tm-as-user-approved-sender: No
x-tm-as-user-blocked-sender: No
x-tmase-result: 10--19.191900-8.000000
x-tmase-version: SMEX-14.0.0.3239-9.1.2019-30360.005
x-tm-snts-smtp: 84FDA13FAA12B1FF427240A54C018C8C571F78835251C1919B0E7D4EAC7B43DA2000:8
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

VGhhbmtzIGZvciB0aGUgcmV2aWV3Lg0KDQo+IENhbiB0aGlzIGhvbGQgdGhlIFdXQU4gY29yZSdz
IG9wc19sb2NrIGZvciBhbiB1bmJvdW5kZWQgdGltZSB3aGlsZSB0aGUNCj4gbW9kZW0gc3RhbGxz
IFRYIGNvbXBsZXRpb24/DQo+DQo+IHd3YW5fcG9ydF9vcF90eCgpIGNhbGxzIHRoaXMgd2l0aCBw
b3J0LT5vcHNfbG9jayBoZWxkOg0KPg0KPiBkcml2ZXJzL25ldC93d2FuL3d3YW5fY29yZS5jOnd3
YW5fcG9ydF9vcF90eCgpIHsNCj4gCW11dGV4X2xvY2soJnBvcnQtPm9wc19sb2NrKTsNCj4gICAg
IC4uLg0KPiAJZWxzZQ0KPiAJCXJldCA9IHBvcnQtPm9wcy0+dHhfYmxvY2tpbmcocG9ydCwgc2ti
KTsNCj4gICAgIC4uLg0KPiB9DQo+DQo+IFVuZGVyIHRoYXQgbG9jaywgbXRrX3BvcnRfY29tbW9u
X3dyaXRlKGJsb2NraW5nPXRydWUpIHNsZWVwcyB0d2ljZSB3aXRoDQo+IG5vIHRpbWVvdXQuIFRo
ZSBmaXJzdCBzbGVlcCBpcyBpbiBtdGtfcG9ydF93YWl0X3R4X3NwYWNlKCk6DQo+DQo+IAl3YWl0
X3dva2VuKCZ3YWl0LCBUQVNLX0lOVEVSUlVQVElCTEUsIE1BWF9TQ0hFRFVMRV9USU1FT1VUKTsN
Cj4NCj4gVGhlIHNlY29uZCBpcyBvbmNlIHBlciBDQ0NJIHBhY2tldCBpbiBtdGtfcG9ydF9zZW5k
X2RhdGEoKSwgd2FpdGluZyBmb3INCj4gdGhlIG1vZGVtIHRvIGNvbXBsZXRlIHRoYXQgcGFja2V0
J3MgVFJCOg0KPg0KPiAJLyogbm8gdGltZW91dCBpbiB0eCBibG9ja2luZyBtb2RlICovDQo+IAly
ZXQgPSB3YWl0X2V2ZW50X2ludGVycnVwdGlibGUocG9ydC0+dHJiX3dxLA0KPiAJCQkJICAgICAg
IG10a19wb3J0X3RyYl9kb25lKHRyYikgfHwNCj4gCQkJCSAgICAgICB0ZXN0X2JpdChQT1JUX1Nf
RkxVU0gsICZwb3J0LT5zdGF0dXMpIHx8DQo+IAkJCQkgICAgICAgIXRlc3RfYml0KFBPUlRfU19X
UiwgJnBvcnQtPnN0YXR1cykpOw0KPg0KPiBPbmx5IGEgc2lnbmFsIHRvIHRoZSB3cml0ZXIsIGEg
cG9ydCBkaXNhYmxlIG9yIFBPUlRfU19GTFVTSCBlbmRzIHRoZXNlDQo+IHdhaXRzLiBJbiB0aGUg
bWVhbnRpbWUsIG90aGVyIG9wc19sb2NrIHVzZXJzIG9mIHRoZSBzYW1lIHd3YW5fcG9ydCBibG9j
aw0KPiBpbiBhbiB1bmludGVycnVwdGlibGUgbXV0ZXhfbG9jaygpLiBUaGVzZSBpbmNsdWRlIHd3
YW5fcG9ydF9mb3BzX3BvbGwoKQ0KPiBvbiBldmVyeSBwb2xsKCkvZXBvbGwgY2FsbCwgb3Blbigp
L2Nsb3NlKCkgZnJvbSBhbm90aGVyIHByb2Nlc3MgdGhyb3VnaA0KPiB3d2FuX3BvcnRfb3Bfc3Rh
cnQoKS93d2FuX3BvcnRfb3Bfc3RvcCgpLCBhbmQgb3RoZXIgd3JpdGVycy4NCj4NCj4gSWYgdGhl
IENMRE1BIHF1ZXVlIG9yIHRoZSBmaXJtd2FyZSBzdG9wcyBjb21wbGV0aW5nIFRSQnMgb24gdGhl
IEFUIG9yDQo+IE1CSU0gY2hhbm5lbCwgd29uJ3QgdGhvc2UgdGFza3Mgc3RheSBpbiBEIHN0YXRl
IGZvciBhcyBsb25nIGFzIHRoZSBzdGFsbA0KPiBsYXN0cywgYW5kIHBvc3NpYmx5IHRyaWdnZXIg
aHVuZy10YXNrIHdhcm5pbmdzPw0KPg0KPiBUaGUgY29tbWl0IG1lc3NhZ2UgY2l0ZXMgdGhlIHQ3
eHggLnR4IHBhdGggYXMgcHJlY2VkZW50LiBUaGF0IHBhdGggb25seQ0KPiB3YWl0cyBmb3IgcXVl
dWUgYnVkZ2V0LiBXYWl0aW5nIGZvciBwZXItcGFja2V0IG1vZGVtIGNvbXBsZXRpb24gdW5kZXIN
Cj4gb3BzX2xvY2sgc2VlbXMgbmV3IGhlcmUuIFRoZSBvdGhlciBpbi10cmVlIHR4X2Jsb2NraW5n
IHVzZXIsDQo+IHJwbXNnX3d3YW5fY3RybCB0aHJvdWdoIHJwbXNnX3NlbmQoKSwgaGFzIGEgYm91
bmRlZCB3YWl0Lg0KPg0KPiBXb3VsZCBhIHRpbWVvdXQgb24gdGhlIHBlci1wYWNrZXQgY29tcGxl
dGlvbiB3YWl0LCBvciBub3Qgd2FpdGluZyBmb3INCj4gY29tcGxldGlvbiB1bmRlciBvcHNfbG9j
aywgYXZvaWQgdGhpcz8NCg0KVHJ1ZS4NCg0KV2lsbCBmaXggaW4gdjE1OiBhIGJsb2NraW5nIHdy
aXRlIG5vIGxvbmdlciB3YWl0cyBmb3IgdGhlIFRYDQpjb21wbGV0aW9uIG9mIGVhY2ggcGFja2V0
LiBJdCB3YWl0cyBmb3Igcm9vbSBpbiB0aGUgcG9ydCdzIFRYIHF1ZXVlLA0KcXVldWVzIGl0cyBw
YWNrZXRzIGFuZCByZXR1cm5zOyBhIFRYIGVycm9yIHJlcG9ydGVkIGxhdGVyIGlzIGxvZ2dlZCBi
eQ0KdGhlIGNvbXBsZXRpb24sIGFzIGZvciBhIG5vbi1ibG9ja2luZyB3cml0ZS4gV2hhdCBpcyBs
ZWZ0IHVuZGVyIG9wc19sb2NrDQppcyB0aGUgaW50ZXJydXB0aWJsZSB3YWl0IGZvciBxdWV1ZSBy
b29tLCB3aGljaCBpcyB3aGF0IHRoZSB0N3h4IC50eA0KcGF0aCBkb2VzIChxdWV1ZS0+YnVkZ2V0
ID4gMCwgbm8gdGltZW91dCk7IHBvcnQgcmVtb3ZhbCBzdGlsbCBlbmRzIGl0DQpiZWZvcmUgd3dh
bl9yZW1vdmVfcG9ydCgpIHRha2VzIHRoZSBsb2NrLiBOb3RlIHRoYXQgcnBtc2dfc2VuZCgpIGlz
DQpib3VuZGVkIG9ubHkgb24gdGhlIHZpcnRpbyBiYWNrZW5kOyB0aGUgcWNvbV9zbWQgb25lIHdh
aXRzIGZvciBGSUZPDQpzcGFjZSB3aXRob3V0IGEgdGltZW91dC4NCg0KVGhhbmtzLA0KSmFjaw0K
DQpwdy1ib3Q6IGNy
