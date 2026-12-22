Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797939526;
	b=BqT7C4fCTd4ScHsauKupcGu+MipLnwz8jwWsLEeCzh5qF3GmkxVOn/f2ji7yz5gD05+D
	 DzyO181QSYjcljOqNq5mRBBo1eqcNEEDlEKR3lv5iUXtnlbJUNxVeAVYmPK2wyOf3sH5h
	 OrC4S8odA6Xc5tk/f2KV2ZEPf22fCP4uF3pMYgLpcGOAf/SRvSX8Rg3zeXMx/+smIoQ1M
	 /zFbOHiWJgNdg/LhCUf418mVA6Zuxf32cFNcYJZFc444AIiNnyiXAGkmHWBmbqRwtepqb
	 YORExBWeTa7d4cFO0KJ6KmqChLWjZKOqHU7xOKTgkBiIbr6QJIkb7WZ7KZ83/ejfkkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939526;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=hgLSFFW4x7HImF2JlDOaPhnoWn6G79V98W+choo6780=;
	b=vQZSYr7jnphaPAtGU+S6NdobcniEPO7U6tuuQ77OZbqfhU9kVt6BhVYy56hETeHZCyH2
	 oDUQFS6BO3RJRcD24VAQlYnI4JKbo11lRRw6fwjGHIyCqcucmU4C6lucQVqmx8BMqlxfk
	 XMegu+6uqeJUFk1YZdIWrFAztHWQNbvhcx7ZYhbLJji/9k4Vi/+vH35+ug+glRtkuInHA
	 +/uxHpSWsLo0UOTw4qp0Ugfyx8XSLjwRjMDO5e2W1hyAfBQnhrv2xTsevRt0sg53eccRn
	 yl0YeoK7XY8yTuLI4LpDrLYnwqaRnMSulEySeEMW3flAb6oldf1g5SkYkI3mokweeNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.176
