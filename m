Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654783;
	b=x7BluwQOsxBAFiuMfZIDbaxLWaYOK9Kdn9NPHzBZvUOYDkLCX1woL6ri9V7jgMQnQPnh
	 C83F+F03aNVdaPSUVPG1H6hJuT9nzyScx4+/gSHF2+pIH4X4d1arDXEjaGA4hlDUmfu62
	 z286njTk5KEdmp5JGh8OmaoHi/n+ve04R4T4Pg3Aupo8W6q408HCuA/qTgl9DAHTwRBjY
	 aRVYdmg5JRy/Fy0GXxg1VuQbCKBLfnRyGV2Ak11jvR9FA9KmA+QN5Gn3Q7fuoVSJLI7VO
	 VYF4KS3e1V7rH8P6vCgkcY4/dZNJIw8dvV4HZKcJuyqOptaM4zRFQgLYk0GwWC/fX6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654783;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=4WTyVFepaYfOdY9PlntvgYCUnTnRxJQNM1th7fr5X5A=;
	b=ePO3vBJ3cA6u91ChlWXS+omZoPmiCU0LE5AdnsnMxUZP4XPml6LXRlzAsXT87M/juI9P
	 zWpxcdJh/h0H6N4iaqz7qcg+6A57L7f4NcXdQKzE/gq9wnhkO33sex3zntDCd06BEj8Ji
	 USccD5fSnsiC8oiaM12Y5lz4AIer6fOXbTPWDZepmsI5i3A3766RMLroP4j1u46PLWnK1
	 2/EctOTHQ+myFSnHW5aWoOi+CWfyZ1sWrgFfcXvtFo6c5uPEzw4XD5c29As6qPuIR1xrf
	 YLJs1CnXlGnraf0VzxOeElpsGeS3F3T7rlIGsGFx/5khQ4HXWwTNzCknG9kPaWWzehQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=JMHki9Va;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 407AB606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 14:46:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 407AB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=JMHki9Va
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb64c99d2fso30418635e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 06:46:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796654781; x=1797259581; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4WTyVFepaYfOdY9PlntvgYCUnTnRxJQNM1th7fr5X5A=;
        b=JMHki9VaRCPyPUpWIpAeBErPgAoU7q6LVdZJ7mqLQKsH+6Oil7zZcpSvswNLapcyRD
         iyIYclXYlb2Y2jRakxWvJbK8wUH5ofmf8vnd5I3d1Hn+KFhZh7RNZvEslO1w4cZcEZLE
         1bqJ9AyTinmDtsiDxi/CuXKGIx5Ova6Wsm0u39007jf0XPFNc3FDKkMjQ8hCZYxV3IKz
         ++W8dlFoF2eUkpINNqF2Otz09ONKGVQZX5jmSXoJkPNRQ0bGTQpRhthrhYASifzD8+IG
         YeQlho5xsVwekZ7f7V9YR0B/dQtv3Fmbx12FF4NfWybINXekIP3lfxOOwWWygGbP754t
         ifkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796654781; x=1797259581;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4WTyVFepaYfOdY9PlntvgYCUnTnRxJQNM1th7fr5X5A=;
        b=T88ec1r18Jge0owG1cOGiLVZGZ9aa8o7CVCEgDikLTYEiq4C41NTbLXdmyKPzyO3WJ
         /YIznaM+cY5kb21tFuWO96oONn2KtWkwhoxPIgpJhWSxlBlluuslLOlD6YP8DCu8uNUN
         Tj8ee543ccIBK59bYmaiStQuXl0teFNm7hRFv5F8YV9YuFw4NltEiIBxOjYJUgkVIMf7
         AuH2GYEh1RDfTeMi6vRRf/fMNPLLNWsYmkw4rU0WDMU0VQ/UMA5R/KEjmqoEnzrNS2SU
         Ir1ziwHNCxzSB0oEjKHI/e5gb3Cg3TRot4YJvr4Swyz2KauFQQZNgTcWrbZIrPwLh70z
         eYIQ==
X-Forwarded-Encrypted: i=1; AL+hErH8iAgPB5AJD+NRMU7BeF44oh0Ru+pToNAythav9j5Vp0sVWYXu8KcJkxO5Qdfx1c4PqTSKjI5lTeWmtNA=@vger.kernel.org
X-Gm-Message-State: APuU4Z91HzReBvQAP3v9YQVpLY2iG6NXn7+B+VSPxESh/1Lzy6DbAYSb
	7tH4d9xAbZDZqUODmEaLeVnPVZGAWclhrko6VG0KE6xhA11tRJjg3qSumrxrVd/NTQY=
