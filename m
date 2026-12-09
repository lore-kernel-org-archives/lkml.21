Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796802987;
	b=K70wihk1Ak6lmz36l9F9Gqc9wrOywq+t8htqVzDNTtkPctq3rpBrI2phtbVvrcAUU8tq
	 SDKRf/4XNZEOMZrbJIjDgnQeGtr63goX1/fMmMmoVNC+yVcdLA/aobieJ1vE5qyCp0PT7
	 pha24djZ73KjC4Lw5VFCgpz46Gs6Ohexj4sDgSPFxCinvIvgK1HeJ0rqc/5Vqo1Gf9nSj
	 +JJK3EPhvBwpFPfLwZIG3aJTGvPmog5vvrMtfJs3HO1vM/bTNnaSAloCsRvKRmDbJH/qB
	 8kruX1X7vnrywOIiBURFMeWEsf/Y4h9ql83SdJP2M1ygv1jaEAaTpKqAH9XArN+EUSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796802987;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=9TPu0d2+QrtfMZ6EW+l0Y90V70VxO8LHBYB4a0eBkdI=;
	b=LJaORPpHNXh3ifd357LYnRnlQEPB0G/Zmcih+lI3YVW5T062AF3pZKG9mUU3zrQALyjO
	 TPbsc1Y7ONJgUWo/JkhLopNKJMhE3rGgCkCORt49zD8OPxkY50BXiKH9Ylml5GWlhMNmX
	 L4RW8Y0maENXC8IQON6/awdV2MnXeX70PbuSPif+gq3BCOBxmLITsxwJHi7v+2+z1oZEn
	 fa/2rfFCcVvDkKbp9dFmpiFc3m397W0IMiAa4sXtXbBn2WgHf0KXqdZj5YjDIX6XT170Z
	 tejMR395hhOrH63P3Mk7LafwS0xjOslSKVsn+VdtNd+trL3Gf3QfpiX17rVXSl9mWtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="zVIJXub/";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=kiRbbkbu;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1342B606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 07:56:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1342B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=zVIJXub/;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=kiRbbkbu
Date: Wed, 9 Dec 2026 08:56:24 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796802985;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=9TPu0d2+QrtfMZ6EW+l0Y90V70VxO8LHBYB4a0eBkdI=;
	b=zVIJXub/DBhpACLMJMrWmTqBTKYbm5E09qsWq5j/qw+xJ1DUO/ujv8cEdeeRXCIv8p5Wlc
	LRnIIALvqJejJS4naBX531btyLBArg6aCj/s1OpPHR+wVPnQpbH9u4aVnM0ND9rScuc5+y
	YvhOYEfHbhTM4NwBRaCVbKOL//lIOSkKSDh0J9N368KzfexulRvsjL5nkjTWHoURw0FJsA
	QtWu70dnVNCItslzNRlOwB9C4FVXNUhfhYY8axq8dV/uwh6uNtucJ5x8vyzO4nru41S0+B
	iSBjxjOvXjoBS6z7Wb2aP1/r0mRfGGQX0lgeEhK3u7ViS9V82YSVC6JbAphxnA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796802985;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=9TPu0d2+QrtfMZ6EW+l0Y90V70VxO8LHBYB4a0eBkdI=;
	b=kiRbbkbuksDqKeVr4PA6oF4hNvfWypaIyOS1AEbJmBv9Ks338yutEEfh8i1KKhHUm3FdCr
	2wJTx99F/Ja4cXBw==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: Yiyang Chen <cyyzero16@gmail.com>
Cc: Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Thomas Gleixner <tglx@kernel.org>, Xin Zhao <jackzxcui1989@163.com>,
	linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] softirq: Limit the BH count warning to RT BH lock
 users
Message-ID: <20261209075624.8aCiWfjl@linutronix.de>
References: <4103eb7e6caea1afad16e5523ded3f2a30c40ee8.1795455101.git.cyyzero16@gmail.com>
 <CAD_b051YJ-sMxNm+mCbD0j8==3ph=WHqwNzS5a3SujA528cnEA@mail.gmail.com>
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
In-Reply-To: <CAD_b051YJ-sMxNm+mCbD0j8==3ph=WHqwNzS5a3SujA528cnEA@mail.gmail.com>

On 2026-12-09 02:03:52 [+0800], Yiyang Chen wrote:
> Hi Sebastian,
> 
> Friendly ping on this v2 patch. Please let me know if anything else is needed :)

Thanks.

> Thanks,
> Yiyang

Sebastian
