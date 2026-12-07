Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796658514;
	b=2VIzElWji8kp7C5Thbab4efGzO0ai5FFL+320h99X+o37hlbDOg6kOwRwa+jDB2Pc6qB
	 aEwoZoo6M1KfJJO52KjEaqy2IP9oDLdTB0EUNMeqJzltXmYhDP0Z8KHEMV6+9r1o9OnaH
	 DOj74KOOll+FcxQp/47jCWSK1pj7ArOjBpQsYm0CRV9ZXUFz7oreMpm27glDb4pUjqPbM
	 pS0nCcysrxRTt0lQdrh4HvP56uxd59o/WNy5hDN0DWJOdyXP6HuKxQpNPFL14nFgVGavS
	 hXaa/islxz/uSCpYgDiJNFUzaUfW7YwxDEMX8yh1MOlcUoKifNckIBRKCkp6T9sdwxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658514;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=bJ3vCq+52T5gM+MHSHgzowMGdw5KCEpEb91yUvSiNZQ=;
	b=flIdrRuIS2P2Ngu5WcGQMTv4VI+DkOCj42rYeKDGNoM9bI0i2rvFTsAP+vPJIIZM9It/
	 UmY4bKaHs70TcACWwWdTFrOj2n2LCvx/uRwkm/H6qXm6oS9gs1GLEqVkQ+KIXSlmOo6h7
	 eIJktfuP+crAPqY+NUQwzmX/CZNJfKW2JvxrMeRRtuPKyXwqPY81yt65Czs8actP2tFwI
	 TUihNWrkbMqz6HylEuNGFkNCZQoLPipl4hDgP77dFqz4hrbg8dkM1dGeIH4rsL6MzmbL6
	 cY7mZXKmNwLNEjwj1ZyZimjvZIcd3CwbbMTVJ8bF6nQmQxMJOR3mhWPzRD89zn8aZBQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="l/LzqYPb";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0996606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 15:48:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0996606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l/LzqYPb
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c5552e47aaaso169138266b.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 07:48:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796658512; cv=none;
        d=google.com; s=arc-20260327;
        b=IhrsM46Hsl1LTNVNiQ+UN8QzRXvZFpEHkukWtP8qVPUqeGjad6IFtYbUYc2MRU7+xg
         Bbyw0a4RQsf/HbUPjh1qgfwgb6MSkkohU0K1gTh638TYhQ1hixJu+lMCsXWAaYxky/4I
         8FadzDjvTwqjxSpjBXtazq3RTcU5fCCog+CjdjGE8NdATJqBu/KVNNpxleC+W6xZpGFJ
         ZJ3Z1vKYPQNiTnfOxdVnLVtTWvyYmSfB5CmsRWuFOEBZwoCciOJrkhDhw+S4x+FW49YX
         rSv33cZlIY19GrZksww1IGTk/Kzhf3EmbhyymFuIdRQnfZiVwKqsw1dCoDP5lCKmwKGg
         8Nig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=bJ3vCq+52T5gM+MHSHgzowMGdw5KCEpEb91yUvSiNZQ=;
        fh=Y88aIqYPUuVnRArUMcTA+51Qr431cvUyzGOV4Gx7HXA=;
        b=gYKJ1OaP6J83Gz7ArCkwAtGqK3YqHFAMhUDJ8LrpdUkSMeCGZANSx4vNnKJjpzZTe8
         gPXvsetGuWZ4pTOtehxMaE46HodpzalMfq/FSlBqB0YD/qrzdS7KpROWO5D3ervmaXgr
         uYdOdLwjtpTXfSEh7uroCikoS6DU5ALivaNLI7m0ksRMepDpHpx89ne6pWJYaethDzzK
         A12UN7ygXL9ke87nA7JAenv9KrofxQ6wgjZ9BVq2wkDf1nQXpnqL3FikYr08tduVQZ5b
         zwKeSRxrhJHjQG3RdIXVBrB5TDqhaRXe96zIDZFoUmN4AjBZb4CPK9H1oNDzjoeMne11
         9fQA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796658512; x=1797263312; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bJ3vCq+52T5gM+MHSHgzowMGdw5KCEpEb91yUvSiNZQ=;
        b=l/LzqYPbHH8J509kTMu/rHB2NteEobUJ9/xzRxn09KUqoDt5oNUiEfVWqCAFupePjW
         pqVQ44tlqXqqP3LkOxVpNiXkgl22mtE/XRYVOFa58CXTub/NNoqFNct9JvCO8XJoQ2i9
         xaV7CAZFaf9yu8Nva7zrcqrVyTvOL7OLfRkagt3rXP22qgPdnqMFk0SpLJOHY1CmMO6Z
         OeNPGEp05paEoCCmJ48gEl6jFOg539MRaUdA505tfO+tD4ChGYqGKgMSbvEb7hHBb4nN
         KqqR3HvoXZKtyxLvrFf8st4p9sZxn+n4+czG+NAgg1zlPnC36olJJ/HMSWZfqLP1VTa0
         5nwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796658512; x=1797263312;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bJ3vCq+52T5gM+MHSHgzowMGdw5KCEpEb91yUvSiNZQ=;
        b=A5v6yANCrGZkvF6gIqc95yJFHptFvX/1LOPw2c0hhpNgmGrUMr+kFXwYkpHoELLrwt
         Lft8HlOxLw+UfyQJtzofWD6dUYhCTbP5oKDaYtG2vyt9V7EQ0YcOkqZ8R6/PPLtum6+S
         EwkYp4uTQVVBsbvHjlZxQ6/mGVv7KyL8RXsnL1oxHjxl3f1VXXISsqEPHKdDVJO9uLUL
         m+GCYdTa/pxW2NSYO4oCKab79mvvgaxEhmcz0TevpgJ88kdEfeVg32/ZgeoTtj2j1G9S
         x2w/LFiBzk/vJ+VqW7mSkUQ70jQDDiWueRQ7ASuMgBs8NvA3+TnU5FlBc92p7K/vCeBj
         +dvA==
