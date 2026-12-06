Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796574795;
	b=OltYOmPbPtziBynXJekr2d1lmLkCDjS/iaiG2gnMkmGgWKSzWpJ7+AyylnhTEU4I45ML
	 A7sVbqFx4ubZYigQX5jiOoT+seqnn1r9BZPXH0YJHGP+3LrmHGSR6OaFsC59lrwRR8Li3
	 QoGr2gdi5j/uFt6a6ioektDZ1ErX5r5HxoH4GpeQLb8SR5kjJaOy+NfhnT++7Q9VRuLo9
	 BGLS9bl5jCDKymEDewKBoyW0PYF+UDblP9CxK6Wj16I7UoGNK+CEy6CWBjen9egf5POe9
	 vo7citOJySjvrRhxa9sYXg5nqpbLVM//yDpaHn7orQp/NkF6rQWlE2D65XYZPlpxAIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796574795;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=lir8I9xObvyi5ybDTV9/grUp+alOPpIIkbDhL5p9Dgs=;
	b=mURC2WcljAnoetmuSs3jmPj7IbgVHTbM7NOygvj/oetQd0otK9ZhXl7gAahJRo2tWD76
	 HTt4w8ofpP5w6C82wTxYTi1prH+kt+4Ilf1Zf4nPYMnFa63v1Ct1Hptk8Nvq9IDZacLLZ
	 MlBFgTgyWqNdwzKylXhGmsKZnRJTq/vNgqYRmORI3Zmyk7yBGcVqz3Zct0ZlEHdr0gQhx
	 l+kRKgH5SQ7TwB01u/WsrTEOPFkli0kAMAt5tGJR95qPjRr0Neh/tsaq9y2Q8WHbHAfI7
	 3V14zeVaDnsD9Zd2W00pC+DCgkYLHQu95TQ3t5Qis11h4dnV+3e0qhrjTprvG2kwJAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.182
