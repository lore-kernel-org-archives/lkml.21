Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897440;
	b=1Ds98NIgNFI7pXXM4GRVW27B2xiGg8pKhpqBuuaAYZAGGpsZbQ/xd678QARMVYYt3g5T
	 UJKCACDQvd5+VABXDi4Sm9iAcbiPJjnGOoW+/uY3HHx1UsZghh6176SEE2teVGnKAu9Ja
	 1B0ydhFsAXe1YGIZ6VNWEu1QWqTY3157fJY/lC2IXjNW/ke0nWkhKmajHbscjV1z1SmA8
	 nzcnLF0Ym0RKJAGOOV4zrugBTAu+0cpSNQUdhIAOseOdNHlbdgRbRBr8DUVyuCgRAtgMZ
	 e1aGAK1TY/Um1dtoGySBaJeFITMRWJj3tXt9W8FPvvw8M5nUzerixNWuy9eYMY+eaTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897440;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=jnzloVRpHE6MZFivNso1HhtsO+8qqh8IPvCoPTFH3xM=;
	b=lXLfylo5wu3HY/0CuicObukr29M6QY/SedRjYeqHwn8Iaf/Acw8HD4+4rJnJFqIVgw8h
	 e+nWRNIHtYCKkP03E/yhgI0nZPcCFmkd1D5T+KNd1hGZbTTCbcyHExvX/3cExfi9RwWcQ
	 gXvr139SVYZSbIheXE2gmeFqT6M735I3QmnLUTwWx4qz82dNX+5kA7eOXf1BDQLLh225i
	 S1q1skQk//32qxheBHjDYhSyXu2SeJ+d3VuMZkrKZukGujvynXP+WdbCEAZqxaeU/vw68
	 03I5ju7jB3vYvdyaga/5qbzAAtOJemx84jzIWX6klrIx6RBHEd86jdBJfJ16km/cy9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=B410dQKo;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D472C606A691
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:10:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D472C606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=B410dQKo
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc1ec9e134so1957625e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:10:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796897438; x=1797502238; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jnzloVRpHE6MZFivNso1HhtsO+8qqh8IPvCoPTFH3xM=;
        b=B410dQKokpJNiCbkuTe1DW4meT2ZSqlI+TOT49wTGYgdhXZbRFTLuVZD2bgK1d0qvi
         hFOu6ehlJ0hIjCD6phkDHsNkheQNBZJqgDuKls43gMf+MkQoNODCZgKJavSLzYtIS3nC
         4YaZ1kw8GLaHubfJXfrKI0wPjQq4PeJfUWlMLzs4cwGuoQavJGI2+2t5Hh0ZTQyijana
         leF/ypRQOo5yktz3O/F6wwm6mQZErh8uxaEDDfnxIHKGXBj/Wymryb22XySzl/6ZY4UT
         cIOylwGaeTI5vLJMqrrGs9wb/ADyWphgDie+RWB67FjFJPgZqHSUwY3HFtPom7txe0Rm
         qfVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796897438; x=1797502238;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jnzloVRpHE6MZFivNso1HhtsO+8qqh8IPvCoPTFH3xM=;
        b=i8ca53oT9VDcGSy6Xq3gqozLteoI6AmnsxWjMTVx+2LTvlXfge+IiGq6x+S5Ueioxa
         +fmlOGpfaw0z17XxOZVJ7DK6RufF9n55lSmpANlcyr5U43MuLb8ZbsFpgC9II47VH5jA
         Oa+DcznT4ZQFTnXIT41iIM+B0Ff+pDzk+G14y8tNuIcSAW5/Lv0QL0HctBKZ+1+/8UDu
         Y6XTZkUhq6ieedmS5AgkSZqo5K9Y4fjAuJCh+LV0yLHcIZFLQJYhYDcxa2NYCpRtNKNj
         yTxelBp8UDj+TZafU5A54UJgA/KQjl7yV/t6+4uVdJIpdu0rc4DgbAGruptpCnXXESSl
         /nqw==
X-Forwarded-Encrypted: i=1; AL+hErFIM/UP9MlrRF3htDu2WDty0PrgxqVUAaL1KRWaUmhxD3XibxEDn8MHjNOBgd1KWNmZaumfWZYq6VDlTHM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/sKkLiScY61PYSjElZqB+/JVdSNF6COSgZPXg2dorwwiveX0oO
	ijtRLsA+k+pam3HEmrqntuSzx60GAF282l6bcrbEjwwa2Hr9y6dLYUSCAtIGvQfzLlQ=
