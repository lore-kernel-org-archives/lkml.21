Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=59.120.207.196
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322954;
	b=BMCMaDQ25ce3l4Z0JYui4IqDVNG4fplrnU/mrDpKlVsMuCkltIEd0cCqi34sTSMIWzQm
	 kPwweIkyXh/MlyIri6dB7fV0tiLiAdGia8QKVVPIAQKDkY5InzfwYLNLSrN8zkZPQDaAO
	 TL/+3xXlXJvoqX4AHZ0oorZpNnV2qVLD15GN28za7VLU1MTqC1/0cjgmx9iAeA00XqNoE
	 D5/opXPqwUmpF+5Z8ssbj2/5ejdHzYrk2Ods3gxPz+HxgggzV6NGY2/pZw+C2WWrUSxsz
	 9SkO6HUUGepwvPHLUuVIDTb7Cf0yonNs0xBdGkvAe97fchlz5cYPY5i3spGj0uhGsFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322954;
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
	bh=2gxGz9rBXJ5nzUpwX1Yaw/0DnQEyjlE5LSotXGXiosU=;
	b=MIM30TyVoTlq4nVbfSdw1l69cdsSaPTEYdS/KibW/WSYmNkXYOHZFH5EVK9Sl5cDZuwa
	 D3MdDbGpNecOQ4mAD3McWiJFepBS9sHkGWYvn8kXWr05L93H6bNuPDr5ZB7rW3lFa+VIl
	 WwxpJ9xDNiohFxKPJrBairr1+8A2TYlMsJrDU3iQA4vlQr/fM+BGJeePJzJJprw7BFZl3
	 0bKmhiVxGkYYW7iqvWjxVwd+4Rn5PeRCM6LU5DRxAfX8EZcXFoCPQqD+5c/ceSjTMxDRG
	 zs+b/8Bfl0VcXVo0tB+LYSx9r/PTH2VbxTKyuB3U3pcAuBwqi5x3uUDbBwbk6NecpOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=compal.com;
	spf=pass smtp.mailfrom=compal.com;
	arc=none smtp.remote-ip=59.120.207.196
Received: from tpecef21.compal.com (exmail3.compal.com [59.120.207.196])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CC64606A31D;
	Tue, 15 Dec 2026 08:22:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CC64606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=compal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=compal.com
X-UUID: aafcc6aef86011f1b2470fb4f881575f-20261215
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.20,REQID:dd4a9558-31c4-4445-af9d-bb1d0ca6b71b,IP:0,U
	RL:25,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:25
