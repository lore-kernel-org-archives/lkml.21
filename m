Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797534589;
	b=kvQLNhngUdkNdEuGENwvKuvo+6ILTKuKv2HGnPJ/akzOJUBbc56ZlsqK49ZXabLIa8A7
	 3+QciMCeXyOz2Prw4qybDUgjhL+HHt0bmAiRD4WtgXzVihDA7PlYONRMZ58QwwObCkjYx
	 SA7W4se32grH054MYmmr7++MqfkWclxagd9sxy41QtAjYL9lzA0VeRnuX/Y0/xz7LIC+n
	 aZa5KOggs85uRdP1ZZHd5+7wlZ15EaC7vp+6IlOgf/D3jtElqST4pkQRadG/uBgZuavbT
	 GTyuXFGH19LwM+BmLHPch0T44y/eMZOAQzPtC4FR1Q1/MmLMHGxILtLErUZxepHU6CA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534589;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pJGw9OPXJiBhSbZysUr9nzS2dyacrxpdYQusdl4XYOg=;
	b=XrUny49fY6jHQh7YkI8Qzz8ui+am//2/NTO4+YWn0VsAKL3uJvd9KGbTFadjZzlyft3/
	 tI0qmFg5TrbAIOxZ3NG2L7WbbHLedSNuAmwDRnvLMBMMjff46N3f7V3krhcBBVghmdY5m
	 bhr/jHlSSZNSX3B0vVYbsPD0EqfIMQ88IFAWVdr0WAT2q2bZgdriacE9O7y4kq5O+qbZo
	 NEOX7mfHuDJtcQ6/VEYLO3pvd4zyXu17PQfVAnYfJrgROiaqhbsiLKeCPsokugOM8HlBX
	 Xky+MWVt1qFJkvtI1QYr/oAvLdiqPDzGj1vv91NtIPa/3Ts06jjLpGA8gkzniZiJ3Kg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="QS/xKdC8";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3130606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:09:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3130606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QS/xKdC8
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-921d2f3d65dso9439816d6.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:09:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797534588; cv=none;
        d=google.com; s=arc-20260327;
        b=hXkBwmynjo7pkcUg0t4k/02r+3bmk3TqrlJmjVAv2xiB22Yapk8aQKtk7lZf69eQC9
         nv9/zzuvpqVgYPmavG68/C7vOXgHDMsgtFyVvCzBf9r80YI2Hel1Wx070giNZIaonNMF
         Z0DiK/86kZYFaLK/9vCOVr14UlhyACanDiIpVoZsBdTCXx+6bMtHanC59yUFFstc3por
         dmTcy6a+79+Uq0RyDtW0Wp6a564xs6ChICz5S9hHrOhmrGKcnI0df9Cfq9tu+vI+TOFr
         C7n0bTP8TPX90Py25JC02SNV7UoDuwbhuCtNFw2u86TAZEetk5wjUELDNif0apNGu79A
         3oKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pJGw9OPXJiBhSbZysUr9nzS2dyacrxpdYQusdl4XYOg=;
        fh=Y/GD7UHBqdhErhhpDl0zJu8bdI/6ctcHv912xWhk4HI=;
        b=Vy417kJPsQOJQBwTZm/sQ7jqV//KvRgWMyyKzS+niLBtHYVOCDD6lmCbeS2kyqMQev
         cgCimr8Vqim7izH+D8wRfwpBKzz6ac9syCGADQpGG36grlpSSYMRTPjvEgGDcebOZafi
         4aHk8NdB+YuhOoK+2RHNdGMQWciv1tniZVGbRAWhxan2VQMSGxZyBkSGhQv9vxnM+Ezn
         P2TKYZMj3GMxkycvjvfKdFc59LoKJzXXkgp++3n7GWmM5SFMhyPnTBxmGtrHdfMcHGbF
         aJ0kAmRM40BCk3/Uy+dDNmrt/nH0qnVzp5eC1Q4nLkqXvwPNol8wm9QzPXKNsTynT+O/
         hIAw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797534588; x=1798139388; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pJGw9OPXJiBhSbZysUr9nzS2dyacrxpdYQusdl4XYOg=;
        b=QS/xKdC8YQfOxi+MxZk2EJ1fFkoqXYjuU7w+tFEjbTO1HJIRqwji+31QEqwBDNYZuQ
         NWpxEyIAmtDWZrXK6i3H5H8k+G2SEJDQZSuQ8WvPAzzwW7r5kpqkxeO7ZIu9BYD+gHQ+
         lUJUqGghB4r8l7pGWHOCOY8UhUl1UJh4Sz+pSY248Yu0KQBkeKduXWSWL+k4MmQVUjSa
         aQ58uo2jZZzwvvAxzyMcJqrOo4R9rzynOu1hDOlkJYd5BS3ML5fUoYmNKhn2C8MSVfzJ
         d0L1mBGIc4dYUfvW0QSlZh3yodMFEcLXMqJH6AOSPB4jDU9azNKA/J36b+evRLYcq+hG
         LQdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797534588; x=1798139388;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pJGw9OPXJiBhSbZysUr9nzS2dyacrxpdYQusdl4XYOg=;
        b=i5KMwWqKCHYJnxtRuy2Yzm7J96mXX6DsJ4DUvyBosl0tALdIpkE598kDm9cGoqBdsK
         wre8/v8WK3EPBeU4GI2vXauJuY5LRKYVL1dSmxQgNaLIHcYw5OnZ6J7kThYZu5do45Ho
         jEHvtcq5s/nOfqFEW1S+364og6s+1joIa1zbGYOMK5dKnj8vLC1tALSheWChAtBzke+7
         pOl+QDlTwFZnM2mWAXelMdSrzQ3PEKhx/UXUCcMSCYZ2KJKJE5JsRURi5i8O0wNLf5cn
         Axy065O1pB43wtilt77hIqBqPY92IEsWbMU7CpsvP1oYZTubNGH4/LYe3roorjzj939P
         smfQ==
