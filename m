Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797633847;
	b=aboxdnuowi9Fn1R9eaAyhH99L/50NXpRMZ8hWzlFUVBUyK1epM34BZOikgWB8GPgr9qG
	 4j2kLCXMsTpNpTDS1EiyUU8ULGlCmvpQuKEn94BhuRDvDAIYxMS3ZtUA50SvgNc4Fiqzo
	 dmc9VPGIp3oCsJ7YNX+x4cKWTqEuhfGdYaU4ix4P3N9DAnILBOLPuuYKTmAP5wrZdqThD
	 hVuygZeQdEQafCzqAmDg3SDvY51j/0vTuyhjee6RKiE9xX/Tadl+ZEDDq3JUIMrpWzrgd
	 eSXr8rypcePkzkXeXxP3k96TWnBWduw54q32Hw/ALoMDd8KZSctizUlEqYvEspcXZaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797633847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=SmL4krDcRUyHMVHtb6qCXBZyJyY+eX6C6BCw/44jH2o=;
	b=FNJaX7QuerP849eJL25zs2Yxh7Ccoa4d3NLcFY5wkz8bo5yIXkwbolOiM4q7ZbDN2OuX
	 mhBCND79GzHiFpWX3X2zdUWgiO/fUFvQ63Uv1TUu0wmiBfcONnhjsAus/HYCveaoP9gfA
	 YAiy+ldkno4PovTSfpr2kUCeAtjUrbiwsGn41D/f9XYvraCZgkWJqURphLG20d+/nikt1
	 2kJdtH7FR+XHNhJ83ptKhJAHu2sHoiNHWoawPnyRJPa/RXcHfNo8Xt9Vy+LjECLraB2ug
	 GLkLzr6SYR5IxOQFEoYCmxEFCTZpbtbY62qvYVJiXyv3aeFoyyuDmXtrgq5/nMzLEjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YBrco8Cx;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D603606A338
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 22:44:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D603606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YBrco8Cx
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ec5c465e29so127626f8f.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 14:44:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797633846; x=1798238646; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SmL4krDcRUyHMVHtb6qCXBZyJyY+eX6C6BCw/44jH2o=;
        b=YBrco8CxERR2T9BUr3rlsdWdc1/uO4sZKAyQHUjPI88dmWgXGUeqERRLZa3G+n1Y0u
         Z1k2mYysADEnnRbSjtvuZuX3tdvhQxlFOzZHpcFX51iEV63It1d5T9+qsD4oIPwvKBLg
         MPZM4r7lyYcZ9+luknaWSbRjdi2IPqPzKca8YKaQMazBPfwejGYmVUc4XYx/t6enCrrZ
         GyplT3lkas1/L+6UMPclQdfEyy2bY68qM4+l5MI8WvR0XgwiPiq9u/AjlEey969uHt+h
         WYsBUqh+CuFtVoR0ZL3WEydNBlPPkmPHPqok2+/EgKtO2adJ05MVgJLZZ5+AA7Y2O3c8
         GegA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797633846; x=1798238646;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SmL4krDcRUyHMVHtb6qCXBZyJyY+eX6C6BCw/44jH2o=;
        b=J56pRvPHoHvwOlaAkBM33eUCnRfS5Mgv8FftPj/msBOHu05xYCJ6IqEMjjQoeRht4X
         sAlmwtMqNdyhtta+ArSafhGVrwX8/mYusJ8XE9lrGSrOd2cB/2j7K7FRAgOtj3hjYkPA
         ++Vpk0BeAvfBe2dNpejBOHIf0XGbVsdTM87h8+9DZ5rn/LHJYJ00pTF6RKWjPiDs5PDZ
         GbwiylN16+dK74TFbppoF21QKGux7z7oHzInXKVsy1g2hRz3TNzjpCxrNxUkXCrjvB6Q
         sV0+t8xZa4tcPUJCfzYq6GoaUxt2jt2keH2jB9Pn5WSOGY7W2dA87hv9Ox9LNVzf1px2
         xfHQ==
X-Forwarded-Encrypted: i=1; AL+hErHDeY1MHdBfHoOD2Dw/bLCDmZSHnv4N9Uw1QyB3nIeEl27URxHikgxQkDvcgk/gDuVW+sCT/tAfNZbCBlk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFz1G2ZTi5kiS0d+t2Pv1OPesN7Ef96twEO/9JedwUoebJbjrvC
	qnGO4/0377U512ZEg8PH0+5xji1ZvqqtefLpKsdJ2oed7GzPhaZT8enC
