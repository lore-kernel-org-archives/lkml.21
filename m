Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664618;
	b=z0rXAJytCJGfRBggXx5q4+d4c65hoM4wFFP8b1bmnMRNyx0nkAvNLRzYxMbf1K+1CcyF
	 7x4LS8pg1C7b5ch4DWrpLlk8QUPV8gfHq6Orem+8mMTuo2rfIiPYnXrtcc+I9nwSYCE2I
	 b0eDY4OQ7CHDqpcWwSCxXhpQYHz9Pjoi3sMYzhUESsgbJq/qq/w9j6gdRUlG6He6dnLvl
	 NzffzUN7WuFdwHI+fgHomuHdzGXgv1V4yxsVTVXM8n6GSlvPrKflUd1pedQ4QEOsuLUiL
	 TrJog74X2Dc+E6JcNSHl6p1VdqKIsLR08R07sc+Sij2ZRD+NpU56YoSM2FeemXgrUgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664618;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Stat-Signature:X-Rspamd-Server:
	 X-Rspamd-Queue-Id:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=PXPMhpKICudFz9c6m832FyXeAu+Lju6ruGaQwCcTI5Y=;
	b=ZweBrIT+MIJwPUlR53IUC04UEG2sSqq5pVf/DHdLFBPTt7wIOJe3sK+lefUwZBqzSl4z
	 Pn93so93wDb958DxYrJXnMPNryNJrkNxm4KunJYg3F4L6fYJ9adYP+HOPa+qM16UJr0Xw
	 ZVSQokmhniYUcVPgp6YvC2MpZchvmKqfAXxdGyn5O8BhC5Kqu/U+9IZtdx2d8RkOBPB75
	 f6MonumGmpjI0FGjz9KRgPvDyJGGBhcwIE9UO3nIUCv+1MPQHFfZ+okMNKrfjFgOly+ZK
	 sD4upVg5pY4TQ9u7NmUbqJtvfgszo/5rdjV9XT94f3lIogEzl+P1csT7+4MRba85G5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=iJnAkquX;
	arc=none smtp.remote-ip=216.40.44.15
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B6D2606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 17:30:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B6D2606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=iJnAkquX
Received: from omf06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 39A071C41E9;
	Mon,  7 Dec 2026 17:30:14 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf06.hostedemail.com (Postfix) with ESMTPA id 4792020010;
	Mon,  7 Dec 2026 17:30:11 +0000 (UTC)
Date: Mon, 7 Dec 2026 12:30:09 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Laurent Pinchart
 <laurent.pinchart@ideasonboard.com>, LKML <linux-kernel@vger.kernel.org>,
 sched-ext@lists.linux.dev, Tejun Heo <tj@kernel.org>, David Vernet
 <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, Changwoo Min
 <changwoo@igalia.com>, Peter Zijlstra <peterz@infradead.org>, Ingo Molnar
 <mingo@kernel.org>, Thomas Gleixner <tglx@linutronix.de>, Jonathan Corbet
 <corbet@lwn.net>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Sasha
 Levin <sashal@kernel.org>
Subject: Re: [RANT][PATCH] sched_ext: Fix stale fair load weight after
 renice under SCX
Message-ID: <20261207123009.4973d368@gandalf.local.home>
In-Reply-To: <axZ75jXxF8qStvdo@gremlin>
References: <20261204093507.424049cf@gandalf.local.home>
	<20261206072525.GA1047183@killaraus.ideasonboard.com>
	<20261206184055.541468d0@robin>
	<CAHk-=wjVEgu5eSZh0oiu8VT0hQmxSBth0=6KAYa9+sphcRX+HQ@mail.gmail.com>
	<axZ75jXxF8qStvdo@gremlin>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Stat-Signature: wopfidthgaqo6srmgtpwt3jeaeprnf31
X-Rspamd-Server: rspamout08
X-Rspamd-Queue-Id: 4792020010
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1/JlJsvfO/1wadkKH7FdnnpSKNc4FuOgF0=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=PXPMhpKICudFz9c6m832FyXeAu+Lju6ruGaQwCcTI5Y=; b=iJnAkquXjMpEdnV1zs23aNoqnnJgqcM7J5NmYeX0bHsxJXXrjCDykwK6U8z9sMAx3RQCT5mF1ppVQzxgZPmiNn2pOkHm4TYUzDzg++S1OgGeXGQ6IEHwkckqHkQF39vF8QVFBtyncTcdodBTwtAanlGiXbH/nJYwRaOAdDjUMKM=
X-HE-Tag: 1796664611-486901
X-HE-Meta: U2FsdGVkX1/AO5sdD7R+QBK5Mr++X7fS9mGqo5xojh1NKWas5Xns0Qnv1B24kpdzGvnt715luQ0jPo1McnN/yIRimGKNRNg6vPWIfmHBfWZGkf3RJz+f5Vw2obHyi1qM8kOn6JfgFWRKbVz5cXwid1DTmbdK1s8eHGIVo6kTtw5mlrga+O4v7xGGY53duuD38mVMjkSHhYzfuknihyltmLpB9aPY3mfltQ8qfOzUnNaZwagb50oAbzswO21b0YaB4wTRdDqRHzb/SkDUAS2ctSWWLvdDX+D9T3/djSe2iUYMMLslUPEmahvucgkCc/Wqit90wYOsxcS5fBHC7ufRuvBEXG8vP5Ht

On Mon, 7 Dec 2026 10:17:57 +0000
"Lorenzo Stoakes (ARM)" <ljs@kernel.org> wrote:

> 
> For me:
> 
> 1. Idiot + LLM = appalling results.
> 2. Expert + LLM = force multiplier. Undeniable now.
> 

> 
> The world has changed, undoubtedly.
> 
> However, I think people miss that you absolutely NEED expertise and a
> disagreeable willingness to push back on LLMs to be effective.
> 
> So every human part of this, every bit of your skill as an engineer, is
> needed as much as ever.
> 
> Let's not mourn the death of the software engineer just yet.

I wonder if we should establish a new requirement that you must have so
many non-AI patches submitted before you can use AI to submit ;-)

Sashiko finds a lot of bugs for me, but I still manually make the fixes. I
would love others to do the same.

I'd like to decrease the number of 1s above and increase the number of 2s.
Having people who understand the code and use AI is so much better than
those that do not understand the code. Unfortunately, I think the only way
you really can understand the code is to work with it manually without AI
assistance. It's fine to have AI review your code, but if you are not
making the modifications yourself, you are likely shutting off your brain.

-- Steve
