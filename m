Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264483;
	b=pBTrw0JtQm4wKofIk/O4YOTGGO9ecJWIm3O7pwo3wo6js5G6HGeyNjwlqZ+koZ5VYaOt
	 k5m1/EliIqg3AvgdmA/JKNzg7bHT7bsPK9yXxXksLmB9S5pG1vL0rTlDkD9gitO7Nlomb
	 eEpcMHCX0YSpnt4ouMyTX1oTghYstB2a60HUunzmkbmKXHBzRX7r86t4hH6kmA/ZdnJhe
	 eNYzQ+rh3xE5oi1sm3t2lQqYu2zBvLOvaCm19hho803stngySdxQ0vr2Yr+/s4snl3WiW
	 o8l8UjCXeuZ+S9wVgESVpHolpYAJLo/uE6q+lPZ744PIIUYP/kGSAZ4yrobUweYV4Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264483;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=OVbVIqHNkqPJF7MHlAvnkH9Ed1CFMcQuS/leP1qPa5o=;
	b=cHoPujVzwDONpya3624FfQCtWZ6hWAQLoyUue9zGW3i3wKM9s7Fus/PKMy9wGHNj+epC
	 v96kUqbWKAf2LySvQSyub2dzbkPUylCxbUQF0fFJpz//szlMPXp/y0WfEsHjwQDAObooD
	 jrUb6Eq9OrSdj30XJhQWG17kEhKmdJnoHe8KYZMlM8DLnC8Nu9Lii3vA+3VwEVP7I2uKH
	 v7G9wvziQADZBRZytYUtM0e2HM81MVGgOZAtlEGwUXWUuD8UqX8AsLe6fkmTtcHrQNnYk
	 0BD6Q1teFXDeyvJn8t785sr3b4h1CJLgwZE3g52sPYIWy0ipgyk1mdJzrAyyYmXDe9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmpxchg.org;
	spf=pass smtp.mailfrom=cmpxchg.org;
	dkim=pass header.d=cmpxchg.org header.i=@cmpxchg.org header.a=rsa-sha256 header.s=google header.b=Ppy9KaER;
	arc=none smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10ABF606A687
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:08:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10ABF606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmpxchg.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmpxchg.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cmpxchg.org header.i=@cmpxchg.org header.a=rsa-sha256 header.s=google header.b=Ppy9KaER
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b315dd057bso18708197b3.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:08:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cmpxchg.org; s=google; t=1797264481; x=1797869281; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OVbVIqHNkqPJF7MHlAvnkH9Ed1CFMcQuS/leP1qPa5o=;
        b=Ppy9KaERN9YBu8aW8dU3h/noi9tos1NWIm1asIGzcmd6igIwiw3g9psEgpdByMUQsK
         xcjzQhjG6mxtrBgP9x4v78MYbOEpnzg2g0+ymPtIRyyhnDEtIFVwt41hseWoUfoZNaTg
         4IryhyVsg0d0/E8p9SZdsEUXxCQP56INVmq1Cwk1J7GagTdxWJJ57Snh+nHRcpeYDBmV
         OnytJJ1qH3QUUJJ7tfCc9Ooh2rUimYvLUxfY7DCrGVlxzJVhQzgS4hUljMrHL6DS5GTK
         aHNd9kvUXjTkKyqmNLe5u1QlU3TSDgM3NdUCjzsPcJzqJmHeYjYbFFe1JFKcc4yR1wDs
         IUuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797264481; x=1797869281;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OVbVIqHNkqPJF7MHlAvnkH9Ed1CFMcQuS/leP1qPa5o=;
        b=u8kDFzRlo8YAS2G+az4cxOb22vxBuSqYYt+masmtYjA60JR24TGBzRorWGqOOfK/NE
         AZY17XewnwaMLa5Dnf1G+rbs5DNB4iWtpyzTOFjQtP5r2RppHwblfrZu2yjwOar8zEsD
         kmUUsN5BRPkKOzfYUApdgh/TpTufO8l+loil30nyzRXgeUMAlvj3ftz9PePiF0mhFcvp
         xNlX4qpXNUDXJWwvOJ5YovZQ0lqW7NfZk14zx4ejMJA1CvL5kOxQ6WVnSisxciERtY6I
         mOkBRuen4LeZpHMEejswvRfiugfqoNXqG9GhxCtMVtatIm3GyT6iO3y1VH9X2d6kRbAq
         ZZ+w==
X-Forwarded-Encrypted: i=1; AL+hErHpVE7jS6cgBklyhZ+MHfDh+BsLApS/fNPnP9GM5z0xh9me7366dKI5GIp7Qh4eM9LS2I3STFaMMp5HCFE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdzeJoI6b6iDRla6K3I6sWFAQwXaxPITa2RH3bUibDqAJOHZT0
	1/QnSh5gX7zGDCYfANLkDYalbMROip2iJZtHlat4QcVSXB3P5nGDX415ik/2WvSuyGM=
