Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=59.120.207.196
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796025791;
	b=hudVe4MG9aGoAnAAQm/bJhZz387ZjVgtmjkvO7aaElNJdRv/qcW60yAzsGby2SL5+3Lh
	 DCtnuCYC6Hg4xUsw2tV7RmWL7T3WS50f8ikUg/44TDnxqKM94G21xGB7MowFj2nM67aSF
	 S9+xmOB9qsjPohjZp9hU4fzdvL3raJotzAPdQwnLI/KpA9O/6cx9K3uQL8HZvjJ0lLT1+
	 rHJ6QwG6Ribo6mVpzcrAFEkwQFrbvrOZWD7u6D6Xvtlh3AITef4L/DnNwlZiV9L7Op0t9
	 iagyI9Ir5xUs7qiTLO7CyQkc7PwOf9T1VrDY3qPT+JOtwSr6vedvAPIziE0O6NopzEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025791;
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
	bh=oO/4BRsOFnyhqBDXGr+Ov7XoCX0Jv3W6+bPc5iVJnp4=;
	b=gScWfANIZwHspvqRtWWJnvzkMaMu46Ni6FkVg1X0zCwNMe+EguxYsTZgoNLZKKMAkphA
	 jka8sOj3k5iAU+BOtUGlL219EveXenvBRFHa/2t80QitNfXeR6ki7doNul8adUsCLTCq7
	 2m+bsWytNBh/93vBIJjwv24oUzPg7TrB4ORceGXgJx1j1bEvFDisLYIEprOlWbRaoG55y
	 cPFhxAvxs5kWT5nBYO8IuLQLel/zZ+zOt28SjYS05e7YC8bS4MQgydFnkPSj/6SG7cj8Y
	 7eOQer0Fq1plkHwEVqD4HG6rgHxn/3NyFoPkVorbKSj7RN/aQppC/DHYu2WHukURhqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=compal.com;
	spf=pass smtp.mailfrom=compal.com;
	arc=none smtp.remote-ip=59.120.207.196
Received: from tpecef21.compal.com (exmail3.compal.com [59.120.207.196])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5000E606A31C;
	Mon, 30 Nov 2026 08:03:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5000E606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=compal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=compal.com
X-UUID: 782d4a96ec9411f1b2470fb4f881575f-20261130
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.20,REQID:82878ccb-71b9-4b90-b614-39ae5bb73bcf,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:291e20b,CLOUDID:84b695d8-526f-4472-8b47-b2f1c5118699,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|836|865|888|898,TC:-5,
	Content:0|15|50|99,EDM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:n
	il,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 782d4a96ec9411f1b2470fb4f881575f-20261130
