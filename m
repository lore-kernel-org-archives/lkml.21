Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797547426;
	b=pHR3gSNA7ifU9C0floGinXtyVmQqHRDuOMD3AWlCMPsK9xbkRYEgEl6prhBlXDR6/DhW
	 OxQLxe4140EL1qVLHr948qoVIZqat7cY80DUYwYkSxPjw15hiaHIZO7NBU8kevtd8aitH
	 CORLxShOUesV3EEF230ui8ZvzB+02G66suLm3af7CT1ZiSVCW1+yr2r7X2J9fMe3PKLOo
	 5UZVRE8xGoLGuYlBcANMamozmm9OISHgHcn1fS4Rk1VO/Cu81ziPvr8hzEJLl5cwX2GJa
	 hLq9U4tG45ox2qrv9z7bX4r631XXxzB9IOG3wPpAn97aBm5zWUgcqutfCrBOut7UVSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797547426;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=TU99r51yDV3m67o3kvp5T/Yn/K3ATEtVz0RrwVps6Y0=;
	b=Y+FS+LjJBxyR+kOwyYqhFQefRIqVRVHNfcS7CIDOtrHm9T08psb3EA6m2tqVI8jeD1t8
	 +JCZAkcAX5JYgEZk/quXATq0gaP7HowawSQENj2iIHO2PwO6O4Lq3b2QVnN8RhNSXghkN
	 /gT3tJJWW9rgQdiFti8mIZCNoGfH1DTjjd3sWNDSDIz1C+ZcXUVFm+oZN1zghNFopRkSo
	 lPq5pClO5Phd/6lxVAB5Zi9w0bLEtP5ix1YrzOEEKGYc/7PkxSo87ix85PVOPGjxMy6DX
	 AztrRScRxHrwuKBuwR2R49JbkyhySCJMNx7tw/EzV0i0AbNZiZpFVUD/lemIHm/V+WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=G4lQ0rch;
	arc=none smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09008606A334
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:43:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09008606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=G4lQ0rch
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c39d5028deso899965e87.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:43:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797547424; x=1798152224; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TU99r51yDV3m67o3kvp5T/Yn/K3ATEtVz0RrwVps6Y0=;
        b=G4lQ0rchhaFVqaYxPpUMTxRdAv7ZutFou4FiEID84l1CB5pZ3+Z+tY32Poyey93PfW
         Q9MGY+q5sC+qswxUcm3biIx2mrjxAFzpuxMSMcadYjhBT03lxDru9D7qYTPY6gitzdMR
         ImTrrITsutgC85xkp/iilXoOexsD8mjDJuCx8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797547424; x=1798152224;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TU99r51yDV3m67o3kvp5T/Yn/K3ATEtVz0RrwVps6Y0=;
        b=a2AE5BbBreOXhbfcPdvJBpL5vY9oz6lU6SImwy9LcKYI3GIEs+mGFQV0rf7W8gR/VT
         /EUy2xM2ee039wtK6vHIvxVSJ4am9Jyct0YJmLTiHgqo6tQObMkb+v/p/mUxHoxC9I1g
         p89qQAdLHXxyTMv7wE41EP65FX+RxTwgAHycyVACM4BIQLQYAeoNWN/UkrNzK+C6RL6D
         RCYto9TgeS7Z7y65oMqChcTicgv/t0CGqjw1q725VuksRcCP3JNat6oM4qBOfXb7PCR0
         rqbfjhq7OIJX3zIalixT1wa8CBGlPsoXUGu5dBzoJ294Y7K5xhe6TUwdkqy9R07qxNuM
         VO0w==
X-Forwarded-Encrypted: i=1; AL+hErFL/MtMpdNbXMR9lCp47XBSoNpphvvBmJyJjTr2WR4xm/UtPAOXMW9sb40v/m3F9qFUyxEA4DUnE7grPUk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEk6IQ4R3m9x6wJ2d4eCorK3hks7OKLnjFE3A2iI7cN3DIdfWXR
	SWkMVFG4TGfb3hmEF+VfyIwfMxPxjNfTOKfHPS61ga1Rh4D9fi2s/FeyrmThytRUAAw9oTOtdA2
	nw4/uIWyi
