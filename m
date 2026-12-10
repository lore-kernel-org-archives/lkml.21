Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907496;
	b=gy3w7ss0IrGAXUy2sD1k0+MsnmheOKjtXmSTxhuVfKZk0JOy5BEfJcRfSTV83fnHpf3p
	 NE1Og6TrXuRmsXWNFl74B6eq/7zm94o8/R+Xdaw9RnYusV0JcoqZx9I7zI9020+zrAI0j
	 orzKSz/uexECJ7nbL2FdtBzHaRTVrsUkMDqVQlhvN8JM0K8PWdMb698iyGrzQsctDVV1L
	 fXPVLY4/bq2N7Ka6smAibCU8b4HsmyKa1QOPh+0Ve+iybz5nlORr3rbcEvTA5wcP0EsFp
	 HjL6A2EIhdGeLi3LfN4PX4jMUOgv8+GxGjwkZdoaVkK+PW0f/UyrvF3HRxSILHQ0Vpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907496;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=q6Xh7ANHsKlqS+VV+YKcpwATKWdKrgh3lURha+MZL0A=;
	b=3QT3hVmGN0EogeAsl5P6rJpAdLMDOSYUC2vSb4viGFGPrLczOCbyt5Rig4aM93i8SrE6
	 HyUDq5NUDF7C/F8lC+MtQ8BiNxrN4+O5Ki5xcq2UrygeRFKsoG3WLbUvAy2EfPLJ0ul4F
	 FW3hpL986rxwgwy2KJBFQjeyzhECJzUs0Wcz6bgIo/V3+iixU/jIm5YUMXjmYtjOTOQ7X
	 /BtY5zJmXv8L8a7v1TFU6Wo/MBzI3/BMB53HLOYf1EMsKTB896DRXXWCeepJeuoR7zEfM
	 nfynpTwkzve/nt/xJ87DDbEF/Rskw2kx++42GVeWMXvdq2pfopD8l421n3nyGKUBkqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iTKfs2gZ;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FEFF606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:58:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FEFF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iTKfs2gZ
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso8182575e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 04:58:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796907494; x=1797512294; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=q6Xh7ANHsKlqS+VV+YKcpwATKWdKrgh3lURha+MZL0A=;
        b=iTKfs2gZF0bWWcQ97O94U16/Kt9KuILkZJYmKShzpEPlf+hgyPHpecqm7ayJtfmrjR
         XeNqVFd7ZfFLHkWdfNqjJb8TwAhWUdIiTHm4nA5C/CoEmHnzumUUNXTnOjM8piGGJhs+
         HBYyRhbmP1YWu9gFw7Tq9txrfNo5InAtVRRvvDRuntmTKVnmUNmXPgRlzp0s7WGizTV5
         XidrBrZ1apkHnsjSyl84mXFTso5X9/UtcPEhvWl4q1sKQzD7Cef3Go2WcUPw5+Gqttpn
         dBVvQ5sUdgIdavNnOKzEmau8MJ6AARO9P4SxWscv0OVdjYX7s/pv5ZNNXGrT27Cq0X2O
         UzVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796907494; x=1797512294;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q6Xh7ANHsKlqS+VV+YKcpwATKWdKrgh3lURha+MZL0A=;
        b=bwZTqTcnsmdpuL8s6F7cKEVXVmiGHDjoqG+sgo0JGmY9pwo+VnjiGyKx0C+Q56thbN
         oiBfA785YR3KXzrUwQMdHQSHM+4Kvnw1pEsm59O8UKZrUvHpuU4zy5pxn/atycrk69zA
         Hcplpl7vSf1LQEekuFSG2ak1uYdH73lxgyCSuRmp1wJez7qcPnFEdUVd5tD8b5tHy7dQ
         P0wP7npfeyfXhky/IQ+WywwXjZeAWQEr7x/WSBX3AWoUHbPyk7xo8EHZrzi8cEXeUsnO
         lEAS9ZGp4b97qA6+9TkT+8mB3MvJjjnySoMTn7zYCVZniY2/bDSLSEcy73vsIaK0yX+r
         1tVQ==
X-Forwarded-Encrypted: i=1; AL+hErGSkz30vhL4GDxeH5sMzl0k6U1pb0xg/WFtShd5UnPyD1kN4hTA+MoruoE6fDFS/LDkGmsZM1Byux+JAWM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8OA3pFALwo0vckJH+OPeekmYZfXYhJbvKwNEqksHhR0ruGcRxq
	1mY6LG18l0fSWln7wCn8pcnme5OSk3q2LSGUQxH/RRClSdJuUbUzM62B
