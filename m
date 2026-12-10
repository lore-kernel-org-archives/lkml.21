Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796946430;
	b=tbpBLoPS3us9NNQdLDPufnfeXR1sqQ3ncQ4os4H1IYBvFQKvC7RuzrCwi5h/B7/7wscu
	 Asq91nytaCNOI/yantC31N1uZWrsTLaq1jMu84BcEbm1AjAi93tJfzlUHO3Yu9X0dgCns
	 ySABe3j94m+Gwc3f/4yHuNJ+ipXxhSlo587YxatTNE8jHV87aMocr3x+guNDVC3Mw7vPE
	 hfPq4Vu8pl3Xa9X1LHXrAFh36ZBqGdTu0k6fld1l6GPZ7o+d+nZ961lSlbCnXdYRP1vUc
	 BpiM88wYkADjUHUb/qJ2wtNg+5iA3d9hjtOV61Qt3YBDUBYqhwws4XGnM8SjbP3LkoA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=yE19H9W1JioOBVfv7EoE1pcjOPXEM7NT0dseV43HKxk=;
	b=n82Hb/G+vLHKckA7xtLI/SgZcLzCb/U+9kghJa//7Otf53wYKtN4pQikCB4ytjm+77rr
	 swqiF9bsPUDbLOvmNwX6hXnYNbcRknaUmU6yMd5QVnsIV/eqgl7bRzIY4rHD9DvBi9MC5
	 uitRiq8whaf8yHol6viLK4jJGGCqPnUznJtaFKgHLtvfn0FWiu/kl6ktb+GK03+RoVxR5
	 1niaFLVEYHCc0bAkuFvNV2mGeRd0MmD1qvRRqXcHgHywEGNV44sXlA3Z6UgwdVUOgma6T
	 i+u4TN2gBl/4Gymbs7UkbvbyQhrczGStdkGKI8s4HH9r7rW5KwWwyl4zIN9CO//TeKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oWExUUJ6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C636A606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:47:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C636A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oWExUUJ6
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a42b34e930so29217f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:47:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796946428; cv=none;
        d=google.com; s=arc-20260327;
        b=S6duPMGmi3keYjjhvN/Mj0yK2J03H2XlRe3MAavZWX+adUnb3z9kQqTo8k69cud/q0
         IyZ4c6Sfqyh1hK9AG+QT+189bPqPrXgJ/v1O7kk+5IIijBOgRaiB5f0xvhrIfxN97yVp
         lYWE4vsV/NEK+BWgQGxPwUDHcdZ9/UXHnJ5n2OUxnc0WOnz3gJA0JdJUPNWbDHFfFR2V
         CvM/PntTPAedUBJK54vNzSmIvUMhwFMhLlUoP93XkTKn6CWLKOnM0crv2xwrCYodcA0a
         CBZy+wgP0U5YmvMQZTpOGoWn+VKaVsg8ELPvtyUDTFm1pjj1qOzppG3+rvw/eb62WyFb
         hMAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yE19H9W1JioOBVfv7EoE1pcjOPXEM7NT0dseV43HKxk=;
        fh=rnC/a0ECMXrvj+VpKi4iK/f41U/m9F2Cicld2la1wTk=;
        b=MmOFwUMZO5LdFJHTnGz523pYJUVAZmSeUPgYRy03D8rTfhs6YsKy/RQQQu3QjCmSlN
         vKFWDa/DA5GgT395bhhhgCqdabgRG1HIVfAMjjI9kHfUHKR5zDcnbmQ3uU6kxzvnW4A7
         qPzcra+WGSINJbteM2OyLkmEwqSYGhIj+8bGpEwaFo7U7m+bPw3RoVYAZR/AYfzju4Fy
         lLnMm6FPvaqrG9S41F7fjyfp01o2AXBoECrppP4gf72xv+HUL23ndnVQLk2+Ac2FqMZl
         ROKZqZXkMhnRo38qd6EbOmj8WbdTwKiXp6VxBOVFsvW4fJRUcugIZxxZYg7BFOSpezwd
         OwJw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796946428; x=1797551228; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yE19H9W1JioOBVfv7EoE1pcjOPXEM7NT0dseV43HKxk=;
        b=oWExUUJ63rMdsGG1XeS6oE5BaOj44VG7HRmGO37HVHsqkG1lpBFK/s9BED5WbCoYiJ
         ef0ECQLZFyJiz1MQ/O1hb7moJ8o1zHM9BsP6q/BCJN6kwte6pFdPeFBiKgKiAn+ulimX
         kOXP4S1V2UzUvlQnq5aly2UEUyWwtD6JcngHoMwDj4Zb3qLe3/XOKKwQ2qc+3VbYT6Js
         zaYOsOCPPhk0VlCMM7hDkECj8wi5qIVT73ikhGtQvpqDYK6GQN0sALi2hU0/LWc4L6gN
         0sPO6Yi0eWg++uwssWlxSOE9zew3L/KeBgusH9ux6O5IaFTrqIVcqdA2kC7AedZVACI3
         M+Uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796946428; x=1797551228;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yE19H9W1JioOBVfv7EoE1pcjOPXEM7NT0dseV43HKxk=;
        b=0JiewiJdjc5+wSmlZ72fFimhfcoRhpJi4APtBsCqSpS2NRQR+U5t8PJS9gRME1HYuj
         F2F15t5Kq77XulRCxKYz0WfgaRSwyU+THYPZ8zFV177EtYE8FIHK3YAMY12b+RwqoOP5
         kRHh3g34XfalzFCbfEKisYzQdCPPj0vL1QgkMuUtErQNwicPQ9FI1ehAAuHn9fttYkY3
         8R6cSpR0I6VzGyux+lKt0+3lb30TPiyluMJGnvMkTMWqZICD6D0IbH8BMsbkZoIC92fA
         Ivum5E9O6QUTPGTvyDfg6jjDvsynODm68F9WU95EnPCa//ttjEfnTkk+mUNLGhlK/+pK
         AVKw==
