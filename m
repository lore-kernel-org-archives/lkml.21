Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798505659;
	b=z+McjNSwUBjldx2xMoRMc0JI8H1m4bx+qgEhlkc3jxSfABtgkcp42bnIsiDjjoG0FjmV
	 6UQcfSZidKro8Y6QhvcqKkON3XXuFsvdpmzvrv4/5Cw8LQbFLXtZGd2WBiJV4MqgefGgK
	 17/+tRt8AM1XpcP0yaUl9dq/3ecGKa68LprjlLvj4bhJyIFZNzQxbup8xK/Dx7HLykhUD
	 /y7eiXv7jT6krnzo0EjS9YNap+es08nRFYlb3YPDCg+gy5KwMg411pgVELY22yrVDSJNB
	 AhjjO9bUgl5U2ih115yquqTw9LqtVVNi0q7s6LlH4Klust8aLNPf67AGo95RdgiQjTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798505659;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=5f7ix1DJl02+VmwXG7FZXrwgzCLCZDQDeLWKKqvrNbQ=;
	b=nlLfkrtJI6rPMSaLLKb4iqTucupZCzfj2WGnMJZCu/oDfwGXzLiu7h7zeC50OuXd+4Jx
	 RqInvUZgdtK8QDo0rp1DWGU5OV9tkz4dDI6Jd6UdRyHF/080a4Gh4eEFCGnGwBa5rwnGK
	 R8HYD4s3Yzk/ryj+cuPVI6tE/nAXTQya9sf5BNleFJ8mwRc7GIgHalDlLJ9D7h80zEPRS
	 AS2cG3OjO7FFMsrOAbFfefw+VJQ1CxQ4kfGtgnRk7+yup48ll/+fIL8FJiqv8i+CPTQv9
	 11BRmlwQzYi/xPJeIIMc0PdlGO+0Jx1H94Fz3QpQb/F2VqXQuOOkc3bojVzHnKdt75Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=CpXrgvLL;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2126C606A31F;
	Tue, 29 Dec 2026 00:54:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2126C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=CpXrgvLL
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BT0s62a92851150, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798505647; bh=5f7ix1DJl02+VmwXG7FZXrwgzCLCZDQDeLWKKqvrNbQ=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=CpXrgvLLrX4Cxhmi7iQRMNo/Y/AQHIQAZ+2rvY/BMR8lJkh4idLScWEDMg6NUumqX
	 twbFXClAcu8OprK5lRqbTWkBuJmW+URgN96BKNId2fuXhGPoJUbPK+KhR3UBKYxsc3
	 MYDXf8u69w9AyuW7ZFN2am3l5dHsNEDIore/tNQk4EPTkwoZ70iekDKaveNNJBy4lE
	 zZQVUDS9SUIytpWYYaHMPWqD1Wn3QaE/EUPi9S1Ldw2hJxzGzCXokm2SPbEtFWqSvO
	 9lmJIbObztBaxwwKEEeLM6c5c7b6iQtYLUjkjIgh6S51mtZFyQdLgP3zQLqVdWU4u+
	 8Js9GT51aO8wQ==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BT0s62a92851150
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 29 Dec 2026 08:54:07 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 08:54:07 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Tue, 29 Dec 2026 08:54:07 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Alan Almeida <alan241093@gmail.com>, Jes Sorensen <Jes.Sorensen@gmail.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, Martin Kaistra
	<martin.kaistra@linutronix.de>, Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	=?iso-8859-2?Q?Krzysztof_Soko=B3owski?= <krzysiek.sokolowski@gmail.com>,
	Mehmet Fide <mehmet.fide@gmail.com>
Subject: RE: [PATCH rtw-next v2] wifi: rtl8xxxu: advance the DTIM count and
 buffer group frames on 8188e
Thread-Topic: [PATCH rtw-next v2] wifi: rtl8xxxu: advance the DTIM count and
 buffer group frames on 8188e
Thread-Index: AQHdlqtTJPc2j2yjv0qM7RtlDF6Y9LdzMCnQ
Date: Tue, 29 Dec 2026 00:54:07 +0000
Message-ID: <347e270cda534efc89142836fd98c666@realtek.com>
References: <20261228091023.69796-1-alan241093@gmail.com>
In-Reply-To: <20261228091023.69796-1-alan241093@gmail.com>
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
> In AP mode the driver uploads a beacon once and the chip repeats it. The
> DTIM count in it never changes, the multicast bit of the TIM is never set=
,
> and group addressed frames are sent right away. Stations in power save
> sleep through most of them, ARP requests included.
>=20
> rtw88 lets the hardware count (REG_DTIM_COUNTER_ROOT, 0x5a8), but the
> 8188e does not have that counter: 0x5a8 always reads back 0. What it does
> have is a high queue that holds frames until the next beacon, whatever th=
e
> DTIM count of that beacon is.
>=20
> So do it like mt76x02u: get a new beacon from mac80211 for every beacon
> interval, halfway between two beacons according to the TSF, and let
> mac80211 buffer the group addressed frames
> (IEEE80211_HW_HOST_BROADCAST_PS_BUFFERING). Once a DTIM beacon has been
> uploaded, put the buffered frames in the high queue, and the chip sends
> them right after it.
>=20
> Limit how much is queued per DTIM to what fits in the 12 ms ATIM window.
> The frames go out at 1 Mbps, and about 10 frames with 60 bytes of payload
> or a single one with 1400 bytes were seen per beacon. The rest waits in
> mac80211, so it cannot fill the TX buffer of the chip.
>=20
> This is only enabled for the 8188e, the other chips are not tested.
>=20
> Signed-off-by: Alan Almeida <alan241093@gmail.com>

Reviewed-by: Ping-Ke Shih <pkshih@realtek.com>

> ---
> This applies on top of the AP mode series for the 8188e [1], which is not
> merged yet.
>=20
> [1] https://lore.kernel.org/linux-wireless/20261215125548.2635981-1-mehme=
t.fide@gmail.com/

I'll review this soon (also a record to myself during committing).

Ping-Ke


