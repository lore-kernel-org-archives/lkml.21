Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417563;
	b=pgFY76UkCRhN99oFWjsHOvJiYmJuFL/JBkhSMvkiOPcu7uOf/StBLm8DfGgeMMHq8JKq
	 GDN1LciQ4Uon0ffaaKRsxMAu1l4cv7LSPavuQGWZZUMh/r5QIFOXmJ7mYNvJ/Tr2QgHnb
	 OlpFO425zLmmFmt2wkcXkw5GIPm7/TC3D/ljHydxufAJRm4G90NZbsaKLWif+wQMs+gxj
	 sAPGs1gEq/6DiSuq3t1rgsfc2byavY8c16y77Z1XjNU99VQHWt1bj3mrDSQFxV113k7vH
	 UmSMLVBTAxl1L3fMU2Yp9TQa9iHyR8Q8gLxDv17YoxHX7jmJAwzA5RTB3twSMAvMLsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417563;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=kzGH9+IfXKe8rCGm7TxrMFstqsbZjvJaIFQOGQrO8Ec=;
	b=QjFPvJwEbj9I8jRU4TdrqbNHKqK5W9cit7wxzQ/lFnYeb64kahnNLsxatYwTey6um5Un
	 noeVzcyPR1SyzJadHrTBfbjltdpBLq/jsWjLeANq69VwSLCeWKFfeGcoa7Uk0y/zk8KvR
	 ATBjCB59tXjg0gxjVcSR3Ea2ckf/sFXzmCSLdsopGY9qCZepeQZ5emMIBuQfbVuIKM4cY
	 ni8HUK/u1qiZv5ybdofeM+03dFTmMEMQKRrR13lRaLDODW79hE8rsUONfo8X4va1QiAoN
	 DqZJCQ4iS0KQAwcsofUiYb71iYEHUpnmLYSsaXXzLfX1yeMXhkVcm5SL66yTFuXXOZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=At3CJzTn;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92907606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:39:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92907606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=At3CJzTn
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so1482790f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:39:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797417561; x=1798022361; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kzGH9+IfXKe8rCGm7TxrMFstqsbZjvJaIFQOGQrO8Ec=;
        b=At3CJzTnnqSRtXIiEuwKYROgO0wLBnrdjTqa+Gw7V1zxYJA5T9PBuzuuRUPGiO8fwX
         N2EWyW7TBMayB4lM9l/AaJ7SWnNG97twSXioMLNZe+JOE2GQl/5FJbhYbjJWVLL1J0W8
         9gBADmAc01XYRRyeghXd7nFxLIFvkJSktFYqDfjaSJPtjBTGv8aW1QsE1qAeISJ8Hk2J
         J/0PQ9TA9QZqPjLKRKMYQIG1LVyqdbEdGhnwNm3+m5epUdCOHsMdaLy+ldip408cpwEt
         +LvQicC4u9DDxSQePmHyVZzUoShNTR4TH7fZZ5k8DC4vu92zrMpProl+zueDQcZNIohw
         ZNSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797417561; x=1798022361;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kzGH9+IfXKe8rCGm7TxrMFstqsbZjvJaIFQOGQrO8Ec=;
        b=f3ecuHtMMoiBOnlmUlm7Yjodoa/9fjmzOWJi5vI1XBHpRCeYozJPDNIAvj1xmiijBB
         9bgBPN1ucCqg7WljIDrd572KowP+TRG4MJEbSYmztpwAIKGztsTlxu6CbzlKY1dxQacz
         fyHgtkcqXic4ZFtYf546PhYshl7ekCxLwnPzGT6wrjYcm3yWHozqABNDPFddrUK8+7n6
         Fc/neIQesYZ9Q9EBWCF2LfC02BbElCKrZSLc07uyQaad3/h8ch5jkSI/A2JpofnfY+bV
         vi3EFfIsJbgU7PBwtqePXkld7jUE9apspx6RmItTWYiBzyJbZv+5+fhKBj4bQ6JW/DQm
         EF+g==
X-Forwarded-Encrypted: i=1; AL+hErG9ZxvA76QbIQGDpxD4JHTl8RHxLfSXlmsXedMfaWh1ngpqMxkR9ApfoLup4X1paM4d2IsUx4xJlFi/qtU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHA9qjqwL80QtGyxINchamCXT47RQHU/bsCyYg7qZx/hPao0OD
	6TmwbgmaeNRGjCrsBqemmAMZI4Z3gza8xVIQJ2GCKGFqsuZFmUq8ygBPi0MPHasP1jc=