X-Gm-Message-State: APuU4Z95YYmG1N302NJ8NCFcJiKvj/lc5JmVlu9sC1kygb/4BZaSk4vM
	Q0VHIcHxvqkINfGhHRyc9JhVAxc6pPgtYaMy6o1XZ8Wl2xYuQ1JVMkWcQK9gCtbDHL0EOlSGqpa
	cFLelh8jC14J+OqGi/nYuZihflCR5PRgjA2uFSp0=
X-Gm-Gg: AZFdTZd5aEQMqGIW2dgmW2ZwXvjjqGi6O1AZSW/Rz4JLPW3WJzBlgjE7Uh3P6fVsOvu
	O4Qsq/lLsb48sqplhv12bmImOPEh6AxddmcJK5YMphCUwsBY7DKE4rqC651IyuSHH3YKH1SAn6e
	lY3V+9ixMg/GteumQDa/dnsslCwPLWYroNxQyqqwlsRqUxX/0JufJXiji6AHn9iMh+4m8PFQykS
	TCZm2njD/6bjzy0pqPvqglAwUnZuiAU8adczgSbHQuM8yBztb30vncJVy6eJgzjzCp3TfTBZ5IM
	YILaVbXQ1YJ4o1IsOnLrUfeRvnUOcroGvBKNGFIt9XyJVSJ5FhpU/50d+nVAwPNdSOnCsbrrRdF
	KFQ6b+CORyN6oidjhmbWaVo5FpPsEqwjKPKVcP1p1Otl38uZWjJjJIIaWbyJABEI4I5IoN25D32
	6vyKD+a8Zk0YcE+aAfRH1Hz6ziJQobKo8iJ9NxvthGGKz00cFgbJwf2rF5GZzvAlGTELYAgCTVJ
	pxpBBA6Ug3FzxLfGW5OmJj4ZNlDpXDLvD1NecfCVUtj4o/hdXN7gbr5iPOEs6HJzTKjKS8pkm/3
	HHvWNsNP9mnAZpkfdkU1
X-Received: by 2002:a05:600c:6814:b0:4bc:1d27:6912 with SMTP id
 5b1f17b1804b1-4bc27bbd387mr17465565e9.34.1796946427821; Thu, 10 Dec 2026
 15:47:07 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202035248.1210026-1-jstultz@google.com> <20261202035248.1210026-10-jstultz@google.com>
 <20261210115416.GJ2668564@noisy.programming.kicks-ass.net>
