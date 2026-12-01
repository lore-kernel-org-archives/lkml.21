Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796138280;
	b=CskqLziu5JfLczQE154oteNqnS1wPxLR0vHB7KzUjqDLWZLH1jGAaA0fc5KPjAcS7OWD
	 2FKIKoXZQpMMN6R7eXYJmn2e16x3eHaQOOy9aNofuJKP1S5nV1dMTkxkDS2VXcgnbIwRF
	 vWzAp7+xxX6fDZGPI6bA+Q3rh+WE3Q2x/vYPy29XQRBEJqdGmlH0xnhSBktVsj2Qgof1g
	 5ySAykPicF8mvfhfe2ggKU0f/K0wcd0J7uK10NE/icfHZBBdiny9tDUm5D5sQSvYGTi2L
	 ko8hEMvyzG8wgvwY13GiUH2AfIWM0xsEiFe8dRjffPTi34QeCsUSz+qqP5LrolXmvrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138280;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=FJ0LOh2HcictWyujBWo9rwJ1+Nv7jPoVnpotdkGUnsA=;
	b=otzx88Ch4b0ujfY+3cmKzJDorl1eKDW3437hYoYuDCfNmm4ViR5rGpwbeSrw+hiBU/M1
	 LdmXMOTzsVAGKpTwj0jC9ngv55+No0EbR681/J4z2tyXYlRdekkTQyf6u/0av45uXkvxA
	 KoAM22FyeqoTPmtlfSAsyXF+qXCdFNg+IvxbfWFf0GUagBN0R+FUim3ESiSmP6iX6zrAo
	 tR400KGeJK0Nn59ZvKaTszAY+4ctc/trg6umSuZIWDyk6vpXdXKDx8nUrqM28hg3+QM4m
	 L9NCMyP4wMTK/PdLp6zxXUrKV4McXm/bRgSjbwxbwzwMF5VxS7KE/cwURxPNjCZJQJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=nxkP549e;
	arc=none smtp.remote-ip=185.70.43.19
Received: from mail-4319.protonmail.ch (mail-4319.protonmail.ch [185.70.43.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B727606A320;
	Tue,  1 Dec 2026 15:18:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B727606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=nxkP549e
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1796138276; x=1796397476;
	bh=FJ0LOh2HcictWyujBWo9rwJ1+Nv7jPoVnpotdkGUnsA=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=nxkP549e27fhRYGJKNLJLQRKNDCuIUdZryndJjoNq+DtEwPw8Wbv7sFzWvgGNseEP
	 gB7+/PyPKB9UyX71YfXQ273asxWc7jcoW8rWDwBYfJF8129jAWqi1NhzHXJiRKFIsJ
	 Yg/E6ffH8Xnz4+Y0Ax5csWIB3aFTfXUM5DjMpKPlcjBG75uMJoTj/pc9ne4new+l2H
	 Q0K95jHLwojmCtM3QmKqYEKWxjiFSDtcGVCYF9tjPhDErVT1mq+zvRwPMqg+ymTBuH
	 P68XINTLssBYtnRusOoi7dngY2/2ItebfDveIQXetlUR4pN1vOVYd8yTI9Q7hKYnnM
	 DQBPAvSaPnwPA==
Date: Tue, 01 Dec 2026 15:17:53 +0000
To: Ping-Ke Shih <pkshih@realtek.com>
From: Ahmet Zeren <niko3x@proton.me>
Cc: "martin@rfdeck.de" <martin@rfdeck.de>, "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>, Luka Gejak <luka.gejak@linux.dev>, Bitterblue Smith <rtl8821cerfe2@gmail.com>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH RFT rtw-next v3 0/2] wifi: rtw88: honour rate, retries and bandwidth of injected frames
Message-ID: <LCJPoCMi1vGtMe6RVZ2q8Yx0LPEeI61iOYGX7ri_t0lvzkjnYcfv6z3vdoTFes8Iio306JO6q-GLGw9SfmjphjDt1Fxfu7TXjyzyxzIdh7Y=@proton.me>
In-Reply-To: <524b527f0ee4499a8819e0f63849eebe@realtek.com>
References: <20261130221610.Horde.eFHjZseA5_cEXfOmVYWbspd@mail.your-server.de> <qXLyqIih9VvrA-qaOl6f4MzV3V83wUjp-0OU3CmFAnCCSlS_xkyQdMikPjVKzTWF6xryglhmlvI3Sw9ifP6XECOMaK8LcQydwyin-OdiRT4=@proton.me> <524b527f0ee4499a8819e0f63849eebe@realtek.com>
Feedback-ID: 201311995:user:proton
X-Pm-Message-ID: 33f44a2854650ac41e38952c1ab6487629bd961a
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable


Hi Ping-Ke,

> I have not heard about that. How about setting retry limit to 1, not 0?

A frame without a radiotap retry count, or with NO_ACK, should be sent
once, so with a limit of 1 an unacked frame would go out twice. But as
a test it would show whether only a limit of 0 is affected. Martin, if
you have time, could you inject VHT MCS8 at 80 MHz with --retries 1 and
see whether the first attempts arrive?

> Have you seen VHT MCS8 in station mode with RA?

Martin saw it once: with RA his RTL8812AU mostly stays at VHT MCS3-7
NSS1, and in one run it reached MCS8 NSS1 and a few MCS9 NSS1 frames:
https://lore.kernel.org/r/20261130204138.Horde.8OBRqxXTtAAme6nkxkynmdM@mail=
.your-server.de/

Ahmet



Sent with Proton Mail secure email.
