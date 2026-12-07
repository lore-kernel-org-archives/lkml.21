Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.218.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796633429;
	b=nOA5/ylucV1e+RGCTWr4rry6x4OokdNbDn30U0hJS0HiO3nU0ydYQ527vsX5yoxsiYAL
	 Mug4gI2KexcAWmAjCs4mHWrGImm+Nb0+pxmowSp7ZpUbFXK0eDpUvWmACJRzPL6yd5Rjh
	 4T6QidX9UF7CLOFoYQDWfoh6dm3DuyUGpnLFpkJcpcvLZ359fZeOh179KUfOTmmJB77en
	 RmlemwSrhdt4YzBGYD/sR/f4gDVtrXaiRelHSIR49CJrHxuFvMtE5CdgCKCVZOWNUbt/E
	 WX5qfW6+dSCI6Jo3vILS0/Ezd9TBzvrQP4Zn0N0GFjy6a6ekt1Cj8ZQCrEPSL7Srnug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633429;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Rr5ilkDwn6FLNBDNPHmh41HgMa9tH7KYxdSy2w2Pa4o=;
	b=3w95To5ifdHXlmeUMNTuc1/ow2E3T31xKOrgKIWJI+DjqdtSpjj2tP0wF498oi+WqciH
	 UXsJF6KQp5nCkjNO5qjwFh1W1Ec+9QugZZbLKmYtLhPQKv+jvy84yq0NTPG4zqAtaFj91
	 lbUZ0acvzQvLUxH3eMctPquXsubSVV84cWqhpLqtnsCQfvnczXMOWJRDaGeRpd5xh0Zu9
	 8Kwx9wDEMhUxET5JFiVnExvom4MpQUtmfdAVRAByyN+cbfqEbsbk0sQDNXBaoRGqgz6P7
	 8ZahMeG4JOPmtBmMh8UQTZHdzzGngFGOw0EUFc5PtlMBtaRWuwDeRuc7f772A+oXkmA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MjxCE3qX;
	arc=fail smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF9F0606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 08:50:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF9F0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MjxCE3qX
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c527383d51eso323371566b.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 00:50:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796633427; cv=none;
        d=google.com; s=arc-20260327;
        b=e7rGCZProQMaBfMjQ2XLfp162cSRvRW0xjpY8Zgm6XtS1ak8R+SU0sGdrJJrL/owtE
         6fj3lS+e7/VCP5xuBlbI7o3+oQsS7eLwdpUyKT7aLh5PBWJnBIw4dqsjqr5pYOP9kp/e
         bsvEttZ6+uMwGdMXRZqKK8F699DJ/OTtqI6AMWhg7HkJ8fsZrOggKrLe2TcOTBVDOw8l
         7pFyzaXvzTUbRubOKYMLRSlwibAaDjpFNJlu5G00GhQYENm+nEaMRYf+vRdjijhtye3J
         Qz69byXmBOSuD/MhBBr5ZOd3FeDurPMSqZ5OAu/l6FhOetFHLX3ER3uffiCi3nB/FVg7
         Lczg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Rr5ilkDwn6FLNBDNPHmh41HgMa9tH7KYxdSy2w2Pa4o=;
        fh=ZSexjogAI5hx5GYlY1NqR78V2Ryr4i8JS9PymXAayXY=;
        b=nNoI4AX6BhBfZbdgbNSvRCREe6zkalVaMnB9hodzRFEWlgz7zSG+10WccLdYpHRd+g
         DMkZMLsJrJWt2HA9YaHH1Z8lr/whAierexJFjkC9oX8WBCr/mppD4gIQkNaShOd0Jk7N
         Dxfms2vblPFjSSovTUR8gNKQjJWKKxjO6dtDwzaCESjSBWeMzwiqzNsbf4ZRbYKYD+yq
         qLlGegAlG0BE/8gc9+jIy/AqGm80rIU31X70iXxepTTvorf9psutlj9agzWFlZhyLo8n
         IJOx+fc+y9HWi01y0yTfpr3WghU7sbCPkQT/PA7E0L2af0fT+ipcS7vB66P5nG3h+xXo
         FJnw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796633427; x=1797238227; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Rr5ilkDwn6FLNBDNPHmh41HgMa9tH7KYxdSy2w2Pa4o=;
        b=MjxCE3qXToMJeNG69+xsQgxyTF4VFUlF747rocVHEKVlth2co6hRgnivw/Mc/XOgul
         cQFaOpP1IAhferhhdv8LQ0lgO2TVstELux9FYyNjvnMVfkYsjqiKN8hczRAFCWvVBnNi
         TdMd14dq2FZ+kSfRmVb+VBGHk4vPRNIg1PaooWW/qsKqfJiVJkRBUrqzHMot2JeJb9ge
         3A7C63sBrRwQsXrJS30zcX3xkeV4PbKmHttmLuGrbM/XsRxgWOSuRuJrtfsA9Xl9a2Io
         vSm2XOttXoMz6PEmr+5u2ICvIsDIzHQQqF0MeOSnWSRieMFx0SRHCqkiHf0HIQFQCPWD
         yKXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796633427; x=1797238227;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rr5ilkDwn6FLNBDNPHmh41HgMa9tH7KYxdSy2w2Pa4o=;
        b=y3Kkv0qfZgPs4/ffrCYZhMTe/csj5e+MHkPtXOypU8FpUnLKwc7UER5xqHUpJXfWCe
         4+YWkBF8myhH83xhld1wskU/1Jt5gz9lRsO++tlHQHy4TMjonScgzk1x8StTRs0JEc+J
         5hv8DgUvre105cQcOle0q6Q4SJbToq4Ia6xeE1jtJ6wfedkgfdTO8UZO2xbj1Z8UUZAM
         1w5IzPKZAEna2dRlM4mFN9adCdEyHujCwdClJkG4MzWFX/3n0Cq7rSeZqitP11C6cCaE
         /l6AdrT6NgIzFSZjx5sDUCBdrgTaNbjgdS5CNuF2/nTUR80kgW6iEAqrMs59TQ4cSyJi
         9RpQ==
