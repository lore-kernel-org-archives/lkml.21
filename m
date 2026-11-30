Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.160.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796053677;
	b=qS5kRGnFbBHvsVOACCREqYc8GW/caOlodlFqPHmAUFrk0M/yITFXN23sMSkUydt8vzF+
	 NHRyGn8tbI5dyzZL3ltXynFLML1jxeBbf9xFXmS9UWFLbLzUYhISdjwFji2KOW87qMNlK
	 hXWgiKPFZY1cYXOrRKTzY867/pz0h1oIC+plHUU4O8t3jSSVsZirEeRTgnUEaAGisJHlm
	 k9XtWzepWFAzREz5CwPzlWMvfsICYgxkG6o3UXL8LIrHsoJtNlc8XbdqS9mDw/gWf9GNT
	 D5AlmzdnqB1pCAI29jPDY6yQ+azvA+0QHiVlfDkPhLO2rfVNpjQstm5zA6/6vrpJ/qA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053677;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=yY5rv5ul8Jf5ZDqod2xoYaRMYqI8gktp/aN6XbLvGrQ=;
	b=KOp5UHFo6a2eC5QF85iXOnhTO99IRWtGVdJz/krQ+f+7cJEXuf/rJ6qV/LsyXfYp7NK3
	 C8KulqvJweUccwNhWN6zb5sZnrCZqVRE1Vw2qYDVVWjJ20ZOoIaqinDO0bj5umZpJNmqF
	 +9uaCQr8xXTG0gmtHuUuc89emCcUydyT5TI/1x9ufsHX5EdhNGiOCVbpWx4EK1NteEhA6
	 Vy/Qwd0s/UvfegY44vWLhXXcvi86saCXf0O1CmCCOQt6ARd5jpnfvzDR/vRQGi095QOeW
	 xccx3VPPpUrZWiPkGwbf3a2KW1T6JjYlJJ2qhjZ29aDSJCgKitNMD3DEfPMEXJdZe3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raspberrypi.com;
	spf=pass smtp.mailfrom=raspberrypi.com;
	dkim=pass header.d=raspberrypi.com header.i=@raspberrypi.com header.a=rsa-sha256 header.s=google header.b=AoHcl4GR;
	arc=fail smtp.remote-ip=209.85.160.49
