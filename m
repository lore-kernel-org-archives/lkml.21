Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=59.120.207.196
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322341;
	b=yQCOcXw58Zo+ceV+z+/u7/awNxKfyRhhWKdCwmgThwrBmzOLk76cyt64weqlWbIhgkf0
	 fBIuhp/wtEHjFkv83+yK5tH+eU7sobiw7kH+pVed1GvHalyycpLnen2dITFM9J8qaXqMA
	 KZhG1Mi38UctDOeVGHfvEjkaCwzey4yeMkwcXNIMRzj69EMb1AFOSNWi4QF8b3pKcdLSs
	 qYBJBZ9ix1nRBMJmNufUloBEac+KJpcEOVgKDgbreH3usYhilE/CX6oZj2ZKm0ynpyoja
	 WMxLlRprKuEqKbaLU6rGk2H0WEyEa710AjLpSXM2eLDipPFQHgMww6CmHxXQXJQ/tVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322341;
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
	bh=I+3/Er0zeTTM5en9PiC4DQ7iueSlaVifnBZHKtJufdo=;
	b=gILavwTWpS4eGeqXs+SUe5KzaioMkt5ekZub2xTp752tUvkXzhh0MVnKnu2f6tih6N4V
	 AHOTM7ae+IqUuvmuYC377tHSy8Ke1izikEkKLjLoyyjuyjgSMIMwKz6INdMjrZZtheB2z
	 zb/ZPX1Rx6SJMh/VyZtlHfF+DcMGqtEcjvahir01xPYuG+vmb061/vlMxWv5Iru20zjUN
	 nqAyM1RZIrJFlYilBHo7215eTq+R5CMUrUa3tG40LhlbwXRVjtkESYDY9gujs4kNfAlvo
	 Nxyqg7WseWoPGQrSKSk3xDcYVPhAKYseKBJwqOzACWQsrGt3hn57Q96l4GM+aA/jvuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=compal.com;
	spf=pass smtp.mailfrom=compal.com;
	arc=none smtp.remote-ip=59.120.207.196
Received: from tpecef21.compal.com (exmail3.compal.com [59.120.207.196])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CE42606A31D;
	Tue, 15 Dec 2026 08:12:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CE42606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=compal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=compal.com
X-UUID: 3d931c86f85f11f1b2470fb4f881575f-20261215
X-CID-CACHE: Type:Local,Time:202612151612+08,HitQuantity:4
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.20,REQID:2c00bac2-6c9f-4d91-ba92-e3b6095ea808,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:291e20b,CLOUDID:e91e7480-c576-464b-9e08-55dc2457f29e,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|160|836|865|888|898,TC
	:-5,Content:0|15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,
	QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0
	,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 3d931c86f85f11f1b2470fb4f881575f-20261215
