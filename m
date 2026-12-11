Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.76
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796983601;
	b=FUEzlkMnYPJcMBvI3X0t0DF4ZljScOywcJH1dVyFgNKSBu5NSxl5TIQh9AUS4eZUG9Eo
	 7+T76yxrBuyz5U+qCUclgQJgwuVYJ4HoEJK1ppPZdJ025ymUiNK0j0x6iJqq9No6JDMFs
	 6At1vOhFI++Endg/kD03+KqIw+m+YfwL3kchOwx4q2aICozugmuuoylJWkO+bU3b4MbaJ
	 qKfwb5aXl9wdF3eTe0lIkx3MZs7f+2kMxBmWwdV8MvRxGDoBCH4VJncNFkhP4hVs+SSrB
	 uqK4EUh9FhltVfSKBg6t3nnRNSbWUHNyoUzloQYdnSjCZP82u419rKUG7T3a+b3ignw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796983601;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=FbE6Z2l1jKYFAC8tBDlxnPM+S49oLz8afnkhSV365Dk=;
	b=CIEn0NCbkcEDj5peHBmTA8FwcGhKJGrp+HJLeHmy+q9ychRG4MzQy2FTNcxnJzAcppHw
	 hyfNZT3b6fAcvXQdE9hXCZNaW3Fl2LmnJz7uknby+b7B8z7J75dGV4NTiIW7afkIoFhK7
	 k8c8gIGr3cB5oJ1dbVV7jeZ2Hw3V+hIOUfXGHRK6l1c0szLkiQVgIbZVez0ZDZOQHPnlS
	 NPZb6i3mUgsjDdXKl/IeN+oPkIVEWTAvejp9ZumaW2+HNhSEYPIhDUIcr1oo1EIGbzVwM
	 RFzC1xwUY6+icickg6Jo4um4mtyH7vQdyzFXJPtRF/9CCLTTi7tj3amW8PfE12f6GNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LqJ5QTzR;
	arc=none smtp.remote-ip=91.218.175.76
Received: from mta0.migadu.com (out-76.mta0.migadu.com [91.218.175.76])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76677606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:06:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76677606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LqJ5QTzR
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=t3dWJRr7zqZG0hjt7A6aboHntRJw3OA4WNNpxTRsHHw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796983598; v=1; x=1797588398;
 b=LqJ5QTzRxm/GMFN4hBGLSgruynE19imXHrfDy0TXYahpbe0Blc7QvIgQPClnO/WrKqwWQMRz
 EQG9Lc/dqJS8fs0JXU+iubKmBy58tn22KB7bcSzFi7Y1dvLkAG+EMcqSs+n2saw+lWu//uSGm6d
 XoWJgwf5Yh0yIHxOL2Qy1Vjs=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 74694af5ea183d86;
	Fri, 11 Dec 2026 10:06:38 +0000
X-Mizu-Trace-ID: 74694af5ea183d86
X-Migadu-Flow: FLOW_OUT
From: Lance Yang <lance.yang@linux.dev>
To: zhujia.zj@bytedance.com
Cc: akpm@linux-foundation.org,
	lance.yang@linux.dev,
	feng.tang@linux.alibaba.com,
	pmladek@suse.com,
	mhiramat@kernel.org,
	leon.hwang@linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] hung_task: respect warning budget before calling sys_info()
Date: Fri, 11 Dec 2026 18:06:29 +0800
Message-ID: <20261211100629.89203-1-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261211091341.34346-2-zhujia.zj@bytedance.com>
References: <20261211091341.34346-2-zhujia.zj@bytedance.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


On Fri, Dec 11, 2026 at 05:13:40PM +0800, Jia Zhu wrote:
>sys_info() is called outside the "need_warning || hung_task_call_panic"
>check, so hung_task_sys_info (or kernel_sys_info via sys_info(0)) is
>still dumped on every scan after the warning budget is exhausted.

Heh, we really should have caught this one earlier ...

Given the lack of reports, I guess neither of these sys_info knobs sees
much use :)

>Move sys_info() into the check so it honors the warning budget.
>
>Fixes: 8b2b9b4f6f4f ("hung_task: add hung_task_sys_info sysctl to dump sys info on task-hung")
>Signed-off-by: Jia Zhu <zhujia.zj@bytedance.com>
>---
> kernel/hung_task.c | 5 +++--
> 1 file changed, 3 insertions(+), 2 deletions(-)
>
>diff --git a/kernel/hung_task.c b/kernel/hung_task.c
>index b8554aedc589b..701abcd0e6e90 100644
>--- a/kernel/hung_task.c
>+++ b/kernel/hung_task.c
>@@ -372,9 +372,10 @@ static void check_hung_uninterruptible_tasks(unsigned long timeout)
> 
> 		if (sysctl_hung_task_all_cpu_backtrace)
> 			si_mask |= SYS_INFO_ALL_BT;
>-	}
> 
>-	sys_info(si_mask);
>+		/* Respect the warning budget unless panicking. */
>+		sys_info(si_mask);

LGTM.

Reviewed-by: Lance Yang <lance.yang@linux.dev>

>+	}
> 
> 	if (hung_task_call_panic)
> 		panic("hung_task: blocked tasks");
>-- 
>2.39.5 (Apple Git-154)
>
