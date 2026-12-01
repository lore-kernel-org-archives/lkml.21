Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796085351;
	b=bHLIRng74dsW6/mxAj59+QP/cBykN9F1Mk2IH+L1vEXihl+iz8V7Izym3ySVLKc763ig
	 P1h8IvAL0YZ9bgKbFZak8idOAcom+1d3K4ZdXHc9HNcJVTY13SVKHHU6GpsDd4CATlnnY
	 sfld5vRTNE885JyfOl2ZSXtmvQh8HxaZt76nGBDMBygv3P0Ft4aj3vmQr6SJwjwIsudnj
	 WuYFHw6zRj+BKGqpd/gG0YkWbabYIFDpbEQf7MuWZiGNFybQsl4ZRe46KkvuTYvFwTQ1u
	 u77kTrPc/0zcTsWpZVaEAxOEZp/ppQsiWAblVKwHS9ck6veNbiAfGO2jy5cg4Txh0Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796085351;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=cMSRGfuCFCLv0nqNmMUJAigmNbr8shHQr/ft8TFA7RE=;
	b=nHUchi+KO8izoWBe6oCHZ7QIGlSOuMXdSyScySVwKOmseLBs+efoWIq4Ck4v6XiXteqf
	 eemecSQfuK05TLQD59myALrU4OxHcWoRUY17CYoQeAN6ne7B6Ew0tiLLICeJgZT06LGvc
	 vZ7cpQPevbLrGrCisQcJFowxPWymI5x8Au/ZZAuAkSj0AydbDdq5T1PNBlQUF0zBS+ZXC
	 n/wqI7OD2v4LcC5qI62FSeYrfKZguv38eR6+oEKxHVUL2AJAQkgG/C+dSD/b/DxZjuyge
	 X/v/cjuE1SHiRWlHMlm+uQUCRZAr7pzDiGk/zSmJeZHtDWLVWNqNk2nw8Mg1gmbZlmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=layalina.io;
	spf=pass smtp.mailfrom=layalina.io;
	dkim=pass header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=CNps6E0L;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C93C606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 00:35:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C93C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=layalina.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=layalina.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=CNps6E0L
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so65644455e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:35:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=layalina-io.20260707.gappssmtp.com; s=20260707; t=1796085349; x=1796690149; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cMSRGfuCFCLv0nqNmMUJAigmNbr8shHQr/ft8TFA7RE=;
        b=CNps6E0LTS6T9FvWliFQg89w+YgY4bAb/CeHW3zNMV1djXyvrlUZx5lE0qb63QmJg4
         YMKqB+/IKO2sB4ldFn03X29BlEwMPh/C5sb/+vMLjIkE1l1xB5Ec+0detcurLAsngyyG
         rRHYuMlbEOcRgofWOw3FhOGUuBKFBeHVltyMyTJL51IprSw2JJQivH8K0IdGt5SYS1+7
         bgCfCxAsXtiOtFnYHSxWIS/vM++0RZwINbdRm6Zxd8j46GvznZ5dXN5Drielvd1aE26d
         nyv6UWgfMqxonNSqBaFdApes6kR0F+qn8cMUxM83SwyfDmjyVU5/LGzUrzjL+HNpDghC
         PijQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796085349; x=1796690149;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cMSRGfuCFCLv0nqNmMUJAigmNbr8shHQr/ft8TFA7RE=;
        b=bX6rfQ6kQTdbr/4Ujuvf7wmtxgc8RtQFtBf6pWQRCFvhL2r/SMeBzn1WeTMf0EqGVb
         6BLuxZe1iH0WBYxrSI9wcsSks11/YfW0ofTIofVvI8GVczNlzLyDNsnRm9P/cBHNpUzv
         3mHSFl1J0Q+h72/Hl3iwQsD069Ev/gRLQftYsij8tqBRCOlxMrIXQ3psNRGz6/slRU0p
         5AlMeC02jxS3wjcRYw5h62kFmV2JBjCBf8XsmetJPJUxzleH1iQmjdeIQjGSX8rnZ4hY
         bvJw+lD1JK0f1+e0nUB4yhRmE0t3ZDzbzZvCck1lhDb39gfRDuN90mRV8TbYf/b9CyrW
         tGVw==
X-Forwarded-Encrypted: i=1; AL+hErGerPzVSetG49KWH07LMHg6IF3/UpOfPS+77EzTJDPsAtEOymd4iQDtOjKUhCn3mb7QkqgGthb2c8DeO7I=@vger.kernel.org
X-Gm-Message-State: APuU4Z9PI+/YckNu2Pr0vfo0/IreYJJedBRQ/3dnEXUZVC/IZmQVI16A
	N8cbhmZMKEqiCaAk+Y/pAgiSskzZaFuoOxK6G8t1UvEi3RTtA7t2Xo+QqxudFrgm5Eg=
