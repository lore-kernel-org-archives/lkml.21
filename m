Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798032644;
	b=vAJAIzjpAfeICzKD5RnMKK7Lhy3FTaFqFm3R8h4VJWkIg27EunBVSFdMYqDIw1momcsE
	 itf0D1n2e96DsJwEgmHSndBx0l5uwQbky8/cPvbNWxo0twGqF0vTi0TGWo7AYq2SeYyT/
	 Eb9eNqYgaAXMRRMOf88jBpdxx9RFeDw2ULM1lsNir2M8kH7OOgonlhJGTdy4XeYiWrk5i
	 PnfNy77q7DfoZPupTMlUqJAsqkvLe+1RhGtfaSwf2mmyQ0BfmX4jS2/yLna4ciaSghY0U
	 /8/x2Gh4LGLL4zy0AaYowBpixrVveccBjc0vM57QvjWWWsi+DPUtM+4trvAk+UI50Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798032644;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=OlwJyUVXg8+canGSu1k9dL2l9qo/5oejJ9Bdtj4RgtM=;
	b=yUsTrsu9VHz/YSFWJXQm91Hj+COX5qX7chtBTjhQitZM0PYzaD2wiukJ7BxdtI/qw3hn
	 zsQKvzah4BthKb1F3Wn6Nprowe8kieI9TUUUqrsaGYqdz00qksRnIpbk8Qw6uqFDuBioZ
	 QVdX4GJnWzhRmgrdLmSNpOX24NWY32tJbgjeU/dTHUElpYlUDFpHSVNbQDEWXx5T5Phdr
	 epo1Lpyly2WVkkfMBVsrTjJm+JAFNJlkP/f+VUkRhW4+P/2T8qKy/6tmQPQdQMdFEphV2
	 mQw/cRKXI721pmQsgMYxUuMqTSHkk8zrZJ3EUj4REjakpbGNHfj5yt+HqxiUI1iWNGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8341B606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 13:30:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8341B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-9243e459b1aso27175436d6.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 05:30:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032643; x=1798637443;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OlwJyUVXg8+canGSu1k9dL2l9qo/5oejJ9Bdtj4RgtM=;
        b=OQJ9jFGJBEOMeovyTivduVfR3I/rhkTMTvoMkQ7/cjOGPVK7yVv7RS38tUSFWqyBDp
         nZPB9sgIM4vQS57V0bfP34LoI4m5KgDuNqxvNq9ieAkvM8FVhlwt7sg0m88bJxvtqhRp
         BJrMXaSbNbJwU8GyzQWIgn3MCFubQFV3ttUGYHespkFzwC7yH4cLzGykr0xx3FbaHcj+
         ReJ8nKTIbOeBySASPKkZWMuDYz9YBhWzjMiPoDjRLqayjKqZ0+EPyvwhC4BaOUvbMLfA
         DETv0p9r2PO+xst/R+Go1fDTTGaXD5DZTQydGVhjoAJsKAWPyZh1cdajeY4eNNIJabfx
         0LSA==
X-Forwarded-Encrypted: i=1; AL+hErEzjioL4Z345/HhP48eWcf+NjHl32Y4WM0OfvN8L7RWu0hL2dexXC5n3GU19VI6s0c2R9sHsG3fpaD4RDc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmi8JWCdZLcEoR/Lup7UC9OlBzS4rPRTrTTtYUjXwXo4ND+SZm
	gnxBuaRnV8j+dTTDhA3nAhonmVNi4kvcclxZPkB5mStnYJVkYnuqQdG0sMT0DgXs
X-Gm-Gg: AZFdTZcF129jlAlR1r8ew05QaMPGkjAYULalYVNOaMgjnZnPxgv5iOoHi0gahe8Hpru
	nMsCGJkDEfbciaQ27aThx/r6W6Gwp9+D7lHFFH00t8SOZxLRA9LywerD1T4PBXI53KGjIuK92BE
	n+Te1Ed+vqKW8Ty33N88BffugU7SsMt5gXgriFWHzhFg9kNBnhrS18FvbDNKGwQL4XEMETnJ7l9
	Z3PX1yjt2pQLKM5BL7Azo6nSfygKnPWIgyCSK+h7ZEbx/EUeabOQScndLdQWaX9+sIKGk6yZgt1
	nm0faP4Y0sZ+Mo5Av74B2a/LgMLFuD8YT+qGVvxkZVU+9B42M6Kfubor854ddn+2TpOK0HR+upn
	z11VTuUk97ddrBeFklAhVjLFnyOgZPbjKxF9QYEY6mWe98BLgWY3NQUOsHIRpXEE/+fmaqRmIwL
	w9LVkV1NzcC0mA7KkusZELLC3OFKsBreywjWYJfD/lU6mAkNfCGFokVTuHqxhhvP2zp43FsA9P7
	6meZDTmjQJ6Huyer6lPz6lQvL20ScahvoS2MTpu3hbj85p5TcpqXU3KtKDHnRnPtKGKXjp6XFrr
	SCV1jdUPJ1M7IL/NI3nmJson9HzeZCv1KyZBRgeTLATc4SN1d8ZtMPXQ3T6G5eGbEe/Vh/pNXo3
	oEK32P9KICHTT
