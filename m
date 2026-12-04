Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796420780;
	b=FO4STu/QfczSRqC7XV8QrDKEFNV2teC3FI6ijzWx8igh99HC2a78PVFqtl8ZgZ7JbYK6
	 cyicfr1SDJ4NJavnKKJAVrLHTMumqXQQ/X4wj1m93XQXesstf6eyXFOLdyvZM+KCRcX77
	 uVZHQHtVCTShr+j7x9VvgCXF7e0/L3M0oEfZsupeC9I6B+mDK39xmR7aL43oUlyqk//iV
	 bE+Hb3UNB8OSC+xbYBUJEHqcUQyU+5O1RB5FNs11nx0fx3YJMCTZh40n+C29kRIV2tFhC
	 PFtfInpy77uyxVOCXcGE3LwReeYydbIiMuJ6aku8RJlOeaTVmf9BEM/KbcjG0EK6NAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420780;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Im7ej45rTAk774ZNK+lXv97uLXQHH1xTs+bFTgN1QWY=;
	b=vQtj3uLd0y49yEkHH70+1wWikNUMe+YsbbicsPFCRN7EdOauScKWyIcsUm+zKztU5II2
	 InJ3VwLPItgKuI1AYSxZAKrzsyylxkcnYoZfVt7QdL5JSNrV0gkcm8GYzbCvdwb7F/Owz
	 dDXmvS1suM9TvLifTpI3C2it3Q9LfkwqelQ2W/a/bESZhw8yJKFqdzT/PjGn6J8oQTA60
	 KjIqGfwBQuBh+KB7KBRrGAClIQfKWIXMWHyelJEg7K+WH+mTGKgoUgOxWbtkW7MV3tF3L
	 XPTlgpPgeIBthTjSmNlBPdQxFhpStr0C0mY5OikCalB/bSUkibid6rqs3MQxkJPp8gQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="fAz/GfHG";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.169
