Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798646575;
	b=kV1Q6+4oyZiu/0lAliOVZpKslrCN3+JVS4B224EjyMkpylvsODH0qxUGZFv4Y6sr2lfh
	 t5lZDUaAC0rX5p1Alm4n/cg2wEl4tQqIkfJrVc28wx4/2Vz5FstMiSdb5nocBw4Azf3+J
	 YZHkES4fpVkxDfnA6JPo7cBFYbC3sAQ0mug7bEieANqIVNOag3VfOlzKXcfn+v5OIKIWW
	 mri6d/IeUKS1r5CTvWm8T/7ueCLrf99j4GcApEPjBFiicGOsXr+ROm6bO0kOZk7kfExo0
	 glrtdaKxpzb8nbKXAfA5ja4236R2v29zkX6jJlUpZI39VG4JNnOn2QfdNCjsyVLL4TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798646575;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=1cddHBerSlShT85PSjabVt+USrkULVgn8QKn+2kRtrk=;
	b=g0ZZBek14cBQBk0m9q1YU/u7Ncdyi8a66dxD5bBLeyyoUr5LluHaqyXig1Nd27nZ46rc
	 7f/fIAlODI//1J4OAJriKWVn9Vs43P6ESGQqsKjiRgFg1mY5wcOeArbFBaIwIJSXvdPJc
	 DSVpWMBOnMqb7HLUUOuUOjbMXU8MURzBEr0Ap8cP6TAtSGT9VKVL3YGMAdHoGdkqkhyHo
	 KVWHwjcqeygEym0LQF8Qc4lS8/vKe/S8IWaY7oriii8ZJ5kq0tNguoFo6KQegCIIk2mnC
	 fmKLmPF3vbK1P1oHc04zEEEVS8fyyaYczG/TxqxY2x1DTOyghU/hMmp1rvldhrUfhCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=epozrajo;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01827606A683
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:02:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01827606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=epozrajo
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd84544573so48830645e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:02:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798646572; x=1799251372; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1cddHBerSlShT85PSjabVt+USrkULVgn8QKn+2kRtrk=;
        b=epozrajobjehHFqI7tzV/HNeK72c/qsU/G8ooyzGzBzH3B9jD+3wZTe/+3EHhNBUjD
         QXlVn+lylwhAHuo2n5o+hfpxOe8kfW/VSeLCcCpCEb+gXkhDRSBl3o3zhjrpIFsSXu7N
         reDFYtROhJ9PzEf84BwQ4Fy0FmdrCe6uRkPgqkAWkQ43wOScOkJgXvOBJZZTy9VZ2EGV
         TjZdLcqToZlvQ5T2mP2iPDvCRGUz2QgZ7M5ofjd3LlAQYnoGTAWYszoHjAC9HW7fZqM0
         epBiLTzUk73AUdYQVDOsSiNEC+Jo4xOsjW8oI2WC9vzRgdW5s4EyLVIeTubSfeE0uKwr
         sEvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798646572; x=1799251372;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1cddHBerSlShT85PSjabVt+USrkULVgn8QKn+2kRtrk=;
        b=PVB2/G4WZ2+cVBeOO3V0w7fRttwIpZ/vnP+ny/u9jtX6x8Gyo5t4K5YKQnstMSf8S+
         rCAlDuv2lO7PpgNInnZAfMctQWJxDiqY2uO3VcQd/p7Ec0YAvOX2HlDACOcH8O6HZAb0
         Vwhw/8XJqQjtjnoTfVADUNO3J3jkqT3lUfMkNVh1LDv7sHksJ39j0hFbpu4Y7O3gjrBM
         487eT5m5UQr8BrEoF1R2D5DmNvq2otrtT3JbTsSd5r4IL2Uhn7JjAfCm7h7RgsIp7HdQ
         SLpQVTQw6SPn59LrKQFii/zNSqtX0mHKWKBt4GjbOketh84IwMRBT9xNsAVZqtZnFd47
         L9QA==
X-Forwarded-Encrypted: i=1; AL+hErELt8mROTIXLtztBXwCfNzpvRrnyXza9NdIhr+0aHQ4nig8yqDZ3qob9ljwwNObEuMNuKMBsOTK9Pc0cHI=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+fenfPjYK9PB/5Q45kCgJqMOAf8alWu3q0wbCZNZoMwe28MuN
	9JfjscSMAgbD3lTj1te7vL7F7bw1rByVOt8UsdwuTN2w1/VXA6nZnMyEkC/vFHYXd+w=