X-Received: by 2002:a05:622a:4898:b0:560:2216:960b with SMTP id d75a77b69052e-5608c7bbf0bmr117671661cf.5.1798032643301;
        Wed, 23 Dec 2026 05:30:43 -0800 (PST)
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com. [209.85.219.50])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606ff24b2esm107710541cf.1.2026.12.23.05.30.43
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 05:30:43 -0800 (PST)
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-92106d5371dso23608166d6.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 05:30:43 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHhc+BYlKLI74o35L+cnLHNemM0agA2Hlw2NoPCIIZgp/OPOvTZXA6l9vqV6RiFAE5RWQy2tdhf10s67vM=@vger.kernel.org
X-Received: by 2002:a05:6102:2914:b0:7b1:3ecd:3d8d with SMTP id
 ada2fe7eead31-7ddbc09a726mr1553632137.7.1798032181136; Wed, 23 Dec 2026
 05:23:01 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260818231646.804507-1-wfelipe@google.com> <20260818231646.804507-2-wfelipe@google.com>
In-Reply-To: <20260818231646.804507-2-wfelipe@google.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Wed, 23 Dec 2026 14:22:50 +0100
X-Gmail-Original-Message-ID: <CAMuHMdVTqmXLZ-Qa=2Tt0kOgf=M1QO+MLfCgzTEf9esZoO8vOQ@mail.gmail.com>
X-Gm-Features: Aa3M54qW2PKIq8X1gOX_bMMwu8uH8L3GvzEJLg8Kf0z8UDOK2nk44wanzzIIVJE
Message-ID: <CAMuHMdVTqmXLZ-Qa=2Tt0kOgf=M1QO+MLfCgzTEf9esZoO8vOQ@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] init, arch: make CONFIG_COMMAND_LINE_SIZE globally configurable
To: Wilson Felipe Pereira <wfelipe@google.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Arnd Bergmann <arnd@arndb.de>, 
	=?UTF-8?Q?Maciej_=C5=BBenczykowski?= <maze@google.com>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>, 
	Alexander Gordeev <agordeev@linux.ibm.com>, Christian Borntraeger <borntraeger@linux.ibm.com>, 
	Sven Schnelle <svens@linux.ibm.com>, linux-arch@vger.kernel.org, 
	linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Wilson,

On Wed, 19 Aug 2026 at 01:17, Wilson Felipe Pereira <wfelipe@google.com> wrote:
> Currently, s390 has the ability to configure the maximum kernel command
> line size via Kconfig (CONFIG_COMMAND_LINE_SIZE). Other architectures
> define a hardcoded COMMAND_LINE_SIZE macro in their setup.h headers.
>
> In some use cases, such as netboot kernels, rootfs configurations, or
> larger initramfs setups, a larger command line size is required. While
> for embedded workloads, it can be reduced to save memory.
>
> Move CONFIG_COMMAND_LINE_SIZE out of arch/s390/Kconfig and into
> init/Kconfig under General setup, and update every architecture's setup.h
> header to define COMMAND_LINE_SIZE as CONFIG_COMMAND_LINE_SIZE.

Thanks for your patch, which is now commit 1187dd34054e6815 ("init,
arch: make CONFIG_COMMAND_LINE_SIZE globally configurable")
upstream.

> For user-space API (uapi) headers, wrap the definition in an
> `#ifdef __KERNEL__` guard and retain the historical hardcoded default in
> the `#else` block. When user-space headers are installed via
> `make headers_install`, unifdef strips out the kernel section, ensuring
> the same value as before for user-space applications including
> `<asm/setup.h>`.

Just wondering[1], what happened to "[PATCH v5 00/26] Remove
COMMAND_LINE_SIZE from uapi"[2]?  It seems all parties involved in
that series were CCed here, too, but no one spoke up?

Thanks!

[1] I still have an earlier version of [2] in my local tree, so I saw conflicts
[2] https://lore.kernel.org/20230306100508.1171812-1-alexghiti@rivosinc.com/

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
