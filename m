Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798732648;
	b=U5lEfSI3Zu8wNJRVQBC3WtotpAQwhXkrkSeTu06DaLToW+ws+FE6Rkg8Z+m8+H0Kj8IK
	 JtDazGuKfhyMqJayk9D+ukwD3f+7N4gPdTTm7Pz/NGud1r9BZ+44rSlOYZToGeQhN78zw
	 xAZEGD3YbUTB8GZhS9LxAFggsgx3THV0xmuvdUEbn6/HD5hquN4bshqUgHK9Of7Jo9Je5
	 2l+K9P+DG0PQLKrwwGf6CYmQ7+Oiq+a6MepscTFnNYO5/djcGI0/jAPXw68BlmjzG87UM
	 lN/d+2LZ8ZrFj4nbD4bDTsspoFXooryLzBEahBV5Qh2XnosJVZCdNB90OkTAo4CrqiQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798732648;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=LeysaYUwwv/kvR86OF2G7U/AWxrB9W37xkCI2DE4dgg=;
	b=lSSsxnfLIT6CI9zwT+Qm7Oy0Y7s8IdptOG3si4TpqHKOm8kfynNoNjvT5qETdaj6OJU7
	 D3mt7mj84M+mU39j17pb2T1UFINjxkhoRj0pztsJltMBkA32tEvrSuRiDeDhqpSoZyMCW
	 /nAb3ofOwna+Fggemzvq0zi0f8GnaezOY6jWLd+WjHFx3oYRR2zday38N6hyFKqk4eV4r
	 T8OOAj7nDFQ6Gr/cNM+nq++Z7mN+db+b+WShQPwS/WrlXIvS8WDGheqEGXXH3SjLntmdx
	 KmYHH4yqAKIhJrvX/PQsr4ol8pRAPWzKBTfryyPNSnrvgSudwP2qP/xK0mi7xIZk3Fg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sartura.hr;
	spf=pass smtp.mailfrom=sartura.hr;
	dkim=pass header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=aZTPEuy+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A208D606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 15:57:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A208D606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sartura.hr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sartura.hr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=aZTPEuy+
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso8698709a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 07:57:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798732646; cv=none;
        d=google.com; s=arc-20260327;
        b=eq9kgLBHsrqF4tzb8TjsruxqXNGN296QTwWr/4/zU6vyMyMaF3C0AszyxgHFTzory2
         9unrSl6hFY+SwEFstlF1VhA1Cwr4PPbEQu/p97eN5fnWh9uHpYZvlWdiKcl5hThm+Llu
         XyrpTP3r77f4b9Nv25lxB57crkmy/RKgzrrRVNyfUmbg3LmU/Htl77PYVLBcuokSqsrX
         ahUfjyAV755AWgpnNZGUd1/NKH41heryyM//jRWO2x6yF1uSUQM/SoZ0nT3P96IlnM53
         Jb5BkiKozNDyOlapO7bQQAQrjUmmnQFw+8TnykQuIPkLIBc+/a1UmZkMSgbAFSCbK5ir
         hNOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LeysaYUwwv/kvR86OF2G7U/AWxrB9W37xkCI2DE4dgg=;
        fh=QopDizWMhjUwYuqnglJVjNyKfcfY8FGBLqURIEHVCEQ=;
        b=laXVrgHJWTFw1Utya7QpmFjwxBXzOeZvOEslUn5RiHJ++KMrJht97DX55GeuTIs9R2
         RnccdKdVScGv1XvsCSsdyi6eKaJp6d1ClHT0Ul1V97grnZx00hgyvjbtxj7sbic6yoK4
         kkjv9gIInByQ804yIE02M3P4x2U7rLXAmI2pX3+RjtzaqSzfbejKvKNgm2tyWBU7I9Sy
         gcTxL2UpPgwnybi6h40Xvdg34Yi1oV6H7Jv2S/o6uTmK/LqnrIyXv4K3BS293nX9bl9a
         Cu1mf6648XQtManSXKIxzypAHvd8ooYKSaAWu42eqCrtIhFNOOf2vcYA7IOdOEhKM4S1
         2/GQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sartura.hr; s=sartura; t=1798732646; x=1799337446; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LeysaYUwwv/kvR86OF2G7U/AWxrB9W37xkCI2DE4dgg=;
        b=aZTPEuy+s5E2wyNDo+6h1MKQQ1JxX1pfnVFi0fWOeAUgfJfEQls6l+xEGiW2CLL7VY
         wtPocBoijWDmr8aXHJ3aw41teuCBU0dlZvSj5k/p6xUVEOdGh5FcH0TfcKJKYEmT+SjB
         wc60dAoKOyMwUylfjBSCn6/1v9PXm/xll5KH6W3Mw5NKDrUHiFMFGJrXE/2ZuZxh1tgE
         bMIZetmh8yEdbdi8JU2d2WwZ3j2P7CafQ1uQOCRnxavdXKoyKc2HnKBviUWntdAkZbvv
         GUgft+NSGz3ZGt6KhWPkyIFTDGS4vk6G1KFu3Q0P+9LCaEPSl7S3hutNjr9En8YocyDN
         e2uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798732646; x=1799337446;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LeysaYUwwv/kvR86OF2G7U/AWxrB9W37xkCI2DE4dgg=;
        b=NSAzOEdF4I4xNK6WZe8jmbBInIWtZmW24A3qYaPk2xJZMiaRFyrQExWj6w4SnBbz3X
         TktXCsnl+XxlRht7AuogdyAjkeiyMcOO2lm9CZcCJHBzVs4cXpwM3ChQZQ4lB2m9CirV
         qiJxxfxhKB0uo6gLlTS7U08ZTlZikUzXEODpIpwzlLQOgA76x4zYorLv54PeTDBOv4y6
         9gnsxFc8r1QjnCJVJVMrevaFQpF3wtrnryp4/XcWoOzGocFVAqXroZ+HkezVPkqohyQy
         wvvnFu9TWs+tB0pUXaPDCN6E1m+thsU7oHS+CRZUMtS71D8Xw/EQB1zgRof6vxoKRO4u
         YsaA==
