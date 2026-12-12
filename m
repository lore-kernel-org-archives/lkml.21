Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797072656;
	b=aCTEBVzEWq1Jmov+auvzYQs2GA0xKcQLr+Ff7lGiZb2MAPjgGixb8vH0cGt6da0VNUWl
	 bRRquh3k+ZBfCXkmDGT9QuYrWxSBodsA1qdTpKpRhDVnwkYD7yvr5bLXUYJxbdxvtGJSP
	 uwA75Rc3e1y91LhrGOu0ErIdgFTeS2krRDxwWTxfVy8pkvR6nxV6SbzZBFNAxOazHxl6z
	 T3+fjO8WqR3C1eYQxQMg6NFi6kWDWxIlcpFOpRi8ckvfSS6fn1ZRSciVikHfh9Yz+QUMU
	 zc3abgmIuB362JQI1aV0uId0UjZOON8J8iIUNIkVEIRIxrjcEfAb0Bdkz85tyyB3coQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797072656;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=YtIFekH3FirSlajK2zKpNOJyaRzsathf4Q4B/4D7Jdg=;
	b=PUUgVljb6tD4afiMhvKVvgRSpFtu4Dj7mc/SpsKIjjWBfGE3rk/1SmVCcbj6VvTo/tYN
	 oF2V3P/CcMfLlrowhcxgW8h+HCmOi0T4BiNCePwpJPSEGA6hbl9kTPbofBsXeWseY4bci
	 50InmuuiuTUxvGXZMtgQLIs8cQG5Ml9eaXulTZqiy2bwVInoeXO3voAyLi3xGUNxV8b8t
	 mLZNeC+P9UGMI9LR5+CbocfXSCXlYmznvYyDeMOkihPfaj8JhAMMk5ZB5B/XhmjJQB74H
	 9oWUQyo554WPM5KD31ziyfszYXKasylTxwD449lE0DkFCe85j9/m6C1v1JqLYHWrjAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JeGxbo82;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1EA5606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 10:50:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1EA5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JeGxbo82
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b83df6b9baso830356a91.3
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 02:50:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797072655; x=1797677455; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YtIFekH3FirSlajK2zKpNOJyaRzsathf4Q4B/4D7Jdg=;
        b=JeGxbo8235TZzsCYHG+5KTmU1QcR7O1ORCAvwZWlUKkqhD2GcOO7VltESaCEzQv3Fr
         IoAGW12lwbrnIcM8zQ08KHFGcUj9QJl8ZTnqPy4zVt7cpyl0MSP2FhU/XovHIDBt1ck5
         CtEBrYhLoI0KuhF+c7XNzZQEB2G3t5BfrUz5eXdzzT0dnAE1dgeok0J/OSOpnNeqifI2
         r1lQ99+XBERHUtOAsrF6VJbx3E9ToYrdN6Cbutf0OcGB11uSoNu0IvJXa1yMb7oWWlhN
         dMBaJ4odnRutOTIl4lQeeeiBP3Cg7ul2vqxU/uoO60iWKAjW5wpr1uaqgOhQis3aKZMP
         HE7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797072655; x=1797677455;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YtIFekH3FirSlajK2zKpNOJyaRzsathf4Q4B/4D7Jdg=;
        b=EVdFrd3Y1cwojqDzr+XwY5tqttHI5Vl2SIQzQQlvUEcMfr2CI9FRSHfswF7ybzwbkI
         us0mgZavhQuiwBG7dJ/TEwjgQ3ABlnSnNBq/bhiZlM3mwlKKjKUW2fxoakme9ssAUgof
         j3QxUCUOk5ypuzaoHTAAn26t+VXGsFF7JhQsuYtW7SDRqpn6Lo5iq0VcDPsR/yi5sWA4
         og15ZbmVKezd6YZt3YEDCUH34VTST+qGvpG02PbAUcuv87f9dq1QwuXV1jRjjTMzxy8J
         J6GGXxNTW2v1Ju5Dg/45DtQJ5iSq2Dla3djP2XTMaA3LwvUTqk+L+BW27fSNWtYG6osm
         I+Zw==
X-Forwarded-Encrypted: i=1; AL+hErEG33EZxNyliHpJn9SJt31jYDzlTeWzu4FymCNdD/sCaDmfiivFsFQd2u9cBiOx34M2bmdnwnaEZczfe+0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGeA2t2KYacnTJBIx3qGrgNUR5seX12ICHHVKesYzD+bTTsoAh6
	7iNrg/asG4UySNNPjILsrTMK2jhJb5/hVdDageSzZOgZH0I6DW/+SWcVNa+qTQ==
