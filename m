Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796640719;
	b=5Wsezd+Z32+VzQAjpEVurpgZQs1wvuVh9+6vE3AMQ9s95oT5Zyb+rxbmevLcoBJWWU5R
	 /Bw5l3QWFBDp4qASoIqSETPJRU47Ex21MZDodBlJX479CB2wzISwBfJsKz6JT0oou3cp9
	 2IauwDbbDIX6NklbMTZqFwt6Sw3ImQZFc4sIcnl3IRwck7WINizjVoyTzriSZkAiozp6b
	 Uw5Wp9+VZZ7JA0UsAvr/TI5OFL3OvyfGPJ+xBaNUT4yYih1cIjH6sP1sb9Mhbuq7APegW
	 MfCrAumAG+8uoOoxeTIxrxMDj0mLy74V6D92v7ONS73iP3CeT8wgEGCtXLnC1noId3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640719;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=ne+TjuIWNVkpJLVL9Tm9XsRN0aumOV3AonY0/+Zq4F4=;
	b=KgQyhancIFrdfyHqP0HpAle6Q1S+NYBYtL0fIGFUiyNu0BEY8zhe/2BI0cd5KTeWg1Kw
	 YRRCTnMO/34pDSauTbiGQqa+nxOaCYbbkKwqqMhXrqFldYx5E4F1Pkyp/T0F+V7rkz7xt
	 EBuBeUW2J0GTzjvQkX9BzY05C7dfRhTcOVdhdK21XPPJNaBQAsJE6p7Nax+O37uG8BXXZ
	 ZH0e/3m4gjrGnfPqxDH1Nx6K6mzWnw1YqkU8skvlWec2I7nl1NQuhNtTZkGK9YWU1GBh0
	 OmKECSP3ad4j1d+yD9FcRYJ6fW4xVU8kEf0vn6oaJvCr/e3c+pLTcGZwWCy7SK3YccA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.222.54
