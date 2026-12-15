Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360699;
	b=d5t1pI0XW/5Ewhv0YB7uOwmmO+ZGf/Kz97n/4GB6d5ldYhQwZxRYeOHcPOa60srKx+sX
	 U8cnokdGI2ldCFHevJdgHzOVHjM8gcPWDzFu00lzaae8u3jfrWuMyncump0EtqCieTGGx
	 7THR3IIrcv5dTWNdm7DiqRS830cTkWKF3i4NH+ofq86XPVerw4zm3nMXGo0A0UkoghGjP
	 8304xf3v8EiE15qXGg+mT4TcSHFRnfoodpx2AaiJPFJVd3bJFXcU1wO8EbWsrxdp3p0MN
	 Nt/wI+RqL6Zze+IIbxZT+2YgUSySFTZelY1ClBF5VRRz/ebEQf3+lJ7IXGEMX0CVAvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=K/jBHIWynRbVNiiN4zF/B5gqjp4Ps6ZYh7rt9GRQZnY=;
	b=xPb/rz/xN5BJlb68QiUrEkDcSLUijAdw6YKSwJvEpm6TQ6GLjS0PuxSu6jArYw/Ogg5t
	 yPYsHo0C0SNo5gVek0OIMIDWU+cQpPgkchbKTBrPd2wa8SUXHe3DsvnfmfuQz/oCTSOW2
	 jJkTeuQgKQ+NkW6EPAtb8h0hDWFKUc3MaCCgRSCiKhFe8WuYMq2aCry2IH8G16HYkOD+u
	 eIdPh0Fk5LDBAr0RwyDHWVsc8Ulu4q0gpTt0y6+2T1flhLg+8ON6ukK/eHDOnJM3iRNxj
	 n83Cb8xF0vdF02BCk/sU1yd5rzkM5FNwhHSprGXHJyOnyiL16rVa8Y4AnGyXzQBroGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=iRseE8R5;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05C65606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:51:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05C65606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=iRseE8R5
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so890021f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:51:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797360697; x=1797965497; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=K/jBHIWynRbVNiiN4zF/B5gqjp4Ps6ZYh7rt9GRQZnY=;
        b=iRseE8R5NxDTQt8PEmo+ydB9lt7I7tMz9/ZgEgWMCe+o7YUi1eXS18B5bFeXLU7s8c
         heqH6PG11BgeXReqNCG7U/jZzHgyU5CbUywCzRdLsUq54oOlf7BwRq99ODEQHIP2S4ee
         1cybt0Cw6f6L/AcQhk9nmt14M/iIgoz4xdRYY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360697; x=1797965497;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K/jBHIWynRbVNiiN4zF/B5gqjp4Ps6ZYh7rt9GRQZnY=;
        b=DHMMn6RU9B+2VNRRqnR4mPTHObT0PDkkLgxZYkE0tt2r1l7KT8EGaMUdKqwK9ywmX5
         fl33Ltzu24IaJfj6Qp+V/1Jx+jCojcxQ0eSAfjAviRaWqhT6uuExkuP0sqvg5JAzhjcD
         mTZowROQWwe/4q/wcK1X2xBGmDMh5nsZbuA2Gxvpo2ZeR6AKH88C8wbM3ZU7XIGYcDVw
         /h5NeETBMIRg0gH6gGAcWihCiiF/LzE6r/SQkN59hi5h4kk85SWUimHFTWZbnj3hudWb
         CQ9XYu/2NtB51EII9AvNR/WzLd0X6EuAUsiQSHTtyjRGbP7+Dq+/w4CCMiN2KieQNPkX
         DunA==
X-Forwarded-Encrypted: i=1; AL+hErGOdgRey59I/CmoGZxxiKXf1/xZgEj1FyycUbRSDg9/NBLM6XcX73JmSSvMOJpINfj2t9mIIHVFycY7o0A=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjOqZ2kJcQeEExhsSNFh022SO0DFrQ3Ug+fxJN6/EZdz7xz7TQ
	sokFaE3nTp9F8sbM+NHg4JnYPsGQG1isqHWg6yInHCgMZ2d0jPT4Y5qHt4mF1WYgAMxlm3AEG/1
	LqSBMx0GxdPOkxXA=