In-Reply-To: <20261210115416.GJ2668564@noisy.programming.kicks-ass.net>
From: John Stultz <jstultz@google.com>
Date: Thu, 10 Dec 2026 15:46:56 -0800
X-Gm-Features: Aa3M54pneKxYcYyM1Bt6h0XUBcuF001wq3mo6v9TMYMnQ9l4eNW8-OpGcOKLRlg
Message-ID: <CANDhNCo0amjFFX7aA9TeRWONqoNMY94YHzunt+F8t5Ai=u73hg@mail.gmail.com>
Subject: Re: [PATCH v34 09/14] sched/core: Activate blocked donor when no
 owner is found
To: Peter Zijlstra <peterz@infradead.org>
Cc: LKML <linux-kernel@vger.kernel.org>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	Ingo Molnar <mingo@redhat.com>, Thomas Gleixner <tglx@linutronix.de>, 
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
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

On Thu, Dec 10, 2026 at 3:54=E2=80=AFAM Peter Zijlstra <peterz@infradead.or=
g> wrote:
>
> On Wed, Dec 02, 2026 at 03:52:37AM +0000, John Stultz wrote:
> > From: K Prateek Nayak <kprateek.nayak@amd.com>
> >
> > mutex_unlock_slowpath() follows:
> >
> >     if (owner & MUTEX_FLAG_HANDOFF)
> >         break /* ... and do __mutex_handoff() */
> >
> >     if (atomic_long_try_cmpxchg_release(&lock->owner, &owner, __owner_f=
lags(owner))) {
> >         if (owner & MUTEX_FLAG_WAITERS)
> >             break; /* ... and wake up the first waiter. */
> >
> > MUTEX_FLAG_HANDOFF is only set by first-waiter after it has been woken
> > up and in absence of MUTEX_FLAG_HANDOFF, the owner clears itself from
> > the lock_word and wakes up the first waiter to try a
> > __mutex_trylock_or_handoff().
> >
> > MUTEX_FLAG_HANDOFF exists to prevent new optimistic spinners from
> > trying to hijack the lock from waiter all the time and potentially
> > starving them but it is not necessary for MUTEX_FLAG_HANDOFF to be
> > always set in presence of a waiter.
> >
> > If a blocked donor is deactivated when no owner is observed, it may not
> > be woken up until it becomes the first waiter and is naturally woken up
> > which breaks proxy in the interim.
> >
> > Wake up the blocked donor and allow it to grab the lock when no owner i=
s
> > observed. If the task manages to grab the lock, the block chain will
> > follow at the next proxy migration. If the task fails to grab the lock,
> > same situation is restored and everyone migrated to the CPU of new
> > owner.
> >
> > Similarly, do the same for the NULL blocked_on/mutex pointer for
> > consistency.
>
> For some reason I found it very hard to understand the Changelog, but
> the TL;DR seems to be to wake instead of block when either blocked_on =3D=
=3D
> NULL or __mutex_owner() =3D=3D NULL, because otherwise the task will get
> stuck waiting for a FIFO wakeup that doesn't respect priority bits.
>
> > This also lets us get rid of the early returns that Andrea pointed out
> > were problematic for core scheduling.
>
> As is, this is unintelligible. Not enough context and all that.

Apologies, I started w/ K Prateek's patch and then kept adding
sentences as I modified things.  I'll rewrite it.

> > Fixes: f13beb010e4a ("sched: Have try_to_wake_up() handle return-migrat=
ion for PROXY_WAKING case")
> > Signed-off-by: K Prateek Nayak <kprateek.nayak@amd.com>
> > [jstultz: Extended activation for other cases, dropped early returns]
> > Signed-off-by: John Stultz <jstultz@google.com>
>
> The patch seems fine.

Well, I also just got some internal review feedback that shows this
patch has some issues (due to my dropping the shortcuts alltogther),
so I'll respin and resend.

Thanks so much for the review and feedback!
-john