X-Forwarded-Encrypted: i=1; AL+hErHLfI0mvTpEyqXFeQGJlbets7cXTdgYqhwTw3PVhJev/diJj0NryWGL3BqPbkfJc3Ah0qLgG33awErnUII=@vger.kernel.org
X-Gm-Message-State: AB4q+uGAY8Rvzl0PPQAflD0vhUhJ3VEjyNpcxaxJKeccw3QIg9dME5aM
	m6SXgZmwU+HYPFV6t6JSBeRxyso2u9HdFVlMoe9ELej1JQMnwjosnL2r+uR6/YYRmKmFxxEi1YC
	mZaGQM6Pl1W7D+CoXNy0QYMWbke1p/PU9jFulp0qhu3KoRBvVwzRljhw=
X-Gm-Gg: AZFdTZcW0UN0WXKA/tsncYZ5xiXw6PcXcfVx/quihEvf3f7Sjvqu5d7pIqR6j8Kr6IC
	/KLtvp9MfXio/xXFwAfamaEGp2Dc9psU3KXJ6g9cFtVaugS52zolyDKDhiUBcXd9J/6Ezs1v28H
	f4sMVMtO0LcliJXtDSRleJM5QOW6i+HVHgVN5GpM84KYZxtlyxfZt5P3ZsOfak5+z1F79iVW4l2
	/wUiSmG4I+MHy0AV3dB9xhnaZ3d0rxOGHx+meLWb4Rqj+8F01TtbCVgQ+HUHZq5N4/9nfmrdYsT
	eV15s/Q8nDxM8WvpkypiTAcbtBuev6aBEbQ3SV1rR8unVTY9sM2YnHMrx1N+Aw3d8pQA9Opk1xw
	fIwHK+v1aY6Q3ObCFANsRSDiZPde1BnJ9EhV6DkUOQSSkJt713PXhAe90xyLzx38h+dkYQXIDFi
	FpvqANcT93Vmi0eh7cV6z2zNXSF2S6GHZOOk/VwyKM/HQcFrV2lHGGrYTQnMcmuiwGVu/GXvUOP
	ZrGXLexurBo+4TM0Vp6PpFX
