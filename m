Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796400925;
	b=20ybAjGsYP0uH1vja5GKO8BmM/H/SADcv6eaahIP1SGcnfRhB/QCZvHzTOLfJuFZgtCQ
	 DaqSVWO4vj+E73kihKEMpH3i/NnI6XI1FeoV5phXxSRxQXAWmhHM6+e1TdTPWXUWQzkre
	 3SPquVoaMQ3rzXO85vOKt9RxvZb6g9CcmKl08P+c7kryVapWKBNODm1dWH3/FR6fEpxNz
	 WcZGpBhdZL41vLY8eqgSnn26nSFTuEAsu9UW5tIx/jV6ITeJV8K5VF3PeuOW2/TvRSCgv
	 9lRSV2ETZuEdIMmoHkUpaVweH9XeMhRyaPzocEJK8fpmwUdaAiDegWdKS5jgIktJieQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400925;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=z3RyWOZKScE2kBNw1ToiRBWTeQjP5GuwVdbJYV+c2mo=;
	b=0Gi7A88R7GD5MQ36kBoFJNos/fndEauhQf71N7vq/SptyWwCytfIp6+nw7FLUh3tz0lU
	 DzneDeYhE7HSMi9K1KKlA6ZIqDvOFjzV96nm2GTg1wAv5zeRz+UH68MHiXpAKgPbgxN/A
	 MnD2kSOpcOtmwAJJsa/L3fAdDPutpv2wp7f9N8I69mpz41Wvg1wDE+st+dIexFmFZIT0R
	 jE3C4Iroo+4nI2v9YYHs3Ch7CZCAd906W6CuXxGLhZPoShZ0EshJWrgj4XWJpz6UtLIJd
	 zWGAR655pGcr72pajN8uusi9dWyxBKrfUM4e9zuBY4UAlOmWeFMCTsxGUUczt25dLLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U7a1jE7n;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC01E606A333
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 16:15:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC01E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U7a1jE7n
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-3869f03af6aso1414276eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 08:15:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796400924; x=1797005724; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z3RyWOZKScE2kBNw1ToiRBWTeQjP5GuwVdbJYV+c2mo=;
        b=U7a1jE7nIOi1Dedb2fP9ppZiEMLbTsfHQEbK4iIYrY5FqY/SqGRzDewM34qw4zfwrN
         /rbs7wqiFywsA7Kzr/jc1Y3XR68xzPj1ly9xZGypFYuyRZACGbSquqfOKVM7iKM8fahZ
         kI5v0fZgiUXNoZNHapyAMEwYQ9g+d0slXLhVANTdgIxXw4i4P3/EU8uRK54Nnjr4/riA
         l298hdLnrdZ3foeQBrZCWeRDf98QvSgG5xVtHGSStnGgdcHPlu2QMEpra11gmUmt6Kz5
         hO06Ued3XRShDzl34jKo3FC2HKOVF2zll207b0zEIo7QgcaKoWSAY4YzKMY3nnLKnryA
         /HtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796400924; x=1797005724;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=z3RyWOZKScE2kBNw1ToiRBWTeQjP5GuwVdbJYV+c2mo=;
        b=G3nEeYaTAtZK5V27uIP2AheY1+inNMNeGa3OcAd6eAEE5bQYUgt8nuSZ+znlKY+fb8
         5/8HNuND12aa0jd4Nbb+Eyb7Ft9gTkCKbjEOlbbl8ApOb7CMYtAs+Pw0aAb49EIlIG9F
         sKNrVZe1Oellz0cXqxlo7PTsLpscT0hvQ4ZWY9o7SOk463fGEg40qelH2fa2zdijd8cO
         rTUprbMwsErn7HVZdIDj4LF+T5bS37GEA1si794o5Pe10NmM/lTnJLZSYntDvp0zI/aA
         Y0HzCH79d+cw7AdGqfKpkULbap5/I/VNchIGIYCKH92ST2AkySEmGu3ZutVHiRo5k6s6
         7khQ==
X-Forwarded-Encrypted: i=1; AL+hErGTKlpyAqg7UHKpprr2jKOwK+1UUUcMBVJnBl/eQvPHjqTToW4E1AwnVkLhktkz9zsKfs/QdpA7oRTSYaU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqH8ZuKUjQ04blv9Q5D8wKu1x/bqb4zy5yDjt/3JyVJnSi0Ugd
	liWuESoW5YpJdHvjPRQi1LB0bAL/art7C3z66cBVndZKD8D7eB3jLwf0
X-Gm-Gg: AZFdTZdqz9+n+Nra0g/KEmqPJ3Z8WyzpCi/LstziE/ilQzKTKo2GliyDfBpNxTpubyF
	N2WE93lVB/UU7QWdcEjTHVZcpubr5sLz8Ugx7ZU3hr4R38FdkE+xHTaRrvSvjKQF9WPn70idcj9
	1HDqLFjEFV09ylyjGcj/am7IQkfc78t2QSHMwh5FWYOrandmyVQid++Sct7mXRAeRlBijDZ9IRC
	IGfudXWUeSNWHho/9LkYO/U4h0aGatPBOgiiLIzot0kzh7EuRvHH+lGKmVdiX0FLcyRXWfYf7a8
	Yk7kruYQ+uqf4rXudZs824nzem3lBYykU1HS2zyik0p1J4KqJJP94MpcVg+0X1pXL8L2a23+A2+
	f3WBLS8LUDB0Kts2oJPmE/hKq1FzCgftLgcZVFp6YYrPDVjTLNA5ZJymaFCXclFB743HqyXOE2E
	mrhR4heBct+vu5X3Pd2E789TO2CirGFaECO4Uopy+3e60GL138vng+f1jRwON8t9E4795ksqnKd
	prPk6LpyOJNBNwOqVJN367D9xsLL81+Q0dvlGzg5DqYifWkGNBpJaTSyyp0BKfIzNr3m4YfBSOP
	95seKvHO9x8aJBXFJ5T0Fiq/HVd3W5BdpZZd5MlpGUS1t3BBg49x4m+D9ZWIQeLP9yQe
X-Received: by 2002:a05:7300:c00d:20b0:385:7045:1736 with SMTP id 5a478bee46e88-38742da913cmr5610275eec.19.1796400923668;
        Fri, 04 Dec 2026 08:15:23 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5c89sm14258769eec.18.2026.12.04.08.15.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:15:23 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Andrea Righi <arighi@nvidia.com>
Cc: Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>,
	Changwoo Min <changwoo@igalia.com>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Shuah Khan <shuah@kernel.org>,
	Kuba Piecuch <jpiecuch@google.com>,
	Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>,
	Hui Su <sh_def@163.com>,
	sched-ext@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH sched_ext/for-7.5 1/2] sched_ext: idle: Don't stack a sync wakee behind a higher-class task
Date: Fri,  4 Dec 2026 16:15:15 +0000
Message-ID: <20261204161515.598479-1-hang.zhengyang1010@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <axLiLhjAB9KwpVjp@gpd4>
References: <20261120-scx-fix75-v1-1-254f782ff9b0@gmail.com> <axJk5TQEcU73dz8O@gpd4> <20261204122324.579433-1-hang.zhengyang1010@gmail.com> <axLiLhjAB9KwpVjp@gpd4>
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

Hi Andrea,

Thanks for the explanation! I'll drop the patch then.

Best,
Hang
