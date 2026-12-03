Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796282838;
	b=l8AU08Ez7HzKlaevB8YzqdonGsuSMPCI/tdNIpdcFiaUrnxIFbnqz6dpWFPW1XQQjhjG
	 Dj2Px1b8OmLAsaIEAOd1kRTjwQHOstt68lB2Anpezf/b1ZSNM6uBH7fY+rLbpkOCItoAB
	 q6vxo/Fmpy340yzuQn8MbZE6S5pg5irVV0SL/+h02ulKs3MFh5T1381ljcAHczwtfnP2z
	 TxrAtOXff5tXJVBOwfGPtbVPzK2vBI7MeLwoi5skxBELWWF+2IeAyTlSTPgrJ9QqDjLgS
	 nhxUfWYERmf/QoXFq+0N0QreodD/JzeoZgFTc2XUN8Yx5zvHgfpwLDSsZDLMtF8euAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796282838;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=KcTT+wcFXv26stukHNRJ4CYqqOGtPToFmJL2HGHjRGw=;
	b=XOmp4dPBXZLgyI3AqU9Wafy69hnbr5zbfs3PLMaYQtvEdP9fRVqIjGvjicTQ9a2X9uLi
	 Yl2dwcdFBzn3OKClbADuRscP7j4bbfC/dN4KUKhNij/42uRFopaiMfV1na3AjedS0uIXu
	 KA8D+WxLxLWfnDq9t7e3L5cLIcVYsLwcaB9F0wpGBNLGCCTTDaQpv3L5fiWtnfoh61Dht
	 K87z7qc4hftmUI8XnTsbhgr+2J1NE+R5+oXGowC5lKpL5V+9+29VMzhlCk05cGwj8c81y
	 D9HBlanldpeutFJBc6Bqp2uRGx177biDHfzDrpSU3MWGjEpcf0FJQgYdCB8jcfcTKkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=p1F1UgEm;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DD72606A322;
	Thu,  3 Dec 2026 07:27:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DD72606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=p1F1UgEm
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B37QAEn81738459, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796282770; bh=KcTT+wcFXv26stukHNRJ4CYqqOGtPToFmJL2HGHjRGw=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=p1F1UgEmBcivelrC7tcAMiqpQGcYLe+ToKTUOVzGlUZPXrO60pkAoewidEyK6WE3l
	 jtf4+cGNXAQbLSEeCSrQhymS7IeDqjIEZhh/7zwRiIWIRYdzvKVIEnka5V/EG/ncSi
	 uaA3gPR3nMwMy1KuO1TX6/4nsW6renbpivfFi4q8J+J0xJ4rm7yFIPLL+AzFUNHQwA
	 OIm69xE5t1Vre92Vt2nTqVtm2NjGEB4fc7IUpHPAuUzLG1KoP8C1eWfFSWX0aTYr6w
	 SUYptQYl23rkgyRRQARRp7dJoQGkHz+5jO2SeBM8l+S1fe8Cdzom7N/BbC3ZG8ZTSK
	 krERTKTSAABbQ==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B37QAEn81738459
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 3 Dec 2026 15:26:10 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 3 Dec 2026 15:26:10 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Thu, 3 Dec 2026 15:26:10 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: "martin@rfdeck.de" <martin@rfdeck.de>
CC: Luka Gejak <luka.gejak@linux.dev>, Ahmet Zeren <niko3x@proton.me>,
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	"Bitterblue Smith" <rtl8821cerfe2@gmail.com>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: RE: [PATCH RFT rtw-next v3 2/2] wifi: rtw88: honour the retry count
 and NO_ACK of injected frames
Thread-Topic: [PATCH RFT rtw-next v3 2/2] wifi: rtw88: honour the retry count
 and NO_ACK of injected frames
Thread-Index: AQHdgQpyp+vNrmSlLU+aI2zc0McbPLdHKv6AgACZb4CAAAs4AIAANQmAgAAcxYCAARrBAIAAW3qAgAAXVACAANq+IP//2qqAgACIQsA=
Date: Thu, 3 Dec 2026 07:26:10 +0000
Message-ID: <26b6ed40f2b24efa83cfb1c000e68d50@realtek.com>
References: <20261130-b4-rtw88-inject-v3-0-d79a5bd7f7b5@proton.me>
 <20261130-b4-rtw88-inject-v3-2-d79a5bd7f7b5@proton.me>
 <179610495596.388673.17226481768635307690.rtw88-v3-reply-2@linux.dev>
 <d7YfQC1QaUx2bBXEMuyjSm5n_nXLotvsVgnM3lEOntwQX5NWu3ud6RuyfWXkNkCwl1c8d0Pf0KLSAhoi4hOEI5EK5viJT2-D6fjEV_CGh20=@proton.me>
 <179614018754.510251.407796548731926771.rtw88-v3-patch-2-ccx@linux.dev>
 <20261201200157.Horde.pys6lNB6v7JanBQ-2MHPLkc@mail.your-server.de>
 <-RKOZlishhO6gG57mhaFLSgPTjmn_0O7YttBfVOiUO97-bH5BXEztFwPYHGXXhJsSEMaPomUhd00yt_5eO2IRgkd0ama4DWb5dNo8DiW2oc=@proton.me>
 <179621860550.102138.11851901145907170904.rtw88-v3-monitor-followup@linux.dev>
 <20261202200421.Horde.qgST9rORkW577-FQM0YuRZU@mail.your-server.de>
 <20261202212750.Horde.Y9AXbHEnXePXJuB4_DIASOE@mail.your-server.de>
 <52345f86b4e14594af9ff37d11c748da@realtek.com>
 <20261203081707.Horde.kpomd6gVJ8wKf4Kicv7dsLk@mail.your-server.de>
In-Reply-To: <20261203081707.Horde.kpomd6gVJ8wKf4Kicv7dsLk@mail.your-server.de>
Accept-Language: en-US, zh-TW
Content-Language: zh-TW
Content-Type: text/plain; charset="utf-8"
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

DQptYXJ0aW5AcmZkZWNrLmRlIDxtYXJ0aW5AcmZkZWNrLmRlPiB3cm90ZToNCj4gU28gdGhlcmUg
YXJlIHRocmVlIHdvcmtpbmcgb3B0aW9uczogcnR3X3NldF9jaGFubmVsKCkgaW4NCj4gcnR3X29w
c19zdGFydCgpLCB0aGUgcnR3ODktc3R5bGUgY2hlY2sgaW4gcnR3X29wc19jb25maWcoKSwgb3Ig
dGhlDQo+IG1hYzgwMjExIGNoYW5nZS4gV2hpY2ggb25lIHdvdWxkIHlvdSBwcmVmZXI/IElmIGl0
IGlzIG9uZSBvZiB0aGUgcnR3ODgNCj4gb25lcywgSSBjYW4gc2VuZCBhIHByb3BlciBwYXRjaC4N
Cg0KSSBwcmVmZXIgdGhlIG9wdGlvbiBzaW1pbGFyIHRvIHJ0dzg5LiBJdCdkIGJlIGVhc2llciB0
byBtZSB0byBtYWludGFpbg0KdGhlc2UgZHJpdmVycy4gDQoNClBpbmctS2UNCg0K