X-CID-META: VersionHash:291e20b,CLOUDID:a049d98a-04ee-40ef-95bc-e8a74dffca2e,B
	ulkID:nil,BulkQuantity:0,SF:81|82|83|102|110|111|160|836|865|888|898,TC:-5
	,Content:0|15|50|99,EDM:-3,IP:nil,URL:11|95|82|106|1,File:130|132|133,RT:0
	,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,B
	RR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_ULN
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: aafcc6aef86011f1b2470fb4f881575f-20261215
Received: from sdmg12.sdbg.compal.com [(10.113.168.10)] by tpecef21.compal.com
	(envelope-from <jackbb_wu@compal.com>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1320055309; Tue, 15 Dec 2026 16:22:29 +0800
X-UUID: a8747e54f86011f1ac5ad32317dbfffb-20261215
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.15,REQID:e8d32a46-3ea5-4c86-a57c-72e58f667744,IP:0,U
	RL:25,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:25
X-CID-META: VersionHash:e276073,CLOUDID:ae347480-c576-464b-9e08-55dc2457f29e,B
	ulkID:nil,BulkQuantity:0,Recheck:0,SF:81|82|83|102|110|111|160|836|865|888
	|898,TC:-5,Content:0|15|50|99,EDM:-3,IP:nil,URL:11|95|82|106|1,File:130|13
	2|133,RT:0,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR
	:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_ULN
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: a8747e54f86011f1ac5ad32317dbfffb-20261215
Received: from sdbmbx11.tpe.compalcomm.com [(10.113.2.135)] by sdmg12.sdbg.compal.com
	(envelope-from <jackbb_wu@compal.com>)
	(Compal Mail Service with TLSv1.2 ECDHE-RSA-AES128-SHA 128/128)
	with ESMTP id 909055440; Tue, 15 Dec 2026 16:22:25 +0800
Received: from SDBMBX13.tpe.compalcomm.com (10.113.2.137) by
 SDBMBX11.tpe.compalcomm.com (10.113.2.135) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Tue, 15 Dec 2026 16:22:19 +0800
Received: from SDBMBX13.tpe.compalcomm.com ([fe80::fba0:8cce:ba05:6207]) by
 SDBMBX13.tpe.compalcomm.com ([fe80::fba0:8cce:ba05:6207%11]) with mapi id
 15.02.2562.058; Tue, 15 Dec 2026 16:22:19 +0800
From: "Wu. JackBB (GSM)" <JackBB_Wu@compal.com>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>, Sergey Ryazanov
	<ryazanov.s.a@gmail.com>, Johannes Berg <johannes@sipsolutions.net>, "Andrew
 Lunn" <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
	"Jakub Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Wen-Zhi
 Huang <wen-zhi.huang@mediatek.com>, Shi-Wei Yeh <shi-wei.yeh@mediatek.com>,
	"Minano Tseng" <Minano.tseng@mediatek.com>, Matthias Brugger
	<matthias.bgg@gmail.com>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>, "Simon Horman" <horms@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
	"Yu. Robert (GSM)" <robert_yu@compal.com>, "Chang. Jeff (GSM)"
	<Jeff_Chang@compal.com>, Eric Dumazet <edumazet@kernel.org>, Eric Dumazet
	<edumazet@kernel.org>, "Wu. JackBB (GSM)" <JackBB_Wu@compal.com>
CC: "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "linux-mediatek@lists.infradead.org"
	<linux-mediatek@lists.infradead.org>, "linux-doc@vger.kernel.org"
	<linux-doc@vger.kernel.org>
Subject: RE: [PATCH net-next v15 0/6] net: wwan: t9xx: Add MediaTek T9XX WWAN
 driver
Thread-Topic: [PATCH net-next v15 0/6] net: wwan: t9xx: Add MediaTek T9XX WWAN
 driver
Thread-Index: AQHdjG1mSiyG1WCaBEyzkpENXueV3A==
Date: Tue, 15 Dec 2026 08:22:19 +0000
Message-ID: <f269bbadf63d4bda9647c1137f910aa8@compal.com>
References: <20261209-t9xx_driver_v1-v15-0-14d1ca382e75@compal.com>
In-Reply-To: <20261209-t9xx_driver_v1-v15-0-14d1ca382e75@compal.com>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-tm-as-product-ver: SMEX-14.0.0.3239-9.1.2019-30382.006
x-tm-as-result: No-10-1.140300-8.000000
x-tmase-matchedrid: 53GNlzVSQfQuv++HU7VXryRFbfQbCufdN0X64jGy2dbVc/AFNTvLS/iZ
	ZN0os1WwHuuwN1q4zctObGioDMW/ZRHh5mn/yjXrAZiMK6zpatXn0oaU6WM+++biR+ph1AkZbSL
	vWXHFfnY40bcirnOZncq80Y2YbRJTr54JIx46I6RsGRtqiNjgbFmur05CscKy0Um8j0thxXcibG
	dC+CRqLQObIzLs3GAW/qYMLDrWyWNoJrF8WyJAD0/BLx+/Q8pBaLOT04gKgM3CeEkTYgnf3RvjL
	ePnqBYXHUX8iasvtFnB2ioifc+0GRnR4liyF12tCBZOW01Z1h7f0ic5zgpSMaAgCgKCG9lmDP7y
	s8dRrrEdy+NYmKKLmVrVflnGTvH9
x-tm-as-user-approved-sender: No
x-tm-as-user-blocked-sender: No
x-tmase-result: 10-1.140300-8.000000
x-tmase-version: SMEX-14.0.0.3239-9.1.2019-30382.006
x-tm-snts-smtp: 6FF1C8103105EECC3B52D9EAFED7DB92548D44BACA8C5F4D067C27E0A2DB91CA2000:8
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

SSd2ZSByZXZpZXdlZCB0aGUgU2FzaGlrbyByZXBvcnQ6DQoNCiAgaHR0cHM6Ly9uZXRkZXYtYWku
Ym90cy5saW51eC5kZXYvc2FzaGlrby8jL3BhdGNoc2V0LzIwMjYxMjA5LXQ5eHhfZHJpdmVyX3Yx
LXYxNS0wLTE0ZDFjYTM4MmU3NSU0MGNvbXBhbC5jb20NCg0KYW5kIGNvbW1lbnRlZCBvbiBhbGwg
NiBNZWRpdW0gZmluZGluZ3MgYWNyb3NzIHRoZSBwYXRjaGVzLg0KDQozIG9mIHRoZSBNZWRpdW0g
ZmluZGluZ3MgKHR3byBvbiAxLzYsIG9uZSBvbiA2LzYpIGFyZSBsZWdpdCwgYWxsIHdpdGgNCmxv
dyBwcmFjdGljYWwgcmlzazoNCg0KLSBTYXZlZCBjb25maWcgc3BhY2UgKDEvNik6IEkgY2FuIGFk
ZHJlc3MgaXQgaW4gdGhlIGZvbGxvdy11cCBzZXJpZXMNCiAgdGhhdCBhZGRzIHJlc2V0IHJlY292
ZXJ5Lg0KDQotIExhdGUgZG9vcmJlbGwgcmVzZXQgKDEvNik6IEkgd291bGQgcmF0aGVyIGxlYXZl
IGl0IGFzIGl0IGlzLiBJdCBpcyBhDQogIHJhcmUgZGV2aWNlIGZhdWx0LCBhbmQgYSBsb25nZXIg
d2FpdCB3b3VsZCBob2xkIHVwIHRoZSB3aG9sZSBob3N0Lg0KDQotIEJsb2NraW5nIHdyaXRlICg2
LzYpOiBpdCBpcyBiZXR0ZXIgYWRkcmVzc2VkIGluIHRoZSBXV0FOIGNvcmUsIGFzIHQ3eHgNCiAg
YmVoYXZlcyB0aGUgc2FtZSB3YXkuIElmIG5lY2Vzc2FyeSwgSSBjYW4gc2VuZCB0aGF0IGFzIGEg
Zm9sbG93LXVwLg0KDQpUaGFua3MsDQpKYWNrDQoNCg==
