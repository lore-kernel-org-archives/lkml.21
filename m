Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796878478;
	b=5tn9Tw8cH1OFIFHx+st3l1E4HDmnd9ewP21TfE26HEznPMg7o6sVoUR4G+dnjJ3uPIGx
	 LEaOpwhCBVqjTlEqUlW7FNT2/9FaNZdYHJydj0Iy82igt9AOf70plug8n1b6ysrK1fsL0
	 nbSt7zJMCyX5rxuakP1tLwJHjUd63DgZfISTZA+Is22K4yZaiWCUNR6RB/71QypZ20Mwh
	 T9e/Rh2/uXK0nu4BK1s5DiwxlpWarmzEEWgB3tVHiasSA+1ivgiijX/Qy02ZbqvGD6cNZ
	 dy8pU7ArxIteUWRQjx3lKoITLvjjwUfSIpnBoRt1hI30g2pIVe3tBbgmh5Q/FOr+EtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796878478;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=n1ShGN30i15lC0LiHkg/0+x5G7uewunVTb/dRzvaNes=;
	b=kb3bc69sexmE36PK2h+sOA8nzY29bFLZSg+y10GQdAbfIwtUK2LbMO8ez0oc64BOIdT8
	 aFw1RnqKdGsADQzChgIeIjA1i8N2S9phC82IpAGyWvDjfqdlQC7NqLcQOCsjnYFhLis3g
	 Cs/JvP30miLCEXX8Xr3uUQSuQeDoZwiT6L5XqzAZgG7sEquL3/QbJ0gKUA0Wvk8U2C0o9
	 3V3+WViS0xRsiS5g6CdBUsosK1dGxeLo/2I/90s7n8iNUAJ+ZjaqMz+mKyMpom2u8kUaf
	 eCZFwtA4GbaPO59gJlvYHjPfl8ogaeQDPC9us8XhsGQQ+rO8FtnjJgczlgFOFYTtAow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=BACj53A0;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27D75606A6B8
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 04:54:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27D75606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=BACj53A0
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-93f2049ea7aso16614985a.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 20:54:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796878477; x=1797483277; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=n1ShGN30i15lC0LiHkg/0+x5G7uewunVTb/dRzvaNes=;
        b=BACj53A0FeyI42PNpd9YzR5Tz+tGfFutVPC2cQk8m2VvwxVvQu8bCAyFAp4paQyufg
         9k/OQDe6lEp32d80mQdvPdenli/FinAIPWYI7RW00dVPU8tcCTqW3Y5RRTl/+wY5PQLH
         OxI9kFMlR28rvBfGZlqjXTDz9YHaDsJmW3RVZcYL/yfB1BBWUFC0MnX1XqkThuozeRS0
         O0pwuOHr0Pan3spLG8t1H5IwvqS7zFu7jp0LdmL2OWaxA/svKfBbvUa+zjDjVEszznhE
         LPL5EMhnVRIWV9LeZMVAFSrImQ67X6DoHQZhnA8qn4VaYnsN5lmIcjS7dzT513AA/3JA
         sbag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796878477; x=1797483277;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n1ShGN30i15lC0LiHkg/0+x5G7uewunVTb/dRzvaNes=;
        b=w7IYjTJC3P1f+irH08LO3eC3D8eGQkyANlOp9Nw5ikbl20qClgREUBTvEqiCNKOEoM
         JwLqghtCa9wakLBtqPIsVdSGbR0MbmWtF8n0W//bf3lRH7OTB/gw3dDp19iODF+ufFtY
         kIxITS15e41Qjxck1Ha7ZN8IsnZ8whXlPyH/AXvT9jFl+VxS+vCyoUrXJFYjSjxF/Ow5
         T2hprbBKn6w7CmX6U/gFBFFO6Uk5IQtRILp2zIbM8S1gfGjWRiXEOfbFMfbTpQQz32YT
         M6h4Ps1xMwx012Q54rYb5u/1EDzNHKiadwhVhCa+i+yQv8CT6gzW919ezf6tDjoUVfeH
         yGZg==
X-Forwarded-Encrypted: i=1; AL+hErFoVNAV8P0f0bD7xis1yr0/rCBriRNyLU/dHl04eVesVXOS1B8D79JbJn3bbm5aiF8hV5mqMBAey3nn9vw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/b5s0o88Lwmld+RKdOBr4sByV8g26bBjcQ6KZXT/qKlCcf9Pxn
	Q1Rp0JUpaR3hzZw2KNzxQqlhkUnwDw9K1wB4z/oRT4otRI1MtY7vVvw8VQtkSjkB9D0=
