Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797289673;
	b=GFfmgNattQvrYLxiiSmqYL0pbTvmAOQO0Fz0AotZ3hfJrb7wJp64zt3BOYE3KenmB5Yo
	 By74vvFIdjPHMadndRujPWKQ8aTJCwYeOCsh3/SFBt5CJquDkiVJrbFeSxVKx7nLYBOKR
	 4ugUsIIQjrRHFcoFNVSx5SuoZtbHHswMSA9EU2NCtIdu8qUTmP5vYJkFAKDe2Nkh8Jzii
	 SyMu6pykzFMlVAzRRJj1L5qPA92E77xJkycgeOM8vZclP8mEKehJz9UKRvtP/Ts8fcOVy
	 71JCdk+FRey1ged8Q4y8PQqAjXFuYs7P948xGjiaLBRjwT5UBOQoDsFZ4F9KURt1IYw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797289673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=OJZp9roR6x8FHmkXopzqGfnhz3RSVwT+QVTSPRoTSZ4=;
	b=spjoMF+8D5y+mljdCjiUrV9zuZusI2dcPcdwj0xH163VVkO84yhdqIViDgglX78PvpAT
	 lv7tMHGF0K8uFh3igK9ltcnep15nHqJjCdXnky+7WE9aPEf6FHlWL3W7G/NII8oVZKApZ
	 zCBtPv8Hra/ZoZh0/qUBkiLPzQxoK3mKenOMOUtCmEPz/0WBPx9JPZuSudktfckpl/D6l
	 34haJsvyF+HRy2ynf3S6Us6ofMwGzQg9BEXu1fjG5aHIXh5bAIqCEwXzuUD15qy0zNAXr
	 SuJNH8EpRoiDSJHaXVbAJuhgVVQ5/yPqRxkbjoOk4QNAuB5zqdkUkOXvjhSwZwOw6DA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VD7QYP2u;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21FC5606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 23:07:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21FC5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VD7QYP2u
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b589050416so238682c88.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:07:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797289672; cv=none;
        d=google.com; s=arc-20260327;
        b=b74WjfgBeWG4oWxjRRUEm6iUW4Hk5BmiU47PpS7hjCbSmKiAacLikq9rcn0bBZ6RHH
         d1aYSvu4p+4hwM0JDSqmtIESqFahU+A/9/jPIAxwpQGWsZ6R/wFFz5LQ0aKSL/vOpYlk
         aRzdiCLhGkDoKHHE5nPWdq5mSF5DA+RavgKX589Mg/4LNPbKTWdmKbRBbhwc/NnVI57y
         ORuLzfpjFCh5Pt3sUVU75H9/lg2B/heoByzt8VmclDnBo0kQJR2w+e6XsyVCHjCOFXG1
         sNIn16knneit9CdfAcXoP7uiuYvCsQoSpk1J9LyQt0H+kgD4mKd60TmT41N1y6Bc0aGg
         w7YA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=OJZp9roR6x8FHmkXopzqGfnhz3RSVwT+QVTSPRoTSZ4=;
        fh=TQKNQfCLCTQBnm72UrDEmmtS6pWnYKxk5SceYIk1YLQ=;
        b=YBkQaiYpmQT0dvb5xiVhiyR5Q5TjxVjeazjjB2Toc1WTQYx98XacG40bmPeKJ3D7pl
         jfLod7dSP3YYiKqr9f6O0BUjTyWp89dSMrCt9eRxCDD+N9cMvR64XWoIgmss6xL9G8uO
         7pqXT8Xftj3jsr611lDuEIxlJAOKzAGIvdW2bJzrOGTw4zDU3feYlb2o7ZfcOP6N4G5e
         2pJZDGp3Wea4mWFgtzlD4SUSq5/S+J+Vz56x5+geL22I+SHK/MHr3nthla7dADK2svK0
         khcs3a09H+Ao88b8ZrUkOQXkZNEzm8Yiwit1lJblLyXVArL/GOUgyNuIJ8uNbOB0oYlg
         ZywA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797289672; x=1797894472; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OJZp9roR6x8FHmkXopzqGfnhz3RSVwT+QVTSPRoTSZ4=;
        b=VD7QYP2uw5WxxwB5e+z9COc/tYDZwgAaSOA3rWUXhi/4+z4iBFQBt/RURTUZic7WLO
         ysNRs9AfXJKpGFZtEDmKg63m586+AU/9EHX/xzZUaTzq5gQ4gBTfDpwu1KTpYKWglsKV
         1FxqIbfUCyJcfqiV6BqI0k4/wq3OAx50sae6p7UrOhSBgo6RNl/dlPdftNmHBR9gE+Hs
         Qj417ht563S4YUjefxZzLMct6j4i/gHGz+Y5BrsrR3R5e/bXvGBeajG5WY+Ud6Hoqg9r
         pbyfpulKl9VLxgDtYu20fzk+lk8ZWlGyorl+AjVpmxRjjS2pvSS8qc7k9aodfmtLkITM
         klGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797289672; x=1797894472;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OJZp9roR6x8FHmkXopzqGfnhz3RSVwT+QVTSPRoTSZ4=;
        b=KOTZRonld9XKZ3SG6CCocxs5Qw2q47SVHRRULQ8vJ//R5qhzkhhBhJF26t6fwP7xXP
         ht/wbRqi7UXf3Lvb2crVFBBCX7gqmNPOb53iPmtcJb6WEFw/gKGtSA6CGlnQhO+swHn4
         r20uJ4O7ui4RiDeQ23GLNlaHhyLV1dgQJ+1TAWBRxuPGfT+cnEK5bO68rdMiZKsUfQ2J
         j4aPa5oj5nJu3s3A/OxDL6oncAuPQeUgl0x/swFqUjJkJs1hUzHl4t9gky0xTWAo+Pj4
         o4Zb7wlV2l/KJCj0t0gbkO2P3975JpsNMB/snWtsXbp7AvOF6X5NOJ1ss98NkrvAZZqV
         VrJg==
