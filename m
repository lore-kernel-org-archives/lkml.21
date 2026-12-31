Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798727225;
	b=sGYiZmOH4+88PC+xcCu92V4RXy++2QowfERTXVWhAzpKqnzS7HW2WeQJwXzEsOONLkcq
	 IlMYWXoNV+i+mIduCQOLNfchoEvId+jlgIZ2DrktvHIWOx1MFAxh5l9Cjg0JinYs6w709
	 a8B0XgxawUDzlZ3RL9ewEnME2BGjVgDGzbJOGqgvGsHZsfs9iXEZhn7Wq5a2V9/zlPtOw
	 bXfiurM1PzF5rtlmh68KrtkQN0XZf7KvAyjwLZU7P0nlWp3Y02MIFDE5vNv1wdWT0P3We
	 IkTIF2/3B/UtvjbDF4awMpKQNeMtAs11qcXdBLUsQFXBY/I/zvBG/54jMwzXPrZFsDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798727225;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Rspamd-Server:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=XuRDM4miMLVsGaKRyq2P/A0dW5jGI27oaEF2pKDwBsI=;
	b=X/w9d61quoWzDm1bqBX5KZn7ChtTMfKjeeilv2sdetAojayOPY7PRwt+LjdkCl03ed++
	 JaeS2l3uTN1k7GJZfVetRAW9uBlBWma+jpd3DoZ+IyXAjCB8tmiDnWnQmrPDRZD/xCUK/
	 svTl9cpN5aBCmH2s5u54U5vclooIYrNMzplJK9wmBN7mbXd/6gFl5UhaJ5KwhU+bqK89w
	 NaTFqX4J/22voeWj87Jn26RKV+LHsjCxz+HC8O6ifsxbokrZL31MS21OvqzEUwJW2DvLF
	 NHxL/yAIiSlPT0hi/BPSc3eDRAP+2Cdv4KYSw848n6mNVYt9aMadJzDHi1EBbfwS0gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b="lH/sTBWP";
	arc=none smtp.remote-ip=216.40.44.15
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76EB7606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 14:27:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76EB7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=lH/sTBWP
Received: from omf19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 72139802D5;
	Thu, 31 Dec 2026 14:27:01 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf19.hostedemail.com (Postfix) with ESMTPA id E586620025;
	Thu, 31 Dec 2026 14:26:57 +0000 (UTC)
Date: Thu, 31 Dec 2026 09:26:56 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: David Laight <david.laight.linux@gmail.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Andrew Morton
 <akpm@linux-foundation.org>, Chuck Lever <chuck.lever@oracle.com>, Daniel
 Thompson <danielt@kernel.org>, Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>, Jason Wessel <jason.wessel@windriver.com>,
 Jeff Layton <jlayton@kernel.org>, Jiri Slaby <jirislaby@kernel.org>, Joel
 Fernandes <joelagnelf@nvidia.com>, linux-kernel@vger.kernel.org, Mark
 Rutland <mark.rutland@arm.com>, Masami Hiramatsu <mhiramat@kernel.org>,
 "Paul E . McKenney" <paulmck@kernel.org>, Puranjay Mohan
 <puranjay@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, Yury Norov
 <ynorov@nvidia.com>
Subject: Re: [PATCH next 00/11] tracing: Remove trace_printk.h from kernel.h
Message-ID: <20261231092656.1c359e54@gandalf.local.home>
In-Reply-To: <20261231140511.62f38d80@pumpkin>
References: <20261231105725.293069-1-david.laight.linux@gmail.com>
	<azY3vdarOoutNWl-@ashevche-desk.local>
	<20261231130355.7fd497ba@pumpkin>
	<20261231081438.4df26d55@fedora>
	<20261231140511.62f38d80@pumpkin>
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
X-Rspamd-Queue-Id: E586620025
X-Rspamd-Server: rspamout04
X-Stat-Signature: 6brwfwm54ai19f45k7mydcrjoji47w1u
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1+AWWlvQ2S9VzOm8Jf93+WqEqNMClHZmf4=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=XuRDM4miMLVsGaKRyq2P/A0dW5jGI27oaEF2pKDwBsI=; b=lH/sTBWPKy9z02h2FdUwnQD+mRX2X70BRIAdIGsKNV0+fsFguTBAoau0LIM+xPhUdVQDmnVhMAJ0AZI9WoWhCaPGFaslSvCJmnmzIoWAECiuGAfyGDOsU79hGh3Hhn253x7HncyQWnMVeOlVdWfTYFrjkZqfxt10/oTpz71tn78=
X-HE-Tag: 1798727217-396003
X-HE-Meta: U2FsdGVkX1+h+25S4Y0ckbjIXgDY8nqEN1d0IbJ3RMbpQ15OEXH+aeOiG2MZizOX+1646JWjmZLtJ6pvZBhngLOgWeN1EF+ceLQNNMnd77FFDpZgLaUL64G/7X1F+ice1v8g7W1mqr0zdSLOggwO/MT3iFHSEEdFTRJG3EbzHIyIfdXz2UWzOF4JUumC1ciDSgT+Tf2JnOaMmmXi/cj8OzndLfsIxFKYIhLP4aMeFIE5z7+7yVXWVgPVNz6Vu+zBVDxCCwjAtzgK/gw0tm3RnsU3D0fVLf5bNwlO24Mpbbm/8aa7UiEVp1vtIP1a5IyGH721Ut2okAb0G/cfl2feMJ5jPx5TVEyn3MZKaIW3XftjteDSmbiIhQ==

On Thu, 31 Dec 2026 14:05:11 +0000
David Laight <david.laight.linux@gmail.com> wrote:

> > trace_printk.h is no longer in kernel.h
> > 
> >   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=4b9cae768eff5f92c9383738e8bff21fd3cc3eb6
> > 
> > -- Steve  
> 
> Looks like I'd missed that actually getting applied.
> I'd remembered a different (larger) set being proposed.

That commit was also in linux-next since November 26th, as I wanted to make
sure it didn't cause any issues. Some bots did catch a few missed places
that needed updating.

-- Steve
