Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796064189;
	b=Ote55tIRZgwztQF/BFzbHrX+ah5NpIiMN+GD9C0Qbs5O/wJyPg17BiScG0LhdhfBRBE0
	 e6KjhIUADFxSNkr2ptZsR/tFTfPUQzfJI+4PJ858sYyoVRzh9oE63unY2WxTVA9hj8GIV
	 AyZ3GdO7sSK2L/Cb55eLdZ/W/OuHyIAYXYV5CctxclWOxjytrA5bGDuTi0XH2b8l6mHoS
	 7l+dAtrUari1EU0/rRh6V9lU37hBX8Cc3u146JVRcXJcsFAtWJI5v82GGiXe3UaJSsucv
	 vsf2sWeqftQFGvrKUJ73+qy9MMJSUu4dCoqmHrb0QQDr3ICaZxSKB2V3TNV1YG1ZiAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796064189;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=tGswOtodanwel2IDBIAfqg5vEy4MYkqoElkDuX/jHEQ=;
	b=upDEPjTvgCX99Z+hxtfk+CB2u+4t1yqCkmxgbs0vrQH0s5wnVy84ylWt9GbMPm6dcrt/
	 ulZbrX/Z6kgSrRwEFBrgekshsMslPDOX+6Vx5KKWT25ZkmmEGmcz7ph60b2/XV66LJaqR
	 DiVAam1tSKPUb4HYzFY6yw+mk05aIuAMDHToXqHup5Xoowwj/A6T93vgWKeYsaHhJWUDS
	 FvNGKwisWYQlv7FqOMEO5LZYgzZ4VQ2fwfGoQlWp3WnK9fkM+YPjN4eOlAzbFaanL3DHL
	 a+1NiqC1TDMEV/ARX3qb44MqwwE/S6/0BlMW+PNXy7Dh+fqq6d4aOy+Tt3Wa7hb88Fw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pu3PqnPD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E629606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 18:43:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E629606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pu3PqnPD
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-55c7445cf85so2350341cf.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:43:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796064188; cv=none;
        d=google.com; s=arc-20260327;
        b=Dil/r0JYB2NqzEXRrp8tT/7fZhubKxHaosfSFhvJrAZVKSBrJ4QheWFIMxfZs4rl1Q
         w4F2DLDmeLWi3tgRADiCp9pSVyRZHpmpJIAvyM/NNxvIBuX4L7vmHl1YaqG7k8Xm+Cpk
         IjdnsDgqiyK2Pfpdnb/VxgseFFpLcpAtlKCoIYMY8EMk3YsrSlfialjWzGPEboCJFVyz
         1ST2BWRpet3iznrLurQScOYl2XK58yUJBvHtKhD4rCgiVLTb6QaXTPST2If9IGImCX/W
         VSC79TVzcewxr7AcERb/b4GRn1FzyeSXTKgazx4ky0rofZV55ADY0A1gZQbXjcQV1V+C
         1UUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tGswOtodanwel2IDBIAfqg5vEy4MYkqoElkDuX/jHEQ=;
        fh=Die7gK+7Wbxo8Ld1vYdTgJfaG0DGXl6dUuisw5ZTQoE=;
        b=E40bkw6R9XrPMcSfahF1EN+BsqCzoMJkLjfilQthajZXRhncKqY69YBq9a+2hrUWhI
         sl6Yyrkx9o2NHaNMO5YE/HUT0uRc14DUBARAJt40GeGGfTNXFqjtuXIoIq0D5WacR4W/
         kODirz0iBQy5W2uJozw9Kbzma5h98Yk8i4V/UXmU57sHx5PJi5ombSgx9UX36GprTc7e
         KGyzTrsDRxRg87qYCdKb751krB8qRolERKsz0SDj+dIrPkfVErh3ds9cDCYq5POgmZjE
         /wo6qORxtjP4Bvmlw+Yz+k+V/tq8wpA39Ye82Je7NFKZjPIxQNGslim0A634epVKklW9
         3aZQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796064188; x=1796668988; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tGswOtodanwel2IDBIAfqg5vEy4MYkqoElkDuX/jHEQ=;
        b=pu3PqnPDufcGJ9IhiY8Sgd5WlpGhf4GeoFgEzTEkYncQC6zWryYzN5Ime7tTI6lEa9
         7wEOTHdg/JZV98Lwllv9yRVklGhK/+a+IQBYEIE1lRkg7OuyPspo2OEhx1hN+kiPBHW3
         TM+KtykIIFHUMzevJKT8Q3qGV3+7QS1TqUhkMQrUo5Hn96enteOBcn3zVNUCvFv4qCtM
         Y8HLv5qoBH/Gfk9JUXZzuYO635ApXLVbQBemSRTqcyh/N0bhGu+CQ8vHL3WEGR3MSzTn
         vNd7DmAV1EsAT60tKwMNbtImkJaHSRrPaZubcc18V3hzd3IWugnzX4dLjuUlMP+RhWAw
         IJ5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796064188; x=1796668988;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tGswOtodanwel2IDBIAfqg5vEy4MYkqoElkDuX/jHEQ=;
        b=zDt0PDsGfVNnPh/FQJMl3EFOGgXoENAhmhg1mGXa1F9ePhu92NlxvJifKbvB3d2zdV
         0iwvZoz06DR87d0PCHvQQJRI76H1Jj4ME5EEun05Oehb6RffGjrwmAMECUU0Ry6VIc3R
         rifePzxa42DPyEFYrRvRmFTfhnb4g/ZpxVHICifgr/uLD41tnhyOQuCk0PKbdOi3MwcY
         XAMNFd2+mLCh/MmEzdMBehGjq+n1mC8BnfGUwQgaLDUSAB2XTojxngzL0p2cQgwXtvAX
         AXLozMdypVDXMTJfs8gU/9FUZ0IVV9ZABD5ee+PH4EY5EBFVFCSgIVJN0tjxoGGTa2GE
         y50w==
