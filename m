Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796301410;
	b=jrNtrmOAIdDqcc5mmS/66myjTiBbrnQQ/qQjoM0mW6ckQi3kin5pUT/xtVa2xkHYntBr
	 AerRZ8U0/8Q8Bfwc+j9s1xgxOaQKt9h+TNMY/apARAaDR/8tfPFVe5ydCwppQ+2Cw/MvT
	 aJYs3Cr+d4I/XsDjsS8YIYW2JeShF1FronMye1+JTqUnZRzfd/mjL881VIK/uRlL+IrQe
	 0uG1Lmr3kniHBPepJXuCyhG+cxsyBN1CyPnPw+eBsREULA1KwXd5mThWRkNAiGZ9pwiRc
	 QZmcmBNy/OX8Kqwd+sNlhex20Ygy/W5fFsLc4VNUEnOHA68C+Yyb+TtDBlaQrT0qZLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796301410;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=HGhAItXnAuEXgkA3WA9ZMToDMDVovvmdof3HJiNddXs=;
	b=OJbyJU0HI2Heu7i7W0F7iSSV0LQTL6dOUwa8mudDZr6fvZLhDYYIpxe7NBLblmSPZ699
	 5CdQlGzmDyuGadY00xoYWCM87xoNo9dCVrPhQAjhqP28DuGH98Kl1ldVgWwfrz2ZlRonp
	 W1fE1jGmkzNJxButSHverSmnB/fMOgwnl+qpZg9sycuxCf7XBlFedTVOBeEp7scB6HCKs
	 d9EHzujbUlQpHRPkDTXwcM2/VcX0BmrwoJbNddTV/4wnlpfmLiXoBLol16ZEc5VMB5Bwi
	 hLXjlXg43zAUV+DfnPo6R5+nsMUkcOKY4fO68l+swIudAKOwM96b90i73lCxuDpW5jQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q+vDXahc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37645606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 12:36:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37645606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q+vDXahc
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-949680e6d82so1472156385a.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 04:36:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796301409; cv=none;
        d=google.com; s=arc-20260327;
        b=PgIP3oaDGyKy38eIXFJ8cA/qvDgi205tLfToEA4jzbP0I/8b/Qim71zbviXgcwadk4
         VPsJ/FLC1o+ZaXLCWQPCKuZeYcAtu2UHz770BKsgKMeiR6vdrU6SuwM2uh0m4fl+HW6Q
         isSbahNSxHbqv21wZoZlv6M13+rI7ivE6YOiQuksJ6gcckju7/Hcodv3eh8cDC0aLX1q
         gZbnBbK+6snhTV5LVbWZwInTU5XtmMXIRKWEXvfcyizvctKrIED8ry8n9NX8ku73vV/y
         pcB+ETeqfcKNB7eeSQM4rK0m3/7ovR+HJs1i03bpMbPG/+Dwsckry4svk8CZrX9sTj6Z
         gcXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HGhAItXnAuEXgkA3WA9ZMToDMDVovvmdof3HJiNddXs=;
        fh=+gzWn4Mv4PR5Obi5qNN2gQV5em3qjphCRWWYpk40fZ8=;
        b=JXQYqozxWdcjkxKCD9hRoLlowiRgvTaoZnj7n0AOCZhIZ/zHusp9sDKNLiN09HScrJ
         9I3ebSvVEhsmgoKyM06/0uSJhPqV4PkvxGCNdsmz3o/PHh4mr9ToCRvvBmVkEPQf36RM
         F3qfv9XRdFVtHZBn82DOWFAa34ZGM+VjV3MpJkCBekn29ZRj8XX3v+LXM8RZcTslomeq
         PVjBwHeGHYJEcbmKRrrTh/ZyeKO7ibv2NQQneY/RCZZT5m+uGwupnzB0hMvZg9Kail37
         gIiWpFE47YDPxrSlz7+cxOrB3EPquvqOrHDiElrXtH0N5ORSgZoa8lz+kLEfYjNIu93X
         KlUA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796301409; x=1796906209; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HGhAItXnAuEXgkA3WA9ZMToDMDVovvmdof3HJiNddXs=;
        b=q+vDXahc0At9fVxwqeTstf+12r5atl53ruJkMEM8353Vb0Im58JV+gXX8bqGzwP4p5
         q9SgReLOa9akydnwptoM7jbhGYxBMQxW7gXXruW+0l6MbDXxNFMsWR0gFulJLlDoxXx4
         /uW8frDWX8rfiPZ+o4qz2uhq/yPCeJ0C7jxTkOoLjiFAVufyPfnTpIINCpl6e0cjvIo1
         s9fRk2MS615EbOTGN/qDfBJlPkfO1Y3KTCOLYsLYCUasThjs/OCM9chR0eaiM/kkd1Ed
         E5L8G/vgkS8L03cld6wRvczAA3/lUjOtM/MKhmHJlyEVMzRQoz0hPeTHzXfx7t8WcL8p
         FI7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796301409; x=1796906209;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HGhAItXnAuEXgkA3WA9ZMToDMDVovvmdof3HJiNddXs=;
        b=LEvYXNjPms925VEeIlcKQPRaQMYx4z/qiS/kewihpUkmPJ3W70xc3b2YslXvC30Ngt
         v6NRFtUBe50HRjz5PKKdxdSy6EdGZ9GAR2tCdpCRX19/zOkJndtT2FZ2jPzzwjblNk6l
         9vcEhekhZmqYlI/eH+AKodo3G9enqrQdRe3ZxMUEvnf5td8c0BUEs3nMby4mdtkOKDVx
         W23Ww78IeRxUzuXt+M0FJMPZMo9YsTYmMuoyrC+MQLrYkHA8sJFQ5Qg0WxWiZ8Nzw7zl
         SD5WCfFPlc4WS9k8eQbifBkl1fJYScU1rnHcHGiFOHIgZ95JYNW68Dj8W9BuqJkV9lCG
         5b/g==
