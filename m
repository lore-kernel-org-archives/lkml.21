Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798507558;
	b=O3htNpomHrvhPGZtaPA9NsKw60sVWA6aDvBe4MjlJtS+IKconnh2L3kYl1U2FBI5frj8
	 N7oRfB/MXSg7bEyhOtO4mBhONiavNHTUTYr/WflBlIfPxaTlVBOkhYQz8JvcCINWWYZr9
	 TxhWVYLbqCQuA5KMMi1K4Ns8lniKSP+F6yGPJ3Zf+iUWy3Jz9ZFd5NORqP+lq0K+J36GB
	 3w+l9LlNQtp+clH23+a6p/8TYIzyUyPf7NjXM9Ebmlid5+GPxBzyipIidYH+YK7hK7bJy
	 xyz7dMBz9O+ieVkVNkZtpXgeGLqrAivXAq7a7DmFvlV/+D4GWM+FbnPP7HWu7DtwwPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798507558;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=2Lgv2fMV/+Lg1zkYJiVnatCyiwaKqX82XZVPHpuX5ys=;
	b=au8LOlVvL/AhNzIb+spz4iR4OQe9W6fKykyMz+kwVvR8HpPBSQllxhLBEvSwH5ViEk41
	 gt37dEQgGa9X7YapBcjXie6M4HSD2kxBdKjGOd16Ay30Ir2T646d+jLpMsPaJdCoaZrZF
	 2IFMzmP5+2e2cALpVASYZlLlmPsPU9IBe7DaXRyDzmhed61Et5uKDH4kyyppbm3o7A6mY
	 d6Cj4lcmnKPhEjNhhLfxEgjo8H4DFjK9RxPfCXgPfzGW81b2eIqkFjepewQwtjrny0Gws
	 cKH9Pn2VkcLJe9Z0QFWEfT4mJagWeMyZnShUq4nuJm+ZG4XWDpdOOKUXbdSf/aKlHBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=LLY7tmtH;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D379D606A330;
	Tue, 29 Dec 2026 01:25:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D379D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=LLY7tmtH
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BT1PkJvA2867017, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798507546; bh=2Lgv2fMV/+Lg1zkYJiVnatCyiwaKqX82XZVPHpuX5ys=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=LLY7tmtHckHpo4butB150+hjuDMKYVUscS6p3CfpOBxP88OEXWmu1WteIK6Jwme9b
	 boEW/By4fud75iwx7vrPUDt3OzqtXXipYhtVuZK0A3w5jher7QYbWv10aVO1orGCub
	 yB6wL6JTLPv5gn5ocsr26jCnoVApsMZ8MxZM8ZVqMrW3aFbxYHDRlM8RvJgQs+lOXB
	 noKeeQc8TSJ9zd29S56xAOjldkQ6ZxTeyCiNJCurwF2pOWTG3sue0MsnpS+pkVjD76
	 kqifaEy/IPFx4dhbdlp0zbhCvVJlzxhDraL+s5AnPPFLkJrh0U35FNAhnckavcJ0HU
	 FxfhkQkqE/zrA==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BT1PkJvA2867017
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 29 Dec 2026 09:25:46 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 09:25:47 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS05.realtek.com.tw (10.21.1.55) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 09:25:47 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Tue, 29 Dec 2026 09:25:47 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Igor Akhmetshin <i.t.akhmetshin@gmail.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH v2 rtw-next] wifi: rtlwifi: rtl8192ee: read the frequency
 offset as a signed value
Thread-Topic: [PATCH v2 rtw-next] wifi: rtlwifi: rtl8192ee: read the frequency
 offset as a signed value
Thread-Index: AQHdlsJTTnHvVOZtbk20DQTQi9QcLLdzOVkg
Date: Tue, 29 Dec 2026 01:25:47 +0000
Message-ID: <aaffe32031db4d22b2c32b4b4a27323d@realtek.com>
References: <20261228115517.667-1-i.t.akhmetshin@gmail.com>
In-Reply-To: <20261228115517.667-1-i.t.akhmetshin@gmail.com>
Accept-Language: en-US, zh-TW
Content-Language: zh-TW
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Igor Akhmetshin <i.t.akhmetshin@gmail.com> wrote:
> The PHY status reports the carrier frequency offset of each path as a
> signed byte, but path_cfotail[] is declared as u8. A small negative offse=
t
> therefore turns into a large positive one: -3 (about -7 kHz) is read as 2=
53
> (about +617 kHz).
>=20
> rtl92ee_dm_dynamic_atc_switch() trusts this value in station mode and mov=
es
> the crystal trim to its maximum, away from the frequency of the AP.
>=20
> Declare path_cfotail[] as s8, as rtl8723be does. Change rtl8188ee too to
> keep the drivers consistent; it does not read the field.
>=20
> Found by reading the code.
>=20
> Fixes: b1a3bfc97cd9 ("rtlwifi: rtl8192ee: Move driver from staging to the=
 regular tree")
> Signed-off-by: Igor Akhmetshin <i.t.akhmetshin@gmail.com>

Acked-by: Ping-Ke Shih <pkshih@realtek.com>