X-Gm-Gg: AZFdTZcLpqFWxyJv/SSJ8vR3w8FC1qEuEBP39IhokJIdRKhcWxnq3jUPwxInIev1NGg
	9T91JyFdk9ShQAkPra0pZrU3KL63AEJK10QWB1WAFMEmDz3i1+57TrKU5ONQS48ighp92F7fIBO
	7/7Y8fHimTcE2SFqkRekM/Sbw8hQg7BkHLtAqNHP1v2tfAEdiOCTyO4VqkdaAyr3IPolv0nXFCD
	kUXet1pikMjgNdJYowwCBU3FQy9GHJ8qw6ouscm/PYdT25BoGp9DI3GsgJX6sxCMeRKWGMiUSbA
	35GZ4SzFpiNoBtTNF4vWx/M/JhNs0U70yVlgzfNU9r6HSMP1006DygPjeMVvM9BSMtCi02pdjI2
	bJEDFgxA/yspRadQf3QVJu1t2VSmTEyshHo1RAfSQUdK4IbIu5xDs+odQa0+Ri36P1QzpFYmbrd
	oRgw/hRPN8isKGOBXB4WB7XSk9/uyOdQqgwrYJ4+Qb3MPJm6SlYIj0aqa9UVgxtRMILdeFMQEKo
	iEW6WlE1Wm2Xduxh93l9UB0Y0pqeO/mQOEbEZXKuvdSBGPpk/vRtVYImNKSzSIW2igoWdVnUIv9
	e/TjyoxK35Ylh6oIzN1HTJXKPT9MbK0eGwSgFbupnG51cNxt4/NpwnaazxL4Ed+lVqmL8cL0bz/
	T6v8t5c4=
X-Received: by 2002:a05:600c:3b98:b0:4bb:7033:c92f with SMTP id 5b1f17b1804b1-4bb88826810mr697976065e9.11.1796085348644;
        Mon, 30 Nov 2026 16:35:48 -0800 (PST)
Received: from aerith (host109-153-232-219.range109-153.btcentralplus.com. [109.153.232.219])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb85399d52sm910005775e9.6.2026.11.30.16.35.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 16:35:48 -0800 (PST)
Date: Tue, 1 Dec 2026 00:35:45 +0000
From: Qais Yousef <qyousef@layalina.io>
To: Li kunyu <likunyu@open-hieco.net>
Cc: Ingo Molnar <mingo@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	Vincent Guittot <vincent.guittot@linaro.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Viresh Kumar <viresh.kumar@linaro.org>, Juri Lelli <juri.lelli@redhat.com>, 
	Steven Rostedt <rostedt@goodmis.org>, John Stultz <jstultz@google.com>, 
	Dietmar Eggemann <dietmar.eggemann@arm.com>, Tim Chen <tim.c.chen@linux.intel.com>, 
	"Chen, Yu C" <yu.c.chen@intel.com>, Thomas Gleixner <tglx@kernel.org>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 03/10] sched/pelt: Add a new function to approximate
 runtime to reach given util
Message-ID: <aw4V75fQc1qAHb7s@aerith>
References: <20261126051429.14091-1-qyousef@layalina.io>
 <20261126051429.14091-4-qyousef@layalina.io>
 <e64956eb-393e-6fa7-3351-acffa4ee779e@open-hieco.net>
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
In-Reply-To: <e64956eb-393e-6fa7-3351-acffa4ee779e@open-hieco.net>

On 11/26/26 18:50, Li kunyu wrote:
> Hi Qais,
> 
> On 2026/11/26 13:14, Qais Yousef wrote:
> > +
> > +/*
> > + * Approximate the required amount of runtime in us required to reach @util.
> > + */
> > +u64 approximate_runtime(unsigned long util)
> > +{
> > +	struct sched_avg sa = {};
> > +	u64 delta = 1024; // period = 1024 = ~1ms
> 
> Would it be clearer to name this period as the base unit? A delta of 1024

Yeah period might be a better name. Delta is the usual input to
accumulate_sum().

> corresponds to one full period:
> 
> u64 period = 1024; /* one period = 1024 delta units */
> 
> > +	u64 runtime = 0;
> > +
> > +	if (unlikely(!util))
> > +		return runtime;
> > +
> > +	if (unlikely(WARN_ON_ONCE(util > SCHED_CAPACITY_SCALE)))
> > +		util = SCHED_CAPACITY_SCALE;
> > +
> > +	while (sa.util_avg < util) {
> > +		accumulate_sum(delta, &sa, 1, 0, 1);
> 
> accumulate_sum(period, &sa, 1, 0, 1);
> 
> > +		___update_load_avg(&sa, 0);
> > +		runtime++;
> > +	}
> > +
> > +	return runtime * 1024;
> 
> return runtime * period;

I kept it a literal so that compiler hopefully would turn this into << 10.

I guess it can still see the variable is constant and do that.

> 
> > +}
> 
> Would the overall effect be better this way? Or is my understanding somewhat off?

Valid suggestion. I'll take it into account.

Thanks!
