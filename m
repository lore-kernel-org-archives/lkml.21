Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796332492;
	b=wNX8rvqZQZQPxzhnOUM2K17/mI1soVetN/S5VU1axOpTe7UYCXKy09JjrcxwNghcSufy
	 kXiH5MAYjTA6a6zz7b5OJN4HHw0pTA8iCPLOMFwnycZTlDimJGx18xozp5HiHoOL4JTwF
	 CN5dNxfJtPFgnB8psK0EPWb5i9fhkemsxknMYfBhxYJbKZfnG9ADaCOQTG0PyfjwNkBrD
	 bCfQpxe/21Y+cd/7qjxtOKc0RQTFLxnbFC+18Wjct1rSNHxBM4n2uonYq31TAnndqX+GB
	 5a+KJ539vDgDDot1HNjn2jB6d0OYq6qPwhR1rW+BF5MGaFJTX13gQZK2FOiTWhaN/lg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796332492;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=rPOQ6ZrnbDjC4xGJqQy3uEI1WgtljuRNDWIrpsSzEig=;
	b=FVCi186ers/2s7/16D2uK8QGaw86JgzmJAEVeM2FH/5kcDXKxp2i2Aw5cVX89wnS9kvK
	 yo7NRxakmE73qgWRhVkKQwXgvsPrbvH0Djy9HXQqGZ7DBDgkpTn6roNdIT4NmZhJxNRJC
	 8ES3Q5QEN6hrSaDD89WerHV3i3fLi7rE6yGVMNyC3aF3fXU5c0e1NeYr/YBscu0fE0TyE
	 DvWeueGXdMIkeEjlAToGuM24Bw0kR9k4+EMB+aFRDcncGnXCGYIeCx+l2y5sHakySM/Ai
	 jCDQ6VoeZZCiIUjdHpEGHAW96XpXBK+bE/ounE+xip60xpQA7qCKthiaA/wzA06uvYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=h5ySPPwS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED950606A33F
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 21:14:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED950606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=h5ySPPwS
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-55c7445cf85so11211cf.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 13:14:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796332491; cv=none;
        d=google.com; s=arc-20260327;
        b=H6LSKBeIuuZo1e7hmNDdqLXoT0CzdnK+LanHFoAq4jyoMMG3cyTM3pwwW4KJw7esb7
         I3sbN4kc5eDhmES31RNxFuLer7zsxwAy1RirqBiqMHXULMY20nyfjr7GJ0GHxp+60KGr
         uOmPBbINqJPLpMeYHf/N9pXpkpiDYY8xER1WPyb+jd8rMvLBV0pH5U6TgwerogwDNvzO
         BJHr4V5xiCby6yXeF5levS4As/0hembnWJGrgYSHfeu2HxX3ikrGVLTqk3mma2E6FM7A
         pDwS07oD2cLhCy8PP98uq/R5V0BrA7XmsDoVW8JLXsMqkeGiDY5qfGfQpjzdrTIC6tcp
         +zwg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=rPOQ6ZrnbDjC4xGJqQy3uEI1WgtljuRNDWIrpsSzEig=;
        fh=3+BExpeT5eSNOUvsZ0keHEuHZPGfYK9lrm+/9tlC3WM=;
        b=INFoll+JGDbbTjNf7TFvsXdKBT3ZNdAQRn2aHNF+0aK9t73LGy054uOeJ+N2NWQh2T
         x4c7RU3EB1XM3bHxoZ0L7G7ldZWhVX/p2YtFpR49hBecVLn5s43Bhm5bpY+54Aoc/wjX
         AU2IqsjNHx99DoljNgAsE9tTfC4W/jQtEqG8kFxUGJCbNPdnkKbJJTOjdH8wxDEcM0lS
         YVvLKVulqR4EXxD3R64T7rTN0vILtMUF+AJMwaBP+qb9GjqPRkCVqe/wfQFXJz/+PZCW
         WoOIYQMW1pOy2NL9tRxkmRck59kgMVa91NtPRZUwj/CEnYZC0NKCiXl2GH1kzqkl3vp+
         Ua+w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796332491; x=1796937291; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rPOQ6ZrnbDjC4xGJqQy3uEI1WgtljuRNDWIrpsSzEig=;
        b=h5ySPPwSbyeudEDGdOqvL3WcjQtaT9WHDCZ0pcacLUxVqbFCDzvpu0xDpDfLPZvg97
         dInplBSCCpCvvuXSIX9jKB5qiG9eHVZysKLPl8Dja9iYSJYjwHdfwCLaiP3JkNnd4wFg
         FqP+Y9jERRIipSjeBZHulRhJbRB9dsBVwWH/fxNweZ77WEfAcwQq3hjW/I/RuzFNdNux
         tjI2Ib1Fvq+fJ9VFmYRhyhAH/2QSjLYFCxA7ndeRT8pmuEA0oLX2LEBxdmBM1Rf1EVQ0
         g55UBXM1HknKgHpVcWdeUgQTjbYFp3EC/sHkF3OMFsJskBy7zYiRiCGXKJHz1NntYuR3
         40WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796332491; x=1796937291;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rPOQ6ZrnbDjC4xGJqQy3uEI1WgtljuRNDWIrpsSzEig=;
        b=h1p9dKbzILUzYPev+SN3OHqFhjMjzGw7tTWhNOMQ12TMC+5KoXYBdDMjCdnZ+gzl5Q
         Ab/iwpPUmokdsxjvqFNijc5E/XpORCyS9ky9+4lmMTCm2iVNFgZlTUCbgEOadG352+xI
         Y0afHDQMWRLPOamUolUhUnB8mAxi8qjD7iN176rATqOIMYIF+Yi2HoV303DfcYMVADqF
         GggZu5u2cPPQbCDiOT6mL58eUAxEnUWc+sOWcyGNJ/1+0uR3Jgjd4rHTCF1fksOxZeVz
         oCXGD4bTVBLPOCNF/yteNfDZ8WyKRHvau4l8w1uYlRSmFKxm8lPhU9s6Bf4ZGk1v6KUz
         wwTQ==
