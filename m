Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797555579;
	b=ieyafBivh0kjJ/7heWzOCQg3EAshi5kweJ5gfsLpPmSeVuRKfNEhbfW7o5LG8ueO77E5
	 r31Cv/bbMhLSIWHBvuAlgryU0OAYV1nEYHiIsgK0bS5ftu2dcO4e6qiPkq/voPULMBJ6i
	 C7sl01VPhg+H/a+DsDJ5A+pcm+ddsBPlG4W5JfHo4MZu0XHNHa3t96a3E5vQCmIt0w/7a
	 4jhdVQvtybdb3k62f842P3SHZSHhkRBfwVkr2wDsvioeKs9V7BVIZlXCSy6CzoBBW15/Z
	 XzTgM/kdTbfEkEWS/3DM4QT/jHejzjxzArtC3m0zB4pbF25ZxVlzNEhbGMk6esHJQUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797555579;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=EN60aI9w905ivZbmMyY8/rGEA2PciSKJTRpzDADAJUs=;
	b=Ej9w2hwEPaIwql+RNg0uCmuOr10e+CQNIHUcQk6yI9/7U4eqlRlCS320CHGvl+gfvQTT
	 OjFui/0Ms9XTDBDWt76jF0CrhVkcfEjfO+sPr/28J6BRHuVvlTjIS331Mkmr+CrAs3oH4
	 uRbyHhcjFjyfK5f24f+d1ElJjETAtdi7s4xW16/amCc0byrX3F6uFkJO8IUIMUC1vkkhs
	 3kabqGTXJSTTS+UokTF/lWy2EjLVy+UkVLCT5FGUTXBdkDcL6+LHDC7xirjyzvzC0JtEG
	 IwsWGIGb6aI3H/WmppWkvlqJgAF7QUWYRu8vh4cU7E2THjuQodh2cl/ik2VY9mQCmbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=eqgkLe0j;
	arc=none smtp.remote-ip=115.124.30.113
Received: from out30-113.freemail.mail.aliyun.com (out30-113.freemail.mail.aliyun.com [115.124.30.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9165606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 00:59:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9165606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=eqgkLe0j
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797555569; h=Date:From:To:Subject:Message-ID:MIME-Version:Content-Type;
	bh=EN60aI9w905ivZbmMyY8/rGEA2PciSKJTRpzDADAJUs=;
	b=eqgkLe0jSLah0hXnPns3gb1UmPxCRTYWH1crtTWdbDe2jb0xhnbdMyvrxdE8Omvhh+BSZXfwvPR4Z16KZZHX3xOhoDxCYaLVoCNs3tikEkQHtUQgBcZuKoereLFaegL0QkJ75S9H3csJF+6OL6hDUKUR8ZBcpmApYPxNv0AFanc=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R611e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033071064103;MF=feng.tang@linux.alibaba.com;NM=1;PH=DS;RN=10;SR=0;TI=SMTPD_---0XHchmPY_1797555568;
Received: from localhost(mailfrom:feng.tang@linux.alibaba.com fp:SMTPD_---0XHchmPY_1797555568 cluster:ay36)
          by smtp.aliyun-inc.com;
          Fri, 18 Dec 2026 08:59:28 +0800
Date: Fri, 18 Dec 2026 08:59:27 +0800
From: Feng Tang <feng.tang@linux.alibaba.com>
To: Lance Yang <lance.yang@linux.dev>
Cc: leon.hwang@linux.dev, akpm@linux-foundation.org, pmladek@suse.com,
	zhujia.zj@bytedance.com, mhiramat@kernel.org, paulmck@kernel.org,
	rostedt@goodmis.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] hung_task: honor the default kernel_sys_info mask
Message-ID: <aySFbxj-5ECyBsZI@U-2FWC9VHC-2323.local>
References: <6d0d73fe-c201-4d8b-94a3-8b57b1372385@linux.dev>
 <20261217032133.37751-1-lance.yang@linux.dev>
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
In-Reply-To: <20261217032133.37751-1-lance.yang@linux.dev>

On Thu, Dec 17, 2026 at 11:21:33AM +0800, Lance Yang wrote:
> 
> How about a single sys_info_adjust(mask, extra, exclude) helper?
> 
> void sys_info_adjust(unsigned long mask, unsigned long extra,
> 		     unsigned long exclude)
> {
> 	mask = mask ?: READ_ONCE(kernel_si_mask);
> 	__sys_info((mask | extra) & ~exclude);
> }

This looks great to me, thanks

The funciton needs detailed description about the semantics, and
maybe the parameter 'mask' could be 'user_si_mask' to emphasize
that its a user-input value? 

- Feng

> 
> void sys_info(unsigned long mask)
> {
> 	sys_info_adjust(mask, 0, 0);
> }
> 
> That way hung_task could use sys_info_adjust(mask, extra, 0) and watchdog
> could use sys_info_adjust(mask, 0, exclude).
> 
> We could keep the existing semantics of sys_info() and leave __sys_info()
> static as well. wdyt?
> 
> Cheers, Lance
