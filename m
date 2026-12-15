Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=59.120.207.196
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322807;
	b=WlGNvgHklPEiL+fHZVQ3gOf1a71RpoM6vWxAHUiXa2VFQGsSicXe8rVgLV2cvp4qWTi3
	 ez3TWk+t+RpswDhpiBkeMU88OtlFuJUSY0W9yYcfeM0l3/fgG2uTF0kaf+O/e5Lr/vgvp
	 0QCyEorVmWkYgKR+Ya3NTmVSw471coaLR+qhdMUVJxAv+x4tGEw+OscbDqsbJeP76es/p
	 SXSh9AymkzXAVnvZrqZzTF04f5FxGmB3BoZT7+UYiTGxwfvNA9EVbqBKplBTZ3JlPowqg
	 nm7GvqrR0Bo98GtDDBh8KNd43smNsiOtNNlJrh9po6TLZHLFMo9w8VTDiE/JrTJDNGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322807;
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
	bh=GzSnzhaGSlpDUpotFbb9k/uhQXz51XS4OBj3ROQ0+Z0=;
	b=OV+sHToQv4vysQ7sZsppICcXrK5v1GcZgqxE4nl12I+ekAUaC4zkNXtjLodOCqXyPqRm
	 uLbPUv9Q0jzcL7bZ/Ob9B9VN1RI3Wf1jr7AFQzI+OFw8VDIz2yHlSRdSCM55/lENiazGp
	 IiGkATnyk5gDn8U0++rYeyzK0JWNfd7YkzRZwiSuS9cV/6HrIrHAGYzxkw6BzNOBF830U
	 brF/a3Pd9EwscY/Z3Vnp7xVyvwZDkf4pCJ1G8SpDH/IijDbycMybUB4i+DVpm+hnGXKma
	 ubk3iVuyNFCJ2Rq49zwSz/d60oClwTFxe8YfCzIp1ymNcXu7ImyGapWeto4O7U69NiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=compal.com;
	spf=pass smtp.mailfrom=compal.com;
	arc=none smtp.remote-ip=59.120.207.196
Received: from tpecef22.compal.com (exmail3.compal.com [59.120.207.196])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3592B606A31D;
	Tue, 15 Dec 2026 08:20:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3592B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=compal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=compal.com
X-UUID: 52874422f86011f1a87c2323a98e90a4-20261215
X-CID-CACHE: Type:Local,Time:202612151620+08,HitQuantity:3
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.20,REQID:5d1f7e1d-f21b-4908-a799-cf51d56cb6a4,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:291e20b,CLOUDID:d12e7480-c576-464b-9e08-55dc2457f29e,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|160|836|865|888|898,TC
	:-5,Content:0|15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,
	QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0
	,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 52874422f86011f1a87c2323a98e90a4-20261215