X-Gm-Gg: AZFdTZdInMiDP5mH2qP11kdQV3W8/xWSJgrgZJK+RRxtklrq2NRPetFC6nPTACtr1S8
	mthIyxbUozSq9HOH6q85XQi8eJ/g+EkA9xQIVsXGduTNmGiUW2hqY9PmFXejh39h/L3LFhOMHwy
	d2CW9S5Vpta0ojvjo+JAH4XME7qUrGamxOApUAtouiokpdS7OASn8C0I0RtVYwJtxmE9kMqlpkB
	5awgIN8JizYBlUC9c+qvAbMgr9g9ibVzznLmWnJT6XWU8F1ec1Tq5gaD6i3FyykybBKldMC5mBR
	n038dOMpNhfr6nb8IjxyseR9as2CK6KQgfC5odBbun1Qwsgzruk7rxcChTTyRVZs634kbopcN4T
	J6CkNMdZ8MgvC9gSGyYclXbYX5VfII6Njd0iQmNU6qe8mO+TIxNX1iRl1pzKQPF3L441PW46ydj
	twxImqSrIoVjUQzINlbQ7+UgE8lbvvefss/FKYHCG2skOA0gA6B7qau+Vjr9eosbksxZcCV9qNb
	O92b/tXtyhdZ092e4s3YjZvYwkHC6sUiqpcgX17ZzbTRlqkDb2CehW+3Wslcc6PPMlZTX7ZkGM4
	VMD5L3/QsstBUQosNTqb0TWnUBDbrE0zlc8YXiS5B5c9P6JMaNz5krVCe/V27CzTSjVBLw==
X-Received: by 2002:a05:690c:8011:20b0:8a8:5c3d:903 with SMTP id 00721157ae682-8b777632250mr19529807b3.62.1797264480849;
        Mon, 14 Dec 2026 08:08:00 -0800 (PST)
Received: from localhost ([2605:8600:200:dc6:365a:60ff:fe62:ff29])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b77b813cf8sm26991637b3.17.2026.12.14.08.08.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 08:08:00 -0800 (PST)
Date: Mon, 14 Dec 2026 11:07:56 -0500
From: Johannes Weiner <hannes@cmpxchg.org>
To: Chris Down <chris@chrisdown.name>
Cc: Suren Baghdasaryan <surenb@google.com>, Ingo Molnar <mingo@redhat.com>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	linux-kernel@vger.kernel.org, Usama Arif <usama.arif@linux.dev>,
	Chengming Zhou <chengming.zhou@linux.dev>, kernel-team@meta.com
Subject: Re: [PATCH 1/3] sched/psi: Save IRQ accounting a trip to the clock
Message-ID: <ayAUXN-mIOVMDEbg@cmpxchg.org>
References: <cover.1797236338.git.chris@chrisdown.name>
 <41471f8579793fbccc090038c49cbe848c533a76.1797236338.git.chris@chrisdown.name>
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
In-Reply-To: <41471f8579793fbccc090038c49cbe848c533a76.1797236338.git.chris@chrisdown.name>

On Mon, Dec 14, 2026 at 08:20:43AM +0000, Chris Down wrote:
> psi_account_irqtime() runs on every tick and context switch. If IRQ time
> has passed since it last ran, it reads cpu_clock() and calls
> record_times() on every level of the hierarchy before adding the delta
> to PSI_IRQ_FULL. This is a pretty important path, as we can see from the
> prod numbers and attempt to improve this in commit b0bc1c75f304
> ("sched/psi: skip irqtime accounting when no new irq time has elapsed").
> 
> But as it happens, the IRQ delta comes from irq_time_read() and goes
> straight into PSI_IRQ_FULL. Or that is, the call to record_times() only
> moves the elapsed time for active task states into their buckets a
> little earlier, and get_recent_times() already adds any elapsed time
> that hasn't been recorded yet.
> 
> As such let's drop the clock read and the call to record_times().
> 
> With two tasks pinned to one CPU passing a UDP datagram back and forth
> over loopback, each in a cgroup five levels deep, the median round trip
> on an i9-14900HX went from 5215 ns to 5112 ns.
> 
> Signed-off-by: Chris Down <chris@chrisdown.name>

Looking closer at the history, this was never necessary as
PSI_IRQ_FULL deltas have always been sourced externally, never through
the test_states() and record_times() machinery. Probably just pattern
replication that nobody picked up on.

Reviewed-by: Johannes Weiner <hannes@cmpxchg.org>
