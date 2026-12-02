Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796228404;
	b=PnjevIpGsjCFivxp5CBjndfWp4LPgBVTCOL4oztqXVSsSjw9cSdiwtbIQyNPKrSZ9d+5
	 cG9uNEwJvwGBS55EqrzCLcVkuAvdJ5lz0/pgEWf+KX2RXcpNbm56ka00fEUxEvIE8iFhy
	 QhSE6wtMCnLClGphIq0KaRAHObLu2tZALypoQdR5D501XxoGTI+DJnP4AF/QUtXWbitZH
	 eOuPmRRPzb0Dh9jBoqwwomzS4yq6AmxHl141RCwoWWZxbtQsjL5B+Ld9BBkwAjzD/dW/R
	 FMrQhAUzAbb3qThtzy2ryT63yAzY2f8VME6iVQOX72CcpTz7kdoPRsuOSYE3+H2BwOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796228404;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=RYBW/0qT5gsSVT57rPturEhLPcin6bg7fir1hBPW7Uw=;
	b=EgqhglvZaPHBRHv+p+3qznSVeb7iRrEVIK5moV12uzem5PVRqQmTxifyIsTqobgFo4gd
	 dIjqjYM01tiQtjmVM+ptOKpwWhXI8mmqofuOkZV8jeuYNOiyZorFsLsziT8/r8D0+bm4R
	 h8yoq9U3C5zIQp9FZzEe3C1GT1+BVLd00WmzvrDH2riuZ9v7dxDbgb2ALdHRSwTbfij/E
	 zYF476rajs9+tTipCwXfoPMYF3cxrb3qnHZfQzx8tWev8+0i3IfgV24aX2MBCMQIO20Ce
	 JdR01l8/BK2bxDsrDb+SwCZN5lxT5I+7y20a6gS044/AiM64pMEhEzizFkF/1jaCGiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.177
