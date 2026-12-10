Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861835;
	b=Bpecz5DfxQ6ipTIhr/YN/ThqtP39fAatI8QV+/a9gzHrbXN4NNckYo8ZnepCVTkaCikM
	 ZIH59YctcoL2m/C2L8Q8SzbvQ8W28d5mYT6BQozUBl0i0BFPX+jbCgUHaqclHrKy5S+F7
	 3LfXeQdjjYhsJeeWr7um5WH+QTds2og68lLNvYHTmpEKRwMDjInIMBR/RYAihIQt+Io9f
	 T3vu67i2CwBOeB47r05lQ5o8DCjnoiIOgD/QMDlVot3tTz+mTYlAfNYmeVmPaGtMjCKyd
	 Yh7ssN1bMNRKWAjSmfNwr40gfpxu1zepQjrVdZiArUZ+Kv7dDwXrteU2QxXUzw7wqZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861835;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=8G+Wb15ED7FGEENotYUjVyuwOyt2+9utfa1Lqu1ZynQ=;
	b=L/DyH68L31sHvI198Mu8KhiwDY6Bh9Z1QnfxxIJXYhXupf+WOfM+apEoADVVNGxUw805
	 twIN7UHcFJBmBYruP9owqOmBwaovn2jWnL6m7ngZNpRbuuTFlPOI8mpVH4zS2CNWcKYw5
	 MAOYyMOdwicLEAoKGSE/eTwfYbjXJosFe5My+R70jVCrtPK/zBeNzcHTGkcaq1+kJSgU4
	 rTc9jrbiJMlZeXJpjHio+pPhSJCgayX/7vGq6Jc7TMTIQvlaHjfUMtt7NqXN+VQlNdjF7
	 peV2JZQboqyJ64Ea5NINjoDr9cWnTDnTBAAGJ+Y9gaDruhnFjcUM/EQd3nxiZH6M+fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hkj0HSHV;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 499FD606A685
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 00:17:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 499FD606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hkj0HSHV
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38190551625so2394602eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 16:17:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796861834; x=1797466634; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8G+Wb15ED7FGEENotYUjVyuwOyt2+9utfa1Lqu1ZynQ=;
        b=hkj0HSHVeXWQeav83Hiws1WvuIRH2MRYCzhoFK4o57Ehd02Suvcw1eVOU4hqgGdaVq
         MmXu9HM+FqaSzVt40uwwKAak90NbFnmvSlL+HR289z/dGVgmgGOgodRw/KMyJA4XDzqJ
         9S74EM3N8zKfC6CXNsMUNvkdJ9SiPSQ/AUtKzte5EBhGFBl6OYMgfnhYPcxZkBhlOdje
         0T6RzX0RDm8HvCOCLnMrQOIHcDcC5ioZWrbi2n93Q9po/3F/ZszgXRoYWUWJgQ+tiw/v
         eMB6JWcEr8hGtxWOhROCYxn6AnRVML4ps4ZllCDe7Mp/sn1G171ZjbU2dJoFZqoYBW7/
         g0og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861834; x=1797466634;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8G+Wb15ED7FGEENotYUjVyuwOyt2+9utfa1Lqu1ZynQ=;
        b=wPUVDQZOIBrdd1DW6euHW1zDyuvjW/oVggEw5o/YivqHDtAAZXOz/ijkmKUzFXzQGe
         /MtIflFSNvMiHPfahRc3t/SLI6Y7PlJKusO92UpY3VFvDTgVAuFQrKOFwI7wQ73IplIh
         dL3YWeqgIZwXzm67SUy5cJdN9rZUoAcL1HbZGk/dxEw4OzTqgCcFfsH4Ox3Z8q7OE2i/
         CLa5SusrkT5BrM0dRQ02E/qdH8KtKFa35+vo3X+5nqMYX9OtvoOGyLQz8lhrAI2ZMv0S
         IFSdnP+SAmAqPOLUKYK3GJqEilQwaF3i3+ZlWqBJ4CFNiI0hWq1tzoCpw9ur+HvBydty
         1iEA==
X-Forwarded-Encrypted: i=1; AL+hErH+aid+29UESGkkV8e/EmFO9tOlkYtTJ3/Ys+Lvtiu66Re/4ngo8+XDm2pYvO8qRekqBswQ3TdI3Zd1N6o=@vger.kernel.org
X-Gm-Message-State: APuU4Z9pflFUuYRKLQKGELf2eDzaV71U005h8GDxO+Z03k1gHSkJBuRL
	nkXqxO3qFvmUeWDvsqJu4j93UFUB5PwU5S7Y32dKeJByKxwhT8TsvzVtsKbqEA==
