Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=59.120.207.196
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796025881;
	b=vmdWQAXqA93MapZkeBKcOXKwxbkIfjw2sLBk5b2Fqr5S74e7jA/H9Yt9eiTJXrKGSW+H
	 xcClXM8CQqzWdn/XumdloeuAWG3idEtajnpFYXx4q/GVdU3a0B9s2BxUz+hNI+1SM2KA0
	 13iVjnw0jPIQid5oWmtu9Al9dkgSf0HT0M42NRNr7tldhkgyPf3NiNih5xCm3/0vDC9FK
	 n8/pfbxalkuccQIqPVXR6nUjZQPUISat8FDcgCqqc00s3Lof/BPYm2z8DrCr7JNAIOc1W
	 ic1UIPf2a6Wgd1Rty9lc5/bju6zOg3w2YuGEoF22kCmWtM5VvaEO9uE+B+X7TUE70Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025881;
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
	bh=aQRl0+SMhsmwbqOD0Kq/l56hEAJbf5rjYWtCjC9y5yA=;
	b=Zh5AtW2lmHG0fq/aAjNFjKVEDACxCJ7cx/giYx8jEouTBTMs26eefg+35WfSYOIx0UJa
	 sIR5JH+dTVdSEzMIsquXbnImmGImrXnqw4cWQYkbN2GzON8FmUKPrV88k7/w+gmxmE6TD
	 PiwiMCsOXCWHWP3t+lv/bA+JZz1vCJwDDgDjzbYVTN9y7/ef6u69Y2rhbuJ9ze3BI3oaI
	 SU+8fKFV26p0MXbSmQUaGwVyzJVtnrpxCfbJsFg+l4onxfKSnN672fS/alJ97xfJGO0HV
	 PFE9OUryQeu8GVCvLC/hTWAagv4NlGWMxR8rNiEpPaz8oKAyHlqT3+A3hLEpF0S96xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=compal.com;
	spf=pass smtp.mailfrom=compal.com;
	arc=none smtp.remote-ip=59.120.207.196
Received: from tpecef22.compal.com (exmail3.compal.com [59.120.207.196])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38DDA606A320;
	Mon, 30 Nov 2026 08:04:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38DDA606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=compal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=compal.com
X-UUID: ac1066eaec9411f1a87c2323a98e90a4-20261130
X-CID-CACHE: Type:Local,Time:202611301604+08,HitQuantity:3
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.20,REQID:0f5ce60f-98a9-4ad7-b0fe-6ab90f8b78a6,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:291e20b,CLOUDID:21b98831-f289-4656-bb36-27baf4489f11,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|836|865|888|898,TC:-5,
	Content:0|15|50|99,EDM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:n
	il,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: ac1066eaec9411f1a87c2323a98e90a4-20261130
