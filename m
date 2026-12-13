Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797197529;
	b=Ds3JNu4ACcLQGZzYiGdH9AkdCUWgS37tfdJcCA+F7ryHSJsYqxg1MMKX2wGgCJLuWUqH
	 kUCGLou+1kOiaUFVOMIda9kjO1UPrjyamc+E7bYA9Z6zqhvDLgVGhKcCNSyRGNrAtwn1x
	 FRoY5/1ZJ54n1phpUoI29ZUyiMXRBpY4ec6R8rVTdwNEtVOoARzrje4dXKz+9Lr3Z8Vaf
	 o5RmHlgr4/nmMaUxATlmAIwyzMokSHh6BR+vpZVYw7u/VNYuRRgXiOBsLcH/XGCAxZZvf
	 agiUuSdwVvrhiFyftSbQENDeQBSmb68BIPsAiNTgu3OkKTNESzdJg0dzhmSkKcuFjXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797197529;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=IM1ik4YvnrFBgLj/iT2FztQ6iEiWQ24joS9WWdgbij4=;
	b=Ae4SWSYJMtIvp+QUS1ykO2s0DnAZCHX5sTHvmQcoYXfpcvp1q3ohB2N++aeITtKj5dNy
	 2bvFwYPN1YbWeIvs1oegv0VayvUvR/xHMf0MEAlJ2crXm6hrdRhOFI3nq8dvPSZH+LIR6
	 GbrUpVQmwHqE+VqEkOZL4ShJvPQ5DWzKIwSA8KEhPO9kwlF6aZ5s3eksMTCqsD48malRk
	 3O9huNixfcUx6oWQQaahJ1Te+HWKHsfRyWWEo+s8gElowvDAYpoeXAmX3iSntpNcHJGyN
	 N0YbIf1MXhR3gWeieJJXkLUEV8xzcy1g9rYs5hcSQplDS7RF1ckWX72CfeHrYKTJsAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tFQzxJsz;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1457D606A329
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 21:32:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1457D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tFQzxJsz
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-48e47347279so1553755f8f.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 13:32:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797197527; x=1797802327; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IM1ik4YvnrFBgLj/iT2FztQ6iEiWQ24joS9WWdgbij4=;
        b=tFQzxJsz3m3+CQJw6oYFOdZXs6GIw57TUuMkVerow5Vx16/e5lP2xVgvkgvGGKREhw
         HORFhWriKOFa4JewcdTCP9vLDD95uWoUTg1ZpWVmZocIdf266YQoaiL12OkkVfwPJb9P
         7Dm+zN90al450aa4Qs7gmd0ABX24V7MDVJV/BE1wf/o/c8oNLNNP795rLbAROBTjFpYD
         R5koxtxa9PfppR96nDO5re2ySZNVU1U0dokDT7oRxPreCQudJJzSpLoyuKCFd/M4lP0+
         9a5qmIiQsn+9utzzQXgvi0rkodGUBtAa+990NeGfdgXRUwJn9eMMAfFsu2H1+gQe/RIc
         XUBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797197527; x=1797802327;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IM1ik4YvnrFBgLj/iT2FztQ6iEiWQ24joS9WWdgbij4=;
        b=cAp4l6kcYREIY8moUKUshi2YS3I2yjwyK+vjZ+dLYdhl8+hV1+sudUHEcCe3rgXSCr
         7m6o8xdYyxYnS5fI8XUfz5q0gihkprpi0m9pOgkbDcf/MODaWg4GLqLymapHh/kmu3qM
         qET67ajef+TC0cDr/fmgO2MPqIf/dnU4x6R4Th4tTC3CsEc4QK7+ByykOW4S8M74KMwB
         +HRUMLNS9BTKpRefDLXM9gHWQSWxtWtRdEWlwMr0+AvSnFWNmTzXG4Mjq92Q4VHu7WSJ
         6bubpd5VhoOPJca8ezMDzCdAFpnXTj59mHv3I0WJVuXRIkkAYI5IgxYSKx8htslmnNhr
         nIAw==
X-Forwarded-Encrypted: i=1; AL+hErFYUp2A77Y8Hu2E23g6dMe6QSc8UMly0TG08cweepJLFcwLnH2AhIup/xTPiZqrLdooFLMh1Bf7vdtr7Bw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFSq3bWpu1WmYJGMZY+G/dyaSP3JnJYCdq7nA5p2/suRUCHUxH/
	DRUg9eYIxryLxksM11m3UZsRnMrP9cdKH5TMQgHQMnkV1WMOoopsgQIfdVxTJwIR
