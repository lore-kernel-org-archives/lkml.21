Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796286911;
	b=hpvGdNahCdKIcg7O7tVE441pINUg2Do1wt5k0C35qNiOoVGxJGn34/tOE45svSyDwhEd
	 e90FbPalqEpUYn3HD0LvaDPxnimcvPTXeZu0RJDeH7jbik21nhL9+CAuzLn4Odx79Ny60
	 t7Jj5IF7K2aeBf+o63JL0eyTpFNRi89phIPEZid3xUuPXV5pfwcPkmMHkZPYOmuvAVU4X
	 S0B5JMfo5NiD2GbFQikEFoe1GSAh9qQqHQHmcFe629Z5qq970w6+TmRX2Y13QbeXKCEds
	 7r3SkFkm4Ob3ACa1ra9+9CWwlysH36wwGcKKkYq9FmEpYfQor+nxNt6NC+cf7Lk0gVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796286911;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=l5N8bttShKrR4F6yFW/KO9nK0Dn2wLDbtmHN9iy6d+c=;
	b=2yj+y6ifvPT3l6nE+z5ANYZsDI8AF5BR+SrQQim/t4yVzVb69Rb+nKeWaLXMxukN8C34
	 nql007gjdYQqFxwFo08uFOXea0YXy64eP4+uLvHOF+J1qSy+eMlwRNdLOFqLl5iriy27A
	 jegSE4dJK9HD2jPE0zZqkThW3C/LAmVTyYG0NneMd0QCvV3lgrzsAV5Hl5TGD7ftZt7Xj
	 fr9hcxQyOplR98WJtKsQOVPVQAYN2Ow+bTLzf9hLe+Ib+nEeIZXf+MlzoShUYywwAs2IW
	 ISD7/7eUf7+62AtVOtjcyJyfZAqueP9Pev0GQzWEUp7HvX/wsSYnCM2/KQ6fFCbCjHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.180
Received: from mail-vk1-f180.google.com (mail-vk1-f180.google.com [209.85.221.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AC4F606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 08:35:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AC4F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vk1-f180.google.com with SMTP id 71dfb90a1353d-5eac6c5f927so5704165e0c.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 00:35:10 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796286910; x=1796891710;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=l5N8bttShKrR4F6yFW/KO9nK0Dn2wLDbtmHN9iy6d+c=;
        b=V6hesr3YjoEpQXkQ0R4ot3hAanGra0a32Y3zdhJeLzPuZBcgth1NsQyUQbS9JO1K3F
         EdvT3mK/7FlRd9ojKTmx31uMgD9wZJH7Cha1bt4cx/aaIUu6EhSaribm1jSS0xp5q7m6
         BbyZIkxfvRzpgGx1Y0q1TbnF+9+NP3NG4+z4NoQbsLB8tOirT6nt53md9ntWApS0HN0o
         4BQLyZvJBYdanwLH2tFf7Rpl+yAzGwhlxR7MBpVW8fxsPs85V4Okh8DpH9LIftFHZvVf
         /23Ed4HlW1DhO2bqeJOZ6D2rlASp/g6g9xKENEeOKuMJNx0DlNuXKzk+EaU1gYp5QUqY
         WEIw==
X-Forwarded-Encrypted: i=1; AL+hErHOUgjt5mLnTA8BTPIvPPAJfLj4mmXQmYN3w+L+eJs+iL9DL8sFa2w5UAX8yksF5mF8FpSJSWyUSq86BwI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+P+PriL5vmWJD7yQiPKBTp81uGv/tjZVkgfK/MkiE+FzJTt0lM
	THXsS/2XQTNFzIjHWfuKuy3mEJVPNTi5Q6ZsL6uG+CxwbSWlWlcWb6JRqYDpE5Mj
X-Gm-Gg: AZFdTZf8UiD2onJQDF6MRw9NOat5NMsr8LIG+8KEl4/TDr8XaKU4w/UDDt9W2oopPEF
	lDz+4OCjl1iLfZhrgnRRzB2dAgOVhkWMjFjuYK1oBnpswVPf9vEvvJZz8xCSz/awTSfjqAFk6Cy
	iMsz1Xi1odyfVVjkUcp0sqaG9txIYfnc0vyKSRPkcePZdjxjtHREVepnsPPXEA2g3Oy5oL9Kh9a
	kAtd4oaVCuJwS6UY5q0rM1e9KMivWD4dtXZRHrZzxzpiAn/zAa/ixCQP6tnfGHSriLnEsqEvopp
	sILs3b0y2FjSl4a+lyjh252qrh4HXaxtkv8zjB7FyA6ioh6bFSDWsaWtdCSzL0lfWvtvAx6oTUa
	EnZ/T+hmm6WfAKTOnJrRxXwQ3A8IqrcghVN4xezwNA+EAh+7kkwVCJ5dRdAfadhw3iUt8Fq7RlN
	GrvRhaniAwQgutkuIli0aNwjfUvaZiLwaUOjbzhgz3Mv2D4mEOGfKFyNOTswhHx3CbSBa0fPfsI
	EfWPdB4zaij2ai77KCsP+pUK+op8VXGC5Pxvem96pGH6VIxK1X+d2Fyvx1vOHvHQU7+9cAECJd1
	iDniviGlErwAqdS2dlbxAlUZqtvdrJlkmynyw0cyHzDwh4kCG0GkRxilhGA300mMTL0V6bfCa39
	eUBP80chyQBQ2
X-Received: by 2002:a05:6122:3382:b0:5ec:3e18:b06a with SMTP id 71dfb90a1353d-5ee8ad0e692mr29127543e0c.0.1796286910073;
        Thu, 03 Dec 2026 00:35:10 -0800 (PST)
Received: from mail-ua1-f43.google.com (mail-ua1-f43.google.com. [209.85.222.43])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f0008dd0e6sm5338264e0c.5.2026.12.03.00.35.09
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 00:35:09 -0800 (PST)
Received: by mail-ua1-f43.google.com with SMTP id a1e0cc1a2514c-99e0d9b3438so3412277241.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 00:35:09 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGbdYzfGtYC6J64IYg9BCjNAP/UfOK4Bxkn1HIc//bSYSAF+3dRAdorKldxCy+yjINjWmEUG/Afjgz2StQ=@vger.kernel.org
X-Received: by 2002:a05:6102:580b:b0:7b2:7490:fd75 with SMTP id
 ada2fe7eead31-7d7393c670emr29218067137.7.1796286909487; Thu, 03 Dec 2026
 00:35:09 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260929124829.237997-1-prabhakar.mahadev-lad.rj@bp.renesas.com> <20260929124829.237997-5-prabhakar.mahadev-lad.rj@bp.renesas.com>
In-Reply-To: <20260929124829.237997-5-prabhakar.mahadev-lad.rj@bp.renesas.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Thu, 3 Dec 2026 09:34:58 +0100
X-Gmail-Original-Message-ID: <CAMuHMdXphoc2Yv=6QwWO9KL2dF9t_9SoAuJawPfVhZf9=0St8A@mail.gmail.com>
X-Gm-Features: Aa3M54pFsBFIy9uW9H7AvuQVWQac31oE_5LEnQD0xp9mkknr3_LNPy9a4G1BIGU
Message-ID: <CAMuHMdXphoc2Yv=6QwWO9KL2dF9t_9SoAuJawPfVhZf9=0St8A@mail.gmail.com>
Subject: Re: [PATCH 4/4] arm64: dts: renesas: r9a09g056n48-rzv2n-evk: Enable ADC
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
> Enable the ADCs on the RZ/V2N EVK.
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