X-Forwarded-Encrypted: i=1; AL+hErGeW3Hf6tbT4ryG52XR/nnRjrwdFvJzkXdMytfy1koBsxhLbhFNfTSidmcQpDT2U78ajW6bdpDMV6U+ZvA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+kyt8JY08imLRn7uRjvEOL4dVoKR7T4cHK6AoXdNaNhrLLeNlk
	0ySkvKVXlQ6hr3qeBIPdzTl1p7expDSn/gk2S7FZk3KYFSMYAXJewkL42pf0QS8jamE2aDLxAZe
	ZtIkaLyXBZP+7Y3+fErav2BnarxLq3vm1KEPny0c+
X-Gm-Gg: AZFdTZdZq8TRQmC3hQAGNlhE988MVcqT9VM+hZVDPnEg/nBSdlhb8alxsHsybTQtNQy
	8wjSJ76CldOxdK1HKbSxemIo4faF9ug4liZWTMdiA0syWQ8JphsvWCISaObtjJ0SOCuZS7VNPay
	tPCRgv5EZn7eaVTgb8droJI9KhvdJgxPgjlH5Me+4KT7Mvu2zAGtR1dGgLcjNQJv/Shpi1y2pS1
	z/i0Kve3a9tPjsd/ijZye+oS2lUhxi7dnRQ/ZVGDzXd4Gth1EWggFQl+3iAcOWpnX9ahZOC9nt6
	3Dibql2/IATVU4bodhyrY/iq7+qScqxITYsdcIq59XCz/Yq7RNKcWA2Ia7SiNdEtGZZitOIHbFE
	J2LZOSAnFVarUSUbZo1Iv9oFAx7fojQXndhhP4EDwirAA4RuWD5YQqK71VX84QNsbgBo=
X-Received: by 2002:a05:622a:4d0a:b0:535:9aa3:5ebb with SMTP id
 d75a77b69052e-55d88ff9c22mr72589031cf.8.1796064187232; Mon, 30 Nov 2026
 10:43:07 -0800 (PST)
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
 <20261125123712.GP1813469@noisy.programming.kicks-ass.net> <20261125130233.GO2669272@noisy.programming.kicks-ass.net>
In-Reply-To: <20261125130233.GO2669272@noisy.programming.kicks-ass.net>
From: Ian Rogers <irogers@google.com>
Date: Mon, 30 Nov 2026 10:42:55 -0800
X-Gm-Features: Aa3M54rELbr61-VroTBlQXoFK-r82fVLP-R66Tc93SRMpxm0tVbU_yevbpTi4BU
Message-ID: <CAP-5=fVySYQe860+JMpTGm2RE=MPZQB_eKAoJrC-75mb+KY+GQ@mail.gmail.com>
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

On Wed, Nov 25, 2026 at 5:02=E2=80=AFAM Peter Zijlstra <peterz@infradead.or=
g> wrote:
>
> On Wed, Nov 25, 2026 at 01:37:12PM +0100, Peter Zijlstra wrote:
> > On Tue, Nov 24, 2026 at 10:52:28PM -0800, Ian Rogers wrote:
> > > @@ -4134,6 +4154,21 @@ struct merge_sched_data {
> > >     enum event_type_t event_type;
> > >  };
> > >
> > > +static void group_set_inactive(struct perf_event *group_event)
> > > +{
> > > +   struct perf_event *sibling;
> > > +
> > > +   perf_event_set_state(group_event, PERF_EVENT_STATE_INACTIVE);
> > > +
> > > +   for_each_sibling_event(sibling, group_event) {
> > > +           if (sibling->state =3D=3D PERF_EVENT_STATE_ON)
> > > +                   perf_event_set_state(sibling, PERF_EVENT_STATE_IN=
ACTIVE);
> > > +   }
> > > +
> > > +   list_add_tail(&group_event->active_list,
> > > +                 &group_event->pmu_ctx->flexible_inactive);
> > > +}
>
> This whole thing looks dodgy as well. This feels like
> __perf_effective_state() needs an update or something.


Thanks for the review, Peter! I've sent v4 addressing all of these:
https://lore.kernel.org/linux-perf-users/8b61be11e09ae7f663253cde769eff5456=
ebc263.1796063587.git.irogers@google.com/

- Took your state diagram and comment cleanup in perf_event.h.
- Updated __perf_effective_state() and perf_event_set_state() so enabled
  (ON) siblings inherit INACTIVE from their group leader, removing
  group_set_inactive() (while promoting ON siblings to INACTIVE on
  flexible_inactive if an INACTIVE leader is detached).
- De-duplicated the pending_disable path in event_sched_out().
- Updated merge_sched_in() to branch directly on group_can_go_on() and
  group_sched_in() rather than testing event->state =3D=3D ON. In
  event_sched_in(), reverting the speculative ACTIVE back to ON keeps
  siblings in ON and matches group_error: rollback so merge_sched_in()
  remains the single place transitioning ON -> {ERROR, INACTIVE}.

Thanks,
Ian
