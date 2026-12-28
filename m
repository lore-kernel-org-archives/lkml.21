Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798450881;
	b=gd9pMf0n8vK2yAHDcx0nM4iudQF+h6tiokEGm3e5gw9bhZ3oNqXlY9bMPvmtgVO2MIOA
	 ZE1OFXDZx/xxQDPGHUS74r3aOnftc8ivnQ5jleWqBEkEwPGzbFAzmpY+7g4gXwjduR+7J
	 jUrqSHBPNHrd0fxX7472eZ1pjdCPE9hZBM98N72TdSzg0FNwT7964Fmy4zy3DWRncCzFm
	 EA/WRdge8tDFLGroPlDNPZ7Y61VYNt1zwjPMH0Wfhdz7pSmJNqjPCTAzLoFoNykcnirAS
	 +UhlBIyE5ygSaHnbemIEHgFzZlzP7OX5bBtWe3pqKcJn+6KPGYiqSUApZplXOcpsREQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798450881;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Wi8iVSxVqSnHeEZ+WSPVw/DdR2rPNDpNdp5qT0jbf50=;
	b=RJBeHc9D4dlQ6ZSMzWyiox5e6PxeE9eq+dUpd5PLi5YFhNAxIonEyEeDP2gOX8GKmuY8
	 cR1U7FbPdosPmeZ1b2ilzJuVVYmc880ZNgYKh60GfVjSk+TObCc2Jj1e3kN9FXl9dPeeE
	 7CHFa2sZ34A3rPJ9vXMcibNm/RvxSqbfFn2qadNXKqA/14Eti3Gu/92oEDEU+r04WNQka
	 KIcLaj+MMIsdF+pSfdEO1Nfts6R/A7D6Q9whNpMlOd5qW6exRRFVdFNIumQ9z0DkX87lP
	 MfejoOMaaH4LZje1oOdVC0c8nJL3MRI16jVy76vg6trYeNXEy/Idvc5DRj81Dy6VCXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LHxqNFCp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A03DE606A69B
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 09:41:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A03DE606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LHxqNFCp
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-682570df1feso954634d50.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 01:41:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798450880; cv=none;
        d=google.com; s=arc-20260327;
        b=pyA4znP9t4bnyxxcrdcgKNGuMQboasm6+aCrKNM+Gxc1+U+0Be+cU3MYakE3e+UdS6
         ZKFLveyrs/pVGEiN4TjhCh2F3Q+ONvh9WwItboSJ9ib6+gCDOB/BS+SPd+VG7Xnle1nZ
         uVzDe0LNxjViTuq9BJMQX9yMQbWZ4kyPdLpM6CAjmLGIqRKo1iHUIjl+Sgz+zt1PdYXO
         SbILi1/Sk26K76EEfst8iAs4OAaTfhTrcEmbyDnkMg0pvEwlkg8IHIKDb4gOSf3zgDYN
         dBZ6500D849LIOl4piHQ9sN5Wyb6k/lcDJqKLnKU3oYwZe6okhtGBTK0kgYQxmWHKUp7
         nhbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Wi8iVSxVqSnHeEZ+WSPVw/DdR2rPNDpNdp5qT0jbf50=;
        fh=2LFAu04xtyIyFGK5MUNuXNbRbjOmhwooGiU2fGPaC0k=;
        b=Jq5LGBGwRdwikaGFyVbCXYpjKr3XXN5/mr84gjwlnVLqcj7QazCCMAcVHxlFmK/euY
         JUfI6djI0mHRw/fwroBzSBBjHQLixnlvoOKZ+7Ro4f6zqlTp6tfbm7veXIPBXRMmZDw9
         waM5Stlg8MOVnAwzwit2Jke6VCaO2kN4oll6SRmgBS0dSeHCcyqfnVboq+rSjFiWrALc
         QLK4BEfvyByLChIPMDQo6ZZ5neCQLF6VR9Q68w/jNIqNbr2g8FMRDro49NLB9vG7/9f0
         dFSE4qAKkJL3OY4Zvxgw/5imTnrf33TyZ3cf69IcT8BeRDyCGR1JS2va6yfEWkeMTW7O
         VQSA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798450880; x=1799055680; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Wi8iVSxVqSnHeEZ+WSPVw/DdR2rPNDpNdp5qT0jbf50=;
        b=LHxqNFCp9JcgCcpXwb31bsPjiOQt+B4KiREq09Lz3ggloz1OVTqWeevZ8tlBUYBZVm
         gcg9OFgmzfKs74sJXHKW3Rf238VlFLHljZ8VkskaeFWM9s+GyWiz08cK6I3uBsXJaLmm
         aQ7TLbTS5/nm7MaMfM2L5N8v7MDyX3cnBj2iO455ViLaZ9OOA/6v0OhsgERFHWBJgXv7
         1jtFrY289BY3LQUox4s1YKBYvU2JxjB86oYQnbBKvOx+Mcj7iK5zpR3IvaxVucrE1XNC
         SXvZko9hmXdwY2JqjIw6Lx08bL74hTVeSDSZ6QQUzfaxXz7eogRUPYhxFgbi09wdy/VJ
         iBvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798450880; x=1799055680;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wi8iVSxVqSnHeEZ+WSPVw/DdR2rPNDpNdp5qT0jbf50=;
        b=pclz2fY9vgm75g7dIqnmsdC5UVVCxviffRLzAwuuq5Fffr4Ruh4oJMZtfiAuD4gGGz
         +/9yT6lL63So0AwJFw2z9QBkoMu/m9kjB57nUksX+zcbjMMMYm5/y0RnL89hOJvchlrw
         xWFrhytXpB0q3E5aZECglkRDFE59Af/UvEygZXaDQ+r0bRwHZqUGk41fx6ekxmLg/EJb
         l78OBrAWeQLwWmYXr24J7fpvJBGOO9HarGlMO7ySrxmaxaFn0rXyvVaIdRew0rFquev9
         QyTQ0v0YpzoEXX5rsp0biidWmYCHfq43DLrhiXHCHWTCWuqAzmtcSCBnB6bTAdOw0MPm
         3s0Q==
