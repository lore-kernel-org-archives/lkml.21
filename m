Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797513951;
	b=0yec9NsB6moTs1RZ6Gff9aEsKXyt090lxlLurWqin1ESSOeXD+hoN88dVnUVT7Tftec1
	 C5YnlpMgmenzg5R1f/oEM/7SoRMLBUcmb9O+Hi+SNhCEH8S+x3UzfZ2riIRoiVlFuXUsS
	 DuQVkUy8ODIQjxCLl+sq3LXu0bdSz0drTn2u+vNWOwsCrWmA9GTvz9js3RVGkhp7oTblc
	 Uhd9hac55AD8a+5gpH7n4xRg3YVyimVJaWQxf+wqGiGgO8Gw4VpxjAdnGSg/LW3LrhRC1
	 NBK7a/+spfUuJlP3ZpQ1uab599gW6PbSBBUDmTcl9UlFr4nca28dBp5l5MOLnvtbJnA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513951;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=02N706TOIkzInbAPjqQNI7r/3yMk2cw2N36VOkm2wck=;
	b=KtZcc8oMxl+mdEYgyEiuTwGrwSvgN2HDQ0wWXqnF2seHfhjBFrjEWxiuV3MwTa2Pixbb
	 elfLUZDnZmbvbMq37lcngVLqnZm5jf8ye24bAk7u+M2jiYeg5t6ivI7ykTEcP+Kz1juWV
	 h66H2ml2rjC3Nr9lYeFl5DXbphkM1zz2eDLxZ32az7ntMmr3yeZR3NTsL//IqqpQKNkeM
	 YnUsiHBcylhJIRVC4HtKgWKxZ5+iamBYCNKRljq0xHic7IqPMKhRP/exFdevB0CO7QDA/
	 nE4NKNMOCPGw/otqtJhyUTx3FIQucs0hV2fpqXzZ2cJvM/rROIFUClCeF/rjxjz5hsg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=Yulb44B0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29FC7606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:25:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29FC7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=Yulb44B0
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-680a9acf9d3so646856d50.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 05:25:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797513950; cv=none;
        d=google.com; s=arc-20260327;
        b=BE5gN259SFoyJJuBr38fQySVQBa2C/t38uWlkf1hqjIT+vrHqs+Hbf7borCNF428MC
         xg8AZ1rDprCxq7q+vHEkTdLVUwegUWpX5HRuQFKkxOjbS41uG2YF5/PJ0n4ngxTSnU8i
         +aC9sK2PTJn+9P5DF+taa/miT4Xl/mJBY47HSjwLN14G52NzozFjEsFAHBII2DqF/5E5
         1gj7m+CBPuq6VobGTiuT4ZjK1PpZYkyjPMjiaQl3Zw4taGMJ31vAQpouHuR38cXf85/E
         Is92g1v4gsVnsz26JcAo45VFDGHkxHfil0MjQWhxV15mvk5q4pUbCW/OrHc4yjlhz7uW
         H5Ng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=02N706TOIkzInbAPjqQNI7r/3yMk2cw2N36VOkm2wck=;
        fh=Pr7iSSyaIeNWC/774+GhoNbGvvCplZa0RGJXjs9Iddg=;
        b=QmqgKheplUxg6dQ7tDO0UeeNX4h7oXQ5wPoc/ebtwJo+Y7gzPQXRhAdDqEGfAYdmbK
         KFntCe+k6TL7Hz6xpbq9c6g5wOEu1veNxFkthZnJEPJ0bjf/0GqMI7w5U15A4hZtmk9T
         4agQhYF4MX0Nrgu7lunWRS5uYN2bGAUyncn/K4gAAzmL+AQZsiDRMy8CPh+7DoBvqa+L
         38Dvv3n0JQsf4nlkDAAT6bqg/+7Mj4Qsg6pStV9HzgoBip7icY+KXP8pyjLY+AaIsy6S
         YejXKEoPrNW8RiKWJ4ZOVGVIwWOA61/6KDfsCUQ4UL21kTOZCRqSpvUn/ubG6rQQ0oTM
         HRIg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1797513950; x=1798118750; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=02N706TOIkzInbAPjqQNI7r/3yMk2cw2N36VOkm2wck=;
        b=Yulb44B0F0pqYmX3ZZpqVzMY5xK/a1TFC1XXuFT7ruEG1abWdAo6bvu1NYAyi88XCq
         oLl/JLzTrqx0yO9iPkf9a9z4juQgysUqPpMHZSRrq3QyoZ020f6g31/1f7gU1cKCyja0
         Wjjk0B5RWsTqMcf3yu0hqx0XruWFGcYonJhaI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797513950; x=1798118750;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=02N706TOIkzInbAPjqQNI7r/3yMk2cw2N36VOkm2wck=;
        b=DORnXxeJC0OT5f5eWU1/niAFTqVpx5lASUE2z4r0bEVO7+tFqcIrbX+Chuqvh68u4k
         fXYwuAYIK7MOjT/KPpUKcrt92mEDRY1ltvpaJG7ubMNNHB6H6CSUKJ0YLieJ/syVwt1R
         Myb6F3ytTKoYC570uAIsN92PzR01WdQVWYpeOQX8GZaW/vNkUBaowB/jHwW+DBvHcaXO
         Z8ze72mM4HTIh+CiZvNOA2t1GmHe68+kC68IK668CskQQvZia8ZksvAci3mfiVDZcpBk
         eGzS9mfmBlmG7smb8cJWucWdUymKyjD/TWRfVTpYGvoHzCN8wgMQceu/vSQPe4QRjQdQ
         byTA==
