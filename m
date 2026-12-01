Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796143688;
	b=yS41bNNXUuU9wTlT7CNedPLfAtaSV7BECtaO4eHrUMnFLZNGBhTJI0fawaHor6X2uc3d
	 iop3phvk3qHK3Yh4w1IDPc3eZjCXNcMxI9XLKTwKiytvGOuledDTM/H9c5MhqoBZtIWqF
	 JdP8m12EXle1y/mTM0z+WLOEjetdckoVUOa4I9gHvBVw3T5p9WTKsDy8HDJ1nk/eWmJHf
	 Vz20Ys/KiEw3+zvhftEbFUwCa+XS8ms2uXHEo4tBGfAf5+vFeSXsUn34460Lf7obX4Pf7
	 s8FRy/++7xoHWVYVKjNMafOdWa/HmEhRF5yc/gBCl0EMEG9vLJBXPQFXQiY1xfS9kEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143688;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9731d9S18flPFHFQ9tq7uXN7HxcoBqbsS+uwVkFyrTo=;
	b=L3MCQTTc3ZVZMwddDdJzW3kTSWAVF4DqkR3xjHfMCnKt58o1cw7s6trTwdJ9iLY0hzFv
	 PqvrTa7i3kUfdGuusA9Q91GbR3i3jaMfXluDjs7z+cdPgVtL3TS2XvFR8cNn13EUqXXL/
	 SekDUHN9UGkXXWsyJv7cVupMcwLzXdWDZ51tBUH2/1NqwqMGQEdA/4yfGIbl+iql2OrlX
	 szaghxFM95d9/4U+Rj0Y9vA8Lq+CDehsFRMxYZVLnMyxfhRPgy1Mj/u5QAunDQwk0TxBV
	 HCMK3MNyREDrbLZ7zmvbFxZYim4DYaugs5FXV000EodW0Euf9L57UDCndxmLu+rILBg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GwjBAZsp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52563606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 16:48:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52563606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GwjBAZsp
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-54492d8a988so3012551cf.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 08:48:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796143687; cv=none;
        d=google.com; s=arc-20260327;
        b=R6rXzIDPHG+kBBZF6pAlpQeavvB4k8Ps2s7nFaXaag799jIqtBPZQPWdbAgJ3sV3j9
         TGPPccMJGAb+RJiV4Z0WVGEkxqpn6hpxzrYXo+zyPxgfoevsPf1CVA/YSS/hQsfZ04yS
         BYc7MR6FfUFk1dURHiSSfe/js2dHbPdqqUVuvt4bAs4pflh+GD8XWrgcIArjarXeSVGF
         nwA5B6STQ6r+6VDzfOEeiDOrXF7dR9MLs0DjBW4BdtcbT3NS973s/tdzpjdY9VV7Kzn/
         KkHtVYFgjwNnL50w0ADn04krv4iDeGSXkN9v/9pvKYn6BivLspUTFlG1QCGcV+zv+fHs
         Vxqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9731d9S18flPFHFQ9tq7uXN7HxcoBqbsS+uwVkFyrTo=;
        fh=XqricYcOHNLTUuuyFTwGAioS9qmLi+dcGgPL1lkKSxE=;
        b=QTr3ea8SP3amz/CEEspTpxUdtgKRwN1sPy4JHclBKsfmb0KzbX0sVMUyb3KJxJgvCS
         nCJmIFmD52ruwCPRFYyoVcFcgrifnVZeK4bkoudaX/39S3KhLNHNwbHUUbWUM0x7qkZD
         2ZRpFFYS2SvQgZL0Ame01nMMDbCI2JMIq1dHjfFyZrZK8zToF7Ec/iYbpS8uYZpjJzVx
         oQnkCZBOQGf7Qjuep5IHBpEWhYGgTCSZlaSPniFixX9aunGV65NV3Tocu8mbuv+97NIc
         4fVc0R2guN19vOfqaPQCZCgPxHOAeJsbYu2mJIVwDYO/KyfJyEURYrShO17bPg6V3s+H
         MckA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796143687; x=1796748487; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9731d9S18flPFHFQ9tq7uXN7HxcoBqbsS+uwVkFyrTo=;
        b=GwjBAZsphS8KBiyx62+qYirA/2IP+VIM+BmaX+H4xOEdaTAFLEAFJ2MUSY388OGvZz
         LNIBXT6+YDcA3ZQpqS+7XC8LwFrXzXejFY+JE/M42f+WdsjFli4IwMWit2frBZE7XLU0
         hz96rxOj3y17aOX+wnVC3y7kvBHvlOvSkmVbVP4GeqOW9Ey0eQJJ3ufEPDYO2UcEob79
         wvzf5RBIrzrky42SZGLsI7/Db+jb15qv64+fJyFujY9Dj7xl6lHsoOKj3oEXZICpvy76
         EZid4W2LWKd7e1dRkuw5yAtNoWx63moTLmu9KwxPVYjozTSss2If5KKHgMmwafBfG1K8
         McJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796143687; x=1796748487;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9731d9S18flPFHFQ9tq7uXN7HxcoBqbsS+uwVkFyrTo=;
        b=KOtyPKBqSIxgd8gTKAu3gC/BLggRsAJoomIEvpN91B/PIh37qsCJ+vC5rWJA4Lqa+W
         pmIeo2VMlXhbLhRm4Msewg75ICG1Nq+MO9VWTaCq2oSDuB4pB4mDPJDROhDLjZqpmMi0
         l3kbP5l6QdA3S/2QJlZ7NSrEbayee2KZz7ouuLUxTiVk66HDT+FlKRzvYShUVCDDAjRv
         PNq2fG10fun5hm9iCpI8Z5Xw3MjimK+De8Qmn4HeT6ElxRwgCt7zgy/Ewdm0xERhdxaU
         y5crL9S2UbrWbrj5yU0ttUBJc6s4A6ZQchXcZgbrw3rH1sNS3bOW+LM0H/7RLgAZFt7m
         GMzw==
