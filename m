Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796787324;
	b=R4pJPFWpzcOGNbsvFQfOjA3mT1fnVQyU1Wxs59M20bBcgqO9wjEH5b6PNrPNFlzTLtqP
	 m5kbcYOEteJro2garXQUAv4VPZtTiDfMsZE2vPrmgqusJnvZlUeepv0SWrBnLAUfUg7I/
	 FXyUrRIevWIiw0UmdwThMHl3p6n/5XmlA+eW9PGTf7upHoSmOaWiRzIUPTzq9xeI7N6T3
	 a3P31cN6eM50zlzm5VSEreSlk0kcUw5NRMMh0Eoc4S1GiAlXmhkfl/GdDACekdf2CMywC
	 Yctoc5sAC5WlAT+PiNK9jquI5Jfh5cdZW0/LCLTFHyUTdsrP7BuFodbm8aHdyuLEjjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796787324;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=WrAbPfFNw3SZLcbMe9I2NcMCdU8NiWNOpPTZkq0X1iM=;
	b=xLhspqHp9b9VhT4+aZw1MK+hxmWAZlOIeyUWerhbKhmzJwA+Z+n1BjRxdZ99ZLC7uJHO
	 cUU6HdeOy8uBVrElIT7Aop/NBd+oM1QRgV6Zalzu6iB19OhdYdsT4QFwS+tKM8IodIRSU
	 mxXKpBytYX0lV1vVxswqUTmqlsLhKiPSqDZ0L6bg2q+UiK9Jln2g2OVsmXisP2kxAQqze
	 ZkADE4UWvDwMHPaV8+xErHBylJbFUvvE5a/HQfrWIrfyNK5bCraWO/mkgLBc7ZIHPiv4+
	 ssIIDWI7EqlLwzm8D8AH97mV/xL/VYoM8Pv3783DAxMKHRopvIT8mUN6VL0Fz15pc2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mGnLlAWb;
	arc=none smtp.remote-ip=74.125.82.72
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AE5D606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 03:35:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AE5D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mGnLlAWb
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b588e4bd7fso872119c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 19:35:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796787323; x=1797392123; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WrAbPfFNw3SZLcbMe9I2NcMCdU8NiWNOpPTZkq0X1iM=;
        b=mGnLlAWbA1wRWE9bGHXOLx5Z1+bQV9oV0iLUCb9PTzDrZEYPnblRfX2WtSr2bhW5jk
         VLXjzldzLmU3rCRdXnM7tzsmHPg/3tAqADPPlByq2DphHj3IgBM+R04RWjBoOYg1ergN
         bS/JwqZ7RR+drEh6ojxdiWSjgmo2AgILiXlzZ8rtjT7mX27usqPuAlB1sxo7+B3dU2Gx
         nfG/FrLz5AXhzLqxUCWELIDz+Izkiu4NyBGfvwjSBKTeO9GRDB00loEYsmHMM1lavqxl
         ANdLqvj97bkndu8pFvn4lMG+J3u54rfOSMA0OA70dkqK+GVxgVQLvYlQq/viqfI4Z0A4
         /4Rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796787323; x=1797392123;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WrAbPfFNw3SZLcbMe9I2NcMCdU8NiWNOpPTZkq0X1iM=;
        b=q81wEtuua0FfeehCfqV91zWKYGRCyRha+xl/Xuv4pFIfJM/TeHaw7ZvavMynreDXQF
         Z71E7yZHTwZPA+bwPTlRcj+jfdfjLjp4NO1c6KQJ1rMPDU7ipPj4J+lkW4GmNUd8o7/1
         Gk9iIDAEPyCABhsWtwPl6ik1/RBtt2VVWKmUufti7HcZvQHZXbzz3wMUUVsvM+8Z3cl4
         kLybs82YWt34vVeaXZu7zicloyWdy9hcAMz07gps/pkeXU5ZRcFO1RMNjHx3ahur70Jy
         Hle1xoAjm/nmP+DlVvYmFpO7FInajb3NcQWJMlpEFLSUYFTcz+CkvzJtuyhSMr6MOfem
         /X1A==
X-Forwarded-Encrypted: i=1; AL+hErF7tda5Qrt3boswu9E+RQAbpOTA692c/d9GlFVa6UHW+K2Oq+8SgzkD9gbHRVOM4xzJjhgGqiL387nAGEk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+tFUiKtpUNrAoiHyNsJzQ19dlM7Q0ZrPg45CrAMIwQwqN2Fawl
	CmwH6R4SxtGYg0FowZ6vNv5bSKWth+d4jvdFaQitF6pfy5bUpzAhaJhvJ49WBBLzdK0ceMZVQDP
	rVtEzdZmEuiYQ9YBo6w==
X-Received: from dlep3-n1.prod.google.com ([2002:a05:701b:4583:10b0:1ac:f9af:14c])
 (user=penghuang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:701b:4207:20b0:1b3:a89c:c456 with SMTP id a92af1059eb24-1b5fe81d2demr1003025c88.6.1796787323232;
 Tue, 08 Dec 2026 19:35:23 -0800 (PST)
Date: Tue,  8 Dec 2026 19:35:22 -0800
In-Reply-To: <20261208141049.GS2883950@noisy.programming.kicks-ass.net>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208141049.GS2883950@noisy.programming.kicks-ass.net>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209033522.679884-1-penghuang@google.com>
Subject: Re: [PATCH v2 2/2] sched_ext, sched/fair: Drain blocked load on scx_switched_all
From: Peng Huang <penghuang@google.com>
To: Peter Zijlstra <peterz@infradead.org>
Cc: Vincent Guittot <vincent.guittot@linaro.org>, Tejun Heo <tj@kernel.org>, 
	Ingo Molnar <mingo@redhat.com>, Juri Lelli <juri.lelli@redhat.com>, 
	David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, 
	Changwoo Min <changwoo@igalia.com>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	linux-kernel@vger.kernel.org, sched-ext@lists.linux.dev, 
	Peng Huang <penghuang@google.com>
Content-Type: text/plain; charset="UTF-8"

On Tue, Dec 08, 2026 at 03:10:49PM +0100, Peter Zijlstra wrote:
> But that is not what either Subject of Changelog claim. Clearly
> something needs improving here.

Right, "drain blocked load" was the wrong wording (my standalone v3 [1]
had the same text).

By this point switched_from_fair() has already detached all live fair
tasks, so there is no sleeping-task load left to decay. The single call
just flushes pending cfs_rq->removed entries on empty cfs_rqs and
propagates them up to rq->cfs.avg in one pass.

I'll send a v4 with the subject, changelog, and comment fixed. Let me
know if you'd rather have a narrower helper instead of calling
__sched_balance_update_blocked_averages().

[1] https://lore.kernel.org/r/20261202060113.1950478-1-penghuang@google.com

Thanks,
Peng
