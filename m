Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=59.120.207.196
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385407;
	b=TwA3SmP8znyqmiViN2uAxFSGtnTiDH7697ZeRWfN1KXuV5hLA4u0AEHxa1aEq1qZzNyi
	 tl8jz+/7qMLV0yr3d/8IA0MhLA7yim1Rj29DLpszlAPy7T+PKWyhSS36alJtxhuF92zul
	 OnQKYpy/5FbLo4c/Z0xxIA/WCSuR5TrqwGi9lTDkelaElU1sBU/BF4EZ2U6F7j+iLxgRd
	 ykzJPExww3hZucqhn6Ff8zswleHzYYjMhFdXxTjHw+zZAiSENIDXFZd2qbXhvAPhURVNW
	 IV2wdimeRfsuyG4Y49qEunmpVI8enW6tvfvqh7QTDsSjjKMN6zNvzJbFBcH53u1roLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385407;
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
	bh=zmg6bs1/+RK37DW9dEAzfJwyWFOKGs71ReOTTHg60/4=;
	b=zspd2I/C9Kq34J0luAUiHG4md+Ifm3dM1L7YqOLvIyW031nHnT/vUyaDFD/89b0eCNoY
	 87sKMmu/Cb8+a3JHJxd1dEZFot2+sFzYUDNNbsH+LdsJ3HNRVSDR7OLU9a6IXfZFTZ0iJ
	 ApG/tfP2P+rqUr8eNnlEGuKOFxyyi48V+ZkjDiVJ5epCFv8jPXOzhM9PpiWx3M6LWrQ0W
	 wTV3G31Ubvx8h/Jl3mKuyPZJi4C0UyMJrAKCWCcykwalN0R354LonN2V2sAToOcLHENaN
	 VxYmhqtCtJXTZLLT+WDu/9PF9oBPayP4BLO+p+19bH35KClhnN6FV52+AFkXMcHsHuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=compal.com;
	spf=pass smtp.mailfrom=compal.com;
	arc=none smtp.remote-ip=59.120.207.196
Received: from tpecef21.compal.com (exmail3.compal.com [59.120.207.196])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81A72606A33B;
	Wed, 16 Dec 2026 01:43:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81A72606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=compal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=compal.com
X-UUID: 10a76a72f8f211f1b2470fb4f881575f-20261216
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.20,REQID:b3dbf8ff-51e8-4e83-a3f0-6bc4a4d30e1a,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:291e20b,CLOUDID:fe1dd9cc-f14d-4915-b97a-72e083d17f88,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|160|836|865|888|898,TC
	:-5,Content:0|15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,
	QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0
	,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 10a76a72f8f211f1b2470fb4f881575f-20261216
Received: from sdmg11.sdbg.compal.com [(10.113.168.9)] by tpecef21.compal.com
	(envelope-from <jackbb_wu@compal.com>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1185287832; Wed, 16 Dec 2026 09:43:17 +0800
X-UUID: 0e72bef0f8f211f1907ca11d1ee29896-20261216
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.15,REQID:3da1375d-e0fa-471b-b776-fe6865f624f7,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:e276073,CLOUDID:7219db65-4590-48ff-b272-d50ba242e6dc,B
	ulkID:nil,BulkQuantity:0,Recheck:0,SF:80|81|82|83|102|110|111|160|836|865|
	888|898,TC:-5,Content:0|15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0
	,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,B
	RR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 0e72bef0f8f211f1907ca11d1ee29896-20261216
Received: from sdbmbx12.tpe.compalcomm.com [(10.113.2.136)] by sdmg11.sdbg.compal.com
	(envelope-from <jackbb_wu@compal.com>)
	(Compal Mail Service with TLSv1.2 ECDHE-RSA-AES256-SHA 256/256)
	with ESMTP id 122343797; Wed, 16 Dec 2026 09:43:13 +0800
Received: from SDBMBX13.tpe.compalcomm.com (10.113.2.137) by
 SDBMBX12.tpe.compalcomm.com (10.113.2.136) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA) id 15.2.2562.58;
 Wed, 16 Dec 2026 09:43:10 +0800
Received: from SDBMBX13.tpe.compalcomm.com ([fe80::fba0:8cce:ba05:6207]) by
 SDBMBX13.tpe.compalcomm.com ([fe80::fba0:8cce:ba05:6207%11]) with mapi id
 15.02.2562.058; Wed, 16 Dec 2026 09:43:10 +0800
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
Subject: Re: [PATCH net-next v15 3/6] net: wwan: t9xx: Add control DMA
 interface
Thread-Topic: [PATCH net-next v15 3/6] net: wwan: t9xx: Add control DMA
 interface
Thread-Index: AQHdjP7O0L7mLAoGwUyljGQZm9ogLQ==
Date: Wed, 16 Dec 2026 01:43:10 +0000
Message-ID: <90b01206d7754a3aa45c1978cbb45f8c@compal.com>
References: <20261209-t9xx_driver_v1-v15-0-14d1ca382e75@compal.com>
 <20261209-t9xx_driver_v1-v15-3-14d1ca382e75@compal.com>,<CAFEp6-0_k21HmvWbGbLCGh6+RfyHb-MuzHf=2P7Ns_X-v-dA6g@mail.gmail.com>
