Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984557;
	b=0016/4ZwoEDfJQQKMv+WMWp1kD9p/llDIS1XvHb0OFt4hFf/iz4QDl0MMym6kmnIEHnO
	 JQfOPmdXP8NZtCVbJLkXYcNL1DUsKLSREpuBwUveyRsKf7kMNHImcmekN7kty8CglDWf4
	 XMjftwKATZ61dgL9emUgfJonKvZzc0vG2f5rNxYHBjES9GUNsGEn9irRdzuopR1la6j0Y
	 YkIjRgj9vEP95cppEP7Yn9cWLQWjRXQEjikr3kATPx1GLw4wZxG8j4jXBKqIZTNCoNcDX
	 1xJ5A7jSZQ0XqDHFKFEjolwTwGfWXcaZgRRWvSCMJQrKfKgBhqpvVkTTcLo8Agstayg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984557;
	h=DMARC-Filter:DKIM-Signature:X-Lms-Return-Path:Subject:In-Reply-To:
	 X-Original-From:Date:Content-Type:Content-Transfer-Encoding:Cc:From:
	 X-Mailer:References:To:Message-Id:Mime-Version;
	bh=ln3BEUcoWFu91BI79Plbp/PPYX+43+eifygARTLjVsc=;
	b=i1K/cWZP0OtyVINsUrkz44ZM6gCuQkf7fgscH/fuwzK+qJ73Odk+9F5ZYMDhEYNZ2jnx
	 oQi33/VyokXOEDTn4UJswieNmgcIIG7rePBq145ffggkllk7ydpt5PrkNAI02xR7YLG00
	 DS8SITVGQC9y8yiuPESeOp/euJ2q2g9fTiv5l+sRAW6zZwMmbZO/+k7nS7sCW3DS188wl
	 fT4sDVdUr9rZPqIw8bHrr5JoWNUs7sODL0SrIMKz7zYKUrXmKaFMXZTs3gDd611hYLQaF
	 y7hKpnOSY9II3S9m7oyaLXzG2aUE49XQxiA77kMmZksM3cR88vhoKoKUhkNEtCpip5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=lAK5KyEh;
	arc=none smtp.remote-ip=209.127.230.113
Received: from va-1-113.ptr.blmpb.com (va-1-113.ptr.blmpb.com [209.127.230.113])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31B17606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:22:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31B17606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=lAK5KyEh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796984551; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=ln3BEUcoWFu91BI79Plbp/PPYX+43+eifygARTLjVsc=;
 b=lAK5KyEhLwG9AG6jCcip6lJcwhcZgCxZoJ/8jKz7bJjEQuO/7DLRtcshTjCF84NWsPWxYl
 pld+4+tObYPZt7oIsMl2iZZSbIyNk8zQXtreTmrcB7fBdSZpnYu2yAIzVHwm+WjqC9jpSQ
 yT/AIEks/hPF5A/ZmkRl+HQNzf1KtfMu8UvprP/vJHazDA3FR8EzV+N4zEcuh809254fmq
 nsHlgW6rSmTib87ZMuI7rQ65EXjfNzwhPkIMWZScJFMOdyFPhwel2Gt+YuSFJUC9QyqvUG
 4OBHLXP7Ols/Ds2C2TDT89nrgGyYXrBU7CATUdu9PpdVLv5andEUiRxBxUZ6tQ==
X-Lms-Return-Path: <lba+26b1bcee5+aca8c9+vger.kernel.org+zhujia.zj@bytedance.com>
Subject: Re: [PATCH 2/2] hung_task: honor the default kernel_sys_info mask
In-Reply-To: <20261211100238.87777-1-lance.yang@linux.dev>
X-Original-From: Jia Zhu <zhujia.zj@bytedance.com>
Date: Fri, 11 Dec 2026 18:22:25 +0800
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Cc: "Andrew Morton" <akpm@linux-foundation.org>, 
	"Feng Tang" <feng.tang@linux.alibaba.com>, 
	"Petr Mladek" <pmladek@suse.com>, 
	"Masami Hiramatsu" <mhiramat@kernel.org>, 
	"Leon Hwang" <leon.hwang@linux.dev>, <linux-kernel@vger.kernel.org>, 
	"Jia Zhu" <zhujia.zj@bytedance.com>
From: "Jia Zhu" <zhujia.zj@bytedance.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
References: <20261211100238.87777-1-lance.yang@linux.dev>
To: "Lance Yang" <lance.yang@linux.dev>
Message-Id: <20261211102225.96577-1-zhujia.zj@bytedance.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0

On Fri, Dec 11, 2026 at 06:02:38PM +0800, Lance Yang wrote:
> I'd prefer to keep the default mask handling in sys_info and let callers
> pass in the extra bits :D as shown in the diff below. wdyt?
>
> Also, could you add Paul and Steven to Cc?
>
>     Paul E. McKenney <paulmck@kernel.org>
>     Steven Rostedt <rostedt@goodmis.org>
>
> They were on the original patch.

Sure, I'll switch to sys_info_with_extra() and add Paul and Steven to
Cc in v2.

Thanks for the review!
