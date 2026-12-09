Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796818845;
	b=AuTX5qAsbSAalhpw95rm5HYg7ZqE/iB1rRwkKdeFn3XqTJx1SYt0npc2iw7KyfDW1k71
	 OalQZNYx0yVXWkEvwcAQ/OQmw6nrOdGdx5u8GquEwxvKjBB86nYf4udPlWjHNxWUPPg6M
	 kVPWDcRnk7KYVXgQvDGsQ30ycJGbcItscASJeZhfpG9wBDju/Jr9uEFRvbtnYDzT4AMfa
	 UjIsuIm5jIzqRQUj3LMHA2RyPUxg8XvFHp+8klsFpvBvq8qoXvBCLWN+JfwTllT7Y7RNm
	 apefQ/Pq/5GbyyHEICgvXUVT7N5C7wMjM03l8mEvlFuO2OEpy8+9Oev5P0o1PK85cYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=vlcoZHTst8RMYcp8afa6m6FyuZmrAFAugPCflD9pz74=;
	b=LxTQG0cmSQC7Wc8nEhmBNazl2uc0gbnVvRBHA+i+TBrqQ9rnmXTTBk0Oy+eCiyYZHB2X
	 apYEAYtMf8dIIa1XYg5NwncGlt5N0p7WwTVJcxkC9aVgGQ4SHMI8KX6/oAhH5hgRHgWlq
	 cVgdYDaqEts8xBz4d/NBjwhzXGgR5tIrkqHwsKPqdc+84HEHteLWZKyL7/95LbEBecLrC
	 qRxW+tNCmq1ACcjWpzaOnx4Vu4Ms7xG0oLjUQC0makgNfQJaJndaNMc7uvGa3JSrV09W3
	 VQnTmsDzXr3t2Vm93wD1KX0DvGZHiESJ44rPaKeiNh/46eqrrqBIjw4IFDJ5JxlDS8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=gvFALcXP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.48