Received: from mail-oi1-f169.google.com (mail-oi1-f169.google.com [209.85.167.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF20A606A332
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 21:46:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF20A606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fAz/GfHG
Received: by mail-oi1-f169.google.com with SMTP id 5614622812f47-571888655f1so572516b6e.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 13:46:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796420779; cv=none;
        d=google.com; s=arc-20260327;
        b=Sm9y8dg2CSIziXLCjY2/5dW7KgqrSYXAA7anSrCiX/Bo8YN0BoQWAC7ra4QnPU0qwt
         obe4Fny73GCX3vNusRR+5DWdvlmadK+eBbrmmC22XbIkU1ThbN0Bb8+5K2if7eOtwbga
         ZbRj4PI10UeGc7YsY1mN2RA2KzZJlr6uVuJOoAmfy9Q4TQR6BDh4qB4DPp79wWkdFwYp
         anOww4MK5dS0GbtBD4ah4OlOlIaLQ0YugpU7mSE8EaIycjoboMVuVvO+u9PJMu9AUe3s
         i7UQxa3yvAtKw/fq+dk4+HbVYA/wShzcJMbgdfKTvPIpvGtKZWBdvpWgPqoKSoDyozTu
         bchQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Im7ej45rTAk774ZNK+lXv97uLXQHH1xTs+bFTgN1QWY=;
        fh=/XkErvb9zNX9aziML8zGcctfAvcTDU8Q/+wZhJc3LNU=;
        b=hTYJm618zbmEzf+9qEN2UK2o36u07SzNqfkW8+Gk9E9jwQfbxm/rIxPbUuCoiWPyR6
         ihY26Aqg1uLnvsS6j7s0aDcjQJJ102TqlFEYn6rrcTLG4FK0pC7yPPGrelNFSFqOpVIX
         0NtH1RZ/vbAx0xtY84hCBkHwICblZkEKvc+b+o8p36NBuAFmbnFGBupYjkxCHolX7dpe
         EsiHKa3zqEL/Fbvz5Evx3q1Zm0mF4I27yVZHKhlcnByvA+eddfQ92HMUMGhNH/lE4nkp
         1H8X+O5LsOH2Thi5pS5Fs6ZRH46b8bC51EPxvNCptnoVNyOl+vPwVuuJtGhdnHEa3NT3
         m/yA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796420779; x=1797025579; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Im7ej45rTAk774ZNK+lXv97uLXQHH1xTs+bFTgN1QWY=;
        b=fAz/GfHG/ejDxAXKFwE47TXSuntPBNr+VfftyNlVmMIHv2+89QZR0uNzKW7sVbMxC+
         h/JbsKRlWKl/uGJYrTNPmlLRTN88z2VIUDnHNlTMw34xrBbw85apbebQLIpDmnpWKHyL
         4KufWmDCfTVcCzkkUhZALckjyhgmMtTwfdVboCm5X2arwGyqsoCkW2EAXudJo1HPdAx0
         TxUb0AyUiR5Tc8t53j5qT7f4Zq98JPj9L+CJ6OcdHfXoHKYI7RU6g/QfSF+KEbXVknz7
         TjFmtnxuQ/xr5cfh+e9BgBd6cly8zr+G9+W/+P+1aJatIJbffBcJHohAemllHlgNCnCv
         69Iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796420779; x=1797025579;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Im7ej45rTAk774ZNK+lXv97uLXQHH1xTs+bFTgN1QWY=;
        b=Gz6ANwFaiQT+Uk4RX+9xdaWZoPK1lTUpH0/u5gtTYa6Y+oLn0h8mKYPAuwzDbqHvs8
         4Il9i2JQzBfTzE8gCRwhA3Rt0ntE/cSPRAn+Zw140EJZcMaJRrBI1aa+YgdUX33/yKWr
         l4QlokQseVg8NUxAD39NBxoXCkR4iq19C1O1ls2frYPoohBESZzjA41lBCObqzQG6Uow
         cmC1hC4aqikEo2McgO8TfK/H67Aqn1v7YFa1QeUdntbVC1OGr0Fu8gktFsqdYgYlwJAo
         XYe0E6s7NhDykWCgut/KJDTOEyfqMMfonWizAxzmib3mMPGS35T5UBr8kHcF9TqphlrO
         /l8A==
X-Forwarded-Encrypted: i=1; AL+hErEOpbFVyXn35hB4/wEijHogTHVvTpIE1Bhlx2cYlnGcdsNNzWR7fqtcF1T9p0hFRiqIlfgT+xDVFyRlSdM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8WbqV9vROyGbbJhlPdi6AWvqs6a/Zz13Gp9BkUacfpXUuZeCpg
	Ff6mquSg5MJktoqwdXoBDhNXkQlvIyWXtuFWHy/DqulZxKmGSKPnSxmalZZh/M/PHGLhRv8WbOH
	mT++JaaeH5SuuGckHbHpP78cq2R2bCnZHn7pB
X-Gm-Gg: AZFdTZfyvPQsZ6oJQuR7u0kE8myAMHR/1oBk457lFz5KNAht+wuZ0Pu6D9i0+5H5tv3
	UrUyO1nBMLYIz0DpfYKrPdeCOv5EqeOdzcT0w/kSFGu/ZCVLG16Z86hJ5HayyErkIZlZQasGUTo
	Z17P0ujbCiMaz4yu20+Tt8hckqFitGnD/2KeCLgxYfH7KP8WFb0gCz2jA33l4URAqhcNGPkGtcM
	k6EDdRV4XPjT7Ajrv89oFlMqoWwSWuGHuMJzPGM/qkzKfRaHy2ZPpRdwXOi2LmA1unJBXBXunrn
	diU788/Y3KuEUfvJIEMG+Q2Tk9vZbHQriV9uslGwztIs5aLfaHNp04jTtVDhCQIRtyGowcRdK7A
	tmuLfhRqcv27Ysa9+UPxzN9IkLW+hDu3hVF3+
X-Received: by 2002:a05:6808:6508:b0:567:dc3a:c63e with SMTP id
 5614622812f47-57f20751812mr3198545b6e.10.1796420778955; Fri, 04 Dec 2026
 13:46:18 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125151108.423-1-akshatrawat095@gmail.com> <20261202100759.2f329920e2a76ed312baad7e@hugovil.com>
In-Reply-To: <20261202100759.2f329920e2a76ed312baad7e@hugovil.com>
From: Bruno Thomsen <bruno.thomsen@gmail.com>
Date: Fri, 4 Dec 2026 22:46:03 +0100
X-Gm-Features: Aa3M54pq0Si2dUtW3xt_z6vRkzhweq4E-J20D_0aPfEfJy7VF9nrPl-UStU6Vyw
Message-ID: <CAH+2xPDWN7S1i3HzxONvYMUSKk7F8NXE3hRot1s=4P-p+LMJww@mail.gmail.com>
Subject: Re: [PATCH v2] rtc: pcf2127: fix regmap_config corruption across probes
To: Hugo Villeneuve <hugo@hugovil.com>
Cc: Akshat Rawat <akshatrawat095@gmail.com>, 
	Alexandre Belloni <alexandre.belloni@bootlin.com>, Elena Popa <elena.popa@nxp.com>, 
	linux-rtc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Den ons. 2. dec. 2026 kl. 16.09 skrev Hugo Villeneuve <hugo@hugovil.com>:
>
> On Wed, 25 Nov 2026 15:11:08 +0000
> Akshat Rawat <akshatrawat095@gmail.com> wrote:
>
> > Both pcf2127_i2c_probe() and pcf2127_spi_probe() declare config as a
> > static struct regmap_config and update it in place based on the chip
> > variant.
> >
> > In pcf2127_spi_probe(), if a PCF2131 probes first, read_flag_mask and
> > write_flag_mask are overwritten to 0 and never restored. Any PCF2127 or
> > PCF2129 probed later reuses those zeroed masks instead of 0xa0/0x20,
> > breaking SPI register access. Modifying static max_register and flag
> > masks also races if multiple instances probe concurrently.
> >
> > Remove the static qualifier from config in both probe functions so each
> > device gets its own initialized copy on the stack.
> >
> > Fixes: fd28ceb4603f ("rtc: pcf2127: add variant-specific configuration structure")
> > Fixes: fa78e9b606a4 ("rtc: pcf2127: fix SPI command byte for PCF2131")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Akshat Rawat <akshatrawat095@gmail.com>
>
> Reviewed-by: Hugo Villeneuve <hugo@hugovil.com>
>

Reviewed-by: Bruno Thomsen <bruno.thomsen@gmail.com>

>
> > ---
> > Changes in v2:
> > - Reword commit title to state the bug fixed rather than the implementation
> > - Simplify to dropping static from config in pcf2127_i2c_probe() and
> >   pcf2127_spi_probe(), as suggested by Hugo Villeneuve (note: checkpatch.pl
> >   warns that struct regmap_config should normally be const)
>
> Not a problem since regmap copies the struct.
>
>
> >
> > Compile-tested (x86_64 gcc 15.2.0, W=1, CONFIG_WERROR=y) with
> > I2C+SPI, I2C-only, and SPI-only configs; not tested on hardware.
> >
> >  drivers/rtc/rtc-pcf2127.c | 4 ++--
> >  1 file changed, 2 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/rtc/rtc-pcf2127.c b/drivers/rtc/rtc-pcf2127.c
> > index 27c5fb9b2aaa..d9ac2dbb4023 100644
> > --- a/drivers/rtc/rtc-pcf2127.c
> > +++ b/drivers/rtc/rtc-pcf2127.c
> > @@ -1455,7 +1455,7 @@ MODULE_DEVICE_TABLE(i2c, pcf2127_i2c_id);
> >  static int pcf2127_i2c_probe(struct i2c_client *client)
> >  {
> >       struct regmap *regmap;
> > -     static struct regmap_config config = {
> > +     struct regmap_config config = {
> >               .reg_bits = 8,
> >               .val_bits = 8,
> >       };
> > @@ -1520,7 +1520,7 @@ static const struct spi_device_id pcf2127_spi_id[];
> >
> >  static int pcf2127_spi_probe(struct spi_device *spi)
> >  {
> > -     static struct regmap_config config = {
> > +     struct regmap_config config = {
> >               .reg_bits = 8,
> >               .val_bits = 8,
> >               .read_flag_mask = 0xa0,
> > --
> > 2.56.1.windows.1
> >
> >
>
>
> --
> Hugo Villeneuve
>
