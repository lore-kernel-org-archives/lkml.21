Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=59.120.207.196
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796365302;
	b=RgGj5elseV+Nt2ETPQIU2BTBS17vEcVtvAnjs54R1mqrzo05dUPrOSa8cmOnhrBG5Djy
	 xwV6MSpw7EubQqEIY8beVjkTwYpJTAwYrP+2mNOBuDBZ4Ct92br3GCe6Zzuodxbhmh1PK
	 CkusECR0EmiKeh9rhryojC3kTsvbJqnrKtGoo1UBVZYrSz4Z7Y7iyv+pp8Op8soOS4wFR
	 gAfIyzOOHcpRZDR2kp8FCHRH0YvEbqAahJuOdu9GQOsNgYj8+6lHGydGq3E7lo1G9/XJE
	 gQmBuX763jZMHEalpWtlu1F/YU5/PTAtX0UqMaLpXJIklXJWz6xv0uJcHcRXiMcNJgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796365302;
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
	bh=Bu5cJH5PapBCWZQJshDQXe/ZW5KIqrekT6Y8Q35jxCw=;
	b=vKlK3kxux1VWex+FGPuo4n5YCXDmIYqsk1iorOFxXZyP1hB7phDfdVGNs01XEPuEBcTx
	 WxzFJwKEZ4UcsgHiWRdYTUZW9/fdHdXa4vD7KLcLyYPSSdouM+U1tRPk/26nhkffC9/v/
	 /qwUIOu5jDWu0kVFadLPA2EN7A9SJoKAuFtjCyE+ueY1KoLaa9CcJH/Bb6h7moqp4nViF
	 +594Pss8XA1EfjY1c94XxkLebW3AIgJCpOyJh/sxflZ7VCKNal/W4WFxj//GPEd871BDO
	 UaKJKVNP/NoK8I12Grrz7tqwA8gGRHcMbIucMvorEcBjQyF2XZ1N5XVi2+l9L2v/N6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=compal.com;
	spf=pass smtp.mailfrom=compal.com;
	arc=none smtp.remote-ip=59.120.207.196
Received: from tpecef22.compal.com (exmail3.compal.com [59.120.207.196])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00333606A322;
	Fri,  4 Dec 2026 06:21:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00333606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=compal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=compal.com
X-UUID: f5a28478efaa11f1a87c2323a98e90a4-20261204
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.20,REQID:f2c6fdf2-46f1-4c79-b976-0659d9f107a9,IP:0,U
	RL:25,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:25
X-CID-META: VersionHash:291e20b,CLOUDID:17382c67-4b51-4c95-bb1b-80ac6aad9c96,B
	ulkID:nil,BulkQuantity:0,SF:81|82|83|102|110|111|836|865|888|898,TC:-5,Con
	tent:0|15|50|99,EDM:-3,IP:nil,URL:11|82|106|1,File:130,RT:0,Bulk:nil,QS:ni
	l,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:
	0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_ULN
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: f5a28478efaa11f1a87c2323a98e90a4-20261204
Received: from sdmg11.sdbg.compal.com [(10.113.168.9)] by tpecef22.compal.com
	(envelope-from <jackbb_wu@compal.com>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1393364688; Fri, 04 Dec 2026 14:21:36 +0800
X-UUID: f2ca8084efaa11f1907ca11d1ee29896-20261204
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.15,REQID:ebca9c52-0581-4234-a911-17da5398f222,IP:0,U
	RL:25,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:25
X-CID-META: VersionHash:e276073,CLOUDID:3aa7721a-ae4c-4a2b-b1c4-72e411efd0c9,B
	ulkID:nil,BulkQuantity:0,Recheck:0,SF:81|82|83|102|110|111|836|865|888|898
	,TC:-5,Content:0|15|50|99,EDM:-3,IP:nil,URL:11|82|106|1,File:130,RT:0,Bulk
	:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,
	BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_ULN
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: f2ca8084efaa11f1907ca11d1ee29896-20261204
Received: from sdbmbx12.tpe.compalcomm.com [(10.113.2.136)] by sdmg11.sdbg.compal.com
	(envelope-from <jackbb_wu@compal.com>)
	(Compal Mail Service with TLSv1.2 ECDHE-RSA-AES256-SHA 256/256)
	with ESMTP id 757925881; Fri, 04 Dec 2026 14:21:32 +0800
Received: from SDBMBX13.tpe.compalcomm.com (10.113.2.137) by
 SDBMBX12.tpe.compalcomm.com (10.113.2.136) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA) id 15.2.2562.43;
 Fri, 4 Dec 2026 14:21:22 +0800
