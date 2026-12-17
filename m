Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521908;
	b=jb53k0KRXMEEd5Aqe/yhH5tVdzCWgkyH2yO27/rxTLJyd2m8g9s4a6jeCWS0vkaQ//30
	 wAaAG+jp3ZB5cfni5YMafSXbfJvffK6NJppaVjFE29r82fgy1RIzTmtm58wwRxGJUdZvF
	 su2Za3swWqP7uEvYsQ7LELcklmxNqzNRt2k8pKeyE9Aeq+wG9ygFdnTss5HIKO1WBdulD
	 Tj96CvaVVkPepcPXt1kFiglmCtQNcZpcYBLWplFVYvrk4loVqWJ4Qt9rTTjJzCUvX2/Nx
	 i9GYkhjEesXwVgUey0GeHzVx4xSZQ12wyH68ayOI/GsR4rz2vzJH2dIsKvWi/WM8ZNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521908;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qvWgs5l1VeOZf34rHpKpZIRo5AYC6imtK38dadyNSLw=;
	b=Ql24TzlhbaKT/pdK6Si/+hVt3S1LCs4HrDUa6aIGDbi/dEcgaTtbpO1Kq6XhSPVpb3yE
	 2oZPhTS7uVsQfXVDy474howHfRuvGm3r3gypaJ2K0uwO3ZtmG7HzEHjcSN6G9Dcc82OSG
	 jm7uoLSt0qTa/LAUFupY80wd0xWv73a/rShLWMJ6mlIRGdeUxWMid+4+oWD3Pt8RvNrrA
	 XfIp/luw3wYgAAZnloK7qZ9YJBOOxJ9iFu7y8MA3Entgbli9wSzeXm5okJSxyPOPNoZqZ
	 wYfUQiSN+27rcMO6kfibm9JBtED35Yrp3ipDEL/GljpzJD0ULc+T/LqTZeGquu0Wjsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IEQwd0iA;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8714606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:38:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8714606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IEQwd0iA
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f53ee71e36so5600575ad.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 07:38:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797521907; x=1798126707; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qvWgs5l1VeOZf34rHpKpZIRo5AYC6imtK38dadyNSLw=;
        b=IEQwd0iArTIzYLLvsXp0S4fnRIOyr2ODIBmUKyNLDXD5dYLgSU3IAw7cHKejWESzc6
         UJ61a5gvi0edACqebISny4wJ7SufPByweOsERiiNsqW0/n3EtfuvrH22QFyjSArI6hGT
         4lVjGfWFBv5VL1NctRJgmu+BddIfSiD3HfcIsJcJE6ysdN195gvrTaIWPhwv/lzuMoNH
         yliADwwsmAUsIwlnipIrEDrGiWwokfXs0nHPtkwmhRvbveYSD4/iqTjBEM1yABGH4brE
         ZKyrsBVjJ/Nne1dYCzT5cp6pYD7xEVQhkOUJQRZMWnLBYAsGwkYe8mgv6x97dVcOzk3q
         4Lng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797521907; x=1798126707;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qvWgs5l1VeOZf34rHpKpZIRo5AYC6imtK38dadyNSLw=;
        b=aAkE73h1aB7dnnL91p1qTzpJKPPhQZdGjqVxK9kQuxMbN++8S5KKcyEp0z8stxZxCs
         KTUG9ciQ7A1OVY+04tyQi4KiFlma2cu5KQkiiQec3m0bE2HR38UCVjMgeGAfNJDPO/kq
         1uGC6+NJyHYfkcbFvFOQI80+1zkE+2mKHFwnckQPTjb0C7ejbUwYMcYSkN/htKgS+coo
         9w5mOOO4UnyT7SKwL6WawKT2h3Si2yK+WIQ/JWbjq6p3o1qVE5iXgHSpD0uo1mvFeGDv
         2FyhLdKcHPZTGoQZ1wjzsvkVKFM7Z15K8XwmbwRyS8dA7JKZHUFOeYkynk9nSslQtcwP
         MktA==
X-Forwarded-Encrypted: i=1; AL+hErFNGRDdm1CQ1ZePrNrtpfrKwwGMz/pXlwLE5fKguMfl8IQZQTD9ksamMHWDhX0Mvu532zV8Pqlfooevs4o=@vger.kernel.org
X-Gm-Message-State: AB4q+uHb93xE5LO0YiQVJ427q1VKIfdKf4pt2XDhkfBOb9Q2mlGmZVz+
	OPpfPtHdWsLo+oPINuXqHekOFIQMy9Ct5dJ7cGnpQygZnU9BSEHX2Y4m
