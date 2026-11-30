Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796010154;
	b=s7KW/MMOTOStIC0L5Fpf3DWjwu0nq4Aro1RR3MRx/1MqNbz1Ja1nkmwuLDGOIRNL37Qo
	 frt1r2TjkE+8iDWNT6Ll7vQsQsgppjCv4IcyWcRv/Eu6KswIQNHu0hSG6OCLuXu3RBIQr
	 EWf4sKVoiHkXBqjmJ1KnnZLUVUICAD04gGuSMUdFh3aWDo0JWXv5k9hRfAdAN/TsPsx7y
	 IOG6L0EL8DddnPfc6bYLMg1VxOjDzh4/LPKqgBNDRW454uC+cNwfElE35dHIr3jlXT+zr
	 ecyzfvg8NS6CxCEsh3o45O4amZPlnOdwfXFOl+AtiAazTZvJng/ikPthnQmqAc9TTEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796010154;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=67R/aWu45ozvYMMK2Kv6NphFKQB5MN5+X3BIAClMuCo=;
	b=Y4yl3hbyrIfERaDEUQUM1tOAFs3JtjVttIiIxLiC3RtOrFTec49PDHCjvlqUfdUxaXq1
	 EYdQQW5lezH8YaW4S7zdZCCvY7+XKxdymrtsfqtaLLmTu3uiuqCo4CIzUnl0PU6tsE5pJ
	 d0P8EUMVGwYYyvbL21C71OL0djKPwa8/lN3QmgErySrQt2+tP3wTDyn4+BJstVOSc1G3T
	 Af/cWBorbf8r7pzgHGR6Pj5XAJg2HhPHYSM37e99Cxra/rCDwzCqvdoOTrd7WzsNAALLq
	 j03Gk+zZeYNFuOgRWeAerc7YkjVgvpu0UcZp5N0Aev0eycoVvxWpW6u/iRJBG46sWRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=cxszbCJe;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1052C606A31C;
	Mon, 30 Nov 2026 03:42:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1052C606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=cxszbCJe
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6AU3fbgsF3027358, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796010097; bh=67R/aWu45ozvYMMK2Kv6NphFKQB5MN5+X3BIAClMuCo=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=cxszbCJewjvZYOQ+6ejmIWucxEXB/9nVUpJo84KdhV3dOVXnpPW6sWoBTxhN6Id0O
	 T/KHf5eD9rIhFYYIaSDxV609arwjVh3dW7Lxw+LplvKPwDwuorckIenOJ7ZpWsR8WX
	 TSkbtOCyYu6IqTYpHc1FKzBPmtLnjZOhc4fZcIKwiOLzdjtXtBvbaGwYovloQoM6vo
	 ZLvM47BSd6PQvC6uyawMF2uIcF0r+ENjyMEnty7ryLrbZiFYjjdgZhlqTQb0SQQL8n
	 rHSmqnlxaP4EJj66/mwJ8fGnJVo6nozd1fxi79AHAg7epqF7SKBD5LgXfdUQQeycFh
	 4iib8VPkNCDNA==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6AU3fbgsF3027358
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 30 Nov 2026 11:41:37 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 30 Nov 2026 11:41:37 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Mon, 30 Nov 2026 11:41:37 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Ahmet Zeren <niko3x@proton.me>, "martin@rfdeck.de" <martin@rfdeck.de>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>, "Luka
 Gejak" <luka.gejak@linux.dev>, Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH RFT rtw-next v2 0/2] wifi: rtw88: honour rate, retries and
 bandwidth of injected frames
Thread-Topic: [PATCH RFT rtw-next v2 0/2] wifi: rtw88: honour rate, retries
 and bandwidth of injected frames
Thread-Index: AQHdfk25B6ewGEvUEUSxnJ2Up3ARJbdBgr2AgAA8iACABDo/MA==
Date: Mon, 30 Nov 2026 03:41:37 +0000
Message-ID: <b1f7af4bef0c44d2b272a9c311d0f68c@realtek.com>
References: <20261127161943.Horde.JkGhYA0aQ3kFZkRWztLNi5H@mail.your-server.de>
 <semDCz-DacL4vKeB_8iKu6ZwI8pQDusEK2fvgerTJWRkQ1MAxvs0nX-lSJviX_LDplBuBKniLMaMy9FtGH2_EkckFD-LR2YY6pPSPwrTCk0=@proton.me>
In-Reply-To: <semDCz-DacL4vKeB_8iKu6ZwI8pQDusEK2fvgerTJWRkQ1MAxvs0nX-lSJviX_LDplBuBKniLMaMy9FtGH2_EkckFD-LR2YY6pPSPwrTCk0=@proton.me>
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

QWhtZXQgWmVyZW4gPG5pa28zeEBwcm90b24ubWU+IHdyb3RlOg0KPiBQaW5nLUtlLCBkbyB5b3Ug
a25vdyB3aGF0IHRoZSB0d28gQ0NYIHN0YXR1cyBiaXRzICgweDQwIGFuZCAweDgwKSBtZWFuDQo+
IG9uIHJ0dzg4PyBJJ2QgbGlrZSB0byBuYW1lIHRoZSB2YWx1ZSBwcm9wZXJseSBpbnN0ZWFkIG9m
IHVzaW5nIDB4ODAuDQoNClR3byB2ZXJzaW9uczoNCg0KI2RlZmluZSBHRVRfQ0NYX1JFUE9SVF9T
RVFOVU1fVjAoYzJoX3BheWxvYWQpCShjMmhfcGF5bG9hZFs2XSAmIDB4ZmMpDQojZGVmaW5lIEdF
VF9DQ1hfUkVQT1JUX1NUQVRVU19WMChjMmhfcGF5bG9hZCkJKGMyaF9wYXlsb2FkWzBdICYgMHhj
MCkNCg0KYml0WzZdIGlzIGxpZmUgdGltZSBvdmVyDQpiaXRbN10gaXMgcmV0cnkgb3Zlcg0KDQpT
bywgYml0WzZdID09IDAgJiYgYml0WzddID09IDAsIGlzIGFja2VkLg0KDQojZGVmaW5lIEdFVF9D
Q1hfUkVQT1JUX1NFUU5VTV9WMShjMmhfcGF5bG9hZCkJKGMyaF9wYXlsb2FkWzhdICYgMHhmYykN
CiNkZWZpbmUgR0VUX0NDWF9SRVBPUlRfU1RBVFVTX1YxKGMyaF9wYXlsb2FkKQkoYzJoX3BheWxv
YWRbOV0gJiAweGMwKQ0KDQowOiBUWCBPSw0KMTogcmV0cnkgZHJvcCANCjI6IGxpZmUgdGltZSBk
cm9wDQozOiBtYWMgZHJvcCANCih0aGUgc2FtZSBhcyBydHc4OSkNCg0KUGluZy1LZQ0KDQo=
