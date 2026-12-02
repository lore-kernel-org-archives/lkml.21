Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796235879;
	b=OLj5rG3WNG/8ChgetOFU/8BdGe6bc7kZu0fVrDzC+sz5bOpyaHOxaVEjut0FV0e7BDZW
	 dd5QYh5YXDgjNeQUJkTFArijQ5hpHxZCEJV3qwCuKSQ3quLzcpDCOM49ZFSjr+jQgSrgt
	 CaOUjd1CK0TT11Z+HntPsnBStRDDDHdz2z/5zsJnv9OOI40+57y+flts5ks3+zQ5w8YYV
	 z5Se3w2ysgg6Xe1FjwLLFM81D8rUNfCb+wsHYUEE/v9FzvALtVKv8+rFwDsEhQdAJ7AKV
	 Bf9tO0y5AJhR/Q0VAnXGBJFH/qjuL3a2XGZrzfudusbKiWdKh0puGQxOiEpnVRJaNnQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796235879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=tVuMgifrZftgiXksAkYoJqn6wMEcpr4mZSTyhPeIiV8=;
	b=ieNFtqfMsQcmnukufJuqY2JCJwn0aiqToYmjgCwSNZv1p+W/B6seLiKZQaYIVZlsPAPr
	 zAO4jr7xL2Tn5xgJYYRI8xuPWg9wPhTx9qoakabvqfTU9ZgOC75Ylw0Ql0ysD7Gl9pvD/
	 jW2/nArDKUPPYxN1RNX7xugrm4CQ5E3y39UOQDIEZcBszEp3SDOB5jvcolK6mWjZRwJam
	 9Q0FdA6J96XOvWXiA8gpbiXnWCxyRICjVVojyfgzzc67SlQoiiyIDExaYAgUZZCPYHqel
	 hVmQCFy/7AD3B0PVTIJcZAxQ6rOuFKyirZD596cDDB6NMioLaEwORmqjZ9FuMvQsDVQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ooOVZbw+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F4EA606A32C
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 18:24:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F4EA606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ooOVZbw+
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-55df91cf1e0so13401cf.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 10:24:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796235878; cv=none;
        d=google.com; s=arc-20260327;
        b=rMXNPSd9zMfLemxkx0XVD94Dmv31NUx0+lGAFqmWsKLW7LhcocMq9ktL9CUQbuV9nh
         g2sHN7+4dXkYviv+56IKZWUXyOucBwkxqIm34y9vd9zodNcQ0F1sfMrvnUwhsaWCEE21
         x+ZnN/zXSpVXz9Ne7MdKlu/mB0A6xRR7e18TFqEMk4r0XnkPnV/ICDyNMhzy1IOjK5Vi
         SGrRXzHSW2Go1Ueww+wtiFlh9hWAjBgcFYcN2wJg0pJhP3HJIXMJ97LP3CE8zwH9cow9
         nc4dZCv/Zw6sUrMHw+Lfg59NAfrDCe27Mwpx5iV+Ur6csArIm5gSavN2GdSm06VDB8N5
         Zv+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tVuMgifrZftgiXksAkYoJqn6wMEcpr4mZSTyhPeIiV8=;
        fh=wuNmcx1cFMmBgbHeOqCw4Fq3DWa5TFssQBYwl6H+/P0=;
        b=hoZ0dJ+kxO1RjFzufShp8BgMZBp6y/YTPBoqbuVFpiLwuD4bIaTrlayX6NrUq5liEa
         bx5IEClBR7HvSugLcYVG/vfs3EED8IOHyDrH58bWc7r4Zx5rkJ0MXe62t4n9Hj/u8w/Z
         UblP5WzKy8GVyqJbs16V/eK+foppRhXKcSSBoUP2SAxSOE/E4Txq7Hgfhm6diCWvovTe
         pxduJrCHB0+7AG2INW1b2JnOk4Xlqx6ZvLJwl8EQO1B9On0aFGDbTyUNxwln2YjdOHqp
         XIplUmpIVNUHcFi5DHWNC6EJIAMk0+Y4WIvhEnmlOYedgSlY0zIniND9vrVCoC85/JNf
         bsEg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796235878; x=1796840678; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tVuMgifrZftgiXksAkYoJqn6wMEcpr4mZSTyhPeIiV8=;
        b=ooOVZbw+F0/Y3aascPgWexQukDMg1dyhg9BWpd0tyWt2ZjCM8QP3yQ+9NC9NToXp0R
         g4LTMQjaybM3casJYii4um9HWdk+bn4PzmbO3YpYbD0RXu9fn24WX02QJn6xCPa4vAQN
         ccoksKN3L18h/kUVVMqChXhBDCoy9WTUAPh6pv+7uViEJBPGqjzmUTDrhQDMfvi7SXfL
         VW5pCg3vTnU5/RO0zhlDY0Z2qLjfAA7SpoRlT/AfLmet/jnXTJ8I+BL6BnDjvPOUzCfp
         1Syt+gxq0h4Uzchzz6ApfedAiVUYvmK8LXkMY7OOs5VRTx99d3IOnVwnmbmdc1jaufQp
         7IdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796235878; x=1796840678;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tVuMgifrZftgiXksAkYoJqn6wMEcpr4mZSTyhPeIiV8=;
        b=c8PeYWGQK4fiexEW2inlTM+xZYsF/0cs67VLib6fVgLxnd6Qe8czyUQE3ptgPy0PCd
         /0FJ2FC/PAtPltMlaFEJvqrmSyD2uBjhnDIcQmbj+YYFtieduTJvpoPDWz8W304I2/HK
         uvRA7sr3Hc81ciMfGsb/8B9oCzlm4ZxbDyqrfs1qOpNuGRD5BtK9Hmx2dyMBSMsIp2RZ
         MNB4NMOXyfUybjx1jeQtSc1l6k5CGgnKsAieuGIdShHIqhToehZ4peLFD8B3PLoEJuxr
         yUI/kn/DzSmXtNe5VjVP4MhF0bAGRHndHOmDyL5E1fXmc8n59TPE852pW6Om48J7cDER
         L/7g==