Received: from mail-ua1-f54.google.com (mail-ua1-f54.google.com [209.85.222.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E18C606A322
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 10:51:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E18C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-ua1-f54.google.com with SMTP id a1e0cc1a2514c-99c042cee7dso1829687241.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 02:51:59 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796640718; x=1797245518;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ne+TjuIWNVkpJLVL9Tm9XsRN0aumOV3AonY0/+Zq4F4=;
        b=rgZCGOXvV1VqRJMbHoEQW0x0s4diNI3DfGloWzDoxnUiYUTGcrTHv0rz/KYf1jeQwj
         DD4b3kVcpxS2INnDfHo7vW2LzCBqXktEpFJACmM4TmXgqXqwQeDZTuZwN74R7pZYqU0Z
         OiWcHWtRf5DtdD01pRzMsoiD7aG8ByATefMdls3A184q+iT3MvlWBHjQ7DZPPs83S/zg
         3N72cJKgvtji4bM4gmVWeU514UlrJ8WGV1rg6zb2Km3GPlLlmk6pWt3Lxh3QcxzOXFwv
         F4KkDcOPECIG4FbJSMSBUB1P3G3TcnlB+Bdk3WgCu4nl2K1/6/iNFyWJQXy3H3FFvbgi
         RRmQ==
X-Forwarded-Encrypted: i=1; AL+hErHe+OHyQS9cdtib97mNXrDOO80voyTFgSvljnZQBJkmzAeeK/Ojl+COAN/3otaIRPuzvjPtybxBRht+H/Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJS3Slyr2asGy9/xsezP5wE2fjMSjpDCixf7IdGPxpUbT8wCZu
	U/jKoWqvkwsdQ8sH1Gi7RDwKBbPPlRb0XhS0UaH+Lrh5uo9tZDcKKz2dZu47ssYy
X-Gm-Gg: AZFdTZfdCmoZY70cHXDuMEdYwyK2RlItqy325mrULC26ruASKJ7KeHYHKUZ1LEF0C+5
	+N2jir9r1ik4sFTVG52opvGN80rjSnuw2jQCPwo1WMeAU+Z13EVX0GQu9nQvUNH/bxnVbqhVe74
	AZ5qlycvCHa00D9gMTHTAZgHRjAWkgt6Db9YTXVvKpqcPjOi46HZzjj561Fnx//s60AVxaud9WK
	4kXLbbCOftihP02RNPTrigCEJAfazcE2AllQvQkEnIXZ6NqBjju7cFOdY9hvXHlYJCVJKVADleh
	YsgLCyzFgAB+V9TZ/hcurLu/t+hO3PpccaN8QUhgFS9IitS+qzZ5ypCVbqMf+Z/2xcV6QVtJssY
	ZIODiMhjFZG/sn4r4wwQekoiAZF18OzpT8rocdMCAquf4EFNJT78R9B3lHNAi+wtGkDSDVmcCmK
	7SKmZ9XTMgSk6Dx44H5xbCBZSILPxxKsaAHQRcPoxhwSrHI6UXk0HH4hwWKQNcS07Ou/ZM6Z4oa
	g78Khr36en7gzpQyT5U1eXTXFxPvgCgsHny/fyY3bKRNiSPm97Ur9ybyRC/VgTW0N0ZTnaes6Ll
	dOh9BmTbAms1i1m4zUs3tUQsaBy2kWCipkR3x5GNDzRlnCJLJ3QmfmjXztH9tIk4oB23kg==
X-Received: by 2002:a05:6122:6603:b0:5ea:ddfd:3e99 with SMTP id 71dfb90a1353d-5f01d108eb9mr9112284e0c.10.1796640718520;
        Mon, 07 Dec 2026 02:51:58 -0800 (PST)
Received: from mail-vk1-f176.google.com (mail-vk1-f176.google.com. [209.85.221.176])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f01d3f2071sm5624315e0c.13.2026.12.07.02.51.57
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 02:51:58 -0800 (PST)
Received: by mail-vk1-f176.google.com with SMTP id 71dfb90a1353d-5f0390b0faeso453999e0c.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 02:51:57 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEmindR2GOc3pkhjJYQ5E3lxmIUPvcCNQaE7d0EiI++erUnJXJyLTm/ivMHECVwSs3ElA1s5KlyilVWY7o=@vger.kernel.org
X-Received: by 2002:a05:6122:4697:b0:5f0:d6f:75a with SMTP id
 71dfb90a1353d-5f01cdfb8d8mr8966818e0c.2.1796640717555; Mon, 07 Dec 2026
 02:51:57 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261116035907.4215-1-yangtiezhu@loongson.cn> <cd9c378d-fd48-facb-2190-9e7773f162c9@loongson.cn>
 <DNASQAL4SCCB.2FSZNY7167QWD@gmail.com> <143195c4-835b-3237-332a-21b0c1fb077f@loongson.cn>
 <DNCJ2HIRGUSU.19RJQE3WO4QTZ@gmail.com>
In-Reply-To: <DNCJ2HIRGUSU.19RJQE3WO4QTZ@gmail.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Mon, 7 Dec 2026 11:51:46 +0100
X-Gmail-Original-Message-ID: <CAMuHMdVcjiX=Ne7d64tVxXpaiC0wmJFFydV44m6LqjfoWOZ2nA@mail.gmail.com>
X-Gm-Features: Aa3M54o32lDIPv5r0nNfAZbqkxL4zHiipSW7B88aKTAonGRJ-O-KkkG1PW6AFVg
Message-ID: <CAMuHMdVcjiX=Ne7d64tVxXpaiC0wmJFFydV44m6LqjfoWOZ2nA@mail.gmail.com>
Subject: Re: [PATCH bpf-next v3 0/4] selftests/bpf: Handle unexpected failures
 on unsupported hardware
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Tiezhu Yang <yangtiezhu@loongson.cn>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, bpf@vger.kernel.org, loongarch@lists.linux.dev, 
	linux-kernel@vger.kernel.org, linux-riscv <linux-riscv@lists.infradead.org>
Content-Type: text/plain; charset="UTF-8"

Hi Alexei,

On Sat, 5 Dec 2026 at 05:51, Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
> On Wed, Dec 02, 2026 at 09:08 PM Tiezhu Yang <yangtiezhu@loongson.cn> wrote:
> > CONFIG_HAVE_EFFICIENT_UNALIGNED_ACCESS is not always set on arm,
> > loongarch, m68k and riscv:
>
> selftests/bpf/config.riscv64 has
> CONFIG_RISCV_EFFICIENT_UNALIGNED_ACCESS=y
> x86_64, aarch64, s390x and ppc64el select it always.
> So every config.<arch> of the selftests has it.

arch/riscv/Kconfig:

    config RISCV_EFFICIENT_UNALIGNED_ACCESS
         bool "Assume the system supports fast unaligned memory accesses"
         depends on NONPORTABLE

selftests/bpf/config.riscv64 indeed has:

    CONFIG_NONPORTABLE=y
    CONFIG_RISCV_EFFICIENT_UNALIGNED_ACCESS=y

hence it is not guaranteed to run on all RISC-V system...

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
