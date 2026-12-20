Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.63.92.236
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797795722;
	b=ZbA5wuR+MPoCf26Vq/UsLLf5r8Fu+GfLlgRNvvHXmUbnxEkhYF7S1q2E5Bhtx4AutD4/
	 njDfZb9M1UpP/4e8tbBJ/FuldLj5CxONgv1Yatx6E49+4I0rpkMZ6/kdkQ5EAfnWWM0iu
	 uZFqNPgJNM0I0V3YjDv0o3SwZBPTUQnq6aGsIbheoi8cH0Nx9C7pY+mNoFXH1Fs7tPYqT
	 HB9Hn0d09L7Cd1/FqDlKZPjpqzv0UmYHp0m5AIi5sAc4nvLjJKgysCs1A0nTfBOClrWuT
	 1T+ayUJxneUA09+9+HsMDGpp3EJ3KKBxsTcsKHMTXKBu5C1IDuLcCC0+vz2BKzc4pzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797795722;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=EbVKnYXOw8whAYw/H5+2XcAy7IwuNHOaQM98k3QpYlk=;
	b=PXq0uqFlmmjsJnW4axzAkrZnnwf4pO4iA0Kl/8XxaTSvSfuvUIX6q+FjwsOv9hm3dKHu
	 smhbjv/u9muEYWHT+D4sEHmJUb3pML38RG+96ZZz7KJMP5mTJmBt2GfcW2qLoqoEBeLaZ
	 V6UbryE8DvVxwVGTMLtcHPR25yrGf2yOVBFGZ91ZC8/AK2NEAEORgCo/1i4v+MmwUwVIu
	 SJ+0V1EfXyRloMcZk1zoB02DDniPJMn0KhCWgTbwSNbdRAeQZgGKeCTS/wE7vTXZDBQ8o
	 ijGBl7FFaW7NMqPJPQu6rhCn2jczdqoqvjn7cBCEQFUOuRVQYJvOjHuo685Z15YbGhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=distanz.ch;
	spf=pass smtp.mailfrom=distanz.ch;
	arc=none smtp.remote-ip=178.63.92.236
Received: from sym2.noone.org (sym.noone.org [178.63.92.236])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22612606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 19:42:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22612606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=distanz.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=distanz.ch
Received: by sym2.noone.org (Postfix, from userid 1002)
	id 4jssGR5nsXz2Ftjl; Sun, 20 Dec 2026 20:41:51 +0100 (CET)
Date: Sun, 20 Dec 2026 20:41:51 +0100
From: Tobias Klauser <tklauser@distanz.ch>
To: Simon Schuster <schuster.simon@siemens-energy.com>
Cc: Dinh Nguyen <dinguyen@kernel.org>, Ley Foon Tan <lftan@altera.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next] nios2: fix stack bounds check in __get_wchan()
Message-ID: <20261220194150.3vquvdagng4i6szm@distanz.ch>
References: <20261217110542.17406-1-tklauser@distanz.ch>
 <20261218145143.jb5lb3mz7ow3mx4x@dev-vm-schuster>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218145143.jb5lb3mz7ow3mx4x@dev-vm-schuster>
User-Agent: NeoMutt/20170113 (1.7.2)

Hi Simon

On 2026-12-18 at 15:51:43 +0100, Simon Schuster <schuster.simon@siemens-energy.com> wrote:
> thank you for the patch, nice to see some further activity on nios2!

Thanks, nice to see that nios2 is still maintained :) Hopefully I'll be
able to contribute a bit more again going forward.

> The patch looks good to me and makes perfect sense for now (as we
> currently depend on CONFIG_THREAD_INFO_IN_TASK=n), so your analysis of
> the split stack layout seems sound.
> 
> However, I was wondering a bit: did it work reliably for you?
> The way stack-unwinding is implemented indicates that it expects a fixed
> stack layout including framepointers; and indeed, some cursory testing
> indicates that its not reliable:
> 
> # sleep 1000 &
> # PID=$!
> # cat /proc/$PID/wchan
> 0
> 
> So I guess, we require FRAME_POINTERS for this to work (and indeed it
> works if I add them, i.e. I get the expected hrtimer_nanosleep as
> output)? I see no real problem in doing so, but maybe we should make
> this explicit?

Yeah, your're right. I had ARCH_WANT_FRAME_POINTERS at some point in my
local testing but I must have accidentially dropped it. So yes, the
patch only works reliably with frame pointers enabled. Happy to send an
updated patch or feel free to amend as you see fit before applying. Let
me know what you prefer.

Thanks and best regards
Tobias
