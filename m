Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796587565;
	b=I7UfTTPoNYgLwuw2YJQWwwKzksXdAIHPPoBfpDJl28ItFlS16DRRe3pL8U0TNrVsTKbz
	 sFcnSsN5TU9UFmrKTnB7o87SGkS/OWA6eUWNndeeA/LqDIDswXcvw+tLZum9Sx/F2p6CS
	 mxTEEc+jG601zUBbXqilxQA9Bd8LO/M24uTy0cSxmzZvbzG7Ujw58pP4uvnBTfSoOfL8C
	 A2JfizASp8Dnld4Zod0diJe1xLn0OUPB9Qyrw9mCo5Uss8r9YTBhH/S0upmMHBjnKIdsr
	 OI2/MHPXSk67lh9OWYDd3z5mnj1ymHzYzC52y7LUz4FFX3VN7bfZ3QYf+khjv/aAcJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796587565;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=trIzvuPG0QVVpwLUxvZQyZbUM097roWd/tOMHDeMTTE=;
	b=cnsgDBcCylxqspXJLLT7EU0tntrrmoX566PhVeDH1A38pqVH/lWWDQCYYELTaGLafg6i
	 dq5gI2B7W79+2HT4xoq/8jsyJM87wE5yL2Fo58QQ1rcXtgLwtjhUnxScwnroRw5Q3J0Ed
	 64i73j4VvzgzBWB2O5wsg/9wNFMUUTTD+wPErJMfuUPDbEwyHqxdvbbHl8PACHKHSj5qI
	 AS9+bpRcKa1uQfAcUaHvZbwlbSZaDy1q65pM83c9xWtq0QO2OcuHlULPVcbGKMjJ3Pd6I
	 arA6tEqum1Vq1I548WmZGYVbws0eeXpwEAGWNVb6S5z94gnl73goHvYmGB5qEf1PzlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.178
