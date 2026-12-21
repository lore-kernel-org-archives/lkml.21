Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797872211;
	b=ZSX75AJuxSaCsZEiqCEA8w0QqArol01DKhge+qJzI2XvewZfZWubN/NRKIFIve5rIogb
	 IUXUmnxAp7zQetJ1e46noCqcUjUB1u39kSXIXrxsIMPKC4rDlygWwI4QHC5hRi2Xv/U6G
	 w1tPvh5RYNtyheGtiTicTVqOTgIfYCXGFMSFgKbtZxbhFhis0dX2Ck/mmhgI0JugWWxtK
	 1/cg+4wRZhIS0CTv5RfJVR7jKF7LTwKbairJt3yqmzEncuVG0zw33hmSBQ8Gl4ftVtGW2
	 VsQeuUWHLGYNsNOKvDTmr8/JR0ztLMvv5mZaiGXIt4MmFtQETeyJhCQYR4VjaFiU09Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797872211;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:From:Subject:
	 Cc:To:X-Mailer:References:In-Reply-To:X-Last-TLS-Session-Version;
	bh=aiBni1oFdMbQi3v4cOjeELuTCmbohEyFmWLb0tG5hfU=;
	b=1AiALMA/F5e3zblsxzWVt4YYtsOmYQiO6iyk283Zb+bSXmc6tNuLtUQhAJ4y2uEeeySD
	 LLYvfYCqvRc3AdQkmWhotmeCr3iJma90PEqanX890PqzBh1uI1I8YFmpBxiuP6+wEvKHp
	 IRcxvIvQjNcWmG4BPP03QxqjUOzO7ohsrELbI18mQjPx9xqsdzBC2dKVePV+xm2YIUzSQ
	 9XdF9MI0aLDQfpxoaEpGCrNyEqcv3usmKIPgJH/poFTsknCkFAPKZTYyzthrP6ozSeEYF
	 zdsTmbC9QWG65NVNvJgwdQRim1JqsAjT9G72vyzCA1iF3Yj3ZDHCbCmAgwEoiYm2p/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Wnevrggo;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0377F606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 16:56:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0377F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Wnevrggo
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id CED1E4E41A76;
	Mon, 21 Dec 2026 16:56:48 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 8BEB860360;
	Mon, 21 Dec 2026 16:56:48 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B7507103C1A6A;
	Mon, 21 Dec 2026 17:56:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797872201; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=aiBni1oFdMbQi3v4cOjeELuTCmbohEyFmWLb0tG5hfU=;
	b=WnevrggoEhxualKw2dKOuUmUcrbnrG9mRh6Ef5+DH37N2cAssuk21KTHpMgGj2e/KrzDRy
	iasngIrL9ufPN9EUJS63MaNwj13MpovlcCLjJFZoPjFTXt07eH2b7i2MpCYg+bE17l+5yh
	IpS7LkP8IzUjXN7OlU5vcLG7Jmt0zgQwJVrX1bFTMuRoVh7nRrnozIRxEqnGHGkY4uCkF1
	DnO60a4v9LA78uvRZfuRqQ2cvwHnDz5kJzPbqbvII9ZZy5RSkez73ZZGJeGVMPvHVwNCe6
	V4eKGh2y9Lknt2plgS/wwwTDJcN7HB+SotXspHVWzhXHFp5tEF7Ho/4nep7Rmg==
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 21 Dec 2026 17:56:25 +0100
Message-Id: <DNQKI0428HLR.CI08BMALDD4B@bootlin.com>
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Subject: Re: [PATCH 21/21] MIPS: Allow to enable PREEMPT_RT
Cc: "Thomas Bogendoerfer" <tsbogend@alpha.franken.de>, "Sebastian Andrzej
 Siewior" <bigeasy@linutronix.de>, "Clark Williams" <clrkwllms@kernel.org>,
 "Steven Rostedt" <rostedt@goodmis.org>, "Paul Burton"
 <paulburton@kernel.org>, "James Hogan" <jhogan@kernel.org>, "Peter
 Zijlstra" <peterz@infradead.org>, "Ingo Molnar" <mingo@redhat.com>,
 "Arnaldo Carvalho de Melo" <acme@kernel.org>, "Namhyung Kim"
 <namhyung@kernel.org>, "Mark Rutland" <mark.rutland@arm.com>, "Alexander
 Shishkin" <alexander.shishkin@linux.intel.com>, "Jiri Olsa"
 <jolsa@kernel.org>, "Ian Rogers" <irogers@google.com>, "Adrian Hunter"
 <adrian.hunter@intel.com>, "James Clark" <james.clark@linaro.org>,
 "Dengcheng Zhu" <dzhu@wavecomp.com>, "Maciej W. Rozycki"
 <macro@orcam.me.uk>, "Florian Fainelli" <florian.fainelli@broadcom.com>,
 "Broadcom internal kernel review list"
 <bcm-kernel-feedback-list@broadcom.com>, "Kevin Cernekee"
 <cernekee@gmail.com>, "Jonas Gorski" <jonas.gorski@gmail.com>, "John
 Crispin" <john@phrozen.org>, "Petr Cvek" <petrcvekcz@gmail.com>, "Jiaxun
 Yang" <jiaxun.yang@flygoat.com>, "Wu Zhangjin" <wuzhangjin@gmail.com>,
 "David Daney" <ddaney@caviumnetworks.com>, "Atsushi Nemoto"
 <anemo@mba.ocn.ne.jp>, "Paolo Bonzini" <pbonzini@redhat.com>, "Sanjay Lal"
 <sanjayl@kymasys.com>, "Kevin Brodsky" <kevin.brodsky@arm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Andrew Morton"
 <akpm@linux-foundation.org>, "Qi Zheng" <qi.zheng@linux.dev>,
 <linux-mips@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-rt-devel@lists.linux.dev>, <linux-perf-users@vger.kernel.org>,
 <kvm@vger.kernel.org>, "Vladimir Kondratiev"
 <vladimir.kondratiev@mobileye.com>, "Gregory CLEMENT"
 <gregory.clement@bootlin.com>, =?utf-8?q?Beno=C3=AEt_Monin?=
 <benoit.monin@bootlin.com>, "Tawfik Bayouk" <tawfik.bayouk@mobileye.com>,
 "Thomas Petazzoni" <thomas.petazzoni@bootlin.com>
