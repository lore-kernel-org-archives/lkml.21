Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796608462;
	b=csMIc3xf7HNqGNPC68SOGnk/BNR33jkbkIqjmXr4Jj56enrFTNWrQa6tshCAbOcHUJg/
	 k1Sntmd8lDBnYsDH4Alakm62QD7md6LoMsgesXRJaznt9KCmq6mloaRSgf5d0ZvhKpJZv
	 bXIvXlxRsO6SugjkdUsYDkM4jNpdwV7ZfFEj5Rt4IfZPvgUTQou79LUjq6Cd86YN1cH0V
	 R7bK66Y6LXjmHgG77ksWrRmXzQvqbGKcPzVlkXnKkw+xn9hmlaSZYO12UiMg9H1LwIycq
	 rY1I7laaKuYEfKP/eJoKFZlklX1DTDzt+uzTlYHUlrJowxoqMCDjbixpcnpoj+1MW/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796608462;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:X-Google-Original-Message-ID:Date:From:To:Cc:Subject:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=sn9k9nl/3eHRVQEK/oZZhh8kNZ7EMGzrCSlAF8EQToA=;
	b=Nez+FnQiprmb36aipFXB9XZrp3W12os8Aa3eoFwoQR6DZ0gX+bZJxW9aKp4S7WrmaXmn
	 BK8XUBW3J+cbHHM7pUfuC/rbB3W36Lp3s3hkJO7hUC0H7CDifcw5NvwBM4Qd7a0KaL9Pk
	 rZlkO2J7vKhzN21GVE5SKNU6knNz7Nx/2/NgetUqMRJGTDjBYqz/vtzlcln7OZdlCWQFx
	 dNcHmPn9vv2T0TMdq/U/z4k21HkF/dYcmPcGnvoW0g/S0vQWOmMDCGQ6YcynDxzDinHVo
	 Krm33hXx2mXGY9jGi4UU16oSHpLG7pXH4P4+UGySOa9TH1cseSc3aaPwgdzfOC1bdtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vYYmcL3f;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DF67606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 01:54:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DF67606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vYYmcL3f
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso23556955e9.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 17:54:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796608461; x=1797213261; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:subject:cc:to:from:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sn9k9nl/3eHRVQEK/oZZhh8kNZ7EMGzrCSlAF8EQToA=;
        b=vYYmcL3fXyS8w1ycpR7vnuXLp26WyO7y16lugF+r88NNT3+RhPWO+Vd5Tnz/3hYR7z
         XKNXeL1678ezjFSUjCGqfiwZM4gLTnLZTqntNp8UsifeiMUbJIk30G43zDVghQr9JgzJ
         5XtLWCCKvWyE+l88K0fvu6OmP6YLXWbEAlgWeDKwm1T9g4ZiOC1MaCxKgE+0U25Mvh31
         qdqVopx1KdO6mPPpILZnxD8SBefuPZl1Peu33tlN66CDlvQx0mFk7RHsnXhAj8o1/WzW
         0L02LCPrT+SPDVqTbOk0Jx5e7AUfgSX79za6hy0a+j+5cafLfSYRqosqe5MOn+zkeAFr
         /H1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796608461; x=1797213261;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:subject:cc:to:from:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sn9k9nl/3eHRVQEK/oZZhh8kNZ7EMGzrCSlAF8EQToA=;
        b=GXUxok1HnmpS+sM2EdLrg4kP9Rx3ucGe2ej0O3LlmcdhWDvpwI//a0imYS/j90zZn5
         2O5fnI+57p6c9/29Q3wts1wCXTDvLpPsUMDd4aB4mFCjUTQb8DMEwnh6CMg8aYI3f9FD
         CQEEr7j6FdX18zuAyaZKz4DbdKGL/j6QVymoHE03jGcmOuaMg+5cbWBYjtDK9u2weDgZ
         DABjIYiOf24iLficGRcj/AWkH7c2W25S6q9AyVca0nJsbV46kMX/SWmWoSBmxAGQMEFF
         9NT4K7zGAbuGSYqMiH8mGxtgRtAkAJEXZs4lfVHcCm2K7k5jnKiNrbEXqt9TLU5SXTiX
         vlJQ==
X-Forwarded-Encrypted: i=1; AL+hErFDlfu3VbuR3az2QKHoWDIEq29HH0WQoX3ZaXMidkwPNHqzs3uqGRHQsPzpy3f6Gk0U69hKvxNJuEYSVtc=@vger.kernel.org
X-Gm-Message-State: APuU4Z//Y9dFmgDcJAdALX/3dKIXCGIkL7ReculMEW8aNV2YjjwHnFuG
	BJk9e2QW3iSZ9BSeEVaB0zApHdlhp4+qhCdbaCGo6qKP6HAnXGXqKklb