X-Gm-Gg: AZFdTZfjYLRcz5XXlz3RzNgfZ7mZOtBSw+qKmP7UIOkXjKtGdv7WxLwGCbkks/QPcNE
	fKJTm/2g3c2oQNFOsbozgGzrOiblGX0aHk5XvBENF6Mnnwo+ZDPVUvPIbD/X76BX3BcGs/4dvS1
	lquv5Y2xt9njkows11t5/QgWXXP3N2ZAmtldUbpFOWDJ1G+qJJ4lH0vTSM5lbzq0Cr74FWrA0Rr
	KXOiKraRQbenoMoW/yFBlUFdDHi9reu7kHCZQKJk40aZBde6HUxGdHLx+JBr3i0UzW448BVMNOx
	tQk7fOB3/m13Nwbub8n4mpvkPooNSzRaPSzrxwiSq+jUsdGzbmapVZx6HTsYI9ajYPRfpzDUD/O
	zu+2gzTR0vO8Wb779Fo040OwFJkmUCY4Cd4rJwFVZ3Wcdl/eCu4LHVUhDlEFhG4/XSGmbxeT+YO
	x6IcnhhuMKYnaAZHVgmlDKXfImeat5uW4kwanQazCJWr2OWoZtXHbX9BLpS3k48SNHHx12WpZil
	LVijNeS7Qw2QFK//JAVIgrNd4bfYP1rk6goW8h4jg7dFmsE6NKOagCgiE9lNxCi1AC6KxnCm2W1
	RCa4rv1QkI8xxGTNFMV8alnH3NAvUgsG7PpL2wn5XI+6q5MvzBhXOZa6
X-Received: by 2002:a05:600c:3e07:b0:4bb:6ac0:6dc1 with SMTP id 5b1f17b1804b1-4bbeb6eedf1mr202485705e9.2.1796654781622;
        Mon, 07 Dec 2026 06:46:21 -0800 (PST)
Received: from localhost (nat2.prg.suse.com. [195.250.132.146])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17eefe6sm202939745e9.5.2026.12.07.06.46.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:46:21 -0800 (PST)
Date: Mon, 7 Dec 2026 15:46:20 +0100
From: Michal Hocko <mhocko@suse.com>
To: "Paul E. McKenney" <paulmck@kernel.org>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	David Rientjes <rientjes@google.com>,
	Ben Gardon <bgardon@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>, linux-mm@kvack.org,
	LKML <linux-kernel@vger.kernel.org>, Chris Mason <mason@kernel.org>
Subject: Re: [PATCH v2] mm, oom: add rcu_barrier before hiding victim from
 the oom killer
Message-ID: <axbGvNLbNQb8Wr5-@tiehlicka>
References: <20261202212147.379270-1-mhocko@kernel.org>
 <axE2JCDKYtHkXh0r@gremlin>
 <d67a9553-e1db-47db-b6d2-203617c988cb@paulmck-laptop>
 <axGw2wieU-VXyFdF@tiehlicka>
 <71c575f6-60e6-48cf-9673-2727458733f4@paulmck-laptop>
 <axHUMPDrfaKgT7VR@tiehlicka>
 <ed6c5f64-7afe-45a2-8d18-e4e1c0052840@paulmck-laptop>
 <axJ4opmpMaWVsIdc@tiehlicka>
 <0f8b0f83-6b5e-443b-9246-75064f09adc9@paulmck-laptop>
 <f5304122-a6a3-419d-b0bb-6ee183a39c19@paulmck-laptop>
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
In-Reply-To: <f5304122-a6a3-419d-b0bb-6ee183a39c19@paulmck-laptop>

On Sat 05-12-26 12:50:32, Paul E. McKenney wrote:
> On Fri, Dec 04, 2026 at 08:37:13AM -0800, Paul E. McKenney wrote:
> > On Fri, Dec 04, 2026 at 09:24:02AM +0100, Michal Hocko wrote:
> 
> [ . . . ]
> 
> > > Or pre-allocate so that it doesn't block from inside of the grace
> > > period.
> > 
> > I used to do just that, until we encountered systems whose firmware
> > claimed many more CPUs than actually existed, which caused people to
> > complain about the resulting useless RCU kthreads.  :-(
> > 
> > As a result, now many allocations happen when given CPU first comes
> > online.
> > 
> > > Anyway, thanks for the insight. I will drop the barrier from the
> > > oom_reaper and also the global memory reclaim 
> > > https://lore.kernel.org/all/20261202095450.296675-9-mhocko@kernel.org/T/#u
> > 
> > Would another approach be to prevent CPU hotplug during reclaim?
> > Or at least across the rcu_barrier() call?  No, that just gets us more
> > opportunities for deadlock between reclaim and CPU hotplug.  :-(
> 
> One thing that can be done with RCU as it exists today is to invoke
> start_poll_synchronize_rcu_expedited(), which starts an expedited RCU
> grace period.  Given Puranjay Mohan's recent contribution, this will
> make RCU callbacks ready to invoke, or at least those that have already
> been assigned a grace period.  This function uses queue_work(), but on
> a WQ_MEM_RECLAIM workqueue.
> 
> If this is useful, it would not be hard to create a function that
> assigned all currently queued RCU callbacks to a grace period, and
> then invoked start_poll_synchronize_rcu_expedited().  This would
> have the effect of an asynchronous counterpart to rcu_barrier().
> 
> Would that help?

I am not sure TBH. For the OOM synhronization part we will need
something to wait for but have a forward guarantee (i.e. no potential
dependency on the allocation path). Let's just keep things simple(r) for
now. These rcu_barrier are mostly there to help out to prevent more oom
killing if possible. I am not convinced/aware those are real problems hitting
production systems. So if it is obviously (tm) safe to wait for rcu then
we can do that but otherwise I wouldn't bend backwards to make it work.

Thanks for your help anyway.
-- 
Michal Hocko
SUSE Labs
