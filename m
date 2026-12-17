Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.37.160.117
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797492465;
	b=g6Tbpg2tRHKVbeCI2/HJsSrD+B6XJeX0DtPcvFMNhT5370htDDuRVBz8iVLehTGpy6CZ
	 +TsneITT7jOlqAY11ZFGAUA2nBxdb6hV1x5hx6xo6QIdSKKrZYMc7GxeWO7cEJDi5D1yZ
	 9NZIdQNUK+YKZ5z0cMKaTE6K9v8owORjber8dgTPgf1k1zMqWeVjs0Rpw/ZBDmaSmBK6o
	 xEme3EQB+SsMQsOhtGq2FcsgrXMh2zOFM8W+ka7bZqluyjJlj6tmornHwkgZ30PTOyvj1
	 4fvIPxQE5ObCHFj7IqqxTNW9TCJ17Fd6wYARo9fj1rrxLDw7QKASWz3rpM0/SUk+GJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492465;
	h=DMARC-Filter:DKIM-Signature:Received:Date:Message-ID:To:Subject:
	 References:Cc:From:In-Reply-To:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Sender;
	bh=7E34k5JxbPhCH117NMf9HxGWhpu7HX8dVIp9y924ZmU=;
	b=O4AcqucyhFEMpqsaSQeJJXTSPSWyDxmdMEuI+h1vpASVVEa+Gv7hMxEb4mfsree2x1J7
	 DDQVE33spTlxrLMf8ZBJ0h7+UMU53P2lioaJyD2qjDUSnNogwkryG6rVZvtGPyF2hgHJw
	 z32dTmNiEg29+OjPshGffBjwtCMQmW6NRH+6cSTE6oq/1z2mFGu7OrILP//0NS/Ozf81A
	 GuJ/e+lGV6sZxRMJHQbc1GOZNocRQnnJugzB2VKeizTSLSNolLZvLpKzQisPFGYc12Wzb
	 5BoUWwGnjaV/lz2RXeLIpC1mSGCHneYGZ3JyjhXdbtrg2yCV7+PyGeCG0c8juhD5E+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codethink.co.uk;
	spf=pass smtp.mailfrom=codethink.co.uk;
	dkim=pass header.d=codethink.co.uk header.i=@codethink.co.uk header.a=rsa-sha256 header.s=imap6-20260915 header.b=WK0SE8ax;
	arc=none smtp.remote-ip=46.37.160.117
Received: from imap6.mcr3.codethink.co.uk (imap6.mcr3.codethink.co.uk [46.37.160.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8F82606A31D;
	Thu, 17 Dec 2026 07:27:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8F82606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=codethink.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codethink.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=codethink.co.uk header.i=@codethink.co.uk header.a=rsa-sha256 header.s=imap6-20260915 header.b=WK0SE8ax
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=codethink.co.uk; s=imap6-20260915; h=Sender:Content-Transfer-Encoding:
	MIME-Version:In-Reply-To:From:Cc:References:Subject:To:Message-ID:Date:
	Reply-To; bh=7E34k5JxbPhCH117NMf9HxGWhpu7HX8dVIp9y924ZmU=; b=WK0SE8axdF+9zo3K
	mCzmzsTPNoiajseXoV7owXXD+i/ph+Cqz+aUfCH0xXrZziBwCugot8vGXmv7+xb9fEBvk4g+mem1/
	n5QrqbQVUf8F1svLrMGaH7rRdXKJMzMwYRe0pLOsmUlA2xRGmgIwNIZjmdKfSCZ0EY1XR9/v4P3lN
	+Z2xxegXm09Hd2I2xHCZJRLbPZo9k7DDOAOhH2ehaW42Uj0w9iyjF5JwFc/82XeX8YjybAjanlOFT
	gBBDACBsofAVcqiDTgTIoywqdL5GHQ7OG6G4I1KOPQo0cIrQfrAY7hQMF40ilvRSbSduWC9jb6ss3
	PfGADjcu5BmY62aF5Q==;
Received: from host-82-48-39-119.retail.telecomitalia.it ([82.48.39.119] helo=localhost)
	by imap6.mcr3.codethink.co.uk with esmtpsa  (Exim 4.94.2 #2 (Debian))
	id 1xe5ti-0069tM-FG; Thu, 17 Dec 2026 07:27:30 +0000
Date: Thu, 17 Dec 2026 08:27:29 +0100
Message-ID: <e8ed9671e9f8992a7233c6d8d68203a2@codethink.co.uk>
To: Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, Yuri Andriaccio <yurand2000@gmail.com>
Subject: Re: [PATCH] docs: sched: Update deadline and rt-group with new default bandwidth
References: <20261216-docs-fair-servers-v1-1-5f4a312ebb9f@codethink.co.uk>
Cc: Juri Lelli <juri.lelli@redhat.com>, linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, "Sebastian Andrzej Siewior" <bigeasy@linutronix.de>
From: Matteo Martelli <matteo.martelli@codethink.co.uk>
In-Reply-To: <20261216-docs-fair-servers-v1-1-5f4a312ebb9f@codethink.co.uk>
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
Content-Transfer-Encoding: 8bit
Sender: matteo.martelli@codethink.co.uk


Hi all,

On Wed, 16 Dec 2026 19:13:41 +0100, Matteo Martelli <matteo.martelli@codethink.co.uk> wrote:
> Adapt deadline scheduling and real-time group scheduling documentation
> to changes introduced by commit c2e390197ad1 ("sched/rt: Update default
> bandwidth for real-time tasks to ONE") [1].
> Also mention the role of fair_servers and their default configuration.
> 
> Link: https://lore.kernel.org/all/20260430213835.62217-22-yurand2000@gmail.com/ [1]
> Signed-off-by: Matteo Martelli <matteo.martelli@codethink.co.uk>
> ---
> I've found out while submitting this patch that some of this is already
> covered in the HCBS series, under a patch from Yuri that reworks all the
> related docs [2]. However this patch can already be useful to clarify
> the current behaviour and default values while the HCBS work is reviewed
> and completed. Yuri, I can pick up some of the text from your patch if
> needed, or feel free to resubmit your patch by covering only what's
> currently in mainline.
> 
> [2]: https://lore.kernel.org/all/20261109163616.195264-27-yurand2000@gmail.com/
> ---

Apologies, I've just found out another recent patch set from Sebastian [3] that
already addresses this in a much more clear way. Please ignore this patch in
favour of Sebastian's patch set.

[3]: https://lore.kernel.org/all/20261214-sched_dl-v7-0-7f8335bb9521@linutronix.de/

Best regards,
Matteo Martelli