X-Forwarded-Encrypted: i=1; AL+hErECohBDKO2R1HoI8gQRnl0I4te1nfh2BJfzbh7s5TVZBuo0ChOP/qK5y0g1UqEi2gpJsgn+1ukyp6Yf11M=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOYEI+a2p/dZ/otSY9hoar4O6lD6ZPRdvR4r+9SwBMQMHxXDaC
	ybhwN0LqUwpU0QyYYU1w/deR6wUeQ8n//ZZBm3oktDHFftZXhursyFXPkk/pa7ru8PFrolaRPNM
	5Dfl5hE/jsANCGeVwv2k0jSV3RR0pplkNQkxPvmRmVA==
X-Gm-Gg: AZFdTZd10YxTDzNRgEP+yb9rGPIqnla+SjDyWUI2IrNkMlm31XyicolYE1dBRKBEegs
	ptmqO45/KjrJ5eIU9mu5hAiuMnu0WmAGSo9KsjHmaEWeNY8RwXaXMDDeMJqCDc10VnVWob4oI67
	vNxUZVcNTEyh+bjMyTEG1NHMKzX77lx1KBT3c9wC8yPExlVUc6ZRUNhsJwIIFkl+4ewFD4BscgY
	yRG0gyPbJIxQFHRnvqUW25gCwwrdM039LK6Z2u1c+tqdHzp4ez9BXata1Zoe3os2Xh88qANRgtb
	AMukE3FEcroujwLVdYc2UtF35r/jtPER0Yzu7mLBUPezhvT8Vg2ZYnKdiXolSua4daw0J29f3Va
	Aa15EGMaSeS/F82QCJkhCqSouFgxJVIsLXJ1bWak7M6CqnVeR9RawTnt2bnXJNydbmsTrNGGijY
	g+5vKqWx/b9/FR
X-Received: by 2002:a05:690e:4510:10b0:680:95b3:5fe5 with SMTP id
 956f58d0204a3-680bd5abe83mr477860d50.30.1797513950152; Thu, 17 Dec 2026
 05:25:50 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211143522.1625424-1-dario.binacchi@amarulasolutions.com>
 <20261211143522.1625424-3-dario.binacchi@amarulasolutions.com> <179732852525.298758.15646485013440395581.b4-reply@b4>
