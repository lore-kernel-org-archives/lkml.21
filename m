Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797037686;
	b=LnVK/X7gw7kWsdjqCdNjXc6JFS25hqyXBgX/AZ0RktKQbuA4/emXm2Gij2pEAb02fkz9
	 e4uNu+65QspQylyP4SAs4T3PbSPLaSr3KrdknY63JpanNm7y7U3CCHlWIQrX3pKEvbXKi
	 rOYhXxTgwpLqOFutOo/YOfHV4ee2P7pC7R6BRlM7cos14YQvEK2R6hD12F4PUPTxjzfnp
	 s7YVvajIhjkj8L1UQmhTwkba7G9Y7yOFkbZxNFIfhnBR0jCR1l61KwHWMz5pKQgxw3aRu
	 2oCVfKddLUXvLug9FMDQTEz6V5fvPufPYCT5G/pde65Qar1dU3Gcn6dMe5A1F7wbLlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797037686;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=VsgOGA2iquN3XjrUW33VswL/WiAKb/q6l+aQKNBGYQU=;
	b=TSokV7Sn/jR3TCGPlQGZk7W9/z/xmbk6Jl3DbFDAxh4cmB4bj296g36jDe9aBGFqCPMN
	 zRziAlLyUU3NzWWdphMFpAPXqXKeOgzmB0QQIcjTCy3YlGBZ19V0xhsXp+0e1Iqn2h2db
	 NjgbPy1UZ7TDtI7GyYC5p0AL6e8yWHWUJZJKEuBiONDBLvZakP/pPZowHxgJnTaPd2NI0
	 ygZXNLZaDeU8M9ZaVIMUMLTTg0hQxAPoZyh1S4duHY0vGCmBRKbtBLYK8I1wSmJ+BbCHa
	 6snT/DtxhDPn8PZfX5XreTTSDqXxjjxRqZh90rQu2DNEsRgs08GRs5KwxcKm16FRxPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=CY2D8i+r;
	arc=none smtp.remote-ip=115.124.30.132
Received: from out30-132.freemail.mail.aliyun.com (out30-132.freemail.mail.aliyun.com [115.124.30.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEDCC606A681
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 01:08:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEDCC606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=CY2D8i+r
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797037682; h=Date:From:To:Subject:Message-ID:MIME-Version:Content-Type;
	bh=VsgOGA2iquN3XjrUW33VswL/WiAKb/q6l+aQKNBGYQU=;
	b=CY2D8i+rni7yvACPjwzwlwJJ8wxRasCuTduQ7yigc4mPi5NOKZAgU7e9+Fe3KddslPfj2zKXr11x1uNf7ysRdYUMqyaGEd2y9rppXXIz/jWjH8yNghWuH+WLW4DOi2cSFlGQ5P8TtoWeoVdGet+IDvifb6Wc2r4UncRRVXfchxc=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R191e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=feng.tang@linux.alibaba.com;NM=1;PH=DS;RN=10;SR=0;TI=SMTPD_---0XH-pbPS_1797037681;
Received: from localhost(mailfrom:feng.tang@linux.alibaba.com fp:SMTPD_---0XH-pbPS_1797037681 cluster:ay36)
          by smtp.aliyun-inc.com;
          Sat, 12 Dec 2026 09:08:01 +0800
Date: Sat, 12 Dec 2026 09:08:00 +0800
From: Feng Tang <feng.tang@linux.alibaba.com>
To: Jia Zhu <zhujia.zj@bytedance.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Lance Yang <lance.yang@linux.dev>, Petr Mladek <pmladek@suse.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Leon Hwang <leon.hwang@linux.dev>,
	"Paul E . McKenney" <paulmck@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/2] hung_task: respect warning budget before calling
 sys_info()
Message-ID: <axyecApVOVYwoe0u@U-2FWC9VHC-2323.local>
References: <20261211103100.8425-1-zhujia.zj@bytedance.com>
 <20261211103100.8425-2-zhujia.zj@bytedance.com>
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
In-Reply-To: <20261211103100.8425-2-zhujia.zj@bytedance.com>

On Fri, Dec 11, 2026 at 06:30:59PM +0800, Jia Zhu wrote:
> sys_info() is called outside the "need_warning || hung_task_call_panic"
> check, so hung_task_sys_info (or kernel_sys_info via sys_info(0)) is
> still dumped on every scan after the warning budget is exhausted.
> 
> Move sys_info() into the check so it honors the warning budget.
> 
> Fixes: 8b2b9b4f6f4f ("hung_task: add hung_task_sys_info sysctl to dump sys info on task-hung")
> Signed-off-by: Jia Zhu <zhujia.zj@bytedance.com>
> Reviewed-by: Lance Yang <lance.yang@linux.dev>

Thanks for the fix!

Reviewed-by: Feng Tang <feng.tang@linux.alibaba.com>
