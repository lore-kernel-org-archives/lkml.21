Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796335203;
	b=nHIEXY5TTNR/U6qA2SoRDfZ9GmbcDMwSY8XTIdQJZpX6KcZ4/o1Ar53z6eMNxTMqLIRp
	 knXaCE8OjBAT1GvdGo4X9WawWpV88+rVyvzHJQ5K41PwjhPueoxV4NJx5HH4G+u9ibkAc
	 eYl2qysh6HyxGn1k/DnhCRFkO0uZ92ALB5VruDqWbVETQCfi9gZnoPLqgB3bYDNWECNlb
	 rmLUxpBI4zSIGQvl2fMz4/2L8F8ZTgYe4S3YEui6nsP4z5YkuMmq8MGVa3V4PI57BisXZ
	 WbAdO2FmhKTOp+XkIyRqHe6HH3cI+fntf0bdO8+aw+XD2DCbIrXtAIGIu6+J/ZGel6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796335203;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=UstNlOx/W1JlJl4JoXj459ivpKn4yJn2o+aVnvR3fKE=;
	b=X7dZF7hN9VvY86fb68JZIM51fzmRTNzjvUh2NdF+el5tDdRlMOBv/P1pcF9jenvuvBr7
	 vDjY1vAOaKFvxcTy0s+7Ut1HnSoql50p0E8RzEqz7O15mLpsIw+iGWIqqEhCiQh3GB9AQ
	 lHhB5WafyhkamFYR6GA2Ibqsa0YQLSnXo2wiM5jcEq5uxiUUsXlB1mwjYAPn2f3fgdKZE
	 10vJXS6fzWIzppKGW2T+36xfC3YAcwxMnh8IXnLpetqn+Zk3XIFXPvGw3mjbN+vn8r349
	 RnDCqDNnhCGz/BO/vRo5OgiSlGabRiWCnuwirogssbRGJiB5Ihd7uroOZK9561aP6WQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="SO+XC/wo";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B84B3606A334
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 22:00:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B84B3606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SO+XC/wo
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so2556875e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 14:00:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796335201; cv=none;
        d=google.com; s=arc-20260327;
        b=rCIGp1JYz65fbKZ5XfpiYRPWqYHZgvLjDknH0p9ZTmrzqxTi2qpNzS/Sb3wnrhHtkH
         MC8L3J29VlPLum/cEMJ0Wkmvk3nF53BULS8hINkuFSxJ2GZO1Y5qmBePoinQ2gwLA3MZ
         Jz2w9HyHmeUzA7vTIphPSACjJoYDCwT1QnY2jxT3y9h7Iztlbexo3W2W1SGc+cwAJgKv
         o7Y2cgHeguky2Rjjy8+zE3T6JEROceDTlLLhVSajmIIb2XQibmZ5c8Uq726+TbsP1JQn
         6UO2meif2g2R3zh4CH0p6cZaNALm9fEBjGkYM2ybWhNH4vixTvx2Y6i7LoBL1AA8858P
         MYlw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=UstNlOx/W1JlJl4JoXj459ivpKn4yJn2o+aVnvR3fKE=;
        fh=XBURlCt0AxtAeFZoj42Ob4O0ywbxu2Aa8k8BUyWOnSo=;
        b=IlXdPEq9/nxP1Uu5KnnShpwFityDblkRDXo616cMvqK377BmsU/BjvTjp/6ofUYByX
         4DcPD5bLUQaYsxlWKz+1DpBNFJoYtF/3QfQRuZpAnOcymeATPD8nxGSL6tbkLcS/AGQb
         nxSTgXNScwS8lK5NtbBd8zFlMoEzPm/DE3bjSWsw4SbSQCKiIK0WH/oNfehkoVqh1caN
         VtPA2AXE+mFQKv8PFWuiWL1B1aSpVAX5ZvxFHVGhNKE7ssHm67wKkiPbm79scSVjM2WS
         N0ByMrx4RlHidyVOqYf8t3gYvfw1AZ3x1L0VTo7qQG6Mj4KzMIX1l1A2DLKHkJrGGPp/
         ZwPg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796335201; x=1796940001; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UstNlOx/W1JlJl4JoXj459ivpKn4yJn2o+aVnvR3fKE=;
        b=SO+XC/woz6FPWwQr7o0Rt5US5UU5EePawR9dViqJ7UQVyZiGIzn1NPRCK/ovK7/axa
         yueDpEu6lmbxr2AsAxPRKPrOt08J/bRe+LAFjSJWIUW0m24u9TmeH0HyXWZ7GwXP5Hkh
         oAn/OGHEvyKoDPW9LpF3fmFGzKKR61qDWgmt7hvKUNL7pksM4akxaQLIKgPXzcomzT+W
         u3nQwkE0F48QvhBpcfHFnTSCr9kZM9hf6Qsvyv3z1aQ+Y/wbWFBMrFsachC66b61sRIf
         2coM74c9dc03uu5+ecB5AKAW+reHpDAiEKR71egiCyTaaDl/l/NQfz5xatcD0xPbmeGp
         zlwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796335201; x=1796940001;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UstNlOx/W1JlJl4JoXj459ivpKn4yJn2o+aVnvR3fKE=;
        b=nA9ZDYwaFJ9OJ1CK80pkCn0AmMLnYuI5bkvYkfO/c2zjLsQ3zXTBacP3Y20SbPIPDW
         4qUGF340sVZxDJarLG7tRLagobU9YwmaUrtbviaWcvEfmfbMvzod9NTlcUpg06wOzmOH
         Hvef0HNaDJOtd5EhiDNjNY/tEQ07sP+mw9nFz5TmxRb1/HpZNHyFERfH5MTdEvZebVL8
         rfbi+1HkxEOnx4qdd+YbpwUSx246QU4TnjXOMR77MuMdSpMsvF6b9+GQX1gbrXHXSMfs
         xHx11lNiBblartDVof8YROVa5t716xFh7aV0nG/xF3Vz9joMJmCdeo+Gw+FaAteTtTn8
         l6Qw==