X-Forwarded-Encrypted: i=1; AL+hErEBWjz5B9d4AVgrcaTsKAXLXkVo4urarn7pVM6WeMuL1muO0X7fwyWik++AUKUZlzfXz1beVvUAUaBhvII=@vger.kernel.org
X-Gm-Message-State: APuU4Z/8M3irkOwAhTHgWLdTQ1/8rCrClYQ3ncpxtTBs4FmDB5bmbY9O
	4BX0ArR083Uuq0NyYQUca0UN0lzDNla68mAZ63SkYXoVvRBIZxinK3buUXghMlRg5WnUZvRDOVN
	udxnb7cTWNYTNBmXYH5owFKETw9KHhvqx/+5hP1Xc
X-Gm-Gg: AZFdTZff/A13pdO5UbOwFP57Q1hPmj9nAfQcqipuxPoMxN8Lp35qX+aK0/GsRR8OH3N
	+T2OxKbiKHWPl0e0U2XsV8g3COvpJ3v3aCaufWXhQ+rKZQpIJq2Q884GWsrbX1X18YH5cdXwm1x
	Wl31h1INagV07Q34uZgNltXp5Apm0loZ30bMT76b2xWA2rrdkkBa9rr16oYFfMJFMiFA6IL2lS4
	rTaI/1G4MCkMeTOvHaiA2HC1N8K2zzx43MYmtZ8VzMJVbdGyRxFgKbd3gGl3tzLOkSEbCe1+lDb
	3vXYICeYuUE+mfSNO81Av/J2HkWE9jzUc8ErI9yGxDdptQOQT76q6MZoMgXn/5x5CtWIbmS+rcx
	tB3Drj1Nix7OTXwBIZcGPc8Gfwz3ol+JmNNeOIF8+E8f1rJ9GpC+NegWXbvMKybTI4IQ=
X-Received: by 2002:a05:622a:a888:b0:532:eff8:3491 with SMTP id
 d75a77b69052e-55e1af2ffc9mr19472141cf.14.1796235877283; Wed, 02 Dec 2026
 10:24:37 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <80d983c5713537f5743b69e9b35ced1177e4732e.1795589380.git.irogers@google.com>
 <20261125123712.GP1813469@noisy.programming.kicks-ass.net>
 <20261125130233.GO2669272@noisy.programming.kicks-ass.net>
 <CAP-5=fVySYQe860+JMpTGm2RE=MPZQB_eKAoJrC-75mb+KY+GQ@mail.gmail.com>
 <20261201091858.GE2883950@noisy.programming.kicks-ass.net>
 <CAP-5=fWpyX6DKxRV_8o8XeCM00_3MhUNuLfyzHhfZBH9UMocXQ@mail.gmail.com>
 <20261202101737.GF2883950@noisy.programming.kicks-ass.net> <20261202142639.GE83911@noisy.programming.kicks-ass.net>
In-Reply-To: <20261202142639.GE83911@noisy.programming.kicks-ass.net>
From: Ian Rogers <irogers@google.com>
Date: Wed, 2 Dec 2026 10:24:26 -0800
X-Gm-Features: Aa3M54pa3qq9rRZKatm6sWvGqOgmgwMaSl1hdd18ekv34BvcADF2TuYbiNwr_WU
Message-ID: <CAP-5=fXDz_Nrw0FmY+Dt6dnUkCeoZXTQbFL9PrzTJN_woK55VA@mail.gmail.com>
Subject: Re: [PATCH v3 1/2] perf/core: Add PERF_EVENT_STATE_ON to fix filtered
 event enabled time
To: Peter Zijlstra <peterz@infradead.org>
Cc: Ingo Molnar <mingo@kernel.org>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
	Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Andi Kleen <ak@linux.intel.com>, Dapeng Mi <dapeng1.mi@linux.intel.com>, 
	Kan Liang <kan.liang@linux.intel.com>, Thomas Falcon <thomas.falcon@intel.com>, 
	Stephane Eranian <eranian@google.com>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 6:26 AM Peter Zijlstra <peterz@infradead.org> wrote:
