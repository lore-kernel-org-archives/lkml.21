Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797266814;
	b=whVMpEP5A35MaRmD3EpVoL1cPEzIUYU+/8o1adQmZ6WB+QQR7rpQNcoHtB9YQUTgvCNE
	 4ht6kyGgUH9HGmIj70ZzOgOXqtSFXepE6NiTFXXT93MLWQLzWpZ/Kf2y57YllMckNdbTR
	 8YlH4cLVZKeQhu8r8usZ6s1nY79qckLzOXw4G3mQxEHWIoQGRD1srJBC/FlzvyQgTvCdr
	 JEx+Bd9ASzkpOXMe1L47XjltTW2VexuTUPYgrkp+eFPSEnxYHfCkM5s4Vwf/S4C0nbgYh
	 eWcbbNseovHxt0X2h+WY0D/EfTLBMTZYbX44UIVOZc4iL1rHb3+2I80d3SJZaTOj4Hw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266814;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=PzbWajRDk3cD6F4ff9Pqjd2kp5xrxDqCgMYrwBQxpeE=;
	b=THSHWVB/HccX6JSQFNKYUfjeDpJS/2Ckg3jW8KLd9n3QixaIlVF6fXMxpntsENyxOdDS
	 ptqL9/5tpVR8R0QBob9kk9eaTv6D/yRv3TpKw/Me2EyxWDamBbdu/ExSI/RY2gKjK5G9l
	 DZGrxmZD8cZ0w/GDiLESmwsFvQtdd+7/Tt1thDdr/bvXG+rkd7yzYl92ydA0sLmkDUW7I
	 QYdtGlEa4bRcZtJ6xf1KoipGf3D+Hapea6ojDS2TxfVW9a+Y6+jjAOPi8OOw4QqAS6Hnn
	 WOvmbDfwITNNdgy3IC4ncya/j6JZ0kSDVYVDRsTsjmdTF+bmIG0lBJmO846pV4KD8kw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YDpvsCkv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1DAF606A695
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:46:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1DAF606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YDpvsCkv
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b6fc6923f7so35453537b3.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:46:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797266813; cv=none;
        d=google.com; s=arc-20260327;
        b=HmymlS8ZW9t9WDNAU8tYSC5K78/Vo3WH2wZVToKxds7AswTJp8P/V4LDjVWZjjWVZp
         erV4rP9S6vj61YG7ErbyeRik8azKHUadhA6d05PhgrzF6OSJkV2QPVqq2CQU+upaw1+L
         8Kd+uRidp8DJjxqoMLxHJAdqcyt8E0n6h5nDoI42zBEJ1neHvBOyChSMRp2GaKHwM6Z/
         vsf8iafIcq3PKVXmPNipvkT1UR9ahqgidQbIpSuV+HayXInC/TygFiotG0orkSuV+0IT
         XOXov2yQvewVov2lm7T+WxsEBrAQ1ljjH6PVvLT9Qy3OJnL5Un+Ub676NCFf6fiaqrTg
         Q56A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=PzbWajRDk3cD6F4ff9Pqjd2kp5xrxDqCgMYrwBQxpeE=;
        fh=LZ/EoKNsx4t9ATRdMbf/K11PYudseXY5ebRdWJs3O/I=;
        b=acpyos6XYflU2PU/3I6iCFHEUcZ+D/L4fLnJ756hM39OzW+RpDVbPIyicOBjNyGx/d
         deyBHUoJ6qSGN7BmQgNR/34fIWUr2iP6eUCn2DwKbadm4AfQFKM5rHnpivGrRSCHf855
         oRhsE8u3lczualgPd+wEAdb8re1ORbaTkL6WLLSVzjuE5AJ9TqZA4qWdJDskjuxxzMll
         zlAcXzJDk7gQBJyDJAIhX7rycFRNnqxPUXCWWtNgwgCFVmyDNLT5O1OMTrGNS2fw/y2n
         ndpdgJlT1yS5/zvOE5MuV63D/5g8ff+4sAtSPzln+2Gs8vTS0M887esP1bn8arI5i9+j
         CMxw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797266813; x=1797871613; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PzbWajRDk3cD6F4ff9Pqjd2kp5xrxDqCgMYrwBQxpeE=;
        b=YDpvsCkvlZyHT7ytbfdN6reEfF22r0RPmREFzELTomciU9Cw9cKXWSOG/ndJpp7fze
         4t0OETyrvXhvURU4NKrfERW7W6/3hLnJjNZtM5FGBe64tgT1mKAAi3pJGDym9sHxKkym
         LFkbAv/SiHUoI+43CIw8V7uVtaG8r4SljjE5A299pMg3jz1HiiCTSamDRjg2MXyHUsVV
         RTfR6TLm8xK22kH8K69/CnX0ejdSJOU+hItR58gPq2z6X3KT0Lg8e520ffu1QeUNipEN
         61Pynglf6w146vyobHBkAz6GIRkcsBNZKF6yloYHq230pcpYqQeOFSl50qFqgS3aXPL4
         fBQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797266813; x=1797871613;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PzbWajRDk3cD6F4ff9Pqjd2kp5xrxDqCgMYrwBQxpeE=;
        b=eMUu61CeUzW61DOCh5NgWfjb7BnjZIBfW5FeMIx2mqNAQBWEqKzKh0OsR6hwZ0xeY2
         FJgNmsD6Wg9Nem6Ke+K7e5L38Gn0ow8STm3lyc5CjjYCPfiNOwDd7+Ey/RSlg54gmHX/
         9uzQKzrT3EIJVQPZvxdXIA89uWB3hTPk8Fp2cpIiD4ejMefQkQixzA8PGxLHP1ca/+tO
         5eyEDJBy054Z5HLLDEO4NTELe/wy3zlkEf9D2ShJjzthB3dqHeNIDKr3sI+4Qs46Wh7s
         Zrvtv2O/Td5S1JqYppKbyj2COmbJIJCZ57mqhDLQej7+wuWc3EvcvgYpd4k4apz8ZhrV
         /oYg==