X-Forwarded-Encrypted: i=1; AL+hErETmxXjB7Uh7U5pyzZw704snqiVuRCuMJPKoHOwPthaMMGSM/emM03OntW5TD8tr+2dx9Ec+uIm97nJQts=@vger.kernel.org
X-Gm-Message-State: APuU4Z/aYt1/2f4zdduju+2IC+EKYlYMjYd6vYV365qFA6YlMuRVbtIT
	m6xOQNlMeUqgPLDRxXTvn6S52YPeqoC0b7AeS13YxURbOB031Cdch+kIxwDaRWjmukfc/QrHgkm
	Sw7y78KOXro4XVdX8vGGZJU8C5DsOnrE32O2S2Rhh
X-Gm-Gg: AZFdTZd9Q/VtVOP8YCQiyWRl1Qwf1/G2b2/fWDTbOjIzQOiHrOBnD2j/Hb72fFv1xSU
	fFq/5/j/OzeyieJaHoRubqWQ8//32Gi8T7pu7d/3T09ew3YhO1X4xx8SBXOVx5VvcUfnc4G9+FZ
	W3/6BA0yGqRzig0wm2QhoVEBfepZHnHTIECS5HQnkfkYDlmXweDyNnUw1WkVqe17OFxgZPxlYVN
	cr4ibs/q+tRlASCqz5XX2KIdDE+sksfiKqEl9S4joKmZJDnT/1lddXYhjQNbXJtMC7F6I9QILlP
	BJhzKqSxEeFlZxz7BQOcANknbAWRErb44/3Rkpr6HhDMWrIu1xPcBqejr8cUklXuAZ/XgCFJwWB
	wRwr6zuVa1/nE6PNMP5pcfwHGps7L0jHiNYwetn7TjmNwYYJYnUgaetfS0waRpQmDwBQ=
X-Received: by 2002:a05:622a:4d0a:b0:535:9aa3:5ebb with SMTP id
 d75a77b69052e-55d88ff9c22mr94369591cf.8.1796143686301; Tue, 01 Dec 2026
 08:48:06 -0800 (PST)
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
 <CAP-5=fVySYQe860+JMpTGm2RE=MPZQB_eKAoJrC-75mb+KY+GQ@mail.gmail.com> <20261201091858.GE2883950@noisy.programming.kicks-ass.net>
In-Reply-To: <20261201091858.GE2883950@noisy.programming.kicks-ass.net>
From: Ian Rogers <irogers@google.com>
Date: Tue, 1 Dec 2026 08:47:55 -0800
X-Gm-Features: Aa3M54pN_LXvd-gLI85ADiIHFqwd607PMV_Mwz6luQKNGWSE064_-b97gvTraGI
Message-ID: <CAP-5=fWpyX6DKxRV_8o8XeCM00_3MhUNuLfyzHhfZBH9UMocXQ@mail.gmail.com>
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