X-Forwarded-Encrypted: i=1; AL+hErHSRDxpBWF7ARCy8q3yQ5VbyrGIp6Usti+eUaaliNmdDDRPE6xJdFp+LuhSPVIk6ZVt3Tlr6sO9TojBbKg=@vger.kernel.org
X-Gm-Message-State: APuU4Z92b/cCtnARSSX1Ho7p2C5U+xKJZilsIT5SEL0c96DGfe8NE16X
	MrIHxuDcI/+Kd6TQXt2hPVuyjAwkW3KA27thO9ORRpWD47WSfPi7ao67kH3+xU8gdq2gNSfGerX
	hVHYZ1BfkRemhLlW/C0CHSWMa7konJhn03DgQJmop
X-Gm-Gg: AZFdTZdm2dPzj9yTYy4rIWmjeRK5Kq1ygEg8W+17YtTp9/gMRbBiqZAwBj6B4z8zcbJ
	IRbtQ2H9RgSHMsWUn0quC5/l9Y+HxQ4pQw053G75RZ6eDIINA64sTZXp8WxJr9WEWc82bLImxbZ
	g4lywHxo/E5CUf6lGpjLvxARJsY7ub7q/sM5hG2kmLvhVSECyYT8XTxA5uFvCq5KeqeHsUpGM2k
	q4eADg2W4woT2tO5J9EyC7tvDnKZEIJH/mKLzI2c+WuEP1Xjx+OI/9yLltcFwxJvuSBd7Vj44lz
	giESq5d6KRqI74zplhOLp/BcZtduLu5IG9Q8ErPo+ocWGif61jfbuP8OOgFJLNnbIc2LyyVwzWj
	peonuA7V8KzOG08T3mG5Pfzg5YnmMo7bmty32A+RzPeFEu8BMRAePCCA2M3UnwpbvNZs=
