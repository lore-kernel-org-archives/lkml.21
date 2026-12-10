Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.50.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891597;
	b=lGSbzklP0QAViOcZAnfvcnExVRThlbBS1wnrx/7V+WZrylkHLzY+P6NnJ7OsPCwCrHt7
	 c1PI7lN2fLI+BMSL6DvUEPWzyNt1Fo8F+q/4wDo4zY5JoxW/EWX9aDI5vwyyZxN4xR+ID
	 j00dqo/G/0Qynm0UxjJCLp92tvrU/mQ/7jrYbhTZFEdKQtw7+OxEWrK1NZdYe7ODFhot9
	 GGVRfXiH6S4YPZGX3jSyWGzYl7MRrjsZZvFS0kLWRSy19GLvrmwKeQzlpoO09E7Ncdi5E
	 Rn1opctG5m0ZjqPnm9BRbngRoWGR+k9CKzbmZ2GgJVW8kZ2dIpqP1wABrTt2S0Xatng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891597;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=6V1OLGOb6Ufz+VZv2XqWlSnL8w+QTEy1yWyT4Vqw3aE=;
	b=ASdfygKvqauiNFcrAtRAJvR3tEMdfYwFXYT3aZXIb+jXfAsOVVqnpmeHQRFZceEONiqI
	 l+e3D1d39wOEZ2t+UGkuDWFO0CEOey5NTS3zoy5AbukvPkjgv8AmSlxhMwqyaDgtVA5la
	 cliLt5AD0yfBQYsoE7NzYe9wJzbeIE2qjAXQYDO8Zsn9d/CMAbY+tD6/1O0XY/84f1i7c
	 LHLcNngG/sFZZ5nmDMIDOkm3zgI6rbrdLAHm4ax6K6wiF6E/e5zPwQsGyZ9/B++kjyD5O
	 0c/xiVBCi0KPUEiCsNmSd1UFUlVz+ZWhpVNicq9nDK6LfEtgTjjE5RN7C+zslYdtkEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=GileExPd;
	arc=none smtp.remote-ip=90.155.50.34
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04FCC606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:33:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04FCC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=GileExPd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=6V1OLGOb6Ufz+VZv2XqWlSnL8w+QTEy1yWyT4Vqw3aE=; b=GileExPdrFKZ0LUVMkSwuQMUfN
	yGlfaiXH8Af3AO5lAIGic5efZ8UF2mEOog3tC0zBa4H2VM81hn5KuTWfFDxOBa+3ui6iaSalNyh9M
	P64N82DRj1S7gStFahoaFz0z3a616BLPNJ1AaK4pE3oHpvK0npAqQKiyRlG3u77mcFVpOpvPMvio0
	JJnwaTe0u4sQ7jESn2t0B1YiSCMSavxW3+1Eam8o+YwwYXjMFH4D2wIHM6yielS/Ayqf7RDyPh8Yu
	bonzURMjeqLTREPgYohPyYKRqgExJTvL1K1kwE51VhwcVXGe3ZKh0fywR+tENKBP6aSGPhdKAcB1F
	QbdROKFw==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZaN-00000000XJ6-3PBl;
	Thu, 10 Dec 2026 08:33:07 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id B06F73003F4; Thu, 10 Dec 2026 09:33:06 +0100 (CET)
Date: Thu, 10 Dec 2026 09:33:06 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: Byungchul Park <byungchul@sk.com>
Cc: mingo@redhat.com, will@kernel.org, boqun@kernel.org, longman@redhat.com,
	max.byungchul.park@gmail.com, ysk@kzalloc.com, yeoreum.yun@arm.com,
	kernel_team@skhynix.com, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] locking/lockdep: prevent various lockdep assertions when
 lockdep_off()'ed
Message-ID: <20261210083306.GF2668564@noisy.programming.kicks-ass.net>
References: <20261210042209.61301-1-byungchul@sk.com>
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
In-Reply-To: <20261210042209.61301-1-byungchul@sk.com>

On Thu, Dec 10, 2026 at 01:22:09PM +0900, Byungchul Park wrote:
> lockdep provides APIs for assertion only if lockdep is enabled at the
> moment asserting to avoid unnecessary confusion, using the following
> condition, debug_locks && !this_cpu_read(lockdep_recursion).
> 
> However, lockdep_{off,on}() are also used for disabling and enabling
> lockdep for a simular purpose.  Add !lockdep_recursing(current) that is
> updated by lockdep_{off,on}() to the condition so that the assertions
> are aware of !__lockdep_enabled if lockdep_off()'ed.

Where is this a problem? Basically every instance of lockdep_off() is a
horrible hack. We should not legitimize them.