X-Gm-Gg: AZFdTZcEYr9xuzZrs+FvO0JBqNW/M7MsEtIFSKDahmRb0HFgU7p9PwJKoSeJoehDK5d
	+l/dowppPED86yqrRPaJt4/c0XGGHWDCkhmLv4wucP3O9o22Dzb4SjJRnMV5q6slQ2gcBmNn1YJ
	8I429vWSdx+q/NOGsx7iroByAToLvhW+5xMRiGqajAWa4TIv5Liu00Qit8grD3Qsh0lSQNePn5H
	FwArbWCX65jmajmTBzGkknpTRMS8Th0dNczjln1cqtlMaTlD0HOOddDiTVazuqahhrIII1xIPIW
	AROM/wxUdrEjzvP0jKxSU+Vln69Jo11IwJPqSNh6vDakMDDJlv6vvl32AwXcCjc/0NQfnlhR160
	2bM4FQ+czFZgRffMmeZXdlu9+u2w5jH4TV/DcFQLJTDEoL2rqqnsFHab++UCHBthPlWFVApvQoO
	8VVzbLod8muF3/QVAdFlAY5OTplhkMAt/Yj886vQbRhKbNtcFzW0zpvjvkRNmeyUR0ae8I0cpdL
	G1/SWGS56BraKqWn9rGnQkPbcV0d9URPeZavhqLHTQpOmZrDZ7KXF2/ig96i2tDzne9Xr/MHNXw
	tir4ub6i+OCFv/+k7WfmM6w=
X-Received: by 2002:a05:600c:4f05:b0:4bb:5e8c:13bc with SMTP id 5b1f17b1804b1-4bc19d604b5mr55085145e9.7.1796907493841;
        Thu, 10 Dec 2026 04:58:13 -0800 (PST)
Received: from krava ([2a00:102a:506c:e195:4fed:efc3:8a2b:e871])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc22d52ecbsm22287795e9.3.2026.12.10.04.58.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:58:13 -0800 (PST)
From: Jiri Olsa <olsajiri@gmail.com>
X-Google-Original-From: Jiri Olsa <jolsa@kernel.org>
Date: Thu, 10 Dec 2026 13:58:10 +0100
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>, bpf@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org,
	x86@kernel.org, Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Quentin Monnet <qmo@kernel.org>, Alan Maguire <almagui@kernel.org>
Subject: Re: [PATCH RFC bpf-next 03/31] kprobes: Add enable_kprobes to enable
 multiple kprobes at once
Message-ID: <axqh4iaC65iH4g6p@krava>
References: <20261202123035.10335-1-jolsa@kernel.org>
 <20261202123035.10335-4-jolsa@kernel.org>
 <undine-1796744831961907579-207b5deedc0b9477@undined.local>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <undine-1796744831961907579-207b5deedc0b9477@undined.local>

On Wed, Dec 09, 2026 at 12:47:11AM +0900, Masami Hiramatsu (Google) wrote:
> On Wed,  2 Dec 2026 13:30:07 +0100, Jiri Olsa <jolsa@kernel.org> wrote:
> > [...]
> > CONFIG_KPROBE_HASH_BITS=10 it is 33x for 1000 kprobes, but only
> > 2.7x for 20000 and 1.3x for 50000, where the hash chain walks take
> > most of the time.
> >
> 
> Nice improvement! 
> Basically, looks OK to me. But I have some comments below.
> 
> > [1] https://lore.kernel.org/bpf/20261109195827.1091410-1-jolsa@kernel.org/
> >
> > Signed-off-by: Jiri Olsa <jolsa@kernel.org>
> > [...]
> 
> > diff --git a/kernel/kprobes.c b/kernel/kprobes.c
> > --- a/kernel/kprobes.c
> > +++ b/kernel/kprobes.c
> > @@ -417,6 +417,20 @@ static inline void copy_kprobe(struct kprobe *ap, struct kprobe *p)
> > +/*
> > + * Architectures can put the breakpoint without waiting for other CPUs
> > + * in arch_arm_kprobe_nosync() and do the wait for all the breakpoints
> > + * at once in arch_arm_kprobes_sync().
> 
> This is not a good function naming. This seems like "sync version of
> arch_arm_kprobe()". But actually it is "sync the previous no-sync version
> of arch_arm_kprobe()". Thus it should be renamed to
> "arch_sync_kprobe_arming()".

ok

> 
> > + */
> > +void __weak arch_arm_kprobe_nosync(struct kprobe *p)
> > +{
> > @@ -1499,17 +1518,27 @@ static int prepare_kprobe(struct kprobe *p)
> > + * CPUs and the caller needs to call arch_arm_kprobes_sync() afterwards.
> > + * It makes no difference for ftrace based kprobes.
> > + */
> > +static int arm_kprobe_sync(struct kprobe *kp, bool sync)
> 
> Also, this is not a good naming. This leads misunderstanding that
> "arm_kprobe() is async, arm_kprobe_sync() is sync" and "why need @sync for
> arm_kprobe_sync()??".
> You can make it "do_arm_kprobe(struct kprobe *p, bool sync)" for internal
> use. And make wrappers "arm_kprobe()" and "arm_kprobe_nosync()".

ok

> 
> >  {
> >  	if (unlikely(kprobe_ftrace(kp)))
> >  		return arm_kprobe_ftrace(kp);
> > @@ -2803,8 +2835,44 @@ int enable_kprobe(struct kprobe *kp)
> > +	for (i = 0; i < num; i++) {
> > +		ret = __enable_kprobe(kps[i], false);
> > +		if (ret)
> > +			break;
> 
> If this loop handes massive multiple kprobes, this loop can still take long
> time. Maybe you should call `cond_resched()` in this loop to avoid lockup
> detection.

ok, won't matter for x86 but for other archs, will add

thanks,
jirka
