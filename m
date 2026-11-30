Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=59.120.207.196
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796025728;
	b=d7fO/NBBwmEpGlhWJxown1elbu58nEy/5IRlXJviWsVgF6ums3lBgAfNiDwiBLzhrP+k
	 dvm8OxHcbzP3edVzkGacAfD/jaWrrsxOFIiBOoFRQi4Nwzqo510M8L4VSjk0VaYWpWIfB
	 BvYQ1AVEPqOgSunpiJMKRDMSYxQGn3IEnwK34KMi024hlaczjfMQev656edS+zId9n3iJ
	 bKFlPaoTzY/2/1DPza+UmHkfslP9zz5RPPv/1+pRNgBj/3v05ysbZlaagPLi22QgE4Ghw
	 Wn6+ZAwK7XvMdXI6Bv1mZrbqO/PCOPW3fMwGtvCnmxkcvdOFUywo/b/7t7xWXpK/4cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025728;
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
	bh=1xwgZtqRs9m+BOw3F+fgvhPK6lLbzITPFTE/Bs/o10s=;
	b=OhI318rn+bTB8pAmJi+7FAX9nwBl9pTHcjaAzYdgSGhslQrHdFNDYnPGzGWe3Wd3G1np
	 U5v9dfLnbaCM+LKOVwpgW1J2/M6NUHpQic6pYU1vVf8xoDK0/YcUi0BSFrtcNc6VijEsU
	 YHwFcT/9B3nhk9PTi8SQTrlYdOpn9ezJxkz5omnE+M3qJTQkom1ZSammuiCK5CvgQeJow
	 wE/1wdqgHuRsOeI1VTDaAPkeQnW2BiLuUDB390eoc8qJ9lvxVgkhue67dCsDmtJ2ATiKH
	 8XwRbxaZ1o4jOLrS7oLPDHbTjn2JkwAAdzklYCoWsG2dazV/LKxuh8mDm+FlgH+HZKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=compal.com;
	spf=pass smtp.mailfrom=compal.com;
	arc=none smtp.remote-ip=59.120.207.196
Received: from tpecef22.compal.com (exmail3.compal.com [59.120.207.196])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF453606A32C;
	Mon, 30 Nov 2026 08:02:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF453606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=compal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=compal.com
X-UUID: 539a320cec9411f1a87c2323a98e90a4-20261130
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.20,REQID:a64c3af0-8802-4df8-ac29-62d9ced631ab,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:291e20b,CLOUDID:9962401a-ae4c-4a2b-b1c4-72e411efd0c9,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|836|865|888|898,TC:-5,
	Content:0|15|50|99,EDM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:n
	il,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 539a320cec9411f1a87c2323a98e90a4-20261130