In-Reply-To: <179732852525.298758.15646485013440395581.b4-reply@b4>
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Thu, 17 Dec 2026 14:25:38 +0100
X-Gm-Features: Aa3M54rRRQBsd2ADBOgTEsUOprZIFJ0zFDHXNXT0RCmxvVqYjmvBsa6wRJhN8FU
Message-ID: <CABGWkvpkJf58W5N1kEYr-yNKBRoPbi5JidjSr=YrRL=AYSLg7g@mail.gmail.com>
Subject: Re: [RFC PATCH v3 2/6] drm/mxsfb: Use the bridge connector
To: Luca Ceresoli <luca.ceresoli@bootlin.com>
Cc: Maxime Ripard <mripard@kernel.org>, linux-amarula@amarulasolutions.com, 
	michael@amarulasolutions.com, 
	=?UTF-8?Q?M=C3=A0xim_Pedraza_Padilla?= <maximpedraza@gmail.com>, 
	simon.holesch@bshg.com, David Airlie <airlied@gmail.com>, 
	Fabio Estevam <festevam@gmail.com>, Frank Li <Frank.Li@nxp.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Marek Vasut <marex@denx.de>, 
	Pengutronix Kernel Team <kernel@pengutronix.de>, Sascha Hauer <s.hauer@pengutronix.de>, 
	Simona Vetter <simona@ffwll.ch>, Stefan Agner <stefan@agner.ch>, 
	Thomas Zimmermann <tzimmermann@suse.de>, dri-devel@lists.freedesktop.org, imx@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Luca,

On Tue, Dec 15, 2026 at 10:55=E2=80=AFAM Luca Ceresoli
<luca.ceresoli@bootlin.com> wrote:
>
> Hi Dario,
>
> On 2026-12-11 15:35 +0100, Dario Binacchi wrote:
> > The state readout of a connector is implemented by the bridge
> > connector helper.
>
> Even if you didn't need SRO, this patch would definitely be worthwhile! :=
)
>
> > Use it, as the LCDIF driver already does, in place
> > of the connector each bridge creates on its own.
> >
> > Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
> >
> > ---
> > The bridges used with this driver have not been checked one by one
> > for DRM_BRIDGE_ATTACH_NO_CONNECTOR support.
>
> Thanks for clarifying that. I'll be glad to add by R-by when that is done=
.

Done. As far as I can tell from reading the code, all bridges
connected to this driver
in the in-tree DTs handle the flag. I only tested the BSH board
(samsung-dsim and a panel).

I built the in-tree dtbs of the SoCs using this driver, overlays
included, and followed the graph
from the LCDIF. Here are the results.

Forward the flags to the next bridge:
  - lontium-lt9211
  - lontium-lt9611
  - lvds-codec
  - nwl-dsi
  - samsung-dsim
  - tc358762
  - ti-sn65dsi83

Don't create the connector when the flag is set:
  - adv7511
  - lontium-lt8912b
  - simple-bridge
  - tda998x
  - ti-sn65dsi86
  - drm_panel.c (all the panels)

Requires the flag:
  display-connector

This shows the relevant lines:

  git grep -nE -A1 'drm_bridge_attach\(enc|& DRM_BRIDGE_ATTACH_NO_CONN' \
      -- drivers/gpu/drm/bridge drivers/gpu/drm/drm_panel.c

I will update the note in v4.

Thanks and regards,
Dario
>
> Thanks for converting yet another driver to the drm_bridge_connector!
>
> Luca
>


--=20
Dario Binacchi
Senior Embedded Software Engineer
M. +39 328 0625246
dario.binacchi@amarulasolutions.com
=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=
=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95
Amarula Solutions SRL
 Via Felice Cavallotti 25D, 41012 Carpi, MO, IT
info@amarulasolutions.com
www.amarulasolutions.com