X-Received: by 2002:a05:6402:1d48:b0:6d0:4530:eab with SMTP id
 4fb4d7f45d1cf-6d2ff8cdb83mr15020522a12.32.1798732645946; Thu, 31 Dec 2026
 07:57:25 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223183920.421213-1-aubin.constans@microchip.com>
In-Reply-To: <20261223183920.421213-1-aubin.constans@microchip.com>
From: Robert Marko <robert.marko@sartura.hr>
Date: Thu, 31 Dec 2026 16:57:14 +0100
X-Gm-Features: Aa3M54pXkGdagbHNKUxOclMLwcFXYl6q6gQeUnHMwjOUWQodeBkBvbX2OVG4AR0
Message-ID: <CA+HBbNHGfjV4LG9_Xox6_crcnX5U1jWiAygGXdbmAxCZ4RNurg@mail.gmail.com>
Subject: Re: [PATCH v3 0/1] mmc: sdhci-of-at91: disable selectively clocks on
 pm runtime
To: Aubin Constans <aubin.constans@microchip.com>
Cc: Adrian Hunter <adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>, 
	Claudiu Beznea <claudiu.beznea@tuxon.dev>, Eugen Hristev <ehristev@kernel.org>, 
	Romain Sioen <romain.sioen@microchip.com>, Nicolas Ferre <nicolas.ferre@microchip.com>, 
	Ludovic Desroches <ludovic.desroches@microchip.com>, 
	Alexandre Belloni <alexandre.belloni@bootlin.com>, Ryan Wanner <ryan.wanner@microchip.com>, 
	linux-mmc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 7:40=E2=80=AFPM Aubin Constans
<aubin.constans@microchip.com> wrote:
>
> Hi Robert,
> Per Adrian' suggestion [1], please take this patch in your series aimed a=
t
> supporting the Microchip LAN969x SoC [2].

Hi Aubin,
Thanks, I will include it my v3 series, will send out today as its ready.

Regards,
Robert
>
> This patch makes the run-time clock disabling scenario conditional for
> SDMMC hosts in newer Microchip SoCs, notably SAMA7G54, SAMA7D65 and
> LAN969x.
>
> [1] https://lore.kernel.org/r/8701b079-9195-43fb-95f6-a7604b290cd2@intel.=
com
> [2] https://lore.kernel.org/r/20260907132617.1198548-1-robert.marko@sartu=
ra.hr
>
> ---
> Changes in v3:
> - Edit the commit msg, referring to the "GCLK cannot be stopped" silicon
>   erratum.
> - Link to v2: https://lore.kernel.org/r/20261014202619.715573-1-aubin.con=
stans@microchip.com
>
> Changes in v2:
> - Edit the commit msg to say the patch prepares SAMA7G54/SAMA7D65/LAN969x
>   SoC support w/o immediate change.
>   Also, move and summarize Romain's own commit msg close to its sign-off.
> - Restore Claudiu's author and sign-off email to the microchip.com addres=
s
>   he had upon writing the patch.
> - Link to v1: https://lore.kernel.org/r/20260918153414.909333-1-aubin.con=
stans@microchip.com
>
> Claudiu Beznea (1):
>   mmc: sdhci-of-at91: disable selectively clocks on pm runtime
>
>  drivers/mmc/host/sdhci-of-at91.c | 48 ++++++++++++++++++++++----------
>  1 file changed, 33 insertions(+), 15 deletions(-)
>
> --
> 2.43.0
>


--=20
Robert Marko
Staff Embedded Linux Engineer
Sartura d.d.
Lendavska ulica 16a
10000 Zagreb, Croatia
Email: robert.marko@sartura.hr
Web: www.sartura.hr
