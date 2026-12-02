Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796227344;
	b=J9Grvo5GqiuYOEznxcKknFLu/biaWY2HYQ0zDBuin9VStNQ3lCFs0aAnmPaFu4YYrvFm
	 7oDf7VMRKpv83eK53g1fLNzVrYpvYubAcFJkcGBBVEhCTQge7xrWW2LXTTaIK3S+6VZtP
	 TRvqSqgmZan8RaSdhfES4H4vws75jmKkBqdKSv64DlwNlfFFkg54rzOO8Se095dVJR7Tg
	 Jo+MeClZWJ3FdKKedI20AOPngrCJfwHeoJfdSKsr2tJlN/fXbw4ErCcy1vZNj5PtB7HkM
	 693QHxHt8wSjLITVM+QrZkDu4CqR9SOU8OXnfgGv+AMaGG+P+WEGS6j2EM7ScFkZuhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796227344;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=U905Buq3jNvM1+vdznA4mZQW9AM/blTNvhYp5HQBFs8=;
	b=M6bTZm2+1yujjo1EozumSakcy1Z6RGJXedguZUt0WwscrtVjfM9lmERiDXugDMsVMX1p
	 MbInVpffN4rM4yXtT584MwQPX5QG+CeyeuCVbo4Quc0aRdGzeN5Kj7ellM6rvMzaCrf5G
	 RRM3MLtAel4ESUMKawKFcaOgg7fFuA5W/Nu7NbiPGbVHKf+JIoJ9QUkXhZYl83mEqafOz
	 GN9xxK19WRKdpfEz6Nsbm/zVe7xtRQOkdOhxTWJnt5TfWdC+TMpdORH9JdHLjTyivIKIH
	 eHJxcPSgTYsI8BnZl8XqcG0K5WV2+IiAQ8ZGmOIY6CdNkhGCp8EgW0HEYhH/6O42R9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.222.48
