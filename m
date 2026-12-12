Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797038964;
	b=q+Icpj+L0FcZhn5jixWbJIH4lwStwhsnhyZS/jIBe3UmiNnQ/mVw387Jyzc4n6P7nLUa
	 uDvgQcOiCJMfB4IgyR96idXNuWiNLl22xkX393hoXGOBHPyLac+HErq2HXVtLtwjTBKvE
	 HkqMPddjN4QFwnVYZBGT18jo1OJP8Ce3YamaN1DNvz0kh40ytdjFZhRXLXvHmdIt8wzhu
	 BdvsVAwdrHHnGgejdRByYOBtwMDNpCRakmA2SDTb4zEJMmZLazK0WRGXVJoNUEAFKh5Md
	 Ba0d9uPnDPcEIgqlQ0IjdAgsox2K8UqhwkKbJO+uF/SzNJTr3RnhROG+4r9eQjKW/kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797038964;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=nKxyqdQMNk5NqP6HwCxxRoih7komBnZQwXeTw1husI0=;
	b=IX643jdRtjcU2875+pNUZNUm5Sj2jPSTepDEpdSSyL4dOsmAEbXmnTR9SoJPGPBmreYJ
	 qUZSX0/1S4PpN0fcCF1INTNayfUgSAWHaK0XD/rFROx6n8RdG8PwjVrdSZmk/IiY2hS7F
	 Oqfne3BISSxCCoOUwGhN8PCjJJHEn7JfHbkwS0IDZTiNiL6xi/BMQVqnI7AA2xuCRJxkU
	 yX6Hqpc6CrBWnU0bLsdGV9WzgOoGK0mhF4ohDc+u43qmWbg9fZYLrqmqmS2uDW+b734NR
	 LibxZaML+U8zwLhXWCFXHwhb2PE3y8gxAD79CNNgtk2oyRK9R0NxQdGazSSJaI52DDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=LpHXbEcN;
	arc=none smtp.remote-ip=115.124.30.112