X-Gm-Gg: AZFdTZdETZ5JuoYSmPlhGCII8Gv4W5cPePpMG6XctjgTvL99kJ7baWQR/iQhamxPhil
	MykcI7cJRfCm07zmQp4uEMHf5pxb8X38UcgcVf8CSbLS0Q0hkWhSeq3m74tvZqTyluriRIwvGLX
	7EQ3RVxVXP9oKfzVJsugKH2Hj4CeZtn1XqVG5d2CfD4fnGSsOGM3+EEFGkln8kQxvKgH6RZVF3l
	zHKOqBKjbNSWJr876kBISmdJvV0sUDjsyIRtgnc6+HQh4QpazQnt8lPGQupHw3v7bLApscmkwgW
	a/57KHHyF44MMDfMyBdel6uPsbzpiKpar7phm/Qzi9aNSMcufOvc1z3BvWdgMM7yuqnOUQtFdUL
	e03jgKxGnqhgkipW0xR5WGLOy3RfI3zKQU5Yr31ocOu4CeaV+PU4ijCYEEuLOGw5csViFh/z1+z
	FxwpfeCqvr+IecNIfdlAJ7nyVIVha3F0UepnvRbLoFwzKH1AUk42JfFj6lbb1ydLUEoRSuAo/Gi
	usFQh7olEzpAeKJmxuSyDSorpczKw6Fq2fBFNsP/LO1Ua+eTO7UyVJSY/PEWjhYJwCzSEhl551L
	gietDgjrZOleDbS+sfToJcL8OPLyaz+gq9NXFWQzair87W0RgPB/ebtGlUbl/oIeMlpDJxLqguW
	Nhn2QmII=
X-Received: by 2002:a05:620a:4809:b0:93a:2e8:5aff with SMTP id af79cd13be357-94ac2ea62e6mr931085285a.21.1796878477116;
        Wed, 09 Dec 2026 20:54:37 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac44289eesm351337585a.20.2026.12.09.20.54.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:54:36 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v6 6/8] sched/numa: scan PID-inactive VMAs for
 promotion
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Chris Down <chris@chrisdown.name>
Cc: "Gregory Price (Meta)" <gourry@gourry.net>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, kernel-team@meta.com, david@kernel.org, 
 liam@infradead.org, vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com, 
 mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com, 
 vincent.guittot@linaro.org, dietmar.eggemann@arm.com, rostedt@goodmis.org, 
 bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, 
 kprateek.nayak@amd.com, ziy@nvidia.com, baolin.wang@linux.alibaba.com, 
 nico.pache@linux.dev, ryan.roberts@arm.com, dev.jain@arm.com, 
 baohua@kernel.org, lance.yang@linux.dev, usama.arif@linux.dev, 
 kas@kernel.org, akpm@linux-foundation.org, joshua.hahnjy@gmail.com, 
 rakie.kim@sk.com, ying.huang@linux.alibaba.com, matthew.brost@intel.com, 
 byungchul@sk.com, apopple@nvidia.com, ljs@kernel.org, surenb@google.com, 
 shakeel.butt@linux.dev, pfalcato@suse.de, jannh@google.com, 
 shy828301@gmail.com, hannes@cmpxchg.org, yu.c.chen@intel.com, 
 yujie.liu@intel.com, raghavendra.kt@amd.com, stable@vger.kernel.org
In-Reply-To: <axovhvtE9jShNrCm@chrisdown.name>
References: <20261210022805.3519876-1-gourry@gourry.net>
 <20261210022805.3519876-7-gourry@gourry.net>
 <axovhvtE9jShNrCm@chrisdown.name>
Date: Wed, 09 Dec 2026 23:54:31 -0500
Message-Id: <179687847168.3270528.4918267433895287192.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-09 23:50 -0500, Chris Down wrote:
> Hi Gregory,
> 
> Gregory Price (Meta) writes:
> > 		placement_due = vma_needs_placement_scan(vma);
> > 		scan_started = mm->numa_scan_offset > vma->vm_start;
> >-		pid_scan_allowed = vma_pids_forced || placement_due;
> >+		pid_scan_allowed = tiering || vma_pids_forced || placement_due;
> 
> Hmm, I think combined mode still needs the force pass, otherwise for VMAs
> that are not placement_due a bunch of work that may be needed is missed
> (like placement hinting faults, PID history updates, the starvation
> fallback, etc).
> 
> I did a little test with 64 threads and a 100-200ms scan period, and in
> that case affected VMAs take 16 to 23 seconds to come back in mode 3
> against a couple of seconds without this (or in mode 1).
> 

Thanks for the testing, i'll give it a look.  I see some sashiko reports
in the queue as well so i'll wait for those to come in.

I think we're close on this though.

-- 
~Gregory

