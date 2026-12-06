Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796588696;
	b=D52oyAIVNd1AGZoz49HpfRW4PqkSxHrD2fHIGuuMTFIMQ9jqkz6wgP6Ri6rz0jV87I6m
	 zBlvS8m34kk5mOtr/gCSeVsrBpTCuZZgJgwuit5HnOrYIocmsq2a+Z6L5DbMIifKY4/Of
	 EF5bre+yla1JsE/1I+rIAEjX13RjYTTJaDse4HHT3OBkiFBvWZke3h3X7DC+4Kso9uHKZ
	 QqZii9Cqg4Kpe1HgAasZsUG5xAnlGpqD853UBoflNOoQohusVxMQNZtXRm2nL/1DlwP7v
	 ktRQ8fiYK8w9jkd9T+enk2/rmJT/zPKYnDl1b1WYewtbKD4/yJ4jG9uzRRPcSFJsU5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796588696;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=t/XtdlvN7Wa7mqy7M+UlrfGsH63zqeG7+7eIUq9g/vE=;
	b=x/U/beissioy6MfbCDdt2/VvKya9kah11+mZ0NXVIQVPNi/JKO1ZIbEPquteWDDQa7xI
	 LPwY8iwqd6hc6GzwDhX8VeLCva48ccilKaYRBPAEH8ghYxWNeHlLBnWHO4IWsjI3Jlkip
	 Dlh5Z+2vYp+9zSOH7qnaXXdpSIJQaS7dgusCzjkadFyyXL7sOXegcz6AlbBV9CA4F6cyL
	 fDsdOKe7Y95FCh6b+yXBTsBs9wl+uzsP1dH9S3a/kswhw/tl4+vrgSHd6Zyhzqx3mPOJ6
	 5V1PfKbGiTsdpoQMu20z+hPB67TggnaGHOsZGJMgNrG4uAm80+b51wdZz41rxkXVQZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.217.41