Received: from sdmg11.sdbg.compal.com [(10.113.168.9)] by tpecef22.compal.com
	(envelope-from <jackbb_wu@compal.com>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 682231240; Mon, 30 Nov 2026 16:02:02 +0800
X-UUID: 4f8b5ad8ec9411f1907ca11d1ee29896-20261130
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.15,REQID:93ba3a0f-819c-488c-be3d-b1729e5c65f1,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:e276073,CLOUDID:ecb395d8-526f-4472-8b47-b2f1c5118699,B
	ulkID:nil,BulkQuantity:0,Recheck:0,SF:80|81|82|83|102|110|111|836|865|888|
	898,TC:-5,Content:0|15|50|99,EDM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS
	:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,A
	RC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 4f8b5ad8ec9411f1907ca11d1ee29896-20261130
Received: from sdbmbx13.tpe.compalcomm.com [(10.113.2.137)] by sdmg11.sdbg.compal.com
	(envelope-from <jackbb_wu@compal.com>)
	(Compal Mail Service with TLSv1.2 ECDHE-RSA-AES128-SHA 128/128)
	with ESMTP id 658368001; Mon, 30 Nov 2026 16:01:55 +0800
Received: from SDBMBX13.tpe.compalcomm.com (10.113.2.137) by
 SDBMBX13.tpe.compalcomm.com (10.113.2.137) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.56;
 Mon, 30 Nov 2026 16:01:53 +0800
Received: from SDBMBX13.tpe.compalcomm.com ([fe80::cc21:35af:fde7:7d28]) by
 SDBMBX13.tpe.compalcomm.com ([fe80::cc21:35af:fde7:7d28%11]) with mapi id
 15.02.2562.056; Mon, 30 Nov 2026 16:01:53 +0800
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
Subject: Re: [PATCH net-next v13 3/6] net: wwan: t9xx: Add control DMA
 interface
Thread-Topic: [PATCH net-next v13 3/6] net: wwan: t9xx: Add control DMA
 interface
Thread-Index: AQHdgKEPvTnQWGcnQ0u6BBS1DUBWbA==
Date: Mon, 30 Nov 2026 08:01:53 +0000
Message-ID: <4cd612a5ec1b4cb1a56184797f0fbcc1@compal.com>
References: <20261125-t9xx_driver_v1-v13-3-92d9be5fb51e@compal.com>,<179593796434.3146.14992460300155341559@kernel.org>
In-Reply-To: <179593796434.3146.14992460300155341559@kernel.org>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-tm-as-product-ver: SMEX-14.0.0.3239-9.1.2019-30352.005
x-tm-as-result: No-10--18.327800-8.000000
x-tmase-matchedrid: VzWbzwVZbiMuv++HU7VXryRFbfQbCufdN0X64jGy2dZJTOxleK2tZuZd
	NI5cmL7EsdzeBfTA9wKaQZgzvMO2wgyeroDP4V8LPOditvCgkRONdSExv6VPE5WAIXEVYFIFpjc
	SxoT2j0JquddKrBg8avuOTumROp9ytpnBqQhaVk9sBBK+dj8Axb6JFLmgip31mtG3YKrbuYTi9H
	T6D+1p8YXnlizSj8lsB8319zW9MLOMoy+mylJsXQqidEWyd2292csKV1BjjcpkC87hBskso3LF2
	VaOJmfSlBTNygpk1+HJRn4GVcUE3CIer1MNh6eCsZIjJc0QK/Y7GoGr6+PiiXzYDyH36bnPyN/9
	xESzQGPqWTuGiOCQcPi0FMzy3AJ6kk4O3vUa1X4XS7bM7P8iGLVMRAgt1dnszlzdPgwPz4TBQLH
	KxR/bpxDIgHX1xVotJIk9iqtio0+ln4u7V0HdkLAdecdWQCzFvZc1RlmploCNYN8w7dbL+Q+CPt
	kLZ6dFoli4ZoiOHT/uW6lJEClulnxICyjuOwjnizfBJLTC23Ah4WWPHpPFyuZthPndzMLcjzi6f
	3SsF0NPt9L69SGjTps/x/hisyhaftwZ3X11IV0=
x-tm-as-user-approved-sender: No
x-tm-as-user-blocked-sender: No
x-tmase-result: 10--18.327800-8.000000
x-tmase-version: SMEX-14.0.0.3239-9.1.2019-30352.005
x-tm-snts-smtp: 787E159D5FABE221FDA524E0398EC20BBF5EC839F994EB280FF38D274C30DD532000:8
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

VGhhbmtzIGZvciB0aGUgcmV2aWV3Lg0KDQo+IFRoZSBjb21tZW50cyBpbiBtdGtfY2xkbWFfaHdf
cmVjb3ZlcnkoKSBhbmQgbXRrX2NsZG1hX2Rydl9pbml0KCkgc2F5IHRoZQ0KPiBkZXZpY2UgY2Fu
IHN3aXRjaCB0aGUgQ0xETUEgYmxvY2sncyBwb3dlciBkb21haW4gb2ZmIGJ5IGl0c2VsZi4gSXMN
Cj4gYW55dGhpbmcgaG9sZGluZyB0aGUgZG9tYWluIG9uIGZvciB0aGlzIHNlcXVlbmNlPw0KPg0K
PiBtdGtfY2xkbWFfc3RhcnRfeGZlcigpDQo+ICAgICBtdGtfY2xkbWFfZ2V0X3R4X3N0YXJ0X2Fk
ZHIoKSAgICAgIDwtIHJlYWRzIGEgbm9uLXplcm8gYWRkcmVzcw0KPiAgICAgW2RldmljZSBnYXRl
cyB0aGUgcG93ZXIgZG9tYWluIGhlcmVdDQo+ICAgICBtdGtfY2xkbWFfcmVzdW1lX3F1ZXVlKCkg
LyBtdGtfY2xkbWFfc3RhcnRfcXVldWUoKSAgIDwtIHdyaXRlIGxvc3QNCj4NCj4gcmVhcm1fbG9j
ayBhbmQgcmluZ19sb2NrIG9ubHkgc2VyaWFsaXplIHRoZSBob3N0IHNpZGUuIEFzIGZhciBhcyBJ
IGNhbg0KPiB0ZWxsLCBub3RoaW5nIHN0b3BzIHRoZSBkZXZpY2UgZnJvbSBnYXRpbmcgdGhlIGRv
bWFpbiBiZXR3ZWVuIHRoZSBhZGRyZXNzDQo+IGNoZWNrIGFuZCB0aGUgZG9vcmJlbGwgd3JpdGUu
DQo+DQo+IElmIHRoZSB3cml0ZSBpcyBsb3N0LCB0aGUgZGVzY3JpcHRvciBzdGF5cyBhdCBIV089
MSwgbm8gWEZFUl9ET05FIGNvbWVzDQo+IGluIGFuZCB0eF9kb25lX3dvcmsgbmV2ZXIgcnVucy4g
VGhlIHF1ZXVlIHRoZW4gc2VlbXMgdG8gc3RheSBzdHVjayB1bnRpbA0KPiBhIGxhdGVyIFRYIHN1
Ym1pc3Npb24gcmVhZHMgdGhlIHplcm8gc3RhcnQgYWRkcmVzcyBhbmQgcmVjb3ZlcnMuIEluIGEN
Cj4gcmVxdWVzdC9yZXNwb25zZSBjb250cm9sIGV4Y2hhbmdlIHRoYXQgaXMgd2FpdGluZyBmb3Ig
dGhlIHJlcGx5IHRvIHRoZQ0KPiBzdHVjayBtZXNzYWdlLCB0aGF0IGxhdGVyIHN1Ym1pc3Npb24g
bWF5IG5ldmVyIGhhcHBlbi4NCj4NCj4gVGhlIHNhbWUgYXBwbGllcyBpZiB0aGUgZG9tYWluIGlz
IHN0aWxsIG9mZiB3aGVuIG10a19jbGRtYV9od19yZWNvdmVyeSgpDQo+IHJ1bnMuIFRoZSByZWdp
c3RlciByZXdyaXRlcyBpbiBtdGtfY2xkbWFfcmVhcm1fcXVldWVzKCkgd291bGQgYmUgbG9zdCBh
bmQNCj4gdGhlIHJlYWQtYmFjayB3b3VsZCBiZSB6ZXJvLiBUaGUgVFggdGhlbiBmYWlscyB3aXRo
IC1FSU8gYW5kIGdldHMgZmx1c2hlZCwNCj4gYW5kIHRoZSBkZXZpY2UgaXMgbmV2ZXIgd29rZW4u
DQo+DQo+IEkgY291bGRuJ3QgZmluZCBhIGRldmljZSBzbGVlcCBsb2NrLCBhIHdha2UgaGFuZHNo
YWtlIG9yIGFueSBwbV9ydW50aW1lDQo+IHVzZSBpbiB0aGUgdDl4eCB0cmVlLCBpbmNsdWRpbmcg
aW4gdGhlIGxhdGVyIHBhdGNoZXMgb2YgdGhlIHNlcmllcy4gRm9yDQo+IGNvbXBhcmlzb24sIHRo
ZSB0N3h4IENMRE1BIHNlbmQgcGF0aCBjYWxscyB0N3h4X3BjaV9kaXNhYmxlX3NsZWVwKCkgYW5k
DQo+IHdhaXRzIGZvciB0N3h4X3BjaV9zbGVlcF9kaXNhYmxlX2NvbXBsZXRlKCkgYmVmb3JlIGl0
IHRvdWNoZXMgQ0xETUENCj4gcmVnaXN0ZXJzLiBEb2VzIHRoaXMgZHJpdmVyIG5lZWQgYSBzaW1p
bGFyIGhhbmRzaGFrZT8NCg0KV2lsbCBmaXggaW4gdjE0OiBwcm9iZSBob2xkcyB0aGUgZGV2aWNl
J3MgbG93LXBvd2VyIHN0YXRlIG9mZiwgd2l0aCB0aGUNCnNhbWUgRElTQUJMRV9BU1BNX0xPV1BX
UiB3cml0ZSB0N3h4IGRvZXMgaW4gdDd4eF9wY2lfcG1faW5pdCgpLCB3YWl0cw0KZm9yIHRoZSBk
ZXZpY2UgdG8gcmVwb3J0IGl0cyByZXNvdXJjZXMgYWN0aXZlLCBhbmQgdGhpcyBzZXJpZXMgbmV2
ZXINCnJlbGVhc2VzIGl0LCBzbyB0aGUgYmxvY2sgaXMgbm90IGdhdGVkIHdoaWxlIHRoZSBkcml2
ZXIgaXMgYm91bmQuICBUaGUNCmNvbW1lbnRzIGluIG10a19jbGRtYV9od19yZWNvdmVyeSgpIGFu
ZCBtdGtfY2xkbWFfZHJ2X2luaXQoKSBhcmUNCnJld29yZGVkIHRvIG1hdGNoLg0KDQo+IFRoaXMg
aXNuJ3QgYSBidWcsIGJ1dCB0aGUgY29tbWl0IG1lc3NhZ2UgZG9lc24ndCBtZW50aW9uIHRoYXQg
dGhlc2Ugd3JpdGVzDQo+IHR1cm4gSUxMRUdBTF9NRU1PUllfQ0hFQ0sgb2ZmIGZvciBib3RoIFRY
IGFuZCBSWC4gV2l0aCB0aGUgY2hlY2sgb2ZmLCB0aGUNCj4gZW5naW5lIG5vIGxvbmdlciBmbGFn
cyBhIHplcm8gR1BEL0JEL2RhdGEgcG9pbnRlci4NCj4NCj4gVGhlIGNvbW1pdCBtZXNzYWdlIGFs
c28gZG9lc24ndCBtZW50aW9uIHRoYXQgYW55IFRYIGtpY2sgY2FuDQo+IHJlLWluaXRpYWxpemUg
dGhlIHdob2xlIGluc3RhbmNlOg0KPg0KPiBtdGtfY2xkbWFfc3RhcnRfeGZlcigpDQo+ICAgICBp
ZiAodW5saWtlbHkoIXZhbCkpDQo+ICAgICAgICAgbXRrX2NsZG1hX2h3X3JlY292ZXJ5KCkNCj4g
ICAgICAgICAgICAgbXRrX2NsZG1hX3JlYXJtX3F1ZXVlcygpDQo+ICAgICAgICAgICAgICAgICBt
dGtfY2xkbWFfZHJ2X2luaXQoKQ0KPiAgICAgICAgICAgICAgICAgcmVwcm9ncmFtcyBldmVyeSBw
dWJsaXNoZWQgVFggcXVldWUNCj4gICAgICAgICAgICAgICAgIHNldHMgbmVlZF9yZXN0YXJ0IG9u
IGV2ZXJ5IFJYIHF1ZXVlDQo+DQo+IFRoZSBvbmx5IHJlc2V0IGJlaGF2aW91ciB0aGUgY2hhbmdl
bG9nIGRlc2NyaWJlcyBpcyB0aGUgZXNjYWxhdGlvbiB3aGVuIGENCj4gcXVldWUgc3RvcCB0aW1l
cyBvdXQ6DQo+DQo+ICAgQSBxdWV1ZSB0aGF0IGRvZXMgbm90IHN0b3Agd2l0aGluIHRoZSBwb2xs
IGVzY2FsYXRlcyB0byBhIHJlc2V0IG9mDQo+ICAgaXRzIENMRE1BIGluc3RhbmNlLCB3aGljaCBh
bHNvIGN1dHMgdGhlIGluc3RhbmNlJ3Mgb3RoZXIgcXVldWVzLg0KPg0KPiBDb3VsZCBib3RoIG9m
IHRoZXNlIGNoYW5nZXMgYmUgZGVzY3JpYmVkIGluIHRoZSBjb21taXQgbWVzc2FnZT8gTm9uZSBv
Zg0KPiB0aGUgbGF0ZXIgcGF0Y2hlcyBpbiB0aGUgc2VyaWVzIGRlc2NyaWJlIHRoZW0gZWl0aGVy
Lg0KDQpXaWxsIGZpeCBpbiB2MTQ6IHRoZSBjb21taXQgbWVzc2FnZSBzYXlzIHRoYXQgbXRrX2Ns
ZG1hX2Rydl9pbml0KCkgdHVybnMNCnRoZSBpbGxlZ2FsIG1lbW9yeSBjaGVjayBvZmYgZm9yIFRY
IGFuZCBSWCwgYW5kIHRoYXQgdGhlIGNoZWNrIG9ubHkNCmZsYWdzIGEgemVybyBHUEQsIEJEIG9y
IGRhdGEgcG9pbnRlciB0aHJvdWdoIGFuIEwzIGludGVycnVwdCB0aGUgZHJpdmVyDQpkb2VzIG5v
dCBzZXJ2aWNlLiAgSXQgYWxzbyBkZXNjcmliZXMgdGhlIHNlY29uZCB3YXkgaW50byB0aGUgcmUt
YXJtOiBhDQpUWCBzdWJtaXNzaW9uIHRoYXQgcmVhZHMgYSB6ZXJvIHN0YXJ0IGFkZHJlc3MgcmV3
cml0ZXMgdGhlIGNvbmZpZ3VyYXRpb24NCmFuZCByZS1hcm1zIGV2ZXJ5IG9wZW4gcXVldWUgb2Yg
dGhlIGluc3RhbmNlLCBsaWtlIHRoZSByZXNldCBhZnRlciBhDQpzdG9wIHRpbWVvdXQuDQoNClRo
YW5rcywNCkphY2sNCi0tDQpwdy1ib3Q6IGNy
