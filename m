Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796171530;
	b=Ikrt8jX1KGcuO7jkmmlAOaY8gag1gBT7ZH1LCHubQdIcuegIOK3eAtsSZjcLlKrQTyR1
	 2eSI8so4PdzDD7WFQoIyJnnmhyiyVrEFVbzC6RiX9gyvLy+sdjrXTTj9S3v2RXj6T/TfM
	 gX2UOrWMFfDkmHMF1U9xmGtqq6LH1oMnPuUUKvn3j5l7CWSCOdXEG4/dgUnOOg2Z1gT2D
	 vaQxBDiIusvTXHoABi6F+IDQjDmgMVwkJYMB2aAdkoi7kNjWQbntZHKADfGtBWY7dhkB0
	 C+EiDT9YGiiY1G/yaflCuajNiSvdaX1NSYG3pbipVY2lC8eLxa/iNjZkfF0LQJh3Wvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796171530;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=uIbYk5vgWDND0ktG3IQjJrTDJNlEGP4gYn64nhIsIOE=;
	b=fA8Jnest2zR/+bHWsfw1JVYZOayQ5+bWvR80xjAGESA5iDLg4uZTo5KHcg0Hl4OIcrXp
	 9tSo+KHYNWjCf01szvsrpMsNY/O97grIVzQUig5YD2DR1BIYodoi+ouzbtc/2W8oNuf+C
	 y6yqaQx2KBw6QqgUdy0/MgWWuevK360iNzCtrkoiC3y1QPKbWdB0DvUn4Xk6DFhFTO+Dh
	 i3VQSegPahSqVW57LuWPdUDlelw/P/qtpZ+XFSbfDoAJGyihDxQdu9dO2G8u+aSYXQGC7
	 fR7QdinKwnBDY2YGZuFuSstNY9Xmf65+X+9gWwlKw8xRv44MCErE52VYngUxBLi1TiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=rGEaXhN2;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2054E606A33D;
	Wed,  2 Dec 2026 00:32:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2054E606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=rGEaXhN2
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B20W0Al8505021, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796171520; bh=uIbYk5vgWDND0ktG3IQjJrTDJNlEGP4gYn64nhIsIOE=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=rGEaXhN2RkMyT8NL/LMYjOsaUgpj5CzMD6z4rUsbMgSZyjfHT67X8LbmRKWL4iyXn
	 CaAAgnqmZfjLeS5O4Phi3ySM4jmsp9P7Yfu5gqkkOTutl0aqON3mNpSX+e624Is+Jb
	 DPduLlh6+lJ/xKxO4SVcGKmY2noXXSf8c4ejcRv1czPWrJgVo7Lco3tmLNPJZNVBGR
	 qXrnAuTdIz7eP2fBHQwLHtA8AjqpddX3l0VaokrWpiTtK8Z9KSQ+z02hJcxhMWpEUt
	 HwBoYmS9uRr/EbNKbAKx8rVTcVrusNrAIQFg5gtK5gb/v9VJbf1heUb3rSK0CHLmPJ
	 Z8f0faz4PwAbg==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B20W0Al8505021
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 2 Dec 2026 08:32:00 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 2 Dec 2026 08:32:00 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Wed, 2 Dec 2026 08:32:00 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: =?utf-8?B?6qeBU3dhcG5pbCBTaGluZGXqp4I=?= <shindeswapnil028@gmail.com>
CC: "kvalo@kernel.org" <kvalo@kernel.org>, "linux-wireless@vger.kernel.org"
	<linux-wireless@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: RE: [PATCH v2] wifi: rtw88: pci: Enter IPS before PCI_D3hot on
 shutdown
Thread-Topic: [PATCH v2] wifi: rtw88: pci: Enter IPS before PCI_D3hot on
 shutdown
Thread-Index: AQHdfkqiMSKqgMfCjEihl7+O2EnjArdHViYAgAAfj4CAAXR5kA==
Date: Wed, 2 Dec 2026 00:32:00 +0000
Message-ID: <bc00453adf884bd8b07e95d20d3c8aa1@realtek.com>
References: <20261127004822.8536-1-shindeswapnil028@gmail.com>
 <20261127083729.7030-1-shindeswapnil028@gmail.com>
 <785613e4-0412-4292-83d9-87f8ecd12579@RTKEXHMBS06.realtek.com.tw>
 <CAJEWX79QX5VPS5pwg7dc52F03fr+u_R-AuE5M8p3S=eW1G2fBQ@mail.gmail.com>
In-Reply-To: <CAJEWX79QX5VPS5pwg7dc52F03fr+u_R-AuE5M8p3S=eW1G2fBQ@mail.gmail.com>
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

6qeBU3dhcG5pbCBTaGluZGXqp4IgPHNoaW5kZXN3YXBuaWwwMjhAZ21haWwuY29tPiB3cm90ZToN
Cg0KPiBJIGxlYXZlIGl0IGNvbXBsZXRlbHkgdXAgdG8geW91ciBqdWRnbWVudCB3aGV0aGVyIDI4
ZjQyNmY0ZWY5NCBpcyBzdGlsbA0KPiB3b3J0aCBrZWVwaW5nIGluIHJ0dy1uZXh0IGZvciBnZW5l
cmFsIHJ0dzg4IFBDSSBzaHV0ZG93biBjbGVhbmxpbmVzcyBvcg0KPiBiZXR0ZXIgZHJvcHBlZCBz
byBydHc4OCBzdGF5cyB1bnRvdWNoZWQgb24gUlRMODcyM0RFLg0KDQpUaGFua3MgZm9yIHRoZSBu
b3RlLiANCg0KRHJvcHBlZC4NCg0KRm9yY2UgdXBkYXRlIHJ0dy1uZXh0LCBhbmQgYWRkIHRhZyBy
dHctbmV4dC0yMDI2LTEyLTAyLWRyb3Atc2h1dGRvd24taXBzDQphcyBhIGJhY2t1cC4NCg0KUGlu
Zy1LZQ0KDQo=
