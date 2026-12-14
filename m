Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797288333;
	b=KMbQnml9TZr4A8izMB6upqymxKtCn9AGBHGJWAsoNFveG8aS7QbOTktX/Y7gVx7b2wiN
	 tMk3TGZ+IK5uQbtIhLIHh0/H+L84gQk6cODJGQHmYNJpQPgdXdOYwXt5e+WaLzCX4Otv2
	 UOSqirVoZBLXxuXP4NgAjauwTZoHAXH1ETaiXTMdBXK9m1vqQsGrJf4/LL+Sa4Jp/QxFz
	 pZleIXAEYRi4IIS/62aRUcNBgHGbrMtaU0nsQgrVgoWzqW9P1sSQvF9ALOMe1sk3V7vOG
	 G7SPoH83i7wj9O2qody8jf2yncwu/MAuzuw3M1J1fpl1Gq6f5QRCW1YMPD1QrnCVBSA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797288333;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=drUT6fHnkGf67B3JpwaGk2GjngSnx/2/0bpLdvlYcA0=;
	b=jo3cJ1kdThUihpEDOgGlxnTlFxEPQ0jG/3deAftB5GH+qGYlihBYK9cf69DpsJIGZ0dT
	 Eyt+ZiKSymU5jFWEGwtT2wPZWGtOAyeSSF7gf7N/ZRF0GGWasxXkXkx1wDErmUVfYJ7mu
	 NFP59nVDmOgucSJiQyY3EyxrRZuCq4sIPX1xVq1z6cSW9wvx9Elvd2IjFzAeuawF5xfCO
	 PNm058p2JDbI7yDNJJtWwdQNg04UgXzJB9QbCCvkjekxkf0LsVP+1CKhbHZYqAnI7sRn9
	 pjNlvFScIJR67XK6+dMzZGoHxEnrmx4K0ysR6ekF7Tol4IfuV7i/sLhicnVhO7bVdjQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RZ5SGRIk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFD4F606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 22:45:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFD4F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RZ5SGRIk
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-55c7445cf85so97221cf.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:45:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797288332; cv=none;
        d=google.com; s=arc-20260327;
        b=eBaJqOtxZ6k5nY9Y5+z2/kpxaFlB2sLK8iBW0v1kUlvGTm4LcbZ7149PV6RorHO68w
         cWoHBCpT+04wsSa9HGf6FIMhhHyDsd4H/m21j4k1nhQTYlExNAuI+UCxhc9c59Jhb9Jy
         XTDW7PmO8AeelFpIN1nVRPKebe5CubV/A2obf5pDYMQ9OOyYszEgSojMaEfyJQjCLVY5
         zAYqkBuzZY8G4dhZbHzwB5zJl+lBYHY3JW9emi/Y1e+pNHpRA0depjcyY0MFovP2kxdQ
         mxY5QYlc2hdUomn+BznNK14pGLmmumaAOWXWrIReREFNqVHCnJ/pQzOjpYMj0/HmLQro
         0Nqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=drUT6fHnkGf67B3JpwaGk2GjngSnx/2/0bpLdvlYcA0=;
        fh=LGkiozhSfkAfoe4eSZbNpg+Iid2STGvUDIjI1s1s/wk=;
        b=QtNFaTGcwpQMAuPIxErRbUmt72fSZ1gOVzQA4qEpf5v3BU4KxK0xkr2dyhFwRJiNXs
         Xmyn6fVQto1BZYKi/EPJcC2/qwzo3CFHjlrOYzt9UapobYOwu80X+JCvFop6pT3RKrpj
         MjS1ydKgCwSFnXOKhnyNndshKV9ToPhe1hWTtNpsxu/FL5ThZUfLsXYhs5T5ytqPZYmX
         MR25Y9q9UCbOw6c2nVriIacALg+zLQO1LA5StQOaSpHD5M1arV4q4tw85SiSjhpxHEgK
         JDv0+ofuhKJkNWxrqH4gONEZT83qsB97Fv2hm9hJstv9M1ycUfke5xSyDYJGvtNOf4R7
         hang==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797288332; x=1797893132; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=drUT6fHnkGf67B3JpwaGk2GjngSnx/2/0bpLdvlYcA0=;
        b=RZ5SGRIkpYhbll7ywPP0UgTDOvAJuU7W4WtsjGN9nWfqDfOSPQgJR45dc9ggIEWDrB
         b3TvwrjKApPPIIfV2XIKbm4vFu793tljv/X3XCahTDWCS5HGBN+9tXk6L1L03jY0dB3a
         I7AzG1dPhKbW3XmYLEo0oDfMhlFdYWtYgYBIGsv/RC942CfBsPyM26XtkXFo2XuMQ1qF
         zNJNeMejvLFBBTnvulrJ53OwUQ7OpNBMmUc7Aov6TSQeG6ObZKORulqkubqftq+GQgQz
         QY12/IIrOeVbP5s3uqDp8iKoFt0n8Ycs5MEKWcCx56XBOsUYdXE879v8GceHoKdWi3Be
         TfDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797288332; x=1797893132;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=drUT6fHnkGf67B3JpwaGk2GjngSnx/2/0bpLdvlYcA0=;
        b=IQpmY7gVm+FuitaXDozTc3Q8BRJIR9KDa+jPnp9SFXlQwOHIgApNmJVOLpQcqcWPAM
         1E5H4auEYFLWzLM7jPvIxqeXPHSxtgSqmxB0HguwaepLkb5v20DIu3QCGNMGtOeJb6QF
         pqu4BUpBpVobUQFwNUnBnJCIgVzPc5iYURmCD6DzjfO+RdbyTHrxx4T25A9O41pXCmq0
         TDnVSgMnYYSS2t7w8jlUliPMr15DvHGqMeegbzEBBfQRb1g+C5YZLIpdFjdsOk8znA9K
         D3CblDE6XoPBSoVB3mCtwfPisYlscr6dtZwFk2rOnonNfWav7A7+0lwm+Fu7VvL29YBB
         1s/Q==