X-Forwarded-Encrypted: i=1; AL+hErF1ULg4dDyN8hCRSR2JpdaPD4iEy3qwWW6NpZfSSKgrSnwgoS5t8eU09TATBUUuessj7BFIjGcjm/tFSpQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uH5f3rKbZhb4J93HbsW8Uowwrm4X4WmsLwCdF2ZMxvPIibGx/YO
	Ruw0VVQTJCQZXXxkR5CukEiMioDiz0phJ6zwP4dcc48tWRNZovC/ro7P7FRjVygCsu/nE82w8Nu
	Ga58wGqaIVIMjB48TpA0f1y8rXGXWTOo=
X-Gm-Gg: AZFdTZerDXKJqJxBK/d4Ejkfim+V8lTIIrIfqW1jL82Z47NiMTA3ikquPgfn51QJvAl
	hpVgL4Vs54GODJJ7de1WZ2xrFziLfbMuF/9lJWysvgx339bTLiyQcgBaT01MT9Xske17VPnTosN
	G4Wwx3uO0j0u2e8xfYVL00UeQDa53ll9UIfRt+rZj3RzGjTptdnQMnAIfdYL+hgj1QQRUb2H/Hg
	XJJYD7Vef2jxMWhS/Xt1Ak4HzoiFY4bK2m6AXV37dFnXz/yLeLzeBZl97N+gyfiN40HeKMsIh9x
	rKG0xtPcnbOrs2NiCIf2ZuPN2QKERp5+3yuVe045Eoc+HKlP703Feu1ajpvvDzZuex4tbZQO5xN
	avon7jilkAJU5bO/5ANc7aFpegE90L4BCge9OtEsMqr02/CVOMCL7b6r5fnddpvNKlN3m/oiQy1
	/yaF1GKdHW0ke8zC3UcwKEyL1a7Ts1lh84zQa4b4rGeICQpz10s0BW/j+A1A9vCE9IVMfTNZxHS
	IWQXl9DfH5Y5oCywsZjG1NZyjF5i05qvZaG697NvwWDqI9ZwzZRjZnTZL9ljw==
