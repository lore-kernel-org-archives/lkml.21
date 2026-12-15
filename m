Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349987;
	b=c2qsJXLmirP0VezDsdZk7ObMUbtuKe0HoPHBK3f6xIurhh4lTZLUj9eOVxs5KEOZxuy0
	 ykHTWPdx4KEn/mZWjdmKsaUpicwgH2Pb28wS1UXpFAPAwMeXevwysSimApKwSpTqcBjWX
	 RMPILy2XxVn6KuK4lV4dX6PnufXeuiAOtJUppC10ZX0+x1ugE4pysppsPI8fQfDr05rQ+
	 MIbaJDnyJzzGPZPjbNWzJDtXmJzuyW++UE4LLliZjmJ66z9QzpiC7pqp41nNADCiSworu
	 M2KbEDZfEeAtG5VncSGWnDTRM85Z45gPyMsL6T4/5FJi9WZCGQruoI+R8KUnupuTMDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349987;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Nc52BgYJ5PK8QfwzNtCtVz9UfkVj2hTLSvx/hhdLVZg=;
	b=G70dKvPCTLOdrGdUl8tw95No/s5j47b8V7TfDgxWNJK2zaCgZquGa/KyrOwswiLCYfR2
	 /NvAPQ20KfUuyKpPwkFmyMorC0hFuR5cehlg9sc+6E3L5nsYF56XMWYcmIifkZbnX0xkx
	 J6Fj3aoa4UIAJzLQEwkgUy4ZL1XtxSZbyih0BWa2IgcDSLl3Wb4FG7KFJUMciSYHsMML4
	 eHLzoNuqan99T8yT2dwmLgulIk+aOfy8QiIKYZOTYclTMo3xi92po0fCpJ7YFkCB9tQlY
	 yRpNQ0KfVL4UIwC1P6PIs/bq/VuBtVe2IBu4k+uRHFmj0uKdnrebxjFw+4nFbo+EVvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=UDKNibH1;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A15FD606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:53:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A15FD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=UDKNibH1
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so6316735e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:53:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797349985; x=1797954785; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nc52BgYJ5PK8QfwzNtCtVz9UfkVj2hTLSvx/hhdLVZg=;
        b=UDKNibH1Gtiex3Bo3u+X0tRxsAFOy+D3X8QsiaugUf6i1LXvP9/MjtWxVdjZqbxfRW
         KnBJCAShhOlyrka5H+Olm/qKlGbu2J2ncBLXIMH0n085ZpYYu4/ZBezbPiUJq5Ai2F1n
         X12HcwFpT7FwVf6SYDYulTTusW/UrXazkRuv8gQiP4yqx0A+/gcQ8wtyReEmyOOCSmaS
         ANyObdBJLZYBuWRoiYmrFeIQjYQagWyMVTcNoLlrYWWbaQSrb/mRftQSxZEEBHJWPOXE
         S70DqWUNWnaXKIaE1PjdIq6JiJP1JQdkyaon7EMf2fs7VB1pxOz+cMHRgYD1FPRJaCsj
         eN4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349985; x=1797954785;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nc52BgYJ5PK8QfwzNtCtVz9UfkVj2hTLSvx/hhdLVZg=;
        b=RsTUnVcl4zxRC9tisi7qfih5XHmrh8Tfc+HPkTJJ00asufS4I7NwAk4eIzYs6gSnk/
         pdzs/yK7343ReJfQ3pAXQ6NZuRcgSoYLwoVp0IA2616tpTd0hxGNdFRipNoAdlHstjIT
         aF58TZWrGnHXl+IHcoFICobqWY9p08RdeZjSqcpLqwqbsgDmPtsi91kvWJWyH0YY/KcX
         o1oDtFExn2mmqIjwvM5e3DnbvDu2RMPrQzLCkIHYUrgxSPiF6MZfrz9+wTgbpoZ4gAu1
         bZjYSj44GxFgtBCoGvuemLT+41Z8v50rAR5bzgEuPA9ltrs7QKyYELHxF8uyvkjpEmj7
         UcGQ==
X-Forwarded-Encrypted: i=1; AL+hErGwWwo6nK7THSgSH978JnDsIrN7m9zS0lgGbV/TQL9HV5r/K9FDYqk1FkSA4AqLElJzomi+zeOru7yvPs8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFfKxtMUkgp42lSFJXGzG/RISemIh8F0wRn6bmPuduU3XAoCoyb
	RKlkA7Z38bK/EZoJJ2ocl4/WOMf5GRzLgq5Nz5MMKz4gDsb5Qc20Pr3z+NM0R848aZeg/b09jt4
	rbWtBrdE=
X-Gm-Gg: AZFdTZdqoifmLGVjvg3IRUs9y26jfN3wJOxzabqOjjY2MRjuxd++ZE2QxfDwUCPQW7S
	8QG9uosVT1MtGrxWOHF9DeUoUH/R/s8/pRL+ajeoVBtp6K8sqIU3AUncrcEvkhVmJ0PaJZKvGCQ
	d1ICsOELPyx2V/S0X8F1RuW4EyUjI/2XAOb+ucC3zxordQolqoERmuKdSNtmfACqy/2LeAAnniS
	JBpXLmVljsk/1i0xDvA+0DVwntQeQDfpqUypmQwutfwqtZ8GDab41YrKiJTrZIUy4V8lju4C1p7
	rMmv07E/iNNxWSgDc0aStEWQOc58wi9be117ubxg5Fq6y304uOr7meeh7UPZrBHuktxLJjTS8iQ
	FzmpztRH3Jh4b2YO0NzewuMshnR7sFF6t1XKEyz8ryR+I3Aycy1tuONJVxG+8Kw/SGG6WCTbbbL
	eG3Y+k0gx8aM/5PvE36FgH4I8MA96ovU71bUnTgLKYis6sw2ZIRKiNHFSAHl+b9pAGkJNVQnpxO
	QKJYgSsHNxdi4dpZSMk0uLKAXXdVgMI7ph2TzVBGtAasmQUajm9rpYpOL7JUgOZ4SXQj/fIt1UJ
	xNWoV7XVgNtTW/G+8V3bJk3pcuWH5APb2A==