X-Forwarded-Encrypted: i=1; AL+hErGrQQX5FUD6bYnXwzuoITETSpDMUPFMfT4pwux/lYbC0fR4U4EwxiN32h6OCRkIYyOnH+s/UF9x5KKPako=@vger.kernel.org
X-Gm-Message-State: APuU4Z8eyOmmNm9/Hq+O+4fAGSlM72YybkTbu0YtU0F6bIYUHhufrZYA
	i1eq/LEX6IYcCQhGf/6eRbcEZqhWOq2/E436PPuEf9B41bt7LBoOLyRvF1iKGVGonzf1eZxQfO9
	tPVm0R06WJxfYmOVjpnLgaDmRqJ/Rkb1JJrbJ+O1zaOFHIqOToOoCUqbM
X-Gm-Gg: AZFdTZfwtPlYRQ4aZsNFiOV9+9EJG9mUg2l7VV00c2Yvz2Vs9UpvNiWYdqi0ORVbbLb
	o6zRDsqQXea7dCVyOD2MldPGeRWstYh9HMa9QDxF6OJHgp50FYlL42xejLHkhIWOiMruI6JMlPW
	GNMIMJ1uds5YFmh/XKo9ur1pHxlPnaYwAwsV4kDQGRe7LgvVgjeMMSHUztLMle1VylRMr3x8jEF
	JTNmc7C8PpPcJekSdGE6Y3nYFHQkPGkPXZPELJjijAw4WCIlpkhKTAE4EKFKRJDbNKxMwUL70uD
	gZ/IXQ8ToTDJtd32I5f3N7ET24+3DenGNM/w6rBs2G71rTs/eHYv44MbJdvEAlrNQv8d+SvsAPz
	JJ1iixtHtxfi7dp2yE46+yV8md0KTdwKF8YU6yv0iffM/YMGiEI3DJtXlRRh1nZitZb2pYlNsCN
	K3In+EgEzsK091sQ==
X-Received: by 2002:a05:622a:244b:b0:55e:ddf1:a6c0 with SMTP id
 d75a77b69052e-5602f41eb53mr3417931cf.30.1797288331247; Mon, 14 Dec 2026
 14:45:31 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204061123.2477233-1-irogers@google.com>
In-Reply-To: <20261204061123.2477233-1-irogers@google.com>
From: Ian Rogers <irogers@google.com>
Date: Mon, 14 Dec 2026 14:45:20 -0800
X-Gm-Features: Aa3M54qkaYAGgTXcer0zFGMhAi8H1nmIYmVjqsPxM7EI2_BE_kcmxtX2mHJIw-0
Message-ID: <CAP-5=fUdzQn1bkaM=Tn02A829F+Xu6WETT4pPhG7fVv-4FzHsA@mail.gmail.com>
Subject: Re: [PATCH v3] libperf evlist: Update group leader and nr_members in perf_evlist__remove()
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 10:11=E2=80=AFPM Ian Rogers <irogers@google.com> wro=
te:
>
> perf_evlist__remove() deletes the evsel from evlist->entries via
> list_del_init() without updating group leadership or member counts:
>
> 1. If the removed evsel is a group leader, remaining members in the
>    evlist keep a dangling leader pointer to the detached evsel whose
>    list_head now points to itself. Subsequent group walks such as
>    for_each_group_evsel() in evsel__group_desc() then spin in an
>    infinite loop.
>
>    This can be triggered directly on hybrid x86 systems (for example,
>    with cpu_core on CPUs 0-15 and cpu_atom on CPUs 16-27):
>
>      $ perf stat -C 0 -e '{cycles,duration_time}' -- true
>
>    The parser regroups this into '{cpu_atom/cycles/,duration_time},
>    cpu_core/cycles/', __perf_evlist__propagate_maps() removes
>    cpu_atom/cycles/ because its CPU intersection with -C 0 is empty,
>    leaving duration_time->core.leader pointing to the removed
>    cpu_atom/cycles/, and evlist__check_cpu_maps() hangs forever in
>    evsel__group_desc().
>
> 2. If the removed evsel is a non-leader group member, its leader's
>    nr_members is never decremented, leaving stale group sizes.
>
> Update perf_evlist__remove() to dissolve the group (making each
> remaining member its own leader with nr_members =3D 0) when removing a
> group leader, decrement leader->nr_members when removing a non-leader
> member, and reset the removed evsel's leader and nr_members. Dissolving
> rather than promoting a remaining member avoids promoting a
> non-perf_event_open PMU event (such as duration_time or user_time in
> '{cycles,duration_time,task-clock}') to be the leader of kernel or
> software events, and avoids losing leader-only metadata such as
> group_name.
>
> Add unit tests in tools/lib/perf/tests/test-evlist.c covering direct
> removal and empty-CPU map propagation removal for both group leaders and
> group members.
>
> Fixes: f7e36d02d771 ("libperf: evlist: Fix --cpu argument on hybrid platf=
orm")
> Signed-off-by: Ian Rogers <irogers@google.com>

Ping.

Thanks,
Ian