X-Received: by 2002:a05:690e:1201:b0:682:5676:52be with SMTP id
 956f58d0204a3-68256766245mr1598495d50.0.1798450879684; Mon, 28 Dec 2026
 01:41:19 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224-rt-mips-preempt-rt-v2-0-be8ce9341ef3@bootlin.com>
In-Reply-To: <20261224-rt-mips-preempt-rt-v2-0-be8ce9341ef3@bootlin.com>
From: Jonas Gorski <jonas.gorski@gmail.com>
Date: Mon, 28 Dec 2026 10:41:08 +0100
X-Gm-Features: Aa3M54oP9eXWkfPrjM6pDlfEqyWbMYdC6mL6Y56Lc8VXCAy8v5idQqP1l4_ipb0
Message-ID: <CAOiHx=nqp=z7capdjDJD38A5ZpA+XfOP6+0E+NpY2eFW2A4Kgg@mail.gmail.com>
Subject: Re: [PATCH v2 00/33] MIPS: add PREEMPT_RT support
To: =?UTF-8?B?VGjDqW8gTGVicnVu?= <theo.lebrun@bootlin.com>
Cc: Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Florian Fainelli <florian.fainelli@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, John Crispin <john@phrozen.org>, 
	Jiaxun Yang <jiaxun.yang@flygoat.com>, Huacai Chen <chenhuacai@kernel.org>, 
	Paolo Bonzini <pbonzini@redhat.com>, Paul Cercueil <paul@crapouillou.net>, 
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, Linus Walleij <linusw@kernel.org>, 
	linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev, linux-perf-users@vger.kernel.org, 
	linux-gpio@vger.kernel.org, kvm@vger.kernel.org, 
	Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
	Gregory CLEMENT <gregory.clement@bootlin.com>, =?UTF-8?Q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>, 
	Tawfik Bayouk <tawfik.bayouk@mobileye.com>, 
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>, Paul Burton <paulburton@kernel.org>, 
	Kevin Cernekee <cernekee@gmail.com>, stable+noautosel@kernel.org, 
	Petr Cvek <petrcvekcz@gmail.com>, Sashiko <sashiko-bot@kernel.org>, 
	Florian Fainelli <f.fainelli@gmail.com>, "Maciej W. Rozycki" <macro@orcam.me.uk>, 
	Justin Chen <justin.chen@broadcom.com>, Sergey Ryazanov <ryazanov.s.a@gmail.com>, 
	Lars-Peter Clausen <lars@metafoo.de>, Matthew Wilcox <willy@infradead.org>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Kevin Brodsky <kevin.brodsky@arm.com>, 
	James Hogan <jhogan@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi, nice work!