X-Gm-Gg: AZFdTZeI7gMj556i+XWkBgyFp/PlRnmL3y8lmvfMMaHZRICudbzZ8ZEJ9wyrQhdK97v
	fNkPRrjbDZeWzSvu1f5U1D/8hNrEggWlYElViIiheFrDzB28nJASTM9fAFDcrQHi3TC/53RRCdU
	d2PHfDL4LZDvvbHkoUV8JbygD0gy126Uf9tO6bTO4wqm1RjW9sN7HxEbJPMq7zCiw0ReGkz5swC
	9edmAd7tn5cBahaJs2V6m3so/4i/fanmfEMOfgTSwQK7J4j4gh++bDgsYCQG3bVO10yXx66loJ8
	SDTnqWjY6f+YA+hY0TI7lifYB2JqomgNsno4jPXhwiGAIPbrjHcnqoibxKSgHn+9wWR6aIAD8i4
	IPj98QJbwc9nLr+Inn+vggNmKROU0r5ASoxTwK4CMAD6kFepU9UeChXlfI0pApEm60xzVaURL4Y
	61dftsDMCtRPauYefe+IOtWsVr9vn1PcbzwNMM1tujx8fhHYnEa/hV8JSF2gIW8ltZ0DevrO/U8
	cSFGoPMrzKtW/Wwaza0zd3KVR72Zkw5dMrub+PtBI4KO2U1KUHlG2gIdx18lfo7KCcGNeu43Bz4
	KmAri42VOmHn1uJKlADIkILq2Vak1nCzAQomJLJpoGjf0MMPbmbYxJ/OPQVlH5Rnb3EjTAsbeYQ
	+M9znvjWTIUOk/WVApitahL3pNrQ2
X-Received: by 2002:a17:90b:58f0:b0:3b5:aa21:c5d2 with SMTP id 98e67ed59e1d1-3b8ea0104e6mr321842a91.54.1797072655212;
        Sat, 12 Dec 2026 02:50:55 -0800 (PST)
Received: from google.com (2001-b011-e00e-51a5-21e7-bee2-4daa-4413.dynamic-ip6.hinet.net. [2001:b011:e00e:51a5:21e7:bee2:4daa:4413])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195c5f66esm3287703a12.7.2026.12.12.02.50.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:50:54 -0800 (PST)
Date: Sat, 12 Dec 2026 18:50:50 +0800
From: Kuan-Wei Chiu <visitorckw@gmail.com>
To: Daniel Palmer <daniel@0x0f.com>
Cc: geert@linux-m68k.org, linux-m68k@lists.linux-m68k.org,
	linux-kernel@vger.kernel.org, schmitzmic@gmail.com,
	sunyiqixm@gmail.com
Subject: Re: [PATCH] m68k: Fetch all six syscall arguments in
 syscall_get_arguments()
Message-ID: <ax0nChUT07xI6SOm@google.com>
References: <20261212021124.3869518-1-daniel@0x0f.com>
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
In-Reply-To: <20261212021124.3869518-1-daniel@0x0f.com>

On Sat, Dec 12, 2026 at 11:11:24AM +0900, Daniel Palmer wrote:
> syscall_get_arguments() is meant to return the six arguments of the
> system call, the first in args[0].  The m68k version puts the syscall
> number (orig_d0) in args[0] and the first five arguments in args[1..5],
> so a seccomp filter sees every argument one slot late and never sees the
> sixth: a filter checking seccomp_data.args[0] gets the syscall number.
> 
> This turned up while testing the m68k BPF JIT: a seccomp filter
> matching kill()'s pid in seccomp_data.args[0] never matched, and the
> pid was in args[1].  A filter that requires all six arguments to hold
> known values fails without this change.
> 
> Fix up the order in which the arguments are copied to/from registers.
> 
> Fixes: 6baaade15594 ("m68k: Add kernel seccomp support")
> Reported-by: Yiqi Sun <sunyiqixm@gmail.com>
> Link: https://lore.kernel.org/20260529094023.1428008-1-sunyiqixm@gmail.com
> Suggested-by: Kuan-Wei Chiu <visitorckw@gmail.com>
> Signed-off-by: Daniel Palmer <daniel@0x0f.com>

Reviewed-by: Kuan-Wei Chiu <visitorckw@gmail.com>

Regards,
Kuan-Wei

> ---
> 
> This is a follow up to: https://lore.kernel.org/linux-m68k/20261209094848.3559699-1-daniel@0x0f.com/
> 
> I trimmed down the LLM's commit message a bit and changed the way
> the registers are copied to the way suggested by Kuan-Wei.
> 
> 
>  arch/m68k/include/asm/syscall.h | 20 ++++++++++++--------
>  1 file changed, 12 insertions(+), 8 deletions(-)
> 
> diff --git a/arch/m68k/include/asm/syscall.h b/arch/m68k/include/asm/syscall.h
> index bf84b160c2eb..8a71a6cc2ac4 100644
> --- a/arch/m68k/include/asm/syscall.h
> +++ b/arch/m68k/include/asm/syscall.h
> @@ -52,20 +52,24 @@ static inline void syscall_get_arguments(struct task_struct *task,
>  					 struct pt_regs *regs,
>  					 unsigned long *args)
>  {
> -	args[0] = regs->orig_d0;
> -	args++;
> -
> -	memcpy(args, &regs->d1, 5 * sizeof(args[0]));
> +	args[0] = regs->d1;
> +	args[1] = regs->d2;
> +	args[2] = regs->d3;
> +	args[3] = regs->d4;
> +	args[4] = regs->d5;
> +	args[5] = regs->a0;
>  }
>  
>  static inline void syscall_set_arguments(struct task_struct *task,
>  					 struct pt_regs *regs,
>  					 unsigned long *args)
>  {
> -	regs->orig_d0 = args[0];
> -	args++;
> -
> -	memcpy(&regs->d1, args, 5 * sizeof(args[0]));
> +	regs->d1 = args[0];
> +	regs->d2 = args[1];
> +	regs->d3 = args[2];
> +	regs->d4 = args[3];
> +	regs->d5 = args[4];
> +	regs->a0 = args[5];
>  }
>  
>  static inline int syscall_get_arch(struct task_struct *task)
> -- 
> 2.55.0
> 