X-Gm-Gg: AZFdTZdmJy/warghlAA1UB2SRfeVWG2IhMYGw7pPdpDsbpTTRpYEbKSBdgNs08GUU2K
	XqPT7gtjoZmcDx995+kKdxFxKkrY7qy5YdxfwijZFjNNGTiDRc1EYFsQw8QyHsBXhsd/hCAKApw
	az5DMCOYBwM8X9Te8dgnVThmlTjeUsgU2VNHpvt0RzgRaPZszz/j4EKdhZwhQNtuHAhJDOqI4y4
	Mg5ERvNwsLU1HZUKQxkMYRmaF2ilBWYfSZU9TqzusYbDdAqZEPhDX+GJSeU7y+85gMhn+Rrb1uO
	Xr7Kbs6lr4G/aVPUXUVaj8yYT0ZKb2RBylo6LZdqqlgny5jTNpRAgMXoFE3yhKa2D6Myb50LGqP
	4pcDjnca24KLFzBvcNszwIoCGxQpbvXQf253auJzxLVeVf/0YWHHIIyihVrRXheVNMg74pZNOFR
	ul/OWeuJKY2mKY0zlyVBQ1eSYlr5ggdZN1YAYfydssEScKj/wCbMFLECBDVlOhI+iqSoAk8CJXX
	j32TWNYkbqPNLbPqOZ3K16wX6p7AhMQaeYR1VEiblzCF8FsDK4zDr1+AtVOM2RO5lY+VsHy9IbU
	Y7DQWHWl8O/yueov
X-Received: by 2002:a05:6000:4201:b0:4a7:b365:19df with SMTP id ffacd0b85a97d-4e55b358fa4mr6746375f8f.35.1797197527280;
        Sun, 13 Dec 2026 13:32:07 -0800 (PST)
Received: from krava ([176.74.159.170])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2091ecsm5817886f8f.9.2026.12.13.13.32.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:32:06 -0800 (PST)
From: Jiri Olsa <olsajiri@gmail.com>
X-Google-Original-From: Jiri Olsa <jolsa@kernel.org>
Date: Sun, 13 Dec 2026 22:32:05 +0100
To: Alan Maguire <almagui@kernel.org>
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Masami Hiramatsu <mhiramat@kernel.org>, bpf@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org,
	x86@kernel.org, Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Quentin Monnet <qmo@kernel.org>
Subject: Re: [PATCH RFC bpf-next 01/31] x86/ptrace: Add
 regs_get_dwarf_register function
Message-ID: <ax8O1R-bW-xNvlo6@krava>
References: <20261202123035.10335-1-jolsa@kernel.org>
 <20261202123035.10335-2-jolsa@kernel.org>
 <a68a2407-ad3d-4be9-9b64-1cf47a19c99b@kernel.org>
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
In-Reply-To: <a68a2407-ad3d-4be9-9b64-1cf47a19c99b@kernel.org>

On Sun, Dec 06, 2026 at 06:25:09PM +0000, Alan Maguire wrote:

SNIP

> > +/**
> > + * regs_get_dwarf_register() - get register value from its DWARF number
> > + * @regs:	pt_regs from which register value is gotten.
> > + * @regno:	DWARF register number.
> > + * @value:	the register value is stored here.
> > + *
> > + * regs_get_dwarf_register() stores value of the register specified by its
> > + * DWARF register number @regno in @value and returns 0. If there's no
> > + * value for the register in @regs, this returns -EOPNOTSUPP;
> > + */
> > +int regs_get_dwarf_register(struct pt_regs *regs, unsigned int regno,
> > +			    unsigned long *value)
> > +{
> > +	if (regno >= ARRAY_SIZE(dwarf_regs))
> 
> Do we need to handle BTF_LOC_PARAM_FBREG (0xffffffff) here too?
> (we use a clearly out of range register number for it to ensure
> it doesn't clash with other register numbers)

sorry, I missed this email earlier, also we will not need this commit
in new version.. but anyway I think the condition covers the 0xffffffff
value and returns -EOPNOTSUPP

jirka

> 
> 
> > +		return -EOPNOTSUPP;
> > +	*value = regs_get_register(regs, dwarf_regs[regno]);
> > +	return 0;
> > +}
> > +#endif
> > +
> >  /*
> >   * does not yet catch signals sent when the child dies.
> >   * in exit.c or in signal.c.
> > diff --git a/include/linux/ptrace.h b/include/linux/ptrace.h
> > index 2839d5c8eaa0..04f6e0fa7447 100644
> > --- a/include/linux/ptrace.h
> > +++ b/include/linux/ptrace.h
> > @@ -398,6 +398,16 @@ static inline void user_single_step_report(struct pt_regs *regs)
> >  #define exception_ip(x) instruction_pointer(x)
> >  #endif
> >  
> > +#ifndef regs_get_dwarf_register
> > +/* Get value of the register specified by DWARF register number. */
> > +static inline int regs_get_dwarf_register(struct pt_regs *regs,
> > +					  unsigned int regno,
> > +					  unsigned long *value)
> > +{
> > +	return -EOPNOTSUPP;
> > +}
> > +#endif
> > +
> >  extern int task_current_syscall(struct task_struct *target, struct syscall_info *info);
> >  
> >  extern void sigaction_compat_abi(struct k_sigaction *act, struct k_sigaction *oact);
> 
