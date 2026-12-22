Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.90
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797919195;
	b=iJy72c8Hj4ktagqx8BVv16EImmqgQRdzXv8Ewzsr/td/371V7YhaJy0cPl1fJBHs4k91
	 rlKNcwKbiGqRQAjLWkW8v3nWtOqdV0n9WrNQtdpzDiLycOc1ye4IRtW25VWtaO3J6Dgxo
	 ArSubU/lfAEBNI2iwlQvwYbJTlosqIQlGbb2YY146OZHIkuD1Hir81LZxP0ALUgD7JatK
	 LvcCIChZp/puaNSV5T8ry4qX0hdTDKc4hy4rHx8z70R7TV1H1K9AXsrj12k8MMPO+pcgr
	 GPW8bSgj3cbCSngRgFUP1EfV3z3iwY/v15obKPHGSyP9LUdx/q2/g9AQupPoZegEs+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797919195;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=JorH5YUGJxWm6GQ2c8K8ubDkXn8HJ30sibXuAmXKWZo=;
	b=k4Y1LE4dZ5K3sI7eQLX1tMQVvCib2kRjfxgf7tYltbDYP3b1+HBEA2vrwL4/JXBR+2ue
	 J3Tibm1zjIoSobWlcamUp7RZ9M7ylp3KpAmatfOyXexiZRRb1dMB/ZwaVpdaLmitU5Y4K
	 4JDsSEB0RlKt4rgv9s8RUMD/+VlJ4TacrNHxAkUnjyx4wtkDAYOWvU3joknUoRM2Jf+7G
	 mnWkE6dlzW/Fvp6+avgdprKTL1s0BuvURXp8kU6T7Rdr/kpfABarIhJ7gmev+OHGn9f4r
	 Au/9CNpMqKT3XxIzmwxNiiQNhslCUYgqzihx15SxOOYFBquOaylnI98pTxwLzMCncnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qivnpURf;
	arc=none smtp.remote-ip=91.218.175.90
Received: from mta0.migadu.com (out-90.mta0.migadu.com [91.218.175.90])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46114606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 05:59:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46114606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qivnpURf
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=3BHdXn9tcPy0ePfB/xtlhQX1mXYskjKWYxJElct7QTc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797919192; v=1; x=1798523992;
 b=qivnpURfzxGYcnuVqtWNzk7splq3q/E0IGCMD914DoWa7W8UwlEvdBBq2SXjLMFIzWeEiwdo
 QLj2UDPi0t7B3Zkgcntu3k5FjuL18wPXn+RV1jXUzVhGK1aYdb9mYJXdnDTsqCSFZERYENx3NTi
 XFSZHUVdefrxaxoDBAdzXkn0=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id adeadb988ba4f998;
	Tue, 22 Dec 2026 05:59:52 +0000
X-Mizu-Trace-ID: adeadb988ba4f998
X-Migadu-Flow: FLOW_OUT
Message-ID: <1004d2c0-6816-4ca7-8543-e99880988b1d@linux.dev>
Date: Tue, 22 Dec 2026 13:59:48 +0800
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
Subject: Re: [PATCH v3 2/2] hung_task: honor the default kernel_sys_info mask
To: Jia Zhu <zhujia.zj@bytedance.com>,
 Andrew Morton <akpm@linux-foundation.org>, Lance Yang <lance.yang@linux.dev>
Cc: Feng Tang <feng.tang@linux.alibaba.com>, Petr Mladek <pmladek@suse.com>,
 Masami Hiramatsu <mhiramat@kernel.org>,
 "Paul E . McKenney" <paulmck@kernel.org>,
 Steven Rostedt <rostedt@goodmis.org>, linux-kernel@vger.kernel.org
References: <20261221113624.55893-1-zhujia.zj@bytedance.com>
 <20261221113624.55893-3-zhujia.zj@bytedance.com>
Content-Language: en-US
From: Leon Hwang <leon.hwang@linux.dev>
In-Reply-To: <20261221113624.55893-3-zhujia.zj@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 21/12/26 19:36, Jia Zhu wrote:
> When hung_task_sys_info is unset, check_hung_uninterruptible_tasks()
> adds SYS_INFO_LOCKS before calling sys_info(). The nonzero mask bypasses
> the sys_info(0) fallback, so kernel_sys_info is ignored on hung task
> reports and before panic().
> 
> Add sys_info_adjust() to keep the default fallback inside sys_info while
> allowing callers to append extra bits or exclude already-handled bits,
> and use it in hung_task.
> 
> Fixes: 03ef32d665e8 ("sys_info: add a default kernel sys_info mask")
> Suggested-by: Lance Yang <lance.yang@linux.dev>
> Signed-off-by: Jia Zhu <zhujia.zj@bytedance.com>
> ---
>  include/linux/sys_info.h |  2 ++
>  kernel/hung_task.c       |  7 +++----
>  lib/sys_info.c           | 20 +++++++++++++++++++-
>  3 files changed, 24 insertions(+), 5 deletions(-)
> 
> diff --git a/include/linux/sys_info.h b/include/linux/sys_info.h
> index a5bc3ea3d44b3..8428b59ceecea 100644
> --- a/include/linux/sys_info.h
> +++ b/include/linux/sys_info.h
> @@ -17,6 +17,8 @@
>  #define SYS_INFO_ALL_BT			0x00000040
>  #define SYS_INFO_BLOCKED_TASKS		0x00000080
>  
> +void sys_info_adjust(unsigned long user_si_mask, unsigned long extra,
> +		     unsigned long exclude);


Looks good to me to add the '_adjust' helper, though I don't see much
difference between it and the '_with' helpers.

For the current callers, at least one of 'extra' and 'exclude' is always
zero.

Acked-by: Leon Hwang <leon.hwang@linux.dev>

Thanks,
Leon