X-Gm-Gg: AZFdTZf6fUWNbgOAy3rdZ/x4P0HodHFgzWbaDoORm8FIvlqJE9Hil4o24y73ep390k/
	WHZt0tPpyWjHUyzC/XRKneqhJi159GM+UKHjy2YMqbvtXPz96FAAOd4C5FSkd3RWtYjJ/oVOAN6
	x6SCxRjvl3cB/odoJUH34/0AWlh952CBNn1emqtG48U3FcrCRcfZds2rGlMwT4YRkYdDXWeDcwz
	5VBdK13WfesYrHOo82EMU4FOxl9YH4Qv0/0BJ+nwqvyfU0125QlgEyXrD8dEoMgPKsO5aHu3gaK
	z0vtx4YMy8wH+337lz3nCxI4HE3g3yimFHUa/xEVTdSWkVEM6IkPTBfBYfhQ4ty01NRMSllVoKK
	l3ebnU7y3+3PA28lHH8x1n2qMpWk/SjQ40N7aUE9fvRemEdYXrNUUizv0Ma0F+l31YL8eyIwLeB
	4T+zvyUG24On/asLtEO35J5m7/fL6kSwbRqqG9t5q291ctK9c8/P6o/rWosiZmbsgxgyAsHMCBH
	sqBPYUpOMaLDB6t6/hvsrDWF+SSl+heTjkrBGbK3txEdbdi6Nc4e5uJHEVBUbClpc843J1n+YxS
	ekHe/ilqndrTPhQx0kbFhISgFEbHUX8tDHNJ3PKQEP7YfBfimjaBjJo=
X-Received: by 2002:a05:600d:8401:b0:4a1:f377:5c68 with SMTP id 5b1f17b1804b1-4bd936cfba0mr28873735e9.34.1797417560947;
        Wed, 16 Dec 2026 02:39:20 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897b5d08sm133344785e9.14.2026.12.16.02.39.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 02:39:20 -0800 (PST)
Message-ID: <fb764421-5998-445e-b700-3410c8c699b0@linaro.org>
Date: Wed, 16 Dec 2026 10:39:19 +0000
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
Subject: Re: [PATCH v3 32/36] perf test cs-etm: Add a Java JIT source-line
 test
To: Namhyung Kim <namhyung@kernel.org>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>, Jiri Olsa <jolsa@kernel.org>,
 Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>,
 Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
 Leo Yan <leo.yan@arm.com>, Amir Ayupov <aaupov@fb.com>,
 Suyash Mahar <smahar@meta.com>, linux-perf-users@vger.kernel.org,
 linux-kernel@vger.kernel.org, coresight@lists.linaro.org
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
 <20261214-james-coresight-jit-v3-32-ded477841da5@linaro.org>
 <ayHQG4AHp6PKYiHS@google.com>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <ayHQG4AHp6PKYiHS@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 15/12/2026 23:41, Namhyung Kim wrote:
> On Mon, Dec 14, 2026 at 03:01:37PM +0000, James Clark wrote:
>> Record a deterministic Java workload using the JVMTI agent and check
>> that the decoded source lines match the expected sequence.
>>
>> Alternate fresh class loaders and request garbage collection to
>> encourage address re-use so that we can test if trace timestamps match
>> up to jitdump events.
>>
>> Signed-off-by: James Clark <james.clark@linaro.org>
>> ---
>>   tools/perf/Makefile.perf                          |  4 +-
>>   tools/perf/tests/shell/coresight/java-jit.sh      | 78 +++++++++++++++++++++
>>   tools/perf/tests/shell/coresight/lib/PerfJit.java | 82 +++++++++++++++++++++++
>>   3 files changed, 163 insertions(+), 1 deletion(-)
>>
>> diff --git a/tools/perf/Makefile.perf b/tools/perf/Makefile.perf
>> index 8e69c3570644..0eda7b6451aa 100644
>> --- a/tools/perf/Makefile.perf
>> +++ b/tools/perf/Makefile.perf
>> @@ -1065,7 +1065,9 @@ install-tests: all install-gtk
>>   		$(INSTALL) tests/shell/base_report/*.sh '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/base_report'; \
>>   		$(INSTALL) -m 644 tests/shell/base_report/*.txt '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/base_report'; \
>>   		$(INSTALL) -d -m 755 '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/coresight' ; \
>> -		$(INSTALL) tests/shell/coresight/*.sh '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/coresight'
>> +		$(INSTALL) tests/shell/coresight/*.sh '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/coresight'; \
>> +		$(INSTALL) -d -m 755 '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/coresight/lib'; \
>> +		$(INSTALL) tests/shell/coresight/lib/*.java -m 644 '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/coresight/lib'
> 
> Nit: `$(INSTALL) -m 644 ...` would be better for POSIX compatibility.
> 
> Thanks,
> Namhyung

Fixed

