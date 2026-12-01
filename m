Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116557;
	b=4ZEXDaVPDl0ecDXDU15M9tAzuGvmmOE+osuxnOEnqMykj9fQ3zQYqTJankUBXfHAo0ge
	 pM8sJzvahj8oax4ZBEeYqILK6tEfAYEBec4z/x+AbabsSyKMl2RKbqEqDrwFCtfCxNmXV
	 +g+hGEiakRYxNgnpw7c1PNzfTBzi+fI7S+vy+OXrN7pDc5NRMPdebwFsKE1y+lHmt2Wmo
	 J65n7TJZhUqqL8hECR+EKEMYFsKtnv4MlsUgKO8bOsD3l2uoOov9LYX6Twsfi0lhxm0Sl
	 0+GVvx+KSXb+w0Gcr5sdeIRLa1rC+sN82lcPxJzaaKNVHRz8NZCjdzsragQdzsS1I5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116557;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=u96rP7TMad82cxqHGBeZQMzpe2EKpAXhAnAR3HmKVBQ=;
	b=ns6NU42gTdw+n69B8ooIzHGmQ6smLEpHKkUmN1k+hlKcFGiydcaBWNJFRAN/xRtQKZT5
	 BOcgD1oFo8DTZ6ic1QmPc+Dwt27qMKpw47IrScW4XBj9YdwD0C/e0hderTDQRX9LZvS1X
	 FhaIWu3x9ooZeO8fPl8KQnjjLweEhNXrOt5CeFV7rgmulvLyeywRHRo/RqcZ2vECd8Xyu
	 oEKIJwKkYuIZigWF9YJM5A1CHFsEVpEAylKdk9byP5kX3IHFrUKzIyxsi1DosQ5xMsKPh
	 vdd5dhzc9BLaIi6L8Fz7y6LgPw2KQCC28IZR1WFrRqRSNgwMq0KxDkplE8e/DZeEapQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=g5NgI7uP;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D63BC606A320;
	Tue,  1 Dec 2026 09:15:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D63BC606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=g5NgI7uP
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B19FTSD04134176, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796116529; bh=u96rP7TMad82cxqHGBeZQMzpe2EKpAXhAnAR3HmKVBQ=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=g5NgI7uPQY/LL5gmgpxtwmM2WqJeHaleOPoceqzV60nDU3hpYG2TIxS/izFnbMl7n
	 aH7z2Hiv5J4hWfzaVNdk32NSzElgHAPbkvb2fok/QG/FEI4WvUB6zDgW60cQmlJc/l
	 l64XNoWZRwdukXx4lGOWUXYRzT4xBocAQum9HXwG6ZIOl65zOMlFqhreK347RvaBfg
	 SZXyCthKQLLSiyvLzHSPGDy3yJLAPqG6iFXt5MAxXlaDfscJQ5Vw/4qB0vAZoGQL0v
	 LiQTJOFCyW00ewzlvK5glpczkl8MvaW7cXshIsKxk/1r9ziyIvuxuYZ4IhNLwBd4ja
	 UCw5LHWN61FYQ==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B19FTSD04134176
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 1 Dec 2026 17:15:29 +0800
Received: from RTKEXHMBS01.realtek.com.tw (172.21.6.40) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 1 Dec 2026 17:15:29 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS01.realtek.com.tw (172.21.6.40) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 1 Dec 2026 17:15:29 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Tue, 1 Dec 2026 17:15:29 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: =?utf-8?B?R2VvcmcgTcO8bGxlcg==?= <georgmueller@gmx.net>,
	"mehmet.fide@gmail.com" <mehmet.fide@gmail.com>, "Jes.Sorensen@gmail.com"
	<Jes.Sorensen@gmail.com>
CC: "rtl8821cerfe2@gmail.com" <rtl8821cerfe2@gmail.com>, "hi@shreyan.sh"
	<hi@shreyan.sh>, "mehmet.fide@screeningeagle.com"
	<mehmet.fide@screeningeagle.com>, "linux-wireless@vger.kernel.org"
	<linux-wireless@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: RE: [RFC PATCH v4 2/5] wifi: rtl8xxxu: handle rate control per mac_id
 for 8188e
Thread-Topic: [RFC PATCH v4 2/5] wifi: rtl8xxxu: handle rate control per
 mac_id for 8188e