Received: from sdmg12.sdbg.compal.com [(10.113.168.10)] by tpecef22.compal.com
	(envelope-from <jackbb_wu@compal.com>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 2133977978; Mon, 30 Nov 2026 16:04:31 +0800
X-UUID: a9d62cc0ec9411f1ac5ad32317dbfffb-20261130
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.15,REQID:80311835-7e02-4fe9-ad73-422ebca2f203,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:e276073,CLOUDID:ff1b2632-6cae-4b4e-a096-2857035585ab,B
	ulkID:nil,BulkQuantity:0,Recheck:0,SF:80|81|82|83|102|110|111|836|865|888|
	898,TC:-5,Content:0|15|50|99,EDM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS
	:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,A
	RC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: a9d62cc0ec9411f1ac5ad32317dbfffb-20261130
Received: from sdbmbx13.tpe.compalcomm.com [(10.113.2.137)] by sdmg12.sdbg.compal.com
	(envelope-from <jackbb_wu@compal.com>)
	(Compal Mail Service with TLSv1.2 ECDHE-RSA-AES128-SHA 128/128)
	with ESMTP id 65444384; Mon, 30 Nov 2026 16:04:27 +0800
Received: from SDBMBX13.tpe.compalcomm.com (10.113.2.137) by
 SDBMBX13.tpe.compalcomm.com (10.113.2.137) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.56;
 Mon, 30 Nov 2026 16:04:26 +0800
Received: from SDBMBX13.tpe.compalcomm.com ([fe80::cc21:35af:fde7:7d28]) by
 SDBMBX13.tpe.compalcomm.com ([fe80::cc21:35af:fde7:7d28%11]) with mapi id
 15.02.2562.056; Mon, 30 Nov 2026 16:04:25 +0800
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
Subject: Re: [PATCH net-next v13 5/6] net: wwan: t9xx: Add FSM thread
Thread-Topic: [PATCH net-next v13 5/6] net: wwan: t9xx: Add FSM thread
Thread-Index: AQHdgKFqZC5DWWbEnEir5MU941DT2g==
Date: Mon, 30 Nov 2026 08:04:25 +0000
Message-ID: <f09fe68d8f624282943a71352309b047@compal.com>
References: <20261125-t9xx_driver_v1-v13-5-92d9be5fb51e@compal.com>,<179593796811.3146.4950323951333239906@kernel.org>
In-Reply-To: <179593796811.3146.4950323951333239906@kernel.org>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-tm-as-product-ver: SMEX-14.0.0.3239-9.1.2019-30352.005
x-tm-as-result: No-10--29.581400-8.000000
x-tmase-matchedrid: RjGFKQPDGZ4uv++HU7VXryRFbfQbCufdN0X64jGy2dZJTOxleK2tZuZd
	NI5cmL7EsdzeBfTA9wKytx0agEyi9zlpooanLY158Y1gDHsLkEIvnJK5AAeZkFh/wutMoz0cCkl
	wnVOPOZ6SfYRn/tqcfJB3uGqece3U0z5/3sEIVX1JF1UGj9ejecX0UanUCMHoqZlPA2f9lnaSIn
	AVM0EbMnOPk9RTelLsiRm+3deaATS9AY6fdB31suU6Qhiyp9BcT1eR7bwzzs0iMrtypJdxpKpIi
	syorQGU62/CqIDO9vi05YkUSLW8zQSDmcEQ84Rg6x+Q+uPsJqqGL0ZHjxFAHk1sg0HAQZRNJZZP
	o/Wr9S+HgSKIUSkqFrb6L0jnYvOqk0l9LLN4Ou1WQd3myrqg2e/NeA9HA27QIkEYSsNwWDbZqbo
	nX490GOHBhv4CRDARWdW7A26l0qK4rhQehDpdFjtzE6tOwbpEgdXztqOEBnD+tJnNaE0x56uCya
	2Pe1wk8YxDYlM2wdMPtW4+TdDljGjFfP3dfrIYoXieF+7O0pqdVbkPpTjx91dKTlkksx5XVre7D
	evtDV6j6aCFGGuoJYREeY8VWechgy0iYU9ZQZ83ynxN4jx1NzGfoXq7deeZCrLyfVMco/jHAPQM
	Ubh23EjDO2canOry2dizk7r3mmQC92tFAlrls6jU1+yMrDsSOuQL6sws+DP/y7PfWKP+b6+eCSM
	eOiOkA/lH/MvdoiYmkrgX3CciJmLK5A5md0r9rg4L214qcZ9P8StIwFbkBA==
x-tm-as-user-approved-sender: No
x-tm-as-user-blocked-sender: No
x-tmase-result: 10--29.581400-8.000000
x-tmase-version: SMEX-14.0.0.3239-9.1.2019-30352.005
x-tm-snts-smtp: 7E7B066150842D15677896B15DDF85E0B0263170DB3F25DDEB97FC5121948B5B2000:8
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

VGhhbmtzIGZvciB0aGUgcmV2aWV3Lg0KDQo+IENhbiB0aGUgSURMRSB3b3JrIHJ1biBtb3JlIHRo
YW4gb25jZSBwZXIgYm9vdD8gVGhlIGR1cGxpY2F0ZSBjaGVjaw0KPiBjb21wYXJlcyB0aGUgd2hv
bGUgMzItYml0IHN0YXRlIHdvcmQuIFRoZSBjYWxsIHRvDQo+IG10a19mc21faWRsZV9ldnRfaGFu
ZGxlcigpIGRlcGVuZHMgb25seSBvbiB0aGUgc3RhZ2UgbmliYmxlLg0KPg0KPiBTdXBwb3NlIGZp
cm13YXJlIGNoYW5nZXMgc29tZSBvdGhlciBiaXQgb2YgUkVHX1BDSUVfREVCVUdfRFVNTVlfNyAo
Zm9yDQo+IGV4YW1wbGUgdGhlIGRldl9jZmcgZmllbGQgYXQgYml0cyAyNC0yNSkgd2hpbGUgdGhl
IHN0YWdlIHN0YXlzDQo+IERFVl9TVEFHRV9JRExFLCBhbmQgcmFpc2VzIEJPT1RfRkxPV19TWU5D
IGFnYWluLiBUaGVuDQo+IG10a19mc21faWRsZV9ldnRfaGFuZGxlcigpIHJ1bnMgYSBzZWNvbmQg
dGltZSBhbmQ6DQo+DQo+IC0gcmV3cml0ZXMgZnNtLT5oc19kb25lX2ZsYWcgaW4gdGhlIG1pZGRs
ZSBvZiBhIGhhbmRzaGFrZS4NCj4gICBtdGtfZnNtX3N0YXJ0dXBfYWN0KCkgcmUtcmVhZHMgdGhh
dCBmbGFnIHRvIGRlY2lkZSBSRUFEWSwgc28gYSBzd2l0Y2gNCj4gICBmcm9tIE1ELW9ubHkgdG8g
ZnVsbCB3b3VsZCBsZWF2ZSBSRUFEWSB3YWl0aW5nIGZvciBhIFNBUCBoYW5kc2hha2UgdGhhdA0K
PiAgIG5ldmVyIGNvbWVzLg0KPiAtIHF1ZXVlcyBhbm90aGVyIGJhcmUgU1RBUlRVUCwgd2hpY2gg
aXMgcmVmdXNlZCB3aXRoIC1FUFJPVE8gb25jZSB0aGUgRlNNDQo+ICAgaXMgUkVBRFkuDQo+IC0g
dW5tYXNrcyBib3RoIEhTIG5vdGlmeSBjaGFubmVscyB0aGF0IG10a19mc21faHMxX2hhbmRsZXIo
KSBtYXNrZWQNCj4gICAidW50aWwgdGhlIGRldmljZSBib290cyBhZ2FpbiIuDQo+DQo+IG10a19t
aGNjaWZfaXNyX3dvcmsoKSBvbmx5IGFja3MgdW5tYXNrZWQgc3RhdHVzIGJpdHM6DQo+DQo+ICAg
ICBzdGF0ICY9IH5tYXNrOw0KPiAgICAgaWYgKHN0YXQpDQo+ICAgICAgICAgbXRrX3BjaV9hY2tf
ZXh0X2V2dF9odyhtZGV2LCBzdGF0KTsNCj4NCj4gQ291bGQgYSBub3RpZnkgdGhhdCBsYXRjaGVk
IHdoaWxlIHRoZSBjaGFubmVsIHdhcyBtYXNrZWQgdGhlbiBiZQ0KPiBkZWxpdmVyZWQgYWZ0ZXIg
dGhlIHVubWFzaz8gSW4gQk9PVFVQIHRoYXQgd291bGQgcmVzdGFydCB0aGF0IHNpZGUncw0KPiBo
YW5kc2hha2UgYW5kIGNsZWFyIGl0cyBIUzJfRE9ORSBiaXQuDQo+DQo+IFRoaXMgZGVwZW5kcyBv
biBmaXJtd2FyZSBiZWhhdmlvdXIgSSBjYW4ndCBjaGVjayBmcm9tIHRoZSB0cmVlLCBhbmQgdGhl
DQo+IGNvbW1lbnQgc2F5cyB0aGUgZGV2aWNlIG5vdGlmaWVzIG9uY2UgcGVyIGJvb3Qgc3RhZ2Uu
IFdvdWxkIGl0IG1ha2Ugc2Vuc2UNCj4gdG8gcmVjb3JkIHRoYXQgdGhlIElETEUgd29yayBoYXMg
YWxyZWFkeSBydW4gZm9yIHRoaXMgYm9vdD8NCg0KTm8gY2hhbmdlLiAgVGhlIHN0YXRlIHdvcmQg
Y2FycmllcyBtb3JlIHRoYW4gdGhlIHN0YWdlLCBzbyB0aGUgd2hvbGUNCndvcmQgaXMgY29tcGFy
ZWQgYW5kIHRoZSBsYXRlc3QgcmVwb3J0IGlzIHRoZSBvbmUgdXNlZDsgcnVubmluZyB0aGUgSURM
RQ0Kd29yayBvbmx5IG9uY2Ugd291bGQga2VlcCB0aGUgY29uZmlndXJhdGlvbiBvZiB0aGUgZmly
c3QgcmVwb3J0IGlmIHRoZQ0KZGV2aWNlIGV2ZXIgdXBkYXRlZCBpdC4gIFRoZSBlZmZlY3RzIGxp
c3RlZCBmb2xsb3cgd2hhdCB0aGUgZGV2aWNlDQpyZXBvcnRzOiBhIHJlcGVhdGVkIFNUQVJUVVAg
aXMgYSBuby1vcCBpbiBCT09UVVAgYW5kIG9ubHkgbG9ncyBhZnRlcg0KUkVBRFksIGFuZCBhIGhh
bmRzaGFrZSBub3RpZnkgY2FuIGJlIGxhdGNoZWQgYmVoaW5kIHRoZSBtYXNrIG9ubHkgaWYgdGhl
DQpkZXZpY2Ugc2VudCBIUzEgYWdhaW4sIHdoaWNoIG1lYW5zIGl0IHJlYm9vdGVkIGFuZCB0aGF0
IHNpZGUncyBoYW5kc2hha2UNCmlzIG1lYW50IHRvIHJlc3RhcnQuDQoNCj4gRG9lcyB0aGlzIG1h
dGNoIHRoZSBjb21taXQgbWVzc2FnZT8gSXQgc2F5czoNCj4NCj4gICAgIFRoZSBkZXZpY2Ugc2Vu
ZHMgSFMxIG9uY2UgcGVyIGJvb3QgYW5kIGRvZXMgbm90IHJldHJ5IGEgZmFpbGVkDQo+ICAgICBo
YW5kc2hha2U7IGl0IHN0YXJ0cyBhZ2FpbiBvbmx5IGFmdGVyIGEgbW9kZW0gcmVzZXQsIHdoaWNo
IHJlbW92YWwNCj4gICAgIHBlcmZvcm1zLiBBIG1vZGVtIHRoYXQgcmVib290cyBvbiBpdHMgb3du
IGFubm91bmNlcyBpdCB3aXRoIGENCj4gICAgIHNlcGFyYXRlIHJlc2V0IGludGVycnVwdCwgYW5k
IHJlY292ZXJ5IGlzIGRyaXZlbiBmcm9tIHRoYXQgaW50ZXJydXB0LA0KPiAgICAgbm90IGZyb20g
dGhlIG5ldyBoYW5kc2hha2UuDQo+DQo+IEhlcmUsIGEgc2Vjb25kIEhTMSB0aGF0IGFycml2ZXMg
d2hpbGUgdGhlIEZTTSBpcyBpbiBCT09UVVAgaXMgdHJlYXRlZCBhcw0KPiBhIGRldmljZSByZWJv
b3QuIFRoYXQgc2lkZSdzIEhTMl9ET05FIGJpdCBpcyBjbGVhcmVkLCB0aGUgRlNNIHJlLWVudGVy
cw0KPiBCT09UVVAsIGFuZCB0aGUgd2hvbGUgaGFuZHNoYWtlIHJ1bnMgYWdhaW4uIFRoYXQgbG9v
a3MgbGlrZSByZWNvdmVyeQ0KPiBkcml2ZW4gZnJvbSB0aGUgbmV3IGhhbmRzaGFrZS4NCj4NCj4g
VGhlIHBhdGggd291bGQgYmUgbXRrX2ZzbV9lYXJseV9ib290dXBfaGFuZGxlcigpLT4NCj4gbXRr
X2ZzbV9pZGxlX2V2dF9oYW5kbGVyKCksIHdoaWNoIHVubWFza3MgdGhlIEhTIGNoYW5uZWxzIG9u
IHRoZSBuZXcNCj4gSURMRS4gbXRrX2ZzbV9oczFfaGFuZGxlcigpIHRoZW4gc3VibWl0cyBTVEFS
VFVQIHdpdGggdGhlIEhTX1NUQVJUIGZsYWcuDQo+DQo+IFRoZSByZS1ydW4gYWxzbyBzZWVtcyB0
byByZXVzZSBob3N0LXNpZGUgc3RhdGUgZnJvbSB0aGUgcHJldmlvdXMgYm9vdC4NCj4gbXRrX2Zz
bV9jdHJsX2NoX3N0YXJ0KCkgc2tpcHMgdGhlIG9wZW4gYmVjYXVzZSBoc19pbmZvLT5jdHJsX3Bv
cnQgaXMNCj4gc3RpbGwgc2V0Og0KPg0KPiAgICAgaWYgKCFoc19pbmZvLT5jdHJsX3BvcnQpIHsN
Cj4gICAgICAgICBoc19pbmZvLT5jdHJsX3BvcnQgPSBtdGtfcG9ydF9pbnRlcm5hbF9vcGVuKC4u
Lik7DQo+DQo+IG10a19jbGRtYV9kZXZfaW5pdCgpIGFsc28gcmV0dXJucyBlYXJseSBmb3IgdGhl
IGV4aXN0aW5nIGluc3RhbmNlOg0KPg0KPiAgICAgaWYgKGNkLT5jbGRtYV9kcnZfaW5mb1toaWZf
aWRdKQ0KPiAgICAgICAgIHJldHVybiAwOw0KPg0KPiBUaGUgY29udHJvbCBwb3J0J3MgZW5hYmxl
IHJlc2V0cyB0eF9zZXEvcnhfc2VxLCBidXQgbXRrX2NsZG1hX29wZW4oKQ0KPiByZXR1cm5zIC1F
QlVTWSBiZWNhdXNlIHRoZSBxdWV1ZXMgc3RpbGwgZXhpc3QuIFJlY292ZXJ5IHdvdWxkIHRoZW4g
cmVseQ0KPiBvbiBtdGtfY2xkbWFfc3RhcnRfeGZlcigpIHJlYWRpbmcgYSB6ZXJvIFRYIHN0YXJ0
IGFkZHJlc3MgYW5kIGNhbGxpbmcNCj4gbXRrX2NsZG1hX2h3X3JlY292ZXJ5KCkuDQo+DQo+IElz
IHRoaXMgcHJlLVJFQURZIHJlc3RhcnQgcGF0aCBpbnRlbmRlZD8gSWYgc28sIGNvdWxkIHRoZSBj
b21taXQgbWVzc2FnZQ0KPiBkZXNjcmliZSBpdCwgYW5kIGhvdyB0aGUgQ0xETUEgcXVldWVzIGFy
ZSBleHBlY3RlZCB0byByZWNvdmVyPw0KDQpXaWxsIGZpeCBpbiB2MTQ6IHRoZSBjb21taXQgbWVz
c2FnZSB3aWxsIHNheSB0aGF0IGEgbW9kZW0gd2hpY2ggcmVib290cw0KYmVmb3JlIFJFQURZIGhh
cyBpdHMgbmV3IEhTMSBhY2NlcHRlZCBhbmQgdGhhdCBzaWRlJ3MgaGFuZHNoYWtlIHJ1bg0KYWdh
aW4gb24gdGhlIGNvbnRyb2wgY2hhbm5lbCB0aGF0IGlzIGFscmVhZHkgb3BlbiwgYW5kIHRoYXQg
b25seSBhZnRlcg0KUkVBRFkgdGhlIG5ldyBoYW5kc2hha2UgaXMgcmVmdXNlZC4gIFRoZSBzZW50
ZW5jZSAicmVjb3ZlcnkgaXMgZHJpdmVuDQpmcm9tIHRoYXQgaW50ZXJydXB0LCBub3QgZnJvbSB0
aGUgbmV3IGhhbmRzaGFrZSIgd2FzIHdyb25nIGZvciB0aGUNCnByZS1SRUFEWSBjYXNlIGFuZCBp
cyByZW1vdmVkOyB0aGUgY29kZSBhbmQgaXRzIGNvbW1lbnQgYXJlIGFzIGludGVuZGVkLg0KDQpU
aGUgcGF0aCBpcyBpbnRlbmRlZC4gIFRoZSBjb250cm9sIGNoYW5uZWwgaXMgc3RpbGwgb3Blbiwg
c28gdGhlDQpoYW5kc2hha2UgaXMgcnVuIGFnYWluIG9uIGl0LCBhbmQgaWYgdGhlIHJlYm9vdCBj
b3N0IHRoZSB0cmFuc3BvcnQgaXRzDQpxdWV1ZSBhZGRyZXNzZXMgdGhlIGZpcnN0IHRyYW5zbWl0
IHNlZXMgYSB6ZXJvIHN0YXJ0IGFkZHJlc3MgYW5kIHJlLWFybXMNCnRoYXQgaW5zdGFuY2UncyBx
dWV1ZXMsIGFzIGZvciBhbnkgdHJhbnNtaXQuICBUaGUgcG9ydCBpcyBub3QgcmUtZW5hYmxlZA0K
b24gdGhpcyBwYXRoLCBzbyBtdGtfY2xkbWFfb3BlbigpIGlzIG5vdCByZWFjaGVkIGFuZCB0aGUg
c2VxdWVuY2UNCm51bWJlcnMgYXJlIG5vdCByZXNldDsgdGhlIHJlY2VpdmUgc2lkZSBvbmx5IHdh
cm5zIGFib3V0IGEgZ2FwIGFuZCBzdGlsbA0KZGVsaXZlcnMgdGhlIHBhY2tldC4NCg0KPiBJcyBp
dCBzYWZlIHRvIGNhbGwgZG1hX3Bvb2xfZGVzdHJveSgpIGhlcmUgd2hpbGUgdGhlIHBvb2wgc3Rp
bGwgaGFzDQo+IGJsb2NrcyBoYW5kZWQgb3V0PyBXaGVuIG10a19jbGRtYV90eHFfZnJlZSgpIG9y
IG10a19jbGRtYV9yeHFfZnJlZSgpIGhpdHMNCj4gYSBzdG9wIHRpbWVvdXQsIGl0IHNldHMgcmlu
Z19sZWFrZWQgYW5kIHJldHVybnMgd2l0aG91dCBjYWxsaW5nDQo+IGRtYV9wb29sX2ZyZWUoKSBv
biB0aGUgcmluZydzIEdQRHMuIFRoZSBkZXZpY2UgbWF5IHN0aWxsIGJlIHdhbGtpbmcgdGhvc2UN
Cj4gZGVzY3JpcHRvcnMuDQo+DQo+IFRoZSBkb2N1bWVudGVkIGNvbnRyYWN0IGluIG1tL2RtYXBv
b2wuYyBzYXlzOg0KPg0KPiAgICAgKiBDYWxsZXIgZ3VhcmFudGVlcyB0aGF0IG5vIG1vcmUgbWVt
b3J5IGZyb20gdGhlIHBvb2wgaXMgaW4gdXNlLA0KPiAgICAgKiBhbmQgdGhhdCBub3RoaW5nIHdp
bGwgdHJ5IHRvIHVzZSB0aGUgcG9vbCBhZnRlciB0aGlzIGNhbGwuDQo+DQo+IFRoZSBjb21tZW50
IGhlcmUsIGFuZCB0aGUgY29tbWl0IG1lc3NhZ2UgKCJkbWFfcG9vbF9kZXN0cm95KCkgZG9lcyBu
b3QNCj4gZnJlZSB0aGUgcGFnZXMgb2YgYSBwb29sIHRoYXQgc3RpbGwgaGFzIGJsb2NrcyBvdXRz
dGFuZGluZyIpLCByZWx5IG9uIHRoZQ0KPiBjdXJyZW50IGltcGxlbWVudGF0aW9uIHNraXBwaW5n
IGRtYV9mcmVlX2NvaGVyZW50KCkgd2hlbiBwb29sLT5ucl9hY3RpdmUNCj4gaXMgbm9uLXplcm8u
IFRoYXQgbG9va3MgbGlrZSBkZWZlbnNpdmUgaGFuZGxpbmcgb2YgY2FsbGVyIGJ1Z3MgcmF0aGVy
DQo+IHRoYW4gYW4gQVBJIGd1YXJhbnRlZS4NCj4NCj4gVGhpcyBwYXRoIGFsc286DQo+DQo+IC0g
cHJpbnRzIHRoZSAiZG1hX3Bvb2xfZGVzdHJveSAuLi4gYnVzeSIgZXJyb3Igb24gZXZlcnkgc3Vj
aCB0ZWFyZG93bi4NCj4gLSBsZWFrcyBldmVyeSBwYWdlIG9mIHRoZSBwb29sLCBub3Qgb25seSB0
aGUgbGVha2VkIHJpbmdzLg0KPiAtIHdpdGggQ09ORklHX0RNQV9BUElfREVCVUcsIHJlcG9ydHMg
cGVuZGluZyBhbGxvY2F0aW9ucyBhdCB1bmJpbmQuDQo+DQo+IElmIGRtYXBvb2wgZXZlciBmcmVl
cyBwYWdlcyBvbiBhIGJ1c3kgZGVzdHJveSwgdGhlIGRldmljZSBjb3VsZCBETUEgaW50bw0KPiBm
cmVlZCBjb2hlcmVudCBtZW1vcnkuDQo+DQo+IFdvdWxkIGl0IGJlIGJldHRlciB0byBza2lwIGRt
YV9wb29sX2Rlc3Ryb3koKSBhbmQgbGVhdmUgdGhlIHBvb2wgYWxsb2NhdGVkDQo+IHRvZ2V0aGVy
IHdpdGggdGhlIHJpbmdzIHdoZW4gcmluZ19sZWFrZWQgaXMgc2V0Pw0KDQpObyBjaGFuZ2UuICBU
aGUgcG9vbCBpcyBhIHNpbmdsZSBwYWdlIGhlcmUsIHNvIGJvdGggd2F5cyBsZWFrIGV4YWN0bHkN
CnRoZSBzYW1lIGNvaGVyZW50IG1lbW9yeSBhbmQgZ2l2ZSB0aGUgc2FtZSBETUFfQVBJX0RFQlVH
IHJlcG9ydDsNCnNraXBwaW5nIHRoZSBkZXN0cm95IHdvdWxkIGFkZGl0aW9uYWxseSBsZWF2ZSB0
aGUgcG9vbCBvYmplY3Qgb24gdGhlDQpkZXZpY2UncyBwb29sIGxpc3QgYW5kIGluIGl0cyAicG9v
bHMiIGF0dHJpYnV0ZSBhZnRlciB1bmJpbmQsIGFuZCB3b3VsZA0Kb25seSBzYXZlIHRoZSAiYnVz
eSIgbGluZS4gIFRoZSBkZXNjcmlwdG9ycyBjYW5ub3QgYmUgZ2l2ZW4gYmFjayB3aGlsZQ0KdGhl
IGRldmljZSBtYXkgc3RpbGwgdXNlIHRoZW0sIHNvIHRoZSBjYWxsZXIgZ3VhcmFudGVlIGNhbm5v
dCBiZSBtZXQgb24NCnRoaXMgcGF0aCBlaXRoZXIgd2F5OyBpdCBpcyByZWFjaGVkIG9ubHkgYWZ0
ZXIgYSBxdWV1ZSBmYWlsZWQgdG8gc3RvcA0KZXZlbiBhZnRlciBhIHJlc2V0LCBhbmQgaXQgaXMg
cmVwb3J0ZWQuDQoNClRoYW5rcywNCkphY2sNCi0tDQpwdy1ib3Q6IGNy
