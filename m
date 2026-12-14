Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797259473;
	b=piv/4FY0VQT7iPAppeW/uoImfomCCF+onQFcxJ70xg3ujI983kcHnW9iqMy3zWWB1cQL
	 x4WYvsfQ6oGrvqCJCBZO0LuzVqLtRqbWsrP3hdwJAWOd3pCLDD/5fbu6kuez0EgQx12Rc
	 h/Bot3nhQywdiwkOFn+dW14r6rmPWcUUIQi4twlTq+MZ/tfYmWms4jdg/jiT9jCoISi/n
	 6oHpNe6bcmcTweDxXaRRLV62khrzJ66AvZGylGDhg7PthnH/aimQ+/Fm1cLNgARj9kuKU
	 fdbrKHcdvIpnSjQMv0jAsenrjpMdsaEYId8yvKVtO5LEOdh/afskIx3/D5PKqFdQV5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=FQwJFCHykX5i1mt+zkYfj14+GlD6ZsD3M/36/G46Veo=;
	b=xpwvV2NvTFRNpTp9riXtUwAyNM27Kp9AS4p8YXA940Oi4hn7j6FK9sYeD5FPw6CqYw3A
	 N2CQDzwQvM2uaFQcM9Hqcdsbqz3plGJq9vht8fN5eg1RRnFvfamLUY9rceIJbwHgbVsIw
	 bBE/k7DdROKrLabim3eGtG9WrTyrA5JIT6iFGzUu3q5M7ybAMoKNZfTGYWKkc4WyADRi/
	 ngLVKjq4Jz5GL7QCyWJSfq8NryA1YaN8Sjc5aPvtHeALPhBfJxkB4rIwbBQ1E+rfeEJ4X
	 gVP13OZA0thnCvrmbVc5qQzTccWdVQR2PjUD27ZzgaJ6KNHhYqKZEX3gb5NqDabNzFA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=OzpnDfpd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19821606A338
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:44:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19821606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=OzpnDfpd
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so3786413a12.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:44:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797259471; cv=none;
        d=google.com; s=arc-20260327;
        b=WEq95RUyJlNSY5XSIHcKhMlOaZiNFDNXjp2xfiMVwhnL5G+BjkeVXcUVb9AvRi/+96
         Z9akUCpb2tNjfzvdkMhcxmRVAAUnE790oX4baOyvTj2N5pEgV8bTe645umCAHFSQtz+8
         XC4OD7WWSQqmhr3Aq8UdzjPH01kXJ4pKtEvjZWO936OlJog2aqI4AU/hlfyvMEMPRL3Q
         Jy22RZ2p5f1qjCqIn4A2cJEdJw2kiWjIC04FxlajflfTPbp3mnGx/eCG3dSg8+Ya49ko
         aI8m3VCduH8jmskDHgfoMHiVqWvGk0UVvQx0yJ5wMBlpnW64PBr+qEF/KIF+j5e9BGp9
         8D3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=FQwJFCHykX5i1mt+zkYfj14+GlD6ZsD3M/36/G46Veo=;
        fh=QD8eurAQ494zxp4Wl4dRVFGqbWS6Bc07j6bHOUnxYi0=;
        b=VcAur4oiWheZbR7zq+4SgmaIAlkvtOaOVRD+YzQ+biwtgyp+OMIHcpXQZ5Jqedg3SU
         g1hzY/Enplh/D+hMoVgFjTawI0LW/HiKa+icrVY2jNgUTO2zmwVYtJo8ErxhuHSAFaOe
         gM4oV0nlmJ0gbc+o7Cf4niL9WYYGwv9ss3iABSOMhk2tT6Aa6+prsvZIKj4bXhoAWjqy
         ErHOjUrQcrj6DooZ7PKAfe9phYAVAkuAXSzYgpt+a5kzf9Mp0zr2auIw4UScxbPO9Pw1
         Tjbh5iQvXbkoksnD6Xokl+xPHKAp0RPpU8z1cAw/vseDv7lazbQvXzFKZSCuVqaXA5Ox
         yHMQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797259471; x=1797864271; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FQwJFCHykX5i1mt+zkYfj14+GlD6ZsD3M/36/G46Veo=;
        b=OzpnDfpd2k3GR+pydIaps+EuhvMhrtjmyh2ervr2nCfSiCbIeKbyGNEiu3a6nX8oi1
         p9bxrayTbJlPqV2Pil+CmMd4+VyDSzHV4iRKyAHz9UQ+wFQHYsWXn1D7CUNbhcBd5Yn+
         FEDgakLjGjk8RQKWQvicYHgGaKBJLJEgU3FVBhOCzkPdckml8Kf09764GsZH31VJYLh9
         x1jNfGMOt12TcFkMZ+OiLilZ1ES2HqIfLbCW2PCNtoHBfrCb1ypvf/NMNzLFR86Vl7yo
         XE6Y9U5xGCh10XPTljV3Ov2Y2ZXtF8g/ItxMBZyXMw9K6jvJyHZacpSkP2eYcbRRZSnl
         MfVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259471; x=1797864271;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FQwJFCHykX5i1mt+zkYfj14+GlD6ZsD3M/36/G46Veo=;
        b=Ij6NYU9RdXmpuYBwE/FL/i8qIjPt/wrG3OLKw0aNq3RbxDbkwARdQOYleJT6OeI3Hj
         7xdKH1shZoIdA0aSe21KJVA23IBdouPcaut8AkgHdhmE03BZWoA2ZYP/Y9TZRr7Cn7ev
         4xFZUN9GeH3qHQTYEE/H+3YmffUVVF6c9VvX4XN+9vnmqg5+dCwMzwjqmTfclNmiv9sQ
         husg3NvnplqSX0U2+sSzrqoAxDBENE2kCkkkb1zMUVXhUt6QkNMTE5M6eZVtbTLMLvMU
         W0zJsVDEqb4Y/Ar4KbbQ8BsGozH139HK4JrCDnv4ByQb0/Jdje0camgYPU80XqEbajzt
         cKkQ==
