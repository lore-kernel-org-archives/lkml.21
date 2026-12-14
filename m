Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797257213;
	b=NY/Qqlkn5giepSSQsw/DKP9i+jbf9Gwzllzi2lLuEkol/oONZQ6ZobU350kE9z4JU1sJ
	 BEshs5W9Ff9iXcUUKBQ40ZNiTf4bCuq88s5J8fCu+rZ2bGI6YZ4z1hUN+viK0/71KnVKX
	 BLYhyjbvUdEk67fzgP7kaEJIntKI9sfmQebGACt6appcuubhlTtB5J+UZgVLAZR5xu0FJ
	 /DtyNWd7M8TqNfsHUlP87FcgTOsXzJwlUkvoDzZbH8W5XS+03p5IkrLj4pIv98aw28rX6
	 WzlWwk214NE8YY27H0tk1BaNEQbVBOefQjBWFSTTTiP4pKiQnq4gtpnc1eabn1Ald7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257213;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=N1F3MzmStXtqzBgs6epgMjWju9TgBmI9z1YmNGJLJ/c=;
	b=jnRnsmDQJ5Ply52zrabx0K1jY/B5lFLBgR1rHJdgadMrQxW+q6+90c77ihsT3wNInW7f
	 4v+Ny0aWmg6y5jZSOTM75q5p73gPmZMKqWCAcCwCZt2jvDD1VHOFFB8Ui/GUCkENxKTqG
	 VL1paYIoE0Bp72Tiwt4kMHAH9rgL1w8hhg4Q3g4qsaDuryC9coirrWk91KIOUJFC0VGIP
	 2++NHdAV2vNT+UUNI8nyJV1S0eD4yEZYfZ1Jtm5AaXBdsv2LAWBvHYmHmlM1Ye3ALEk4O
	 DeI2kh/SOA1P6awB9KRvs1AWDWRmHQf5fJo5L6HBjgJqeNTFFRUOcNU4tydq/hzq2Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="LQ4i/KD4";
	arc=none smtp.remote-ip=95.215.58.201
Received: from mta1.migadu.com (out-201.mta1.migadu.com [95.215.58.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72F04606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:06:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72F04606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LQ4i/KD4
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Wfehl4kcv/Hw2WBXufE1pZ/azr9K5IL4kCtBqqixHQg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797257210; v=1; x=1797862010;
 b=LQ4i/KD4ug/9v7lCZdeLc0pGiBACSJLcnRNXwJe2Gx98LYOBFVhX073C33N0cw+Nb+zB02SY
 nYc+UobiHkRT26J9u/40f7uAPNF7OwiPjuv+oQfNh7yLZgUrQjesQkGTM2EmgKTbmx1GCCm2OL6
 sW+A2rqVH+hTyKS/nCuC/oNg=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 23911e6ef050f5d6;
	Mon, 14 Dec 2026 14:06:49 +0000
X-Mizu-Trace-ID: 23911e6ef050f5d6
X-Migadu-Flow: FLOW_OUT
Message-ID: <6ab26a13-c7da-450a-9c5e-ec9a1ce45707@linux.dev>
Date: Mon, 14 Dec 2026 22:06:43 +0800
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
Subject: Re: [PATCH v2 1/2] hung_task: respect warning budget before calling
 sys_info()
To: Jia Zhu <zhujia.zj@bytedance.com>,
 Andrew Morton <akpm@linux-foundation.org>, Lance Yang <lance.yang@linux.dev>
Cc: Feng Tang <feng.tang@linux.alibaba.com>, Petr Mladek <pmladek@suse.com>,
 Masami Hiramatsu <mhiramat@kernel.org>,
 "Paul E . McKenney" <paulmck@kernel.org>,
 Steven Rostedt <rostedt@goodmis.org>, linux-kernel@vger.kernel.org
References: <20261211103100.8425-1-zhujia.zj@bytedance.com>
 <20261211103100.8425-2-zhujia.zj@bytedance.com>
Content-Language: en-US
From: Leon Hwang <leon.hwang@linux.dev>
In-Reply-To: <20261211103100.8425-2-zhujia.zj@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 2026/12/11 18:30, Jia Zhu wrote:
> sys_info() is called outside the "need_warning || hung_task_call_panic"
> check, so hung_task_sys_info (or kernel_sys_info via sys_info(0)) is
> still dumped on every scan after the warning budget is exhausted.
> 
> Move sys_info() into the check so it honors the warning budget.
> 
> Fixes: 8b2b9b4f6f4f ("hung_task: add hung_task_sys_info sysctl to dump sys info on task-hung")
> Signed-off-by: Jia Zhu <zhujia.zj@bytedance.com>
> Reviewed-by: Lance Yang <lance.yang@linux.dev>
> ---

lgtm,

Acked-by: Leon Hwang <leon.hwang@linux.dev>

>  kernel/hung_task.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
> 
> diff --git a/kernel/hung_task.c b/kernel/hung_task.c
> index b8554aedc589b..701abcd0e6e90 100644
> --- a/kernel/hung_task.c
> +++ b/kernel/hung_task.c
> @@ -372,9 +372,10 @@ static void check_hung_uninterruptible_tasks(unsigned long timeout)
>  
>  		if (sysctl_hung_task_all_cpu_backtrace)
>  			si_mask |= SYS_INFO_ALL_BT;
> -	}
>  
> -	sys_info(si_mask);
> +		/* Respect the warning budget unless panicking. */
> +		sys_info(si_mask);
> +	}
>  
>  	if (hung_task_call_panic)
>  		panic("hung_task: blocked tasks");