Received: from mail-ua1-f48.google.com (mail-ua1-f48.google.com [209.85.222.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F40BA606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 16:02:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F40BA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-ua1-f48.google.com with SMTP id a1e0cc1a2514c-9905d61449cso3768391241.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 08:02:23 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796227343; x=1796832143;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=U905Buq3jNvM1+vdznA4mZQW9AM/blTNvhYp5HQBFs8=;
        b=gNaXMkgU5FxC8fJ7AeMRBW94d708075qhQdwj/yDH9a6S9Rd40QW/CIH1yvZjKSX0i
         HjLSgy1xbqyjm5Rmoh0cc0veKKlZ4W/LxDgXHgRmi8VGHlPY/xsZzCsuJat1XwVBypnd
         mb4ulpU6wBKH0meeGFZvuYcKCnR3v0v/oNotxf2TDxM3M25Yu0uhLg8xXQG5vb8uJ/5f
         7rSg/5gOILacw56LJFBA4kiRY65eXuy+kqi34ThLZ6yxwcBQ5rbVxKK3OWUEsccx1jgq
         LXMpbTNhzeHR9/e4BPaaoxro6uC+HGSDadd2aW1h2xDP9jE1zxrSZit+PqRHDZ2750DI
         l9CQ==
X-Forwarded-Encrypted: i=1; AL+hErFpwbvPiik34LgWdmMnocxJKTtaBFDMRMNFPg1ueXv+CQi5sl3L8k/NQLPir5Bj3pL1BQzNTQSO1nhjs4Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ebPU4h31ojhCs6LhLl3+3DE+YUFDX6ywZ10TzFuo8rB9IGV1v
	Dq57OH6L1JtcHcE1mvUzEexHXIwM7nBnSGrH9t8yW9UUziK+LSz9QLRkwGFIP17f
X-Gm-Gg: AZFdTZevXBTfQUu80pQWkA2xjxIpEFelLdERigWVti8c6QvCTXTuR/SX4OVZJKby8OU
	53ButBIp3RnLSquwfsYjJ6IyhgBAay21kN6dyvkxt4bwmp0T4VAFyzCdboVEf16NOKxxaj12VU3
	ILS9X24GnrfEOw8IFPzpMrYBnCjrMzxgH3hfWwuYMpI2mpf2Iw7ozBSicKfTKuMuuUfYvuYWObo
	uzYquWwS9IEieCqnMBKtNTlmbg81dWCbFQmYdSMWgkCgwgXSt1i2dpmdnQM8an/4/yU/znOzQ/r
	toMPoP+SceUHoYr11aF8l2kzSZkAWqqNZAk22TQrVo8V/0+lo8X9FVzsvIllY4Gms7K8nx0afBI
	9DcYYQ5QTiJkOS9aW5zCK8inHMN7YeCAYqDaAn1IyEo7k8jb2ztO9be9+7FoCSXV7mgtMWexVJN
	G51alkzFxoYdjKIzEyy2uXBcnJHRtLnXhj3rgrZDT+Ea9leq+E9HX/pFvgV40XAwnu42B0RQ3aE
	v4bwLsIzjJVOttPhi28iCyBdCNL588dPILaDSprpWyAcsbdronfAzpOrHylk9+8wJ7A8fJ/6Ual
	dAJ19JeqwJkOi0/FlMq2I4v3UwxpKr3JsRoGd+9DapLgGht479mFhKmYme6mdszOJgAUkg==
X-Received: by 2002:a05:6122:46a8:b0:5ee:5a99:1f1e with SMTP id 71dfb90a1353d-5ee8aeb4d48mr27235927e0c.5.1796227342840;
        Wed, 02 Dec 2026 08:02:22 -0800 (PST)
Received: from mail-vk1-f178.google.com (mail-vk1-f178.google.com. [209.85.221.178])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5ee8b5a8fd3sm40321006e0c.8.2026.12.02.08.02.20
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 08:02:22 -0800 (PST)
Received: by mail-vk1-f178.google.com with SMTP id 71dfb90a1353d-5ee1e4e3abcso4752112e0c.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 08:02:20 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFI0nbRXamabhP5Ken6xksilxUEAHkajn6+arOqazJMI9xyPwLSE5p0ClFqxu16ddx06LBTF5zql38P59A=@vger.kernel.org
X-Received: by 2002:a05:6122:628b:b0:5ec:e6b8:eb94 with SMTP id
 71dfb90a1353d-5ee8aefcf60mr30804286e0c.12.1796227340552; Wed, 02 Dec 2026
 08:02:20 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261009165710.1320233-1-prabhakar.mahadev-lad.rj@bp.renesas.com> <20261009165710.1320233-3-prabhakar.mahadev-lad.rj@bp.renesas.com>
In-Reply-To: <20261009165710.1320233-3-prabhakar.mahadev-lad.rj@bp.renesas.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Wed, 2 Dec 2026 17:02:09 +0100
X-Gmail-Original-Message-ID: <CAMuHMdWjRQuo-uco=pU4cAroz++pWL20inzk+WmDKevVZgZ+ng@mail.gmail.com>
X-Gm-Features: Aa3M54q7XENqv8RtsIAvDuvgxcA2F-pinjxMmC4ZAzqf96tILUWtMP6LaPx5Rgo
Message-ID: <CAMuHMdWjRQuo-uco=pU4cAroz++pWL20inzk+WmDKevVZgZ+ng@mail.gmail.com>
Subject: Re: [PATCH v2 2/5] soc: renesas: r9a09g05[67]-sys: Instantiate power
 sequencer auxiliary device
To: Prabhakar <prabhakar.csengg@gmail.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>, Magnus Damm <magnus.damm@gmail.com>, linux-pm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
	Prabhakar <prabhakar.csengg+renesas@gmail.com>, Biju Das <biju.das.jz@bp.renesas.com>, 
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Content-Type: text/plain; charset="UTF-8"

On Fri, 9 Oct 2026 at 18:57, Prabhakar <prabhakar.csengg@gmail.com> wrote:
> From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
>
> On RZ/V2H(P) and RZ/V2N, the SYS_ADC_CFG.SY_MSTP_ADA bit controls the
> power state of the A/D converter. RZ/V2H(P) has a single A/D converter
> unit, while RZ/V2N has three units sharing the same bit.
>
> Instantiate the power sequencer auxiliary device for both SoCs and
> provide SoC-specific auxiliary device names so the power sequencer
> driver can manage the shared power state across the ADC instances.
>
> Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
i.e. will queue in renesas-devel for v7.5.

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
