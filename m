Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798680374;
	b=QZpACP6ynoXE5CZeQkpAYbaFzqqy88GwyFoV+Sw0zQ4/DPtqPfvoggcT0zUDIrBuXA66
	 7mcQOhx4nLCKEDTZPNHHq8qbq5ZAvXl/gdOcNtSxE0paT0B15wQQHc7q2DM1wnyIAwPe8
	 +oyiziu5p1b5wqFhLXeXC69KKukl2MaWHP3APsWFRI6FgchqVvD88yZrpDKDRyvhjM2lL
	 GB7rRdkiTnRnwCUvyRmpTaTngE/jd0f+zUTv4LzMt/GkP9Mr0lWHQMya3JVHj+WVOiXk0
	 CGkhIv5mT7DMxkfM5e/pHLk37rE0OVSq81bNQglmx5U7r6s26yRwDQHKpDLjUMosWgw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798680374;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=bMtXIbUoxNzWpCHl3sVfHaEFb/6p5v3Oo7fM12WOWsA=;
	b=QtY0VALi09/qD3zN9TNQ3nuH0Yp6m+KtMiJHq39hIKQ2yi1mxY3eSYlvAJCyyT2HO9jQ
	 Uvw+Wrajrof84aVc/qrCoCvmeFtlSDar+2ZHJo8fyBIq21QyW7GXhG9haSwxv7M7pwBrG
	 a5b9L3GwhpAnhVdrliO/3jaVVzicWUdKkVWeWJKQ5BHXDN5yrphNSpInCiopbTZTh8TIP
	 mrBrbTNco+im+hl1f8DajB3YhUeac83egoexw3y9yNRX8L0XHVM7mznDMY/CWyv9bNEoa
	 ilhTCpVKQEkaeWdROQPcWWSkPTuPWUxYuCBOROOlmnf4Lfd7Sc3/56yn9IeDQc3tyhw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=Tiurmqf2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93365606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 01:26:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93365606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=Tiurmqf2
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38ab8092b33so11650349eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 17:26:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798680372; cv=none;
        d=google.com; s=arc-20260327;
        b=Sp+7r06KPZwLkszi10tdc9tz6mptMVHhghgpCx6reiU9CkmxX2gFBpi/GJN1TVW3n6
         amW/Wd0TKtYGWIAdNds11MLPKl55zG1vAjMWm5vVWae+6izY/z+Eo2qK5YdaG/AZVHwc
         Pc/Fg4+MgKbmzK9/s3tdUb+FqG9ceTWErPxLSIdz+zH0pGgkoII8/xFZO420x4Jx0/MO
         CMgf2nNXc3VuyZL3mIaUNl6+w4DWiEtbE2/EYUuEfx9FgjqAjDtmjUuQkVKawpNaVKUE
         gAk5kdhahOzBX3j97d21Dtu7dw9opOuJJEd3vhXZPyq2s8cPOmyVWdwBsrJlMGUNLE7H
         ZRWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=bMtXIbUoxNzWpCHl3sVfHaEFb/6p5v3Oo7fM12WOWsA=;
        fh=AB5UofMrQcVYYaJunzrcS6RtFb19Lrh26RDwG4nabLM=;
        b=E3BFiv0m2h7CLOq+YlwdkjzPUypAxsyKO2Veg0UJ8sJzb38lhkCmdRBB352p5MUwAx
         JKdyFZ+SHu+xYr+J+Z0r2nD49HGtks3/FRGK1s7hmbX9TSLLaHBF2Xv64QFVGhDa3mdz
         9BktZlrmZIj19vdckpr/KJMV+FKDkCPV171Vh2ER1AlfmPaW1A7mceGgHnSO+merAANO
         /GuISqUH+x9fRNngoLQm1bwX4/wfBN0kk2qk6bSNWU4pWkRAziNa6elu0xFRKAGPOm0q
         Q7dTzHmBvyVvAtZnFgt403+wqhWziwPCy6UOWt7r07lO5UFM3LeJ9/MuB72I80XpjHZ7
         ESAw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1798680372; x=1799285172; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bMtXIbUoxNzWpCHl3sVfHaEFb/6p5v3Oo7fM12WOWsA=;
        b=Tiurmqf2r8Dxzm4kQdamitX2QaIPKN8fo+O/oWQbbpEFRGoSvMydr/P4OACm/D0g0F
         wQQ942KToNl5Ou1GwHmxpBKN4g8J53YDP+iRDLbpsF3t0bnn01bB61q/ZsvfC3lHuOVC
         e72ymwTovz6A+dRmpVtvhe4P5DUp8iOTBDPcA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798680372; x=1799285172;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bMtXIbUoxNzWpCHl3sVfHaEFb/6p5v3Oo7fM12WOWsA=;
        b=s/A5yzho3jqrs2M4N23kj8wEsqArynYS3A01RSB1XC+P8LwFN2dGV4yqqnULn3aYOW
         PVnVoD9a/HHuQIjUgnvcuded6Z8rlfd2yAYu+MyYU31J9UI5ZQtGfLQ/AOG1RfA7b6Zu
         3JaVg0+Ay6TunKjHrE9PwueM+QExkdEurZGh25EiaEtUoKV95/XKBFOX7WC7ppJ7A15J
         a3Y/XkV87MnCXHKmYZ5owF5oAuhlMq/weYBFW0J9EOA2bBT4kPsGzJT7cdH0f9XRrCSU
         WL/44nQBrcVG9kC8Q2y3TqKg+dOFNaLPsuUPU8kfiRDmPeNXivU/WfXfPYm0leEhrzpy
         zdrg==