In-Reply-To: <CAFEp6-0_k21HmvWbGbLCGh6+RfyHb-MuzHf=2P7Ns_X-v-dA6g@mail.gmail.com>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-tm-as-product-ver: SMEX-14.0.0.3239-9.1.2019-30384.003
x-tm-as-result: No-10--6.419900-8.000000
x-tmase-matchedrid: 13nEecSBt9Euv++HU7VXryRFbfQbCufdN0X64jGy2dZa78hB0x+Gafm6
	7EKzKVWWHe/Upp/4ecSMlGEH2R/hVEpkfzSvjFFV0RneM2u5ms8tGfgFYDdbMBxNrvNTirQw+TG
	MHNztwxM+zqi/IYM6BGqzvhVH3bO6fL211YNHjw9zoxCmHXb7+q3ApMcnw0rN7UzgzdW7zuMxGT
	BkKFHFxFkshyj9ICC784mGy1qnm/wB5C7yNiR0FLU8TmAPcrnvqfBR3V0kMFoPm15xyht8lST5U
	3lJ4T8Kzu6zTBXvx+VaOxpgjiWHdfix+FT6Ulfr72P3/h4gq5LLih9+nHaiyDIUDuYYwjCVGXiU
	OQjcNbTVZyW458kXlZ303p7+5LI6y08K7sVpJbI=
x-tm-as-user-approved-sender: No
x-tm-as-user-blocked-sender: No
x-tmase-result: 10--6.419900-8.000000
x-tmase-version: SMEX-14.0.0.3239-9.1.2019-30384.003
x-tm-snts-smtp: 306D08307BB901B89AFBC0B2EB48062DC457CA6698E41121238DB5B44A21FD542000:8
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

T24gVHVlLCBEZWMgMTUsIDIwMjYgYXQgODoyMCBQTSBMb2ljIFBvdWxhaW4gPGxvaWMucG91bGFp
bkBvc3MucXVhbGNvbW0uY29tPiB3cm90ZToNCj4gVG9vayBtZSBzb21lIHRpbWUgdG8gcmV2aWV3
IHRoaXMsIGFuZCBvdmVyYWxsIGl0IGxvb2tzIGdvb2QuIE9uZSB0aGluZw0KPiBJJ20gbm90IGVu
dGlyZWx5IHN1cmUgYWJvdXQgaXMgdGhlIG5lZWQgZm9yIHRoZSBpbnRlcm1lZGlhdGUNCj4gY2xk
bWFfaHdfcmVncyB0YWJsZSB0byBzdG9yZSB0aGUgcmVnaXN0ZXIgb2Zmc2V0cywgYnV0IG1heWJl
IHlvdQ0KPiBleHBlY3Qgc29tZSBodyB2YXJpYXRpb24gYXQgc29tZSBwb2ludC4NCj4NCj4gUmV2
aWV3ZWQtYnk6IExvaWMgUG91bGFpbiA8bG9pYy5wb3VsYWluQG9zcy5xdWFsY29tbS5jb20+DQoN
ClRoYW5rcyBhIGxvdCBmb3IgdGFraW5nIHRoZSB0aW1lIHRvIHJldmlldyB0aGlzLg0KDQpZb3Ug
YXJlIHJpZ2h0IHRoYXQgdGhlIHRhYmxlIGlzIG5vdCBzdHJpY3RseSBuZWVkZWQgdG9kYXk6IG9u
bHkgb25lDQpjaGlwIGlzIHN1cHBvcnRlZCwgc28gdGhlcmUgaXMgb25seSBvbmUgc2V0IG9mIG9m
ZnNldHMuIEl0IGNvbWVzIGZyb20gYW4NCmVhcmxpZXIgZGVzaWduIHRoYXQgd2FzIG1lYW50IHRv
IGNvdmVyIG1vcmUgdGhhbiBvbmUgY2hpcC4NCg0KSSB3b3VsZCBwcmVmZXIgdG8ga2VlcCBpdCBm
b3Igbm93LiBJdCBkb2VzIG5vdCBjaGFuZ2UgaG93IHRoZSBkcml2ZXINCmJlaGF2ZXMsIGFuZCBp
dCBrZWVwcyB0aGUgb2Zmc2V0cyBpbiBvbmUgcGxhY2Ugc2hvdWxkIGEgdmFyaWFudCB3aXRoIGEN
CmRpZmZlcmVudCBsYXlvdXQgY29tZSB1cC4gQnV0IGlmIHlvdSB3b3VsZCByYXRoZXIgc2VlIGl0
IHJlbW92ZWQsIHBsZWFzZQ0KbGV0IG1lIGtub3cgYW5kIEkgd2lsbCBkbyB0aGF0IGluIHRoZSBm
b2xsb3ctdXAgc2VyaWVzLg0KDQpUaGFua3MsDQpKYWNrDQogICAg
