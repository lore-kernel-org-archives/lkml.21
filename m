Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796041507;
	b=BI1zK9DY73C1II+rhZP86OJuWI1a8WFmFeLOsqw97egulVvfF2aWezyffD1DWl/bLDrP
	 R6Rh4/UzlFFlZgPEK1CbEc7pFakfvExI1+uZIsRzah6KvdHMMcjXfMtpKCkPXAd43Edrc
	 0QC8MM1lqsDUmnKYXFNBX8ERufuLMSSgPbWt6+Cs4HvBdKcmkwXtBi/mZ2pRsTXZxDS/3
	 rZo5BoH2f2+IRrPQ7c7uNYuupWJ57+iOGHOHpzWV8U+XEWuRhnsz5QPhZiBuoMMnfmQzd
	 lb4ehW2V8i9Aubsp/Ae1ExVA+wdGFbzUxnpCxvX5ezoLnVhSEqnd8Mxh2gaoJDurWnQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796041507;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:References:MIME-Version:In-Reply-To:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=CT8VZx4JRH7EkSo2tCi8XGornEa7w00uWplGga8bAFM=;
	b=yBXWHOF7HO+SaFhrV4RMC2UrrXtYeaYE3NhOU2ISnHKd/qNo8/fsfU7K1cGOGimTRGZe
	 LZa4ELjNm4WdNSgQAh2+kT5u4p7/eu7hk9NnPzSaAjd+qxSw0/cybkxVsMwcwHUPsvbeT
	 VBlSZ5fpbuJt8VkFrNPGOcfGlYP04xNYCwehEBZXB/++1npHiyn/tgPOzhW0IFfVb1eBb
	 QvbAnaprFUR+3xMFAn29MIFmwSugfiLk6fvM0muHMCOoI87mZ8ZRCUcQp7sxnOpGsu6J0
	 fUk6+BvExxIXczvMbvVFtJ6eTfqoGZNZnUdQA8S0HPzetv0uqBHycgw3yi99lJiGblA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=mzlWqmQF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01EBA606A329
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:25:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01EBA606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=mzlWqmQF
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c521de65d01so15463366b.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 04:25:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796041505; cv=none;
        d=google.com; s=arc-20260327;
        b=Hz/2Z8cMO9G6taqj64xh0pdJqfRC9SHi5pqKKBCvOBLfp/ETeM2gEB5iu0/69gNIKg
         vuto217ypf4fa2ByBF3VG15L2f/sG1/bV+6IDtqRI4NH74iRDfKk2TVegvChk4DxCC8D
         u5018ubQNLTN7/lMV5XlPMoFGOZDjDPDH5z6LQK4dgvWtH2CLdXYpBODGMW6ThK2dP5w
         YDi9Gbbt6ev7i2NUs1lvZI4yY37XZKuxGafYSz1RtdMfb0slIqx+U1JsPSfb8yCYipux
         nLaNkdIfoBXTmDGIy1tNg3ihghSFXq0zJP/cZkT6BVKBP3YdV9G7M0JaEQzvt/UE09kw
         W4Iw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:in-reply-to:mime-version:references
         :from:dkim-signature;
        bh=CT8VZx4JRH7EkSo2tCi8XGornEa7w00uWplGga8bAFM=;
        fh=7GPgQ0Ynna0SuxPpALfpaJl7lV+MlhyHdhyFzkurPwE=;
        b=brHUM4TTJfOfC3xMRzSaqng2icIInP1V1NvW0BjUR8v7HOsi7c5j9wgvOuwnuSGePO
         58MbbReR7+D30Nu++QWe2vvyueWpgQkz/lYenUZAHLFmVysQm2SeKjsFIbw4SPAn4Luc
         V5r3cVvDGm3El41W2TJSjGTjuKSeGzgG7N9ZgqFqidji+yeygMJouLupjSZcCSuikh4I
         alPBYsOVPiggc6SXv9P3t2MGG+1SBlj32o4Vm9tyzYIf1PJjdPc/VpIUgVpxjUjITndh
         Sgjv6/w2zHGhe35AHp1IHPNwEhy3WeinR1+y7+i+b83BjyVWuhjmJ8EM9Toj2hy0kOy8
         SRtw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796041505; x=1796646305; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:in-reply-to:mime-version
         :references:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CT8VZx4JRH7EkSo2tCi8XGornEa7w00uWplGga8bAFM=;
        b=mzlWqmQFkMa79/fxzRGBYxcwdf8Xkm2GCWuJF+kgHTPsDA2CTK+xvvN8eQw6wasSwQ
         L9aP1CnvJrCrPYcDirArd3l3UgtBbtvR72CPPk3dbSbHEq78kUM7bGGiduMmbWBHpmJO
         kiLZ/9GT2ktEegT/2PqjdB8iuFLP+S6cBhiv39dCLV2l5/2vwjtaCBz3sWk9ons00OiT
         wIizNdHGWgXKiDNwVWJC6xIkZ2gu9+ClcrqKjHWyxxBOspnLbPXMRyu4a3iX6Gwz2POW
         NzMrKTo8ZirQnAdHt5dx/b1GtTPilt6H/5fP2olfdWnrCPMViJPoUfospCQs4rkCsDLu
         Ok5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796041505; x=1796646305;
        h=content-type:cc:to:subject:message-id:date:in-reply-to:mime-version
         :references:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CT8VZx4JRH7EkSo2tCi8XGornEa7w00uWplGga8bAFM=;
        b=KwKOLp6pb3a1horA1DTuew6y2q766aEW4C9d9qrLH2fHUFJW4h8LcFvqU3SOnGVUsX
         IavM3Ru1RSur5rhx8FN5M3JI40xlXQ/s8IakbO90XrWgMabLfQ6XsSFYgXtk5EDmD/9x
         MQVwfJsO1ZnxB28+fNAEkdS4j44RGkKJjTslU7/6NewBPeMNonw+JO0zRb+EaaptkhGU
         VFl8ko/ksJ7E8QhQGipxBG+4dAFzr284XLP+zpOvtTHJ3smCMqQ5h7RnPAM0HjHxvzLj
         925GbydKLhr0xOZG2sFFq0LaYKUJG0rUs3oqHzaZ/ErJuafnMiHmQxX+9UBvB9DggPiO
         4UaA==
