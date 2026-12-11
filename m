Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797027636;
	b=3d6rO5OeK7ubzfXz3ADhR2+jo1fyX59i7eQIrJOWPwnL2Ctae82/0mScdEfWGsD7pGIp
	 6dMYlhkd9tZtiVpRAgUHNJc75Or9O2zDnULF5X2h6AqHj2xtBCMBAjTu/Lc9BOHo7rihO
	 RysAdZBMSnnOC1Rx6gppniH9bEOjDHmCDxyxtRIIAyurWB6z7vYXK92lqzi9kbSvEite6
	 xOK7b44fTOCwW1JPATC6KeWm5VkysYhOTj1P8KUdgvI1gubR+aTu8h9P7R0kmKfOr6KlK
	 QnB7g+rX5Eg07002TlVDjRjg+d7HtDH0+Atn4IB4im9BHFHfoZwbis1f+jKIVJYTCIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797027636;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Y62kHFmiHvpFBU1ppR9zvYgxGKArejbOoXOw5IpvET8=;
	b=D/5SEIU9rMLYbPgwI/YK8wTaYsGsKtZuEt16T1dKAW6gr6lB8Dam+Pf0eCKoJqwJNgzH
	 w+O24PP67Yox992eC5bn6dsK5WFEJQHyuyQmEmbHINcXChMsfZaioMGikIe9jfLPlCnXS
	 hEKPgB0KOE8cj6M5Uvd73f/Ofgx27iSneHfXC5EbCePa7WsbEXSMh5glaw0jpA+igXt1F
	 0Fstgy4qEsQxdrZTmd+Q93wcp9goZOopCoaar7CoJGjREHre1pIEwNh7X1+vUTpDtEipk
	 i+mqoWIqPCZjf9eWeELVD+i498qOvBbxbt4p+tyKW4vyh+ibgYRHYIlULR7DVRr2lSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Gp1bE2Wt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29492606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 22:20:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29492606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Gp1bE2Wt
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso696524f8f.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:20:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797027634; cv=none;
        d=google.com; s=arc-20260327;
        b=HHkiBqVlp4EAMf7QWid/Jm0jytfUBfloF2lvDCHI1zOSO+lay0RKI3LRWF0jUgADA7
         2ZMh1ggmwMfswxNf7wF+GZIV2xlf3VqNA5+UExCLXGBNmsn+jgtmDp6Hz0dz3012nyb8
         Mi9YLGOSw7lWiDBtL12jGVzaDpgBNY1T5HSgKJheaB/wwuXFWGFWNfWlYPS+htgywVVx
         09q4Bu4zmvgOFYqQPT4DKbSVWsFsk/q9Kbi8RH+iwPK9V5C3oX1ps5pE9tZGS/Dcizdr
         rJsCLss7qlertGRwTaQpdKd52qcttwMnZUQHnWbK6fu1rkJQxhugVtFsCp6q0TXmgdpP
         oNMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Y62kHFmiHvpFBU1ppR9zvYgxGKArejbOoXOw5IpvET8=;
        fh=SBYC4+t5LH2tLeHhhzNpAxUsqCvX6bRoZz/2hOgAFMM=;
        b=FghU5LaJto6LH2S3jsI5nptzTGFlyO/TXBDnVRKZDugzv7Xk6BNiTdwzzs0au/2Sv9
         9xQ3W7C79jQluqMl4Ezd1IiRXHXXORzULhmJA3Ajg42rs6Rm7DeUUB3JrNxTjJOc4QBz
         5+hn/+cDmV8paDfpc0T7AlVrcdThbrTDXBN++WIsdS8SEVQGm+ZqLsR4F2Gib/ABBHG8
         431IwIZyneBM2Cg+zldjdju5M/PMp+K6KH/n4LlFC9fDHLEUY9ZGsJKCN5Woc7LETe4q
         khBzNLetm+K8+sf0pPQ6eUXKWEvNCjnOnDXemh+jME5iY9Cd8PXYaD5Nc4da6bX0Arel
         AMpA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797027634; x=1797632434; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Y62kHFmiHvpFBU1ppR9zvYgxGKArejbOoXOw5IpvET8=;
        b=Gp1bE2WtijJ4it5fzkjl17tp0YZlKRboJZhlYfBPj9e5ZY/JFjDzMf2EdJppUSDeMQ
         0BptEX6X31E+DQzBgPU7DTqa+SqamKkx3LBL9lN4zcAsim3mkC93CfDyxqYDuZR76dLk
         L7sulRHV0VckXwWEZZouq27OkwlEYtrnE7MCWCx2aED/+p/id1hihEztkolmMkKbAixZ
         ygoXcSD1HO/tc8KDdLhh3SVuZKIe1sv6pvZ8+2GIroV9Q3KVA+yJww2ZdmQCNhgNlWh1
         VIfhuB/OCovYBmmWnoQSlxtL7VZdTYQxFl8MxpJhNUU4fJO24Vj7RmH1blMazy5I8pNM
         e6dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797027634; x=1797632434;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y62kHFmiHvpFBU1ppR9zvYgxGKArejbOoXOw5IpvET8=;
        b=tRzZRUsIHws+wTrDDAqsxQNJqriKSGXpkNbSLcjSx6FcAA/GHobSas1W+tbery2Fob
         qCz8GV5edJb2my5/tdE3p9BGTmFCoE6+kCv4wWxhEy5JXMNwB7DLbDcxtnsJO7JyHvjX
         cTN4QeWw5GiZdbeAvMwH/HeAeuywzVSsR6Ra6J6IW7Cb62a30DgcamLD3IMoGgdvyBcP
         vnl2h3yCRBGRW5hrqnrUeqcF1UdixHmKUQ6Mot4dRX9rGwWirkXCX9CAlXqvzwfpU0i0
         BClSgNnyxzvH+mRdiRKV76JSRpny5AnhR4RbInGdJyST2/NOo4RuAO0OyX4F0nMj4Xll
         yUdw==