X-Gm-Gg: AZFdTZf53E2NSIS21ZF/CRU5HCEu2tpNOIIQptceFSXo8VbTftMOumjq/K8g3wm9pGN
	fNOgsu3QkVMAMdf5U/LucUcoznYzD4RnEwi3MPhxi60NHLrIcXxRzlgio3aMXEZlepQ1k8oRXQI
	h95NwmiWKbA32Du3VruQFv3K42k5WMJzDQEAS5z5nW8opEFAN7l0BB0c9/HIqHW+Qufgoib5Ldc
	PH1qWrmdW0XrlezIjA0PwzaNsMBb8xe0YEjjgwLABwfQ5OiP8IWgcIpcW9AW3kljyRuHri0b9G+
	jquXiuyKchWDPObS4A/SRZUutNsk628UtRhm3SQlYGRyhQuDunI9zaokZpnWY0mrgIj4Hq31gQ2
	u4Owqn/OlHNGnnI7p5TebE8cN1IqMV1OXQUR5qBJfIKMfDyVBjSJWfbo3datU14iFMAr+Y5sF/D
	JwJWNVi+5unD8VEaWdNMITYlOfXBQfFwIn9lfyHarT6GdIbWpfY5LHXYGMLL8QkwcnK3zm1UMY3
	6oYHN6Dca5O/hVfNpaCi8/V0MaDYGJ78KTZlLnLVzFULawy4kwf6J33NDv0W1vVMvkalat1CzhI
	NRF6wTGzguOPKM3wfks+Xy8DU3sl/VfmGw==
X-Received: by 2002:a05:600c:8b09:b0:4a1:fbd2:f689 with SMTP id 5b1f17b1804b1-4bc151a32d1mr52029925e9.7.1796897438360;
        Thu, 10 Dec 2026 02:10:38 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9bccsm41013485e9.4.2026.12.10.02.10.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 02:10:37 -0800 (PST)
Message-ID: <ed8a2ade-dfb7-4b45-8d0a-129b3815b63d@linaro.org>
Date: Thu, 10 Dec 2026 10:10:36 +0000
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
Subject: Re: [PATCH] perf arm-spe: Honor --time ranges when synthesizing
 samples
To: Jan Bernloehr <jbernloehr@nvidia.com>
Cc: Leo Yan <leo.yan@linux.dev>, Will Deacon <will@kernel.org>,
 Mike Leach <mike.leach@arm.com>, John Garry <john.garry@linux.dev>,
 Namhyung Kim <namhyung@kernel.org>,
 Arnaldo Carvalho de Melo <acme@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 Matt Ochs <mochs@nvidia.com>, linux-perf-users@vger.kernel.org
References: <640ec2fc-12a8-4ea2-9332-4c8285204db1@linaro.org>
 <20261207154706.15694-1-jbernloehr@nvidia.com>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <20261207154706.15694-1-jbernloehr@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 07/12/2026 15:47, Jan Bernloehr wrote:
> On 01/12/2026 11:56, James Clark wrote:
>> A zero timestamp could be V2 erratum 2813408, but "days old" would be
>> something new wouldn't it? It says that timestamps could only be "zero
>> or off by one tick in some cases".
>>
>> I think we should dig into what the root cause is before coming up with
>> anything. Can you share a perf.data file that has the issue? Maybe one
>> file with the 0 timestamp and one with the days old timestamp.
> 
> Hi James,
> 
> Agreed. The big files from before weren't kept, so I recorded short
> sessions on GB200 (Neoverse V2, 36 CPUs per job), each:
> 
>    perf record -e arm_spe_0/branch_filter=1,event_filter=0x2,jitter=1,period=1048576/u \
>      -m ,4M --sample-cpu -- <1 s busy loop pinned to each CPU>
> 
> About one in five per-CPU traces starts with a record whose timestamp
> is left over from the last SPE use of that CPU:
> 
> - Back to back sessions, about 1 s apart: 34 of 180 per-CPU traces.
>    The stale timestamp is either exactly the last timestamp of the
>    previous session on that CPU (10 cases) or 0.1-1 ms after it (24).
> 
> - First session on a node: 3 of 36 traces on one node carry an
>    8.4 day old timestamp, 6 of 36 on another a 10 hour old one. Both
>    times fall inside an earlier SPE profiling job on the same node; on
>    the second node, at the end of that job's 20 s recording window.
> 
> - Zero: in an earlier run on a node up 2.4 days, 6 of 36 traces start
>    with TS 0. I found no SPE profiling on that node since boot in our
>    job records, but I can't rule out other use. So 0 may just be the
>    value after reset.
> 
> The records themselves are new: the PID in the context packet belongs
> to a process that only exists in the new session, and the PC and raw
> bytes match nothing from the previous session. Sometimes two or three
> consecutive records carry the same stale value, even across a context
> switch; after that the timestamps are fine.

Hi Jan,

Thanks for the details, I'm checking internally in Arm if there is some 
workaround we can do in the driver to clear the old timestamps. It also 
sounds like we should ignore the first N number of samples (or their 
timestamps) in Perf on V2, but I also need to find out what the highest 
value N can be.