X-Forwarded-Encrypted: i=1; AL+hErHXRRfSJ2erPjiHed7u008EMiSReIGysUWFZgSsMIKfcb+OXA6S+sVpc6hqZ+m9itoSoT0S0BvwUiXRY4E=@vger.kernel.org
X-Gm-Message-State: AB4q+uHY+baXCuPspkApTd6yrADfJPA8lRiH+PaLw8Dn7czIyx90anzb
	zgtQ3VL9+rIqdmRAyWOb2HpKZmnB3fAoYbuwRYl4dPgwhnFSrZz/32GYRfz8aRZanlcRGd6+cAX
	YYFVB7mnhf7sdlEpJQQUyl7syx4O13uo=
X-Gm-Gg: AZFdTZfnbZ2vV38KVgbI5w6W6riyx/CIy9RoFfA/hvPPLpldp2iSF9PHqZghrYyV8ht
	/58NsWnOd2LvSA4qTHlHmgthkzna1CB3XeKmXSF6Tn0NVVSdojk31f4hB5q1Z4fGfV7zh3T0uUI
	tI+Jx8g2RldpVfH6rDzFR/hL3k65RH/HWBxbgSDFZQhgrTmYNEtErgOti4faWUD47Hw7rUJKVgo
	CZAqu/ZuQICI8Rl3KciG8BB1LPgMmyaOFxziRjfyzfEp8xDiA3BTdemcJNjF83vaqmnk9NZLc++
	BrBYVNkl2A5iMvwMTnKwfMCttuoJhPomDQng7wtbnvWngZop6Bc4Giz3oykJwC7utx6BKTEEaS/
	syN74r/kd0Sp1ifMU2aHRpqITflbDQdslieBIn4hpTHU9TSnLqKMoqZM/CDHMzqenvzwVGf8HKR
	pXhH+FXDzhLGsMlMcIZuBTipvVWcwX/MDsyrpO8HS7ZTPPaTdw7Z+iWsbMTgJxqEBN8Nn0HiONs
	aVuWw==