Thread-Index: AQHdfZUH8TOaUC/e7UmOy1U38pAL+LdH7Urw
Date: Tue, 1 Dec 2026 09:15:29 +0000
Message-ID: <f5fd26714d214ba2a5f32dd4b8178c8a@realtek.com>
References: <20261126054350.2893087-1-mehmet.fide@gmail.com>
 <20261126105742.1086282-3-georgmueller@gmx.net>
In-Reply-To: <20261126105742.1086282-3-georgmueller@gmx.net>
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

R2VvcmcgTcO8bGxlciA8Z2VvcmdtdWVsbGVyQGdteC5uZXQ+IHdyb3RlOg0KDQpbLi4uXQ0KDQo+
IGRpZmYgLS1naXQgYS9kcml2ZXJzL25ldC93aXJlbGVzcy9yZWFsdGVrL3J0bDh4eHh1L3J0bDh4
eHh1LmgNCj4gYi9kcml2ZXJzL25ldC93aXJlbGVzcy9yZWFsdGVrL3J0bDh4eHh1L3J0bDh4eHh1
LmgNCj4gaW5kZXggZGViYWFhZDIxN2UwLi42ZDNiNjVlZTljYzUgMTAwNjQ0DQo+IC0tLSBhL2Ry
aXZlcnMvbmV0L3dpcmVsZXNzL3JlYWx0ZWsvcnRsOHh4eHUvcnRsOHh4eHUuaA0KPiArKysgYi9k
cml2ZXJzL25ldC93aXJlbGVzcy9yZWFsdGVrL3J0bDh4eHh1L3J0bDh4eHh1LmgNCj4gQEAgLTc2
LDYgKzc2LDcgQEANCj4gICNkZWZpbmUgUlRMX0ZXX1BBR0VfU0laRSAgICAgICAgICAgICAgIDQw
OTYNCj4gICNkZWZpbmUgUlRMOFhYWFVfRklSTVdBUkVfUE9MTF9NQVggICAgIDEwMDANCj4gDQo+
ICsjZGVmaW5lIFJUTDgxODhFX01BWF9NQUNfSURfTlVNICAgICAgICAgICAgICAgIDE2DQo+ICAj
ZGVmaW5lIFJUTDg3MjNBX0NIQU5ORUxfR1JPVVBTICAgICAgICAgICAgICAgIDMNCj4gICNkZWZp
bmUgUlRMODcyM0FfTUFYX1JGX1BBVEhTICAgICAgICAgIDINCj4gICNkZWZpbmUgUlRMODcyM0Jf
Q0hBTk5FTF9HUk9VUFMgICAgICAgICAgICAgICAgNg0KPiBAQCAtMTkyMSw3ICsxOTIyLDcgQEAg
c3RydWN0IHJ0bDh4eHh1X3ByaXYgew0KPiAgICAgICAgIHN0cnVjdCBydGw4eHh4dV9idGNvZXgg
YnRfY29leDsNCj4gICAgICAgICBzdHJ1Y3QgcnRsOHh4eHVfcmFfcmVwb3J0IHJhX3JlcG9ydDsN
Cj4gICAgICAgICBzdHJ1Y3QgcnRsOHh4eHVfY2ZvX3RyYWNraW5nIGNmb190cmFja2luZzsNCj4g
LSAgICAgICBzdHJ1Y3QgcnRsOHh4eHVfcmFfaW5mbyByYV9pbmZvOyAvKiA4MTg4ZSBzcGVjaWZp
YyAqLw0KPiArICAgICAgIHN0cnVjdCBydGw4eHh4dV9yYV9pbmZvICpyYV9pbmZvOyAvKiA4MTg4
ZSBzcGVjaWZpYyAqLw0KDQpDYW4gd2UgbW92ZSByYV9pbmZvIGludG8gc3RydWN0IHJ0bDh4eHh1
X3N0YV9pbmZvPw0KDQo+ICAgICAgICAgdTggZHluYW1pY190eF9ycHRfdGltaW5nX2NvdW50ZXI7
IC8qIDgxODhlIHNwZWNpZmljICovDQo+IA0KPiAgICAgICAgIGJvb2wgbGVkX3JlZ2lzdGVyZWQ7
DQo+IC0tDQo+IDIuNTYuMQ0KDQo=