X-Forwarded-Encrypted: i=1; AL+hErG3QGbcKbJJ2vPmUE8V8x2vasAsYodXl6lwp5SbzykGvs7fuKJZpRoGA0I/2zIK7neGEGnL+fbjNO625iI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+MsoJEP6KLWHjCAkAgK368xSQL6pp0PleMIyQ6nUfsBAfPjgTD
	ETrUOzBnNywsS03eduJdMz6lKz0TQKPNJwRitRh9NWSlFh3uMHUceEbd5SDsyd1BI24eb9cEYtk
	AGiG/X0Q3Fq09eTVKv76AcApa57pl6RsUU5xpvota
X-Gm-Gg: AZFdTZfJ/zKyOV7XQzh8X7m9ERbN0ZYonbaFIIZHCjgxuEidCWPhhU/ww16wZMeRKVl
	AX99x5oEOCNTcPmyFwXY7NeZwIS479yQPCMHda3MvVxidghm8sQmntLBl9F2mvpXDKYAp1NMzga
	kty3SXoIPbPyDe67w8sRz625bYEn+owIzipIrfJG7I6iloGF+gVu+0wmH7ivrtZzsGmouwkRGPH
	rL9Bl7SMFgDoR6RkWXUoU8o8DeKuwA+DYQ6yWkBNgpNZdoYZ5SHkCcUooERc2N9Tu90bDCv6PLZ
	t5cjdhHbaqI3eSAgua5M1jalydxPr+DmqCQktcgBZmIYuhNvt6WsHD8rOC9LvMFJtmSbwRsBdmR
	oQUbVEsEggzhvL/kYwvTKbhfDr5NdtNmM055uoM3XfOZ692/zZaNyM89y
X-Received: by 2002:a05:701b:240e:b0:1b6:2c3f:d952 with SMTP id
 a92af1059eb24-1b62c3fda7emr4929753c88.7.1797289671392; Mon, 14 Dec 2026
 15:07:51 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208003233.2129953-1-ctshao@google.com> <MW4PR12MB6777AD04945DDCFFD7B6530FA0502@MW4PR12MB6777.namprd12.prod.outlook.com>