X-Received: by 2002:a05:600c:37c4:b0:4bd:828c:22fd with SMTP id 5b1f17b1804b1-4bd828c240cmr121287985e9.29.1797349984909;
        Tue, 15 Dec 2026 07:53:04 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95edc7056sm4106471f8f.43.2026.12.15.07.53.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 07:53:04 -0800 (PST)
Message-ID: <e77cd4c8-f69a-40f5-a713-bfb0e17e2a17@linaro.org>
Date: Tue, 15 Dec 2026 15:53:03 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] perf script: Keep exited threads for off-cpu events
To: Namhyung Kim <namhyung@kernel.org>,
 Arnaldo Carvalho de Melo <acme@kernel.org>
Cc: Ian Rogers <irogers@google.com>, Jiri Olsa <jolsa@kernel.org>,
 Adrian Hunter <adrian.hunter@intel.com>,
 Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@kernel.org>,
 LKML <linux-kernel@vger.kernel.org>, linux-perf-users@vger.kernel.org,
 Tabby <nyanpasu256@gmail.com>
References: <20261215081447.722328-1-namhyung@kernel.org>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <20261215081447.722328-1-namhyung@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 15/12/2026 08:14, Namhyung Kim wrote:
> Off-cpu events collected in BPF maps are synthesized at the end of the
> session with a dummy timestamp (OFF_CPU_TIMESTAMP) after target tasks
> have already exited.  But perf script doesn't set symbol_conf.keep_
> exited_threads to true.  As a result, exited threads and their memory
> maps are removed before the at-the-end off-cpu samples are processed,
> causing perf script to print [unknown] for all stack frames.
> 
> Check for off-cpu events when it opens a session and set the symbol_conf
> to true so all analysis commands keep exited threads and can symbolize
> at-the-end off-cpu samples properly.
> 
> Also extend the offcpu record test to verify that perf script resolves
> both comm and DSO for the at-the-end samples.
> 
> Fixes: 9ffa6c7512ca ("perf machine thread: Remove exited threads by default")
> Reported-by: Tabby <nyanpasu256@gmail.com>
> Closes: https://lore.kernel.org/linux-perf-users/CAL57YxYkFtsW7adC3WSi5pfLz2FWmsHH4newpmdQ5O-=hwbB9Q@mail.gmail.com/
> Signed-off-by: Namhyung Kim <namhyung@kernel.org>
> ---
> v2) use perf script -F dso,ip in the test
> 
>   tools/perf/tests/shell/record_offcpu.sh | 13 +++++++++++++
>   tools/perf/util/session.c               | 14 ++++++++++++++
>   2 files changed, 27 insertions(+)
> 
> diff --git a/tools/perf/tests/shell/record_offcpu.sh b/tools/perf/tests/shell/record_offcpu.sh
> index ee095df47358b386..bde397a864d7cb5d 100755
> --- a/tools/perf/tests/shell/record_offcpu.sh
> +++ b/tools/perf/tests/shell/record_offcpu.sh
> @@ -142,6 +142,19 @@ test_offcpu_below_thresh() {
>       err=1
>       return
>     fi
> +  if ! perf script --time "${dummy_timestamp}," -i ${perfdata} -F comm | grep -q 'sleep'
> +  then
> +    echo "${test_below_thresh} [Failed to resolve comm for at-the-end samples]"
> +    err=1
> +    return
> +  fi
> +  if ! perf script --time "${dummy_timestamp}," -i ${perfdata} -F dso,ip | \
> +       grep -v '\[unknown\]' | grep -q '[[:graph:]]'
> +  then
> +    echo "${test_below_thresh} [Failed to resolve DSO for at-the-end samples]"
> +    err=1
> +    return
> +  fi
>     # plus there shouldn't be any direct samples
>     if perf script --time "0, ${dummy_timestamp}" -i ${perfdata} -F event | grep -q 'offcpu-time'
>     then
> diff --git a/tools/perf/util/session.c b/tools/perf/util/session.c
> index 4d9450ef5df8e9ce..3fda4946a7029359 100644
> --- a/tools/perf/util/session.c
> +++ b/tools/perf/util/session.c
> @@ -56,6 +56,7 @@ static int perf_session__deliver_event(struct perf_session *session,
>   static int perf_session__open(struct perf_session *session)
>   {
>   	struct perf_data *data = session->data;
> +	struct evsel *evsel;
>   
>   	if (perf_session__read_header(session) < 0) {
>   		pr_err("incompatible file format (rerun with -v to learn more)\n");
> @@ -73,6 +74,19 @@ static int perf_session__open(struct perf_session *session)
>   	if (perf_header__has_feat(&session->header, HEADER_STAT))
>   		return 0;
>   
> +	if (session->evlist) {
> +		evlist__for_each_entry(session->evlist, evsel) {
> +			if (evsel__is_offcpu_event(evsel)) {
> +				/*
> +				 * Off-cpu events are synthesized at the end of
> +				 * the session and may reference exited threads.
> +				 */
> +				symbol_conf.keep_exited_threads = true;
> +				break;
> +			}
> +		}
> +	}
> +
>   	if (!evlist__valid_sample_type(session->evlist)) {
>   		pr_err("non matching sample_type\n");
>   		return -1;

Reviewed-by: James Clark <james.clark@linaro.org>

