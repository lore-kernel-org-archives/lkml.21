Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796239106;
	b=nxsGSVWGuYAMbt6CRn5anXsSDyQKcBB9oedEwlNo+geEVWWNq1BcXxlTHDlRVlDbHzHG
	 8/mD2Kp5YMeY5Bh829aBWcCGIhEvhqHap4b9olm5cLYCeMBrUn1e7N3Mwary4KGVac1WK
	 odAimPT6VAE5KxB2UQxqxqJHcytQClJh139M33komUty172+QmlE07el9bpxFqQxj0S9y
	 k8U1d8oGzNdqT9vAGZxU86LcpZq8Plltaq9KsFwLVHNWE0X7LXYaI7fNtdlmf5amyMcrg
	 jomcAfh9OUcnItpAjnnG2jdCLMcAhIsxTPENfvpz9ncLstJOeRbwOx4+oqfPXVolOTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796239106;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=32N8w1MJvQTGhte5hOJQCDoXrM4LHZ6nMXbtaCa1U6U=;
	b=bHzRz/dpelW0UL6/kEJ0z/cBySpAvFiD8R2nZUp7YarIKjTAsCr2K40+AVyEIxzM5LRT
	 V2RWYtmIPXNqt8gpPwax/kwz5TvoAFWJmxhWsXi0Mh15PB27EVwKPWuXFw4jmuXwzqec5
	 7bcf2uPPiFMYSxWi5ALcG9SrPM98xLzimFyMFFQPFeGGoC+rIJZHXdle4zRkoSeJz4PEq
	 g4aD3a2YwyEd+Gpodj8D+Z9m2lu3viFCJ5pRDtCofnEv24IHkp/q9ahlmvGNaG/xMr7As
	 qUQybblWn4if7KbGN9QQHMBykmxJdAflDaPddvF+aP/kQUOpw361m4zepaTwDUM5Akw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rVxHopa8;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BF20606A32C
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 19:18:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BF20606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rVxHopa8
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bbb0db845aso5159095e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 11:18:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796239105; x=1796843905; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=32N8w1MJvQTGhte5hOJQCDoXrM4LHZ6nMXbtaCa1U6U=;
        b=rVxHopa8bDdZW4kvwu6+dgeFXYLPpJlzDCh2sgEh/8TyFA68keZe/SRpzRLKq5sZFL
         PmZiwiRCYtzTjspRwbQn0UuIQPzfufAmtHX6Ua+MDTwe9NzQcCwcFvaPbrqtHCIx8dD2
         NuaSRTkuDZzc9WpBikrO30aZb5v7/yBrqbJVo9/fDDwqpT8ILCIKFhEHEZdXFSR+nSa+
         Tui53calU+6QKRcjBS3WAIBvaASSTzCy9ZfZvEi/muH4428yoL/2AgpfXR45MOnKL1PH
         sU2s61eYssDCIkh/rk/C02NDzcJRQTqb2HzXZX88mj/QtOzOELBjFB/2KGGOhueJ1q6q
         ffmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796239105; x=1796843905;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=32N8w1MJvQTGhte5hOJQCDoXrM4LHZ6nMXbtaCa1U6U=;
        b=cyiUd7H4nYOMfefTgHaH87Nq5r97raKaB5XyuAWKt9dnd8H9fLs2cLWwIUN+/6gu5Y
         aczAth71jPRQB2zSYnvlzznX7ULx/7fSaThdC+iSgbzWn+fr7wMxVczHrxwbPCe7pvNJ
         fnb1xG1d5Rrk8V1E0FOZWtAmZypPf1yqcxZXPgjl9inwTAmzZjqaI03Astvm91KdJBzq
         TMcXwl5j89f3Bvxrk+N0KywCrn8C3XHnJyoDeD9OrYnwd8K4AdQBCSNMLi/oAtyVJk8z
         ohO9ECeJwL0KImMQhRT/w3FbVB7dFHeJu0jM3N2QF2aAMn7lwKK+LjGSEOJmLS2y2JnB
         qJtg==
X-Forwarded-Encrypted: i=1; AL+hErEKpBA6nVRsnWWG2+4LftgZI0Y4sOeGcIdkBskQWsCSjVnC11cgRSIgdYzrB2bsi5NfoUWXk0DXx06nsMg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+SRs6qK0S308K/1xQoc/BjJtepRJ9v1yJDUOJenOg+0803k27E
	RzvwmEu3ywdrkEliY4QfIgqv+jsSoycjvrPs+mi98okjf8zizzkayLA7
