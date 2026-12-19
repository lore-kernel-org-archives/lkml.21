Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=59.120.207.196
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797642615;
	b=xcDrHMO8Iwrh8uwv1ASV30pshKbNkErUPXrIhirIpXd5tL4jRFZnzgwb/p4ROcvh+N4y
	 zFxQVn0PiNI5ewBSg3PUW8SWahLwcjSb1qdPcHs3yAxLOxcYxtMvUxZgzPyA+b+IPb3Ui
	 qLRBKQiVo9BC9bbAI06+uNIQ3HnZQWN9ql+nS7ZlMK6XvIaGqBElSGE/2CyDvA0YFY6z3
	 FtArhW/EyKJymPGXSY9j5H7ox0paCIPOiQivtJhJ3jMbDEvZodGhA4F7yS6tZ1kDxLRCl
	 Dhi/XNdn2Y+ZhIO9O/2Cdk4TcPnanxOVksK06au3riJWeW90v4rCLd8c6ASRUsyLCtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797642615;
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
	bh=hXz2lcpLBJ3c/8cFJBTz7X1yf5TgNPPJwx0u4ZdfoxM=;
	b=Pbn22LJGku0pwMWxymiPgx2/Mx+OHZrfnvxeVOjDZ0/V7qGIFhrYyH+i1jyLpdPgxKie
	 SCQ+jbxNDaDJZBakUJ5gK9tJpGOPVid3oY4R/atVWZNDTAkewXzGvlbmG4rNW+INeM/ds
	 S2dCZU/LLeu3bYSWDfewOQ+2JO4SkOMqxRR+qL+5Ag+AvEpNWWibcU8lDvkq+Z01qUSBg
	 guimdfDSbpFWRpcfsExm11jSOsNm/ugqIO8IRisMMqCKEgDBpZSxvZ4GwybKohxEB+IdD
	 Rr/x1rXcgOPkkzyCE5g2hDnIl4l3u0HBDTq5Ke/M1H2Pdx2TjNy7fohpgyaJjr1Hrug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=compal.com;
	spf=pass smtp.mailfrom=compal.com;
	arc=none smtp.remote-ip=59.120.207.196
Received: from tpecef22.compal.com (exmail3.compal.com [59.120.207.196])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAFCC606A337;
	Sat, 19 Dec 2026 01:10:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAFCC606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=compal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=compal.com
X-UUID: ea1169eafb4811f1a87c2323a98e90a4-20261219
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.20,REQID:493b12af-efc0-422e-9ebc-2b727523eb4f,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:291e20b,CLOUDID:d3932022-bdbe-4947-90a2-b6d10ffcbddc,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|160|836|865|888|898,TC
	:-5,Content:0|15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,
	QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0
	,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: ea1169eafb4811f1a87c2323a98e90a4-20261219
