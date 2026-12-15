Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351441;
	b=GeM5fdRuBrVz/A8sr3V7oAEienrkIeBjBcKkA21bfrsLkjepLUHS8Samk72Hoxcz4m5z
	 9Ia6m5OwYdbf65Mh0e6TNCuPy4Wq7amRvjNFthq6LPa9AX09JClDAW4C9oTUSqpCmRAfi
	 KPSG3x/t0CRoMB5HArRi7qqve8/WJlIlQ5E81e2UrZYw6C293m1JY1M13NDT6+ofU+xro
	 rldu1nPqfayNxDzB8Bi7T+DlZ0cSzcVNh0aGQZtYhSjByV9VALbbMfsi9TC+wtjH3dy8F
	 orEACI0OYZFCOb/4rPnjDGCJxsIg3N64yGTQ/ReeXOaHWDqm7oBxXLD1JVtotuCuRag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351441;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=5HMuUWGriBRU0N9gUCPsxKjUWF72uDJA8dlrZ6kltJo=;
	b=XjPqhHw29ES0r8b4ZC5eeR8e0LjzgnclsNiJlscbQUSOEjYEYOB0dbxQMR5yE+XUqxlV
	 NmOGze9muyq8/JhxCtHwOv89V0shDCeX7pxO0fsOS/GICVcGtXA4Mt9qxIaeKbtABTFbb
	 8e3enYF1uzbGlyYwHX3TSkaBE+1uwYH2WfILB/mxmHdNFH9XmZsqCEpJTzmq7INR3dW/F
	 qITYx8PLWG5mLkPCuIvuR86aFM5PQGHgjghMzvrnP3Phz+51Zdzxli8w2Tv2kjm/jotos
	 yXV2q3r648qKma18kPXLMCk8BfSrV6VCmNYbQ0iPLEmTFBG62dp6uAZFHXDYJ3OxiSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GA2OR4Md;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE4FD606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 16:17:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE4FD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GA2OR4Md
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd829e7984so9671555e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:17:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797351439; x=1797956239; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5HMuUWGriBRU0N9gUCPsxKjUWF72uDJA8dlrZ6kltJo=;
        b=GA2OR4MdPofZUoOaxGm2cyQ6VOLjlT3MpgZd/nADC1AWbYzUNkW8ON42qXmKfhDqz8
         TfEZ4jVA6mEm/t26kxxHHlQ0HiT0Gx6Zf89zX1dGrjoF5B5+jPX0mz8eQnFy+OFmdS3V
         hM2DN3X9nnlJdzn0H0EFQy3XW5eCwoAY57NPxtj0b6ghxhRhqW22PXk4d81I4Ic9dKAU
         ydy3d9nlEZrl35a38sXrHmKJf28gBmqodZF+/sPc6KohHs7NUozwUSJdnOfcQKRrPRLE
         cPcuWVJva4dAenSVHvLlSfC/p0GRorfHNS/CUu+kLmAxmSjNEo3D+kIEfIm8Q8zbwWvS
         LEsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797351439; x=1797956239;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5HMuUWGriBRU0N9gUCPsxKjUWF72uDJA8dlrZ6kltJo=;
        b=jSu781aDamiTuC1VzS0XIOKJGUnhzdMCNbDVexGOILxdUV6Y8Yjr+FZbcztiPDRN5M
         8tkMSelMFLZk//0lAyuPtndsTc3twbOrR38YvUJ+FVMAMlp7TdAEFyUxTbBuL/HiV0AU
         gbroqBKMTCTWL2FNqnM+dgKa1EzuodICOsZupBIGvrAzvFIefq06SDovFNnYCMPcM0C0
         J3IicvGobjN+isSDFW1GN2kcm993sSSRtZDPl0oILYOO+blQ3+BBokzzaaB6158FFSFE
         UMM9QJmHijO83xlKw2BHsDRAMGGXyUzfxa4BH47o5/Ut4yv/obc0X53+iUrcK6EOXSe3
         MFOg==
X-Forwarded-Encrypted: i=1; AL+hErFlsYolQWt3K+rPjC9WoEl6xhz7AbcNzlb6pZ9dKvoD3DiuYvnUGf0uLZhfvjrwUHo32PT/MBFAheL8FPE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEaGL599bB/fdmCjbU5hExZm86sJfHRgZ7pfbeiwO8j/YuQiPRl
	nLlgcjr44iNWxG4iZ1v4+C1B9qZpNf2t4wLtYR1fGXHRpHFiL7ifF5IJMiGCLD/o+k0=
X-Gm-Gg: AZFdTZckt/RPTJm3UPZzfyG1J2EmRgVj1UscUt41BK0nFr/cIaK1FVsbbJbX9G6KwzJ
	0tw3GSkg6N77y7730kMzyhwvgRObCTq1UmgjBcAtabVGiOmwvZSPT4T5ioKnXZdOAqhQ6jalZlO
	8+MAxzYj60tSyY9wsm28aMIQiZ4GvXCb78DX0UgVkQ27vXtYnWiXsxQlFTMGDckjF6TVNEfdU3Q
	JiWhn6LDokxSO1FbmXpyIAECUlDDzRmskWlf3nbUn+5RYbHr6Hh/vwS7eGAmsohZSLdZnkpMt76
	Urkrjc1gqhg26FaFKOvJV1ve+EUU8QN7jKZclM6rCuEXZNgwcf7JFgWUb0+LH71DTkLg2knB0a3
	x4hBZXWYwbEcMnn+En47nePu9+57vLYkFRaefbKtx9RU//tztuITF9d5I3dheieR1Ci/MPM0iHV
	ZALkAvtvX3yqxErg355f4135eNRsZU7KTXVYfRLWe0fwJLhQT86Pc1Oe97i+Yw2fCsRXuxny/78
	5gYFHTlKrbfEAkkPZNfMK7vJf4maC1giBhy59s/CgSfeRd5DVQ6f69G2lkogdp87YSCXWKWdvwF
	a7c81w0P7BcwLOT/LYSzAYvCIyisb5f+TA==