X-Forwarded-Encrypted: i=1; AL+hErF+9ewxDgcaXA2okUeuMMGTi42UITXhmc5qvQezWPrn9G/ODhTJtUdjhmyaJ+VlilRk5Y3KOh47wPuZrHY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/rcDGsBOE1HzfU1OmqD0lFa+YNFezJlGcvJZcaXJ7jqhMUDAAy
	+ljWjSDgguereR3D6AfLYT8t+c7/PEKFk3azHPO2TIbeBLcFkHyumKgVVpYNBMJ2S1bpnIsdw8q
	AYnJzJcmgPIHhGorUUhkbiLgJ4KqhwmQ=
X-Gm-Gg: AZFdTZc5PSvpFXmiACJuJuW4kRPRVwb22qqkoBWgoFhwwImLb7aNyaMyC/AmlevuSr+
	dmg2zX5gFMY/Q+4VHLxuZt3X/rySM1tP7VnhoAmRyXagePkMNNlj61eKNwgnlQz7nj7rVZkMwoA
	EPun/FU/Dn93nMvePPr32w75EbAaN67AboOSy5304+eiEiNCIPnQnldwzc2MdYArdPw1nMeRFZW
	J2gEjGwl3trup9kjLCSvCRbosgRlpaLBnBhLyLMpGWUxOAHlh0igK001zX8qQujjyiXQ2PyTCrp
	kYFA2EMYYE3GwSjMyHuTn2UNa4kGVbecevekfy4Ep11ru/hOdnV4EF+5xs+xlHd7aYDvJLIynqb
	FI48f15wm3aR3T6XqZQukkli8T6c3YNHl/O082JDl63TkFn+3Wlnvd3BissGjkw8rvidFg6wSmV
	0ITZWsqcwWqe2xAR6fsojG74EG1+zXuC6XDiBRyn3GncnjFPs4sAOItrqX81W5
X-Received: by 2002:a05:6000:4710:b0:4a7:ed95:7c95 with SMTP id
 ffacd0b85a97d-4d1eb7d82d2mr321856f8f.51.1796335200934; Thu, 03 Dec 2026
 14:00:00 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261111110700.3331225-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
In-Reply-To: <20261111110700.3331225-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
From: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Date: Thu, 3 Dec 2026 21:59:34 +0000
X-Gm-Features: Aa3M54qD_CxVvmw0AHoZdqUxi5ZLdWdL4ForZva-rvLBDRdNEIXYJknUSofH740
Message-ID: <CA+V-a8t1ikHenwg4WKdfpr2qFnAmFQzzgawz7BbzqeoYDqMY_w@mail.gmail.com>
Subject: Re: [PATCH v9 0/4] watchdog: rzv2h_wdt: Access WDTDCR through
 CPG/MSSR syscon