X-Forwarded-Encrypted: i=1; AL+hErFAPTWksCgVZeyldn8ThB65TCB2BbP2qeF0ZETxyrGKmGWvBQfSpCDu6Qj/LeKXvaLN7FZcz7TBx9E/150=@vger.kernel.org
X-Gm-Message-State: APuU4Z882E1/Pssh69S0n+ueCInvXX+LpzYih+GEt0xXAeGeg+h8Mkxw
	u0Pc4tjRSY10F2oRy36bzfhpTUVmoep/c9rxZO3fea+tJCnKP1nk7A1ox1sbSRoBXd8sl+UlMMF
	OLgICWt7fzu5kua83ogfwHcb2MXYDBvc=
X-Gm-Gg: AZFdTZfl6n9CMKWDpIDxC3heJ+XBV0ABu0KdqPRkTctW8o1Jh5s8HesEAy/JTCMIp02
	v3dkmm1qRs+30xPRz4v5ZBegY3zzt7tBvUExdx5lNuEsaOrRJTjZu63ha1Bg/H9o3tSmBxyDiai
	apBJhbjehrgMXSFKJ03QugFQm8qEJIG3SIFlK1KvVkCa6O25GUv1ADzGKwP8YEAnEd4zjednsGo
	fj3LfJfV8ETQ7F5IY/whEnBKvn8WpoAA8dOV0o4Yd7VKjH9LVV8xoDYCsLeQB9guNtZVds6auBz
	MIiMSRU/EIJsM3zIwWE5tqh8zHLfMDfiiAWPuMb9/oBG47wqTfc6KMGVTHU2IQHo3vsZwMTb1MG
	6opC+EBAwuFnbeFq9kM14Z4oFxVCejzMvSGxOsscT+6k1r8zDrkxeq68iIAk=
X-Received: by 2002:a17:907:9618:b0:c40:f89f:d91d with SMTP id
 a640c23a62f3a-c52623457cemr649597066b.28.1796658511764; Mon, 07 Dec 2026
 07:48:31 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261128025224.2680046-1-william@wkennington.com> <20261128025224.2680046-3-william@wkennington.com>
