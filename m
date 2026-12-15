Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797320861;
	b=pgNROIQNTI6zLslifJb+wcoO03Pi5fHCVvt+ucxObUEuSk36bkcGPROHV9364Arym8Te
	 zyLWeMXi2qlyhb87/bZUJNWrbuiFDv2JNFKJgSDQt5AfRDsDGePEdptCP8OSJULksfwCt
	 BdZoY4exoiID+ya/o/AUUs3Qpwb/kCmDuXsa0KXLvdX2BNmo5zHVM4/ahW22SVqmZsUPo
	 +0bm3IDDpdWC19LYOfEsx0FX/tkaoEELqb84nDGA+0HjMU0nFFYCK2C5q2qM/MdNkbrZj
	 +HyhTcrLzNmu6tq5nbdoqEr2SRAyuN4jRXGT4TiiUwpJN4soQqbkUwsCYygjU0qyE0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797320861;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=ixORA4AJaGVV4Z8r4qtPdLPnriXjJ5+PkY14ZdO5bZs=;
	b=DG8EjkP4Cd2ju5vHGiP0b4PKsUd4tdlH+lAYS/H/yREvNyoGFRyX14Q7ff03Fnv8iqzX
	 Ni8GuVLC+pRvr+x454ub5pWRoWON8ZL7oAjV7II3RsXEPT/eI/h9o3+S9RGgZSCEeWm15
	 O3N3ATWphlzyHIje+bnUGQFlf4V1NNWmlNRR9P2w4MP0WSFY7LeLaQhOpWKU4lCeNy8o4
	 PkxAMvWBiK/+2x+rgs9K/NSCMSDtbNq/sF7ORUzHnr05fDxqokwvGrYQwmcg/P2ZRhQcH
	 U+w77OfAzk9oOY5vWzugczf3/64eJZ5gs0SSTjIuuJO06pb4Z+Q7WEcL3xQyLGISFGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=nfzwoBB3;
	arc=none smtp.remote-ip=115.124.30.118
Received: from out30-118.freemail.mail.aliyun.com (out30-118.freemail.mail.aliyun.com [115.124.30.118])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E7B6606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:47:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E7B6606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=nfzwoBB3
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797320852; h=Date:From:To:Subject:Message-ID:MIME-Version:Content-Type;
	bh=ixORA4AJaGVV4Z8r4qtPdLPnriXjJ5+PkY14ZdO5bZs=;
	b=nfzwoBB3Sso70rT8XNRBt9n7SDRp4c0xyTqzHlMv15KfcABuec7LlXrXo6khmWd4VxyJi5+BJhUZUNCqPKZNtuRCIBInuMjmdeE41Z0RrCjPiJzi9V3s2fpoZbrDM2Q4is3TyC73wfLgN7GYXVzXMua8pGAkMlRCPasMPpCiopo=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R761e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037026112;MF=feng.tang@linux.alibaba.com;NM=1;PH=DS;RN=10;SR=0;TI=SMTPD_---0XHOojPt_1797320850;
Received: from localhost(mailfrom:feng.tang@linux.alibaba.com fp:SMTPD_---0XHOojPt_1797320850 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 15 Dec 2026 15:47:31 +0800
Date: Tue, 15 Dec 2026 15:47:30 +0800
From: Feng Tang <feng.tang@linux.alibaba.com>
To: Jia Zhu <zhujia.zj@bytedance.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Lance Yang <lance.yang@linux.dev>, Petr Mladek <pmladek@suse.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Leon Hwang <leon.hwang@linux.dev>,
	"Paul E . McKenney" <paulmck@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] hung_task: honor the default kernel_sys_info mask
Message-ID: <ayDwksdSokZrW7KZ@U-2FWC9VHC-2323.local>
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
> Suggested-by: Lance Yang <lance.yang@linux.dev>
> Signed-off-by: Jia Zhu <zhujia.zj@bytedance.com>
> ---
[...]

>  void sys_info(unsigned long si_mask)
>  {
> -	__sys_info(si_mask ? : kernel_si_mask);
> +	sys_info_with_extra(si_mask, 0);

Maybe sys_info() could be kept as it is more self-explainable semantics
wise? But it's fine to keep the change :)

It LGTM, thanks!

Reviewed-by: Feng Tang <feng.tang@linux.alibaba.com>