To: Geert Uytterhoeven <geert+renesas@glider.be>, Guenter Roeck <linux@roeck-us.net>, 
	Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Wim Van Sebroeck <wim@linux-watchdog.org>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-watchdog@vger.kernel.org, 
	Prabhakar <prabhakar.csengg+renesas@gmail.com>, Biju Das <biju.das.jz@bp.renesas.com>, 
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>, 
	Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Geert,

On Wed, Nov 11, 2026 at 11:07=E2=80=AFAM Prabhakar <prabhakar.csengg@gmail.=
com> wrote:
>
> From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
>
> Hi all,
>
> On RZ/T2H and RZ/N2H, the watchdog debug control registers (WDTDCR) are
> located in the CPG/MSSR SYS block rather than the watchdog register space=
.
> This series exposes those registers through the CPG/MSSR syscon and updat=
es
> the watchdog driver and device trees to use that interface.
>
> Normal start and stop operations use the syscon regmap. Since the watchdo=
g
> restart handler runs in atomic context, the series also adds a lockless C=
PG
> helper for restarting the counter. Existing device trees using the separa=
te
> WDTDCR register region remain supported.
>
> The device trees for R9A09G077 and R9A09G087 are updated to identify each
> watchdog's WDTDCR through a `renesas,sysc` phandle.
>
Gentle ping.

Cheers,
Prabhakar

> v8->v9:
> - Rebased on -next due to devm_kzalloc_obj change
> - Added RB tag from Guenter for patch #2
> - Dropped WDT driver patches as they are now queued in WDT branch
>
> v7->v8:
> - Dropped patch "watchdog: rzv2h: Drop enabling clocks in the
>   restart handler" addressing Sashiko's comments
>
> v6->v7:
> - Added a new patch to introduce rzt2h_cpg_wdtdcr_count_start() function
> - Added new patch to drop pm_runtime_resume_and_get() &
>   pm_runtime_put_sync() calls while accessing the WDTDCR register.
> - Dropped propagating WDTDCR access errors.
> - Dropped converting WDTDCR handling to regmap as this would require
>   resource address comparison to get WDT index to call
>   rzt2h_cpg_wdtdcr_count_start().
> - Made use of rzt2h_cpg_wdtdcr_count_start() in restart handler
> - Added if regmap is available, use it for WDTDCR access
> - Updated commit message
>
> v5->v6:
> - Used pm_runtime_put_sync() in rzv2h_wdt_stop() function.
> - rebased on top of next-20260922
>
> v4->v5:
> - patch #1 is new addressing Sashiko's comments to avoid potential deadlo=
ck
> - patch #4 is new addressing Sashiko's comments
> - Dropped checking rzt2h_wdt_wdtdcr_count_start() return value in
>   restart path.
> - Handled the regmap locking in the driver and introduced nolock
>   version to be used in the restart path.
> - Added review-by tag.
>
> [0] https://lore.kernel.org/all/20260817192540.423994-1-prabhakar.mahadev=
-lad.rj@bp.renesas.com/
> [1] https://lore.kernel.org/all/20260814191415.2110732-1-prabhakar.mahade=
v-lad.rj@bp.renesas.com/
>
> Cheers,
> Prabhakar
>
> Lad Prabhakar (4):
>   clk: renesas: r9a09g077: Add helper to start WDTDCR counter
>   watchdog: rzv2h_wdt: Add syscon based WDTDCR access
>   arm64: dts: renesas: r9a09g077: Use CPG/MSSR syscon for WDTDCR access
>   arm64: dts: renesas: r9a09g087: Use CPG/MSSR syscon for WDTDCR access
>
>  arch/arm64/boot/dts/renesas/r9a09g077.dtsi | 24 +++----
>  arch/arm64/boot/dts/renesas/r9a09g087.dtsi | 24 +++----
>  drivers/clk/renesas/r9a09g077-cpg.c        | 35 ++++++++--
>  drivers/watchdog/rzv2h_wdt.c               | 77 ++++++++++++++++++++--
>  include/linux/clk/renesas.h                |  6 ++
>  5 files changed, 130 insertions(+), 36 deletions(-)
>
> --
> 2.56.1
>
