Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796229115;
	b=rLv50vVY2754fVcPbi0wHGYMDeISibxTyd4oX+1LVgu+i9Wd/g/GVYfTI5brkN3BMHJh
	 om0qTByJ0PNbVclfB3KhFmVI8AeWlSNB0C6Iw/xYhA+xFBYLK10TJq19xTABqgufu2Xc3
	 HvoxuNBt92Kx3trF7sUZrZtdRGLHJZ7ecE9APWZr9WtMF1Wb0u9uBlM18zpInSAtzFpAI
	 zp7ChSyPI1LDn6vxa2V//hB1/5HZ/Quszks2yahpJRJP3YaaAhxV/C7Y2HosHqg37IXog
	 aZFO8xc08WO3YZ4hG+tGAmFYbkm39VxqnFA08eJ5r3o/aitakMP6i57WPwAYAxyjxcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229115;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=Cm8vzCA5qUfz7JPebVCJO+k42zylt5w2Vpuf4PUMniI=;
	b=kaQH3qvKsxAvrSvTGnSE00NaJyBqoszBpMcLt1/udQTf8iHoLxpdrnE+E7jztpkHVoXZ
	 2hqor6VugYOtsqCWb1svDpl3fwJvJR4pFlfjXWEzkA6Ri+Wa8ECZzdzxzYPvrifxZxVV+
	 lOVliKE3q6gXZ6zFxnUlOE8Tmvobm+LD084w+SQNOmFMzkAow2PmjY8aDVbG3begYaRSs
	 NISQkjvruw3a2NgSn6d8PCtrOatf7DF1ARVfrhdBtSTrA9vHqg209k1l+5ClnhlmoTyvA
	 PJZ6eAWzUEBxnMn5hErl1XOF6qyQ/M//LRmP0Zj4Lhf0OHCbcXn3/7j8IOCMo4fz7dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3006606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 16:31:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3006606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b2d14968c9so128923547b3.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 08:31:54 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229114; x=1796833914;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Cm8vzCA5qUfz7JPebVCJO+k42zylt5w2Vpuf4PUMniI=;
        b=xIPtkTE8B3y96VAiB8IjbAj7v4mZpnkLb80W7fWqKIEHJTaYISpZOBjdVHl/4DDE6f
         n3i3KlpTSdRrMlvxZBF1EbuU1Ipz0sju3Ns4NLegTmppzj8l5JejBhdSjjZ44efrX9+8
         65Zz8O+Miu9G4HQ56i7ABqLnnefDAuoRYhduH1GEP6z3WJAWl497Ifg3KacXl9DiymmX
         oRMnVxqgoTvfeLQ87fgdnrmLUS17AjESprg4wabiwF4kc1jI7AIRHVjfjyk2PCUgzHa/
         dFgLzGdxGCGx1IjUkH/A9dqCKOz99r8KtAGvy/OjJPumN9KkwXND3jZ1qSAFUy+u70Vn
         kGog==
X-Forwarded-Encrypted: i=1; AL+hErGTR7fvw+7N1CU6gmTeCPjytwPQ8ZvEjHV3gsFw6G8kZgg4vc/WrIdmUpwF0BMqK3x/w3N5z9HqRs/BF9k=@vger.kernel.org
X-Gm-Message-State: APuU4Z/SD6ILSdLCPsN4V580s8tlxy3Vb42mbxrdj5vumnux2roGS5lt
	Mlt2dk4mHzOn9GFXQ8xQC+3XriOWqfnWiw26BXRlgGYBm/VgNIgQCwa3PxtYtbL0
X-Gm-Gg: AZFdTZezaU3uQcRAQU9deoFyCHXHQy3kOZPx56cSXdWYpV2Np9m2wrw9yFvR7sh3ZH+
	xQqZT40I3t3d+Xetsi94vp0/941I9ARZ86fwhsxNCdMtByi/dmZ43qEdL94rZ+ZBfzSMDZILCx2
	O4afAgKLLbsHYsoojwNMcnWuGJJmEuDWtGEnXgwC9gyFtMMmVb+J4/LcAzF5uxssOl8FHdW/Op+
	+3psSBdYNQTmr8l7kTJXELd1VwhtqxsRurvL1OPZacsqHe3mUNSb9bqbXMeF6lYE+y4uSat96Gq
	0nM4fYwMu+0k+CNSQYV3R8rcAOjtLab5leM27W1kaelwiTkGG5hoIpoCQ5qqUJ28KIJjhlj726y
	6MgQ+iaTVjPJGcmm0bJdztPgU8pJN4AJnxPMZM5Wz6v3JEb1cp9oxaAeVGxk7aLkUIJSN216pe5
	uLLfXkvTKyW+W8mH4hss3vE4BNZhVBOU61HP36YSslSoICOJ+12FT3zKkPbGRre/1k1i0/VTmZs
	jzo5o9tbMvhwCvq4R79Md3OUqdfZxxzq8l80u4ng//sQPWHAdkrnXADaKbtM9842qBwopOvmJuv
	e+EMgM1C6vHJ1HosJ5Bi24REBkNVRIZ+n3vcM4aWyVzESMhCxBilKHjfLL7bCIwbCw==
X-Received: by 2002:a05:690c:4803:b0:8b0:a352:f979 with SMTP id 00721157ae682-8b52047ce2dmr142852027b3.29.1796229113590;
        Wed, 02 Dec 2026 08:31:53 -0800 (PST)
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com. [74.125.224.43])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5201ba5c1sm161163337b3.3.2026.12.02.08.31.53
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 08:31:53 -0800 (PST)
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-67dae7d3f7dso15920709d50.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 08:31:53 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFCpvisNcSjIc2MoZoBEeDdyuSIeS4sF+y8CKxJIVFJZJW3BZVwO5FfOQOqikhDWg8D/8LHUoYy+bQtzzI=@vger.kernel.org
X-Received: by 2002:a05:6122:62b1:b0:5ea:b04a:cefd with SMTP id
 71dfb90a1353d-5ee8aea71dcmr26079776e0c.7.1796228687923; Wed, 02 Dec 2026
 08:24:47 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260929124829.237997-1-prabhakar.mahadev-lad.rj@bp.renesas.com> <20260929124829.237997-4-prabhakar.mahadev-lad.rj@bp.renesas.com>
In-Reply-To: <20260929124829.237997-4-prabhakar.mahadev-lad.rj@bp.renesas.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Wed, 2 Dec 2026 17:24:34 +0100
X-Gmail-Original-Message-ID: <CAMuHMdXoH8mEc6O=qCUqo5MYkCj=ThKg8zBF-R3AiQX93BUVjA@mail.gmail.com>
X-Gm-Features: Aa3M54oGFLEHXFbLGDSjOti5IQlNXa__6gBlWAZYYBf9XRCH5Bxcor2coNf1PrM
Message-ID: <CAMuHMdXoH8mEc6O=qCUqo5MYkCj=ThKg8zBF-R3AiQX93BUVjA@mail.gmail.com>
Subject: Re: [PATCH 3/4] arm64: dts: renesas: r9a09g057h44-rzv2h-evk: Enable ADC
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
> Enable the ADC on the RZ/V2H EVK.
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