Received: from sdmg12.sdbg.compal.com [(10.113.168.10)] by tpecef21.compal.com
	(envelope-from <jackbb_wu@compal.com>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 506884782; Tue, 15 Dec 2026 16:12:16 +0800
X-UUID: 3b8e1ae4f85f11f1ac5ad32317dbfffb-20261215
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.15,REQID:ee71981e-5f11-439d-bdad-fdd5d8f3b8cb,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:e276073,CLOUDID:ac32d98a-04ee-40ef-95bc-e8a74dffca2e,B
	ulkID:nil,BulkQuantity:0,Recheck:0,SF:80|81|82|83|102|110|111|160|836|865|
	888|898,TC:-5,Content:0|15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0
	,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,B
	RR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 3b8e1ae4f85f11f1ac5ad32317dbfffb-20261215
Received: from sdbmbx11.tpe.compalcomm.com [(10.113.2.135)] by sdmg12.sdbg.compal.com
	(envelope-from <jackbb_wu@compal.com>)
	(Compal Mail Service with TLSv1.2 ECDHE-RSA-AES128-SHA 128/128)
	with ESMTP id 354487686; Tue, 15 Dec 2026 16:12:12 +0800
Received: from SDBMBX13.tpe.compalcomm.com (10.113.2.137) by
 SDBMBX11.tpe.compalcomm.com (10.113.2.135) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Tue, 15 Dec 2026 16:12:10 +0800
Received: from SDBMBX13.tpe.compalcomm.com ([fe80::fba0:8cce:ba05:6207]) by
 SDBMBX13.tpe.compalcomm.com ([fe80::fba0:8cce:ba05:6207%11]) with mapi id
 15.02.2562.058; Tue, 15 Dec 2026 16:12:10 +0800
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
Subject: Re: [PATCH net-next v15 3/6] net: wwan: t9xx: Add control DMA
 interface
Thread-Topic: [PATCH net-next v15 3/6] net: wwan: t9xx: Add control DMA
 interface
Thread-Index: AQHdjGv7L83awFDSTke/nM2KDcbeAw==
Date: Tue, 15 Dec 2026 08:12:10 +0000
Message-ID: <f4a699bde7ce4897b26961a0d3111859@compal.com>
References: <20261209-t9xx_driver_v1-v15-3-14d1ca382e75@compal.com>,<179716256298.3136.3191402899847603442@kernel.org>
In-Reply-To: <179716256298.3136.3191402899847603442@kernel.org>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-tm-as-product-ver: SMEX-14.0.0.3239-9.1.2019-30382.006
x-tm-as-result: No-10--18.641100-8.000000
x-tmase-matchedrid: MNuf9DEQWdguv++HU7VXryRFbfQbCufdN0X64jGy2dbsEpKlvft9qgKF
	pf1LqO8KkyzJMuTpdeviCKEWLpl9vx+rUL3Kq2ljPOditvCgkROC91X8BS+RNt0L4GzccClJOcw
	ijE/UAd1EFj6d8eMMttEW6BmfFPMTaDrBjF6rFXZTi8u60V2gZr81t3rGD+B+zqccS4HnpoEojx
	ANJtkcjmumjegAKalo5Sbn8Dn24KnEhRNcl22xHKF4nhfuztKa1S6yX8lVpE14mA2Jcz4zKH+Nb
	QnX7+davJN2FfH44HvU1FKl/T6FwlCEV8tJL0XOnin/+Wnn1T9+rvFZ7FWrXKv9nT07H81N5TYg
	PdEFG8lPQey81sBMXPS7koS5ZYoixO7Yz/ZCvHyRj0jujuSQmtAS1ZxxIQGEVc6oxg15iGYRLjq
	oJJt/9frDHrB5YKTLXFAIRSIiEKJxg7svMtapLt1uiB6GvLgQEjwQsDdchs2LADIP+HEIvJqglP
	QlvqtAh7qMAewCCa9+DuCVnQJAGJO7/m2hsvEuKl2AUXgXJow=
x-tm-as-user-approved-sender: No
x-tm-as-user-blocked-sender: No
x-tmase-result: 10--18.641100-8.000000
x-tmase-version: SMEX-14.0.0.3239-9.1.2019-30382.006
x-tm-snts-smtp: 75A160AB87138B80563E07327E5CC8339E58A4D354647FE633FD0D12F34C67D72000:8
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
Lm9yZyB3cm90ZToNCg0KPiBtdGtfY2xkbWFfc3RhcnRfeGZlcigpIGNhbGxzIHRoaXMgd2hlbiBv
bmUgVFggcXVldWUncyBVTF9TVEFSVF9BRERSDQo+IHJlYWRzIDAuIE5vdGhpbmcgcmVzZXRzIHRo
ZSBpbnN0YW5jZSBvciBzdG9wcyBhbnkgcXVldWUgYmVmb3JlDQo+IG10a19jbGRtYV9yZWFybV9x
dWV1ZXMoKSBydW5zLg0KPg0KPiBUaGUgcmUtYXJtIHRoZW4gZG9lcyB0aGUgZm9sbG93aW5nOg0K
Pg0KPiAtIHJld3JpdGVzIHRoZSBJUC1nbG9iYWwgVUwvU08gY29uZmlndXJhdGlvbiB0aHJvdWdo
DQo+ICAgbXRrX2NsZG1hX2Rydl9pbml0KCkNCj4gLSByZXByb2dyYW1zIHRoZSBzdGFydCBhZGRy
ZXNzIG9mIGV2ZXJ5IHB1Ymxpc2hlZCBUWCBxdWV1ZQ0KPiAtIGlzc3VlcyBVTF9TVEFSVCBvbiBl
YWNoIHF1ZXVlIHdpdGggdHhfc3RhcnRlZCBzZXQgYW5kIGEgZGV2aWNlLW93bmVkDQo+ICAgR1BE
LCB3aXRob3V0IHJlYWRpbmcgVUxfU1RBVFVTOg0KPg0KPiAJaWYgKFJFQURfT05DRSh0eHEtPnR4
X3N0YXJ0ZWQpKQ0KPiAJCW10a19jbGRtYV9zdGFydF9xdWV1ZShkcnZfaW5mbywgRElSX1RYLCBp
KTsNCj4NCj4gLSBzZXRzIG5lZWRfcmVzdGFydCBvbiBldmVyeSBSWCBxdWV1ZSwgc28gbXRrX2Ns
ZG1hX3J4cV9yZXN0YXJ0KCkgbGF0ZXINCj4gICB3cml0ZXMgU09fU1RBUlRfQUREUiBhbmQgaXNz
dWVzIFNPX1NUQVJUIHdpdGhvdXQgYSBzdG9wLg0KPg0KPiBtdGtfY2xkbWFfcmVhcm1fcXVldWVz
KCkgc2VlbXMgdG8gYXNzdW1lIHRoYXQgYWxsIHF1ZXVlcyBhcmUgaWRsZS4gSW4NCj4gbXRrX2Ns
ZG1hX3R4cV9mcmVlKCkgYW5kIG10a19jbGRtYV9yeHFfZnJlZSgpLCB0aGF0IGlzIG9ubHkgdHJ1
ZSBhZnRlcg0KPiBtdGtfY2xkbWFfZHJ2X3Jlc2V0KCkuDQo+DQo+IEEgemVybyBzdGFydCBhZGRy
ZXNzIG9uIG9uZSBxdWV1ZSBtYXkgbm90IG1lYW4gdGhlIG90aGVyIHF1ZXVlcyBoYXZlDQo+IHN0
b3BwZWQuIEluIHRoYXQgY2FzZSwgY291bGQgYSBzdGlsbC1ydW5uaW5nIFRYIHF1ZXVlIGdldCBh
IG5ldyBzdGFydA0KPiBhZGRyZXNzIGFuZCBhIFNUQVJUIG9uIHRoZSBHUEQgaXQgaXMgc2VuZGlu
Zz8gVGhlIG1vZGVtIGNvdWxkIHRoZW4NCj4gcmVjZWl2ZSB0aGF0IGNvbnRyb2wgbWVzc2FnZSB0
d2ljZSwgb3IgdGhlIGVuZ2luZSBjb3VsZCBiZWhhdmUgaW4gYW4NCj4gdW5kZWZpbmVkIHdheS4N
Cj4NCj4gRm9yIGNvbXBhcmlzb24sIHRoZSB0N3h4IGRyaXZlciB1c2VzIHRoZSBzYW1lIHplcm8t
YWRkcmVzcyBjaGVjay4gSXQNCj4gcmVwcm9ncmFtcyBvbmx5IHRoZSBhZmZlY3RlZCBxdWV1ZSwg
YW5kIGlzc3VlcyBTVEFSVCBvciBSRVNVTUUgb25seQ0KPiB3aGVuIHRoZSBxdWV1ZSBzdGF0dXMg
cmVhZHMgaW5hY3RpdmUuDQo+DQo+IEF0IHRoZSBlbmQgb2YgdGhlIHNlcmllcywgbXRrX2NsZG1h
X3J4cV9yZXN0YXJ0KCkgY2FsbHMNCj4gbXRrX2NsZG1hX3N0b3BfcXVldWUoKSBmaXJzdCAoIlRo
ZSBlbmdpbmUgbWF5IHN0aWxsIGJlIHdhbGtpbmcgdGhlDQo+IHJpbmciKS4gVGhlIFRYIHJlLWFy
bSBzdGlsbCBpc3N1ZXMgU1RBUlQgd2l0aCBubyBzdG9wIG9yIHN0YXR1cyBjaGVjay4NCg0KRmFs
c2UuDQoNClRoZSBoYXJkd2FyZSB0ZWFtIGNvbmZpcm1zIHRoYXQgYSBVTF9TVEFSVF9BRERSIHRo
ZSBob3N0IGhhcyBwcm9ncmFtbWVkDQpyZWFkcyB6ZXJvIG9ubHkgYWZ0ZXIgdGhlIHdob2xlIENM
RE1BIGluc3RhbmNlIGhhcyBsb3N0IHBvd2VyIG9yIGhhcw0KYmVlbiByZXNldC4gTm90aGluZyBp
biB0aGUgaGFyZHdhcmUgb3IgdGhlIGZpcm13YXJlIGNsZWFycyBpdCBmb3IgYQ0Kc2luZ2xlIHF1
ZXVlOiB0aGVyZSBpcyBubyBwZXItcXVldWUgcmVzZXQsIGFuZCB0aGUgZW5kIG9mIGEgdHJhbnNm
ZXIsIGENClNUT1AgYW5kIGVycm9yIGhhbmRsaW5nIGFsbCBsZWF2ZSBpdCBhbG9uZS4NCg0KQWxs
IDggVFggcXVldWVzLCBhbGwgOCBSWCBxdWV1ZXMgYW5kIHRoZSBjb21tb24gcmVnaXN0ZXJzIG9m
IGFuIGluc3RhbmNlDQphcmUgaW4gdGhlIHNhbWUgcG93ZXIgZG9tYWluIGFuZCByZXR1cm4gdG8g
dGhlaXIgZGVmYXVsdHMgdG9nZXRoZXIsDQpVTF9TVEFUVVMgYW5kIFNPX1NUQVRVUyBpbmNsdWRl
ZC4gU28gd2hlbiBvbmUgcXVldWUgcmVhZHMgemVybywgZXZlcnkNCnF1ZXVlIG9mIHRoZSBpbnN0
YW5jZSBpcyBhbHJlYWR5IGluYWN0aXZlLiBUaGUgcmUtYXJtIHByb2dyYW1zIGlkbGUNCnF1ZXVl
cywgYW5kIHRoZSBjYXNlIG9mIGFub3RoZXIgcXVldWUgc3RpbGwgc2VuZGluZyBkb2VzIG5vdCBv
Y2N1ci4gdDd4eA0KcmVhZHMgYSB6ZXJvIHN0YXJ0IGFkZHJlc3MgdGhlIHNhbWUgd2F5ICgiQ2hl
Y2sgd2hldGhlciB0aGUgZGV2aWNlIHdhcw0KcG93ZXJlZCBvZmYiKS4NCg0KVGhhbmtzLA0KSmFj
aw==
