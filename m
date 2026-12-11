Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006812;
	b=MVA2RY1+v072KLQPr9LiSwsKS0goC+uFF4rC2a0NCWT6MHUOkHPZ2Rdgt6zZ9nqejFsb
	 8CYezri91wn5nfz/sE0hXDhmeGKV0Nzx+iphq5wN3YPAdPhPj1RmW9YXQQLT+ZpTecETg
	 kxB7EcCmnLxSaFvMdlRHMdEQ3S7lFXW299wLy2aiEZkYojipLsodFNZCtf6szKwXFgKr0
	 jaA0ABSss7wc+BB4QmAZUa6YI5tOUawH7kn7Xb4GHF5lUjjISB/MFwjWKPpaCbGx6WCST
	 O27WskylVym4FWiS93Dtv7txdMA8CzkI5jRUhYMg77iLYZ7ssPN9BwFH03HfNWMFnlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=CGE8QAG14eIuCVtv0OSX3p5xZ40+Z6G4dQ5V+pm4HVc=;
	b=Aomu46Y3dpuRALYzpaq/vK375s7ZfF8YWXFBqLtNOErWxOKINXjKiHdGt921dB3X2bwp
	 xLuLbDtsYLM6Oj9U7Jdxrteshp4pHOdAh0BpqIVUMwUH5sexvqcCbU2uAsi/EpUP4CYLj
	 66a17Q/DS+beKcBzOh6ZbOs6lv4PF1abcpqW+2QYGNib80dDC+Ed0yI+JA/6SV89Ffrk1
	 tjf1UA/DCBVdn0LJW97ZbV9xYHgMMyCcG+aD36Kmk0HHnq9IixEdhSCGnkDj/3AZNds98
	 b0Rg9tzUY9Al0zaNWuvHK2zdWtIZaIyC3Tup91QLpOn+b8POndQpo4mivJkYWci3gGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=DLgLLDYv;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54A04606A329
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:33:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54A04606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=DLgLLDYv
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-48e47347279so673275f8f.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:33:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797006811; x=1797611611; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CGE8QAG14eIuCVtv0OSX3p5xZ40+Z6G4dQ5V+pm4HVc=;
        b=DLgLLDYvlp+Zmee5Zu/LN+4inCJjko/pDP18WDDOh0KSnYOWlHEad6TTz2XECTFfF5
         b+t1n8cggV9udyjpEweX/c2T5l57DERKNW8TOwkbCf1irwPOBCPqh1y7Wm6gmYj3jyxn
         NF8vsz8sxWzBLMefTUKdCDHipHWTGILcbt0GpNgZX2EADPobhS4yjP/klR6aDEkcNJuf
         QzhUyIojtYJTZuJAR/S0lbcZpmoEmTPtSF6Tok3TDL5i8AobRJEiQzepO4rRcRFJetlC
         cwSaKzVyUpIGE6kOr0I3C5Kkv8f/BaKrVb6Gm2Ih9ga9xTb5BkIk9ecpxyPj3awf+C9d
         AaPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006811; x=1797611611;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CGE8QAG14eIuCVtv0OSX3p5xZ40+Z6G4dQ5V+pm4HVc=;
        b=Ommkm6/DGFglW34sff3zqx0uRFJI47WyGPyeX5WL2IYPOH9RgcUoUqqdTXaENXrzzH
         De92D5NXxycXHNXV8t4qFagR3Z/wtX3YHSnpwIb1DiB+yYexal1xrcixlZBn+g56ftSh
         vmhCudmRr2xpnJdS6ulDf3dl5/fIfGDuoc6AuFPN0/OcEdf8/A8e0pr9nRBbwyjHtYpL
         RPieD1umVzSZwYJ3rC5GSHYKdFYJcT4XzVc43F9D15bZcsIiOyyYVt0L6A4N3i3vstvL
         u/VvoSXuSDlKTGyKo3/FklIV6snIYqR4/tUUDxxHufjTO+3b58pybHqqZwqWP9pHT0dJ
         68lw==