To: "Huacai Chen" <chenhuacai@kernel.org>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261218-rt-mips-preempt-rt-v1-0-860f28dc63e9@bootlin.com>
 <20261218-rt-mips-preempt-rt-v1-21-860f28dc63e9@bootlin.com>
 <CAAhV-H6xZQA+VT-qE64-bUJoBgVhf2GnK=t22PpEJ=D+dMH37A@mail.gmail.com>
In-Reply-To: <CAAhV-H6xZQA+VT-qE64-bUJoBgVhf2GnK=t22PpEJ=D+dMH37A@mail.gmail.com>
X-Last-TLS-Session-Version: TLSv1.3

Hello Huacai,

On Mon Dec 21, 2026 at 2:48 PM CET, Huacai Chen wrote:
> On Mon, Dec 21, 2026 at 9:05=E2=80=AFPM Th=C3=A9o Lebrun <theo.lebrun@boo=
tlin.com> wrote:
>> MIPS meets all requirements in
>> Documentation/core-api/real-time/architecture-porting.rst:
>>
>>  - IRQ_FORCED_THREADING, with clockevent, PMU and IPI interrupts kept in
>>    hard irq context.
>>  - Kernel preemption.
>>  - POSIX CPU timers expire in task context.
>>  - Soft interrupts do not run on a separate stack.
>>  - No FPU or MSA use by the kernel itself.
>>  - Exception handlers enable irqs before sending signals.
>>  - Locks taken in hard irq context are raw spinlocks.
>>
>> Allow to enable PREEMPT_RT, except with MACH_DECSTATION and PCI_LANTIQ.
>> They take a spinlock_t shared with other drivers with irqs disabled:
>> rtc_lock in the DS1287 clockevent callbacks, ebu_lock in the Lantiq PCI
>> configuration space accessors.
>>
>> Lazy preemption is not supported yet, as MIPS does not use the generic
>> entry code.
>
> We have tried generic entry code for MIPS:
> https://lore.kernel.org/linux-mips/cover.1634177547.git.chenfeiyang@loong=
son.cn/

Thanks Huacai for the pointer. Honestly, we have no strong motivation
for this feature. If someone is interested we can talk! Or just CC me,
some reviewing/testing will be doable.

Thanks,

--
Th=C3=A9o Lebrun, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