Received: from mail-vk1-f182.google.com (mail-vk1-f182.google.com [209.85.221.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 139FC606A322
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 16:33:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 139FC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vk1-f182.google.com with SMTP id 71dfb90a1353d-5f0253fb411so543902e0c.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 08:33:14 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796574794; x=1797179594;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lir8I9xObvyi5ybDTV9/grUp+alOPpIIkbDhL5p9Dgs=;
        b=NLVMmFwb9OC5eC70zTBrHuXEHBU64d1+XeTlR3CevSvgMxRnNKnhsQRA5HCa0yBK8r
         eAaQ27q+02lCkGZfFjvE5tTLKhU6FHBVs8i4SofExT37KCBE6xwNJf8COouL9quaWCiP
         5NK49l/cwIXXuV9hLX/PhbW0o0SwZEf0MIl3+i1LhmzC9qUjs2vbrc8YZ3p6a7k1utjq
         ANkBuwueryVIHujt8taEACG+SJBIbPM8L10FdCy0QNTQU0u/3n/NeaZAflIDDUqckRuG
         04l6JnyqPpdfY9FsxOomb2/Rsqal0p6kIqgsCMILjXdiVOtVUYPbzwpXB2RAYeiWyZ8M
         t5Nw==
X-Forwarded-Encrypted: i=1; AL+hErGIRHA2EpHkL9TZmk/ge/ThS33woyNxL+YRL1Dme6inqbQpD8fYZabHaMIe5PnTpbaYDyH5qbG1udshfac=@vger.kernel.org
X-Gm-Message-State: AB4q+uEi86JQXmI/jq4juiMhmgVjDCiLOH5183QGSXaRdhd055xkfXcA
	IVQuWTGouQj8GrGBF9/43ME/O5ZHCH9jXHgiSyHP69Tk/0RmQ6gOJsXquD9yRSID
X-Gm-Gg: AZFdTZdG8t54FkKTSDeLyHgX9GzHpBdDZOiaJ50+toONg/p4pkegtqi0QyEs/bSsVuQ
	bvvDKZk5oUqENYKMG5P9JZtybuMGjpgKclyUTjJc/SWiuRvGX5CBc+o8ZyMEfdjWKIGfTA+Obk0
	pqcUlfeZ0/hmlSlXgK+SiPEKzVrEZzs28RDivJdMADNEp3FtUr09xwj9X+/IifeF3mA2yG8nR6V
	TntYrRcb3P+BKaa75186urt9QvTZLOZ0kBvZuRshmFJKxGwoPfBlsCQt0WE3tlu1OhK43ysibuL
	AV4IpuCri2+9XzYbrq5PGTISupUbxtG3GifE6w8n5cZ8SfkMq6aEAhtl6sxN/yiRnbrfIfGduVk
	JgEHe327Wl47DmERbr0y8+aXC4D/HxabmoN6tLPldmGjiynsg/k5EcJAO8EMWO/6I3EYq2n9iYd
	PWwZGqbh9DKkEvKFvR3QLlxK410HiH/S9qb2YKH6oeEr7zjAXWO15fImrXHAjufN2VACLlR1k1j
	7F8uZRj1xGEyxCs6pREuCQqtj+i8KnDMHUkGqA+EVFNkyN36pNxQZCSJSIuFZfCL7PyXk8HgGIH
	6X3hry+Y4UzaCa+Nx0kYeDN3Mga82dkiiTyOY/+eIe/YfYR83Nj7HwDRiHoJJjUhlQ==
X-Received: by 2002:a05:6122:e22e:b0:5f0:18c7:6e04 with SMTP id 71dfb90a1353d-5f01cfcb987mr7010154e0c.14.1796574794003;
        Sun, 06 Dec 2026 08:33:14 -0800 (PST)
Received: from mail-vs1-f43.google.com (mail-vs1-f43.google.com. [209.85.217.43])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f01d39fcccsm5156478e0c.6.2026.12.06.08.33.13
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 08:33:13 -0800 (PST)
Received: by mail-vs1-f43.google.com with SMTP id ada2fe7eead31-7cc81984fceso797764137.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 08:33:13 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEyTT7L5MCLnfzQ+4u6Z/kg66KVkNItTqLsmH1qxHYITZ8RphsOBXJwwIE3IFu5YVo5Th6JX9J9Czsl0pA=@vger.kernel.org
X-Received: by 2002:a05:6102:5345:b0:7c0:1d48:b2a2 with SMTP id
 ada2fe7eead31-7daec89e984mr6534672137.31.1796574793089; Sun, 06 Dec 2026
 08:33:13 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201164021.1170152-1-linux-dev@morknet.de>
 <99f5d4890e592841187d73efeb7f4fa5@gmail.com> <0679839b-d603-49a3-a065-9f16f1bbaffd@morknet.de>
In-Reply-To: <0679839b-d603-49a3-a065-9f16f1bbaffd@morknet.de>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Sun, 6 Dec 2026 17:33:02 +0100
X-Gmail-Original-Message-ID: <CAMuHMdVYemmm9Lz--acnXCQr20_nvtJhV6MjdaoUt7dEM=9_ow@mail.gmail.com>
X-Gm-Features: Aa3M54roNVGlB7dzD8HAbrGXXDdUpE9NEVRI7blX7wNsu6qQeri_D96ezDBAMDc
Message-ID: <CAMuHMdVYemmm9Lz--acnXCQr20_nvtJhV6MjdaoUt7dEM=9_ow@mail.gmail.com>
Subject: Re: [PATCH v2] input: amikbd: fix scancode to key code conversion
To: "Steffen A. Mork" <linux-dev@morknet.de>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, linux-input@vger.kernel.org, 
	linux-m68k@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, Debian m68k <debian-68k@lists.debian.org>
Content-Type: text/plain; charset="UTF-8"

Hi Steffen,

On Wed, 2 Dec 2026 at 16:53, Steffen A. Mork <linux-dev@morknet.de> wrote:
> Am 01.12.26 um 23:10 schrieb Dmitry Torokhov:
> > Commit 5fa28ea42f28 was an intentional change in 2006 to keep 2.4 Amiga
> > console keymaps working, and Roman Zippel pushed back against switching
> > to standard Linux keycodes when this came up again in 2007:
> >
> > https://lore.kernel.org/r/d120d5000705031217h64db0644qb1e8bc8d8af6e78c@mail.gmail.com
> >
> > It has been the driver's behavior for 20 years now and changing it will
> > break setups still using existing Amiga keymaps. Unless Geert wants this
> > change, we should leave the driver alone.

> IMO we should rethink the 20 year old behaviour since there is no
> scancode mapping in evdev and X11. So X and espacially xterm is unusable
> with the actual amikbd.c

Unfortunately currently I am not in a position to test this.
This definitely needs synchronization with the distro people, as
recovering from broken keymaps is never fun.

BTW, which X server are you using?

AFAIK there is no more support for non-packed frame buffers in recent
Xorg releases.  XF68_FBDev was removed ages ago.
Same for KDrive/Xfbdev, which gained non-packed frame buffer support
just before its early retirement.

Gr{oetje,eeting}s,

                        Geert


--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