X-Forwarded-Encrypted: i=1; AL+hErHluFbuQoXja8UvwHFfQ/guTV7nBJDtwzsKV+wcUntTBAuOUZVQ8j2XKefLGygSUY8NBqbq5Eu1O/mx6pI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKYuhGYbAgAF5tcJoeny58+7XyJBInvYUxOCx5parco0Oa8HW3
	06V3maxvGqwI2lvHU9gfhH7rTqRuCknctF9vz19xnFQMY3uLpDa1V0AWZYpo650rY4yRuiUxKOo
	/LKb8ZNKkd2Tx70AmNjng7uoKtf0wgHWhtKw1OjfvXQ==
X-Gm-Gg: AZFdTZdqx6IEOJWfypn5uWwmAB+NnrUcl6kTNgv18lXSltvhUghHZaT9+FVl7ssHTzj
	90qVujouLTGbczO21A/X3k6HQxjaPbpYOFvzPv/dnthNiaRp/TP6bEle5AdPDGjdskqi7pQPRnf
	1OyH3DaVucdchbQoo9bSJCNnUewoqzKw28ALAJR4NpoSJMYThA4nwIcBrX7T43DwNr39PS5gzRm
	x5CDQGPWyjnt/0xfdKEMdkJEOVQQhcDwMvV+PclPebC0psps0j/uo+KnLnxCQAU7SDqn1g/N6Y2
	kg9QKeqcoWo1FtkKZ2bH4sQWtXr4GmbdKN/ktjGiB85dhl8+0Z9CAwhKBRjkkn5ZOsI6llp+fX/
	ntNng/+GIJGbj1/lG/oa/KEp5DTcymUdYj9Nf4wPvsolxE8HKlJJArPfU+PTjPYEWhh1d1wJEJZ
	Kt0U93MeY7eZUCPVY=
X-Received: by 2002:a05:6402:a6c4:20b0:6bc:ba10:5130 with SMTP id
 4fb4d7f45d1cf-6c36d401179mr2532642a12.39.1797259471476; Mon, 14 Dec 2026
 06:44:31 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-2-vincent.guittot@linaro.org> <ax1iOMho4R5xnBeW@scheduler.schedules>
 <ax66W5CFWDkNcVSA@scheduler.schedules>
In-Reply-To: <ax66W5CFWDkNcVSA@scheduler.schedules>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Mon, 14 Dec 2026 15:44:18 +0100
X-Gm-Features: Aa3M54o-slcGhgrNywKgOMbcrv4ZkV4Bcymt8LYDZMe545DeX9PBuG1Vk36e9Pc
Message-ID: <CAKfTPtACNNpmqH0fyJ-rC7Hqk1QqqhDOUWNRdWfX5e3-b=TfSg@mail.gmail.com>
Subject: Re: [PATCH 01/20 v4] sched/fair: Always clear se->exec_start when migrated
To: Kayra Cizmeci <kayracizmeci@gmail.com>
Cc: mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com, 
	dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com, 
	mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com, 
	linux-kernel@vger.kernel.org, lukasz.luba@arm.com, rafael@kernel.org, 
	linux-pm@vger.kernel.org, tj@kernel.org, void@manifault.com, 
	arighi@nvidia.com, changwoo@igalia.com, sched-ext@lists.linux.dev, 
	qyousef@layalina.io, christian.loehle@arm.com, pierre.gondois@arm.com, 
	sshegde@linux.ibm.com, tim.c.chen@linux.intel.com, elif.topuz@arm.com, 
	qiliang.yuan@linux.dev
