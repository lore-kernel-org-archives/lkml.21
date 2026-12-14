Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236446;
	b=2/3UMuIe6D+5aajI5YFfnp/kaBNx9/JpD+we1Bi+ZqQ2f2v6ZQHw6Sgjk7e4vNi5G+D9
	 6S9+1SRjux+Gwxmry91aFkVzvrAYmGWvDJSjp7O9jT2f9ou03imRu22vXWzM/bRqnLkxs
	 dvxKezJxdCPe7NbQZ47QqLcb9wpMgRw4rhxuqk5SAIxqHcP/K0ei0F7zYkYp5fLmA+RFM
	 y7EDcDqxd2KfgOQWKiTGD3E73nXnyBLJZUh0AR5OFZAoqO6oSy1AWBYEw7EYYW0MjWj0u
	 fJISlolYZKD5n7Ds2AYQzODWB6khw0jJBxcI1CvP/OEPNlflKw0TwiUdJssvlXPTMNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236446;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=JrVc3xdNju5RYjO0TcNsBSIXgXesBWJSeQ0rw5kDnXs=;
	b=u1oQGEIKrkXwuWYYWr1zT+u/GNd6xlnI5KJ+aWY2amirZiE4S5NLKiWLDdHKYmr1HDuH
	 KGE7Ygp10zNcF0aC5fCKKLjvd8z1OZQA9eFtiJ+8as0RcsjRhNIAjn8+NT394FPZAAbkm
	 wqI4PlWUXpdnIRlQ5b+eqNSeXKJK5JQJIX4I9Iogv+S3mvWU9pJuqQRiEyJiVHALZxipp
	 x3g721evgER5SaCdfZ6joQMBMl2U0O8RZ6nT3itC3C2ItqsYFNJyZNpRhfpNiwilBIaR1
	 /6dk+k1WDNU+li5vGyhKIYGyQpVYtEHuMpXOoAv74uRa0HuS1slhQsEoQVSHs5+FtVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ZzsXV72d;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F9DB606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:20:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F9DB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ZzsXV72d
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-48e47347279so1795222f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 00:20:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797236444; x=1797841244; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JrVc3xdNju5RYjO0TcNsBSIXgXesBWJSeQ0rw5kDnXs=;
        b=ZzsXV72dJrNbTxOXTDtK50LLFxq2v3+ZtMbCmnNj5cl4Kh5ms/0mBzM7U6Qn09/9Vi
         Y/NniEFu0I+c6pcNfyxuJt+/87Nvpb0KS17FZcUlhJB0D1cWtREvgRqs362CtY5/lIMa
         676G1iKRnQE0bQWnoSLx9JS+4O0Gzzm83xTmE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797236444; x=1797841244;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JrVc3xdNju5RYjO0TcNsBSIXgXesBWJSeQ0rw5kDnXs=;
        b=F3ZOrwNaIKi5A2PCm9aepITDACOex/hG0de+WaFynNm6R51iDU6Nj2l7Sd/5SXP3QJ
         +j4SvH0KJc1sTjM5PVvzufmBCwQwE1tOZlzcECk1VrTUxo829u7YUV4UGdHpTuSP0Im5
         Iw/9VglXQWH9ij3g5OFHSgcB86SY8a3gxaBxk6j57FFzVac3+ZmGnygZ3rh9C6dL7x/k
         shCBHoJKmYMvejOuNVufiNAaNoA5ZXkmaKMF+dFeIWj8lTnbe6Rki/tGrcF8pElcTsYp
         fnrB3S7P1Q12esQPGcfmvwkHxmgzx5tDXdd051hc9NGd3/8umrq2EHSX65IbiAfEjTKq
         pVSg==
X-Forwarded-Encrypted: i=1; AL+hErHQ4V9K3VkiyQpWqnbvJltkK0oC29UF8tj7qTe0+Ie85LRQzGjZSokqZWRkmTbJFLT32nWJ04HvekxY3C4=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/RZWJwcxLp0T+c+l+tKjR+ugGkT/jWOFMUF8KTtQL0rqh8pyO
	CnP1ZvOXxVvbXIg2kKpJEja8/v58CZxqM349jY0P+9G/2oOgntRMQVeLI9XNhwqLWuE=
