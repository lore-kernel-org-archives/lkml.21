Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796546075;
	b=p8IddMqRRyV+86zGwlWqqIJafAddUlJadmJ8BGaO/uaWM3trEpUZzuG23RS/eXoI2ZG0
	 tHo1vwSQXrq3jXlPLypHxkkrGAVPMCdTLNpPfqZ00jjuk2RwA1p90X3JCLwDcQCRhdbhJ
	 GoZcdIogmyaQAMxNwuoYalx62jGWhDdAsiMJwkeqPD/Chdrs8vYaYExxIPPN52ZlqLuog
	 CcckoZAf/AdXGHFCQ+RY9n7g/TcqD59npAhJ6bRVgK4PBubLPlh8psK+7ArIrEKYxgPzf
	 /mPcBh0yi4iCfx7eC27zCAzFerJf3IGQYB8ttBUyGJz1tmAHkDZhhfpcyMmFRy8HDZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796546075;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=yK1eIhqjzQdTqboc0oZCC9ym7fRLIWgULkkZd7uFblQ=;
	b=mqhqoygPg1wInb510Y0Yug2rJZRw7qfimDcKGod8qgHIi91xaXIl0SXXFU81ftNWfxRy
	 S77h/xHaWwatZcH4C3mCHqpPtWutBjcHcbF8ISmSoOEaSgRpto5qYm9Nltzl62V9NLWuk
	 g/hJQ9thnyP5RyQIwJRwdkcFWWhhuJqG39qXOykKLkbeMkyAFCjNuH4+DKTanPp1tc0XF
	 VH+WuY+UIeCJB3H3NQbhuhZnKrQ4CIZRP4OO66ynpyAXHbSvEzj+gZ24Uh7guydDke+67
	 cl41Zl8uC9CAy3USWUj9Wc86hXkPGFo1w5ZQh6ub8+I2t91pOAUQdP+W+epmJv7eaCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i2DNZooQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 956EB606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 08:34:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 956EB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i2DNZooQ
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b4fb5d96b3so31469057b3.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 00:34:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796546074; cv=none;
        d=google.com; s=arc-20260327;
        b=qUaP8X3kA3cmod+aQUq+gwSh5PNY9jUzSFfKrTn7Xj2bVJtLS5q60RHvGIMHRqVX9O
         Qyz/kwUrkB4i6vSgSJKkA+K9RlLsLAl/vS0Llw8vGkgIDpyfKCiGwQYlvI5eNPfZI6K5
         4OKZ88knrWa1oSD8zlV2OyR5vw3YIqhvqwsPe/d1rxeZf7V6ZyPEyQD+2RS5vu8akhw0
         Rq2UPJ9IMou45MUTSICb/gUwl2+2zZVYs+iyUS+Kh65Kv9LnSFBjUVpFjSVWbDUp/41q
         TuB9fQA6QKZL0wbMPfswQJZaMYgc7ahkP2GpNAWHbMtqRexMR1zj12ogHKTFfUeicCQd
         AU3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yK1eIhqjzQdTqboc0oZCC9ym7fRLIWgULkkZd7uFblQ=;
        fh=duChkFa/E2kWabgUefIiGPfQ6QToLSVTFmLa2BU06LQ=;
        b=eIY5GAJKOAdSNrX48kzVzEcnCp3wyVKqckntSg/VV6q/Hlxm4Vtf+Sx4lvZi5au4g8
         P3wOJxOrcS2NB6fYs2U6Yu16H5G64k7+024YUWcWRsSVdbQoobOWqsy+knGmjGs7lgzo
         FU6c0bF2hWIBfpe8TcAPSv46IlGGjCgQbVckvzIvvwszgTwDbuiAwb1VUntNTaxlAcR6
         Blw1oCHuyL7rsg84LKNJIakzN2Fz+YKSIL2lf9SN05CQqTfZFGMJCmNeZTdIdS19Cjgk
         Jdw7tpU/t3AtPVzSkZkmpEiSAF4zNAcVJkHi1p+EtY3BoB8+LnwE07z2qvRTSbmy/efe
         f4+w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796546074; x=1797150874; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yK1eIhqjzQdTqboc0oZCC9ym7fRLIWgULkkZd7uFblQ=;
        b=i2DNZooQihxTODRW5PffYSaXRXNjQeOW5m7lmnVcarvb1mXzE9WTEYVvJurAd7TiCJ
         0zULZUQ6TyR+OO9H4oRPlOzYyqmgRkO55/hX+TbqRUrP9bGpL5uqWHVNZoLigTpEEdLc
         zwquprbTDmPId/lJ7ELS5jjeKys/wAw1k8qFyKNKeE3cx+k3Zfq3rcfG9U7aij13gRJW
         LvhZWod05FSfKN8/7KqD5qylRhliA35cEp/Is9zxnoCuaBPN1XUn2MzSmqXSpmTee7kG
         wQ6WzgMQRPgOdmIjFJpVYeyRArFBqrDCBlMsyqlTjF15qLcA9BEh63GqBllpz/tcT2J9
         /asg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796546074; x=1797150874;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yK1eIhqjzQdTqboc0oZCC9ym7fRLIWgULkkZd7uFblQ=;
        b=gCQFSYHig7u0B5APKR/ACsv0SDKRkMmwwdIOgIlV14XV1h1mET+NJi0p2JrntQdMxI
         z/eLofi2UArm2BWniZmCOEEIyRn9bXlS2ENi2/cDVTK3J1Ne8c2rKaz//zP/sJBjNiRC
         CZ44BKKaeeB36x8PeSExz3AbaJ8KVupU4V+LxtRNiQKkXXFm/QpKOIFv5d5d0bYmMlTN
         B0zwrqsyoeX6ahFvIxMIzVptDsnhh8neBZiVIkH9iPp87f3gWNttiz1zv4Jr2ihdLMR2
         JsSzgEWCDHbyvCJr6AFjy3urGk0vGNyYGixeJ/FJx6/AjdIQY43N0pQ4lJ7Lm0CR/MxB
         4LrQ==