X-Gm-Gg: AZFdTZcWtuFnX/J1mom4p04nz4T1hMMd+/hXaUpoj9H9raD8CgbqtzCg/B7Ys4SmT94
	+Gq1wCyQkQwtOypLeg+nMbc2ZAVFmJdw/weWYjRn+xWNrx1EBHEJzkOB1L8EZl6G1RkYjM4c64i
	BiC1Gtv65OeTv2q/iuIzxdzAUsdJxK2FB/+97S2uiJy2/3eRpRPMAGmoxDga8VrAWdN0uUmsT1i
	nNnH//y0Yy3nGTcquQ04ndpk46GLPD+XeV3LGBYbaoVx5oyBC5uksuLg5liPsKFNugkG15Dfj6T
	N1L7qtOKQ8Qgrn/4eYcRiTqolSoRIHJ3GphsXm8s99+E2NqU1QU6T1B+9FavRw9idDE92KqmTY5
	5go3xyd8y6lWyz9RaUSJpcBcVStPWBgzDISE/Ki1a0iOt1+p3ay3J3Op5XBGcjLwE3xQdEacezW
	Docw5EE3yUJxQ3P+6ol7uXOuHcdZU3X1S8BCUdc8zSHbyY61QW9yEOQulbId4cGc8HlWIUl8kUY
	qAkbUm1OYXyZFVtP2ykm5vBmiAh8Gn8Bs9rNNJA+gL28TReuku3ljm0urFLyOWAJYboZ7TQDcf2
	mRV+Is8wS5lQWrDBJf9y6N6a2DkC02OpnoFmHr2SWrm+FapyerYhcXbC
X-Received: by 2002:a05:600d:7:b0:4bb:a9f6:8bbe with SMTP id 5b1f17b1804b1-4bbe0d4a495mr248855e9.0.1796239104492;
        Wed, 02 Dec 2026 11:18:24 -0800 (PST)
Received: from scheduler.schedules ([85.100.65.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0055020sm15249685e9.4.2026.12.02.11.18.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 11:18:24 -0800 (PST)
Date: Wed, 2 Dec 2026 22:18:20 +0300
From: Kayra Cizmeci <kayracizmeci@gmail.com>
To: Peng Huang <penghuang@google.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Will Deacon <will@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Waiman Long <longman@redhat.com>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	John Stultz <jstultz@google.com>, Suren Baghdasaryan <surenb@google.com>, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, 
	linux-rt-devel@lists.linux.dev
Subject: Re: [RFC PATCH v2 0/6] rwsem: priority boost for holders blocking
 high-priority waiters
Message-ID: <axBeZylFHcLfAt1u@scheduler.schedules>
References: <20261201062738.1047159-1-penghuang@google.com>
 <aw8ixo21YMqkLQe9@scheduler.schedules>
 <20261201211018.41673-1-penghuang@google.com>
 <axA_8qPG-WBr9t0l@scheduler.schedules>
 <20261202174912.648822-1-penghuang@google.com>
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
In-Reply-To: <20261202174912.648822-1-penghuang@google.com>

On Wed, Dec 02, 2026 at 09:49:12AM -0800, Peng Huang wrote:
> On Wed, Dec 02, 2026 at 07:39:16PM +0300, Kayra Cizmeci wrote:
> > Can't we select one of the readers as the owner?
> 
> I thought about that too, and ran into two things:
> 
> With a single reader slot, overlapping readers slip through: if reader A
> takes the slot and reader B enters while it's taken, once A unlocks B is
> still blocking the writer with no owner recorded.  We'd also need extra
> sync in up_read() so the owner task can't exit under PE.
> 
> Keeping a full reader list on the rwsem lets us hand off to the next
> reader, but puts lock/list contention on every down_read()/up_read().
> 
> Happy to hear if you have a cleaner way around that!

Nah, I don't. But then I'm not so optimistic about all this... :-(.

Look here:

TA waits on the lock that TB holds. TB has a weight of 1, while TA has a
weight of 99.

Now TA wants to run early, so it needs to donate some of its time to
TB so that TB finishes its job earlier and TA runs earlier.

But you just raise TB's weight to TA's. So now there is a problem, no?:

TB runs on TA's donation (weight) but TA doesn't pay anything
to make the donation. Normally on Proxy Exec, TA would pay the bill.
While here, TB does. TB is running early because TA wanted to run early,
and TA was waiting for it. If TA didn't waited TB there is no reason for
TB to run early. IMO, it doesn't makes sense that TA is the only one
demanding this, and TB is the one paying the bill.


Thanks,

Kayra