X-Gm-Message-State: AB4q+uHlDF2Hy+RgUWWnMZcAeUPockV5aexriRFgcCiqHxGeKr87Ouki
	9ybgI4BtS4kA//9H+gAGDZZRQnNtd+dQt/oGHplLP+z2gRdiquGFvcoiQEKYhhO/+ItshuYQSLX
	/Vc9vcvSrFih6LaftY7d5d85RYRcpipiHMiZTULc=
X-Gm-Gg: AZFdTZfxaHM7pjqqx62AIaPUDbEVCwZItDfE8JangO81Dx8ny50L2c1/vrRdKlTYC0u
	wy/H0vdUH0x9NettrEf8JqK+5+uNFq+lhKgtUpsVqOfQBk3NtRP4BN/1rhrFYWRD5T25qNCjA4K
	CbRDdFoXtiPj4U0Sj+KI9mpvWqYf3IaKH38f7TNCvrsHw4u2mLMufwRcXvTfl076Vctl89KGqO6
	jj4nibR2GgIEJMDMV7OAcmpHA8r4gaDKht9jW2TAIeGgHuwxiycCESas2zH2mocVAyicEHvBcXN
	3lox4JQteov8KZNweyXu9KIn3PYyvXZ3KS/Kmm0Ss5ACy4XKIeStC68G63s4DInp+aHoVSi3EE3
	pSWdzDMhjgcsttPrOhOyGCZ4O1njuXkanMzb5BwFPFS2yUD5bxSlXjMfwZmouGRusDpOSz8nqkQ
	UxKJHCCzgfqcaYRl2ACf828zyehPYlrqfGUrZQRAspicbQBqNp0ZRoVLGr1orOtlvfwrOvzvAVG
	4D+jJit3T62I8N2Aos7Lx93sNlBOLcSeb08EDGrv/DikuEDwMlnocJHAF9lGzM01JhwXNDZLqM=
X-Received: by 2002:a05:6000:2210:b0:4bf:35cf:ba89 with SMTP id
 ffacd0b85a97d-4e4e472a556mr42481f8f.19.1797027633890; Fri, 11 Dec 2026
 14:20:33 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202035248.1210026-1-jstultz@google.com> <20261202035248.1210026-15-jstultz@google.com>
 <20261211163400.GF2668804@noisy.programming.kicks-ass.net>
In-Reply-To: <20261211163400.GF2668804@noisy.programming.kicks-ass.net>
From: John Stultz <jstultz@google.com>
Date: Fri, 11 Dec 2026 14:20:21 -0800
X-Gm-Features: Aa3M54o8DcBbDXHDid3ebMibIzAiNQ3hMCRWb7OScGS3QXmjo3BOlJ1S9hHDvjs
Message-ID: <CANDhNCrcruBpooqLgvdQgisZzcqy-+QSEWBQtJv1=fu75a4Q_g@mail.gmail.com>
Subject: Re: [PATCH v34 14/14] sched/proxy: Add deactivated (sleeping) owner
 handling to find_proxy_task()