In-Reply-To: <MW4PR12MB6777AD04945DDCFFD7B6530FA0502@MW4PR12MB6777.namprd12.prod.outlook.com>
From: Chun-Tse Shao <ctshao@google.com>
Date: Mon, 14 Dec 2026 15:07:14 -0800
X-Gm-Features: Aa3M54rPZ-RvnPjEitC53twFchgQfIcdBC4kxVsd-QTYscZNBV6qNyCX-tCdUwk
Message-ID: <CAJpZYjWMi2MZEg1d_DaOqhhG0_y+h-PUNGRZimoTkBttV9Gqfw@mail.gmail.com>
Subject: Re: [PATCH] perf vendor events arm64: Add Tegra410 UCF SLC read
 hit/miss metrics
To: Besar Wicaksono <bwicaksono@nvidia.com>
Cc: Stephane Eranian <eranian@google.com>, Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, John Garry <john.garry@linux.dev>, 
	Will Deacon <will@kernel.org>, James Clark <james.clark@linaro.org>, 
	Mike Leach <mike.leach@arm.com>, Leo Yan <leo.yan@linux.dev>, 
	"linux-perf-users@vger.kernel.org" <linux-perf-users@vger.kernel.org>, 
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Ian Rogers <irogers@google.com>, Matt Ochs <mochs@nvidia.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 9:10=E2=80=AFAM Besar Wicaksono <bwicaksono@nvidia.=
com> wrote:
>
>
>
> > -----Original Message-----
> > From: Chun-Tse Shao <ctshao@google.com>
> > Sent: Tuesday, December 8, 2026 12:33 AM
> > To: Peter Zijlstra <peterz@infradead.org>; Ingo Molnar
> > <mingo@redhat.com>; Arnaldo Carvalho de Melo <acme@kernel.org>;
> > Namhyung Kim <namhyung@kernel.org>; Ian Rogers
> > <irogers@google.com>
> > Cc: Besar Wicaksono <bwicaksono@nvidia.com>; Stephane Eranian
> > <eranian@google.com>; Mark Rutland <mark.rutland@arm.com>;
> > Alexander Shishkin <alexander.shishkin@linux.intel.com>; Jiri Olsa
> > <jolsa@kernel.org>; Adrian Hunter <adrian.hunter@intel.com>; John Garry
> > <john.garry@linux.dev>; Will Deacon <will@kernel.org>; James Clark
> > <james.clark@linaro.org>; Mike Leach <mike.leach@arm.com>; Leo Yan
> > <leo.yan@linux.dev>; linux-perf-users@vger.kernel.org; linux-arm-
> > kernel@lists.infradead.org; linux-kernel@vger.kernel.org; Chun-Tse Shao
> > <ctshao@google.com>
> > Subject: [PATCH] perf vendor events arm64: Add Tegra410 UCF SLC read
> > hit/miss metrics
> >
> >
> > Add L3 (System Level Cache, SLC) read access rate, hit rate, and miss
> > rate metrics to NVIDIA Tegra410's uncore-ucf.json using
> > UCF_SLC_ACCESS_RD
> > and UCF_SLC_HIT_RD. On Tegra410, the SLC in the Unified Coherence Fabri=
c
> > (UCF) serves as the per-socket unified L3 cache.
> >
> > The metrics are placed in MetricGroup "UCF_SLC;l3":
> >
> >   ucf_slc_rd_accesses: L3 (SLC) read accesses per second.
> >   ucf_slc_rd_hit_rate: L3 (SLC) read hit rate (%).
> >   ucf_slc_rd_miss_rate: L3 (SLC) read miss rate (%).
> >
> > Clamp the denominator of ucf_slc_rd_hit_rate and ucf_slc_rd_miss_rate t=
o
> > max(UCF_SLC_ACCESS_RD, UCF_SLC_HIT_RD) so hit rate stays <=3D 100% and
> > miss
> > rate stays >=3D 0% under counter multiplexing or boundary skew, while
> > keeping ucf_slc_rd_accesses on the single event UCF_SLC_ACCESS_RD.
> >
> > Signed-off-by: Chun-Tse Shao <ctshao@google.com>
> > ---
> >  .../arch/arm64/nvidia/t410/uncore-ucf.json    | 27
> > +++++++++++++++++++
> >  1 file changed, 27 insertions(+)
> >
> > diff --git a/tools/perf/pmu-events/arch/arm64/nvidia/t410/uncore-
> > ucf.json b/tools/perf/pmu-events/arch/arm64/nvidia/t410/uncore-
> > ucf.json
> > index 9cb964f7c53d..8df2498da49b 100644
> > --- a/tools/perf/pmu-events/arch/arm64/nvidia/t410/uncore-ucf.json
> > +++ b/tools/perf/pmu-events/arch/arm64/nvidia/t410/uncore-ucf.json
> > @@ -760,5 +760,32 @@
> >          "BriefDescription": "Average SLC-to-memory write bandwidth for
> > remote memory, for traffic initiated by a remote socket.",
> >          "PublicDescription": "Average SLC-to-memory write bandwidth fo=
r
> > remote memory, for traffic initiated by a remote socket. Includes write=
-
> > backs, attributed as described for UCF_SLC_WB. Data-bearing snoop
> > responses to evictions by a home SLC in another socket or a connected
> > GPU's GL2 are not counted (see UCF_SLC_WB).",
> >          "Unit": "nvidia_ucf_pmu_"
> > +    },
> > +    {
> > +        "MetricName": "ucf_slc_rd_accesses",
>
> This can be read as a count. How about ucf_slc_rd_access_rate?
>
> > +        "MetricGroup": "UCF_SLC;l3",
> > +        "MetricExpr": "d_ratio(UCF_SLC_ACCESS_RD, duration_time)",
> > +        "ScaleUnit": "1accesses per sec",
>
> Could we use "1requests per sec" to match the description below?
>
> > +        "BriefDescription": "Average L3 (SLC) read accesses per second=
.",
> > +        "PublicDescription": "Average L3 (System Level Cache, SLC) rea=
d
> > accesses per second across all sources and destinations. On Tegra410, t=
he
> > SLC in the UCF serves as the per-socket unified L3 cache.",
>
> Both descriptions can be read as accesses made by the SLC. May I suggest:
>
>   Brief: "Average rate of inbound read requests to the SLC (L3 cache)."
>   Public: "Average rate of inbound read requests to the SLC (L3 cache), i=
n
>   requests per second, across...
>
> The other two metrics have the same ambiguity. Maybe rephrase it with:
> "Percentage of inbound read requests across all sources and
> destinations that hit/miss the SLC (L3 cache) ..."
>
> > +        "Unit": "nvidia_ucf_pmu_"
> > +    },
> > +    {
> > +        "MetricName": "ucf_slc_rd_hit_rate",
> > +        "MetricGroup": "UCF_SLC;l3",
> > +        "MetricExpr": "d_ratio(UCF_SLC_HIT_RD, max(UCF_SLC_ACCESS_RD,
> > UCF_SLC_HIT_RD))",
> > +        "ScaleUnit": "100%",
> > +        "BriefDescription": "L3 (SLC) read hit rate.",
> > +        "PublicDescription": "Percentage of L3 (System Level Cache, SL=
C) read
> > requests across all sources and destinations that hit in the SLC's L3 c=
ache or
> > in a peer requester cache.",
> > +        "Unit": "nvidia_ucf_pmu_"
> > +    },
> > +    {
> > +        "MetricName": "ucf_slc_rd_miss_rate",
> > +        "MetricGroup": "UCF_SLC;l3",
> > +        "MetricExpr": "d_ratio(max(UCF_SLC_ACCESS_RD, UCF_SLC_HIT_RD) =
-
> > UCF_SLC_HIT_RD, max(UCF_SLC_ACCESS_RD, UCF_SLC_HIT_RD))",
> > +        "ScaleUnit": "100%",
> > +        "BriefDescription": "L3 (SLC) read miss rate.",
> > +        "PublicDescription": "Percentage of L3 (System Level Cache, SL=
C) read
> > requests across all sources and destinations that miss in the SLC's L3 =
cache
> > and peer requester caches.",
> > +        "Unit": "nvidia_ucf_pmu_"
> >      }
>
> Since hit/miss are percentages, how about replacing "rate" with "ratio", =
i.e
> ucf_slc_rd_hit_ratio and ucf_slc_rd_miss_ratio?
> And on the brief description, e.g: "Hit ratio of inbound read requests to=
 the SLC..."
>
> Regards,
> Besar

Thanks for your review, Besar. Please check the v2 patch:
lore.kernel.org/20261214230214.1487114-1-ctshao@google.com/
>
> >  ]
> > --
> > 2.56.1.987.g2ec0ab4260-goog
>