X-Forwarded-Encrypted: i=1; AL+hErGR5W1I+CRJpcai5gPdQ7jRTos2b6uKF0Ez3Xpr2I1IPFLY52fZlNaCJ5OU0NRGcLLni0FTx/Ee8EFjdSM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEsoudIFThyQez1TzwFahz8JMsL1XX+8sS39R/4vZ/yTQuHOyL3
	kax9g02iuj/gXaMR8tV6tRy1KYYsiY856d/bWxNnf0X/VJuD6lN5oiXpOSiqjtq0XDNITtqoWDJ
	PADlRrakQMMOeEJKqaQ9iREeDkozbT14=
X-Gm-Gg: AZFdTZeI788E0Y5joP+0syDrGXrRyoQF4IQvtvFdqj10VFkTqqbHDLEbsFxxVKYqdnx
	hUM5FirprIIBfOgIXR13Li4L1ermNtbExyoU4ghRvc9QmagQ0uwUOx8tjsu15MYwUq7/0nz7+Bg
	XaPIc3w73skijACfAx+wkji9K+m610oUs3BdbP+e664BX6eKeqWU8wK8PTZO1ALhHh8IH8vXbJm
	ZnuafqCfmsFNATUIutc7lz8UifZtju0PeqtjHOHm+HRFIlSa3e1fTjYrOKGw7nD8748loXvSjT/
	z7xsaoeDtRYJ9gfbEfHQKH4BvT3Dk1uOkSiATRHo3bicm1gWW1c2w0tQJXuNmCTxWHzwioEPq4s
	G4ALweCdGN2oFJ3yZSgTT3g+KPuRT2WkjdEtFqiSH/GwF5C7bv1RX+I7R3UtK
X-Received: by 2002:a05:690c:9d:b0:8b4:c1ef:e027 with SMTP id
 00721157ae682-8b5f5d02d27mr45762857b3.9.1796546074576; Sun, 06 Dec 2026
 00:34:34 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202100555.3122236-1-gye976@gmail.com> <29badb49-7a4c-44af-be4d-f464e949452b@ursulin.net>
 <fe7eedbe-02ff-412e-91c8-f81e937b12d9@ursulin.net> <CAKbEznsUgT=n=eya3gk3d-RTft7FsDh+J2ANh0UNpgN-wgiwSg@mail.gmail.com>
 <b1106df0b2336466d8fd47241951b4d878d4f3db.camel@mailbox.org>
In-Reply-To: <b1106df0b2336466d8fd47241951b4d878d4f3db.camel@mailbox.org>
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sun, 6 Dec 2026 17:34:23 +0900
X-Gm-Features: Aa3M54pYZoKLSuyaZ_jgfLG1TFS6837Yg9lJ7V2arGFo1U3EGSOY7-NAaC-Ujbg
Message-ID: <CAKbEznuUBefS+dB5ZjaDMZYTm+YGz405TX36vDGY5wBtvo1CtA@mail.gmail.com>
Subject: Re: [PATCH] accel/rocket: Parallelize independent jobs across cores
To: phasta@kernel.org
Cc: Tvrtko Ursulin <tursulin@ursulin.net>, Tomeu Vizoso <tomeu@tomeuvizoso.net>, 
	Oded Gabbay <ogabbay@kernel.org>, Heiko Stuebner <heiko@sntech.de>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
	dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Danilo Krummrich <dakr@kernel.org>, 
	=?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Philipp, Tvrtko,