In-Reply-To: <20261128025224.2680046-3-william@wkennington.com>
From: Tomer Maimon <tmaimon77@gmail.com>
Date: Mon, 7 Dec 2026 17:48:19 +0200
X-Gm-Features: Aa3M54o4whbnxZ2kgDFf06-TzB0o3dc4-0qK1KNhIhNou5KZTnpRe3GZgDOY30E
Message-ID: <CAP6Zq1itnC8WdXLQB8X5kgvKiTqEx4OJcTP-X7dE=anRjZCA=g@mail.gmail.com>
Subject: Re: [PATCH 2/2] clocksource/drivers/timer-npcm7xx: Register timer1 as sched_clock
To: "William A. Kennington III" <william@wkennington.com>
Cc: Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
	Andrew Jeffery <andrew@codeconstruct.com.au>, Avi Fishman <avifishman70@gmail.com>, 
	Tali Perry <tali.perry1@gmail.com>, Patrick Venture <venture@google.com>, 
	Nancy Yuen <yuenn@google.com>, Benjamin Fair <benjaminfair@google.com>, 
	Joel Stanley <joel@jms.id.au>, =?UTF-8?Q?Jonathan_Neusch=C3=A4fer?= <j.neuschaefer@gmx.net>, 
	openbmc@lists.ozlabs.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi William,

Thanks for your commit.

Reviewed-by: Tomer Maimon <tmaimon77@gmail.com>

Tomer

On Sat, 28 Nov 2026 at 04:52, William A. Kennington III
<william@wkennington.com> wrote:
>
> timer-npcm7xx starts timer1 as a 24-bit free-running down-counter and
> registers it as a clocksource, but never calls sched_clock_register().
> sched_clock() then falls back to jiffies, which leaves
> CONFIG_IRQ_TIME_ACCOUNTING disabled at runtime and gives coarse
> scheduler and printk timestamps.
>
> Register timer1 with sched_clock_register() using an inverted
> readl_relaxed() callback matching clocksource_mmio_readl_down(). The
> counter is the one the clocksource already reads, so its 24-bit wrap
> (about 1.3 s at 12.5 MHz) is not a new constraint.
>
> Tested on an NPCM730 BMC, where sched_clock now has 80 ns resolution.
> The driver also binds nuvoton,wpcm450-timer, which was not tested.
>
> Signed-off-by: William A. Kennington III <william@wkennington.com>
> ---
>  drivers/clocksource/timer-npcm7xx.c | 9 +++++++++
>  1 file changed, 9 insertions(+)
>
> diff --git a/drivers/clocksource/timer-npcm7xx.c b/drivers/clocksource/timer-npcm7xx.c
> index c7377f30e95a..f4b828d7c183 100644
> --- a/drivers/clocksource/timer-npcm7xx.c
> +++ b/drivers/clocksource/timer-npcm7xx.c
> @@ -14,6 +14,7 @@
>  #include <linux/clk.h>
>  #include <linux/io.h>
>  #include <linux/clockchips.h>
> +#include <linux/sched_clock.h>
>  #include <linux/of_irq.h>
>  #include <linux/of_address.h>
>  #include "timer-of.h"
> @@ -166,6 +167,11 @@ static void __init npcm7xx_clockevents_init(void)
>                                         0x1, NPCM7XX_Tx_MAX_CNT);
>  }
>
> +static u64 notrace npcm7xx_read_sched_clock(void)
> +{
> +       return ~(u64)readl_relaxed(npcm7xx_to.of_base.base + NPCM7XX_REG_TDR1);
> +}
> +
>  static void __init npcm7xx_clocksource_init(void)
>  {
>         u32 val;
> @@ -184,6 +190,9 @@ static void __init npcm7xx_clocksource_init(void)
>                                 "npcm7xx-timer1", timer_of_rate(&npcm7xx_to),
>                                 200, (unsigned int)NPCM7XX_Tx_TDR_MASK_BITS,
>                                 clocksource_mmio_readl_down);
> +       sched_clock_register(npcm7xx_read_sched_clock,
> +                            NPCM7XX_Tx_TDR_MASK_BITS,
> +                            timer_of_rate(&npcm7xx_to));
>  }
>
>  static int __init npcm7xx_timer_init(struct device_node *np)