Content-Type: text/plain; charset="UTF-8"

On Sun, 13 Dec 2026 at 17:05, Kayra Cizmeci <kayracizmeci@gmail.com> wrote:
>
> On Sat, Dec 12, 2026 at 06:22:22PM +0300, Kayra Cizmeci wrote:
> > Hi Vincent,
> >
> > On Fri, Dec 11, 2026 at 03:10:59PM +0100, Vincent Guittot wrote:
> > > Make sure that se->exec_start is always cleared when task migrates even
> > > when migrating on a throttled cfs.
> > >
> > > Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
> >
> >
> > Well this needs a Fixes tag, no?
> >
> > I already told this at the old version, here:
> > https://lore.kernel.org/all/awAajVOu5t80Z0QM@scheduler.schedules/
> >
> >
> > > ---
> > >  kernel/sched/fair.c | 8 ++++----
> > >  1 file changed, 4 insertions(+), 4 deletions(-)
> > >
> > > diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> > > index ea90e0c3d0ce..f36aa3f31ddf 100644
> > > --- a/kernel/sched/fair.c
> > > +++ b/kernel/sched/fair.c
> > > @@ -6589,10 +6589,6 @@ enqueue_entity(struct cfs_rq *cfs_rq, struct sched_entity *se, int flags)
> > >
> > >     account_entity_enqueue(cfs_rq, se);
> > >
> > > -   /* Entity has migrated, no longer consider this task hot */
> > > -   if (flags & ENQUEUE_MIGRATED)
> > > -           se->exec_start = 0;
> > > -
> > >     check_schedstat_required();
> > >     update_stats_enqueue_fair(cfs_rq, se, flags);
> > >     se->on_rq = 1;
> > > @@ -8248,6 +8244,10 @@ enqueue_task_fair(struct rq *rq, struct task_struct *p, int flags)
> > >     unsigned long weight;
> > >     bool curr;
> > >
> > > +   /* Always clear exec_start when task migrated even for throttled one */
> > > +   if (flags & ENQUEUE_MIGRATED)
> > > +           se->exec_start = 0;
> > > +
> > >     if (task_is_throttled(p) && enqueue_throttled_task(p))
> > >             return;
> > >
> > > --
> > > 2.53.0
> > >
> >
> > Yeah. Well something like this happens:
> >
> > We have TA on CPU0 that is restricted to only CPU0 and CPU1. And we have
> > TB in CPU1. They are in the same cgroup.
> >
> > Both TA and TB get throttled and then we pin TA to CPU1. So now TA is
> > throtteld, and it's going to CPU1 which is again, throttled for it's
> > cgroup.
> >
> > So we enter the fast path in enqueue_task_fair() and leave without
> > resetting exec_start.
> >
> > So later when TA gets unthrottled and unpinned we have a window. From
> > the point that it got unthrottled to the point that it gets picked again
> > and works.
> >
> > And if in that window, we try to migrate TA task_hot() could read the
> > old and wrong exec_start for TA, resulting in bad 'n wrong results for
> > it.
> >
> > I was normally going to test this, but I have a fever. So, I'll just
> > trust my reading skills. And test later if I can...
> >
> > Reviewed-by: Kayra Cizmeci <kayracizmeci@gmail.com>
> >
> >
>
>
> Yeah well, my fever finally went down today. So
> I ran the tests for the above scenario. To make it happen more often,
> I changed TB's class to RT after TA moves to its CPU.
> So that TA doesn't work. And exec_start stays untouched
> *most* of the time.
>
> I added 2 traces. One of them to the end of task_hot() and the other
> one in the early return at enqueue_task_fair().
>
> So. In my base TA's exec_start never got reset or overwritten. To the point
> from enqueue_task_fair() to task_hot()'s end. In any of my runs.
>
> While with the patch, well. It got reset.
>
>
> Tested-by: Kayra Cizmeci <kayracizmeci@gmail.com>

Thanks for the test

>
>
> Thanks,
>
> Kayra