X-Gm-Gg: AZFdTZeIyoBgP2EzY7AeyONUOpH2k21AhUL+ttphGcZVMRF+5p6LMNWZkhwun/3COsR
	bNREWKmURVAxQgpcTFK/QArTACL3WDWIiKa3LAlPzsH0UBahENmI3n9UxOw52Gr9sN6eA3mYjBQ
	daP6yVmE3cAGVPEUkMcEFESaL9L6ef6hGZpNRKPBFJQawjUruechefeoMY5vTvbI4E6aiVTitJz
	ZARz8MvUDMB+pMfG93elHL8IivpmyWaRlmlcQax6wWFwdKkv5bjtuWLXKMVdH6qpi2aGEwN9J0f
	QlKkfBvk5+D9aaq3EMrBt9Fbgm4wExzoYrl+rGwp8zLjJA2tuNI4M74gKhh68VhnmEgbYfJTDnG
	S2aPkLIBGoxXMthUdtGAVXGwqqyDrjR4gDjHWelm0Hfm2IDfFYsib4uyP/PWCDHD4hjQTpMSMBf
	kagUcmu9KZelk/K04cg26DW3QXae0mvEnMsDVb4i14GxbAI9Z+PC+Lkornsriv5kSMMcGFtGj3Q
	xJSqb7sQm07j/GDMGIXVdZEHRPDjg565I6BrCukn3meecSqsBvqQb17ayjzGrniAqQ98UrtIX3l
	qv7QhmfsNxPRBshHh47ZanM4eAKRwu2hXq4Ps0xPhlmze+TRbFdAHb+rNHI+IaTRO3g9eQytEDC
	QK59+j3/UPfDf/jNSTpF4ACg=
X-Received: by 2002:a05:6000:40c7:b0:4e8:dadb:3c27 with SMTP id ffacd0b85a97d-4ec1e611150mr12594922f8f.5.1797633845657;
        Fri, 18 Dec 2026 14:44:05 -0800 (PST)
Received: from scheduler.schedules ([85.100.68.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb41f07ccdsm17400967f8f.3.2026.12.18.14.44.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 14:44:04 -0800 (PST)
Date: Sat, 19 Dec 2026 01:44:00 +0300
From: Kayra Cizmeci <kayracizmeci@gmail.com>
To: "zhidao su (Xiaomi)" <soolaugust@gmail.com>
Cc: Peter Zijlstra <peterz@infradead.org>, 
	Tim Chen <tim.c.chen@linux.intel.com>, Vincent Guittot <vincent.guittot@linaro.org>, mingo@redhat.com, 
	juri.lelli@redhat.com, dietmar.eggemann@arm.com, rostedt@goodmis.org, 
	bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com, 
	linux-kernel@vger.kernel.org, lukasz.luba@arm.com, rafael@kernel.org, linux-pm@vger.kernel.org, 
	tj@kernel.org, void@manifault.com, arighi@nvidia.com, changwoo@igalia.com, 
	sched-ext@lists.linux.dev, qyousef@layalina.io, christian.loehle@arm.com, 
	pierre.gondois@arm.com, sshegde@linux.ibm.com, elif.topuz@arm.com, 
	qiliang.yuan@linux.dev
Subject: Re: [PATCH 03/20 v4] sched/eevdf: Reset lag at wakeup when prev CPU
 has been idle
Message-ID: <ayVhnDvtQ9_dt1LH@scheduler.schedules>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <ayKY7iNsNdyvJZuC@vingu-cube>
 <ayKdfqM1CY_RKCeT@scheduler.schedules>
 <ayPjyQ4cCiAp3t5e@scheduler.schedules>
 <20261218034436.1221943-2-soolaugust@gmail.com>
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
In-Reply-To: <20261218034436.1221943-2-soolaugust@gmail.com>


Re-adding the CC list. It was already going to sched-ext, so it wasn't
private anyways. Sorry if you did it knowingly!

I'm writing this while my left arm is broken. Also I'm sick.
So this mail could feel a bit weird. It's really hard to write
things with 1 hand...

On Fri, Dec 18, 2026 at 11:44:37AM +0800, zhidao su (Xiaomi) wrote:

> On Thu, Dec 17, 2026 at 03:21:44PM +0300, Kayra Cizmeci wrote:
> > I don't think so. If the original set is kept. And again, if I'm not
> > missing something.
> 
> I measured that this time: the throttle-time snapshot against the set
> after tg_unthrottle_up has re-enqueued the limbo list, same tasks, same
> run. In 25 cycles the final set is never the snapshot set up to a
> constant shift, and the relative order never survives - equal-weight
> 0/13, unequal 0/12, e.g. [-148899, -163351, 702750] ends up as
> [8411, -1870, -1870].

Thanks for testing!

I tested with 2 tasks on top of tip. I'll call the first one to get throttled
TA and the second one TB.

TA got throttled with lag of -1514812 and with a weight of 1/2 (Because
there are only 2 tasks, we'll count it as 1/2). Then TB gets throttled
with 0 lag (The lag before TA left was 1514812) and with the weight of 1.
So TB gets unthrottled with 0 lag, so it at first gets equal to V.
Then TA gets unthrottled. We do: -1514812 + (-1514812 * 1/2) / 1 and
that equals to -2272218. Then we do V + 2272218. So the new V is 
((2272218 x 1/2) + (0 x 1)) / 1.5 = 757406. So TB's lag is 757406 while
TA's lag is -1514812.

Well in this case there is no problem.

Because when we take the weighted average of 2 numbers,
the weighted difference between the average and one
of the numbers must be the opposite of the others.

Complicated math stuff apparently...

But with 3 tasks this changes and now there is nothing to save the
difference between the weights that changed while throttling. For
example with 3 tasks the first one gets 1/3, the second one gets 1/2 and
the third one gets 1. In that case nothing saves us because above
wouldn't happen.

So in any case, most of this is from the stale weight. And weights just
can't be equal just after tg_unthrottle_up()'s limbo loop. So your tests
were not on equal weight.

[snip..]


Cheers,

Kayra