Received: from sdmg11.sdbg.compal.com [(10.113.168.9)] by tpecef22.compal.com
	(envelope-from <jackbb_wu@compal.com>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 198601111; Tue, 15 Dec 2026 16:20:01 +0800
X-UUID: 4f5c482ef86011f1907ca11d1ee29896-20261215
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.15,REQID:548e9590-5c0b-416b-905b-b380e7e0eef7,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:e276073,CLOUDID:9a7c62a1-2272-47bd-bf60-009102bc67fd,B
	ulkID:nil,BulkQuantity:0,Recheck:0,SF:80|81|82|83|102|110|111|160|836|865|
	888|898,TC:-5,Content:0|15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0
	,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,B
	RR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 4f5c482ef86011f1907ca11d1ee29896-20261215
Received: from sdbmbx11.tpe.compalcomm.com [(10.113.2.135)] by sdmg11.sdbg.compal.com
	(envelope-from <jackbb_wu@compal.com>)
	(Compal Mail Service with TLSv1.2 ECDHE-RSA-AES128-SHA 128/128)
	with ESMTP id 1594565417; Tue, 15 Dec 2026 16:19:55 +0800
Received: from SDBMBX13.tpe.compalcomm.com (10.113.2.137) by
 SDBMBX11.tpe.compalcomm.com (10.113.2.135) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Tue, 15 Dec 2026 16:19:53 +0800
Received: from SDBMBX13.tpe.compalcomm.com ([fe80::fba0:8cce:ba05:6207]) by
 SDBMBX13.tpe.compalcomm.com ([fe80::fba0:8cce:ba05:6207%11]) with mapi id
 15.02.2562.058; Tue, 15 Dec 2026 16:19:53 +0800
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
Subject: Re: [PATCH net-next v15 6/6] net: wwan: t9xx: Add AT & MBIM WWAN
 ports
Thread-Topic: [PATCH net-next v15 6/6] net: wwan: t9xx: Add AT & MBIM WWAN
 ports
Thread-Index: AQHdjG0P5u5uEQS/QEWqkqG9AOLCgg==
Date: Tue, 15 Dec 2026 08:19:53 +0000
Message-ID: <4fc07f13fee4400d9d3669d56e9e7ef0@compal.com>
References: <20261209-t9xx_driver_v1-v15-6-14d1ca382e75@compal.com>,<179716256649.3136.10072426063613720663@kernel.org>
In-Reply-To: <179716256649.3136.10072426063613720663@kernel.org>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-tm-as-product-ver: SMEX-14.0.0.3239-9.1.2019-30382.006
x-tm-as-result: No-10--9.235100-8.000000
x-tmase-matchedrid: xOmkFxUSbL8uv++HU7VXryRFbfQbCufdN0X64jGy2dbsEpKlvft9qgKF
	pf1LqO8KkyzJMuTpdeviCKEWLpl9v6mB2BURBR753Zys1HyaJNQI0vFC1nBlnkhGs13Bi4vqbSL
	vWXHFfnZZx3ZmX9P1OML/TVxYtvAcJr4MetZ5q6DwsL8dBaNbaemKrbHAvesXg1F50rP9cBnNaD
	gA3DlbsO/1EJGUI5pvfuSbj3JX2h56rTqyWXzhENcjNr80SqOVEktOOyJr/gfykUQ3+1QpKf7EG
	YYCQoXg0mBu7EWIkV6v448i2UhIdGvEEtujrLR3b9B0a4XF/0+vfe6AKVPc3vVG52rL0Act3nc0
	6/N6fIn+BORFjt8sC1GAjJTNWUXfKr4gOEq79xY5z9yWarHTmi05C07iaNEQvEUkjKSnCoPjWP7
	ajRTxQSst7RNR35EB1PfX3bnzidBJgCmvore+f7U8TmAPcrnvqfBR3V0kMFoPm15xyht8lST5U3
	lJ4T8KrNJuAjeDQg1aOxpgjiWHdfix+FT6Ulfr72P3/h4gq5LLih9+nHaiyAc8VBZ1RYAW7GJKs
	Q1kX3GgrpYnSKGZv945djMfeLTr3/Zqs3BMsOw=
x-tm-as-user-approved-sender: No
x-tm-as-user-blocked-sender: No
x-tmase-result: 10--9.235100-8.000000
x-tmase-version: SMEX-14.0.0.3239-9.1.2019-30382.006
x-tm-snts-smtp: 0B5BA13E113C5F824F648F019C1B857C2ED32B3C0AB0828F9D4A8717BE2DA7312000:8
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

T24gU3VuLCBEZWMgMTMsIDIwMjYgYXQgNzo0OSBQTSBuZXRkZXYtYm90K3Nhc2hpa29Aa2VybmVs
Lm9yZyB3cm90ZToNCj4gQ2FuIHRoaXMgd2FpdCBsZWF2ZSBvdGhlciB1c2VycyBvZiB0aGUgc2Ft
ZSBwb3J0IHN0dWNrIGluIEQgc3RhdGU/DQo+DQo+IFRoZSBjYWxsIGNoYWluIGlzOg0KPg0KPiB3
d2FuX3BvcnRfb3BfdHgoKSAgICAgICAgICAgICAgICAgICAgLyogbXV0ZXhfbG9jaygmcG9ydC0+
b3BzX2xvY2spICovDQo+ICAgbXRrX3BvcnRfd3dhbl93cml0ZV9ibG9ja2luZygpDQo+ICAgICBt
dGtfcG9ydF93d2FuX3R4KCkNCj4gICAgICAgbXRrX3BvcnRfY29tbW9uX3dyaXRlKCkNCj4gICAg
ICAgICBtdGtfcG9ydF93YWl0X3R4X3NwYWNlKCkgICAgIC8qIHdhaXRfd29rZW4oTUFYX1NDSEVE
VUxFX1RJTUVPVVQpICovDQo+DQo+IFRoZSBsb29wIGVuZHMgb25seSBpbiB0aHJlZSBjYXNlczoN
Cj4NCj4gICAtIGEgVFggY29tcGxldGlvbg0KPiAgIC0gYSBwb3J0IGRpc2FibGUgdGhhdCBjbGVh
cnMgUE9SVF9TX1dSDQo+ICAgLSBhIHNpZ25hbCB0byB0aGUgd3JpdGVyDQo+DQo+IFRoZSBtb2Rl
bSBjb3VsZCBzdG9wIGRyYWluaW5nIENMRE1BMSBUWFEoMikvVFhRKDUpIHdpdGhvdXQgdGhlIEZT
TSBtb3ZpbmcNCj4gdG8gRlNNX1NUQVRFX09GRi4gSW4gdGhhdCBjYXNlIHRoZSB3cml0ZXIgc2xl
ZXBzIGhlcmUgaW5kZWZpbml0ZWx5IGFuZA0KPiBob2xkcyBvcHNfbG9jayB0aGUgd2hvbGUgdGlt
ZS4NCj4NCj4gTWVhbndoaWxlLCBwb2xsKCkgb24gdGhlIHNhbWUgcG9ydCBibG9ja3MgaW4gd3dh
bl9wb3J0X2ZvcHNfcG9sbCgpIG9uDQo+IG11dGV4X2xvY2soJnBvcnQtPm9wc19sb2NrKS4gQSBz
ZWNvbmQgd3JpdGVyIGJsb2NrcyB0aGUgc2FtZSB3YXkgaW4NCj4gd3dhbl9wb3J0X29wX3R4KCku
IEJvdGggb2YgdGhvc2Ugd2FpdHMgYXJlIHVuaW50ZXJydXB0aWJsZSwgc28gdGhlIHRhc2tzDQo+
IGlnbm9yZSBTSUdLSUxMLiBUaGV5IGNhbiBhbHNvIHRyaWdnZXIgaHVuZyB0YXNrIHdhcm5pbmdz
IHVudGlsIHRoZSBmaXJzdA0KPiB3cml0ZXIgaXMgc2lnbmFsbGVkIG9yIHRoZSBwb3J0IGlzIGRp
c2FibGVkLg0KPg0KPiBUaGUgY29tbWl0IG1lc3NhZ2Ugc2F5cyB0aGlzIGlzIGludGVudGlvbmFs
Og0KPg0KPiAgICJMaWtlIHRoZSB0N3h4IC50eCBwYXRoLCB0aGlzIHdhaXQgc2xlZXBzIGludGVy
cnVwdGlibHkgdW5kZXIgdGhlIFdXQU4NCj4gICBjb3JlJ3Mgb3BzX2xvY2ssIHdpdGggbm8gdGlt
ZW91dC4iDQo+DQo+IFdvdWxkIGEgYm91bmRlZCB0aW1lb3V0IGJlIHdvcnRoIGFkZGluZyBoZXJl
PyBJdCB3b3VsZCBjYXAgaG93IGxvbmcgdGhlDQo+IG90aGVyIG9wc19sb2NrIHVzZXJzIHN0YXkg
YmxvY2tlZC4NCg0KVHJ1ZS4NCg0KQnV0IGl0IG5lZWRzIGEgbW9kZW0gdGhhdCBoYXMgc3RvcHBl
ZCB0YWtpbmcgVFggZGF0YSwgYW5kIHRoZSB3cml0ZXINCml0c2VsZiBpcyBub3Qgc3R1Y2s6IGEg
c2lnbmFsIGVuZHMgdGhlIHdhaXQgYW5kIHJlbGVhc2VzIG9wc19sb2NrLCBhbmQgYQ0KcG9ydCBk
aXNhYmxlIGVuZHMgaXQgYmVmb3JlIHd3YW5fcmVtb3ZlX3BvcnQoKSB0YWtlcyB0aGUgbG9jay4g
dDd4eA0Kd2FpdHMgZm9yIHF1ZXVlLT5idWRnZXQgdW5kZXIgdGhlIHNhbWUgbG9jaywgYWxzbyB3
aXRoIG5vIHRpbWVvdXQsIGFuZA0KZG9lcyBzbyBmb3Igbm9uLWJsb2NraW5nIHdyaXRlcyB0b28u
DQoNClRoZSB3YWl0IGlzIHRoZXJlIG9uIHB1cnBvc2UuIEFuIGVhcmxpZXIgcmV2aWV3IG9mIHRo
aXMgc2VyaWVzIHJlcG9ydGVkDQppdCBhcyBhIGJ1ZyB0aGF0IGEgYmxvY2tpbmcgd3JpdGUoKSBm
YWlscyB3aGVuIHRoZSBxdWV1ZSBpcyBmdWxsLCBhbmQNCmFza2VkIGZvciB0aGUgYmxvY2tpbmcg
cGF0aCB0byB3YWl0IGZvciBzcGFjZSBpbnN0ZWFkLiBBIHRpbWVvdXQgd291bGQNCmJyaW5nIHRo
YXQgZmFpbHVyZSBiYWNrLiBUaGUgV1dBTiBjb3JlIGRvZXMgdGhlIHNhbWUgZm9yIGEgYmxvY2tp
bmcNCndyaXRlOiB3d2FuX3dhaXRfdHgoKSB3YWl0cyBmb3IgVFggcm9vbSB3aXRoIG5vIHRpbWVv
dXQuIEEgY2FsbGVyIHRoYXQNCmRvZXMgbm90IHdhbnQgdG8gd2FpdCBjYW4gdXNlIE9fTk9OQkxP
Q0ssIHdoaWNoIG5ldmVyIHNsZWVwcyBmb3Igcm9vbQ0KaGVyZSBhbmQgZ2V0cyAtRUFHQUlOLg0K
DQpBIHRpbWVvdXQgd291bGQgbm90IGZyZWUgdGhlIG90aGVyIHVzZXJzIGZvciBnb29kIGVpdGhl
cjogYSB3cml0ZXIgdGhhdA0KcmV0cmllcyB0YWtlcyBvcHNfbG9jayBhZ2FpbiBmb3IgYW5vdGhl
ciBmdWxsIHBlcmlvZCB3aGlsZSB0aGUgbW9kZW0gaXMNCnN0YWxsZWQuDQoNClRoZXkgYmxvY2sg
YmVjYXVzZSB3d2FuX2NvcmUgdGFrZXMgb3BzX2xvY2sgd2l0aCBhIHBsYWluIG11dGV4X2xvY2so
KSBpbg0KcG9sbCgpLCBvcGVuKCksIGNsb3NlKCkgYW5kIHdyaXRlKCkuIFNvIEkgdGhpbmsgdGhl
IGZpeCBiZWxvbmdzIGluIHRoZQ0KV1dBTiBjb3JlLCB3aGVyZSBpdCBjb3ZlcnMgYWxsIGRyaXZl
cnMsIGFuZCBub3QgaW4gdGhpcyBvbmUuIElmDQpuZWNlc3NhcnksIEkgY2FuIHNlbmQgdGhhdCBh
cyBhIHNlcGFyYXRlIGZvbGxvdy11cCBwYXRjaC4NCg0KVGhhbmtzLA0KSmFjaw==