Received: from sdmg11.sdbg.compal.com [(10.113.168.9)] by tpecef22.compal.com
	(envelope-from <jackbb_wu@compal.com>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 509875730; Sat, 19 Dec 2026 09:10:00 +0800
X-UUID: e710b188fb4811f1907ca11d1ee29896-20261219
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.15,REQID:f01253ff-5037-491c-9ebf-666d8331209a,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:e276073,CLOUDID:529d1e3d-56e5-4e86-b45f-fa67934bb70c,B
	ulkID:nil,BulkQuantity:0,Recheck:0,SF:80|81|82|83|102|110|111|160|836|865|
	888|898,TC:-5,Content:0|15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0
	,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,B
	RR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: e710b188fb4811f1907ca11d1ee29896-20261219
Received: from sdbmbx11.tpe.compalcomm.com [(10.113.2.135)] by sdmg11.sdbg.compal.com
	(envelope-from <jackbb_wu@compal.com>)
	(Compal Mail Service with TLSv1.2 ECDHE-RSA-AES128-SHA 128/128)
	with ESMTP id 756477292; Sat, 19 Dec 2026 09:09:55 +0800
Received: from SDBMBX13.tpe.compalcomm.com (10.113.2.137) by
 SDBMBX11.tpe.compalcomm.com (10.113.2.135) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Sat, 19 Dec 2026 09:09:52 +0800
Received: from SDBMBX13.tpe.compalcomm.com ([fe80::fba0:8cce:ba05:6207]) by
 SDBMBX13.tpe.compalcomm.com ([fe80::fba0:8cce:ba05:6207%11]) with mapi id
 15.02.2562.058; Sat, 19 Dec 2026 09:09:52 +0800
From: "Wu. JackBB (GSM)" <JackBB_Wu@compal.com>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>
CC: Sergey Ryazanov <ryazanov.s.a@gmail.com>, Johannes Berg
	<johannes@sipsolutions.net>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S.
 Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Wen-Zhi Huang <wen-zhi.huang@mediatek.com>, Shi-Wei Yeh
	<shi-wei.yeh@mediatek.com>, Minano Tseng <Minano.tseng@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>, Simon Horman <horms@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
	"Yu. Robert (GSM)" <robert_yu@compal.com>, "Chang. Jeff (GSM)"
	<Jeff_Chang@compal.com>, Eric Dumazet <edumazet@kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "linux-mediatek@lists.infradead.org"
	<linux-mediatek@lists.infradead.org>, "linux-doc@vger.kernel.org"
	<linux-doc@vger.kernel.org>
Subject: Re: [PATCH net-next v15 4/6] net: wwan: t9xx: Add control port
Thread-Topic: [PATCH net-next v15 4/6] net: wwan: t9xx: Add control port
Thread-Index: AQHdj1WmW/5uLlNubE25yBDayYnxkA==
Date: Sat, 19 Dec 2026 01:09:52 +0000
Message-ID: <264803d1d46d4a65809caa0117258453@compal.com>
References: <20261209-t9xx_driver_v1-v15-0-14d1ca382e75@compal.com>
 <20261209-t9xx_driver_v1-v15-4-14d1ca382e75@compal.com>,<CAFEp6-2eotMzzX4s1ivKd6Cm7WGgARTqKBtM+3sxbaqwUqYaoQ@mail.gmail.com>
In-Reply-To: <CAFEp6-2eotMzzX4s1ivKd6Cm7WGgARTqKBtM+3sxbaqwUqYaoQ@mail.gmail.com>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-tm-as-product-ver: SMEX-14.0.0.3239-9.1.2019-30390.003
x-tm-as-result: No-10--13.139800-8.000000
x-tmase-matchedrid: EefIVvJ/ke0uv++HU7VXryRFbfQbCufdN0X64jGy2dZa78hB0x+Gafm6
	7EKzKVWWHe/Upp/4ecRkbVFFvzzCTuixK6eAKUfGfp4lMrDNO0RSJdgFmaKbI4fQwwjme4CtoTi
	8KNSjzUkRRyTkqdEBYWBKI3+PKpaFw1Ig1YPEDneRj0jujuSQmjj61oDLR3drTWyDQcBBlE3TAX
	13W70KYqZLbrmGih+G784idJ/bgoOHQaA1x89Vw1mcWIT2GKzJrPdhfR6o8Hm0r4/7hSwDxmNz3
	0pjQR3yo4NJa7SjFsq4ssz2NHTRNT0wVpvG2n4d28gAxP/Ts6IH2l80MvY9heUo4N9PjSkTthRF
	AcCnfMqntYDKPAj1Gwx3DZZB8wmHz2gUmgR2512mnAM83AFl3r3nMln9J/vi
x-tm-as-user-approved-sender: No
x-tm-as-user-blocked-sender: No
x-tmase-result: 10--13.139800-8.000000
x-tmase-version: SMEX-14.0.0.3239-9.1.2019-30390.003
x-tm-snts-smtp: 83EA7D9CB0D261688355A3AA22DE96749A131148931BCDEA6ED41F1B4842342C2000:8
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

T24gRnJpLCBEZWMgMTgsIDIwMjYgYXQgNDoxMiBQTSBMb2ljIFBvdWxhaW4gbG9pYy5wb3VsYWlu
QG9zcy5xdWFsY29tbS5jb20gd3JvdGU6DQo+IE92ZXJhbGwsIGl0IGxvb2tzIGdvb2QgdG8gbWUs
IGp1c3QgYSBzbWFsbCBjb21tZW50Lg0KWy4uLl0NCj4+ICtjb25zdCBzdHJ1Y3QgbXRrX3BvcnRf
b3BzICptdGtfcG9ydF9nZXRfb3BzKGVudW0gbXRrX3BvcnRfdHlwZSB0eXBlKQ0KPj4gK3sNCj4g
WW91IG1heSB3YW50IHRvIGFkZCBhIGJvdW5kcyBjaGVjayBhZ2FpbnN0IFBPUlRfVFlQRV9NQVgg
aGVyZSBhbmQNCj4gcmV0dXJuIE5VTEwgKG9yIGFuIGVycm9yL25vLW9wIG9wcyBzdHJ1Y3R1cmUp
IGZvciBhbiBpbnZhbGlkIHR5cGUuDQo+IE90aGVyd2lzZSwgdGhpcyBmdW5jdGlvbiBwcm92aWRl
cyBsaXR0bGUgdmFsdWUgb3ZlciBkaXJlY3RseQ0KPiBkZXJlZmVyZW5jaW5nIHRoZSB0YWJsZS4N
Cg0KVGhhbmtzIGZvciB0aGUgcmV2aWV3IGFuZCBzdWdnZXN0aW9uLg0KDQpJIGFncmVlIHRoYXQg
YWRkaW5nIGEgYm91bmRzIGNoZWNrIHdvdWxkIG1ha2UgdGhpcyBmdW5jdGlvbiBtb3JlIHVzZWZ1
bCBhbmQgcm9idXN0Lg0KV291bGQgeW91IHByZWZlciBtZSB0byBpbmNsdWRlIHRoaXMgY2hhbmdl
IGluIHYxNiwgb3IgYWRkcmVzcyBpdCBpbiBhIGZvbGxvdy11cCBzZXJpZXM/DQoNCklmIHYxNiBp
cyBuZWVkZWQsIEkgd2lsbCBhbHNvIGFkZHJlc3MgdGhlIFNhc2hpa28gaXNzdWUgYW5kIHRoZSBj
b21taXQgbWVzc2FnZSBpc3N1ZSBvZiBwYXRjaCA1LzYgaW4gdGhlIHNhbWUgcmV2aXNpb24uDQoN
ClRoYW5rcw0KSmFjaw==
