Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798513969;
	b=CYO31xB0yBnYHZeCXB1Vn1qVYfrE2B+3784GbUgw3oe1FR9JIv5RMlQlyznrVd9UWt/X
	 ufu+wQqqJZRLBHf34aDV/0tMjkTagWl6173PnMC3C1fQeDulK9Oo1kU04C4qBYayyFJTv
	 lHQhKjYMPzhQuwQEFYAfX5F+CPGsPLxGZBaXPRF1GCdqFXRMG/EhHK88+JffP/VqJxrOj
	 +Ob90VZ+2+7Jy/K6glxR0dYILs4hNJcZWktSmcaU4GnF0t0TYyo1dNg+8l2qN8ucGztHW
	 c1rskr3ocNL73yS78+CankqIRvXx3pqlg+TXZp95Jzk0KRsrYdmINVBS0vXzy8JdaJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798513969;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:X-Status:X-Comparison:X-Evidence-File:
	 Content-Transfer-Encoding;
	bh=lLdZoxujkfDpAo2JynOo2CQVrHOJrpEQvRqkrMlVVfs=;
	b=A9Qx8oLttRqzsiBO5H20zi41mrimeTjBPwNqsc+1Ctze4nX6CQTvfhUUbzSWvppgWGNf
	 ndovca8OpjwOihhRSstVrOFHAgBbp7enBh/xXipAgHS9bXx8izkKjYSZ+o8Onm1coi2AK
	 B5TVPpTaY4YyAQfB4y+Sjt4GkqARP68A3DaI72gOlXGsJwL46tLoYMmW1LL8EIq0t2Qpb
	 IRoDfJ1PQy4wzNQtcHJIFQFzXoSb31r01FNgrkrRXlNAT03kZ2LpT/sejiHvkpThT+RSW
	 1Q9n2dkzNGKrayzche2IHMygn6utzWRfPoRgA/ReWP5AQw4a5WUWd/zG5K9wYtbRyYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZGN1ms6B;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 17F9B606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 03:12:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17F9B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZGN1ms6B
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f776e574d7so55957555ad.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 19:12:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798513968; x=1799118768; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lLdZoxujkfDpAo2JynOo2CQVrHOJrpEQvRqkrMlVVfs=;
        b=ZGN1ms6B9spZugLJqotPbr2ekND+H2SCA1tleSYLG1LK+e3GVFMazBxT+MB792J47B
         rrdeQHhgiOAO+woB1RcSapykN5uEi0EHpeO/oWcnPKPntnM9J92+k2/9hNun1JAmy9E0
         Yh7kujkdqZ5ti+yx3bhNFNE/ILRXjQq86ME+f/Ee4IRIn21OFQ02/YDb0zsD1KKbN2Mp
         WwpvvGmsp33v3CHHuRLrzXFxwRj2cZ1vrSUv2R0bifX4QdWRAvPTG7qtLF+/n1HBHoET
         pWkb/kSqAkMgjJUc+nU5hkCcBpyX5C7XrX7PeQGQE0QYP6o+UHI3bYiZYOmOHxMRmV6x
         xP2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798513968; x=1799118768;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lLdZoxujkfDpAo2JynOo2CQVrHOJrpEQvRqkrMlVVfs=;
        b=HzexVRa7HEINAcHH7nkQGJjFNqu93771ZYLFPbLK13elKE7Bg1neIQa+GDOX5OK9bv
         7mG1X6Urcm2vL8WV48zP53ntn+s4gZgy/ITMLFaDOQ36pjiZHA+owjtHvE/Je64doe4r
         jMafI6xcz9xvLmP56hS7aUaljFRev2GIn243M/r+jxe59+JZoIYT+naxD0UxewwwsZhZ
         dyduYs/aj6g5K1iLIaXbpp9lwgu+65AZV1WJXvISchdkKY2OaYBe0qdTv710UX10rOJ7
         4dJkCrBO95mRMWeMlPzg6ozoK7bkDXqLRQt1/1/0mKqYjGFRXuTQAjz4AwVm/WBxtVAv
         w5Bw==
X-Forwarded-Encrypted: i=1; AL+hErGxBLs6Ya9sCHH2Ix8+lZ3pLOdOwC2nSKRzIZg9xhDjuLP0L7hKHf0vnghSkVATBfpNxMYz1KCONyF0XNw=@vger.kernel.org
X-Gm-Message-State: AB4q+uETatz7HWFWqeZC0vKBd7XQ+XQ6A0wnQu6G0Y11VFIzPLmp5h2u
	O4m3PzSuEBu5s6A7mfXtieMmuj6U5acVKmIaNoxGX4lC6ED/dFjIX4Qj