X-Forwarded-Encrypted: i=1; AL+hErFEkK2wJY7vGT9u4ZcqVAs5SZlnhPQweCp8+GjB26RqMTlK+428ghr3WOHwFhR1xZc2FQ3o0NAEbZ+dhNI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+e81sS102TLuMHjLJbxIGYMg0RRtjubSksWlceGJObPtx3m4v4
	oUbJtoJKE1+nzr3HnM5G93nE4PeYsSFs9R6f4vwYJX5XNXNO/1TrO9H43REXAWPLsMCrR4GkdNl
	kC1Kyk5UB9tXUgwZ6Bv+rQPIg8tqeoGFAx+2NsOPeXw==
X-Gm-Gg: AZFdTZd6T5i5xvuertrdaAGGiFDN+vHqBegcR8bAMHM2XAUAAQAYeUsD8rk9mt7k9ky
	zQicVOn+i7UxvIOXZBUeUzcV5JTmrk1+/469c6LzyrWEYYBXXiUdDXNpLO3i7MjzMitntOPH0O1
	X8KSYperYurtbVTDIfpftEeH8ggvQM3Xb0zrWBBj+88bMjE8c7jHN4xve/sl370Qt3RiJ6GzRP7
	M7Uca4sU7laTwknsmvNkEix4lT28Fq1n4MPpfF1bhrLtI98Nd1/oM6yLM075snLlegSo97bKElF
	tNl5lYkgXVRECjMJZQr6+ePb9BN4gjz1zXYJVKG5BRtnVcXa8340T/31H+eHFDubEDHosn403bt
	pWXOqlyfa92GpjsRdXWtmGFn6+OId4OiFHA==
X-Received: by 2002:a17:907:7b85:b0:c51:86f0:ae2a with SMTP id
 a640c23a62f3a-c5186f0b021mr1714349566b.3.1796041505241; Mon, 30 Nov 2026
 04:25:05 -0800 (PST)
Received: from 180860089026 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 30 Nov 2026 12:25:04 +0000
From: adureghello@baylibre.com
References: <20261123131101.639643-1-shingekinocore@gmail.com>
 <CALSJ-wBL_LXxmEYouPNbvCyEuG5ShtaZX4LgOpPam8HiVV2XNA@mail.gmail.com> <20261130121359.3686507-1-shingekinocore@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261130121359.3686507-1-shingekinocore@gmail.com>
Date: Mon, 30 Nov 2026 12:25:04 +0000
X-Gm-Features: Aa3M54rievFrCXNIWPALlob-Ypy37uudcP8x7dlVnHYN-OW5d7Cu4DjNXPKgJxQ
Message-ID: <CALSJ-wBsw8QqiOO5tLr0-4UbB2OE5FGzsPvp=rFwBE+gJ9kZ4Q@mail.gmail.com>
Subject: Re: [PATCH] m68k: coldfire: Use the builtin fls() and __fls() on
 ISA_A+ and ISA_C
To: Tzu-Ching Yang <shingekinocore@gmail.com>
Cc: Greg Ungerer <gerg@linux-m68k.org>, Geert Uytterhoeven <geert@linux-m68k.org>, 
	linux-m68k@lists.linux-m68k.org, 
	Jean-Michel Hautbois <jeanmichel.hautbois@yoseli.org>, Yury Norov <yury.norov@gmail.com>, 
	Rasmus Villemoes <linux@rasmusvillemoes.dk>, Arnd Bergmann <arnd@arndb.de>, linux-arch@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

YW,

forgot to add gcc info of the compiled kernel:

Using built-in specs.
COLLECT_GCC=/opt/toolchains/m68k/gcc-15.2.0-nolibc/m68k-linux/bin/m68k-linux-gcc
COLLECT_LTO_WRAPPER=/opt/toolchains/m68k/gcc-15.2.0-nolibc/m68k-linux/bin/../libexec/gcc/m68k-linux/15.2.0/lto-wrapper
Target: m68k-linux
Configured with: /home/arnd/git/gcc/configure --host=x86_64-linux-gnu
--build=aarch64-pc-linux-gnu --target=m68k-linux --enable-targets=all
--prefix=/home/arnd/cross/x86_64/gcc-15.2.0-nolibc/m68k-linux
--enable-languages=c --without-headers --disable-bootstrap
--disable-nls --disable-threads --disable-shared --disable-libmudflap
--disable-libssp --disable-libgomp --disable-decimal-float
--disable-libquadmath --disable-libatomic --disable-libcc1
--disable-libmpx --enable-checking=release
--with-static-standard-libraries --disable-plugin
Thread model: single
Supported LTO compression algorithms: zlib
gcc version 15.2.0 (GCC)


Regards,
angelo


On Mon, Nov 30, 2026 at 08:13:59PM +0800, Tzu-Ching Yang wrote:
> On Mon, 30 Nov 2026, Angelo Dureghello wrote:
> > it works on mcf54415/stanmrk2 board.
> >
> > Tested-by: Angelo Dureghello <adureghello@baylibre.com>
>
> Hi Angelo,
>
> Thank you for testing on ISA_C hardware.
>
> Best regards,
> Tzu-Ching