Received: from mail-vk1-f177.google.com (mail-vk1-f177.google.com [209.85.221.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43C84606A330
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 16:20:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43C84606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vk1-f177.google.com with SMTP id 71dfb90a1353d-5ee3e658c72so7185198e0c.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 08:20:04 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796228403; x=1796833203;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RYBW/0qT5gsSVT57rPturEhLPcin6bg7fir1hBPW7Uw=;
        b=e593gE9HmuqrQ8WaIbkuThd1uUJ+/YIJQc3eUX7H02qErvB7Xb6gd5U7l6c66WmhH5
         XX8jzdepHHT3u7KUtqevrIOVm8HUWUdCqM/LiXpNejNOTK3vx4NQPHT4LIPCMSHHkfdF
         d5aC1UEYDCthPVMMHK89WnVhLbn7Cc+oD3Km8naf0YyC7LHZP8F0iA3orQCSSYe6Xz00
         auPci8XZNJYKZiBVV4Et3omK4K/8mRaKHiI7EB6OzmWUBo2w1tWCRZAVOS9X/9IyeI6d
         oxFgFbwQM8u8xPrB1+JWkJi/NDgDWcSBuJGNofx4UTFtiULPHX8iuVhkzWsl2WW9yoXR
         sl3A==
X-Forwarded-Encrypted: i=1; AL+hErE1B8Z84sydDQbCNWYxMtoEkJmNNqp5HrhVYT+SL9F6b02vCdHmuif6RC9XLVDjnTtR9OWm29QdSsqg938=@vger.kernel.org
X-Gm-Message-State: APuU4Z+qV/Aviku4xBQ1AYJcTKv4BbkrCPkYCkod8K2Atqsc1NgA51yM
	bLLozuEdwzObPdJXBjYKTvP0kYa75RofycIJvfOEC7Bpa7+3vidXB5nURSe7SMvh
X-Gm-Gg: AZFdTZdcatysgdQhc6appb4RnGHRHlxyzCz9ZR0OhKaovDB7Ih2Mj/TWGscmQCSsExy
	lTvRhBTc5R2MzA7JM3XseHDVQ8idBcP3xpvjIOgYxz3cKTsSJMM23j4FfUE1bPnCB/B9I8oviJX
	r+ryrAZvyC8zonRIZjUxk73Odnpd5CdobOKpc3EZjWKedTBo4/tojx+vhI1HhChf+d9vvrVRpvF
	yizSof+okOaqz3Ljci0uJ64PAK0YJsYPGok/TqqTl+pvIVifeQuF+PDfM31xqUiNDuDlUE6za5J
	DjSc+gYf1VisJ70Fv8Xp1Hw2VL70CJeZ3WE3yfnOIU6YSkmbAn2rhyrgz49dyG1w/glfEk9Kn1K
	0enG4Wgh8ubfxRMVl93HpZMswCQBn9xZepU5OKT4+b+Abfydx+e/GVUvrCTkKte6aTRF6tJZ6k5
	5OSKPXrU/KJLNB1GBjTaDpJ2GW1tqUbsuOXoMTS4nUz7cvsX+ZCI5izUY4QsuUGiF4HDYFLfwLx
	amAZ+whueZjHVacYN8w2P4OBI0/XgYWob88Oa1Kl44c+MLCX7o13qv1lQ67r7vARoXBQlAOGQpw
	evTkkKes/7annSDp36C96buDb/gh7YvZ2oxejzfdUpJurLTIViLqBCQN6Snef71sbxohRmUlfLy
	/PEgjp+e7NSGt7/k=
X-Received: by 2002:a05:6122:4687:b0:5d0:1207:b693 with SMTP id 71dfb90a1353d-5ee8adf6ba3mr29479117e0c.1.1796228403360;
        Wed, 02 Dec 2026 08:20:03 -0800 (PST)
Received: from mail-vk1-f171.google.com (mail-vk1-f171.google.com. [209.85.221.171])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99e6e08a02asm41201316241.11.2026.12.02.08.20.01
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 08:20:01 -0800 (PST)
Received: by mail-vk1-f171.google.com with SMTP id 71dfb90a1353d-5ee3a3d281fso8287670e0c.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 08:20:01 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFeRNZKfelUh48R3s9/nv+yFjCClmQ99dMw5x0F2QCz+tj6Ieee94kj+XUhXFA+lxRXXi2rUhtMJ5mcXNE=@vger.kernel.org
X-Received: by 2002:a05:6122:3c52:b0:5ea:e179:326a with SMTP id
 71dfb90a1353d-5ee8af0e017mr27488647e0c.12.1796228401302; Wed, 02 Dec 2026
 08:20:01 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260929124829.237997-1-prabhakar.mahadev-lad.rj@bp.renesas.com> <20260929124829.237997-2-prabhakar.mahadev-lad.rj@bp.renesas.com>
In-Reply-To: <20260929124829.237997-2-prabhakar.mahadev-lad.rj@bp.renesas.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Wed, 2 Dec 2026 17:19:49 +0100
X-Gmail-Original-Message-ID: <CAMuHMdVGrokudqa=xrKH=c8gS-yQ6ZT+M1pL9MpyEtD4Fh4EOg@mail.gmail.com>
X-Gm-Features: Aa3M54rDJs6uQxMtPscoTdnUDSq8OwonMS6-D4pLEVGrzgyEurR7s5I7gSZKZ4c
Message-ID: <CAMuHMdVGrokudqa=xrKH=c8gS-yQ6ZT+M1pL9MpyEtD4Fh4EOg@mail.gmail.com>
Subject: Re: [PATCH 1/4] arm64: dts: renesas: r9a09g057: Add ADC node
To: Prabhakar <prabhakar.csengg@gmail.com>
Cc: Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>, linux-renesas-soc@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Prabhakar <prabhakar.csengg+renesas@gmail.com>, Biju Das <biju.das.jz@bp.renesas.com>, 
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Content-Type: text/plain; charset="UTF-8"

On Tue, 29 Sept 2026 at 14:48, Prabhakar <prabhakar.csengg@gmail.com> wrote:
> From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
>
> Add the ADC device node to the RZ/V2H(P) SoC DTSI.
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
