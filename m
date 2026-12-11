Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796987631;
	b=guq76KaBTDwo7W5IMpHIdlOsL65hRGgbC4Uq0LitCoXKZOVX/gX7nDHJBOjJHLUecmwN
	 NLtB+U54V6Mct9iymb0e2eRjOftCeqP/vpKfV1zT2PFj/ocFNglXfGBW5EcRzNFoeMW+N
	 gHGK00IMfMBGeYSMdhOx0C3TWmAPI91AqItqeVBTSkxv/m1hNxwPlPfoM6faRnuIYA+3E
	 2lo+CBZYDmuGmjpX8n6F8Q2DJVa+mPGOmRs2Ke+/d6MkJtJEaEwIEt5wjzY7hKX4hZ9tZ
	 BAvYcpMmY6aMeP2CLKWWhUMl2RibGRtFla0PKI3zN/ztyFWKBS+W+QoJZtvWvG5eR+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987631;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=CdlbAFYQg7PjRYVT06n34r9OFIUNkcgr5c0tlEEwXFw=;
	b=L3E2OlLZZHHvKpOAvflSYWpekuW2SRqsPZJA0+q2E/8LIdZcq6edy5qGNV5URNTnEt11
	 DAUbBxi8S3kfaiKM84sspoXbeAIzeVVwVlyFC9g9ghqJxRgvem3REJBZ0fH2LeUuvUofp
	 5tlp7NhdG6Jl3SL6kACmothmluSIv19VsD/9seR6h5SvQst+4QHSY/wMVDLAutDa8CuhM
	 dpSdSKancCszgJl890KigWUdJDj8klcS9+wMIoQaJhMrOPjzT096ayWKHkeqBZSet26tz
	 GQLkew9IttEX/FtUEr0fFhC1am73bhcfvpPPetuaeHOG/kEuRzxovmd4TEvSHS/UfQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="2/SPt3B3";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=DY64nGTS;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F274606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:13:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F274606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=2/SPt3B3;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=DY64nGTS
Date: Fri, 11 Dec 2026 12:13:48 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796987629;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=CdlbAFYQg7PjRYVT06n34r9OFIUNkcgr5c0tlEEwXFw=;
	b=2/SPt3B3/qKlrwY5mhajTGKcAzYysYbmG1J79MjRhElyhGKU5JRLQfIKlbtiiifIGqBafJ
	4w4+uJDkF5NwJKfwx43UBqNqW4Ne4BsJxwdRSLJcVvl9jpwymW0cGYLxO5CslGhVV539NY
	VGfCfUo2gwNdB0gcVtsFHc8msrukKJLtmy+S156YqXK8o1p65SFa8x1HwSrc0SLbpf8hRP
	o2EMwR0gz3ZLJtqlLkyEszbBFnv3EBbReAwXEO93hqBOBRkKCsfynBdlgtvJJX6edQt0Dl
	yr5ivHi7f4Yjx1+I8cTBgI/l7cFlNCZPI4Nzv+FngPcGNCxgf4LvvUAk52y5AA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796987629;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=CdlbAFYQg7PjRYVT06n34r9OFIUNkcgr5c0tlEEwXFw=;
	b=DY64nGTSOieT9ph2gTZtGIXljR4SxS42Q8IWVmmw5GTjRTCMMcm5Uo7Cd/qvWukDySNB31
	vMcPD07J7++xL7BQ==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: Karl Mehltretter <kmehltretter@gmail.com>
Cc: Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Clark Williams <clrkwllms@kernel.org>,
	linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] sched/rt: Fix lost RT group entity on ENQUEUE_RESTORE
Message-ID: <20261211111348._omdW3mr@linutronix.de>
References: <20261211093540.14512-1-kmehltretter@gmail.com>
 <20261211095218.1hXv66a-@linutronix.de>
 <axvN9npmlPBKZJr1@gmail.com>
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
In-Reply-To: <axvN9npmlPBKZJr1@gmail.com>

On 2026-12-11 11:21:28 [+0100], Karl Mehltretter wrote:
> On Fri, Dec 11, 2026 at 10:52:18AM +0100, Sebastian Andrzej Siewior wrote:
> > On 2026-12-11 10:35:40 [+0100], Karl Mehltretter wrote:
> > > Found during locking analysis, not from a production report.
> > 
> > Staring at this I was curious how you triggered/ verified this. But then
> > I noticed this line.
> > 
> 
> I guess I should have mentioned this in the changelog, not the review
> notes.

No, not that. I expected nobody is using this for years because for
$reasons. Then I see this subject and verifying a few times if this "RT
group" from the subject is indeed the very thing I try to remove. Is
there a user after all? But once I noticed this line, I could relax
again.

> Thanks,
> Karl

Sebastian
