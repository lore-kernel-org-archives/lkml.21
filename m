Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796870573;
	b=GY4JSwuHHe6QYReOuUvVPQppf1gbeeiI/9iVJPB9zETr4MBGs5fK0qcJFFfQYHTYtU0S
	 lPWP+cAt5xiMFNXPgD25+3/0Pfl+BlLHtGt0brLJ40MOygHKsSI74x2xeWpb1erZ+WNks
	 H+Gf4EzCnCw7xAdkudophwmaqVUrquLCJeZkxzsoJ92vNOGgF/9A/qNShjd9tkLbjTLAb
	 hkTU2JNYotVR2DusZr3HdQqkRE7hEi7VHSjNSuWayEzACg1+CJ+aFiwqJLO80kIjF/Cxp
	 MksMyw85iVLZwI6YJOXW17eu2JOhUeSmye1diiGwtlWby6pMMtS8uwr70E4zON6QmKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796870573;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NrRCoyZ62HfRI0kxFUV23JBw7IxyY4vDWGY9csQaabI=;
	b=xh0HbbYZAOHGNjCYSRhG4v3Px6s+0AKlxgZk/g6KqzCE04YKpTSegnprsCsyg+AxBbWk
	 FKr4wLwTjGurqpLUP5A6lscL2pCl5upRHDCyLbJgjYEbn9Eoej4qYHzKtFCu2G1N4JEc5
	 SxDyquKW1rpQlawI3BPBx1912GtGcHoUj5Y119tQtSWa8dUjbKWstEeFHVn8NPoNB6o61
	 te8P2sWUTlBDWSKmR7vI3qtoId1rQLCVUPX0kJc+nCPn7xah/LkJ1/m+MiIRYKgj+Wm/f
	 OF2sg7GPvQ7BdWA7MPTjN2lmU+j51DcgP+4liZJ7tPNHZSxJbYjQZ5MmkUor9VFZt2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DZhvn8Aj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45A4F606A323
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:42:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45A4F606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DZhvn8Aj
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so4161745e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 18:42:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796870571; cv=none;
        d=google.com; s=arc-20260327;
        b=qZrXsY65hnTcOvqiYH9XIXLAxkuB8HGf1S0hfuK1bKO0Xxn/qHTEeS8ocYzjUA7Bfp
         RoUIsV3pkasKjXEsrOluK0+eejKB0tzqmS+Tutei4SMYAsFFPOFYoLxMqycS3qNSMdZs
         aNnPQ3vrwMQIhYu73CNiLNigrMOjlCNGVmOEaWE0WFNMgetihb+y0MFOROHZvctnCVOZ
         6XhV0xP2Ns/FuLaSRz9lCDesmCdZ26QEzleVTwo6SSX6TyWGR8ssHmgpwpf8z5Qx13YE
         0IA9cSWYmphmbiaCX/V0GQ5veu/+xI5Eooib1OX3BzkfPYwfgqSE0J4TAxd1jkaOUMT0
         pSqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NrRCoyZ62HfRI0kxFUV23JBw7IxyY4vDWGY9csQaabI=;
        fh=JHQHPE4qU7R9zw3bM/xTjEpYooOoRAWGsRvpmp5hMdk=;
        b=KBMxzDwK6GODQT3cYGUwnMOJ0OlJ/ZIyTRLW3P0cevbbvOrwTUPT7QnNa7B946Q8IB
         cDUumTQtTkxEKBoeUy+Cvg+IFiEaUSmHze6N+Oo7BiCJA+iZc2/GeLj8sdiWOSD/icNS
         cPGzGT3tvGv4/XJa8Vln1wHeXFmDZ9QMJOeeifQOIcXvw//UmhR2qaimj7Eo+1DUXryM
         z/xFV6lCdQLyFfEVBdTNkgQZ6vpfORigWa2HQMrmp8EmQrBfVtMb9fagZsv9pEutOx8Z
         dYL77L+VimP8HOMkmc8JRkoCyh7OOmFUWtS/PIaLdfPpn70vvR+5ewdIMWlWcbFMsMFe
         C/UA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796870571; x=1797475371; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NrRCoyZ62HfRI0kxFUV23JBw7IxyY4vDWGY9csQaabI=;
        b=DZhvn8AjjVKFNThbLHsBCxJAx9m83okey/e2rYg8wE79w/5AobTfybJG8wn+9+La7Z
         0FBsJl9ZI6WEj8g365s2TSkzMFo+4BScSeYFdo0jFu2ugiKR2vD+j1MksmTNxSDTFtn4
         QETEpjoI/RBq8GIU7Uoyu3U8+eWyFF1S8QLJXKujgNazxC8m+JvoVzQR1jay+rmuspPO
         H5BY8DicgZhDGeZi2VXwLaupEtE1UPPvnDZx+befZvmMPgsXy3AEapjEuUAI9uAmOe0m
         8s9/AZC2mVHB3LVZ//d2sR46egR4nhJLn2kkpPBQ5ik4iuj4mTaEekI8xCaa7KkaZtiH
         Uxxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796870571; x=1797475371;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NrRCoyZ62HfRI0kxFUV23JBw7IxyY4vDWGY9csQaabI=;
        b=KGAPAWmWcgjPH0UwR39UohxSI4jkP/wDmfmQ7Pu987GA5psZUUMJk6AcWIFnwpz9eV
         5nzGikAESDTIMdu2VZL4BM9snBbVGUh1ZClZfB3XPdiP0hhXPLY8KjXJSo5L5SxUbSI9
         6BHNyykz0/ClSFZCRJCtmDPIhxa1c0pQfAoKITVsXBed1TFQsFqRvTSsNQDHQF/wKeB/
         rucvyOPH6o44JLM0oY8jQ8IYIGP/Zej2bRynJhjpllx4bPV14AsKtywqYFD/ctflX0E1
         SOBJXXrrQqq8ZFAy0DRpGItWTjucskGNlgDMQ7C4C6QHl092D0rC5HhrdWxNVgoSGuf9
         g0Yg==