X-Received: by 2002:a05:6214:4a90:b0:921:2fb5:2fe6 with SMTP id
 6a1803df08f44-92453372b24mr50917686d6.34.1797534586827; Thu, 17 Dec 2026
 11:09:46 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAEKsbxKYQzZNjzYvpCptTtgz7=+hxA0sQJU5tU06=ivTCLTo+g@mail.gmail.com>
 <ayMIlmrIwHJdMIxK@tern>
In-Reply-To: <ayMIlmrIwHJdMIxK@tern>
From: Pierre Fur <piero.fur@gmail.com>
Date: Thu, 17 Dec 2026 13:09:35 -0600
X-Gm-Features: Aa3M54p5qavgX-sNRroZfs1tzwnnvbjuxW7RVqOqGXo7nF72a1hr6X0R0kQ19Vs
Message-ID: <CAEKsbxKeDXE3oeSxXBg99Dv2z-2rX2hBkWgk62qHoWMfGV=hwQ@mail.gmail.com>
Subject: Re: [BUG] misc: fastrpc: use-after-free of compute-cb struct device
 in dma_buf attachments and buffers across fastrpc_rpmsg_remove()
To: =?UTF-8?B?TG/Dr2MgTWluaWVy?= <loic.minier@oss.qualcomm.com>
Cc: srini@kernel.org, ekansh.gupta@oss.qualcomm.com, 
	linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, regressions@lists.linux.dev, 
	shengchao.guo@oss.qualcomm.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Lo=C3=AFc, Shawn,

Tested both series on CDSP on an HP OmniBook 5 14-he0xxx (Qualcomm
Snapdragon X Plus X1P-42-100, Hexagon v73 CDSP, out-of-tree
x1p42100-hp-omnibook-5.dtb) running next-20261215 (25e3826fd0e2,
which includes e1fc47d7e665 for qcom,x1e80100-smmu-500) plus:

  - misc: fastrpc: Set .owner =3D THIS_MODULE in fastrpc_fops
  - Shawn's v2 1/2 & 2/2 (with the probe error-path conflict against
    5bdab8e3f765 resolved as you described)
  - misc: fastrpc: create ADSP duplicate sessions before registering device=
s
  - Lo=C3=AFc's v1 1/4..4/4 (fastrpc-ssr-defer)

All CDSP tests passed cleanly with cdsprpcd and background CDSP clients
active (~2.7 GiB of live system dma_bufs across ~87 compute-cb
attachments):

1. Exported dma-buf close order (Shawn 1/2 & 2/2):
   - Allocated a buffer via FASTRPC_IOCTL_ALLOC_DMA_BUFF, mmap'd it,
     closed /dev/fastrpc-cdsp first, then unmapped and closed the
     dma-buf fd =E2=80=94 both without SSR and across a CDSP stop/start cyc=
le.
     No Oops/UAF.

2. Mapped dma-buf + /sys/kernel/debug/dma_buf/bufinfo across CDSP SSR
   (original Oops reproducer):
   - Opened an unsigned CDSP PD, mapped a 64 MiB /dev/dma_heap/system
     dma-buf via fastrpc_mmap(FASTRPC_MAP_FD), stopped CDSP via sysfs
     while keeping the PD and mapping alive, and read
     /sys/kernel/debug/dma_buf/bufinfo while CDSP was offline.
   - compute-cb devices stayed registered across the restart (no
     re-probe / IOMMU group teardown), bufinfo read cleanly without
     Oops, closing the client freed the 64 MiB buffer cleanly, and CDSP
     restarted and passed FastRPC round-trip tests.

3. 10x CDSP sysfs stop/start cycles + 3x CDSP crash recoveries via
   /sys/kernel/debug/remoteproc/remoteproc1/crash with active CDSP
   FastRPC invocations in flight:
   - 13/13 recoveries succeeded cleanly (all followed by 500-call CDSP
     FastRPC round-trips at ~76-109 us P50).
   - With dynamic_debug enabled on drivers/misc/fastrpc.c, every stop
     and watchdog crash logged deferred context release right after
     shutdown (~28-38 ms after -EPIPE):
       fastrpc: cdsp: released 2..11 in-flight contexts
       remoteproc remoteproc1: stopped remote processor cdsp
       remoteproc remoteproc1: remote processor cdsp is now up
   - Zero Oopses, zero SMMU context faults, zero NoC errors, and zero
     leaked multi-MiB dma_bufs across all 15 total SSR cycles + 10x
     mid-invoke SIGKILL iterations.