X-Gm-Gg: AZFdTZf5I8yVykseloajdlPQ4qQep3Dt9Ry+rxLEgjvyprh5ekHE3NTeT7g6/0HDLYr
	1ZzfTgMmlEfoLJ98Pqm16KuxD1xX88uDlBuuz3V2MbeXH6bNSKg6jwFxEI4ht5SfUt64f07EZ1M
	zWODEEVeWy7OkXCC/C30m+VoKSxyQo9dnnk5wOhToSNnz0q75WeJ9pXrel4qjBsklrvFLc2IBnc
	KN2o29gnHy+HyW3+S4jPfKaJrhjYJWPoGXCoVN97DYgZyyn52Ud/CWqJQoanuRqhdsbiasJ3bd+
	yvLVBgJjourBUMgywPvy0u7dXak0ZhNKmY9wd8EFtKtu++KIn8OuDMAJVB6vmSSmySV68HXLKSr
	y8eq9s5yS6hY700PIv4xY5enbFl9KoKfxUX9C5Ho4+0J+bLqhJ/mkJ5orQX3fgIbKDCF/7c7TSr
	hYYTNJ1FMvFD53XQEXdJhLvAiK3MfqhQcGUcwYswjKLTGYI80bIj5G6cbFdJ6/1n+xI58H0HbVc
	AVLgCmYQ0/13udItjdd1GvoL7c6QHMfJto9VaRGgudhDhve5kJ0qaelkfc5mxEFIJALor/5GoCi
	eFt1O0rT0CvwNCzV3t+IIRqMvGk6wF+ei7k9tRL6jAjkEKbg9i3mt2aPqVQ87hx99+ge+2loKL6
	ZrPQ5zeIOinlMksCth7u5ZikHTBED
X-Received: by 2002:a17:902:ecc8:b0:2e2:dfe4:adab with SMTP id d9443c01a7336-2f548eb86b7mr21667505ad.10.1797521907095;
        Thu, 17 Dec 2026 07:38:27 -0800 (PST)
Received: from mi-HP-ProDesk-680-G6-PCI-Microtower-PC.mioffice.cn ([43.224.245.226])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a293cbsm75897025ad.16.2026.12.17.07.38.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:38:26 -0800 (PST)
From: "zhidao su (Xiaomi)" <soolaugust@gmail.com>
To: vincent.guittot@linaro.org
Cc: mingo@redhat.com,
	peterz@infradead.org,
	juri.lelli@redhat.com,
	dietmar.eggemann@arm.com,
	rostedt@goodmis.org,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	linux-kernel@vger.kernel.org,
	lukasz.luba@arm.com,
	rafael@kernel.org,
	linux-pm@vger.kernel.org,
	tj@kernel.org,
	qyousef@layalina.io,
	christian.loehle@arm.com,
	pierre.gondois@arm.com,
	sshegde@linux.ibm.com,
	kayracizmeci@gmail.com,
	tim.c.chen@linux.intel.com,
	elif.topuz@arm.com,
	qiliang.yuan@linux.dev,
	zhidao su <soolaugust@gmail.com>
Subject: Re: [PATCH 07/20 v4] sched/eevdf: Add min slice check when selecting CPU
Date: Thu, 17 Dec 2026 23:38:19 +0800
Message-ID: <20261217153818.762639-2-soolaugust@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211141119.1442608-8-vincent.guittot@linaro.org>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org> <20261211141119.1442608-8-vincent.guittot@linaro.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Fri, Dec 11, 2026 at 03:11:05PM +0100, Vincent Guittot wrote:
> Add a new level for selecting CPU when select_task_rq_fair() fails to find
> an idle CPU. This last level compares the min slice to select a CPU where
> the task could run 1st.

Looking at the new rank, the busy-CPU case is still rebased into the core
tier:

	} else if (fits > 0 && task_slice < get_rq_min_slice(cpu_rq(cpu))) {
		fits = ASYM_BUSY_THREAD_FITS;		/* -2 */
	...
	if (preferred_core)
		fits += ASYM_IDLE_CORE_BIAS;		/* -4 -> ASYM_BUSY_FITS -6 */

An idle sibling on the same partially-busy core ranks
ASYM_IDLE_THREAD_FITS (-3): choose_idle_cpu() is true for it, fits > 0,
and preferred_core is false because its sibling is busy.

So with has_idle_cores set, a CPU that is busy running a longer slice can
outrank its own idle SMT sibling (-6 < -3). The wakee then preempts the
long-slice task while the sibling stays idle, which reads backwards next
to the comment above the rebase ("an idle core is always given priority
over (partially) busy core") and to the commit text that this level is
used when no idle CPU was found.

The case I can build is has_idle_cores set for the LLC domain while the
fully idle core is outside the task's cpus_ptr (or does not fit), and the
partially-busy core in the mask has a fitting CPU running a longer slice.
There the idle sibling is never ranked best. I might be missing a guard
that rules this out, but choose_idle_cpu() is the only gate and it is
false for the busy CPU.

Would keeping ASYM_BUSY_THREAD_FITS out of the rebase (thread tier, no
BIAS) be closer to the intent? It would still beat ASYM_IDLE_THREAD_MISFIT
but lose to a real idle CPU.
