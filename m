Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797648156;
	b=wHG66YBRzghHIGsr9C9VGu04bm/YbcVCSYiO7u46g0qiyOkJokXa2pfkcw8DZ7DyqdYf
	 KEtWyFDIFATrq49BbaRBUPIiJ0/0RbLNIeGBFkxkI2so5QmoEyGvw1sYij/3Q3UINHd7P
	 LkRpgZJjmald1v/WCkZ2yXQ8d2rIWpl7NW9F54mb+2BXJ/VHCgT8Eciqk4nqLyXCD5nwe
	 tIfezzOmULhu0is840vc/SgPvMoJsLF4El/4HUcpMs6950TBM0yPaUtYlP2Y2HaQP+w4B
	 zVKylQbLJ9eu4v8DvqSwr/US1PXPriELmHyU1RETNpS+g86Z+fda3tu4Foxkld5oWcw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797648156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:From:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=AIGNAW8oYNpzenBqbggSyPfzilUDZ0SLVgQJwywTvTU=;
	b=k5hohDilb8tMGbV5U41F2dP+iC5uOLfflZWi9sdyL9al6i0OJ/G50ZP7t6DxbIE7d0cq
	 i5i08fljDMK28+/GfTQsMN7J6AzH4Lf1MlQqUsxpCWa7ZCwi3c9ltRh5lEUvUe9+oMbWB
	 CZfnWculnLymM82nfnPEcPY/hiDubnsgz0sP4KiCjmB1CRwII9xGT2NXfrTXna/Zwgj9I
	 44a/dAZVeKgn5fu+g9jrSxLsgXOpmPGbQaPiS/9YunChyV3ln4J4vl7Ej2VK0ZVfrtLxu
	 /plamLIKLTJ/RjQwcln1F+nWpLJ0WVZmWMY7y1qxKppA0w6XMxYEQXJrlxj0Ystf1Tw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aya.cx;
	spf=pass smtp.mailfrom=aya.cx;
	dkim=pass header.d=aya.cx header.i=@aya.cx header.a=rsa-sha256 header.s=google header.b=f9aeMXD5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 588F1606A32D
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 02:42:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 588F1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aya.cx
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aya.cx
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aya.cx header.i=@aya.cx header.a=rsa-sha256 header.s=google header.b=f9aeMXD5
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso3273114a12.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 18:42:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797648154; cv=none;
        d=google.com; s=arc-20260327;
        b=U8IYDER/Y1EAn0auyoiOJ4AblfEOMjTS76a8vyg6JyP0LIukironAAMZsOZxhKNnKz
         SB8o3zfXHIaG0AdlFVLi9edtT/90G9FU1vsHXyv9CH2PPUXGDyhrg8Eoz7kz+iA07YUd
         HxXGTVEi3uZxFcMMzwS++mzmNa3AW+/PFdm9b3jUOrEz/9CCREjfHyz5ViS5bU6gljCg
         0jgXxsHjvB61pS2mnXXfJEBgCAWgXi1YHiijaKuXFwmFKLexqcCjERVYbYxa7Rx9BE79
         kQE+24eQvDK3UssV2Ymn+3TwJCg0tfgfN+3UW6k/Wa/JEkg4Zq0j2rZAuf7c0BaNmTRR
         DkFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=AIGNAW8oYNpzenBqbggSyPfzilUDZ0SLVgQJwywTvTU=;
        fh=mAEC2OMLINSwz3dT82sgKJYQ/+/fkUreRi/Oa+J4XIw=;
        b=q1aB9sZN90hjnqvTRc9Iz0F1Wic4V2/bk/xTQju6GeLvkWILdhmXJU9fn6N0akJy0k
         TK7K1ryLt/xEvTKikG1lsHapAmNiolXsh37eWMJmWuiYOJ3rFqPkk43ebp+f13KGkOOH
         HjxL5JUIbIInt/1P2LJIi6GtW61F3kNSsxoWhLGW8eQruRcQL+vo2iUnCwqWS4973Me1
         uLmfo7p9ak3igYUmA5oiF42EN226iodHlBWgMi/VOo+KO4rM5EQGnRoYk+0etzkCsQzV
         RZ0XUrowAki+7Al8uRtF3sLKlogKb8nsYmWasmb4lOf8TXRwaRtbC1mCq6+W7CgzLJ71
         FPNA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aya.cx; s=google; t=1797648154; x=1798252954; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AIGNAW8oYNpzenBqbggSyPfzilUDZ0SLVgQJwywTvTU=;
        b=f9aeMXD56i75LaKeDysJkBiVjVt0mt61IOIvtQOqS87JS/ny5q5dKdrgewZMP6WxWA
         x+usvuE+/1JuHpb33aTMPIeWnMvadIomjjM1/q6Y9fWEMzGFyEF5dhHj+BbL1SAj62b9
         MpIoVxf2mt8gx+rlF4LX+nih0pIKSG12UKEiT232CtQE4/0/HFqIrLkBh61Kz5v+7W2v
         gk53Zguo8PaB7Ce+40X06emJmFE3zs6585tr2ObLM/bCey3Z/pA/en9XKJsxLhgRb5K2
         H/V++R7rTSt3wdxuyx6NgPSvyApx3S318W2fxu5d+0i4VcrO7kkwzcMFrHX/e9aCHjku
         sGnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797648154; x=1798252954;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AIGNAW8oYNpzenBqbggSyPfzilUDZ0SLVgQJwywTvTU=;
        b=cmZm9PAlTdDpNOPlOeakvQKJI+Lex00Kf336A8NQEyEhVzO1G9hf3lnP23tml7g4+G
         gVtu6uNiinXEWFBd1amI8ZIStxEe2VkOujkitY9Kuw+i6PCfiTYGLZwooVOZSVYDizQ4
         P7nw19mN7gJuvpwr0prqmOqewCht5HYEXGS0hyIzZhgPiY7CgECG9mJDOwmJ658xle58
         AnQ+ByqQ8vuNTbGaMB352JU+NLKZtwrbtdq1udaNCAnY0xJjVqijQHZLbn5rF4Q/F9bZ
         Eeef7ru/z5Pj+sz4FpZaUet/sNbTuiOT5n2WQg1VrxsRDCpm6e2g+btPiAF/BQ/T4h6G
         xu2Q==