X-Gm-Gg: AZFdTZdm+1MxYWDrcADairu6+ORyPgRZ+xOfHnImp081hzCXvcz5dPAPjVzWrzdp3Kf
	DMdzL+jWEHoIig7DX2UwZZqlXea6wOALAZbV8/k2JcLfME5DlciVXFS/i1x2UKUMSR36qPhlXHE
	E1cxCFDy48rKNRXQn4JswrhBMxPJiVpAMu1nq7dmvHurB4xRQ4xcW85uzsEahqtBMobzTXBG1ic
	dsfITs74e9l+/F0/0KgBLfuxOVRKT1NA98tUvzci/Nbmz/OSC493LIvuOe9FoAfwSc6Vr0OrCIq
	B2xWrWF9Gehd4dRjV48gHdjU5C1LptEcfkxIN+9lOF3BQk17H0+hUMF/fXDzWXMVDprd93iuYPH
	4Gi3IiA2c8EFgpi8KHrszSEojXd3gaIWD0OyRWYV59Ll9xMR5cOfKKd2PB9EgGscIYeWq346Ma0
	S7DZF+6aUrxLEPBdmgmmCGCrNbVmx7VOSq1ZsbvGASck6geeMKIl/NLntRqAjihhEsuzF2JYQQL
	HTX8gEnOrHU2GCeLx79HUlCcGPmVS+olSO8HvLpuv84WHlz8goS8c/am6/oUe5aLu2LucH1auQD
	/L+pjSdXli6WECAhs1W3GKF3UsHITfuBmxf1HXqL95wHdnGJDdUxYA7ObVch+tinSBFo75m+rvF
	3G+ybmnLgtCA=
X-Received: by 2002:a05:600c:4e4b:b0:4bd:d4b0:93f2 with SMTP id 5b1f17b1804b1-4bdd4b0941bmr399316475e9.16.1798646572249;
        Wed, 30 Dec 2026 08:02:52 -0800 (PST)
Received: from ?IPV6:2a07:de40:8100:0:89a9:fd0e:583d:4a53? ([2001:af0:8000:1409:193:86:92:181])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d3a5f4sm827783425e9.15.2026.12.30.08.02.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 08:02:50 -0800 (PST)
Message-ID: <40dc1f37-a04d-4a73-9405-31f80aec1c68@suse.com>
Date: Wed, 30 Dec 2026 17:02:50 +0100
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
Subject: Re: [PATCH] module: load codetags before parsing parameters
To: desmitry@gmail.com
Cc: Luis Chamberlain <mcgrof@kernel.org>, Daniel Gomez <da.gomez@kernel.org>,
 Sami Tolvanen <samitolvanen@google.com>, Aaron Tomlin <atomlin@atomlin.com>,
 Suren Baghdasaryan <surenb@google.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Kent Overstreet <kent.overstreet@linux.dev>, Hao Ge <hao.ge@linux.dev>,
 linux-mm@kvack.org, linux-modules@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261227-module-codetag-params-v1-1-f1d036a153fc@gmail.com>
Content-Language: en-US
From: Petr Pavlu <petr.pavlu@suse.com>
In-Reply-To: <20261227-module-codetag-params-v1-1-f1d036a153fc@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/27/26 6:59 AM, Dmitry Bakhmatov via B4 Relay wrote:
> From: Dmitry Bakhmatov <desmitry@gmail.com>
> 
> The callback of a module parameter may allocate memory. With memory
> allocation profiling enabled, the allocation is accounted to a tag of the
> module, but load_module() calls parse_args() before codetag_load_module()
> allocates the per-CPU counters of the tags. The kernel then writes through
> a NULL per-CPU pointer:
> 
>   BUG: unable to handle page fault for address: ffff88809db24008
>   RIP: 0010:__alloc_tagging_slab_alloc_hook+0xf7/0x130
>   Call Trace:
>    __kmalloc_noprof+0x17c/0x190
>    quirks_param_set+0xd7/0x340 [nvme]
>    parse_args+0x12c/0x260
>    load_module+0x168a/0x1890
> 
> This one is nvme.quirks= with nvme built as a module. When it happens in
> the initramfs, the machine doesn't find its root disk.
> 
> Load the codetags right before parse_args(). Unload them when one of the
> steps that follow fails; that wasn't needed as long as
> codetag_load_module() came last.
> 
> Fixes: 12ca42c23775 ("alloc_tag: allocate percpu counters for module tags dynamically")
> Cc: stable@vger.kernel.org
> Assisted-by: Claude:claude-opus-5-6
> Signed-off-by: Dmitry Bakhmatov <desmitry@gmail.com>

Looks ok to me from the module loader's perspective.

Reviewed-by: Petr Pavlu <petr.pavlu@suse.com>

-- 
Thanks,
Petr