X-Forwarded-Encrypted: i=1; AL+hErG4fJcUd1pa/b1MLjVu+ObKnPv7jkbFnK45qZlPHBLFvMUQsVWwTJQDiY7koVG8Ur74/ksOkBhcTTMUEKk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/zgs0EOmc0dpEXAeK9qMcXzFwT+8mutlrMQuRzp1ih8GjmVjpb
	3r7ifpUC8bk0G1dmrFUJ0xDIvIn5D0U4P8C6Z+uPmPFXL16wJfps0mq7+yPgGt1nX+cSVBYs3hR
	Yed9qAuNeLbtOQhWAJi50ayyhS3FifDA=
X-Gm-Gg: AZFdTZcjwyVJyau8a7+G689R0pOxF1/2ZtOomOfh59W2svSf5jxTbAZQG0f8biqhdYa
	UTY43RVL87A6VbsoJ4S3h+qBRwDQY+4dJ82KJExwNvT1I/D4Lhutqa6+M+qNKmEsvDQdgyEQQSn
	6JA0J0U0mMCxB1UCFUcPy5YhbrEQJBKglWQkoypewFEB6CU5F+3shcG8Gh8HtQGuCGQmocrGYt4
	jEnnDzIgAEbXfc/72kX/Fu6FKocLC6OsW19QHS5JPeoEsa2zMS9UkxOGN+wRJOw+vF6mLmctw15
	O4BF4XieTN7GA3J6VxS+wBeZzkh6S1q8+wQP+K6+nn1n+jB6GYTeA2PtGNPWMeac32ZOY8Z9baG
	UHeJseCXZzPTv8L5IEs8nRaDvOpoKc+kIWjSQG1qGiZ14Fv8ACDM9SstwzJPFNj6VqMpqXiXkRa
	aMKJzrUaHdrgp5ytcg2VmES4g2OlUS4b7MiQjypR26Tt7JrT/gWDJb/dWapTRl/g/cxNOl9MqqC
	sw=