X-Gm-Gg: AZFdTZetLH/timj7h6YLYj4ujApPE4j6okS5Zam2FVLtHRbjtf6QJ8/APHJxHLo4wwb
	xMSMOu7AH0TG9iuzMKV9Bzc50wDna+hpmL7A8JqV+o6LtjqQUS3gnDnG5PE0btiSksEcfiu5AWw
	2xwIYjPaCpIZs9lI/fSyMZS+ERMzIheSZ0GKU0EX5Kv9z+u2cfXrNV9W3ppW7HZalmWyBubBZkl
	J6JWkY8AtfWwocDmqaY6f0BhISP2xkEpC4eRUZWM5kQAeNbidSIB93R63LPzSizKh6BTBGZ/3ck
	+kBrBIo13kspn7QeGznepvZ0+8gujqYc/iXDQcpe0CMFtDPvx8HX9CrUn57WVPfeBtJ56LOMmca
	2wfkwwA/+ERnPiiUc8dAFrWAbklzCy++Y/2m5IEcTxqStYLF8xxJf7OtA2sPkqlBvgB9JbFVnAY
	GDwDYRM74XcuTvJuznfWBGEbWHh7cjqHOVsxYEQP/NNZHJmhhdFI9sp3IcdpUOIU4pt4zStf2ro
	BmY9gnqUR0crtn66b14w37nEDgTmvvEk8SW7JMfasGKDiCx056Et1M6yPfCdpg4rygCrO/BCKZo
	oOzFldoN7uf/DTv1WmfeYdvqI3UXyRq5qPpo3NMqoFMEwLgIUIGXgNLlYZ+lnGGpAMAJ5zcVhgk
	ekXy0ZUC49rHE2rTyQqVIE8mLtQH8KHV9FHpwvyLVBEwQJmXIk9IjWO2HyTFmdcLmyqc/8IxHML
	Svh2plSqcpqJQLDOA3cumHdgOB/7X9Avxb6+BytpOofpJ/+YrFabbRyZNcEmoyQDuiyT440b3mp
	f0nWVvXpemPAZhyTjSDTbtuEcQZ0E7JGwh7cbFvMQr7WT49rCAFJJ4vzeWBC0tIjA==
X-Received: by 2002:a5d:588a:0:b0:48b:1296:52ec with SMTP id ffacd0b85a97d-4ea5d0962e8mr252191f8f.18.1797360697405;
        Tue, 15 Dec 2026 10:51:37 -0800 (PST)
Received: from localhost (host-87-1-29-97.retail.telecomitalia.it. [87.1.29.97])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e60bsm220036f8f.11.2026.12.15.10.51.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:51:36 -0800 (PST)
Date: Tue, 15 Dec 2026 18:51:34 +0000
From: Chris Down <chris@chrisdown.name>
To: Johannes Weiner <hannes@cmpxchg.org>
Cc: Suren Baghdasaryan <surenb@google.com>, Ingo Molnar <mingo@redhat.com>,
 Juri Lelli <juri.lelli@redhat.com>,
 Vincent Guittot <vincent.guittot@linaro.org>,
 Peter Zijlstra <peterz@infradead.org>,
 Dietmar Eggemann <dietmar.eggemann@arm.com>,
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>,
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>,
 K Prateek Nayak <kprateek.nayak@amd.com>, linux-kernel@vger.kernel.org,
 Usama Arif <usama.arif@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>,
 kernel-team@meta.com
Subject: Re: [PATCH 3/3] sched/psi: Inline psi_group_change()
In-Reply-To: <ayAZ4uNpKZVXLpJE@cmpxchg.org>
References: <cover.1797236338.git.chris@chrisdown.name>
 <f5ba3a23fceb81df08a3fad2db5ab987cfd96e48.1797236338.git.chris@chrisdown.name>
 <ayAZ4uNpKZVXLpJE@cmpxchg.org>
Message-ID: <ayGMNpuVb3sA8jfP@chrisdown.name>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Johannes Weiner writes:
>Hrmm. I'd be worried about i$ pressure on workloads with a more
>realistic text segment.
>
>Would you be able to test this on, say, a web service?

That's certainly fair enough, certainly the test I did doesn't really test
any L1i eviction.

As a quick first check I had each task run through 256K of other code
before it hands over, which evicts the L1i, and timed only the wakeup and
switch. The gain was still there (1621 ns to 1550 ns per handoff, against
1418 ns to 1372 ns without the extra code), but that's still synthetic,
so I'll get numbers from a web workload.

So for now we can take patches 1-2 and drop 3, if that sounds good?

Thanks for the reviews!

Chris