X-Received: by 2002:a05:622a:1f85:b0:55e:36e7:c45d with SMTP id
 d75a77b69052e-55e36e7c566mr416631cf.25.1796332490086; Thu, 03 Dec 2026
 13:14:50 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201235504.2534857-1-takano32@gmail.com> <20261202053312.2695722-1-takano32@gmail.com>
In-Reply-To: <20261202053312.2695722-1-takano32@gmail.com>
From: Ian Rogers <irogers@google.com>
Date: Thu, 3 Dec 2026 13:14:38 -0800
X-Gm-Features: Aa3M54oTXDvejEGHPNQUEAxuxw22IYwYLCtIx5l7ThXHyg7mKnrx08hcdsU7t6c
Message-ID: <CAP-5=fUOaOWU2bk5tzYGcbbY30-py9een3R7AitMw8eTN13+aA@mail.gmail.com>
Subject: Re: [PATCH v12] perf stat: Refuse a group mixing tool and kernel events
To: TAKANO Mitsuhiro <takano32@gmail.com>
Cc: linux-perf-users@vger.kernel.org, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Mark Rutland <mark.rutland@arm.com>, Hang Zhengyang <hang.zhengyang1010@gmail.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	linux-kernel@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 2, 2026 at 5:33 AM TAKANO Mitsuhiro <takano32@gmail.com> wrote:
> +hybrid_core_types() {
> +  awk 'function bare(name) {
> +         gsub(/\/$/, "", name)
> +         sub(/^[^\/]*\//, "", name)
> +         return name
> +       }
> +       FNR == NR {
> +         sub(/#.*/, "")
> +         if ($1 ~ /^[0-9][0-9,.]*$/)
> +           counted[bare($(NF))] = 1
> +         next
> +       }
> +       /<not counted>/ {
> +         sub(/#.*/, "")
> +         if (bare($(NF)) in counted)
> +           found = 1
> +       }
> +       END { exit !found }' "${out}" "${out}"
> +}

Thanks for fixing the get_group_fd() errno handling and the
perf-stat.txt wording   I verified the C changes on a hybrid Intel x86
machine (`perf stat -e '{cycles:k,instructions:k}' -- true` now shows
the expected perf_event_paranoid diagnostic, and mixed tool/kernel
groups are cleanly refused).

When testing `stat+tool_group.sh` on that hybrid x86 box (cpu_core on
CPUs 0-15, cpu_atom on CPUs 16-27), I hit two test issues:

1. In `hybrid_core_types()`, perf stat appends `(0.00%)` at the end of
   `<not counted>` lines:

     <not counted>      cpu_atom/cycles/u
                         (0.00%)
            300325      cpu_core/cycles/u

   Because `sub(/#.*/, "")` does not strip `(0.00%)`, `$(NF)` evaluates
   to `"(0.00%)"` rather than `cpu_atom/cycles/u` (`$3`), so
   `hybrid_core_types()` returns false and all four accepted `cycles`
   cases fail on hybrid x86. Using `$3` on `<not counted>` lines (or
   stripping the trailing `([0-9.]+%)` before `$(NF)`) should fix it.

2. Expanding on Sashiko's `-C 0` comment: once the `cpu/online` regex
   is fixed to match ranges like `0-27`, running
   `perf stat -C 0 -e '{cycles,duration_time}' -- true` on this hybrid
   machine actually hits a pre-existing infinite loop in
   `evsel__group_desc()` (`util/evsel.c`), because
   `perf_evlist__propagate_maps()` removes `cpu_atom/cycles/` (empty
   CPU intersection with `-C 0`) via `list_del_init()` while
   `duration_time->core.leader` still points to the removed evsel.
   Using an explicit core PMU that covers the chosen CPU (e.g. picking
   an online CPU from the PMU's `cpus` file, such as
   `cpu_core/cycles/` on `-C 0` or `-C 16` for `cpu_atom`) avoids
   triggering that separate libperf bug in this test.

Otherwise the C and documentation changes look good to me.

Thanks,
Ian