On Tue, Dec 1, 2026 at 1:19=E2=80=AFAM Peter Zijlstra <peterz@infradead.org=
> wrote:
>
> On Mon, Nov 30, 2026 at 10:42:55AM -0800, Ian Rogers wrote:
> > On Wed, Nov 25, 2026 at 5:02=E2=80=AFAM Peter Zijlstra <peterz@infradea=
d.org> wrote:
> > >
> > > On Wed, Nov 25, 2026 at 01:37:12PM +0100, Peter Zijlstra wrote:
> > > > On Tue, Nov 24, 2026 at 10:52:28PM -0800, Ian Rogers wrote:
> > > > > @@ -4134,6 +4154,21 @@ struct merge_sched_data {
> > > > >     enum event_type_t event_type;
> > > > >  };
> > > > >
> > > > > +static void group_set_inactive(struct perf_event *group_event)
> > > > > +{
> > > > > +   struct perf_event *sibling;
> > > > > +
> > > > > +   perf_event_set_state(group_event, PERF_EVENT_STATE_INACTIVE);
> > > > > +
> > > > > +   for_each_sibling_event(sibling, group_event) {
> > > > > +           if (sibling->state =3D=3D PERF_EVENT_STATE_ON)
> > > > > +                   perf_event_set_state(sibling, PERF_EVENT_STAT=
E_INACTIVE);
> > > > > +   }
> > > > > +
> > > > > +   list_add_tail(&group_event->active_list,
> > > > > +                 &group_event->pmu_ctx->flexible_inactive);
> > > > > +}
> > >
> > > This whole thing looks dodgy as well. This feels like
> > > __perf_effective_state() needs an update or something.
> >
> >
> > Thanks for the review, Peter! I've sent v4 addressing all of these:
> > https://lore.kernel.org/linux-perf-users/8b61be11e09ae7f663253cde769eff=
5456ebc263.1796063587.git.irogers@google.com/
> >
> > - Took your state diagram and comment cleanup in perf_event.h.
> > - Updated __perf_effective_state() and perf_event_set_state() so enable=
d
> >   (ON) siblings inherit INACTIVE from their group leader, removing
> >   group_set_inactive() (while promoting ON siblings to INACTIVE on
> >   flexible_inactive if an INACTIVE leader is detached).
> > - De-duplicated the pending_disable path in event_sched_out().
> > - Updated merge_sched_in() to branch directly on group_can_go_on() and
> >   group_sched_in() rather than testing event->state =3D=3D ON. In
> >   event_sched_in(), reverting the speculative ACTIVE back to ON keeps
> >   siblings in ON and matches group_error: rollback so merge_sched_in()
> >   remains the single place transitioning ON -> {ERROR, INACTIVE}.
> >
>
> I've got to ask; are you vibing this? There seem to be random changes in
> the patch not listed above that make review harder than it wants to be.
>
> Eg. there is now a shortcut in group_sched_out() that avoids iterating
> the siblings when !active. This then leads to other weirdness.


Fair criticism - I used an AI assistant to help iterate and test
between v3 and v4, and I didn't keep the v3->v4 diff tight enough or
list all of the resulting churn in my reply. Sorry for wasting your
review time.

Specifically, the unlisted changes in v4 were:

1. group_sched_out() / group_update_userpage() move:
   Once siblings stayed in ON (inheriting INACTIVE via
   __perf_effective_state()), group_sched_out() iterating siblings would
   hit `event->state < INACTIVE` and skip updating sibling userpages.
   That led to moving event_update_userpage()/group_update_userpage() up
   in core.c, calling group_update_userpage() from event_sched_out(),
   and adding the `if (!active) return;` shortcut in group_sched_out().
   Looking at it again, calling group_update_userpage() inside
   event_sched_out() and moving those helpers 1,600 lines up is ugly and
   unnecessary =E2=80=94 if group_sched_out() itself handles the !active ca=
se
   (or updates userpages there instead of in event_sched_out()), none of
   that weirdness is needed.

2. READ_ONCE() in __perf_effective_state():
   Was added so `leader->state` isn't loaded twice in the two checks
   from lockless calc_timer_values() callers.

3. `if (event->state <=3D PERF_EVENT_STATE_OFF)` in merge_sched_in():
   Previously implicit in `if (event->state =3D=3D PERF_EVENT_STATE_ON)` to
   avoid overwriting OFF if group_sched_in()'s rollback consumed
   pending_disable.

4. `bool inactive` passed to perf_group_detach() /
   perf_promote_sibling_to_leader():
   Because siblings now stay ON, __event_disable() clears the leader's
   INACTIVE state before perf_group_detach() runs, so without recording
   that the detached leader was INACTIVE, promoted siblings would stay
   ON and stop accruing enabled time.

Before I send a cleaner v5, I'd appreciate a quick sanity check on two
things:
- Is the `__perf_effective_state()` + `perf_event_set_state()` direction
  for INACTIVE siblings what you had in mind (with the group_sched_out /
  userpage weirdness cleaned up)?
- For event_sched_in() / merge_sched_in(), do you prefer keeping
  event_sched_in() reverting its speculative ACTIVE back to ON (with
  merge_sched_in() doing ON -> {ERROR,INACTIVE}), or would you rather
  see the state transition structured differently?

Thanks,
Ian
