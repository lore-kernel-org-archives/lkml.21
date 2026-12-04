Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=59.120.207.196
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796364915;
	b=hGSEAayB3S8XofBuJ6WwloL3fnkjY0wyvj8ycvQ9BbgzUybT25r+uXQDTtK3v2M+h4tF
	 lQA3D2g/a/zHYaFXCGTv6JjbAEe0SZ2s0vbgSDG28MB5f04fi0ix4313FEUNr389Yzqky
	 +iDxb4tvBdDgfR7/mHIf0LXWqdLb4oZXiXpHLyWZ3stUkjI4ecTXr+yAZ7BwjB+UWcsQn
	 hGnXY3aDoUSNtvuo4+Hcfl3fv0tEc0nszQ40SUnjXg3YBH3BGs+K264aGb9lp3SSEe3z+
	 u9KKW5YPwJ1XfGU08+M4ix/LK3Kfa3mbAZwQQ9+4bpS6f7R4SdboVmP0zh89ZAukQGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364915;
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
	bh=+xZt+uZ7NK4JhhZRVVJo1kLK2uY3en19A29YsqThSzo=;
	b=wjeHElTmgvRthj2bU++t7eYG0iwLLTrRBCKxh2Ceb4PqDbBHiFltvL/lRQXI4eUJaZkn
	 jLL0zT4GyWlJRXT7SPPPbj1TFWCHqGX5YoVwIpFKwg1NEkiehuTo2jdo4vwI9mzkVMr6V
	 uukrxqo3if0lahsPMjZiEjusbcbD8WewtDZtKVfwqe4px9LRFiphEhTzagX2VRX3QAIrx
	 irXO+XeRwiLCKvM/VPF6q37elQqCJVtfZx/g1Ai25QugMjGsH1AQoH5c42Z+gp/JKCYwJ
	 fh8+42XF51XcBCjd5mX3Awcak55P7/YJlzAAsBZhRnv4UaS/jF45KGOyZRyLpxaKSwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=compal.com;
	spf=pass smtp.mailfrom=compal.com;
	arc=none smtp.remote-ip=59.120.207.196
Received: from tpecef21.compal.com (exmail3.compal.com [59.120.207.196])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6288606A330;
	Fri,  4 Dec 2026 06:15:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6288606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=compal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=compal.com
X-UUID: 08842174efaa11f1b2470fb4f881575f-20261204
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.20,REQID:e4b83d33-1925-40ba-9c8d-29b161ee5e25,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:291e20b,CLOUDID:351e5357-6724-4767-9286-8113e8d98af5,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|836|865|888|898,TC:-5,
	Content:0|15|50|99,EDM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:n
	il,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 08842174efaa11f1b2470fb4f881575f-20261204