X-Gm-Gg: AZFdTZdbitrK/z42qQ/oVbuvnY25GJGUUP8ZCEfIzerkHrYoef2X+U+8OZOGbrTtYpr
	Cwhz0Ab649qLDRObInQ5BNdtXn0cXgEd/kKC3RaU4o72Nu8sEnK+GXZtGvpwtF2+Oicq/76buOg
	eyuAT7MegXVSsbLe4Ne4NOmwDeB2tkLONuYZ8QFHb1m0AqfRWWsyMhgDh9KsjXVmH8pApmG/Xf/
	4n2JjwoClzxN1rdgGA56c/GjBmW35zN3lMzbuW9W2QHQCRP+bWwYB1Mp4ncYBP2xjXQ6WNdR6j+
	7P6DevEZzZOcH2cY1NaMlci5ISahQDHjSmGcVSO3cb6oSXmhVZl7IT3qne5LQz/XZxtOxx2vClB
	Gijc0h42W0VXtWBxz3zMcb8QIyKyFBuHHRiiVRwnM9todL8J3m73bfZqggQ0AR3vAEyMOnnM81d
	t+UA/iXK6MWw7wWLcki2g51OFYqvI5eWLhFz/RJ2xE9SgvvT6iAxDmiUuIJhfnnKpBxnNr6TdJc
	Ez3LUsexyZZfMg2hwpHhBfNVD16V8deQnn0JulayX5F8FSbGrcJ93PZyl5VEXN9wZF3iTRRFNsa
	/B3qOD6t7VSZyUKSy1A3RAKBhx8nReZHVSbrrnPkRNUl2dyGTldeIg+FJEDe1i0yljLCP+paEE4
	+LWiPJzK9JzTw+j7Xu9cKrnRIizZVKyfa8bl9fiMbux4Dw2azCQ/6A7c0sUCCh6L/+Gvu8GFPQX
	dLLW8z/ZHZGayd2zjIcSXYjQrEVOnt+LnXY4NEzaPmsoCIAIdSmo3hlyM=
X-Received: by 2002:a05:6000:188e:b0:4a7:a52f:a2be with SMTP id ffacd0b85a97d-4e55a8ce68fmr8918054f8f.13.1797236444525;
        Mon, 14 Dec 2026 00:20:44 -0800 (PST)
Received: from localhost ([169.150.197.53])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d263df2sm8817312f8f.53.2026.12.14.00.20.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:20:43 -0800 (PST)
Date: Mon, 14 Dec 2026 08:20:41 +0000
Message-ID: <cover.1797236338.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 0/3] sched/psi: Improve performance on scheduler hot path
To: Johannes Weiner <hannes@cmpxchg.org>,
    Suren Baghdasaryan <surenb@google.com>,
    Ingo Molnar <mingo@redhat.com>,
    Juri Lelli <juri.lelli@redhat.com>,
    Vincent Guittot <vincent.guittot@linaro.org>
Cc: Peter Zijlstra <peterz@infradead.org>,
    Dietmar Eggemann <dietmar.eggemann@arm.com>,
    Steven Rostedt <rostedt@goodmis.org>,
    Ben Segall <bsegall@google.com>,
    Mel Gorman <mgorman@suse.de>,
    Valentin Schneider <vschneid@redhat.com>,
    K Prateek Nayak <kprateek.nayak@amd.com>,
    linux-kernel@vger.kernel.org,
    Usama Arif <usama.arif@linux.dev>,
    Chengming Zhou <chengming.zhou@linux.dev>,
    kernel-team@meta.com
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

PSI's scheduler hooks are a noticeable part of the cost of wakeups and
context switches. In my experience with two tasks in cgroups five levels
deep in the hierarchy, perf bench sched pipe takes about 19% longer per
operation by default than with psi=0.

This series shaves a little off that overhead and does a spot of
housekeeping along the way.

Patch 1 stops psi_account_irqtime() from reading the clock and flushing the
state times on every level, since that's not necessary.

Patch 2 moves struct psi_group fields that the scheduler reads into its
first cacheline. They are currently spread over three cachelines which
doesn't help things.

Patch 3 inlines psi_group_change() into the loops which walk the hierarchy.
This helps, but obviously does have a cost (in this case 1.3K of text), so
I can drop this if not desired.

For the series as a whole on my i9-14900HX with all tasks on one CPU:

                                                  before  after
    perf bench sched pipe -G, ns/op                 1861   1815
    UDP ping-pong over loopback, ns/round trip      5215   5014
    1500 tasks woken in turn, ns/round trip         5909   5485

Chris Down (3):
  sched/psi: Save IRQ accounting a trip to the clock
  sched/psi: Mind cachelines when laying out psi_group
  sched/psi: Inline psi_group_change()

 include/linux/psi_types.h | 26 +++++++++++++++++---------
 kernel/sched/psi.c        | 11 +++--------
 2 files changed, 20 insertions(+), 17 deletions(-)


base-commit: af472be82873f9e0f184a44ec22aabb3a88c9577
-- 
2.56.1