X-Forwarded-Encrypted: i=1; AL+hErFb2H2XAs1vo+Z5cipDxWcFnJU9uwvAdIWOWqKjdlkXqOAYT/oC3fFpc7WigBoXpKeMRquFOFxiu/9JnIo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJa190cm19br/QFbj2tJ3/UYazX48G3hdRH/pYPTOJ9/sT8l9T
	dat8sl4yk2gb3tz/zg5Gij8aInHWHinR3Z5fPa77luJNEHyVweFevM9WfJgRL8Z8ngQ=
X-Gm-Gg: AZFdTZdcfX4tOaiaMgFSjumyVQt56V1l2VvcLjIgi4aDDAha3Ujem6bILi4VEcJf2mM
	aEjYsIhATxp8biRN3uJdyCEABvy15mZyUidgr74RHT9bgGrtGX/KWRkuCTSqXuEFQow61hlUaBq
	RfrX7DriEH5e3TZnEra3maY14oFp5/kxTLh0COOcFj+DLyCpqPqi0jdyz0QBuLwOsAnP5dWPhlH
	1UJ/eymgw2FA2F9RFuapSO/Y5n5IJLZvwGK30bbgOYKBmfGbe7/jlmMslbGgDvJ9DaSF5C4+3+0
	AYQlDVHFyEnFA/LcpuQTNxUcin6O8SL7MEdrdFg44YEIOVBCF66dShGPTLMrvCAYzVb3pQGCljs
	rqh0YvyK0epjRXgpASqJySFfnGdReAZjM80Ix1GlsNOY/W01OPA2fUy5QLv0+Qt7v1cCOSVDTrB
	BbPt3aQzupDDwzfNiF9AW6O3qaoMhRXbnLrf1mIeeYCuPvQWCk1oOUYbLyi0Eemi/C7yNXBIhTW
	FsXsKnbPRmLBRzQ+pO5whjhNBNqW6aPkx+zhFxI9vMHU8Wd8D0iiMnrOQ7BIhS9HJqqu0nm6+hw
	tvvuvP0bEAB9xbtD36oTH9RPUOfrEJCulw==
X-Received: by 2002:adf:f2c8:0:b0:493:2eb8:e7fb with SMTP id ffacd0b85a97d-4e33fdafe9fmr4113884f8f.41.1797006810708;
        Fri, 11 Dec 2026 08:33:30 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34243ce3esm8330698f8f.39.2026.12.11.08.33.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 08:33:30 -0800 (PST)
Message-ID: <c97dffb5-a8d3-4b05-ba5f-e8524c0237cc@linaro.org>
Date: Fri, 11 Dec 2026 16:33:29 +0000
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
Subject: Re: [PATCH v4 05/11] perf build: Avoid copying pmu-events JSON files
 into OUTPUT
To: Ian Rogers <irogers@google.com>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>,
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
 Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
 Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>
References: <20261211022943.4144106-1-irogers@google.com>
 <20261211022943.4144106-6-irogers@google.com>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <20261211022943.4144106-6-irogers@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 11/12/2026 02:29, Ian Rogers wrote:
> Out-of-tree perf builds previously copied all ~1,013 checked-in JSON
> and CSV files from pmu-events/arch/ into $(OUTPUT)pmu-events/arch/ via
> dynamically generated Make rules solely so jevents.py could read them
> alongside the 137 generated JSON files (legacy-cache.json and
> extra-metric{s,groups}.json). That also required scanning $(OUT_DIR)
> and running a prune_orphans rule (which needed multiple ARG_MAX fixes),
> while in-tree builds wrote generated JSONs directly into
> pmu-events/arch/ and forgot to remove legacy-cache.json on clean.
> 
> Write generated JSON files into GEN_DIR := $(OUTPUT)pmu-events/gen for
> both in-tree and out-of-tree builds and pass them to jevents.py via

I wanted to do something like this last time I had to fix a stale json 
build issue so seems like a good idea.