On Thu, Dec 24, 2026 at 7:45=E2=80=AFPM Th=C3=A9o Lebrun <theo.lebrun@bootl=
in.com> wrote:
>
> Hello all,
>
> Working PREEMPT_RT support has been tested on Mobileye EyeQ5 and EyeQ6H.
> They have clocked a few hours~days each, running part time with runtime
> checks (to detect bugs) and part time without (to measure latency).
>
> Cyclictest worst latency numbers are good, going from 12ms to 115=C2=B5s
> worst case on EyeQ5. EyeQ6H goes from 35ms to 190=C2=B5s. System workload
> was a mix of idle / hackbench / mbw / iperf3 both ways.
>
>    # cyclictest -m -S -p90 -i200 -h400 -q -D600
>
> Please note that a good chunk of this series is not strictly required
> for *my usecase*. The goal was to make a read-through arch/mips/ and
> fix glaring issues. Hopefully others can test and report back; I can
> give pointers to anyone unfamiliar if needed.
>
> Below is a list of patches. A star means it is code I can run on my
> targets. The rest is all theoretical (because platform-specific code).
>
>    # Raw spinlocks
>    mips: {cm,cpc}: Make cm_core_lock, cpc_core_lock raw spinlocks       *
>    MIPS: module: make dbe_lock a raw spinlock                           *
>    MIPS: sysrq: make show_lock a raw spinlock                           *
>    MIPS: perf: convert pmuint_rwlock to a raw spinlock
>    MIPS: BMIPS: make ipi_lock a raw spinlock
>    MIPS: BCM63XX: make the interrupt controller locks raw spinlocks
>    MIPS: lantiq: irq: fix irq_set_handler API misuse
>    MIPS: lantiq: irq: make ltq_eiu_lock a raw spinlock
>    MIPS: lantiq: irq: fix trigger type handling of external interrupts
>    MIPS: Loongson2EF: lemote-2f: make the EC locks raw spinlocks
>    MIPS: Alchemy: make the BCSR locks raw spinlocks
>    irqchip/ingenic-tcu: Use a raw spinlock for the shared TCU regmap
>    pinctrl: ingenic: Use a raw spinlock for GPIO interrupt registers
>
>    # Atomic context fixes
>    MIPS: traps: enable interrupts before sending SIGBUS on bus error    *
>    MIPS: send the ptrace FCSR SIGFPE on return to user mode             *
>    MIPS: enable interrupts after TRACE_IRQS_ON in syscall_exit_work     *
>    MIPS: mm: tlb-r4k: do not allocate memory for TLB uniquification
>    MIPS: mm: Read the CPU number with interrupts off in R4K TLB flushes *
>    MIPS: cacheinfo: Use the CPU passed to the cacheinfo callbacks       *
>    MIPS: SGI-IP28: drop the uninitialised spinlock in prom_cleanup()
>
>    # IRQ threading fixes
>    MIPS: Octeon: mark the PCI MSI demultiplexing interrupts IRQF_NO_THREA=
D
>    MIPS: SNI: fix the ISA cascade interrupts with forced threading
>    MIPS: TXx9: fix the i8259 cascade interrupt with forced threading
>    MIPS: SGI-IP32: mark the CRIME error interrupts IRQF_NO_THREAD
>    MIPS: Loongson2EF: mark the bonito dma_timeout interrupt IRQF_NO_THREA=
D
>    MIPS: ath25: mark the AHB error interrupts IRQF_NO_THREAD
>    irqchip/ingenic: mark the INTC cascade interrupt IRQF_NO_THREAD
>
>    # KVM
>    MIPS: KVM: free GPA page tables with free_page()
>    MIPS: KVM: make the CP0_Count hrtimer expire in hard interrupt context
>    MIPS: KVM: handle pending work before entering the guest
>    MIPS: KVM: allocate the wired guest TLB array at vCPU creation
>
>    # Config
>    MIPS: select HAVE_POSIX_CPU_TIMERS_TASK_WORK                         *
>    MIPS: Allow to enable PREEMPT_RT                                     *
>
> Note about the first patch: it comes from Vladimir Kondratiev's
> series [0]. It is here to make sure the series is standalone and we can
> discuss patches needed for PREEMPT_RT easily, as this one is key.
>
> My testing was done with more patches than that:
>  - some fixes on gpio-nomadik [1], the platform's GPIO controller.
>  - MIPS hotplug fixes, to be sent soon.
>  - MACB patches to improve IRQ management, to be sent soon.
>
> [0]: https://lore.kernel.org/lkml/20261123-i6500-cm3-pmu-v4-1-5a9f5351688=
f@mobileye.com/
> [1]: https://lore.kernel.org/all/20261218-rt-gpio-nomadik-v1-0-20f2845369=
c3@bootlin.com/
>
> Signed-off-by: Th=C3=A9o Lebrun <theo.lebrun@bootlin.com>

I have one fix for PREEMPT=3Dy I did while testing BMIPS, which I didn't
submit because I never got it fully working:
https://github.com/KanjiMonster/linux/commit/98098aabd43a3a05e192de4908ceb8=
ebd6505389
("MIPS: r4kcache: use raw_current_cpu_data instead of
current_cpu_data").

Disclamer: I didn't check if this is the correct fix, just that it
makes the errors go away from the kernel output.

I'll give the series a test later to check if BMIPS now works stable
with PREEMPT (it used to start to log "scheduling while atomic"
warnings, then eventually bug out and reset after a few minutes).

Best regards,
Jonas