X-Forwarded-Encrypted: i=1; AL+hErFsGkvIv2hHct4o481ZaCXCxgMlpSkmxiOdtb89gMV8LlH00cQI6skjrVxVfMxstnEg4stUwkiELDcoSsM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/udqI6y7AnWBtatQRsnpEu8H3Qu88xicKcIMbhuWCdQJQ1JqwO
	RV6ROH3r3S8FmTqhSc/WdbV2nGfGSNvcXmMOc5CQ4McqSxltVHXvlb39wvoijluiVrMT5fawbaP
	fyiKtEm7+F2dzmzriY2hG1F5Qc16HSzA=
X-Gm-Gg: AZFdTZfkgbO0vPa8QGVSvK1FqDqcfIyi2iieJMzjDRnF4dhzuF08mFg85R51M31uQ2A
	5cVpJHSdY0wxFJig5xHRSRZRHNCRv9XmtzgOBd3bimD0PDVra0D2Pt8J7tRx3CHwaPRUp2f5ICm
	b8Id0wKCXlLF6dUG1eoSUMRphf0pa7U7gQqzw7qqOxAKCVM9U9gq57+beYmDNeATfA+BKfoUh6G
	Lb74Gp9OAvRsp8OAdLKKW9qI7yYuR39RDYJotILd32gw5VgJkxslAujlf2wTemdBwnj8wT1N55L
	yAGf7gFvwpDSGGbE9GhJJGRyntUdrVb7kJbypECrSj84n9vPz8LtLHDuATB56gdpvYtSwso6flB
	yvZpgAj1puTOQ9/Bh0Uh0LC0cHzPpFyLo7Vbzrg==
X-Received: by 2002:a05:6214:430a:b0:921:74a1:7e1e with SMTP id
 6a1803df08f44-92174a17f2cmr608009076d6.31.1796301409244; Thu, 03 Dec 2026
 04:36:49 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261024110437.2851275-1-lakshay.piplani@nxp.com> <20261024110437.2851275-2-lakshay.piplani@nxp.com>
In-Reply-To: <20261024110437.2851275-2-lakshay.piplani@nxp.com>
From: Potin Lai <potin.lai.pt@gmail.com>
Date: Thu, 3 Dec 2026 20:30:09 +0800
X-Gm-Features: Aa3M54qNLCHoBUbKPSOcvXZ-L3J9n8lRf3x73GFl12LCK8umHUAEj_JwqlgjsWU
Message-ID: <CAGfYmwU85o1JWUKujGzCNDonv55w+5a6O9Y_QLarAzVWaz5WRg@mail.gmail.com>
Subject: Re: [PATCH v11 2/2] rtc: Add NXP PCF85053 driver support
To: Lakshay Piplani <lakshay.piplani@nxp.com>
Cc: alexandre.belloni@bootlin.com, linux-rtc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, devicetree@vger.kernel.org, pankit.garg@nxp.com, 
	vikash.bansal@nxp.com, priyanka.jain@nxp.com, 
	Daniel Aguirre <daniel.aguirre@nxp.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Oct 24, 2026 at 7:04=E2=80=AFPM Lakshay Piplani <lakshay.piplani@nx=
p.com> wrote:
> +       if (pcf85053->is_primary) {
> +               bool claim_write_access;
> +               unsigned int ctrl;
> +
> +               claim_write_access =3D no_fwnode ||
> +                                    device_property_read_bool(dev, "nxp,=
write-access");
> +
> +               err =3D regmap_read(pcf85053->regmap, PCF85053_REG_CTRL, =
&ctrl);
> +               if (err)
> +                       return err;
> +
> +               if (claim_write_access) {
> +                       if (!(ctrl & PCF85053_BIT_TWO)) {
> +                               err =3D regmap_update_bits(pcf85053->regm=
ap, PCF85053_REG_CTRL,
> +                                                        PCF85053_BIT_TWO=
, PCF85053_BIT_TWO);
> +                               if (err)
> +                                       return err;
> +                       }
> +                       dev_dbg(dev, "Ownership set: TWO=3D1 (primary wri=
tes)\n");
> +               } else {
> +                       /* Relinquish ownership (TWO=3D0) so the secondar=
y may write. */
> +                       if (ctrl & PCF85053_BIT_TWO) {
> +                               err =3D regmap_update_bits(pcf85053->regm=
ap, PCF85053_REG_CTRL,
> +                                                        PCF85053_BIT_TWO=
, 0);
> +                               if (err)
> +                                       return err;
> +                       }
> +                       dev_dbg(dev, "Default ownership set: TWO=3D0 (sec=
ondary writes)\n");
> +               }
> +       }
> +

Hi Lakshay,

Thanks for the v11 patch.
With the current implementation, write ownership (TWO) is set
statically at probe time (and defaults to TWO =3D 1 when there is no DT
node), which prevents the secondary bus from updating the RTC time.
In our use case, both the primary bus (e.g. BMC) and the secondary bus
(e.g. host) may need to update the RTC time. Would you consider
following the approach used in drivers/rtc/rtc-nct3018y.c?

Specifically:
- Leave write ownership to the secondary bus (TWO =3D 0) by default.
- When the primary bus needs to update the time in set_time(),
temporarily claim ownership (TWO =3D 1), write the time registers, and
restore it back to TWO =3D 0 once the update is finished.

This way, the secondary bus can update the RTC time by default, and
the primary bus can still update it whenever needed without
permanently blocking the secondary bus.
Thanks for your consideration.

Best regards,
Potin Lai
