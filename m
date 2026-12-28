Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798447577;
	b=qBXqxq4ERlmYTOHiySASWv/vASLE08DODT0SZHegMWLPILKafsyaCCEqHlP5EhmwSqWS
	 JQkkgvjUDUNBluiF1f0/dV3q7dVyVEA3D96TZTblKkCF3r53ZWzdzENB3ICZjPed5yfyC
	 AuZi+UysViE2ACm5TfSlb1CFH4E8JSIcI2fLieM8r+igadCqa8gpKidJL+YL36pMycsyN
	 G9OPvk3169orGpWcTuxgqk03/QkEeYZ0+80bAad+a/ftHei5U3fcl3oCXmUEZ/02HjRLk
	 pStdbLPnrOScyUOqAwBjS0R6IlS9XVXHIf8MnalXB8OOPo+jE1ERud7oMbOjUXS4PNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798447577;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=QVJV2YycY9owtEWw5kNu/IvhpLtBdQoWx+f0ZeQ7jaE=;
	b=uFCGgUDUlR+H85ysnEsS+nhYecV+lJH/hQoGQ7aoyxSrgKezWP4fcOHkIwsG66nRZ4wM
	 KRDhhLXBBSxt6jTpMJi+Fi7FVtaYozG8QgJoAA21kkajbgYqQChX0BSkAOuTZ0Apo++Yc
	 dqJ7WY7fCe6SE3/5N4kfjHz5bCcBTyMAJa5xurTYhcMBwlp5e8m2jRxkGbDDcsw+MCW/k
	 wUgmkidJFCmZlvXfHUO4U0TbGWolu7HPYe2F0HCdO/pEQ3e/r6oBfbqnz+AdyGZuoEdi2
	 BowxfPp7HU0+37jdkDmvrcjOcSn0bxQSaYic+oa1lsPfTuGbNkN2iivA2GgwpwzkOhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=qDO+6piv;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B71CF606A68A;
	Mon, 28 Dec 2026 08:46:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B71CF606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=qDO+6piv
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BS8k6jU52295863, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798447566; bh=QVJV2YycY9owtEWw5kNu/IvhpLtBdQoWx+f0ZeQ7jaE=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=qDO+6pivpLnKFogF6rZKi2LoWydvcjq5aHS8WtH6y6QYlcdUrpaF0c3CMbrzKaZyH
	 UPx7T93db2/fwUTF6Nh11qSVxojIXJJl0duemJrYy7SJYFU7TYIgm5jxv4qXRsyZRx
	 XkI6ytw1XCcMn6KilV7WBDT4RtcDbslWwR7AZI8+VFHOb2mj8ErEXIZqph0CPUi4+t
	 SqFiNdgGEIz9LPOAVjtf8uypgAvt57jd2dfdbJa3QTQo0KXH7AHgoFnMqTnjVVW4+W
	 wUXm49N1PWAGMBjj5gi/Dhd5/laO4dNZboEuTtmAT2GwQjPxlZGwi01rGmtwEqv3oY
	 LTnWdAzo1ZrtQ==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BS8k6jU52295863
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 28 Dec 2026 16:46:06 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 16:46:06 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Mon, 28 Dec 2026 16:46:06 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Alan Almeida <alan241093@gmail.com>, Jes Sorensen <Jes.Sorensen@gmail.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, Martin Kaistra
	<martin.kaistra@linutronix.de>, =?iso-8859-2?Q?Krzysztof_Soko=B3owski?=
	<krzysiek.sokolowski@gmail.com>, Mehmet Fide <mehmet.fide@gmail.com>
Subject: RE: [PATCH rtw-next v2] wifi: rtl8xxxu: keep the group key slot when
 another key is removed
Thread-Topic: [PATCH rtw-next v2] wifi: rtl8xxxu: keep the group key slot when
 another key is removed
Thread-Index: AQHdlqVVjKPk5FhYv0mhZqyiSqlehLdyIheA
Date: Mon, 28 Dec 2026 08:46:06 +0000
Message-ID: <7eff0008fad24ed1a7ded02c95771aba@realtek.com>
References: <20261228082714.5882-1-alan241093@gmail.com>
In-Reply-To: <20261228082714.5882-1-alan241093@gmail.com>
Accept-Language: en-US, zh-TW
Content-Language: zh-TW
Content-Type: text/plain; charset="iso-8859-2"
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

Alan Almeida <alan241093@gmail.com> wrote:
> Tested on RTL8188EUS (TL-WN722N v2/v3) with the pending AP mode series [1=
]
> and group key fix [2] applied. A station joins, leaves and joins again,
> then the AP sends 40 broadcast frames: 0 of 40 are received before this
> change, 40 of 40 after it.
>=20
> [1] https://lore.kernel.org/linux-wireless/20261215125548.2635981-1-mehme=
t.fide@gmail.com/
> [2] https://lore.kernel.org/linux-wireless/20261220-rtw-next-v2-1-cd1e045=
06a1b@gmail.com/

This is the dependency. (A record to myself).