X-Forwarded-Encrypted: i=1; AL+hErG/moGTbQ4VJedZUpH4anKg+xGGy2H+zs+hwXmo0vnr8cZVLGhaJZzaOzfqKrCHmCzdslk2XkcANqvasLE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/8mjipORxMJozFpmPUqK6ziUEUSj2ktv7QB6DpIKHZORYrDutg
	9tWy7kpqZiH9iCDfsGV3ghugI78bUVX2TVFkxMJMs4iirJDiGGgW2a4XCSRyBThjVDtKY53bC9+
	ZJ2DF9AxQm8JvuDWVdcUQha8KqDrastI=
X-Gm-Gg: AZFdTZcPmKsL8EeRP0+nKmpVXgFYMp56CPQKcYJJV6UEmouqFxshZm5KoTMmjIvrNun
	xOOAq2QhfvUXMyFmhmAyNGGaU9uXcd/NsByTnnhEcIYi60XSerUJw8Sp36dqTE+4Ky7ICu3ns0q
	Bp0hYuhLV+ZD3FueqA+LluQaovs+UoYiQxz96rx+rju+19LPsyLJA19fN1KwsD2sqejsrTc+2kq
	zaEUCQcr1wLRFKf8HE6BIxIlrt1Ocqr63GuA9D+0AGl3/KG4oTh4ZebvM5ephDfoH2s0mC7uGaY
	UWCmRYWsf4t7s+foUWpqFhbI0t9Eme96iVmS7LxPly+m2gjtJ6Ozh4vs33bOmWUyTSaK3ElKLfW
	JknQKwUf8Gxbz8nKgrXkFhQ1sribc+RsdzeVouF+pQY1cc8A6oL8vyk8n3qkePahRnhngTXh5IQ
	rvF1PNKCXClTGuNP8+Ff8R968tAgUPYJF4cd+gG18qK9W377PgdTP6B61SRTAcVeddxTRRKlbMz
	L0=
X-Received: by 2002:a05:600c:5493:b0:4a1:c27d:e1a8 with SMTP id
 5b1f17b1804b1-4bc19d6cd65mr19618575e9.10.1796870571431; Wed, 09 Dec 2026
 18:42:51 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201161815.1637481-1-kunwu.chan@gmail.com> <aa76878301c5feb8ea0cdd2c6d0a6c3d7bb9db56.camel@infradead.org>
In-Reply-To: <aa76878301c5feb8ea0cdd2c6d0a6c3d7bb9db56.camel@infradead.org>
From: KunWu Chan <kunwu.chan@gmail.com>
Date: Thu, 10 Dec 2026 10:42:40 +0800
X-Gm-Features: Aa3M54qGNy2XxYrcB4D0Oiwe6NUDJbdVxo_Pn5ae3EcmQlUxCzqz6wYjtY-eXjg
Message-ID: <CAN_Opa9Go8x+e3X3ctV5ipkpwdFSfifcfjOtjd2-VCdT7SBbrw@mail.gmail.com>
Subject: Re: [PATCH 00/17] srcu: Try idle expedited GPs in the caller
To: David Woodhouse <dwmw2@infradead.org>
Cc: paulmck@kernel.org, rcu@vger.kernel.org, 
	Sean Christopherson <seanjc@google.com>, jiangshanlai@gmail.com, josh@joshtriplett.org, 
	work@onurozkan.dev, rostedt@goodmis.org, mathieu.desnoyers@efficios.com, 
	dave@stgolabs.net, jfern@kernel.org, frederic@kernel.org, 
	neeraj.upadhyay@kernel.org, boqun@kernel.org, urezki@gmail.com, 
	qiang.zhang@linux.dev, puranjay@kernel.org, shuah@kernel.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 9:21=E2=80=AFAM David Woodhouse <dwmw2@infradead.org=