X-Forwarded-Encrypted: i=1; AL+hErH3CST6B6MCV5qG0SWL/UO76sSkEHwRuqDnvlOOCFCeytl+dWR8oKhY6PK/TIZxnbDeLr4rfXKo3oM7t+c=@vger.kernel.org
X-Gm-Message-State: AB4q+uHH/FgAWHFieVJ8dWu3keoM0Fymi0EToysJYS2Ciq0oxDH4KXNe
	WAuV4/Kbf7yRrHkWDT6VLody7FVi54npFVAXvFIVclACf/B1Fjk+pOMALOQ1i+QrZ1ybkh+48gL
	PesLQ0Tc20Qp4U9vXoslWu0BRygXCGzI=
X-Gm-Gg: AZFdTZdETYpeQMSe4+wzw8ri1HnJfKsKe4BndUZmruwnXPVzaod61Am1ROAlfke1iof
	9S+MBFyrCTHKxmqiLiAsxYje551DpY+PZDKSczC5WrM/ota/XBDWtrjPBoOeyaIRXm4f1TSGFKB
	baixoBPEKkEU/VM8qQ+Cxgd0yFTV/l4pO9+xfnSYdSxwrNLrnTDQmPCXhVcbQvyssiy83FtG8vE
	yXxKGKlyuYm8ZuOswLmTcNVCHYEIOSLnDud52Ib5xLX/7HYOWrGGuf6bU5Zzxsv/VqvFq6zeczj
	eVYaPjARcvUBUz1HgvgOmkediDReQHah6+X6fyxufaHcap0AhdAkmlarFS1oxyi73AkJWTaV7D1
	eetJGBi40BWYKMUi8GxLMeizta8R4JT4t3C6eazw8vFM8woMPYOa6PCEdKWUwyn4EdwPZhRDvF1
	ZTzfuk73CFG9RupkY7JVO87lP8RxTnHb4SfFsmcDCDaUj9G2Ono7oH/VE0ABOFhd4zEUjIhRNbP
	jbPL4qEPLbyRhGbAEwn9bLFAa5tlXmprsS12z/XzJLLdsV7pbFnW0JC0IWLhg==
X-Received: by 2002:a05:690e:12cf:b0:680:490a:47b with SMTP id
 956f58d0204a3-68064381918mr3734813d50.15.1797266812718; Mon, 14 Dec 2026
 08:46:52 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213-b4-bma530-v1-0-4fc743693cef@gmail.com>
 <ax_NXTnmzUnV3o9g@ashevche-desk.local> <6fdcda10-eb60-40be-9859-ced11c465597@gmail.com>
In-Reply-To: <6fdcda10-eb60-40be-9859-ced11c465597@gmail.com>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Mon, 14 Dec 2026 18:46:16 +0200
X-Gm-Features: Aa3M54oA_xXyPSYvjRE99LGzyokmklPYAGEB2jkowyYsuWNcFvgDhnoRRijEZWk
Message-ID: <CAHp75VdaCCy2AVqs7PZAbYSSEBOR-83_ikCJqM-HHCrDjSPzmg@mail.gmail.com>
Subject: Re: [PATCH 0/2] iio: accel: Add Bosch BMA530 and BMA580 support
To: Haipeng Lin <jimmie.lin@gmail.com>
Cc: Andy Shevchenko <andriy.shevchenko@intel.com>, Jonathan Cameron <jic23@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-iio@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 6:32=E2=80=AFPM Haipeng Lin <jimmie.lin@gmail.com> =
wrote:
> On 12/14/26 6:05 AM, Andy Shevchenko wrote:
> > On Sun, Dec 13, 2026 at 10:13:27PM -0500, Haipeng Lin via B4 Relay wrot=
e:
> >> Add a devicetree binding and an I2C IIO driver for Bosch BMA530/BMA580
> >> accelerometer. The driver currently supports acceleration, temperature=
,
> >> a mount matrix, and selectable range and output data rate via direct
> >> reads.
> >
> > Why a brand new driver?
>
> I considered implementing BMA5 in one of the other existing drivers but
> none of them seemed a good fit. BMA400 samples are 12-bit and the data
> and configuration registers differ (BMA5 samples are 16-bit).
> BMA5 also suspends through a separate command register.
>
> BMA088's accelerometer is closest but the data, configuration, and
> power registers are also at different addresses (0x12, 0x40, 0x7c/0x7d).
>
> Folding BMA5 into one of the existing drivers would need separate read,
> configuration, and power paths, which wouldn't share much with the
> existing code. If you had a different driver in mind that we could fold
> BMA5 support into, I am happy to explore the option.

Keep this summary in the cover letter in the new versions of the series.

--=20
With Best Regards,
Andy Shevchenko