Received: from mail-oa1-f49.google.com (mail-oa1-f49.google.com [209.85.160.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6219606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 15:47:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6219606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=raspberrypi.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raspberrypi.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=raspberrypi.com header.i=@raspberrypi.com header.a=rsa-sha256 header.s=google header.b=AoHcl4GR
Received: by mail-oa1-f49.google.com with SMTP id 586e51a60fabf-4877837890fso5694326fac.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:47:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796053676; cv=none;
        d=google.com; s=arc-20260327;
        b=lmUS00Xkc7ZzoP4zIWk2T6gJLs0tgAHbyOGMptaEfwWur0esCxNN4HebvtyfcjK6ak
         83jlGsN0U3K8vaeZ6oEFcgZafaojRZRwidssbh14pgLIlQNqPGtwlgYW1Ep1NzlNBrXx
         /Fi3lopcbWN53RgvQzBvZ8LHI+KuJ+y3XD5RhHaYB60L9AceKA2TBoyNufqSGTMAQeY1
         mpx1CGMDn4UMzX13NFkdGhf3dZtH9XpkdNXnRqewZYfGAf/uFyjDjBFqYR3BKEMpnjmu
         2pWftKIlAQfSZXIl0vFtIaj1Be8oFhMsfb837pmiK6OAyola2+6cY2h/JtKjzpigs64G
         nM6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=yY5rv5ul8Jf5ZDqod2xoYaRMYqI8gktp/aN6XbLvGrQ=;
        fh=SAxgW1LGJCTOwUKJu2INYG3umsSvIVCwLi35YeGTY1o=;
        b=Uc+1BBTHL4Jntc9g6QuX/CaAJASicOK+Xxl8XI2XK6xe0b9U62ToHVkEQRKteTAi6v
         UIum/KmEIaBo5BFqqhiOVQjwY3MyfB3f6HQ4Wji93n9Xiv13S16pI57d+BMdON5uRpkx
         ytEXbJjiuvQUPZSqmwegFMC/Se99lf8LZxdQIvf46Jm5lKUdpz8hsHu+JRRTia7OkUae
         uZQr2tSfWlGnnX3x+eLvztxIv8g4/hFONNP+uv80inXWiq3ndNHNcSbcMZbJQaX9MFz1
         o5VbNE/7KYCxPTxV8EcoWfyb3xmm56OvwscoY/s9yMxHvJc1MZXDmqjJYLhIgBBbqTIk
         MgvQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=raspberrypi.com; s=google; t=1796053676; x=1796658476; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yY5rv5ul8Jf5ZDqod2xoYaRMYqI8gktp/aN6XbLvGrQ=;
        b=AoHcl4GRO4DiEXkXI/hbW1AhjAyAYSu9G7CvSjgpJvFXF9ejDCEg2qd1hm7uiwPaQK
         yCvIrCIUfKJ5Pv/4jBXZj3dXlhg3piXmwyMaaBw58eHUXdnRs3tzCaIIQu9VK0MjCHnx
         15YoDxEuHwsYLTqJoYwZ5CqBanp1ldKq6dKPtqyCLUFWrYtMUoOceCSt7Lbs38i+sbPg
         7A7oSQnv0jup8PZUOEC+0c+u5KaWMzpKxkdqdWz5BYxo/cFma8fy35NscuzAs3UMUxN4
         LtmQTdgZ3cItM5Jj/e7l6wsr7O0bhtw7hqNv4Z4Bzt94hR4hJB5rJbn3bew7tqnp2Y9Q
         rq7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796053676; x=1796658476;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yY5rv5ul8Jf5ZDqod2xoYaRMYqI8gktp/aN6XbLvGrQ=;
        b=IqjMIhfDbYX06V1jb0dJVzYn8ZxsmfEvPFsFXQj4I2/320/M7tLU/kC2x1WzB0T2eu
         c8Th/fOHRKLLJEvPpcdchGto3gM5kY1R3aVXB4kb+B0MpIt1tJjraoe27btYNr3Yk5M/
         ysg2bcXYjWsMbVLTli3PLpGaVNBN2xxpW/CO6XIvsyhFxIwxACG7Mi3XnJRn5ZYpM56c
         R85SM2Au6/Zuwf8hv/G3CO4v+v2rsL/SkyWx9RqvYWLwxtRitJlqI4C1a2MRbFnOZxBu
         8Yfk0ygFxlAecfgKHqRNLPDsxQdHnM2JKjFyz9igS3sO76j+iqv05OXzmL4QaAE936tU
         k88g==
X-Forwarded-Encrypted: i=1; AL+hErGOHtTowwXXfTlRDZqJS9P8XHxl7562yUkW4PFwvgmiBjz0adXQ2UWMGAYV6abtMzi6Urj0K+mOPpLz/AY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/LYBX2098Hie2aFcfdxMHDMRIIuAI2fMbz5nZ6rKlCkxhWp89I
	D2k7vIqlU3ZT5/lsthEnf8/cKEf3jmzurjul/UeSlkd8MDwEAjluoEfTZyF8NK2a+6HDT+Kreof
	l6ulbl3wXzTP9z5CN7IDOpkqaEcY5/xD7PZ670Q/tgw==
X-Gm-Gg: AZFdTZchB6cBBn6IicHcUb3gv1M9d7KP65KffSw6Mn/NGTUOEddH2kyLmHwYwia0XTm
	fGGN+iFA10Q4wnlHaFhJRFJQ4KicrSd9EZHsD5A1L+JIjWBkeNvKFe/Q8fTTt3a1KoXgGZZ5bH1
	ZEA1TNxVnSKz9ag3wLoh8yrb0deKoXRzuXfPkl+4KNH251er3UHwuvfpPCgzTKEXT0nUmO07dL2
	BPml13EJTiLxYADE5Pptic7buxitJaT5TkoPhZ8+Ad6gjfXcwFOLd61+nV0Dq+HItQC0r2/9SQ6
	eLP81kbGToWr07sXFKDg7DkWtTrXpVAD6aMZCfz4mwRdKjmR/d6CeKg7uDvggd5B2seRZFjUG6l
	3JLErm97z9Ud36mhBL/MO7LlEmn/bagbzWm92XjTHsuHZHvahfVRSxglpZYvHnluwy3Wa0jxnsN
	qC9zrl3DNpmQP2MWtTmfjp+io6C28IoJ2B9HnCbbSy1yuQty7YVvF1eG6MTrKU
X-Received: by 2002:a05:6870:32ce:b0:4ad:6718:e6ed with SMTP id
 586e51a60fabf-4bc829917d1mr31624295fac.16.1796053675841; Mon, 30 Nov 2026
 07:47:55 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261029-media-starvis2-v7-0-b33a1332fdfc@raspberrypi.com>
 <20261029-media-starvis2-v7-3-b33a1332fdfc@raspberrypi.com> <20261130024638.GD4286@killaraus.ideasonboard.com>
In-Reply-To: <20261130024638.GD4286@killaraus.ideasonboard.com>
From: Dave Stevenson <dave.stevenson@raspberrypi.com>
Date: Mon, 30 Nov 2026 15:47:39 +0000
X-Gm-Features: Aa3M54pz6mV5dRA8E_nIXf0tWpDGAZkxe8Y095FASPYbNtN75RwJNF3L8KZYesY
Message-ID: <CAPY8ntAED+U0R4pJ-QEV7XpvTEQrQe46wfXWXk=jE1=Eu_0SVQ@mail.gmail.com>
Subject: Re: [PATCH v7 03/18] media: sony-starvis2: Always program the sensor
 in window mode
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>, Jai Luthra <jai.luthra@ideasonboard.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Alexander Shiyan <eagle.alexander923@gmail.com>, linux-media@vger.kernel.org, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Laurent

On Mon, 30 Nov 2026 at 02:46, Laurent Pinchart
<laurent.pinchart@ideasonboard.com> wrote:
>
> On Thu, Oct 29, 2026 at 02:18:24PM +0000, Dave Stevenson wrote:
> > If the requested region matched the defined active area then
> > the driver switched to all-pixel mode. This left the possibility
> > that the active area was incorrect and not reading out the area
> > expected.
>
> That would be a bug in the driver that should be fixed, wouldn't it ?

If you can find documentation from Sony for all these sensors that
says exactly which pixels their "All-pixel" mode reads out, then
you're a better man than me.
It was partly self-preservation having got it wrong for imx675 at one
point resulting in weird images, and not wanting to go down the same
path with the others.

> > Switch to always requesting window mode to avoid this potential
> > mismatch.
>
> This simplifies the code and (hopefully) has no negative side effect, so
> no objection.

No negative side effects that I've found documentation for.

  Dave

> > Signed-off-by: Dave Stevenson <dave.stevenson@raspberrypi.com>
> > ---
> >  drivers/media/i2c/sony-starvis2.c | 4 +---
> >  1 file changed, 1 insertion(+), 3 deletions(-)
> >
> > diff --git a/drivers/media/i2c/sony-starvis2.c b/drivers/media/i2c/sony-starvis2.c
> > index 134fececac5c..31aa1ec6ba40 100644
> > --- a/drivers/media/i2c/sony-starvis2.c
> > +++ b/drivers/media/i2c/sony-starvis2.c
> > @@ -923,9 +923,7 @@ static int starvis2_program_window(struct starvis2 *starvis2,
> >       int ret = 0;
> >
> >       cci_write(starvis2->cci, STARVIS2_REG_ADDMODE, 0x00, &ret);
> > -     cci_write(starvis2->cci, STARVIS2_REG_WINMODE,
> > -               v4l2_rect_equal(crop, &imx678_active_area) ? 0x00 : 0x04,
> > -               &ret);
> > +     cci_write(starvis2->cci, STARVIS2_REG_WINMODE, 0x04, &ret);
> >       cci_write(starvis2->cci, STARVIS2_REG_PIX_HST,
> >                 crop->left - imx678_active_area.left, &ret);
> >       cci_write(starvis2->cci, STARVIS2_REG_PIX_HWIDTH, crop->width, &ret);
>
> --
> Regards,
>
> Laurent Pinchart