Received: from out30-112.freemail.mail.aliyun.com (out30-112.freemail.mail.aliyun.com [115.124.30.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01429606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 01:29:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01429606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=LpHXbEcN
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797038954; h=Date:From:To:Subject:Message-ID:MIME-Version:Content-Type;
	bh=nKxyqdQMNk5NqP6HwCxxRoih7komBnZQwXeTw1husI0=;
	b=LpHXbEcNgQwValEqiyijFQJbx5X7Iv45D7z651/FBsQGbwk+h6OeEaJBVXzsnpBpnYPBn+t1e1tgFdWPj/ZOc2KMr7qVR/xr79B3MujR9DEDDo6MHoy1hU8TM/ONgrQStKLvjwSQNBUMThsR0PKNfHwLWFlZZyfHAeFR5hNCvvA=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R101e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=feng.tang@linux.alibaba.com;NM=1;PH=DS;RN=10;SR=0;TI=SMTPD_---0XH-phsC_1797038953;
Received: from localhost(mailfrom:feng.tang@linux.alibaba.com fp:SMTPD_---0XH-phsC_1797038953 cluster:ay36)
          by smtp.aliyun-inc.com;
          Sat, 12 Dec 2026 09:29:13 +0800
Date: Sat, 12 Dec 2026 09:29:12 +0800
From: Feng Tang <feng.tang@linux.alibaba.com>
To: Jia Zhu <zhujia.zj@bytedance.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Lance Yang <lance.yang@linux.dev>, Petr Mladek <pmladek@suse.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Leon Hwang <leon.hwang@linux.dev>,
	"Paul E . McKenney" <paulmck@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] hung_task: honor the default kernel_sys_info mask
Message-ID: <axyjaEx1EgPe20Qc@U-2FWC9VHC-2323.local>
References: <20261211103100.8425-1-zhujia.zj@bytedance.com>
 <20261211103100.8425-3-zhujia.zj@bytedance.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261211103100.8425-3-zhujia.zj@bytedance.com>

On Fri, Dec 11, 2026 at 06:31:00PM +0800, Jia Zhu wrote:
> When hung_task_sys_info is unset, check_hung_uninterruptible_tasks()
> adds SYS_INFO_LOCKS before calling sys_info(). The nonzero mask bypasses
> the sys_info(0) fallback, so kernel_sys_info is ignored on hung task
> reports and before panic().
> 
> Add sys_info_with_extra() to keep the default fallback inside sys_info
> while appending caller-supplied extra bits, and use it in hung_task.
> 
> Fixes: 03ef32d665e8 ("sys_info: add a default kernel sys_info mask")

The patch looks fine to me. And is this really a fix? I think the commit
itself provides a basic function for other modules' use, while this
patch is an improvement for error-dump of task hung.

Also just curious, do you use an unified 'kernel_si_mask' to cover
multiple modules like task-hung, lockup, etc?

Thanks,
Feng

> Suggested-by: Lance Yang <lance.yang@linux.dev>
> Signed-off-by: Jia Zhu <zhujia.zj@bytedance.com>
> ---
>  include/linux/sys_info.h | 1 +
>  kernel/hung_task.c       | 7 +++----
>  lib/sys_info.c           | 7 ++++++-
>  3 files changed, 10 insertions(+), 5 deletions(-)
> 
> diff --git a/include/linux/sys_info.h b/include/linux/sys_info.h
> index a5bc3ea3d44b3..a5d0b1e684f49 100644
> --- a/include/linux/sys_info.h
> +++ b/include/linux/sys_info.h
> @@ -17,6 +17,7 @@
>  #define SYS_INFO_ALL_BT			0x00000040
>  #define SYS_INFO_BLOCKED_TASKS		0x00000080
>  
> +void sys_info_with_extra(unsigned long si_mask, unsigned long extra);
>  void sys_info(unsigned long si_mask);
>  unsigned long sys_info_parse_param(char *str);
>  
> diff --git a/kernel/hung_task.c b/kernel/hung_task.c
> index 701abcd0e6e90..a879e24c91cd8 100644
> --- a/kernel/hung_task.c
> +++ b/kernel/hung_task.c
> @@ -317,7 +317,6 @@ static void check_hung_uninterruptible_tasks(unsigned long timeout)
>  	struct task_struct *g, *t;
>  	unsigned long this_round_count;
>  	int need_warning;
> -	unsigned long si_mask = hung_task_si_mask;
>  
>  	/*
>  	 * If the system crashed already then all bets are off,
> @@ -368,13 +367,13 @@ static void check_hung_uninterruptible_tasks(unsigned long timeout)
>  			this_round_count);
>  
>  	if (need_warning || hung_task_call_panic) {
> -		si_mask |= SYS_INFO_LOCKS;
> +		unsigned long extra = SYS_INFO_LOCKS;
>  
>  		if (sysctl_hung_task_all_cpu_backtrace)
> -			si_mask |= SYS_INFO_ALL_BT;
> +			extra |= SYS_INFO_ALL_BT;
>  
>  		/* Respect the warning budget unless panicking. */
> -		sys_info(si_mask);
> +		sys_info_with_extra(READ_ONCE(hung_task_si_mask), extra);
>  	}
>  
>  	if (hung_task_call_panic)
> diff --git a/lib/sys_info.c b/lib/sys_info.c
> index f32a06ec9ed41..dae987ed45877 100644
> --- a/lib/sys_info.c
> +++ b/lib/sys_info.c
> @@ -160,7 +160,12 @@ static void __sys_info(unsigned long si_mask)
>  		show_state_filter(TASK_UNINTERRUPTIBLE);
>  }
>  
> +void sys_info_with_extra(unsigned long si_mask, unsigned long extra)
> +{
> +	__sys_info((si_mask ? : READ_ONCE(kernel_si_mask)) | extra);
> +}
> +
>  void sys_info(unsigned long si_mask)
>  {
> -	__sys_info(si_mask ? : kernel_si_mask);
> +	sys_info_with_extra(si_mask, 0);
>  }
> -- 
> 2.39.5 (Apple Git-154)