Received: from SDBMBX13.tpe.compalcomm.com ([fe80::cc21:35af:fde7:7d28]) by
 SDBMBX13.tpe.compalcomm.com ([fe80::cc21:35af:fde7:7d28%11]) with mapi id
 15.02.2562.056; Fri, 4 Dec 2026 14:21:22 +0800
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
Subject: Re: [PATCH net-next v14 0/6] net: wwan: t9xx: Add MediaTek T9XX WWAN
 driver
Thread-Topic: [PATCH net-next v14 0/6] net: wwan: t9xx: Add MediaTek T9XX WWAN
 driver
Thread-Index: AQHdg7euPn3CyuHhlU6zwtOx6svw8A==
Date: Fri, 4 Dec 2026 06:21:22 +0000
Message-ID: <d845b634f18e40dea3e454e73b7d1438@compal.com>
References: <20261202-t9xx_driver_v1-v14-0-08ebc870ea94@compal.com>
In-Reply-To: <20261202-t9xx_driver_v1-v14-0-08ebc870ea94@compal.com>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-tm-as-product-ver: SMEX-14.0.0.3239-9.1.2019-30360.005
x-tm-as-result: No-10-0.755400-8.000000
x-tmase-matchedrid: CEwNJ/T/RZQuv++HU7VXryRFbfQbCufdN0X64jGy2dbVc/AFNTvLS6UL
	ir+3UWogEiKTmSPOUFeBp1xIMJ/Z+hl+HGk69aVusB15x1ZALMW9lzVGWamWgI1g3zDt1sv5UBU
	hyXVOSdoGhuFLY/rERHGDuy8y1qku3W6IHoa8uBASPBCwN1yGzYsAMg/4cQi8/jLdwIC9nJ1UJ6
	D79McjIj9XlKtYXlttXq4COjUSyiVpPS7HNHW7GDHWNbjrVXjuM7RaD7LrC5od/NUyeWJTWZ5M3
	dwRdO5RZqiMopeY1U5wKbJm8PBDLa3lqFG8MgYtra3VVcd6EV7qoUyAmDhSfw==
x-tm-as-user-approved-sender: No
x-tm-as-user-blocked-sender: No
x-tmase-result: 10-0.755400-8.000000
x-tmase-version: SMEX-14.0.0.3239-9.1.2019-30360.005
x-tm-snts-smtp: 84B842D111B52CA0BAE1440884C933C77738ECBD4EF5EAB00038B4FFF3CDAAD12000:8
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

SSd2ZSByZXZpZXdlZCB0aGUgQ2xhc2hpa28gcmVwb3J0Og0KDQpodHRwczovL25ldGRldi1haS5i
b3RzLmxpbnV4LmRldi9zYXNoaWtvLyMvcGF0Y2hzZXQvMjAyNjEyMDItdDl4eF9kcml2ZXJfdjEt
djE0LTAtMDhlYmM4NzBlYTk0JTQwY29tcGFsLmNvbQ0KDQphbmQgY29uZmlybWVkIDUgTWVkaXVt
IGlzc3VlcyBhcmUgbGVnaXQuDQoNClRoYW5rcy4NCg0KcHctYm90OiBjcg==