> wrote:
>
> On Wed, 2026-12-02 at 00:17 +0800, Kunwu Chan wrote:
> > David Woodhouse asked for the reader-free fastpath to also be used
> > from synchronize_srcu_expedited(). On eligible idle Tree SRCU domains
> > with full-barrier readers, this series tries to finish an expedited
> > grace period in the caller: when both ordered reader scans pass, the
> > caller avoids queueing its completion callback,
> > sleeping and being woken by the worker.
> >
> > The attempt uses the normal grace-period completion path and
> > preserves the guarantee that a cookie obtained before
> > synchronize_srcu_expedited() polls complete after it
> > returns.
> >
> > Preemption is disabled before either mutex is taken and held
> > across both. If either scan misses after the grace period starts,
> > irq_work is queued before the mutexes are released so the worker can
> > continue that grace period while the caller falls back to the normal
> > synchronous wait.
> >
> > In nested x86 KVM tests with the vCPU stopped and no bus
> > registration, memslot move p50 fell from 8.95 to 5.15 and from 12.58
> > to 4.77 us in two paired groups. Immediately after MMIO eventfd
> > registration, the first wait always entered with a grace period
> > already in flight and used the worker, so p50 stayed near 19.6 ms;
> > the second wait completed in the caller in under a microsecond.
> >
> > With one sleep between calls, single-writer expedited API p50 fell
> > from 17.2 to 3.0 us on four-vCPU x86 RT BIG and from 24.1 to 5.8 us on
> > 32-vCPU arm64 RT BIG. With two arm64 writers, p50 stayed near 39 us,
> > and the x86 RT SMALL two-writer p99 rose in two of three pairs and
> > fell in the third.
> >
> > In an unbroken FIFO loop, the first sequence-maintenance fallback
> > keeps later calls on the worker: the fallback callback wakes the
> > writer before the worker drops the callback count, so the callback
> > queue never looks empty. A sleep between calls drains the count and
> > restores caller completion.
> >
> > Patches 1-4 prepare, implement and tune the caller path.
> > Patches 5-11 add parser selftests, report completed writer waits
> > and add optional expedited wait bursts.
> > Patches 12-17 print one final NMI coverage record after the
> > producers stop and callbacks drain, check it and document the workload.
> >
> > A successful run without the requested NMI activity reports SKIP,
> > and a missing or invalid final record reports FAIL.
> >
> > Tested on x86-64 and arm64 KVM. The base and every patch built with
> > W=3D1 in ordinary and PREEMPT_RT configurations (36 x86 builds, plus
> > the arm64 base and tip).
> >
> > All 43 x86 KVM runs met their expected results:
> > SMALL and BIG exercised NMI readers and callbacks, both
> > PMU-off runs reported SKIP, and 60-second hotplug runs matched
> > NMI callback counts.
> >
> > Directed trace runs covered caller completion and both forced scan
> > misses, with the worker finishing the original
> > grace period before the caller queued its fallback in both cases.
> > Two arm64 RT runs converted SMALL to BIG at runtime. Eight LKMM litmus
> > cases gave the expected results, and the writer-progress and NMI
> > shell suites passed 33 and 31 cases under mawk, gawk and BusyBox awk.
> > The documented x86 kvm.sh recipe needs the separate QEMU CPU-selection
> > fix; the guest tests set the CPU option directly.
>
> Thanks for tackling this! If I recall correctly, this was intended to
> help with the problem Sean was dealing with in
> https://lore.kernel.org/all/20260309193059.2244645-1-seanjc@google.com/
> although at this point I can't quite reconnect the dots to explain how.
>
> Or maybe I'm misremembering...
>
> I asked my friend but it said something about poll cookie guarantees
> that I didn't understand so I'll ask it again in the morning when
> there's coffee.

Hi David,

Yep, you remembered right. You mentioned the fast path in the MMU
notifier thread [1] and again in the Atomic SRCU thread [2].

Thanks,
Kunwu

[1] https://lore.kernel.org/all/8cd4aa65b1b499d4c614aa4cba445b6aeb89acf7.ca=
mel@infradead.org/
[2] https://lore.kernel.org/all/d622a6ed07845e5b7c5ab87446ff8b622b4b80eb.ca=
mel@infradead.org/
