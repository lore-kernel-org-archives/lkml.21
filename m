Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744454;
	b=sL/Pyqusx5+8KHp9TyAvUUhzEEpoAzsNHa9p0Fw8nZef0upUEdaFVta4oK4tWkBqyKWU
	 tTmRd3RrP23ChooNsd2Xp1CFJYG17d8YQ9SEiwf0yM/UHIGVMZcxab3M6gDIu3vGJSXRN
	 nrx0KNHG41nXjiFmwifr7+vJLKs9TLZW0PL/zwJUmjPtcx+gj/bKal1wX26LxQariUeyv
	 uJtWt329a2X/0loWN96Djx2qLQeVtK+2bkvBGKheGdsqdisbkUJTnGAVyirlrwHXIDPJc
	 obHkPjgL/aYrzv5LJ8a8ApBIOvs0EaWf97EKHdHduWeE5/SY44U8BEcg+1tGIsPCPTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744454;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=lxVjQ4hO1Z66wWkhV5B72I0KUmu3QkORKdckVUsqeH4=;
	b=y55Sgey21wCjXAE1+cwhBAAnV/cXECbC8arinFXlq/o+EOIcwBVyirjchGSlTS9WsAEW
	 e19iNUrM76o7PABTXVmWcqal7RW8bzDC41ivcs8jLzP1WBWi7AdAl0guOpbBrltAwNbJG
	 7io9V0kzDl4za59xRSKDDxxJpeEd0p924HLREZz4XqB4rnlYxfzB3YvyRkzF00NmFc2eq
	 A9/aCYc2TgwJpKJfe9jl0HrdZ9+k94Wi6uzqxGcIazUA4jcloCaTyfVqdNzcdNznkqmJj
	 B8X58VBJmnKH/wzl9D5yDW0mtwtnVz8RltoO5OiGUw0VovBkqEBp6q5CeIbAOkG9/sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=G9Qv6gJk;
	arc=none smtp.remote-ip=35.89.44.33
Received: from omta34.uswest2.a.cloudfilter.net (omta34.uswest2.a.cloudfilter.net [35.89.44.33])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B17DE606A33E
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:40:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B17DE606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=G9Qv6gJk
Received: from eig-obgw-5004b.ext.cloudfilter.net ([10.0.29.208])
	by cmsmtp with ESMTPS
	id auaJxd9SxAR1iaxJFxclC3; Tue, 08 Dec 2026 15:40:53 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id axJExzK4mDPUgaxJExspZS; Tue, 08 Dec 2026 15:40:53 +0000
X-Authority-Analysis: v=2.4 cv=LeQ86ifi c=1 sm=1 tr=0 ts=6b182505
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=c92rfblmAAAA:8
 a=VwQbUJbxAAAA:8 a=BZLYBcVZHIhoVdXYYtAA:9 a=CjuIK1q_8ugA:10
 a=GvGzcOZaWPEFPQC_NcjD:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=lxVjQ4hO1Z66wWkhV5B72I0KUmu3QkORKdckVUsqeH4=; b=G9Qv6gJk9OgRodguVJXwOvmdf1
	wjOBVzL2ZWKTR2iQM9BpbM/aVNdZAyY1KkI5rZ/BBz9RKLu7RmzzUCrMedLOSkk5GEUPvvZLnPLik
	GWjFy9Flf84Xk44xTP9L7BmCoeoEIdusAscbd84W1/EAUFhXJyMDItobQTqq5jinsDbiSGzGN1WvF
	XjzYgUB1+Mgo71VHa0KZ1VkMqX9ZZmwzjJu6mcTJJNTJR730veCROEbhu8w6Cv+aIj9mPNAmfQ/mB
	Am7ZBsumIEEPHIIA+CbJM2LgJVxtwp8gyXbdj+nyH9zMXOnLLFfHAmp8ddet3uuiAiOTD+TvQ7y+Y
	zIi9udbw==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:54052 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xaxJE-000000002Ku-145f;
	Tue, 08 Dec 2026 21:10:52 +0530
Date: Tue, 8 Dec 2026 07:40:51 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Lee Jones <lee@kernel.org>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Petr Pavlu <petr.pavlu@suse.com>,
	Aaro Koskinen <aaro.koskinen@iki.fi>,
	Alan Cox <alan@lxorguk.ukuu.org.uk>,
	Cavium Inc <support@cavium.com>,
	David Daney <ddaney@caviumnetworks.com>,
	linux-watchdog@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 3/3] watchdog: octeon-wdt: Serialise countdown and IRQ
 state with per-CPU raw spinlock
Message-ID: <bd18e220-9d20-43a3-abf2-af049c310235@roeck-us.net>
References: <20261208125014.4059679-1-lee@kernel.org>
 <20261208125014.4059679-4-lee@kernel.org>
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
In-Reply-To: <20261208125014.4059679-4-lee@kernel.org>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xaxJE-000000002Ku-145f
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:54052
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 26
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfOPF0NaJIU8cckcz/xvmiIgjg8LEjfyUAhKLWGlQZ6E2wdnaPBNRcehIXIesSFvT9Ecn7c6rSNj/xHBWmHcJazLTRJXhFXG/8ljdHGuMWBgGLr/grh3A
 ZsavoYEaVHJ5DfKUb2yC1uele2RqgDvUvE62wHW2Q2I7e1nxeLUgrjuc28GL1r62NIq/qTG/+f/mSOctTBHN3ifedTwyNM2WnbBqmsuWMKpW5guHvYi7Ap2e

On Tue, Dec 08, 2026 at 12:49:57PM +0000, Lee Jones wrote:
> octeon_wdt_poke_irq() runs in hardirq context (IRQF_NO_THREAD) and
> updates per_cpu_countdown[], disables the watchdog IRQ, and clears
> irq_enabled_cpus without locking.  Concurrently, octeon_wdt_ping()
> writes per_cpu_countdown[] and tests irq_enabled_cpus in process
> context.  This allows octeon_wdt_ping() to miss the cleared bit and
> leave the watchdog IRQ permanently disabled, or lose a countdown reset.
> 
> Protect per-CPU countdown and IRQ-enable state with a per-CPU
> raw_spinlock_t across the IRQ handler, ping, and CPU hotplug callbacks
> so hardirq handlers on different CPUs never contend with one another,
> use READ_ONCE()/WRITE_ONCE() for do_countdown and countdown_reset,
> defer enable_irq() and panic() until after the lock is released, and
> guard online-CPU iterations with cpus_read_lock().
> 
> Fixes: 4c076fb41ac9 ("WATCHDOG: Add watchdog driver for OCTEON SOCs")
> Closes: https://sashiko.dev/#/bug/linux-1d98fa88-4055-42e9-b51b-69f0073793a8
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Applied.

Note that I split the patch into two parts: One as bug fix, and one
to address panic_on_timeout handling in watchdog-next.

Thanks,
Guenter