Received: from sdmg12.sdbg.compal.com [(10.113.168.10)] by tpecef21.compal.com
	(envelope-from <jackbb_wu@compal.com>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1302362951; Mon, 30 Nov 2026 16:03:04 +0800
X-UUID: 75c2b9eeec9411f1ac5ad32317dbfffb-20261130
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.15,REQID:09724ed0-53d0-47c2-8e44-557a98477648,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:e276073,CLOUDID:fee9f966-4b51-4c95-bb1b-80ac6aad9c96,B
	ulkID:nil,BulkQuantity:0,Recheck:0,SF:80|81|82|83|102|110|111|836|865|888|
	898,TC:-5,Content:0|15|50|99,EDM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS
	:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,A
	RC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 75c2b9eeec9411f1ac5ad32317dbfffb-20261130
Received: from sdbmbx11.tpe.compalcomm.com [(10.113.2.135)] by sdmg12.sdbg.compal.com
	(envelope-from <jackbb_wu@compal.com>)
	(Compal Mail Service with TLSv1.2 ECDHE-RSA-AES128-SHA 128/128)
	with ESMTP id 1995875075; Mon, 30 Nov 2026 16:03:00 +0800
Received: from SDBMBX13.tpe.compalcomm.com (10.113.2.137) by
 SDBMBX11.tpe.compalcomm.com (10.113.2.135) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.56;
 Mon, 30 Nov 2026 16:02:58 +0800
Received: from SDBMBX13.tpe.compalcomm.com ([fe80::cc21:35af:fde7:7d28]) by
 SDBMBX13.tpe.compalcomm.com ([fe80::cc21:35af:fde7:7d28%11]) with mapi id
 15.02.2562.056; Mon, 30 Nov 2026 16:02:58 +0800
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
Subject: Re: [PATCH net-next v13 4/6] net: wwan: t9xx: Add control port
Thread-Topic: [PATCH net-next v13 4/6] net: wwan: t9xx: Add control port
Thread-Index: AQHdgKE2G+OwR9JOPEK6iqW2MuO6Hw==
Date: Mon, 30 Nov 2026 08:02:58 +0000
Message-ID: <d4bbdf4c72124504aa68f3ec7c0a692c@compal.com>
References: <20261125-t9xx_driver_v1-v13-4-92d9be5fb51e@compal.com>,<179593796621.3146.9100120473874620233@kernel.org>
In-Reply-To: <179593796621.3146.9100120473874620233@kernel.org>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-tm-as-product-ver: SMEX-14.0.0.3239-9.1.2019-30352.005
x-tm-as-result: No-10--12.391100-8.000000
x-tmase-matchedrid: RjGFKQPDGZ4uv++HU7VXryRFbfQbCufdN0X64jGy2dZJTOxleK2tZuZd
	NI5cmL7EsdzeBfTA9wJR2RpyrW6low/0hNry1lj+fRH3rxZcvd9iNKo3hKQDdWJZehP8D8gv7MU
	L2IUyaHyGwpsXmaJ/vJ2AyMCKDI8InwP4C34On33rH5D64+wmqpjZOG7PIxSFihqn73ZjfGj+xB
	mGAkKF4IfwlcoqYBH2hD89jdf7yE2hITY8iiSjFsm2jIZUTQ3wz2luKw/Bloy9i+/f9tLGG8n9R
	OakhxD7Ak+hzAhhr2N9/S48q35Egr5gUZ3rLGkLYdhOdiv4miaGL0ZHjxFAHgpTlkn7lT+kl0Ei
	1R0Xct0smN2mP6EMbuGUCht1sqN90O/w3Jxl0jf3vtfEQLhtk0GoVfTbC+0PnjM1SzFRXJ8LdJs
	R+y6iL07HXSAmIV4qZJpfuBLaJnXAkz7rC82n2+M7DVW6uayf89QeJN+ZiFyfrdhTg5+pXV64aF
	LcSU34MXuoNZBOxSwbKjlaTqylGykXq0BaR99ziu6u4shZ+fH+tgknJCA8VdTHFoOVTUKPJX8tT
	eQzXwcDvAj1HzhJkrgPOY+GhDfkmpwidWVZEJKeKdOylUhP2YuvcKpGSDPpBsUN2aeMO5p03ytI
	WtBPHGDu5DnRF8EqWty1L4dED2aBvudHZH/mpRqsS/8jaA/K1c04BDYxKLaa4ymjlcrDbznxJqu
	n3snzhyRlPlpuvG6bCOivU2HrC8r+F4iLXZmLZFKei+dhtfgqJYas5+elwTDYPZ1Ox31Ihl+PpB
	7FOHF591Y6WXTQoQkrYwrjkf4Y
x-tm-as-user-approved-sender: No
x-tm-as-user-blocked-sender: No
x-tmase-result: 10--12.391100-8.000000
x-tmase-version: SMEX-14.0.0.3239-9.1.2019-30352.005
x-tm-snts-smtp: 0E6115D81A7F2E1139E96A061EA67B2C80E93CBED7F994C5964DD3E639F39E5B2000:8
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

VGhhbmtzIGZvciB0aGUgcmV2aWV3Lg0KDQo+IENhbiB0aGUgcG9ydCBiZSBmcmVlZCBoZXJlIHdo
aWxlIGEgVFJCICh0cmItPnByaXYpIG9yIGFuIGFybWVkIFJYIHF1ZXVlDQo+IChyeHEtPmFyZykg
c3RpbGwgcG9pbnRzIGF0IGl0Pw0KPg0KPiBtdGtfcG9ydF90cmJfaW5pdCgpIHRha2VzIG5vIHJl
ZmVyZW5jZSBvbiB0aGUgcG9ydC4gQWxzbywNCj4gbXRrX3BvcnRfY2hfdHJiX2NvbXBsZXRlKCkg
cHVibGlzaGVzIHRyYi0+ZG9uZSBiZWZvcmUgaXQgdG91Y2hlcyB0aGUNCj4gcG9ydCdzIHdhaXRx
dWV1ZToNCj4NCj4gCXNtcF9zdG9yZV9yZWxlYXNlKCZ0cmItPmRvbmUsIHRydWUpOw0KPiAJd2Fr
ZV91cF9hbGwoJnBvcnQtPnRyYl93cSk7DQo+DQo+IFNvIGEgd2FpdGVyIHRoYXQgc2VlcyBkb25l
IGFuZCByZXR1cm5zIGNvdWxkLCBpbiBwcmluY2lwbGUsIG92ZXJsYXAgd2l0aA0KPiB0aGUgd2Fr
ZV91cF9hbGwoKS4NCj4NCj4gQXQgdGhpcyBjb21taXQgbm90aGluZyBjYWxscyAtPmVuYWJsZSgp
IG9yIHN1Ym1pdHMgYSBUUkIsIHNvIHRoaXMgcGF0aCBpcw0KPiBub3QgbGl2ZSB5ZXQuIExhdGVy
IGluIHRoZSBzZXJpZXMsIG10a190cmFuc19jdHJsX2V4aXQoKSBjYWxscw0KPiBtdGtfcGNpZV9o
aWZfZXhpdCgpIGJlZm9yZSBtdGtfY3RybF9leGl0KCktPm10a19wb3J0X21uZ3JfZXhpdCgpLiBU
aGF0DQo+IHF1aWVzY2VzIENMRE1BLCBzdG9wcyB0aGUgVFJCIHRocmVhZCBhbmQgZmx1c2hlcyBw
ZW5kaW5nIFRSQnMsIGFuZCB0aGUNCj4gRlNNIHRocmVhZCBoYXMgYWxyZWFkeSBiZWVuIHN0b3Bw
ZWQuIFRoYXQgb3JkZXIgbG9va3MgbGlrZSBpdCBwcmV2ZW50cw0KPiB0aGUgb3ZlcmxhcC4NCj4N
Cj4gV291bGQgYSBjb21tZW50IG5lYXIgbXRrX3BvcnRfcmVsZWFzZSgpIGhlbHA/IEl0IGNvdWxk
IHNheSB0aGF0IHBvcnRzDQo+IG1heSBvbmx5IGJlIGZyZWVkIGFmdGVyIHRoZSBISUYgdGVhcmRv
d24gaGFzIGpvaW5lZCBldmVyeSBjb21wbGV0ZXIuDQoNCk5vIGNoYW5nZS4gIFRoZSBsaWZldGlt
ZSBydWxlIGlzIGFscmVhZHkgc3RhdGVkIHdoZXJlIHRoZSBwb2ludGVyIGlzDQpzdG9yZWQsIGlu
IHRoZSBjb21tZW50IGluIG10a19wb3J0X3RyYl9pbml0KCksIGFuZCB0aGUgdGVhcmRvd24gb3Jk
ZXINCnRoYXQgc2F0aXNmaWVzIGl0IGlzIGluIHRoZSBjb21taXQgbWVzc2FnZTsgeW91ciB0cmFj
ZSBvZiB0aGF0IG9yZGVyIGlzDQpjb3JyZWN0LiAgVGhlIGRvbmUtYmVmb3JlLXdha2Ugd2luZG93
IGlzIGNvdmVyZWQgYnkgdGhlIHNhbWUgb3JkZXI6DQpldmVyeSBjb21wbGV0ZXIgaXMgam9pbmVk
IGJlZm9yZSBhbnkgcG9ydCBpcyBmcmVlZC4NCg0KPiBJcyB0aGVyZSBhIHJlYXNvbiBtdGtfcG9y
dF9zZW5kX2RhdGEoKSBkb2VzIG5vdCBjb21wYXJlIHNrYi0+bGVuIHdpdGgNCj4gcG9ydC0+dHhf
bXR1IGJlZm9yZSBpdCBzdWJtaXRzPyBtdGtfY2xkbWFfc3VibWl0X3R4KCkgYWxzbyB3cml0ZXMN
Cj4gZGF0YV9idWZmX2xlbiA9IGNwdV90b19sZTE2KHNrYi0+bGVuKSB3aXRoIG5vIE1UVSBjaGVj
ay4NCj4NCj4gQXMgZmFyIGFzIEkgY2FuIHRlbGwsIGV2ZXJ5IFRYIHByb2R1Y2VyIGluIHRoZSBz
ZXJpZXMgYWxyZWFkeSBib3VuZHMgdGhlDQo+IGxlbmd0aDoNCj4NCj4gLSBtdGtfcG9ydF9jb21t
b25fd3JpdGUoKSwgYWRkZWQgaW4gIkFkZCBBVCAmIE1CSU0gV1dBTiBwb3J0cyIsIHNwbGl0cw0K
PiAgIHBheWxvYWRzIGludG8gdHhfbXR1LXNpemVkIHBhY2tldHMuDQo+IC0gVGhlIEZTTSdzIEhT
MSBhbmQgSFMzIG1lc3NhZ2VzIGFyZSBmYXIgYmVsb3cNCj4gICBRX01UVV8zXzVLIC0gTVRLX0ND
Q0lfSF9FTEVOLg0KPg0KPiBUaGUgcG9ydC0+dHhfbXR1IHZhbHVlIHNldCBpbiBtdGtfcG9ydF9j
aF9lbmFibGUoKSBpcyBub3QgdXNlZCBhdCB0aGlzDQo+IGNvbW1pdC4NCj4NCj4gQSBjaGVjayBo
ZXJlIHdvdWxkIG9ubHkgYmUgZGVmZW5zZSBpbiBkZXB0aC4gVGhlIG1pc3NpbmcgY2hlY2sgaW4N
Cj4gbXRrX2NsZG1hX3N1Ym1pdF90eCgpIGNvbWVzIGZyb20gdGhlIGVhcmxpZXIgQ0xETUEgcGF0
Y2guDQoNCk5vIGNoYW5nZS4gIEFzIHlvdSB0cmFjZWQsIGV2ZXJ5IHByb2R1Y2VyIGFscmVhZHkg
Ym91bmRzIHRoZSBsZW5ndGgNCihXV0FOIHdyaXRlcyBhcmUgc3BsaXQgdG8gdHhfbXR1LCB0aGUg
aGFuZHNoYWtlIG1lc3NhZ2VzIGFyZSBzbWFsbCBhbmQNCmZpeGVkKSwgYW5kIHRoZSBsZW5ndGgg
aXMgY2hvc2VuIGJ5IHRoZSBob3N0LCBzbyB0aGUgY2hlY2sgY291bGQgbmV2ZXINCmZpcmUuICBw
b3J0LT50eF9tdHUgaXMgc3RvcmVkIGluIHRoaXMgcGF0Y2ggYmVjYXVzZSB0aGUgRU5BQkxFDQpj
b21wbGV0aW9uIGlzIHdoZXJlIHRoZSBxdWV1ZSByZXBvcnRzIGl0OyBpdHMgcmVhZGVyIGFycml2
ZXMgd2l0aCB0aGUNCldXQU4gcG9ydHMuDQoNCj4gVGhpcyBpc24ndCBhIGJ1ZywgYnV0IHRoZSBy
eF9kb25lIGNvbnRyYWN0IGluIHN0cnVjdCB0cmJfb3Blbl9wcml2IHNheXM6DQo+DQo+IAkvKiBj
b25zdW1lcyB0aGUgc2tiOyB0aGUgcmV0dXJuIHZhbHVlIGlzIGluZm9ybWF0aW9uYWwgKi8NCj4g
CWludCAoKnJ4X2RvbmUpKHN0cnVjdCBza19idWZmICpza2IsIHZvaWQgKnByaXYpOw0KPg0KPiBU
aGlzIGVhcmx5IHJldHVybiBkb2VzIG5vdCBmcmVlIGEgbm9uLU5VTEwgc2tiIHdoZW4gcHJpdiBp
cyBOVUxMLg0KPg0KPiBwcml2IGNvbWVzIGZyb20gcnhxLT5hcmcsIHdoaWNoIG10a19jbGRtYV9v
cGVuKCkgY29waWVzIGZyb20gdHJiLT5wcml2Lg0KPiBtdGtfcG9ydF90cmJfaW5pdCgpIGFsd2F5
cyBzZXRzIHRoYXQgdG8gYSBwb3J0IHRoYXQgbXRrX3BvcnRfY2hfZW5hYmxlKCkNCj4gaGFzIGFs
cmVhZHkgZGVyZWZlcmVuY2VkLCBzbyB0aGUgZ3VhcmQgbG9va3MgdW5yZWFjaGFibGUuDQo+DQo+
IFNob3VsZCB0aGUgZ3VhcmQgZnJlZSB0aGUgc2tiLCBvciBiZSByZW1vdmVkPw0KDQpXaWxsIGZp
eCBpbiB2MTQ6IHRoZSBndWFyZCBpcyByZW1vdmVkLiAgQm90aCBjYWxsZXJzIHBhc3MgYSBub24t
TlVMTCBza2INCmFuZCByeHEtPmFyZyBpcyBhbHdheXMgdGhlIHBvcnQgdGhhdCBhcm1lZCB0aGUg
cXVldWUsIHNvIGl0IGNvdWxkIG5vdA0KZmlyZSwgYW5kIGl0IHdhcyB0aGUgb25seSBleGl0IHRo
YXQgZGlkIG5vdCBmb2xsb3cgdGhlIHJ4X2RvbmUgY29udHJhY3QuDQoNCj4gQ2FuIHRoZXNlIHBs
YWluIHN0b3JlcyByYWNlIHdpdGggdGhlIFRSQiBrdGhyZWFkIGluDQo+IG10a19wb3J0X3R4X3Nl
cV9zdGFtcCgpIGFuZCBtdGtfcG9ydF90eF9zZXFfYWR2YW5jZSgpLCBvciB3aXRoDQo+IG10a19w
b3J0X3J4X2Rpc3BhdGNoKCk/IE5vbmUgb2YgdGhlc2UgYWNjZXNzZXMgYXJlIHN5bmNocm9uaXpl
ZC4NCj4NCj4gRm9yIHR4X3NlcSBpdCBsb29rcyB1bnJlYWNoYWJsZToNCj4NCj4gLSAtPmVuYWJs
ZSgpIHJldHVybnMgZWFybHkgd2hlbiBQT1JUX1NfRU5BQkxFIGlzIHNldC4NCj4gLSBUWCBuZWVk
cyBQT1JUX1NfRU5BQkxFIGFuZCBQT1JUX1NfV1IgdmlhIG10a19wb3J0X3N0YXR1c19jaGVjaygp
Lg0KPiAtIEEgVFggc2tiIHRoYXQgcGFzc2VzIHRoZSBzdGF0dXMgY2hlY2sgaW4gbXRrX3BvcnRf
c2VuZF9kYXRhKCkgYW5kIGlzDQo+ICAgcXVldWVkIGFmdGVyIHRoZSBmbHVzaCBmYWlscyBpbiBt
dGtfY2xkbWFfc3VibWl0X3R4KCkgYmVjYXVzZSB0aGUgdHhxDQo+ICAgaXMgY2xvc2VkLg0KPiAt
IEF0IHRoZSBlbmQgb2YgdGhlIHNlcmllcyBGU01fU1RBVEVfT0ZGIGlzIHRlcm1pbmFsLCBzbyBu
byByZS1lbmFibGUNCj4gICBmb2xsb3dzLg0KPg0KPiBUaGUgb3ZlcmxhcCB0aGF0IHJlbWFpbnMg
aXMgb24gcnhfc2VxLiBJdCBuZWVkcyB0aGlzIHNlcXVlbmNlOiBhbiBFTkFCTEUNCj4gdGltZXMg
b3V0LCB0aGUgZm9sbG93LXVwIG10a19wb3J0X2NoX2Rpc2FibGUoKSBzdWJtaXQgZmFpbHMsIGFu
ZCBhIGxhdGVyDQo+IGVuYWJsZSBnZXRzIC1FQlVTWSB3aGlsZSB0aGUgUlggcXVldWUgYXJtZWQg
YnkgdGhlIGZpcnN0IEVOQUJMRSBpcyBzdGlsbA0KPiBydW5uaW5nLiBUaGUgd29yc3QgZWZmZWN0
IHNlZW1zIHRvIGJlIG9uZSBzcHVyaW91cyBvciBtaXNzZWQNCj4gb3V0LW9mLW9yZGVyIHdhcm5p
bmcgZnJvbSBtdGtfcG9ydF9jaGVja19yeF9zZXEoKS4NCj4NCj4gQXQgdGhpcyBjb21taXQgbm90
aGluZyBjYWxscyAtPmVuYWJsZSgpLg0KDQpObyBjaGFuZ2UuICBUaGUgdHhfc2VxIG92ZXJsYXAg
aXMgdW5yZWFjaGFibGUgZm9yIHRoZSByZWFzb25zIHlvdSBsaXN0LA0KYW5kIHJ4X3NlcSBvbmx5
IGZlZWRzIGEgcmF0ZS1saW1pdGVkIHdhcm5pbmc6IHRoZSBwYWNrZXQgaXMgZGVsaXZlcmVkIHRv
DQp0aGUgcG9ydCBlaXRoZXIgd2F5Lg0KDQo+IG10a19wb3J0X3JlbGVhc2UoKSBjYWxscyAtPmV4
aXQoKSB3aXRoIHRoZSBnbG9iYWwgbXRrX3BvcnRfbW5ncl9ncnBfbXR4DQo+IGhlbGQuIElmIFBP
UlRfU19FTkFCTEUgd2VyZSBzdGlsbCBzZXQgaGVyZSwgLT5kaXNhYmxlKCkgd291bGQgcmVhY2gN
Cj4gbXRrX3BvcnRfY2hfZGlzYWJsZSgpLiBUaGF0IGZ1bmN0aW9uIGFsbG9jYXRlcyB3aXRoIEdG
UF9LRVJORUwsIHRha2VzDQo+IHRyYW5zLT5zdWJtaXRfbG9jaywgYW5kIHdhaXRzIHVwIHRvIE1U
S19ERkxUX1RSQl9USU1FT1VULg0KPg0KPiBXb3VsZCB0aGF0IGNyZWF0ZSBhIG10a19wb3J0X21u
Z3JfZ3JwX210eCAtPiBzdWJtaXRfbG9jayBsb2NrIG9yZGVyaW5nPw0KPg0KPiBGcm9tIHdoYXQg
SSBjYW4gc2VlIHRoZSBicmFuY2ggaXMgbmV2ZXIgdGFrZW46DQo+DQo+IC0gVGhlIGxhc3Qga3Jl
Zl9wdXQoKSBjb21lcyBhZnRlciBtdGtfcG9ydF90YmxfZGVzdHJveSgpIGhhcyBydW4NCj4gICAt
PmRpc2FibGUoKSBvbiBldmVyeSBwb3J0Lg0KPiAtIFRoZSBGU00gdGhyZWFkLCB0aGUgb25seSBj
YWxsZXIgb2YgLT5lbmFibGUoKSwgaXMgc3RvcHBlZCBiZWZvcmUNCj4gICBtdGtfcG9ydF9tbmdy
X2V4aXQoKS4NCj4gLSBJbiB0aGUgbXRrX3BvcnRfbW5ncl9pbml0KCkgZXJyb3IgcGF0aCwgbm8g
cG9ydCB3YXMgZXZlciBlbmFibGVkLg0KPg0KPiBJcyB0aGlzIGJyYW5jaCBuZWVkZWQsIGdpdmVu
IHRoYXQgY2FsbGVycyBhbHdheXMgZGlzYWJsZSBmaXJzdD8NCg0KV2lsbCBmaXggaW4gdjE0OiB0
aGUgYnJhbmNoIGlzIHJlbW92ZWQuICBFdmVyeSBwb3J0IGlzIGRpc2FibGVkIGJlZm9yZQ0KaXRz
IGxhc3QgcmVmZXJlbmNlIGlzIGRyb3BwZWQsIGFzIHlvdSB0cmFjZWQsIHNvIC0+ZXhpdCgpIGhh
ZCBub3RoaW5nIHRvDQpkbyBpbiB0aGlzIHBhdGNoOyB0aGUgY2FsbGJhY2sgaXMgZHJvcHBlZCBo
ZXJlIGFuZCBjb21lcyBiYWNrIHdpdGggdGhlDQpXV0FOIHBvcnQsIHdoaWNoIG5lZWRzIGl0IGZv
ciBtdXRleF9kZXN0cm95KCkuDQoNCj4gUE9SVF9TX09QRU4gaXMgY2xlYXJlZCB0d2ljZSBvbiB0
aGlzIHBhdGg6IG9uY2UgYnkgdGVzdF9hbmRfY2xlYXJfYml0KCkNCj4gaGVyZSwgYW5kIGFnYWlu
IGJ5IGNsZWFyX2JpdCgpIGluIG10a19wb3J0X2NvbW1vbl9jbG9zZSgpLg0KPg0KPiBJZiBhbiBv
cGVuIHJhbiBiZXR3ZWVuIHRoZSB0d28gY2xlYXJzLCBjb3VsZCBpdCBsb3NlIGl0cyBPUEVOIGNs
YWltLCBlbmQNCj4gdXAgd2l0aCBQT1JUX1NfRkxVU0ggc2V0LCBhbmQgbGVhayBpdHMgcG9ydCBy
ZWZlcmVuY2U/DQo+DQo+IFRoYXQgd291bGQgbmVlZCBhIGNvbmN1cnJlbnQgb3BlbiBhbmQgY2xv
c2Ugb24gdGhlIHNhbWUgaW50ZXJuYWwgcG9ydC4NCj4gSW4gdGhlIHNlcmllcyB0aGUgb25seSBp
bnRlcm5hbCB1c2VyIGlzIHRoZSBGU006DQo+IG10a19mc21fY3RybF9jaF9zdGFydCgpIGFuZCBt
dGtfZnNtX2N0cmxfY2hfc3RvcCgpIHJ1biBvbiB0aGUgRlNNDQo+IGt0aHJlYWQsIG9yIGFmdGVy
IGt0aHJlYWRfc3RvcCgpLiBXV0FOIG9wZW4gYW5kIGNsb3NlIGFyZSBzZXJpYWxpemVkIGJ5DQo+
IHRoZSBXV0FOIGNvcmUncyBvcHNfbG9jay4NCj4NCj4gU28gdGhlIHNlY29uZCBjbGVhcl9iaXQo
KSBsb29rcyByZWR1bmRhbnQgcmF0aGVyIHRoYW4gcmFjeS4NCg0KV2lsbCBmaXggaW4gdjE0OiBt
dGtfcG9ydF9jb21tb25fY2xvc2UoKSBubyBsb25nZXIgY2xlYXJzIFBPUlRfU19PUEVOLA0Kc28g
ZWFjaCBjbG9zZSBwYXRoIGNsZWFycyBpdCBleGFjdGx5IG9uY2U6IG10a19wb3J0X2ludGVybmFs
X2Nsb3NlKCkNCndpdGggaXRzIHRlc3RfYW5kX2NsZWFyX2JpdCgpLCBhbmQgdGhlIFdXQU4gY2xv
c2UgdW5kZXIgd19sb2NrLg0KDQpUaGFua3MsDQpKYWNrDQotLQ0KcHctYm90OiBjcg==
