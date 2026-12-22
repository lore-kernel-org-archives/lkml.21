Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797969922;
	b=oKTnIaqjBv0vsSDskMeH1AjMneZ5nqrgtk2OA6cV3zw05zMJiHSZ6BlAvWmRxmBt0iPM
	 s6bjp6s+a709rRfVj9qyCHIu1Hg10nsPXEvHMOhVsjHr9DpLjVO8ZzmI0UF183+zvNfgQ
	 bHtYAU2C6BOI+fqiqiTlHTvPR5KsYBUjTpNmW3hKANpPSqg4olEv8SMsYgr7nJcKwlPG6
	 jKVez2uy/DWjwc1WZejLw1d3XP57DVmYzZozs2ypk242gmt26OFQRUeskOJyPqGPjsGkt
	 KbYwdFD6o/dTZhVmFjU0BTKiYbV5aRTWFsalkdd9S+I2wzoGRItxoziWYFkFNFye+Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797969922;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=HL8m+JcU0lDEWniRkxA575DNJNfrPmPQmF1I/2r/E6w=;
	b=Ff9AAZvvNmeOj0Dg9hlO4Qmt7IRyLDnVg+LDjnmvAIIj3qYAZRPHWP/o2BxsCLT6Qs0u
	 naoMxb7RYDZU7xNaCzmBgCCdsadkBzfVmX+DyK+NPn2ehgRM9Y5gZtvCHQsR266djgnn8
	 SmIHcyntdIQFvl1aP0ln6F2AL6DIJszNv/USVjJRJTFBW4SCr4QiRM/yXqJARukqAlmRr
	 NoghPIOUqTDDUfmumQl7WsNmNBebDfU49VHpfBdiHhwyt2qZgn2A9eKZDFyfbifNmMLG6
	 /ZdDXB5u/ghcSUo0ZYFflCoG4xS3q6rBbWuyih+yR6uJ4XX+SV10xXJfWoqoKLHWr0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=jo16ldzo;
	arc=none smtp.remote-ip=216.40.44.11
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76706606A337
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 20:05:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76706606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=jo16ldzo
Received: from omf08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id DA1BB1203ED;
	Tue, 22 Dec 2026 20:05:19 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf08.hostedemail.com (Postfix) with ESMTPA id 2007A20025;
	Tue, 22 Dec 2026 20:05:18 +0000 (UTC)
Date: Tue, 22 Dec 2026 15:05:16 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: LKML <linux-kernel@vger.kernel.org>, Masami Hiramatsu
 <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Anubhav Shelat <ashelat@redhat.com>, Youling Tang <youling.tang@linux.dev>
Subject: Re: [GIT PULL] eventfs: Updates for v7.5
Message-ID: <20261222150516.6a018df2@gandalf.local.home>
In-Reply-To: <CAHk-=wg_Rkup234eWg6DQ3k4htRqEDF7oa1+SMVTmTSX+BvUgg@mail.gmail.com>
References: <20261221113810.4cdac8dd@gandalf.local.home>
	<CAHk-=wiFwrt2p4CKfLLN-Z9yEuYBh6E9gwcQjRd_g3mSmuHUyQ@mail.gmail.com>
	<20261222134604.480a3fcd@robin>
	<CAHk-=wg_Rkup234eWg6DQ3k4htRqEDF7oa1+SMVTmTSX+BvUgg@mail.gmail.com>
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
X-Rspamd-Server: rspamout07
X-Rspamd-Queue-Id: 2007A20025
X-Stat-Signature: xc8f3fgp4xfwhfuq49w7r7du93i5p3r3
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1/bSjveLXNcvlQlJdACxbsDcezyPnfgz/E=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=HL8m+JcU0lDEWniRkxA575DNJNfrPmPQmF1I/2r/E6w=; b=jo16ldzoA5gmFlOcFoSOovfTqYnnq13sYadjns5mVRmgB0g3AyY5Fdx1sEc65eQEaDjGLgYAODJ6rbnAHFU03KyytTtu0YCMnnV7Y7R9aQgfomaF3h/jDgcfvUtg9xk32pIQ58LmlDWNcPMok6JrJXsWJOnrxXfEqW9c/mKj0Cs=
X-HE-Tag: 1797969918-385421
X-HE-Meta: U2FsdGVkX1+ZzWUzPdX2kLn5grfzwdDktLowMqIZNU/tvY4HEhZ+0784I40KvX0xAZMFlrWoaeh0RjPt4BULzHBy+kbOzKNf8qr40K8i7dNXS8+y/maVpu6xuxxLEyIynY8qgNVJXNC+pxM/Ghue71JwUviwBe9qUsSWvUZCcRbYxfogTMRNmiGyDeGB9wBCGQX2u2ltJ3jyE36J06cBHUcuewARlNFNpeddDxU8AK3U/GK2nbQILm2RACbydCvC7bZ7G/znD2QkNSJxMcX5zWZHM3RoLMhwOfhFnapCJkQdII75JyqbTQbGi6voNPlEFlwIhV42PcuWwwqxVinffUALf/+smBlcHq2rRvHvEZ4iXjaRR7mibSeRFVrr4H9crR8/nl6ZjdJs3VZ9Kyqqcw==

On Tue, 22 Dec 2026 10:54:06 -0800
Linus Torvalds <torvalds@linux-foundation.org> wrote:

> o I don't know what the solution is, but it might be to make the
> default permissions be 0600 or something like that, and then let
> people say "I *want* to expose this" with a mount-time flag or
> whatever.

Yeah that sounds reasonable. The read-only files eventfs is still
applicable even if it is default 0600 like tracefs. Then admins can give
permissions only to that file system for perf users with a simple mount
command and avoid giving them full tracefs privileges.

> 
> But I'll drop this for now.

OK, I'll work on something for the 7.6 merge window.

-- Steve