X-Forwarded-Encrypted: i=1; AL+hErGNN6gH6nceEs9mnyTaSJDNVPGnhQ8bc7qJWnWKUK0/Xgyoy69eyhoS9evo/F0I8t671/9IlyrQfCopbWk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOAggPGaQ4P6BOa44623S+kw4OW7aydwqwKAWEQ09Crp5dypKL
	dOpAnUCztouDiRO5CSOIS1RuQuT1/DvQrl3ZkwzPR/OKBBMf28pFT+diffJgSClXIi5LjPC7xJR
	AMhRghu9VnlWgi7ismwzp7sQveR7pSWY+quBgmGqfHw==
X-Gm-Gg: AZFdTZdDsespwTu6C3+TLrXYE1L+AbGFNfHq7w88vynN5aG5Dzm+05pSy7a30Jp8n5Y
	OAaHLmsNUTd26YMhHkQkK/e6erLTIcqs96NnhOy2j5di372g2kdTVANim2vqFUJ52caFJZaetxV
	8826t4QpFk4wE3013Zu/E2fcaQtcSPPSd3RFShmttExMEP8RicnKcrq5+oc86kmiqhAGoFbSiam
	Dq7iPmYZOajbCBuAsqci3XcSfw7Az3sdfQz0dPOSoTSqDrDGmySDTgQD8Urt7Qc/EHJXaAFP4Gb
	8o/hTWBgsqoj2xGaCG7qXMIkwjJ7mmIQdvT4eBwGcIGmjWmmfXMxlbALc0sEw+MBVnwQsJTRB3m
	UJE7uDazWve+b/SEbhdJUKGz9bJYQ4f4uYm72YaUQDcwbqdNnui6TE7pZ7fNQBHh17nkLAVv5s0
	Kw9/rxqE5z9WH8NAWnSCMWl2/3jbEEapQWY1COrjELyF7Rx7S6XvlEst2FiXDo+/wVd08Z8oYh2
	eJJWiasKH1sq3amR8OGSLbe78xkkcUwLtCTXBk1AdmLVk2VLiXlpHcPkppPhXgd47GEdgLD
