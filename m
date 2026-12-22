Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797907064;
	b=NoDQ6ona7qcR3GpCzqWJOOlohocc0+HZHwxubJGQdgfY4BZuVjHVUXdGuZLb+aws7hqV
	 sdBEYJB+eMbtA9xtoj2lfD+wpqE2kqPRVupv+aGahClwl263c/dfPSwV2w98PyAlWtcfZ
	 8Q30h2O6FjHc8dPK7JlwjDQoJXS9FHgelzUk0wFTwOppV1+Ak6N5AMkip71FmyM88Nx/0
	 xq0CYbEQzqpSrTxW0Gi7qpyok6hUSOoc55MNQlYqSNvegQO2pPKip7DJjnMciaSlvoUOg
	 2uv0Sj/mAs4gfeBReeeBsa0Ko7cLsthanorAHg26RCCJJT7/Nl/9CYQr3NyfeA2f+GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797907064;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=ZcneECIgibrSbwqXedpaz34IJomt+vAeHLGvDypUG+w=;
	b=cKtiUu5KJulVin5zpIBxMw0QKtTu3JP9HkXARP8cOuT7/pA2d/OG+vRfjMFUI5vrvTh7
	 GyQ0jAx09q/Ny8BNyK/oJgQKYDoSxx9H9NATl2FhJ33yYlNvK8iM9b6OoxwlfJ1TaUger
	 FDc5O0C5u/DONNr+ROR2EmRUeDhz1EWZMXvaybZi7+IQs1oGmdlGHzNAit9aJwvdqQw5m
	 Rv4p4x5IxnWmf3g3h93uwhSKzcgFeCBXADG5U28I3hQaNSq0NjTUB3S5rFcBfzbjmjtaS
	 ewjw3Fev3okh2bDAaClmCUP3FP5Cbdej8wfP6B9412JnN0iikKB3X2Wi2JltEHHdLFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=woEomMx9;
	arc=none smtp.remote-ip=115.124.30.97
Received: from out30-97.freemail.mail.aliyun.com (out30-97.freemail.mail.aliyun.com [115.124.30.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6C02606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:37:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6C02606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=woEomMx9
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797907054; h=Date:From:To:Subject:Message-ID:MIME-Version:Content-Type;
	bh=ZcneECIgibrSbwqXedpaz34IJomt+vAeHLGvDypUG+w=;
	b=woEomMx929/GArOvUBUk5HqAja/1bGWOWsMOQ1A2qzOggwG5R+mbYfAOOWcg9Ns1IrsJbwwW7r9Xc1rJdg2tzYxz11pwZ5VBo64tdd8Y14D0JAs4DOlWsSzmCjgc2XAxKI/PY9fiasHq9oU0hF0C0hkWhTlMbpCHZdouSn+ChfM=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R171e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033068066194;MF=feng.tang@linux.alibaba.com;NM=1;PH=DS;RN=10;SR=0;TI=SMTPD_---0XI0ijyT_1797907052;
Received: from localhost(mailfrom:feng.tang@linux.alibaba.com fp:SMTPD_---0XI0ijyT_1797907052 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 22 Dec 2026 10:37:33 +0800
Date: Tue, 22 Dec 2026 10:37:30 +0800
From: Feng Tang <feng.tang@linux.alibaba.com>
To: Jia Zhu <zhujia.zj@bytedance.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Lance Yang <lance.yang@linux.dev>, Petr Mladek <pmladek@suse.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Leon Hwang <leon.hwang@linux.dev>,
	"Paul E . McKenney" <paulmck@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] hung_task: honor the default kernel_sys_info mask
Message-ID: <aynialwM2hCaRv9V@U-2FWC9VHC-2323.local>
References: <20261221113624.55893-1-zhujia.zj@bytedance.com>
 <20261221113624.55893-3-zhujia.zj@bytedance.com>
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
In-Reply-To: <20261221113624.55893-3-zhujia.zj@bytedance.com>

On Mon, Dec 21, 2026 at 07:36:24PM +0800, Jia Zhu wrote:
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

LGTM, thanks!

Reviewed-by: Feng Tang <feng.tang@linux.alibaba.com>