X-Gm-Gg: AZFdTZeaFpI+T787orQNy+DADQGFaHI2W/SiEoP7nZrIz9YGWA7rSoh3J/KqPcyDvUn
	rt455UHNCT2yLWyAps6iCU7VrUvlvZ3d2WSWGKPW64dWV4ruzh30bCp1lfbIh2NNo90x1trmm47
	/SZpf2Fpu7+PPCwQ3KYqZO6ZhZ4wZkYdaDDb13P4pLnNvAUN6vjfvtybx+i6YIct24I0zvdDZf5
	k43EWPP9M+rbLCiWQJCEp5o47ZTulaBH1uhUJzZVKmYfoLsKdQMWe3HdNqrnaCaM68Hd7lVO9bJ
	I+d1UVV2Q4TU0nBG7dz94JV/cQSQFBWFYp2frX1dUBN8ll9u9ymxQlkGOpDwEakFeTAFwj6aPdR
	AZoIwl8zG60gHuFf+Z8HpNeG8ULUhKeFBHi5eceUOPbabBeM9CVcrANDEqQnTE7yfKxzr3DktC8
	AEnxRoo/ZfrUFDs66J4gQgpHqHZIEBYeDJBuIGd1i6C557nE5sHTQ6ra6p7fH7R+mnXN2ACRYhY
	ePS+YcdNoihcw8VHwH7JbpT34H13t+xcWF/c6hbUDEqc0uYLlgBSZGWaNGJsN7o7+olqEqPRQcU
	yRlLDGbIgnFpog/h0zWTLhwS6hMz/DIb/URwCOp/3AQfYO5zi1wJLWZ74xsvm4dTqE3nPw1O4WA
	AfEc1Vry5Pusm7i5Dlg==
X-Received: by 2002:a05:6512:695:b0:5c5:6ba8:62aa with SMTP id 2adb3069b0e04-5c56ba86541mr113541e87.59.1797547424094;
        Thu, 17 Dec 2026 14:43:44 -0800 (PST)
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com. [209.85.208.178])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027218dsm2060175e87.2.2026.12.17.14.43.43
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 14:43:43 -0800 (PST)
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3b035644debso12618821fa.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:43:43 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEzIx01OedS7FaIGk+ow1aOnMSs7K81s1JwSLkg7kc3d+li2CZaT7SpdhLUnZH+p6jw1k+odvsY5a+lUCI=@vger.kernel.org
X-Received: by 2002:a5d:5d85:0:b0:4e5:1d33:66b7 with SMTP id
 ffacd0b85a97d-4ec1d6a4e11mr5463947f8f.34.1797547047902; Thu, 17 Dec 2026
 14:37:27 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216094143.440240-1-vamshigajjela@google.com> <20261216094143.440240-3-vamshigajjela@google.com>
In-Reply-To: <20261216094143.440240-3-vamshigajjela@google.com>
From: Doug Anderson <dianders@chromium.org>
Date: Thu, 17 Dec 2026 14:37:16 -0800
X-Gmail-Original-Message-ID: <CAD=FV=WkVrrvjX75=jTzdaJ97e1vWkUA4OGmvn9zqR+ta-wBoQ@mail.gmail.com>
X-Gm-Features: Aa3M54pwS210mVn7LuxwH9GpibhCGCosc_IatCT_rGHbDfjZjIDOY6ZnPR-6GMg
Message-ID: <CAD=FV=WkVrrvjX75=jTzdaJ97e1vWkUA4OGmvn9zqR+ta-wBoQ@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] spmi: Add SmartDV SPMI controller driver
To: Vamshi Gajjela <vamshigajjela@google.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	=?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Peter Griffin <peter.griffin@linaro.org>, 
	=?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Jim Wylder <jwylder@google.com>, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-samsung-soc@vger.kernel.org, google-soc@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Wed, Dec 16, 2026 at 1:44=E2=80=AFAM Vamshi Gajjela <vamshigajjela@googl=