>
> I'm not sure I got the purpose of that flexible_inactive list; things
> seems to work fine by throwing everything on the flexible_active list.
>
> The actual active events are first on the list -- per construction, so
> the rotation stuff should 'just work'. And the frequency thing already
> filters on '=3D=3D ACTIVE'. And I don't think there are other users of th=
at
> list.

Putting them on flexible_active is much cleaner =E2=80=94 it drops the extr=
a
list from perf_event_pmu_context, removes the second loop in
__pmu_ctx_sched_out(), and turns perf_promote_sibling_to_leader() into a
one-line check.

One tiny ordering edge case to watch with sharing flexible_active: if an
ACTIVE flexible group leader is detached (DETACH_GROUP) while INACTIVE
events are already on flexible_active, perf_promote_sibling_to_leader()
using list_add_tail() would place the promoted ACTIVE sibling *after*
the INACTIVE entries, so ctx_event_to_rotate() would then rotate an
INACTIVE event instead of the ACTIVE sibling. Using list_add() for
ACTIVE (and list_add_tail() for INACTIVE) in
perf_promote_sibling_to_leader() preserves the active-before-inactive
ordering.

> All this does mean the 'enabled' time changes meaning, but I could not
> convince myself that matters for anybody.

Right =E2=80=94 for filtered-out events (hybrid PMUs, task+CPU, cgroups),
enabled time now tracks time the event was actually eligible to run
rather than time while filtered out, which aligns with tools assuming
enabled > running implies multiplexing and scaling by enabled / running.

> Is the Fixes tag actually correct; did I really break it? The enabled
> time has always been about >STATE_OFF.

Good catch - you didn't break it and I agree we should drop the Fixes
tag. Enabled time has accrued whenever state > PERF_EVENT_STATE_OFF
since the original OFF/INACTIVE/ACTIVE state machine, so task+CPU and
cgroup filtered events behaved this way even before 0d3d73aac2ff or
PMU-level filtering for ARM big.LITTLE (66eb579e66ec) and Intel hybrid
(f83d2f91d259). Hybrid/big.LITTLE just made the problem much more
visible in practice because unpinned per-task core PMU events routinely
migrate across core types and get scaled as if multiplexed. Dropping the
Fixes tag also avoids pulling a change in total_time_enabled semantics
into stable kernels via autosel.

> > - For event_sched_in() / merge_sched_in(), do you prefer keeping
> >   event_sched_in() reverting its speculative ACTIVE back to ON (with
> >   merge_sched_in() doing ON -> {ERROR,INACTIVE}), or would you rather
> >   see the state transition structured differently?
>
> I got rid of that speculative 'ON' thing, but I'm not convinced of the
> result, see below.

Replacing event_update_userpage()/group_update_userpage() in-place with
event_set_inactive()/group_set_inactive() looks much cleaner than the v4
detour. A few bugs I spotted in the draft patch above:

1. In group_sched_in()'s partial_tail loop:
   - `if (partial_tail) perf_event_set_state(event, PERF_EVENT_STATE_INACTI=
VE);`
     is missing `if (event->state <=3D PERF_EVENT_STATE_OFF) continue;`,
     so it will transition disabled (OFF) siblings in the tail to
     INACTIVE.
   - For a *pinned* group that fails on a sibling or commit_txn(),
     group_error: moves all siblings to PERF_EVENT_STATE_INACTIVE while
     merge_sched_in() only sets the leader to ERROR, leaving the
     siblings stuck in INACTIVE (so if the leader is later re-enabled on
     a filtered CPU or detached, those siblings remain INACTIVE).
   - Similarly, if __event_sched_out(group_event, ...) in group_error:
     consumes pending_disable and moves the leader to OFF, siblings
     already transitioned to INACTIVE earlier in the loop remain stuck
     in INACTIVE when merge_sched_in() exits at `state <=3D OFF`.

   Since merge_sched_in() already calls group_set_inactive(event) for
   flexible groups (and sets ERROR for pinned groups), having
   event_sched_in() and group_error: simply roll back to ON (no
   __event_sched_out() or partial_tail) avoids all three cases and keeps
   the single ON -> {ERROR, INACTIVE} transition in merge_sched_in().

2. In __perf_event_enable(), without __perf_effective_state(), enabling
   a disabled sibling while its group leader is INACTIVE needs to match
   the leader's state:

       if (leader !=3D event && leader->state !=3D PERF_EVENT_STATE_ACTIVE)=
 {
           if (leader->state =3D=3D PERF_EVENT_STATE_INACTIVE)
               event_set_inactive(event); /* or set_state + userpage */
           return;
       }

   Otherwise the newly enabled sibling stays ON and accrues 0 enabled
   time while the leader is INACTIVE (until the next rotation, or
   indefinitely if counters are held by pinned events).

Happy to fold those into your version and re-test (including hybrid +
pinned-blocked/rollback tests) if this direction looks good to you.

Thanks,
Ian