For both Shawn's v2 series
(20261213144138.99522-1-shengchao.guo@oss.qualcomm.com)
and Lo=C3=AFc's v1 series
(20261216-b4-fastrpc-ssr-defer-v1-0-f8c02fdbc0e1@oss.qualcomm.com):

Tested-by: Pierre Fur <piero.fur@gmail.com> # HP OmniBook 5 (X1P-42-100) CD=
SP

On Wed, Dec 16, 2026 at 3:54=E2=80=AFPM Lo=C3=AFc Minier
<loic.minier@oss.qualcomm.com> wrote:
>
> Hi Pierre,
>
> On Tue, Dec 15, 2026 at 06:28:15PM -0600, Pierre Fur wrote:
> > Hi Srinivas, Ekansh, Lo=C3=AFc,
> > 1. STILL UNFIXED in mainline (torvalds/linux HEAD d2aa638ce218) and
> >    linux-next: fastrpc_rpmsg_remove() destroys all compute-cb platform
> >    devices via of_platform_depopulate(&rpdev->dev) (or
> >    fastrpc_cb_devices_destroy() -> of_platform_device_destroy() in
> >    linux-next) while surviving struct fastrpc_user instances, their
> >    dma_buf attachments (fl->maps), coherent allocations (fl->init_mem,
> >    fl->mmaps, ctx->buf), pending ctx->put_work workers, and exported
> >    dma_bufs (FASTRPC_IOCTL_ALLOC_DMA_BUFF) still hold unreferenced raw
> >    pointers to &pdev->dev (sess->dev).
>
> Thanks for the detailed report. Shawn's "misc: fastrpc: Keep compute-cb
> devices across channel removal" fixes this: the compute-cb devices are
> now kept for as long as the module is loaded, so buffers and
> attachments released after a restart still have their device and IOMMU
> domain:
>
>   https://lore.kernel.org/all/20261213144138.99522-1-shengchao.guo@oss.qu=
alcomm.com/
>
> It needs c3902eece111 and d344069044e1 from linux-next.
>
> >    Note: This may also relate directly to the active v7.4-rc7 regressio=
n
> >    tracked against 5cb8f2410bee [...]
>
> It does: that's the other half of it. Even with the compute-cb devices
> kept, the channel is removed before the remote processor is powered
> off, so the buffers of the invocations in flight were freed and
> unmapped while the DSP could still access them. On a Glymur CRD this
> made ADSP recovery fail with SMMU faults and a NoC error. I just posted
> a series that releases them, and the Audio PD remote heap, only once
> the remote processor is down:
>
>   https://lore.kernel.org/all/20261216-b4-fastrpc-ssr-defer-v1-0-f8c02fdb=
c0e1@oss.qualcomm.com/
>
> > 2. FIXED in mainline v7.4-rc7 (not yet in linux-7.3.y): [...]
> >    leak ctx -> fl -> fl->maps permanently.
>
> Note that 5cb8f2410bee and 28b1f55cba43, which fix that leak, are
> tagged for stable; without the two fixes above, they turn the leak into
> the use-after-free you describe (and into the failed recoveries I saw),
> so a 7.3.y backport needs all of them.
>
> I tested on the ADSP of a Glymur CRD only. If you can, it would be very
> helpful to test the CDSP stop/start scenario from your report on your
> OmniBook, with Shawn's v2 and my series on top of next-20261215 (which
> also has e1fc47d7e665, "iommu/arm-smmu: Work around Qualcomm SMMU-500
> TLBIVAL granule issue", which I needed for FastRPC to work at all on
> recent trees). A Tested-by on either series would help get them
> merged.
>
> Thanks,
> - Lo=C3=AFc