X-Received: by 2002:aa7:c6c8:0:b0:6c4:9456:1294 with SMTP id
 4fb4d7f45d1cf-6ce64f58bdbmr47088a12.25.1797648154372; Fri, 18 Dec 2026
 18:42:34 -0800 (PST)
Received: from 614066101783 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 18:42:33 -0800
Received: from 614066101783 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 07:23:47 -0600
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Felipe Sztutman <felipe@aya.cx>
In-Reply-To: <20261217131508.GA141536@sakamocchi.jp>
References: <CAO=W+vs2bebg6cEcbP4rHL8=AR4igW7ro4+z-O65u-P3GzO+Ug@mail.gmail.com>
 <20261217131508.GA141536@sakamocchi.jp>
Date: Fri, 18 Dec 2026 18:42:33 -0800
X-Gm-Features: Aa3M54qzqk6WqdeRSEcu9Qe7aNQapyuasSIcmxZxVc7T1D78FRlK6pQF7ciAx7o
Message-ID: <CAO=W+vv8taB4LXj5FjY5iD1kR_XUeE2F0dkuEY90Lm-LysurGw@mail.gmail.com>
Subject: Re: [PATCH] firewire: ohci: disable MSI on Agere/LSI FW643 rev 08
To: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Takashi,

Thank you for the review. Below is lspci -vv for the rev 08 controller on
the Mac mini (kernel 7.0.0-44-generic), taken with firewire_ohci bound and
no quirk applied (dmesg: "added OHCI v1.10 device as card 0 ... quirks 0x0").

```
03:00.0 FireWire (IEEE 1394): LSI Corporation FW643 [TrueFire] PCIe
1394b Controller (rev 08) (prog-if 10 [OHCI])
        Subsystem: LSI Corporation FW643 [TrueFire] PCIe 1394b Controller
        Control: I/O- Mem+ BusMaster+ SpecCycle- MemWINV- VGASnoop-
ParErr- Stepping- SERR- FastB2B- DisINTx+
        Status: Cap+ 66MHz- UDF- FastB2B- ParErr- DEVSEL=fast >TAbort-
<TAbort- <MAbort- >SERR- <PERR- INTx-
        Latency: 0, Cache Line Size: 256 bytes
        Interrupt: pin A routed to IRQ 49
        IOMMU group: 14
        Region 0: Memory at a0500000 (64-bit, non-prefetchable) [size=4K]
        Capabilities: [44] Power Management version 3
                Flags: PMEClk- DSI- D1+ D2+ AuxCurrent=375mA
PME(D0+,D1+,D2+,D3hot+,D3cold+)
                Status: D0 NoSoftRst- PME-Enable- DSel=0 DScale=0 PME+
        Capabilities: [4c] MSI: Enable+ Count=1/1 Maskable- 64bit+
                Address: 00000000fee00000  Data: 0023
        Capabilities: [60] Express (v1) Endpoint, MSI 00
        ...
        Kernel driver in use: firewire_ohci
```

The controller sits behind root port 00:1c.2, and /proc/interrupts shows
the vector as PCI-MSI:

```
 49:          5          0          0          0 PCI-MSI-0000:03:00.0
 0-edge      firewire_ohci
```

So the device advertises MSI (Count=1/1, 64bit+) and the driver enables it.
MSI delivery is not dead from the start: with nothing attached the local
node comes up and fw0 is created. The failure appears once a remote node is
attached. One busReset event arrives and selfIDComplete never follows.

About your output: if I read it correctly, the rev 06 controller was not
enabled when it was captured (Mem-, BusMaster-, power state D3, IRQ 255,
region disabled). In that state I would expect "MSI: Enable-" whether or
not the device supports MSI, and with the rev 06 entry carrying
QUIRK_NO_MSI the driver would leave MSI off once bound as well. Would the
same capture with firewire_ohci bound tell us more?

I can also send lspci and the trace events with quirks=0x10, or run any
other test you think would help.

Thanks,
Felipe