To: Peter Zijlstra <peterz@infradead.org>
Cc: LKML <linux-kernel@vger.kernel.org>, Juri Lelli <juri.lelli@redhat.com>, 
	Valentin Schneider <valentin.schneider@arm.com>, "Connor O'Brien" <connoro@google.com>, 
	Ingo Molnar <mingo@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	Thomas Gleixner <tglx@linutronix.de>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Valentin Schneider <vschneid@redhat.com>, Suleiman Souhlal <suleiman@google.com>, 
	Andrea Righi <arighi@nvidia.com>, Johannes Weiner <hannes@cmpxchg.org>, Metin Kaya <Metin.Kaya@arm.com>, 
	Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Zimuzo Ezeozue <zezeozue@google.com>, Waiman Long <longman@redhat.com>, 
	Boqun Feng <boqun.feng@gmail.com>, "Paul E. McKenney" <paulmck@kernel.org>, 
	Joel Fernandes <joelagnelf@nvidia.com>, Qais Yousef <qyousef@layalina.io>, 
	Xuewen Yan <xuewen.yan94@gmail.com>, kuyo chang <kuyo.chang@mediatek.com>, 
	hupu <hupu.gm@gmail.com>, Zhan Xusheng <zhanxusheng@xiaomi.com>, 
	"zhidao su (Xiaomi)" <soolaugust@gmail.com>, Hui Su <sh_def@163.com>, 
	"Shubhang Kaushik (Ampere)" <sh@gentwo.org>, kernel-team@android.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 8:34=E2=80=AFAM Peter Zijlstra <peterz@infradead.or=
g> wrote:
> On Wed, Dec 02, 2026 at 03:52:42AM +0000, John Stultz wrote:
> > From: Peter Zijlstra <peterz@infradead.org>
> >
> > If the blocked_on chain resolves to a sleeping owner, deactivate
> > the donor task, and enqueue it on the sleeping owner task.
> > Then re-activate it later when the owner is woken up.
> >
> > NOTE: This has been particularly challenging to get working
> > properly, and some of the locking is particularly awkward. I'd
> > very much appreciate review and feedback for ways to simplify
> > this.
>
>
> Right, as you promised this patch hurt my brain ;-)
>

I'm sorry! :)

> I think there's a ton of races. Notably by activate_blocked_waiters()
> before the task itself is enqueued, you can get into the situation where
> those blocked waiters get selected before the runnable task (which is
> still stuck on the wake_list) and then they get put on the
> blocked_waiters list again.
>
> Then by the time sched_ttwu_pending() comes along, it will enqueue the
> 'real' task, but not check for blocked waiters again.
>

So, yes, a bit previously I did call activate_blocked_waiters() from
sched_ttwu_pending(), which you didn't like, and at the time I
couldn't come up with a strong rationale, so I dropped it.
 https://lore.kernel.org/lkml/20260813144039.GQ776954@noisy.programming.kic=
ks-ass.net/

But it looks like, that opened this window (or at least made it more common=
).


> Additionally, I think the wrapping in activate_task() is overly broad.
> activate_task is used for things like migrations, and those should not
> affect any of this.
>
> The only thing that *should* affect this is ttwu_do_activate(), where an
> actual blocked task (!on_rq) is put back, at that point do we need to go
> drain the stuff (this extends to the woken thing, waking current or
> on_rq stuff should not have waiters -- although I might have forgotten
> about sched_delayed -- so I cleaned that up too).
>
>
> activate_blocked_waiters() itself hurts my brain; what should be a
> straight forward stack based DFS is not (fixed that).

Yeah, apologies, the initial recursive approach was easier to follow.
And you have a good point, for some reason long ago when I removed the
recursion must have I switched to BFS activation order, as I guess it
seemed more fair. But I can't see a strong reason not to switch to
DFS.


> Anyway, per the previous complaint, I tried moving it to where the
> actual task activation lives, that puts it under rq->lock. That has the
> obvious advantage that the real task and all its waiters get enqueued in
> the same rq->lock section, so no intermediate state is available to
> 'confuse' things.
>
> The immediate down-side is that well, its under rq->lock and you cannot
> use pi->lock to close ttwu() races. So I had a wee ponder there.
>
> Previously I think you had blocked_lock in ttwu(), which is tempting. I
> settled on something lockless, which I also don't like, but it might be
> the least worst of everything I could come up with.
>
> Anyway, I poked at it for 2 days, it boots, it doesn't insta crash, but
> I also didn't do very much with it, so it might be horribly broken.


Oof! So I do deeply appreciate you spending so much time reworking
this! I feel a bit badly as I hadn't intended it to take so much of
your time.

Unfortunately it does crash for me on boot.  :(

The first thing that seems to go awry is hitting the WARN_ON in
ttwu_do_wakeup() because p->blocked_head isn't empty and after some
more warnings we eventually hit a crash. I'm digging into that now.

I'll spend some time to get my head around your approach and see what
I can get patched up here.

> Whichever way around, I need a break, good thing its Friday :-)
>

Yeah, please, have a good weekend! Many many thanks again!
-john