Received: from mail-vk1-f176.google.com (mail-vk1-f176.google.com [209.85.221.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3B7F606A697
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 11:38:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3B7F606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vk1-f176.google.com with SMTP id 71dfb90a1353d-5f1cecbcc5dso230794e0c.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:38:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797939524; x=1798544324;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hgLSFFW4x7HImF2JlDOaPhnoWn6G79V98W+choo6780=;
        b=vHumuCd/YyDR6dOlWWUY/xZZSzgzbcRIajZlRY2mbNEALns+WfZovbNsRbHjRaXFIY
         2BM16xMmo8A6UXitdhZRV7+h8GnUhMfB00Hl2JZIO/NP98FajSECMSHfuuzFwudls6fw
         VV1QE8uwq3e0e4AMgqU0WwFvcfIb4R4MV6ytK8DYP9/jafuzOofZb7RFgj3ZiVuE14gO
         Or0AgtHXkXxElmQ5SbFreOJy/xZ9fUbZD/nIC1N8FWlbHfD4fqirDOQWIqVW5DMxdWj5
         IWOqupyjEx82vqDoKIxDScCJgD0PR3diFSL6pMPhkkUIEBmh1hsl7qfqExVy575VB9Lf
         6ijg==
X-Forwarded-Encrypted: i=1; AL+hErHW59sq761mQDoQDoxA5ocrCae0O+WfWg//wsQHCwnxpwYEBFDjZWobDUkKljlNCJT+1CBWN4IrgogtUE0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEIPRrn0NoP7p21SPUtVbXiiFrWbppcoi8t7AaoCBBj/4uNgBGQ
	MDdCH40sNhYIg/jz8E8kzIo4m2ns81oplQWmnAhOsbnWjuaD3K1OvUfIf2bJY7md
X-Gm-Gg: AZFdTZc/73uj2m0CQbY1raOVH1m+MpSztg4XVlwPmx3p1vcJxhlrNDWfGH3CHFY2r+D
	GMojwJcPQtJEhz80KMMAAii+XFMgDYT9/apcwzNKAjYkC7R2XtcczmsBCsv/REHuSGUoH+zp0Gq
	3Q6narhkvAyvVXR8XF06HupbwRp3NAQQUlYgdA+aOUBrVfAPc3/bS9bmFz9vrL/m7jWwZEsgrJT
	pC9S+LLpJE92HLbXYoAlH9Za2jfVLmBg+QXkIU1+KShA35lIrROWWgfKneKssvW6tHPyfeFRpto
	JnXZwebzc5XgNqViCU2wWfQcV54Cqyrtw+2F/bmntIZBakB4oai8RjEEaCcofAdvBLAnAlm025M
	qYjt/WUXosGPE6XmfzusSRDPqRrZfQarAkIB0txz/IoFAnQHZ9iKHR2XRUgNIM8JlbM4XNleKxg
	z2yL0wOeQBPhc++d30BOStm3V7hIbSJp4lH7C6ggCUrQs7UAv/9/cb+VP0JtsO502mkFakHzaQ7
	eu3Y/C7AugjhhRt7K4i8gsHutPIzntjteaf5MSTaaubhAjTeySaaPuOe+pi1lbbCHN8sopeMqT7
	rWlMgwS+yK39658511cdQrpTrXflwPb9/hg35NueNkHUZ6M2+GrSGkF104csmuCmoEL6NpMMkOL
	tEOzueaLwOSlS
X-Received: by 2002:a05:6122:d9b:b0:5f0:ef8:8a79 with SMTP id 71dfb90a1353d-5f1f4a438f8mr343113e0c.0.1797939523607;
        Tue, 22 Dec 2026 03:38:43 -0800 (PST)
Received: from mail-vs1-f53.google.com (mail-vs1-f53.google.com. [209.85.217.53])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d901270esm2873476e0c.5.2026.12.22.03.38.42
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 03:38:42 -0800 (PST)
Received: by mail-vs1-f53.google.com with SMTP id ada2fe7eead31-7db17787a16so179395137.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:38:42 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEPOal2MqSatmMBKtaJXKKboaI2RjF6QVXRGetZn39+0hr7ySQm9NWAxx9w+Z0OOWKwO2tJ9vMxitY3Tkk=@vger.kernel.org
X-Received: by 2002:a05:6102:c91:b0:7a5:7282:1994 with SMTP id
 ada2fe7eead31-7ddc004cafdmr339535137.7.1797939522462; Tue, 22 Dec 2026
 03:38:42 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261103-async_tx_dma-v2-0-3afc7c59362c@nxp.com> <20261103-async_tx_dma-v2-7-3afc7c59362c@nxp.com>
In-Reply-To: <20261103-async_tx_dma-v2-7-3afc7c59362c@nxp.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Tue, 22 Dec 2026 12:38:31 +0100
X-Gmail-Original-Message-ID: <CAMuHMdX=PpXyeDkY6Z2XtE856S37nnW-D6i4TiG0reCvQ39bKA@mail.gmail.com>
X-Gm-Features: Aa3M54pqL5jXAhHomzN4kPvi9mXp2oxHYdPm9AFeqs__nEQVXH6jmdkAFiZRYmE
Message-ID: <CAMuHMdX=PpXyeDkY6Z2XtE856S37nnW-D6i4TiG0reCvQ39bKA@mail.gmail.com>
Subject: Re: [PATCH v2 7/7] async_tx: Mark as Deprecated in Kconfig
To: Frank.Li@oss.nxp.com
Cc: Herbert Xu <herbert@gondor.apana.org.au>, "David S. Miller" <davem@davemloft.net>, 
	linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org, 
	dmaengine@vger.kernel.org, imx@lists.linux.dev, vkoul@kernel.org, 
	Frank Li <Frank.Li@nxp.com>, Dave Jiang <dave.jiang@intel.com>, Arnd Bergmann <arnd@arndb.de>
Content-Type: text/plain; charset="UTF-8"

Hi Frank,

On Tue, 3 Nov 2026 at 20:57, <Frank.Li@oss.nxp.com> wrote:
> From: Frank Li <Frank.Li@nxp.com>
>
> The async_tx framework was introduced to support asynchronous RAID
> memory operations and DMA offload engines that were common at the time.
> Today, adoption is limited, most clients use DMAEngine interfaces
> directly, and the framework's dependency-chaining and software fallback
> features provide little value for new users.
>
> Maintaining async_tx adds an extra abstraction layer and ongoing
> maintenance burden while serving a shrinking set of users. Deprecate the
> framework and discourage new users in favor of direct DMAEngine APIs.
>
> Reviewed-by: Dave Jiang <dave.jiang@intel.com>
> Signed-off-by: Frank Li <Frank.Li@nxp.com>

Thanks for your patch, which is now commit 05da8499983c6ec8 ("async_tx:
Mark as Deprecated in Kconfig") in dmaengine/next.

> --- a/crypto/async_tx/Kconfig
> +++ b/crypto/async_tx/Kconfig
> @@ -1,6 +1,6 @@
>  # SPDX-License-Identifier: GPL-2.0
>  config ASYNC_CORE
> -       tristate
> +       tristate "Async tx core (DEPRECATED)"

As already pointed out by Eric Biggers on v1, this makes the symbol
visible to everyone, so now everyone is asked about this deprecated
feature when configuring their kernel?

It looks like adding a dependency on its users

    depends on MD_RAID456 || DM_INTEGRITY || ASYNC_RAID6_TEST

instead seem to work, without complaints about depends/selects-cycles.

Gr{oetje,eeting}s,

                        Geert


--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