Received: from sdmg11.sdbg.compal.com [(10.113.168.9)] by tpecef21.compal.com
	(envelope-from <jackbb_wu@compal.com>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 2090265499; Fri, 04 Dec 2026 14:14:59 +0800
X-UUID: 04d1a3eeefaa11f1907ca11d1ee29896-20261204
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.15,REQID:78176839-ebc5-479b-a3c2-f6cab0cc066c,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:e276073,CLOUDID:0f94721a-ae4c-4a2b-b1c4-72e411efd0c9,B
	ulkID:nil,BulkQuantity:0,Recheck:0,SF:80|81|82|83|102|110|111|836|865|888|
	898,TC:-5,Content:0|15|50|99,EDM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS
	:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,A
	RC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 04d1a3eeefaa11f1907ca11d1ee29896-20261204
Received: from sdbmbx11.tpe.compalcomm.com [(10.113.2.135)] by sdmg11.sdbg.compal.com
	(envelope-from <jackbb_wu@compal.com>)
	(Compal Mail Service with TLSv1.2 ECDHE-RSA-AES128-SHA 128/128)
	with ESMTP id 206836870; Fri, 04 Dec 2026 14:14:52 +0800
Received: from SDBMBX13.tpe.compalcomm.com (10.113.2.137) by
 SDBMBX11.tpe.compalcomm.com (10.113.2.135) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.56;
 Fri, 4 Dec 2026 14:14:51 +0800
Received: from SDBMBX13.tpe.compalcomm.com ([fe80::cc21:35af:fde7:7d28]) by
 SDBMBX13.tpe.compalcomm.com ([fe80::cc21:35af:fde7:7d28%11]) with mapi id
 15.02.2562.056; Fri, 4 Dec 2026 14:14:51 +0800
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
Subject: Re: [PATCH net-next v14 5/6] net: wwan: t9xx: Add FSM thread
Thread-Topic: [PATCH net-next v14 5/6] net: wwan: t9xx: Add FSM thread
Thread-Index: AQHdg7bFGbu87TUgQ0uB1I7R3QsOCQ==
Date: Fri, 4 Dec 2026 06:14:51 +0000
Message-ID: <4a5a30add6ac4f528cb82f8e25bf8e68@compal.com>
References: <20261202-t9xx_driver_v1-v14-5-08ebc870ea94@compal.com>,<179629120173.3146.3576973350427912504@kernel.org>
In-Reply-To: <179629120173.3146.3576973350427912504@kernel.org>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-tm-as-product-ver: SMEX-14.0.0.3239-9.1.2019-30360.005
x-tm-as-result: No-10--31.283600-8.000000
x-tmase-matchedrid: HSR30PgxbmQuv++HU7VXryRFbfQbCufdN0X64jGy2dZJTOxleK2tZuZd
	NI5cmL7EsdzeBfTA9wJR2RpyrW6lowKWU3QwJ6NgJUMe+s5cvaNJnvfeG6RJLFC7JNZxGVN2H1l
	lnEuU5UwuzSgCaDscwTUyy5GA5Uzx5w73VsSL+gkED9lHmqenw9PBQ7ww93eMHGcxjkJuGwNcdA
	/RXBnc0Xoz5xSkhtNDwbwAheUsDSfXYXKnv16li7GSIyXNECv21S6yX8lVpE0By28FcYAMae3aO
	doBxf4V5wQkAo4bkUKibYaZlC43c76my0ZZEGFaybaMhlRNDfCzG+b2Ah6sZkZg7a1pXqNkF7cD
	YWuOnw6jwZbwSmmzqNj6/CoIBPLFJtWk7BHXMwXHGHox1te4oDrXh1RlDGfgnt89g1fVMiOcho6
	TYPY/5eRGa/+c7WTiIhLy6lBofEuZGy9QI8VzcLv8GRKsaHWW7814D0cDbtCLwD/ATKBNpNR0n6
	hxZwYv/22MyVHHCduK4EZtOkxjY72xDC2BLb+FSRdVBo/Xo3nt08AkgFFynbuRW5OY8ZAJyN/9x
	ESzQGORyT63lPgC96nHYBzNZ27zG7nDH5J3xCZ6LPRA+jCOg3u3OrRJF3s7bWU2iXSRQLy5YdW/
	K32MVmcMM5WVjaJSUrVjuYiBbq6NYN8w7dbL+Q+CPtkLZ6dFoli4ZoiOHT8g4pZYxslhbbNkeEY
	GbJYuA/3R8k/14e0=
x-tm-as-user-approved-sender: No
x-tm-as-user-blocked-sender: No
x-tmase-result: 10--31.283600-8.000000
x-tmase-version: SMEX-14.0.0.3239-9.1.2019-30360.005
x-tm-snts-smtp: 56BAE0AB7C4DCB082ABF1FEE8B4702BCB335B050B0ABCC76A7AA093DB931F82A2000:8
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

VGhhbmtzIGZvciB0aGUgcmV2aWV3Lg0KDQo+IElmIG10a19mc21fZXZ0X3N1Ym1pdCgpIGZhaWxz
IGhlcmUsIGZvciBleGFtcGxlIGJlY2F1c2Uga3phbGxvY19vYmooKQ0KPiByZXR1cm5zIE5VTEws
IHdoYXQgY2xlYXJzIHRoZSBIUzJfRE9ORSBiaXRzIHJlY29yZGVkIGZvciB0aGUgZWFybGllciBi
b290Pw0KPg0KPiBGb3IgYSBuZXcgYm9vdCwgdGhlIG9ubHkgY29kZSB0aGF0IGRyb3BzIHRoZW0g
aXMgdGhlIGJhcmUgU1RBUlRVUCBicmFuY2gNCj4gb2YgbXRrX2ZzbV9zdGFydHVwX2FjdCgpOg0K
Pg0KPiAgICAgaWYgKGZzbS0+c3RhdGUgIT0gRlNNX1NUQVRFX0JPT1RVUCkNCj4gICAgICAgICBt
dGtfZnNtX3N3aXRjaF9zdGF0ZShmc20sIHRvX3N0YXRlLCBldmVudCk7DQo+ICAgICBlbHNlDQo+
ICAgICAgICAgZnNtLT5mc21fZmxhZyAmPSB+RlNNX0hTMl9ET05FX01BU0s7DQo+DQo+IEEgbmV3
IEhTMSBjbGVhcnMgb25seSBpdHMgb3duIHNpZGUncyBiaXQ6DQo+DQo+ICAgICBmc20tPmZzbV9m
bGFnICY9IH5oc19pbmZvLT5mc21fZmxhZ19oczI7DQo+DQo+IFRha2UgYW4gTUQrU0FQIGRldmlj
ZSBpbiBCT09UVVAuIFNBUCBoYXMgZmluaXNoZWQgSFMxL0hTMiBhbmQgTUQgaGFzIHNlbnQNCj4g
SFMxLiBUaGUgbW9kZW0gcmVib290cyBhbmQgcmVwb3J0cyBJRExFLCBhbmQgdGhlIFNUQVJUVVAg
YWxsb2NhdGlvbiBmYWlscy4NCj4gYm9vdF9zZXEgaXMgc3RpbGwgYnVtcGVkIGFuZCBib3RoIGNo
YW5uZWxzIGFyZSBzdGlsbCB1bm1hc2tlZC4NCj4NCj4gVGhlIG5ldyBNRCBIUzEgYW5kIEhTMiB0
aGVuIGNvbXBsZXRlIGFuZCBzZXQgTURfSFMyX0RPTkUuIFRoZSBSRUFEWSB0ZXN0DQo+IHBhc3Nl
cyBiZWNhdXNlIFNBUF9IUzJfRE9ORSBpcyBzdGlsbCBzZXQgZnJvbSB0aGUgZWFybGllciBib290
Og0KPg0KPiAgICAgaHNfZG9uZV9mbGFnID0gUkVBRF9PTkNFKGZzbS0+aHNfZG9uZV9mbGFnKTsN
Cj4gICAgIGlmICgoKGZzbS0+ZnNtX2ZsYWcgfCBldmVudC0+ZnNtX2ZsYWcpICYgaHNfZG9uZV9m
bGFnKSA9PSBoc19kb25lX2ZsYWcpIHsNCj4NCj4gV2hlbiB0aGUgbmV3IGJvb3QncyBTQVAgSFMx
IGFycml2ZXMsIHRoZSBGU00gaXMgaW4gUkVBRFkgYW5kIHRoZSBIUzEgaXMNCj4gcmVmdXNlZCB3
aXRoIC1FUFJPVE8uIFdvdWxkIHRoZSBTQVAgY29udHJvbCBwYXRoIHRoZW4gc3RheSBkb3duIHdo
aWxlIHRoZQ0KPiBGU00gcmVwb3J0cyBSRUFEWT8NCj4NCj4gVGhpcyBhbHNvIHNlZW1zIHRvIGNv
bnRyYWRpY3QgdGhlIGNvbW1pdCBtZXNzYWdlOg0KPg0KPiAgICAgQmVmb3JlIFJFQURZLCB0aGUg
SURMRSByZXBvcnQgb2YgdGhlIG5ldyBib290IGRyb3BzIHRoZSBIUzIgcmVzdWx0cw0KPiAgICAg
cmVjb3JkZWQgc28gZmFyDQo+DQo+IENvdWxkIHRoZSBIUzJfRE9ORSBiaXRzIGJlIGRyb3BwZWQg
aW4gYSB3YXkgdGhhdCBkb2VzIG5vdCBkZXBlbmQgb24gdGhlDQo+IGV2ZW50IGFsbG9jYXRpb24g
c3VjY2VlZGluZz8NCg0KVHJ1ZS4NCg0KV2lsbCBmaXggaW4gdjE1OiB0aGUgUkVBRFkgZGVjaXNp
b24gaXRzZWxmIHJlYWRzIHRoZSBib290IGNvdW50DQpvbmNlIGFuZCBkcm9wcyB0aGUgSFMyX0RP
TkUgYml0IG9mIGV2ZXJ5IHNpZGUgd2hvc2UgbGFzdCBIUzEgd2FzIGhhbmRsZWQNCmJlZm9yZSB0
aGUgbGF0ZXN0IElETEUgcmVwb3J0LiBUaGUgYmFyZSBTVEFSVFVQIG5vIGxvbmdlciBjbGVhcnMN
CmFueXRoaW5nLCBzbyBhIGZhaWxlZCBhbGxvY2F0aW9uIG9mIGl0IG5vIGxvbmdlciBsZWF2ZXMg
dGhlIGVhcmxpZXINCmJvb3QncyBIUzJfRE9ORSBjb3VudGluZzsgaW4geW91ciBzZXF1ZW5jZSB0
aGUgc3RhbGUgU0FQIGJpdCBpcyBkcm9wcGVkLA0KUkVBRFkgaXMgbm90IHJlYWNoZWQgYW5kIHRo
ZSBuZXcgU0FQIEhTMSBpcyBhY2NlcHRlZC4NCg0KPiBXaGF0IGtlZXBzIGZzbS0+Ym9vdF9zZXEg
c3RhYmxlIGJldHdlZW4gdGhlIGJvb3Rfc2VxIGNoZWNrIGFuZCB0aGUgUkVBRFkNCj4gc3dpdGNo
IGJlbG93Pw0KPg0KPiBtdGtfZnNtX2lkbGVfZXZ0X2hhbmRsZXIoKSBidW1wcyBib290X3NlcSBm
cm9tIHRoZSBNSENDSUYgd29yayBhbmQgc2hhcmVzDQo+IG5vIGxvY2sgd2l0aCB0aGUgRlNNIHRo
cmVhZC4gVGhlIG5ldyBib290J3MgSURMRSByZXBvcnQgY2FuIGxhbmQgYWZ0ZXIgdGhlDQo+IGNo
ZWNrIGJ1dCBiZWZvcmUgbXRrX2ZzbV9zd2l0Y2hfc3RhdGUoLi4uLCBSRUFEWSkuIEluIHRoYXQg
Y2FzZSB0aGUNCj4gZWFybGllciBib290J3MgSFMyIGlzIHN0aWxsIHBhcnNlZCwgSFMzIGdvZXMg
dG8gdGhlIHJlYm9vdGVkIGRldmljZSwgYW5kDQo+IFJFQURZIGlzIHJlYWNoZWQuDQo+DQo+IFRo
ZSBiYXJlIFNUQVJUVVAgYW5kIG5ldyBIUzEgZXZlbnRzIHF1ZXVlZCBmb3IgdGhlIG5ldyBib290
IHRoZW4gaGl0Og0KPg0KPiAgICAgaWYgKGZzbS0+c3RhdGUgIT0gRlNNX1NUQVRFX09OICYmIGZz
bS0+c3RhdGUgIT0gRlNNX1NUQVRFX0JPT1RVUCkgew0KPiAgICAgICAgIHJldCA9IC1FUFJPVE87
DQo+ICAgICAgICAgZ290byBmcmVlX3NrYjsNCj4gICAgIH0NCj4NCj4gc28gdGhlIG1vZGVtIHN0
YXlzIGRvd24gdW50aWwgdGhlIGRldmljZSBpcyByZWJvdW5kLg0KPg0KPiBUaGUgb25seSBleGNl
cHRpb24gdGhlIGNvbW1pdCBtZXNzYWdlIGxpc3RzIGlzIGFuIEhTMiBvZiB0aGUgZWFybGllciBi
b290DQo+ICJ0aGF0IGNvbXBsZXRlcyBSRUFEWSBiZWZvcmUgdGhlIG5ldyBib290IHJlcG9ydHMg
SURMRSIuIElzIHRoZSB3aW5kb3cNCj4gd2hlcmUgdGhlIHJlcG9ydCBhcnJpdmVzIGR1cmluZyBI
UzIgaGFuZGxpbmcgbWVhbnQgdG8gYmUgY292ZXJlZCBieSB0aGF0DQo+IHRvbz8NCg0KVHJ1ZS4N
Cg0KV2lsbCBmaXggaW4gdjE1IHRvZ2V0aGVyIHdpdGggdGhlIGl0ZW0gYWJvdmU6IHRoZSBib290
IGNvdW50IGlzDQpyZWFkIG9uY2Ugd2hlcmUgUkVBRFkgaXMgZGVjaWRlZCwgYW5kIGEgc2lkZSB3
aG9zZSBsYXN0IEhTMSB3YXMgaGFuZGxlZA0KYmVmb3JlIHRoYXQgY291bnQgaXMgbm90IGNvdW50
ZWQgZG9uZS4gQW4gSURMRSByZXBvcnQgc2VlbiBiZWZvcmUgdGhhdA0KcmVhZCBub3cga2VlcHMg
dGhlIEZTTSBpbiBCT09UVVAsIHNvIHRoZSBuZXcgYm9vdCdzIFNUQVJUVVAgYW5kIEhTMSBhcmUN
CmFjY2VwdGVkLiBBIHJlcG9ydCBjb3VudGVkIGFmdGVyIGl0IGlzIG9yZGVyZWQgYWZ0ZXIgUkVB
RFksIHdoaWNoIGlzIHRoZQ0KcmVib290LWFmdGVyLVJFQURZIGNhc2UgdGhlIGNvbW1pdCBtZXNz
YWdlIGRlc2NyaWJlcy4gVGhlIGRldmljZSdzDQpyZWJvb3QgaXRzZWxmLCBiZXR3ZWVuIGl0cyBI
UzIgYW5kIG91ciBIUzMsIHN0YXlzIGludmlzaWJsZSB0byB0aGUgaG9zdA0KdW50aWwgdGhhdCBy
ZXBvcnQ7IHJlY292ZXJ5IGZyb20gaXQgYmVsb25ncyB3aXRoIHRoZSByZXNldCBpbnRlcnJ1cHQN
CnRoaXMgc2VyaWVzIGRvZXMgbm90IGhhbmRsZS4NCg0KPiBEb2VzIG1hc2tpbmcgUVVFVUVfRVJS
T1IgaGVyZSBrZWVwIGEgbGF0ZSBlcnJvciBhd2F5IGZyb20gdGhlIG5leHQNCj4gb2NjdXBhbnQs
IG9yIGRvZXMgaXQgb25seSBwb3N0cG9uZSB0aGUgZXJyb3IgdG8gdGhlIG5leHQgdW5tYXNrPw0K
Pg0KPiBtdGtfY2xkbWFfZ2V0X2ludHJfc3RhdHVzKCkgY29tcHV0ZXMgdGhlIHBlbmRpbmcgYml0
cyBhcyBzdGF0dXMgJiB+bWFzazoNCj4NCj4gICAgICp0eF9zdGEgPSAoKnR4X3N0YSkgJiAofnR4
X21hc2spOw0KPg0KPiBUaGF0IHN1Z2dlc3RzIHRoZSBMMiBzdGF0dXMgcmVnaXN0ZXIga2VlcHMg
bGF0Y2hpbmcgYml0cyBmb3IgbWFza2VkDQo+IHNvdXJjZXMuIFRoZSBvbmx5IGNvZGUgdGhhdCBj
bGVhcnMgUVVFVUVfRVJST1Igc3RhdHVzIGlzIG10a19jbGRtYV9pc3IoKSwNCj4gYW5kIG9ubHkg
Zm9yIHVubWFza2VkIGJpdHMgaXQgaGFzIGp1c3Qgc2Vlbi4gVGhlIGF0b21pY19hbmRub3QoKSBh
bmQNCj4gZmx1c2hfd29yaygpIGhlcmUgY2xlYXIgb25seSB0aGUgc29mdHdhcmUgY29weS4NCj4N
Cj4gT24gcmVvcGVuLCBtdGtfY2xkbWFfdHhxX2FsbG9jKCkgdW5tYXNrcyB3aXRob3V0IGZpcnN0
IGNsZWFyaW5nIHRoZQ0KPiBxdWV1ZSdzIHN0YXR1czoNCj4NCj4gICAgIG10a19jbGRtYV91bm1h
c2tfaW50cihkcnZfaW5mbywgRElSX1RYLCB0eHEtPnR4cW5vLCBRVUVVRV9FUlJPUik7DQo+DQo+
IG10a19jbGRtYV9kZXZfaW5pdCgpIG9ubHkgY2xlYXJzIHRoZSBQQ0llIEwxIGJpdC4gbXRrX2Ns
ZG1hX3J4cV9mcmVlKCkgYW5kDQo+IG10a19jbGRtYV9yeHFfYWxsb2MoKSBmb2xsb3cgdGhlIHNh
bWUgcGF0dGVybiBvbiBSWC4NCj4NCj4gSGVyZSBpcyBvbmUgc2VxdWVuY2UuIG10a19jbGRtYV9l
cnJfdHhfb25lKCkgZmFpbHMgdG8gc3RvcCB0aGUgcXVldWUsIHNvDQo+IFFVRVVFX0VSUk9SIHN0
YXlzIG1hc2tlZCwgYW5kIHRoZSBxdWV1ZSByYWlzZXMgdGhlIGVycm9yIGFnYWluLiBBIGxhdGVy
DQo+IGNsb3NlIHRoZW4gc3RvcHMgdGhlIHF1ZXVlIHdpdGhvdXQgYSByZXNldCwgd2hpY2ggd291
bGQgbGVhdmUgdGhhdCBiaXQNCj4gbGF0Y2hlZC4NCj4NCj4gV2hlbiB0aGUgY2hhbm5lbCBpcyBy
ZW9wZW5lZCwgdGhlIHN0YWxlIGVycm9yIHdvdWxkIGZpcmUgYXQgdW5tYXNrLg0KPiBtdGtfY2xk
bWFfZXJyX3R4X29uZSgpIHdvdWxkIHRoZW4gc3RvcCB0aGUgbmV3IHF1ZXVlIGFuZCBjb21wbGV0
ZSBpdHMgSFdPDQo+IGRlc2NyaXB0b3JzIHdpdGggLUVQSVBFLiBJZiB0aGF0IGhhcHBlbnMgYWZ0
ZXIgdGhlIGZpcnN0IEhTMSBraWNrLCB3aGljaA0KPiB0aGUgZGV2aWNlIGRvZXMgbm90IHJldHJ5
LCB3b3VsZCB0aGUgaGFuZHNoYWtlIGZhaWw/DQo+DQo+IE9uIFJYLCB0aGUgc3RhbGUgZXJyb3Ig
d291bGQgc2V0IG5lZWRfcmVzdGFydCBhbmQgc3RvcC9yZXN0YXJ0IHRoZSBuZXdseQ0KPiBhcm1l
ZCByaW5nLg0KPg0KPiBTaG91bGQgdGhlIGZyZWUgb3IgYWxsb2MgcGF0aHMgY2xlYXIgdGhlIHF1
ZXVlJ3MgUVVFVUVfRVJST1IgKGFuZA0KPiBYRkVSX0RPTkUpIHN0YXR1cyBiZWZvcmUgdW5tYXNr
aW5nPw0KDQpUcnVlLg0KDQpXaWxsIGZpeCBpbiB2MTU6IG10a19jbGRtYV90eHFfYWxsb2MoKSBh
bmQgbXRrX2NsZG1hX3J4cV9hbGxvYygpDQpjbGVhciB0aGUgcXVldWUncyBYRkVSX0RPTkUgc3Rh
dHVzLCBhbmQgaXRzIFFVRVVFX0VSUk9SIHN0YXR1cyB3aGVuIGl0DQppcyBzZXQsIGFmdGVyIHRo
ZSBzdG9wIGFuZCBiZWZvcmUgdGhlIHVubWFzayAoZm9yIFJYLCBiZWZvcmUgdGhlIHN0YXJ0KS4N
ClRoZSBMMiBzdGF0dXMgZG9lcyBsYXRjaCBmb3IgbWFza2VkIHNvdXJjZXM7IHRoZSBUWCBhbmQg
UlggZG9uZSB3b3JrZXJzDQphbHJlYWR5IHBvbGwgaXQgd2hpbGUgWEZFUl9ET05FIGlzIG1hc2tl
ZC4gQ2xlYXJpbmcgYXQgYWxsb2MgYWxzbyBjb3ZlcnMNCnN0YXR1cyBsZWZ0IGFmdGVyIHRoZSBm
cmVlIGhhcyBmaW5pc2hlZC4NCg0KVGhhbmtzLA0KSmFjaw0KDQpwdy1ib3Q6IGNy