X-Gm-Gg: AZFdTZciW3g5VBjPQ85+uXPjHJXyDg7TK+LTBrqCahktjX4tmG6eotE1o2t3407lKYR
	IZ2aY/huF+pw1go6+i7m+pe+axya9qFGTuQnwdc7d9dSLMM55oHGmkNNS0ktZfg2vuoJWG5BLMP
	jfowI1ZFvsPNspyA+BFCa/RDFbxobzlBT/Ze+XKayUmCkFnPve+Dg+xkRpMf7sF1yYbnv27TwR3
	rvjw2d8VdDqeYWj60EBx5oHNtKU2/17s8NPq8I118gilmR87M85A4XzUP99UcgAQtigmV7+BMXU
	qY6/7zM2ZUvE+/Sr8KDPHbkc52+cXEWQMg1x0hkSY58tYcjEq58opoQ9VAcZGsTk7Li2rvEJVFA
	5RmQpS5Qm0OrxzF94KGk7s4CllwI4UZuaQLOpuzHmrY9AIFJSrJQQPH4Yx8FRdc1ADRO6pP0ysJ
	hOfPdLy5Beczb4C41dtEciGMPcxjC0mhtvLpKaySZFYSii49/cMw9qSkpDAcwiYmtDp6ULOY2n9
	520b9hBzgSqTKizxRVrSeJ8/Xo8dIugR/tHcItvc2AkanZJ4n186vMSNMdUFysHM6NR09fX9yQV
	stHrQ9c7/s86mlkBmK21vzs0cH07S5sHxd83kJyogkEgyAsNa4lm0OmH5LhsoXtrqCixgdLoUef
	VRNkI/dldMCmgY/Y=
X-Received: by 2002:a05:600c:c104:b0:4bb:e63a:eb62 with SMTP id 5b1f17b1804b1-4bbeb8f592emr145052125e9.30.1796608460566;
        Sun, 06 Dec 2026 17:54:20 -0800 (PST)
Received: from Ansuel-XPS. (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2a0484sm251505245e9.11.2026.12.06.17.54.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:54:20 -0800 (PST)
Message-ID: <6b1611cc.444c8bd2.3cfe43.745e@mx.google.com>
X-Google-Original-Message-ID: <axYRyHTeNbkWrDgZ@Ansuel-XPS.>
Date: Mon, 7 Dec 2026 02:54:16 +0100
From: Christian Marangi <ansuelsmth@gmail.com>
To: Qingfang Deng <dqfext@gmail.com>
Cc: Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Daniel Golle <daniel@makrotopia.org>,
	SkyLake Huang <SkyLake.Huang@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Joris Vaisvila <joey@tinyisr.com>,
	Ahmed Naseef <naseefkm@gmail.com>, linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH net-next v7 7/7] net: phy: mediatek: add calibration
 logic for AN7583
References: <20261207013537.329845-1-ansuelsmth@gmail.com>
 <20261207013537.329845-8-ansuelsmth@gmail.com>
 <CALW65ja+=fk1hcEQn3fqdoywNNGJu5etAYzj5cAu30N2FC6+oQ@mail.gmail.com>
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
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CALW65ja+=fk1hcEQn3fqdoywNNGJu5etAYzj5cAu30N2FC6+oQ@mail.gmail.com>

On Mon, Dec 07, 2026 at 09:51:03AM +0800, Qingfang Deng wrote:
> On Mon, Dec 7, 2026 at 9:36 AM Christian Marangi <ansuelsmth@gmail.com> wrote:
> >
> > Similar to Airoha AN7581 Switch PHY also the Airoha AN7583 SoC
> > requires dedicated calibration and tuneup to make EEE correctly work.
> >
> > Airoha AN7583 differ from AN7581 by having a dedicated table for
> > calibration and additional EEE logic tuneup.
> >
> > Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
> > ---
> >  drivers/net/phy/mediatek/airoha-ge-soc.c | 231 ++++++++++++++++++++++-
> >  drivers/net/phy/mediatek/mtk.h           |   1 +
> >  2 files changed, 229 insertions(+), 3 deletions(-)
> >
> > diff --git a/drivers/net/phy/mediatek/airoha-ge-soc.c b/drivers/net/phy/mediatek/airoha-ge-soc.c
> > index 86d675cf80bd..e50eb2957a17 100644
> > --- a/drivers/net/phy/mediatek/airoha-ge-soc.c
> > +++ b/drivers/net/phy/mediatek/airoha-ge-soc.c
> > @@ -160,6 +160,106 @@ static u8 an7581_zcal_to_r45ohm[64] = {
> >          52,  50,  48,  46,  44,  42,  40,  39,  36,  35,  32,  32,  30,  28,  27,  25
> >  };
> >
> > +/*
> > + * 2 chip revision
> > + * TXMR or discrete
> > + * 2 MDI type
> > + * TX AMP test/TX AMP 1G/TX AMP 100M/TX AMP 10M/R50
> > + * 4 PHY
> > + */
> > +static int an7583_tx_amp_compensation_tbl[TRANSFORMER_TYPE_MAX][MDI_TYPE_MAX][CALIB_CONST_TYPE_MAX][4] = {
> 
> Nit: You can constify all the arrays, if they are not modified at runtime.
> 

Totally but that adds up to the extra long define ahahah...

-- 
	Ansuel