X-Received: by 2002:a17:907:7b94:b0:c51:369a:4263 with SMTP id
 a640c23a62f3a-c5249062439mr847425966b.10.1796633427086; Mon, 07 Dec 2026
 00:50:27 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206-axp192-v7-0-0200fc77da53@gmail.com> <20261206-axp192-v7-8-0200fc77da53@gmail.com>
 <axTnsH2GJSzR2I9C@google.com>
In-Reply-To: <axTnsH2GJSzR2I9C@google.com>
From: =?UTF-8?B?TcOhdMOpIE1vbG7DoXI=?= <r4nd3l8888@gmail.com>
Date: Mon, 7 Dec 2026 09:49:50 +0100
X-Gm-Features: Aa3M54oAQ7GdoW-zSTzUx6t9FAqrsZHYJ51udLBtsbG5ph7K33ufQIOfrdXSafE
Message-ID: <CAGj8ho2r_pW2Se-NerE9hAyrZ84NmJ3kMouow2s=bUG0ZBN-6g@mail.gmail.com>
Subject: Re: [PATCH v7 8/9] Input: axp20x-pek: Add AXP192 support
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
	=?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Sebastian Reichel <sre@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Lee Jones <lee@kernel.org>, linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org, 
	linux-input@vger.kernel.org, mfd@lists.linux.dev, 
	Aidan MacDonald <aidanmacdonald.0x0@gmail.com>, Alex Bee <knaerzche@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Yes. The AXP192 cell passes the short-press and long-press interrupts
under the existing PEK_DBR/PEK_DBF names. So the driver still requests
both and with press_events_only each of them reports a full
press/release. If you'd prefer I can give them their own names
(PEK_SHORT/PEK_LONG) in v8 to make that clearer.

(I'm switching to this address for the series from v8 on.)

Thanks,
M=C3=A1t=C3=A9

On Sun, 6 Dec 2026 at 05:44, Dmitry Torokhov <dmitry.torokhov@gmail.com> wr=
ote:
>
> On Sun, Dec 06, 2026 at 04:09:00AM +0100, Moln=C3=A1r M=C3=A1t=C3=A9 via =
B4 Relay wrote:
> > From: Moln=C3=A1r M=C3=A1t=C3=A9 <matemolnar88@gmail.com>
> >
> > The AXP192 has no rising/falling edge interrupts for the power key.
> > It only raises short-press and long-press events, after the key has
> > been released. Add an axp192-pek variant that reports each of those as
> > a complete press, so userspace sees a normal KEY_POWER press/release.
> >
> > Set the variant info before the input device is registered, as the
> > interrupt handler now uses it.
> >
> > Signed-off-by: Moln=C3=A1r M=C3=A1t=C3=A9 <matemolnar88@gmail.com>
> > ---
> >  drivers/input/misc/axp20x-pek.c | 29 +++++++++++++++++++++++++++--
> >  1 file changed, 27 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/input/misc/axp20x-pek.c b/drivers/input/misc/axp20=
x-pek.c
> > index a02cdabcf..739da57ca 100644
> > --- a/drivers/input/misc/axp20x-pek.c
> > +++ b/drivers/input/misc/axp20x-pek.c
> > @@ -35,6 +35,11 @@ struct axp20x_info {
> >       unsigned int startup_mask;
> >       const struct axp20x_time *shutdown_time;
> >       unsigned int shutdown_mask;
> > +     /*
> > +      * The PMIC only reports short and long presses after the button =
is
> > +      * released, not the edges, so each event is a complete press.
> > +      */
> > +     bool press_events_only;
>
> Does it still register 2 interrupts?
>
> Thanks.
>
> --
> Dmitry