Received: from mail-vs1-f41.google.com (mail-vs1-f41.google.com [209.85.217.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6824606A334
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 20:24:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6824606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vs1-f41.google.com with SMTP id ada2fe7eead31-7d2eba2b74aso1469401137.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 12:24:55 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796588695; x=1797193495;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=t/XtdlvN7Wa7mqy7M+UlrfGsH63zqeG7+7eIUq9g/vE=;
        b=NgKqWLrxelqnGGf9o49DAm9IvHgf7PQrBIRvz7n7Fr5NoDJQHdw/P4x8xidaaP3zOa
         HZY3IUNmf/TeG2Hur/eiLmkSS6EX5rzDzCuRC3sBEoXjT+T58oyk5/ARoPPbsi67b0wx
         x28BssEeCy7KuyI5prS46kRPS9K61TpvfxD3A1yyKD1b1Rp8rKx0zleZNcf+kWVrLUX9
         vCy6mE3AgtRsIMXz9vqwVcB/Qp1VS8uI67gt7tKVXsQnDpjvRtKLSjBCc9u2MMCKOynX
         XgsrlkytG+Y1Es0gcC9V/4hWSN3sFpF84WJwS8A1vJteuMyQl/3aOgzlZbk7cuMn3O6t
         +W4Q==
X-Forwarded-Encrypted: i=1; AL+hErFheMTwevcuvt5mWNhceplmUiXBkG1L9NQC7sq4LEO58dVhaaxO788SdCPyKzGXObt+iZlOLlcNFy04xY4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjSvgviqJ0VuHWH1SlzWbpAZqfdTnxgxLuyNzFPaQFUtljKfdd
	Dc2jl+9m7XWc5GazSN5XI+Pbcd8PQXDST6gZj2pU+rbKcjsGHVyjDBmjX2OAun/U
X-Gm-Gg: AZFdTZel5Cc8QBPq/1YF1ehblUC85IyYRhEXwbjvxByqIixbwm8+6bnt1ziKRlHD+QE
	fz6cT94P6CEILK1opOR0lPo95Iw2okc2n2kf+5xuxU/rUcgbycz0y22edcnaaRIAL4B831U6aJu
	hCQy8XJ8rRs0qU71/DprRpgQZaHuO1xc1cPOO4F1IkVehteyGM/1xyWCpUciFCmCs3LQf6rvQ08
	oOSQjvAfwrbb6SghqJM2mSmDKgLJjSrWLsK/P5I5yhwXtw1NuAQjfZ1g52EgAdF6rC/yiyd+Mk8
	oxt9l9aCIUgqSQYyhKZOlhBhcgKifvlDOAWZkin1aNXZx6f+dVfheShQQrqbxaF7nY2wEDF7t7L
	q7aQY8iXg9Bs4njnpL4mvY/TZI/Jkl4EEZaGJ1n2m+/wEL+dsYY416enaCFgN8uYzmZ5nGMalmv
	+HY981P1yTzHFFAQ6VwToPdoPhbNALujbsja1EmplaxxC8iXpNgWJchItKCX8LHbDY+HB78XqpU
	MRXyPqVny244AmNqfFzQBTig01EcP804/LGwQjqD3+iAR5vFJKTT/R2gHcfnKF/QtQs5oTncM9S
	Y9tcGMkhGiZ3qzElT/fqLFftK3inShrAkF0pxepInjCnSG40574kYBgpg6i/zwfC2SbGyg==
X-Received: by 2002:a05:6102:3e8d:b0:7da:d322:1188 with SMTP id ada2fe7eead31-7daec7d65a1mr8084437137.22.1796588694755;
        Sun, 06 Dec 2026 12:24:54 -0800 (PST)
Received: from mail-vk1-f172.google.com (mail-vk1-f172.google.com. [209.85.221.172])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dae97498c9sm4616274137.7.2026.12.06.12.24.54
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 12:24:54 -0800 (PST)
Received: by mail-vk1-f172.google.com with SMTP id 71dfb90a1353d-5f031bfe1c6so490946e0c.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 12:24:54 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHsfY+HDz21oJZjDyZ8aVBK+or94iN6s6d4JsLO0KVAIIEJIknBjLem9iYUCQ27+G5PsEw600VCaVqgGLA=@vger.kernel.org
X-Received: by 2002:a05:6122:431a:b0:5ea:9ec6:72b1 with SMTP id
 71dfb90a1353d-5f01d1756femr8243891e0c.23.1796588693875; Sun, 06 Dec 2026
 12:24:53 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261111163735.227286-1-p.pisati@gmail.com>
In-Reply-To: <20261111163735.227286-1-p.pisati@gmail.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Sun, 6 Dec 2026 21:24:42 +0100
X-Gmail-Original-Message-ID: <CAMuHMdU8FDeKGPXT6npYPpZCMa+fwqVzE32TMYVjpuJFRTn_tA@mail.gmail.com>
X-Gm-Features: Aa3M54rK0EYgwdx2KmoQ4FAVKdyBdtDcGAzFLAurAdwFVOlFQPJeD33dgWAqjJ4
Message-ID: <CAMuHMdU8FDeKGPXT6npYPpZCMa+fwqVzE32TMYVjpuJFRTn_tA@mail.gmail.com>
Subject: Re: [PATCH v1 0/7] zorro: add a CS-Lab Warp 1260 MFD
To: Paolo Pisati <p.pisati@gmail.com>, Lee Jones <lee@kernel.org>
Cc: Damien Le Moal <dlemoal@kernel.org>, Niklas Cassel <cassel@kernel.org>, 
	linux-m68k@lists.linux-m68k.org, linux-ide@vger.kernel.org, 
	linux-kernel@vger.kernel.org, mfd@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hi Paolo,

On Wed, 11 Nov 2026 at 17:37, Paolo Pisati <p.pisati@gmail.com> wrote:
> The CS-Lab Warp 1260 is an A1200 trapdoor multifunction accelerator: it
> contains a 68060, an FPGA, an ARM co-processor and several sub-devices
> hanging off them. The 68k drives the IDE interface and the RTG display
> controller directly, through the FPGA; the ARM owns most of the rest -
> USB, SD card, WiFi, audio, the Kickstart slots, the CPU clock, fan
> control and the board telemetry - and the 68k reaches it through a
> dual-port RAM mailbox.
>
> pata_cswarp, merged in 7.4-rc1, binds the board's Zorro device for the
> IDE window alone. This series puts an mfd parent on the device
> instead, hands the IDE window to pata_cswarp as a cell, and uses the
> mailbox for a first set of board functions, exposed as sysfs
> attributes on the Zorro device:
>
>   1-3  the mfd parent, pata_cswarp as its first cell, defconfig
>   4    the dual-port RAM command channel and the board identity
>   5-7  voltages and temperatures, fan duty cycle, Kickstart slot
>        selection
>
> The layout - an mfd parent in drivers/zorro/ handing cells to the
> function drivers - is modelled on Geert's Zorro MFD experiments [1],
> which were the inspiration for this series.

Thanks for your series!

> The RFC [2] got no replies, so its questions still stand:
>
> - Geert, does this fit where you wanted to take the Zorro MFD work?

Yes, looks nice.

>   Should the parent stay in drivers/zorro/, as in your experiments,
>   or move to drivers/mfd/? Lee, I have Cc'd you for this one.

I had expected drivers/mfd/, but apparently there are already lots
of "select MFD_CORE" outside that directory.

Lee?

> - Would you rather see the voltages, temperatures and fan in hwmon
>   than as plain sysfs attributes?

Yes please: sysfs is only a last resort. So please use hwmon or IIO.

> - Writing kickslot makes the ARM reset the machine on the spot. Is a
>   sysfs attribute acceptable for that?

Not really.

I haven't looked into the full details of the code yet, but perhaps
the mbox and remoteproc subsystems might be helpful?

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