X-Forwarded-Encrypted: i=1; AL+hErH5sezHF3ggSeQ7e6EFob9+URBhcNPpahL0oZV+iEWrmkNKOZPHz0nB9YIGY7EvRD2Id6zMm1TURRy7Eww=@vger.kernel.org
X-Gm-Message-State: AB4q+uGrgwM3Un8UT7ySTIf8Z+mWjH8/KvmXPgOwm361DIOaLIlNM1gy
	Ku43u78HcrfOwcVjRgBW+vQuqQVhXXoi7Lw4inHBdbx+qgsIn/yFOYXeWeYSaJYffcPaC2ObF5+
	ihDVC5esQknQcuxhd9Mim2SCogOPMvcvBFVkCRUPoNWShbs5BpVk7jlX8ew==
X-Gm-Gg: AZFdTZei8P/bXOA3IXLFS+H4ZWufDPv9yX3WvIpcKXDc/xJIiV3KqPhcMHF/IPyzgtl
	Fch02wmVInXwNesSSRyilwDwEdM1niVLYJXJN4mqLUXsFkVXzGbZHXOR5z0QNOcfoZV6/KPg0Sv
	St84+sCDxSin32ARh4Uw18g0vU+MAu32HVgnYVcSKejAhUj1eXRfRExUijzdpOHktKp5SdgV+E9
	REy0CSTSVXYwEN/v63OfafI/D7h33LMl9p8HkIlCVqW4cSUKzZhbbFU4jj7hYCLoPQjRAqsWfMa
	+uc5BOhbQ0laAUZqKkp/hrLSunOuE6hmhRJRyLhb/FYsTDU6lEsfDqZTlnxxDKH41+Ci7NSFXr3
	3JFZmLyZCRIOd028tuqHgCZai8lKHfCGxUaDrbJ4q/z7cXRatoVS3ooA68C6FSYNV9ki5XlPXaS
	aBF6azYlpC4tmhg0wY
X-Received: by 2002:a05:701a:cc5c:10b0:1b5:8f22:9803 with SMTP id
 a92af1059eb24-1c9b3734a21mr25161703c88.1.1798680372423; Wed, 30 Dec 2026
 17:26:12 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260924111851.3501100-1-daniel@0x0f.com> <azWiibkZHDtSAlSe@gallifrey>
In-Reply-To: <azWiibkZHDtSAlSe@gallifrey>
From: Daniel Palmer <daniel@0x0f.com>
Date: Thu, 31 Dec 2026 10:26:01 +0900
X-Gm-Features: Aa3M54r--mt6yauSw0FXRRxQohnoT28nHkdo93qYeq7TL5tV0w_TvWPDzk4U11o
Message-ID: <CAFr9PXk-Uv3p+dvGfbUft8_FQWWeZsmzN6qkSYfWdSL_q3kcUg@mail.gmail.com>
Subject: Re: [PATCH 0/2] Make sun3 work again.
To: "Dr. David Alan Gilbert" <linux@treblig.org>
Cc: sammy@sammy.net, geert@linux-m68k.org, linux-m68k@lists.linux-m68k.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi David,

On Thu, 31 Dec 2026 at 09:32, Dr. David Alan Gilbert <linux@treblig.org> wrote:
> Nice! I've just booted this on one of my real Sun 3/60s (log at bottom).
> So,
>
> Tested-by: Dr. David Alan Gilbert <linux@treblig.org>

Awesome!

> Some questions below:

> > While doing the QEMU work it also fixed up some of the machines
> > so they work again.
>
> Is this a separate qemu from:
> https://github.com/MelkhiorVintageComputing/qemu-sun3

This is separate. It seems like everyone is burning their AI budget on
similar things.
I'll have my bot look at that tree and work out if there is anything
we can donate. :)
Hopefully some of the fixes start landing in mainline QEMU.

Since it was pretty hard to get QEMU to boot some of the OSs that use
less exercised parts of the m68k like non-4K pages etc I've started
doing the same thing as I did with QEMU but now in FPGA.
There is a ~$100 PCIe card with a massive FPGA you can get from
aliexpress and that is big enough to fit a complete version of any of
the m68k Linux supported machines[0].

> Do you have a git with your other patches in - do you have just the
> serial or anything else?

Yes but it's a mess. Once my bot has finished on some FPGA things I'll
get it to create a clean branch for you and I'll send you a link.

> Now, to find a userspace!

I have been working on a completely static (no libc etc) userspace
that uses nolibc from the kernel source:
https://github.com/fifteenhex/smolutils
The shell and stuff is very limited/crude but I needed something small
enough to run in 4MB of RAM on a sega megadrive.

Cheers,

Daniel

0 - The current bitstreams are here:
https://github.com/fifteenhex/smol68k-bitstreams, I will make the
tools public later.