X-Gm-Gg: AZFdTZdrPvRt6TisKvyHLTECLd6SCJZp1K9EKNdwnKMTsLNb/80Pu2CK50G6yvmccF2
	jwC30wWS3KdqmF3Gg5qOE28kJ2sqDRU/BiDrGqaQNpk5mLr1vfXP4WFY6lpM6jw3wWq49BEtgIp
	AUDtlfUVW/Xinj77H62yH1iyI02qn6x9VMGqwBkNMA98JrakoxJsGiMRhQmIexU42Ba42exofhu
	MFNLfj9b/ulU0V70lVXJZIRy8VzXXoo8NyuzDKiVr9lj4knu7MbVv2E2hp3c4g1EusutYYa1D6P
	7nQhNmp6KCzqr1s71tdPVaKikJzrCOxfEVx8Se6HWaNNRWwUClU5dO24ResO8NLmHtdAuRofBAL
	4juY9zIWFj5LtkkBzZIviyQ10OfdbmJkmxg4UJSNVCT4o1HcD5Z+Q86/6P6EA40qm1YCnMQ2vrX
	NjoEERkzWg8hEftkuYOWh9OVVGSsoO1EuoEZJDqzU4iQ4/p/vf5dyPBjz466NOUcFOt2Y/PYPjr
	zfxItg+mv+at60zOHjO5R8nXDDKDuym8/h4GY43Zh+Z508D7/UarTf/XrnAcq5plBJnefEgvSL+
	c5nrZNNivA1H43cuVmvf+JOO1GlaAf7caJUrfTkqFjGakE2joYqg3/R27XUWrBkuGnmxROPW/lC
	ViPAq3gMho0PcuOGvRapaSXeuC8ip
X-Received: by 2002:a17:90b:1c8b:b0:3bb:b6bb:5c9b with SMTP id 98e67ed59e1d1-3bbbaebaee0mr17621216a91.2.1798513968428;
        Mon, 28 Dec 2026 19:12:48 -0800 (PST)
Received: from mi-HP-ProDesk-680-G6-PCI-Microtower-PC.mioffice.cn ([43.224.245.226])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7c841951sm44499931a91.14.2026.12.28.19.12.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 19:12:48 -0800 (PST)
From: "zhidao su (Xiaomi)" <soolaugust@gmail.com>
To: Xukai Wang <kingxukai@zohomail.com>
Cc: zhidao su <soolaugust@gmail.com>,
	Ingo Molnar <mingo@redhat.com>,
	John Stultz <jstultz@google.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	linux-kernel@vger.kernel.org,
	Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>,
	Andrea Righi <arighi@nvidia.com>,
	Changwoo Min <changwoo@igalia.com>,
	sched-ext@lists.linux.dev
Subject: Re: [PATCH RFC v4] sched/core: Separate task selection from donor commit
Date: Tue, 29 Dec 2026 11:12:41 +0800
Message-ID: <20261229031240.2368545-2-soolaugust@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261227-sched-proxy-v4-1-0c32caf2e939@zohomail.com>
References: <20261227-sched-proxy-v4-1-0c32caf2e939@zohomail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Comparison: old pick path switch_class(prev ext -> RT/DL donor) emitting cpu_release vs new proxy_resched_idle() path with next=rq->idle skipping it — same blocked higher-class donor case, so whether cpu_release still fires adjudicates the regression
X-Evidence-File: analysis/proxy-separate-v4-cpu-callback-evidence-20261228.md
Content-Transfer-Encoding: 8bit

On Sun, 27 Dec 2026, Xukai Wang wrote:

> +	scx_set_proxy_idle(rq, prev_donor, donor);
> +	put_prev_set_next_task(rq, prev_donor, rq->idle);
> +	scx_clear_proxy_idle(rq);

This drops ops.cpu_release() when the picked donor is a blocked RT/DL task.

Before this series, pick_next_task() called put_prev_set_next_task(prev_donor,
donor) before find_proxy_task(); with prev_donor on ext and a blocked RT/DL
donor, put_prev_task_scx() -> switch_class() invoked ops.cpu_release().

Now proxy_resched_idle() puts prev_donor with next == rq->idle. switch_class()
returns early for idle, so ops.cpu_release() is skipped and cpu_released stays
false. The retry starts from rq->donor == idle, so
put_prev_set_next_task(idle, donor) runs put_prev_task_idle(), not
put_prev_task_scx(); the cpu_acquire check in dispatch_one() is skipped too.

A non-IMMED ext prev_donor with slice left gets proxy_put false
(prev_donor != donor clears SCX_RQ_PROXY_IDLE_SAME_DONOR), is reinserted on the
local DSQ, and scx_proxy_reenqueue_retry() only reenqueues on nr_immed.

I might be missing a path that re-issues it; please keep the class transition
visible to switch_class()/cpu_release in proxy_resched_idle() for a
higher-class donor.

Checked against tip/sched/core 1cbf1dad77b3 and ran 7.4-rc6 + this series +
scx_simple: 12/240 iterations hit this proxy_resched_idle() case with prev
ext / donor RT, and all 12 skipped ops.cpu_release() on that CPU.