X-Received: by 2002:a05:600c:64c8:b0:4bc:7c4:2348 with SMTP id 5b1f17b1804b1-4bd8c1a433dmr46012485e9.15.1797351439126;
        Tue, 15 Dec 2026 08:17:19 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm78543845e9.0.2026.12.15.08.17.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 08:17:18 -0800 (PST)
Message-ID: <aa4b2dd3-0ec4-4f25-9192-b37494c2a942@linaro.org>
Date: Tue, 15 Dec 2026 16:17:17 +0000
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
Subject: Re: [PATCH v4 03/16] perf env: Add host_env() singleton
To: Ian Rogers <irogers@google.com>
Cc: John Garry <john.garry@linux.dev>, Leo Yan <leo.yan@arm.com>,
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
 Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
 Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>,
 Adrian Hunter <adrian.hunter@intel.com>
References: <20261214234747.2858617-1-irogers@google.com>
 <20261214234747.2858617-4-irogers@google.com>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <20261214234747.2858617-4-irogers@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 14/12/2026 23:47, Ian Rogers wrote:
> Add host_env() to provide a statically initialized singleton
> struct perf_env representing the live host environment, replacing
> ad-hoc stack and static host_env instances across subcommands,
> utilities, benchmarks, and tests.
> 
> Populate and clean up host_env()'s command line in run_builtin() (and
> route the direct 'trace' alias in main() through
> handle_internal_command() so it uses run_builtin() too), and always
> write HEADER_CMDLINE from host_env() so commands such as 'perf inject'
> record their own invocation rather than duplicating perf_exe() onto an
> input file's command line.
> 
> Drop the redundant struct perf_env * parameter from
> machine__new_host(), machine__new_kallsyms(), machine__new_live(),
> and __perf_session__new().
> 
> Signed-off-by: Ian Rogers <irogers@google.com>
> ---
>   tools/perf/bench/maps.c               |  11 +--
>   tools/perf/bench/synthesize.c         |  29 +++----
>   tools/perf/builtin-buildid-list.c     |   5 +-
>   tools/perf/builtin-inject.c           |   3 +-
>   tools/perf/builtin-kallsyms.c         |  12 +--
>   tools/perf/builtin-kvm.c              |   8 +-
>   tools/perf/builtin-lock.c             |   6 +-
>   tools/perf/builtin-top.c              |  17 +---
>   tools/perf/builtin-trace.c            |  18 +----
>   tools/perf/perf.c                     |   9 ++-
>   tools/perf/tests/code-reading.c       |   5 +-
>   tools/perf/tests/dlfilter-test.c      |   5 +-
>   tools/perf/tests/dwarf-unwind.c       |   5 +-
>   tools/perf/tests/maps.c               |  21 +----
>   tools/perf/tests/mmap-thread-lookup.c |   5 +-
>   tools/perf/tests/namespaces.c         |   6 +-
>   tools/perf/tests/symbol-lazy.c        |   6 +-
>   tools/perf/tests/symbols.c            |   7 +-
>   tools/perf/util/debug.c               |   6 +-
>   tools/perf/util/env.c                 | 110 ++++++++++++++++++--------
>   tools/perf/util/env.h                 |  10 +++
>   tools/perf/util/header.c              |   2 +-
>   tools/perf/util/machine.c             |  16 ++--
>   tools/perf/util/machine.h             |  28 ++++++-
>   tools/perf/util/parse-events.c        |   9 +--
>   tools/perf/util/probe-event.c         |   5 +-
>   tools/perf/util/rwsem.h               |   6 ++
>   tools/perf/util/session.c             |   6 +-
>   tools/perf/util/session.h             |  22 +++++-
>   29 files changed, 199 insertions(+), 199 deletions(-)
> 

[...]

>   
> +static struct perf_env __host_env = {
> +#ifdef HAVE_LIBBPF_SUPPORT
> +	.bpf_progs = {
> +		.lock = __PERF_RWSEM_INITIALIZER,
> +		.infos = RB_ROOT,
> +		.btfs = RB_ROOT,
> +	},
> +#endif
> +	.cgroups = {
> +		.lock = __PERF_RWSEM_INITIALIZER,
> +		.tree = RB_ROOT,
> +	},
> +	.kernel_is_64_bit = -1,
> +	.lock = { .lock = __PERF_MUTEX_INITIALIZER },
> +};
> +

I think some missing fields here give this error on arm64 gcc 9.5:

   util/env.c:257:2: error: missing initializer for field 'btfs_cnt' of 
'struct <anonymous>' [-Werror=missing-field-initializers]

