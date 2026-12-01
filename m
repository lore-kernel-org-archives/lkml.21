Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796092769;
	b=ClfdMoNNMMbGVBUcVIaXEvnBr5CnBr+F9SInqgJvuIIZBnZ/oBr4/YUm/fmgLTzLfQzH
	 BanZfs7vGKWw9Zj/pO3YE3/L9vgJh38xRmkczCC3376z22PEOlah/H+4uJQKxzni4xQGf
	 7F7iN981MKi6I74NLM/DCZAZz6R5wHGXb8sVFxaU6tY5/hpAjwWw7FayJY5tsOCq4q16w
	 Qry6gv3j96t5dJcEBENL8daPqXVy3dz5j96FhvSUii4acbWQzA3TwkAeKExNkmn5Zri0n
	 921RU+6pTjRqp37scJxpvBmJ4U6P4VHD1BqBs1Ve2Ld6NqA7SP4NDXp+TuZhjwUJXAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796092769;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=LridaSsmb8GmdqIz8diWa/neajlldrBQa+nZ3MjmS/4=;
	b=QgEP2Fdepw3WqSHHwNZ9UANx1yHsCbgFM382Jm7AveAZAfVgjQU4to5xlsRSRdGAxmr9
	 M6c/CT78Sd8vB9sfnxm1Cp42BRuKY5ytmGQWSe4u61J2NXvsxP1oyoCHxgB1x6SUl0x7W
	 v7VcL7R59chzUKDei4P15nMYaxI5kg3Ak424P/yH4BE87GVGf81O5Q9y384px9bSZi+cb
	 dux54aid7fcpbBJndQooxkiRnu4KwTNIulvQgAK6jBNmfw6ymZZmADfcX91MpN8ozgTIZ
	 PoehJLg6yqnpkJ1YIs13E8pj79Tx5xUiq7cg6z94iwGcSqhF9dFPNZq2pZlR8tXIh3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=QnVmVPT6;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E8A8606A31A;
	Tue,  1 Dec 2026 02:39:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E8A8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=QnVmVPT6
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B12cmu473874625, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796092728; bh=LridaSsmb8GmdqIz8diWa/neajlldrBQa+nZ3MjmS/4=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=QnVmVPT6RcVWE0ceBYElxKVKkhzH7UnvRZsW7Y586gYGdN0F8fJYYfkmKQt/yCW1E
	 vltTFJhXkQfM9NTtCdXlwnYj/RCC7nQZZ/HRWpN1AMx5di1QQMPV6o1RLlo0zIAvga
	 PTtC9XN6hrc1PwR7kA7fuiasgxU9p45PH/IY5DY/mu/AMpBZN8t9PNUtiOgWWRdtgH
	 pbx8lDarYGtXvjt/8SaBSGL6y8VsscpJhD2RHNYuiQvlAHemcXKL0SvT64JHmcHyvc
	 Z/YKr00GyBXti3L9KLHwDncYHhm6EqAHQSMSWgrSf3djjKIvMAAYqn2qoFlLSXTnfq
	 1zIDE1TdrF6Yg==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B12cmu473874625
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 1 Dec 2026 10:38:48 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 1 Dec 2026 10:38:35 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Tue, 1 Dec 2026 10:38:35 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: "martin@rfdeck.de" <martin@rfdeck.de>
CC: Ahmet Zeren <niko3x@proton.me>, "linux-wireless@vger.kernel.org"
	<linux-wireless@vger.kernel.org>, Luka Gejak <luka.gejak@linux.dev>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: RE: [PATCH RFT rtw-next v2 0/2] wifi: rtw88: honour rate, retries and
 bandwidth of injected frames
Thread-Topic: [PATCH RFT rtw-next v2 0/2] wifi: rtw88: honour rate, retries
 and bandwidth of injected frames
Thread-Index: AQHdfk25B6ewGEvUEUSxnJ2Up3ARJbdBgr2AgAA8iACAAZrspoACnCBAgACMmACAAPo3sA==
Date: Tue, 1 Dec 2026 02:38:34 +0000
Message-ID: <562f9a42d21e4b7e87556aa48c993f2d@realtek.com>
References: <20261127161943.Horde.JkGhYA0aQ3kFZkRWztLNi5H@mail.your-server.de>
 <semDCz-DacL4vKeB_8iKu6ZwI8pQDusEK2fvgerTJWRkQ1MAxvs0nX-lSJviX_LDplBuBKniLMaMy9FtGH2_EkckFD-LR2YY6pPSPwrTCk0=@proton.me>
 <20261128113304.Horde.AlVGhIssVk0T26G9XwXTpD-@mail.your-server.de>
 <VlXplLX5apZBM3LPGxqkM1o7u2AvhUYD8YHGKQVhZo2aZhE5oLqDDEAP1nheF3fmtNHE3TCLvFSMhnFddrGV7PBF2z9h_kXHMHxX0BlLyBA=@proton.me>
 <ad2dab1f2ce44ffcabf9d5e831d47d73@realtek.com>
 <20261130204138.Horde.8OBRqxXTtAAme6nkxkynmdM@mail.your-server.de>
In-Reply-To: <20261130204138.Horde.8OBRqxXTtAAme6nkxkynmdM@mail.your-server.de>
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

bWFydGluQHJmZGVjay5kZSA8bWFydGluQHJmZGVjay5kZT4gd3JvdGU6DQo+IFBpbmctS2UgU2hp
aCA8cGtzaGloQHJlYWx0ZWsuY29tPiB3cm90ZToNCj4gPiBJIHRoaW5rIHNvLiBEb24ndCB0aGVz
ZSB3b3JrPw0KPiA+DQo+ID4gICAgICAgREVTQ19SQVRFVkhUMVNTX01DUzggICAgPSAweDM0LA0K
PiA+ICAgICAgIERFU0NfUkFURVZIVDFTU19NQ1M5ICAgID0gMHgzNSwNCj4gPg0KPiA+ICAgICAg
IERFU0NfUkFURVZIVDJTU19NQ1M4ICAgID0gMHgzZSwNCj4gPiAgICAgICBERVNDX1JBVEVWSFQy
U1NfTUNTOSAgICA9IDB4M2YsDQo+ID4NCj4gPiBCeSB0aGUgd2F5LCB5b3UgY2FuIHRyeSAnZml4
X3JhdGUnIGVudHJ5IGluIGRlYnVnZnMgdG8gY2hlY2sgaWYgaXQgd29ya3MuDQo+IA0KPiBUaGFu
a3MuIEkgdHJpZWQgZml4X3JhdGUgb24gdGhlIFJUTDg4MTJBVSAocnR3ODhfODgxMmF1LCBmaXJt
d2FyZQ0KPiA1Mi4xNC4wLCBVYnVudHUgNy4wLjAtNDMpIGFzIGEgc3RhdGlvbiBvbiBhIFZIVDgw
IEFQIG9uIGNoYW5uZWwgMzYsDQo+IFRDUCB1cGxvYWQsIHdpdGggYW4gUlRMODgxNEFVIHNuaWZm
ZXIgYW5kIHRoZSBBUCdzIHJ4IGJpdHJhdGU6DQoNClR3byBxdWVzdGlvbnM6DQoNCkhvdyBhYm91
dCB0cnlpbmcgb3Bwb3NpdGUgd2F5LCBSVEw4ODE0QVUgYXMgaW5qZWN0aW9uPw0KDQpDYW4gUlRM
ODgxMkFVIGluIHN0YXRpb24gbW9kZSBUWC9SWCAyU1MgcmF0ZT8NCg0KUGluZy1LZQ0KDQo=