X-Gm-Gg: AZFdTZddYh5AOHiFW+9lJCEmkKYnYRusfDt+3NLSnZcaUEnnIFhD2tEMcpQIvggB2rj
	oubALFAllkaCwyxEzn5/60e/lrBUhXCMA5tEGRzgBxl2GYZD9wcbRWoc0WcUxD8DSt1bHnPknwh
	clRYNIj3409pSp9uTKPyvOwBCdA1FXmscd7+pSlGr9z/A55hUUrNhWFXP9qgF2HLcDSelB7xmuS
	4O0+yykhifQaR6Vw1BkYDKv1R/C8raWX8XsvPm/bq9UYL0vqQ+FJacK792sE/mR9WSuuMqU0t+s
	U9YKS5LyFmYlMQUvo+/PcUA6sXw2SIFC+d9AB7n3RL86z5vaNqRYYvhOTdvlipU0gM9BtyjxMuJ
	p9Irk9BR4VkMOe5vme6wWTpofb0D9Bq3OzVWYEvxRCRy9kOkIYiCLnkjSC+/5vTdBPzxc39/rrL
	Cz/wDx9mRWAVoGgw7yadk+LAwSZq6wCva2tFK1YAZii91yqSuS01jR3zQ+DLX6IubBLmh/ZMZw4
	9ZPO63Rg8aoiEBo8uDxkJsBbBMh8zxcL1esrH7/f3NlyZyRa5w5GnvH457pJJfbrmwYXNstREZK
	keNdBh5/jRvUyye6kAw91sTOaOQu++sbFHYZ1nvRak3/ewIY386VzQMS9EPJY8KzSLbEIoAd5sK
	tvg==
X-Received: by 2002:a05:7022:b14b:20b0:1b5:5915:bb34 with SMTP id a92af1059eb24-1b5fe6fec90mr3353215c88.4.1796861834340;
        Wed, 09 Dec 2026 16:17:14 -0800 (PST)
Received: from [10.1.1.134] (122-60-7-135-adsl.sparkbb.co.nz. [122.60.7.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe5a1780sm11451656c88.1.2026.12.09.16.17.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 16:17:13 -0800 (PST)
Message-ID: <cf5e922f-c1e8-4cfa-bb6b-749425ae9384@gmail.com>
Date: Thu, 10 Dec 2026 13:17:08 +1300
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH][SLOP] m68k: Fetch all six syscall arguments in
 syscall_get_arguments()
To: Daniel Palmer <daniel@0x0f.com>, visitorckw@gmail.com
Cc: geert@linux-m68k.org, linux-m68k@lists.linux-m68k.org,
 linux-kernel@vger.kernel.org
References: <20261209094848.3559699-1-daniel@0x0f.com>
Content-Language: en-US
From: Michael Schmitz <schmitzmic@gmail.com>
In-Reply-To: <20261209094848.3559699-1-daniel@0x0f.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Daniel,

On 09/12/2026 10:48 PM, Daniel Palmer wrote:
> syscall_get_arguments() is meant to return the six arguments of the
> system call, the first in args[0].  The m68k version puts the syscall
> number (orig_d0) in args[0] and the first five arguments in args[1..5],
> so a seccomp filter sees every argument one slot late and never sees the
> sixth: a filter checking seccomp_data.args[0] gets the syscall number.
>
> This turned up while testing the m68k BPF JIT: a seccomp filter
> matching kill()'s pid in seccomp_data.args[0] never matched, and the
> pid was in args[1].  A filter that requires all six arguments to hold
> known values fails without this change and passes with it on an
> MVME147 (68030), an A4000 (68060) and QEMU's virt machine.
>
> The arguments are in d1-d5 and a0, which follow each other in pt_regs,
> so copy all six. syscall_set_arguments() has the same layout in
> reverse; nothing calls it on m68k yet (PTRACE_SET_SYSCALL_INFO needs
> HAVE_ARCH_TRACEHOOK), but fix it to match.
>
> Fixes: 6baaade15594 ("m68k: Add kernel seccomp support")
> Signed-off-by: Daniel Palmer <daniel@0x0f.com>
> ---
>
> ** The commit message and patch are 100% LLM generated **
>
> My setup was testing Kuan-Wei's m68k BPF JIT on all of the
> m68k machines it has access to and found this.
>
> I sort of understand what its saying but then I'm not sure
> how it was working up until now?
>
> Kuan-Wei & Michael, does this make any sense to you?

Makes sense - the documentation I was working from when implementing 
m68k seccomp support did not have a lot of detail, and looking at other 
arch code left me no wiser on whether to include orig_d0 in the 
parameter list or not.

The testcase code I used in development would have made the same 
incorrect assumption so this might have canceled out?

As Geert mentioned, this was spotted earlier this year but with no reply 
to my followup questions and no way for me to test this, I forgot about it.

Cheers,

     Michael

>
> Thanks!
>
> Daniel
>
>   arch/m68k/include/asm/syscall.h | 11 +++--------
>   1 file changed, 3 insertions(+), 8 deletions(-)
>
> diff --git a/arch/m68k/include/asm/syscall.h b/arch/m68k/include/asm/syscall.h
> index bf84b160c2eb..ca184c76ef32 100644
> --- a/arch/m68k/include/asm/syscall.h
> +++ b/arch/m68k/include/asm/syscall.h
> @@ -52,20 +52,15 @@ static inline void syscall_get_arguments(struct task_struct *task,
>   					 struct pt_regs *regs,
>   					 unsigned long *args)
>   {
> -	args[0] = regs->orig_d0;
> -	args++;
> -
> -	memcpy(args, &regs->d1, 5 * sizeof(args[0]));
> +	/* d1-d5 and a0, which follow each other in pt_regs */
> +	memcpy(args, &regs->d1, 6 * sizeof(args[0]));
>   }
>   
>   static inline void syscall_set_arguments(struct task_struct *task,
>   					 struct pt_regs *regs,
>   					 unsigned long *args)
>   {
> -	regs->orig_d0 = args[0];
> -	args++;
> -
> -	memcpy(&regs->d1, args, 5 * sizeof(args[0]));
> +	memcpy(&regs->d1, args, 6 * sizeof(args[0]));
>   }
>   
>   static inline int syscall_get_arch(struct task_struct *task)