Received: from mail-vk1-f178.google.com (mail-vk1-f178.google.com [209.85.221.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F77B606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 20:06:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F77B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vk1-f178.google.com with SMTP id 71dfb90a1353d-5f01ca4b3d9so730140e0c.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 12:06:05 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796587564; x=1797192364;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=trIzvuPG0QVVpwLUxvZQyZbUM097roWd/tOMHDeMTTE=;
        b=YdIaAgFZqtwu3Ss3/3ugQaisXs4kt0+A954RUF+08pCLUFnX0GeHRgAKgRRMc1Pikm
         U6SiINnUXy7BDjATQXXBJYgD/7ByIlgKiRyo/4eHo0KpE+piqpWVsY7mL85XvRIBbtYh
         BOWcHzv/rHlfLb8ERTBtT3nqo0/0wqTHIr3hiPhQbEPzMLfWboel1q2j/tYAePKYb5+B
         beQeszQY9CpYA5oZlQOGAwuduxXydYTP+XuvPQPCLyqtYMRjqNg2IWABdMt/CCK1rbqM
         QmDkqwHM70+KMb4xLa4TG5dIn4ltLQnAjMNZ+z05WFktMw9AQc9GILTYisMGSQfjSs+H
         81tQ==
X-Forwarded-Encrypted: i=1; AL+hErE9Tef8qMNBujPyDH3CRMFF155mtuNx8+Mk21e/RZ50G3CusSvBNG82qBOu0zGIOlNM9maCa1YQlsFyvFw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCtfFrRWcn8WQvIFSWYTpEAM5lBJALiM7RXojGCSt6j9/QZUJJ
	+5ywoqJT+emFw7zU5WI0nQBAiQXKEnoMQxI70k6lb7Eau2nDuaN/CRnNPgJtDxiU
X-Gm-Gg: AZFdTZecWgeXoSitAdRoNy0lKd+/+ilInJLed7YnVBa6vLLa65kGLedKOxj+1QPLXku
	p8eQGk7XCtJyBzpGV3tnyhLoxEcEk45ztn7NSZ9MseR25bdENnTiA49mlBBcUNByUBkdpukHMKB
	yw5U7yj2RVLGvP9zu7wPqv1n21EftxAW7TPJYXbdKPtSq+BFzRsdFz7zN64KSRhx+uHRlbFRIw3
	fzdlJGR9jiNy++5Y+orWReHVrjwwJOMep2iKvka9Nog69QRtzKwjr2R0x5cSZv3Kxs9r9iP+bur
	s+yOo49PhBUxaJ+oxD68XBjjRogV6uSXm9cb2MQLxymMwCddB3Azx/M6hMcHhaiBAgCMwtXWLdR
	VXmYYL3QyGGqWtCOcw4rGOK6klfSStFBH5flW6MYv7QSsgsq2uBWSagBGnTHrqke+TaOxc5n8Jl
	286sA/8dy+WUFRl6iMTOJB4KcStkKz2R0wRk6l7r1qehh4Ig3vX0DDnMq7Sp65/QQEf3gj6GNLq
	yYOrfZswpXESgFE5zRM0MH+700vn/lQO1DIpWa9XBttiU7CbxOtJwJnxhtNVtaUYzcHmtrR73FW
	DR76gwvBteNp4RyKahdcRf+PZeci1OzlH1cK/Hk6Qlur1NgL3QYuMRju/md5Qv3pSQ==
X-Received: by 2002:a05:6122:20a3:b0:5c9:66f7:2f23 with SMTP id 71dfb90a1353d-5f01cdfa117mr7744544e0c.2.1796587564381;
        Sun, 06 Dec 2026 12:06:04 -0800 (PST)
Received: from mail-ua1-f50.google.com (mail-ua1-f50.google.com. [209.85.222.50])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f01d3bf5d0sm4951750e0c.8.2026.12.06.12.06.04
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 12:06:04 -0800 (PST)
Received: by mail-ua1-f50.google.com with SMTP id a1e0cc1a2514c-98c7798ce74so523399241.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 12:06:04 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFgyxPBmbUrp468rujMqkeoM9IcdAFlVGAwi8bWqDlKt/IUEMhxANa0VOzHSxHB2Be1kzzcozou5A2mvWU=@vger.kernel.org
X-Received: by 2002:a05:6102:3f90:b0:7d2:d65f:b479 with SMTP id
 ada2fe7eead31-7daec85e85amr6742492137.28.1796587563904; Sun, 06 Dec 2026
 12:06:03 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261119123558.2108296-1-daniel@0x0f.com> <20261119123558.2108296-3-daniel@0x0f.com>
In-Reply-To: <20261119123558.2108296-3-daniel@0x0f.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Sun, 6 Dec 2026 21:05:52 +0100
X-Gmail-Original-Message-ID: <CAMuHMdVbpMMVhu+_fydfdh=TykrU02mYq5Mbe0OwhxWPS-XqPA@mail.gmail.com>
X-Gm-Features: Aa3M54pbhYssnQqHaEjwCL76yInomkN40k_NglsxdO20RStVgXhV8Cu563kFCBw
Message-ID: <CAMuHMdVbpMMVhu+_fydfdh=TykrU02mYq5Mbe0OwhxWPS-XqPA@mail.gmail.com>
Subject: Re: [PATCH 2/4] m68k: Add and use defines for 68060 PCR register
To: Daniel Palmer <daniel@0x0f.com>
Cc: gerg@linux-m68k.org, linux-m68k@lists.linux-m68k.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Daniel,

On Thu, 19 Nov 2026 at 13:39, Daniel Palmer <daniel@0x0f.com> wrote:
> Add some defines for the various bits in the 68060s
> PCR register and then remove the magic numbers in the
> places that use them.
>
> Signed-off-by: Daniel Palmer <daniel@0x0f.com>

Thanks for your patch!

> --- /dev/null
> +++ b/arch/m68k/include/asm/m68060.h
> @@ -0,0 +1,15 @@
> +/* SPDX-License-Identifier: GPL-2.0 */
> +#ifndef _ASM_M68K_M68060_H
> +#define _ASM_M68K_M68060_H
> +
> +/* From MC68060 User's Manual (section 3.2.2.5) */
> +#define M68060_PCR_ID          0xffff0000

Please use e.g. "GENMASK(31, 16)"  ...

> +#define M68060_PCR_ID_68060    0x0430
> +#define M68060_PCR_ID_68LC060  0x0431          /* LC or EC */
> +#define M68060_PCR_REVISION    0x0000ff00
> +#define M68060_PCR_EDEBUG      0x00000080      /* internal state on idle bus cycles */

... and e.g. "BIT(7)" . The documentation has "Bit 31--16", too.

> +#define M68060_PCR_I14         0x00000020      /* Reserved: errata I14 workaround */
> +#define M68060_PCR_DFP         0x00000002      /* disable the FPU */
> +#define M68060_PCR_ESS         0x00000001      /* enable superscalar dispatch */

The rest LGTM.

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