Received: from mail-oa1-f48.google.com (mail-oa1-f48.google.com [209.85.160.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13029606A697
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 12:20:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13029606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=gvFALcXP
Received: by mail-oa1-f48.google.com with SMTP id 586e51a60fabf-475920b9ca2so303586fac.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 04:20:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796818843; cv=none;
        d=google.com; s=arc-20260327;
        b=ValaIQM8BloI56XmNbcts3nxuV4HPmhnu/YtSkBXl/NSk6zhpVULM+Xz8VIKr2VLwJ
         1ZkYvXSUHzoHpeZVuK0q/QpXl2wAobu4IpWP/Cujn7PLj/i/1mOxfjopd+wqb8dC+lmX
         GEmNT2S80IaxiHeTWvY2hUePjLMhq6ErlCnVpan+BjaXfZm/sqAi3OHg/GPhlKwGxPSg
         kmbSwbfyQcBg5ISwVcEWlcx0rISLFPqe5U54u10wIt9HuCn4GRj7OVPOKcrW9cLjXAby
         8mrCVGSqrCWylcqg15k3GSCxreVIlWIjMawRQ8/gDFVr1kzRCHuHuRicbSg18HiGT8LA
         +9qg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vlcoZHTst8RMYcp8afa6m6FyuZmrAFAugPCflD9pz74=;
        fh=PsOgPgA8bbt8fN/igYFGUbtdXO+KXZqE3w3Lb/toBrY=;
        b=CtqBgEfyCc/m72pDU1YWeW1qyKRD2Wp5B1Ko+wS/1p0YmZtvfFWKa/AmktDITt0/Sr
         bPxy6BJJ6Y3nq09rb3QZP7ybxBrvoy+vi8l+X/0c0t7TczfXRSjEf0Dd8sy9NPS9vsiJ
         ZikaZETKqAQbjY2ELSsLU9LekNmdLY2VoFFh1OhtWVgF7lOR2xsnxmQyt4hXYv+xZFqb
         p6YvHJgiYBitldeQqrPjk1ekCbuQMyk2nN+n50GkVxzE5neQxo2yweVLZuvFscND1bWW
         4UmhGQJyHTrDg0ps8iX7O1DaFISMeqYzumPr0fzKVXOpE9wNKRHug3VJUVn1LgXgDmut
         +b9w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796818843; x=1797423643; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vlcoZHTst8RMYcp8afa6m6FyuZmrAFAugPCflD9pz74=;
        b=gvFALcXPWJlvI6K4RFB3iYo1EPxAIyin7Xuks8OFNDIiBRmip/t8MhOFLG3K/GeZVc
         SlUabY1cq3WBaAJRz4Jd6+3hhtiuZB3CzdlGG08aESMyK+jNg1w9boOuberH4FEnVgWe
         ji/mlK00imwStHMhuYEoRAZdAt5UnASlELpUx3lb3zu9OtPhHK4ato8GSs80Jn1oUZxh
         ft8RF+vOiilW0j9bzJsxruGC8vkX5uqCPY8TJXTo8hI4XFER3lWnbDjcHdnA0GUFwhty
         LfmyTBgGYXjSHFCIc3vca03By7XZJCq3I+xgxOn8uHsVeBwWfw/BOz/VoxNnyMZj2nab
         G1Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796818843; x=1797423643;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vlcoZHTst8RMYcp8afa6m6FyuZmrAFAugPCflD9pz74=;
        b=eJdb6abFKv83JVyKobTTkkEqhEi/IEnox9MQHZZUYZwdBMnUbuC3W9vwy/kthaZa6S
         fTeLzps0KMTKZMP0W3RtGuP9nLM+EiaR3Bk1sScZ7exuWqBQe8/xMhwpET/7Cz+x4Fiy
         30LpGMxr1Wz1lPIFt76eQJgyv8EDyoJaln0nasNRwgsMrXJdyPBzO26bcHZAIl1XNYWK
         LsPPiBSpdJxdGoq4GSJuGv6dT1bJOjWaeUDyBmXwOTZIq5xBSYzoLefl5kpg2q1JLVAH
         XCgat0ThvJ5T+BiqrUVDUgCSzWGwmuufKmwVMlWXjI07ZW6rl+Auw98KEDfVvb7MrNyp
         Ea2A==
X-Forwarded-Encrypted: i=1; AL+hErG7bhtUB/ejePumH+nAf5r96AChx+wmPVp/RZa+S7122qC9xIVbYlQArTZSUox4jkLdOYVT/FL2ii12vgc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8hMQuWBz4XSjxTiLq23MIEi+0uGkZuyBTKZ9PmHHbvbha/+cxu
	C1qKtMlgW6Q/eRVTO/ceLfcY2FSphz1Cr3erJG2NZqXNtqikMFb6hs/YyjjqIGt1K2CQUUEKZPr
	9QJqLrJZRfLx1rZRY/4UQ/olfLLVNM7NiCGNAEbbj8w==
X-Gm-Gg: AZFdTZc83G/QHn3ZPDXXeVQNari7T2MV5d21vjRH2yALJLo3VOEtAE3e5Mvb/+nZ0kc
	aVV6Vxe6egHCZGHA8zoSGTY73f1WaBC/1S7d3KcZTT5Esy/XgvILVYNBUJNz90BVmL52ZJMmLLr
	Sdezy2sPADoepzK1FZK8r3Jpz7RUwtAN2VW0h8JJmIM7t0Zl+0OCX2kuckwdQ8kw+q05u3LZSzq
	QUJsY43Cb3COzetN3jQHr16uk2kAlbhWwHVvZM3L9GmgLKkrljTwtdmtpDB7Hs/XAea2dsZH3G4
	Kkifdkn2BWJFW247TOXg+5wevIPHu9biRkZ+QTyfU1O2+9jKzcu28W4TTzsGkm3cpz6YfDSabIX
	fl7kNdASJJRoIlPbdmjO17a8D/mU2hP7O2ZS6tAs=
X-Received: by 2002:a05:6808:660f:b0:55c:8ee:a9c4 with SMTP id
 5614622812f47-57f93df7931mr2067554b6e.43.1796818842720; Wed, 09 Dec 2026
 04:20:42 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260807-counter_delegation-v9-0-58658104e487@meta.com> <179680500590.1711737.8437743032289997375.git-patchwork-notify@kernel.org>
In-Reply-To: <179680500590.1711737.8437743032289997375.git-patchwork-notify@kernel.org>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Wed, 9 Dec 2026 20:20:31 +0800
X-Gm-Features: Aa3M54o8QWKYq_DyZaaizIpwxKTmoukjFMJvPfNI3nXoJfYYBC-CL0JHUxrT01E
Message-ID: <CAEEQ3wmS6Lg5HiEcPMYBpRigS5dMTUiAhDWBa72eV2XHSjkhYg@mail.gmail.com>
Subject: Re: [External] Re: [PATCH v9 00/20] Add Counter delegation ISA
 extension support
To: patchwork-bot+linux-riscv@kernel.org
Cc: Atish Patra <atish.patra@linux.dev>, linux-riscv@lists.infradead.org, will@kernel.org, 
	acme@kernel.org, anup@brainfault.org, irogers@google.com, robh@kernel.org, 
	pjw@kernel.org, mark.rutland@arm.com, jolsa@kernel.org, krzk+dt@kernel.org, 
	james.clark@linaro.org, namhyung@kernel.org, 
	linux-arm-kernel@lists.infradead.org, conor@kernel.org, 
	linux-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Paul,

On Wed, Dec 9, 2026 at 4:30=E2=80=AFPM <patchwork-bot+linux-riscv@kernel.or=
g> wrote:
>
> Hello:
>
> This series was applied to riscv/linux.git (for-next)
> by Paul Walmsley <pjw@kernel.org>:
>
> On Fri, 07 Aug 2026 01:08:55 -0700 you wrote:
> > This series adds the counter delegation extension support. It is based =
on
> > very early PoC work done by Kevin Xue and mostly rewritten after that.
> > The counter delegation ISA extension(Smcdeleg/Ssccfg) actually depends
> > on multiple ISA extensions.
> >
> > 1. S[m|s]csrind : The indirect CSR extension[1] which defines additiona=
l
> >    5 ([M|S|VS]IREG2-[M|S|VS]IREG6) register to address size limitation =
of
> >    RISC-V CSR address space.
> > 2. Smstateen: The stateen bit[60] controls the access to the registers
> >    indirectly via the above indirect registers.
> > 3. Smcdeleg/Ssccfg: The counter delegation extensions[2]
> >
> > [...]
>
> Here is the summary with links:
>   - [v9,01/20] RISC-V: perf: fix resource cleanup on driver probe failure
>     (no matching commit)
>   - [v9,02/20] RISC-V: Add Smcsrind and Sscsrind ISA extension CSR defini=
tions
>     (no matching commit)
>   - [v9,03/20] RISC-V: Add Smcsrind and Sscsrind ISA extension definition=
 and parsing
>     (no matching commit)
>   - [v9,04/20] dt-bindings: riscv: add Smcsrind and Sscsrind ISA extensio=
n descriptions
>     (no matching commit)
>   - [v9,05/20] RISC-V: Define indirect CSR access helpers
>     (no matching commit)
>   - [v9,06/20] RISC-V: Add Smcntrpmf extension parsing
>     (no matching commit)
>   - [v9,07/20] dt-bindings: riscv: add Smcntrpmf ISA extension descriptio=
n
>     (no matching commit)
>   - [v9,08/20] RISC-V: Add Ssccfg extension CSR definition
>     (no matching commit)
>   - [v9,09/20] RISC-V: Add Ssccfg/Smcdeleg ISA extension definition and p=
arsing
>     (no matching commit)
>   - [v9,10/20] dt-bindings: riscv: add Counter delegation ISA extensions =
description
>     (no matching commit)
>   - [v9,11/20] RISC-V: perf: Restructure the SBI PMU code
>     https://git.kernel.org/riscv/c/2d54bac9e935
>   - [v9,12/20] RISC-V: perf: Modify the counter discovery mechanism
>     https://git.kernel.org/riscv/c/d03059d2681d
>   - [v9,13/20] RISC-V: perf: Add a mechanism to defined legacy event enco=
ding
>     https://git.kernel.org/riscv/c/e0cbd78868fe
>   - [v9,14/20] RISC-V: perf: Implement supervisor counter delegation supp=
ort
>     https://git.kernel.org/riscv/c/14e7a76e9638
>   - [v9,15/20] RISC-V: perf: Skip PMU SBI extension when not implemented
>     https://git.kernel.org/riscv/c/0a44572cfe1f
>   - [v9,16/20] RISC-V: perf: Use config2/vendor table for event to counte=
r mapping
>     https://git.kernel.org/riscv/c/9ef0496c5dfe
>   - [v9,17/20] RISC-V: perf: Add legacy event encodings via sysfs
>     https://git.kernel.org/riscv/c/b2fb86c9da47
>   - [v9,18/20] RISC-V: perf: Add Qemu virt machine events
>     https://git.kernel.org/riscv/c/8aed2e9fc76e
>   - [v9,19/20] tools/perf: Support event code for arch standard events
>     https://git.kernel.org/riscv/c/13c07cf38645
>   - [v9,20/20] tools/perf: Add RISC-V CounterIDMask event field
>     https://git.kernel.org/riscv/c/b06114f8e746
>
> You are awesome, thank you!
> --
> Deet-doot-dot, I am a bot.
> https://korg.docs.kernel.org/patchwork/pwbot.html

One issue in the applied 14/20 (14e7a76e9638): the firmware-counter
branch from the v9 patch is missing.

    } else if (pmu_sbi_is_fw_event(event)) {
            ctr_mask =3D firmware_cmask;
    }

Without it, rvpmu_sbi_ctr_get_idx() only searches *rvpmu->cmask, so a
firmware event can never match a counter. Together with the
uninitialized cinfo in 12/20 (d03059d268), firmware perf events are
unusable.

Since the applied patches differ from the v9 posting, Sashiko only saw
the v9 code. If the applied versions were posted, Sashiko could review
what actually goes into v7.5.

Sashiko still lists a number of findings on the v9 posting:
https://sashiko.dev/#/patchset/20260807-counter_delegation-v9-0-58658104e48=
7%40meta.com

Thanks,
Yunhui

>
>
>