e.com> wrote:
>
> +static void smartdv_spmi_read_err_status_dump(struct smartdv_spmi *sdrv)
> +{
> +       dev_dbg(sdrv->dev, "No response frame & parity error: %#x\n",
> +               smartdv_spmi_readl(sdrv, REQ_RD_STATUS));
> +       dev_dbg(sdrv->dev, "Read data frame error: %#x\n",
> +               smartdv_spmi_readl(sdrv, RD_ERR_INDEX));

It feels weird that the above two calls are dev_dbg(). Presuambly this
can't be some expected/common error since the only time it's called is
right after you've already made a dev_err() call. Should you promote
those to dev_err() to match?


> +static void smartdv_spmi_read_req_data(struct smartdv_spmi *sdrv, u8 *bu=
f, size_t bc)
> +{
> +       u32 addr =3D REQ_DATA0;
> +       size_t len;
> +       u32 reg;
> +
> +       while (bc) {
> +               len =3D min(bc, sizeof(reg));
> +               reg =3D smartdv_spmi_readl(sdrv, addr);
> +               memcpy(buf, &reg, len);
> +               buf +=3D len;
> +               bc -=3D len;
> +               addr +=3D sizeof(reg);
> +       }
> +}

Officially, the above is broken on big-endian, even if it'll probably
won't ever run on big-endian. I think it's slightly better as:

    __le32 reg;

    len =3D min(bc, sizeof(reg));
    reg =3D cpu_to_le32(smartdv_spmi_readl(sdrv, addr));
    memcpy(buf, &reg, len);


> +static void smartdv_spmi_write_req_data(struct smartdv_spmi *sdrv, const=
 u8 *buf, size_t bc)
> +{
> +       u32 addr =3D REQ_DATA0;
> +       size_t len;
> +       u32 data;
> +
> +       while (bc) {
> +               data =3D 0;
> +               len =3D min(bc, sizeof(data));
> +               memcpy(&data, buf, len);
> +               smartdv_spmi_writel(sdrv, addr, data);
> +               buf +=3D len;
> +               bc -=3D len;
> +               addr +=3D sizeof(data);
> +       }
> +}

Similar to the read function, the above is slightly better as:

    __le32 data =3D 0;

    len =3D min(bc, sizeof(data));
    memcpy(&data, buf, len);
    smartdv_spmi_writel(sdrv, addr, le32_to_cpu(data));


> +static int smartdv_spmi_build_ctrl_reg(struct device *dev,
> +                                      const struct smartdv_spmi_config *=
cfg,
> +                                      unsigned long clk_freq, u32 *ctrl_=
reg)
> +{
> +       u32 max_scl =3D cfg->max_scl_freq ?: SMARTDV_SPMI_MAX_SCL_FREQ;
> +       u32 prescaler =3D 0;
> +
> +       if (max_scl < SMARTDV_SPMI_MIN_SCL_FREQ || max_scl > SMARTDV_SPMI=
_MAX_SCL_FREQ)
> +               return dev_err_probe(dev, -EINVAL,
> +                                    "max_scl_freq %u Hz out of range\n",=
 max_scl);
> +
> +       if (clk_freq < SMARTDV_SPMI_MIN_SCL_FREQ)
> +               return dev_err_probe(dev, -EINVAL,
> +                                    "i_clk rate %lu Hz below minimum SCL=
 %lu Hz\n",
> +                                    clk_freq, SMARTDV_SPMI_MIN_SCL_FREQ)=
;
> +
> +       if (clk_freq > max_scl) {
> +               u64 div =3D DIV_ROUND_UP_ULL(clk_freq, 2U * max_scl);
> +
> +               if (div > FIELD_MAX(SPMI_CONTROL_PRESCALER_MASK))
> +                       return dev_err_probe(dev, -EINVAL,
> +                                            "i_clk rate %lu Hz too high =
for max SCL %u Hz\n",
> +                                            clk_freq, max_scl);
> +               prescaler =3D div;
> +       }
> +
> +       *ctrl_reg =3D FIELD_PREP(SPMI_CONTROL_VERSION_MASK, cfg->spmi_ver=
sion) |
> +                   FIELD_PREP(SPMI_CONTROL_PRESCALER_MASK, prescaler);

FWIW, the fact that we're jamming a "spmi_version" into the hardware
based on a "compatible" string feels really odd to me.

I did a little bit of research here, and it sounds like:
* The controller actually supports talking in both "v1" and "v2" mode,
which is why we program this.
* Whether we're talking in v1 or v2 depends on what else is sitting on
the bus. This is more of a "board-level" decision. Thus, it doesn't
_truly_ fit something decided based on compatible.
* I guess you had a property for this in v1 but you were asked to remove it=
.

Realistically, nobody will ever use "v1" here. I would say it's
slightly better to simply hardcode the "v2" protocol here and take it
out of the "smartdv_spmi_config". If someone ever comes back and has a
reason to use the "v1" protocol, we can evaluate what to do then.


Probably nothing I've said warrants a v4 spin?

I am nowhere near an SPMI expert (this is the first SPMI driver I've
ever looked at) and I haven't manually compared the driver to the
downstream driver or datasheets. However, the driver looks clean and
well-written and I can't spot anything wrong with it. I've also run
this through some amount of AI review and it is similarly happy. I'm
happy enough with:

Reviewed-by: Douglas Anderson <dianders@chromium.org>