Before answering inline, here is how I see the problem. Please correct
me where I'm wrong.

In short: the entity-to-scheduler step has drm_sched_pick_best(),
and I think the job-to-entity step needs the same kind of selection.

1. Why this need is new

- GPUs so far: the hardware spreads the workload of one job over its
  cores, or firmware assigns the jobs. So the software abstraction
  could be as simple as one FIFO per client (the entity) feeding one
  scheduler.

- NPUs like rocket: there are N cores and nothing in front of them
  that distributes jobs. One job runs on one core. So software has to
  spread the jobs of one client over the N cores, and one FIFO can't
  do that.

2. What follows from an entity being a FIFO

The jobs of one entity run one after the other. For example, 3
independent jobs in one entity still run one at a time, even with 3
idle cores.

-> One entity per core is needed, because jobs that should run in
   parallel must be in different entities.

-> Each job then needs an entity picked for it. pick_best() can't do
   this: it attaches an entity to a scheduler, and putting a job into
   an entity happens before that.

-> The entity-to-scheduler mapping can then be fixed 1:1. Once the jobs
   are spread over the entities, what runs in parallel is decided, and
   nothing is left to pick.

Tvrtko, you suggested giving all schedulers to all entities and letting
drm_sched_pick_best() spread them.
The above is why I kept them fixed instead.



On Thu, Dec 3, 2026 at 6:09=E2=80=AFPM Philipp Stanner <phasta@mailbox.org>=
 wrote:

> On Thu, 2026-12-03 at 13:12 +0900, Gyeyoung Baek wrote:
> > > > In general, the problem with why a single entity does not work real=
ly is
> > > > that drm_sched_entity_select_rq() has this artificial coupling
> > > > preventing run queue / scheduler changes while there are queued or
> > > > active jobs in the entity. In the ideal world it should work.
> > >
> > > Scratch this, I got confused due context switching. One entity should=
n't
> > > execute in parallel to itself is fundamental.
> >
> > Yes. So an entity alone can't run jobs that don't depend on each other
> > concurrently on the cores of hardware like rocket.
> >
> > I think drm_sched needs a new queue object, separate from the entity,
> > that orders jobs only by their dependencies:
> >
> > - An entity orders its jobs in two ways:
> >   1. the dependency fences of each job
> >   2. the order in which the jobs were queued
>
> I don't think that's a formally correct description. jobs within an
> entity are always ordered as FIFO, hence point 2 from your list.
>
> Dependency fences merely determine which entity is runnable.

Right, I was wrong. The dependency fences only decide whether the head
job can go, and the order is FIFO only. The summary above starts from
this.

> >
> > - The problem is 2. Because of it, a job waits for the job queued befor=
e
> >   it even without a dependency, so rocket had to work around it with on=
e
> >   entity per core.
>
> Can you elaborate a bit more how your hardware works. So what other
> drivers call their ring, for you consists of multiple cores, and each
> core can process 1 job in parallel?

To be exact, there is one ring (drm_gpu_scheduler) per core.
A core runs one job at a time, and the cores run in parallel.
No hardware or firmware in front of the cores distributes jobs.

> If my description above is correct, then it would seem that having one
> entity per core is the right thing to do. Or do they then not match the
> user(space) queues?

Agreed, one entity per core is right.

They don't match the userspace queues 1:1. rocket has no queue object;
one fd is one submission path. That leaves two ways to spread the jobs
over the entities:

1. Expose one queue per core to userspace, and userspace picks a queue
for each job.
2. Userspace submits to one path, and the kernel spreads the jobs.

The problem with 1 is that userspace can't know which core is idle. The
cores are shared by several processes, and only the kernel sees all of
the load.

So I think 2 is the right abstraction: userspace only submits jobs, and
the kernel decides which core runs them. The patch I sent does this.

> > - 1 can express 2: if each job depends on the previous one, we get 2.
> >   So an interface that orders jobs by 1 alone is the more general one.
> >
> > I also think drm_sched should provide this, as other multi-core
> > accelerators need the same (e.g. the thames driver). I only did it in
> > rocket to start small.
> >
> > Please let me know if I got anything wrong so far. Otherwise I'll send
> > an RFC.
>
> drm_sched is unfortunately not a very stable code base, so if we can
> avoid a big rework completely re-conceptualizing the concept of an
> entity, that would be kind of nice :(

Agreed, I don't want to touch entities or run-queues.
What I have in mind now is a small layer on top of entities,
which holds one entity per core and picks one for each job.

To sum up:
the patch I sent implements the job-to-entity selection inside rocket.
Other N-core hardware with nothing distributing jobs
needs the same logic, so I think it is better placed in drm_sched.

If nothing above is wrong, I'll send an RFC in this direction.

--=20
Thanks,
Gyeyoung
