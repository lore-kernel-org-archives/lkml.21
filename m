Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797826933;
	b=SMO3LwG4YQjCJ4Jk99vGyRk/GR69xvczsa5zknqfOobQ6nPc5NLw12D+E4nnLfM335zK
	 M+ejHz+Hr9w21ujGbLYjtDWqmrIkHisocsxMYQX1ZsH4PqNgnyewanrx/1x1Llv0y8zmn
	 76OCwQuGlz96DrYLjS6FY8ccF/CjUbTLhN2N/iUIlJO8Wz2u/ikVh7OsU9V+waaCs1Com
	 wJHHggxuwlqqlwHULJuxcnHUidzUAs1TtT6AxN6k4mAABrNTO1Eqpn+IFm2x+cnmEJfeQ
	 /DDEk0zZISnMNIGCYV/9i9HCGx/6P5c081eQeO8BmbOZQzQ+puKt6QfTXbsXpwZNHGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797826933;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=QFQZGzJyem2AnqFYQsKdlzABMbVwolfVVvd5DHfvN6w=;
	b=rivJ07VhhXIadkL9or73fI+Oo+4KYRJmkP5OTd8YBhXf+JRMCV1xwvH+jtWg706c1kxb
	 uadvFEQenqRo53Fq9z3ccYyN6ZoXvLPFegku9JwpG/STFUq5A/7FYpIb3/y3NOtPXsm+l
	 pJwK4wgfKS5xJeU5j+Z2GtAUJdjrM6ZcH11b11HBOucB8JllAawF7F6onb0vYd7daKZZg
	 VDtSHUzNy14/a/FDPq35J/+7u1bCXdGbPumJpzJwBd3kKlE7GrS7nom3TG+8/21sDrbZd
	 1oaaMNTQY9ugb+49AetpEDNV9KEaXgycAeN87JOqK1Ea5NLawI33NKw4hoq3pi7Wb+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dZMzQdDd;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21A66606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 04:22:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21A66606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dZMzQdDd
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38aa3c6e5fcso1814603eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 20:22:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797826932; x=1798431732; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QFQZGzJyem2AnqFYQsKdlzABMbVwolfVVvd5DHfvN6w=;
        b=dZMzQdDdNrnasCN8FeSYCB+bXPk+BIN4yeoBGbnAaQrDfdQaYBGQeWy0BNOCjT+Edo
         jbnd1fmF3XLayNoVo+92/uCBPEAgi+2JopWr4MJKJtI5m8T1A1YA36w4/mZWozeN2p6U
         17cc7xhFfSqpJSrM5gqXx4qu5BI3xoDLcaQyMEZkF+u2hNwFP9iMb06hfaqHlC15sPuu
         HtkKAqM9n6zpsV3gsmnu5mYsSqIToWg6BmVonuuAAudc0phWGwzo70n7swy1w5y3YMsd
         gW8Xwp66sJvz5yEp6L+oZrQEOYHc3Rvcq+kID8NhqpxiatVdZUOH3VPITJG1XtlaW3Fx
         kKqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797826932; x=1798431732;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QFQZGzJyem2AnqFYQsKdlzABMbVwolfVVvd5DHfvN6w=;
        b=goxnc5CBPyCbKdtzhTbK2TZ7ZmqIcEVNXDViIn9iT9rJeUV3JeTZ5+9Ogdo79vK6S6
         GpLx3ePEqjTQ7qccOjlr8zvRqZKCyJPDg81Ojs1Za+bEhEtF0mNU999zggqPq7GQQ64Y
         AiJw3Cz6/NbVvVahzP02g+p8CFwp0YwdGOYeQbDq6r1C/mZIkRyWw/0S/Wyexv6C6kPC
         mPWOm/DkDOUuKQppVETcih7fS4fNpwdBmEvYZj/1AHRY9a+XCjWidCLKZE3wAcUUpPed
         xrDxOqC4xM8Y3AnSjXDkDy5+POKdYDpc9tU5IP53eSnFutCVp6CwTKoUQVqhs+gvu8IS
         a9bQ==
X-Forwarded-Encrypted: i=1; AL+hErEaU0Jsl83kuUnxjzw6R0ZDA91pz4qvABqXCzK+gmeyRd1VGMvIvNThCyAZXoNx0PSMXfAEeCjJ0oRhfd4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFvxCNgFe6B8dcFkELV+HCDzJuZBdt+e3H8lFYTTpGktvcwAk6Q
	VM6aXF48Ld1aCcRkWvu0icRewhnSGX8AAouvKr8xY7f2ucacnt9tIet2hCEdu2kMLOs=
X-Gm-Gg: AZFdTZfWI7g+pUOyzfkSU0rONrmBQDpVrETHrmhkHOzw90v5JqabNHXqaUFybKa0IYY
	dJjditUXtosMlpnbTiTiFWWFjXXaIKKkdRHbzNUGiW2bNdqwSkK9JvwdHaa1t6VxUQDi7a08xGd
	fQEeo2NvPUKVuAdxBeWj2YGMRzhsl9B3xSM9SvKZSKMHgkXcVVre41LQZFA6stGttnxJspJT2i9
	UonaXJbSfCLgd8hWTxA6sSIeLlxbhbs1qzpUvpydMMjnJSE2cox5HaCyzWxeaFBnqvc2ZL4PEXV
	h/lo+cSIERqWb2WKO79PfvKJVLQtFTIBEjYVapdeYIXXrEFQWo0b0CDRF9Pd0DugXdM6RGX7fNk
	HGxGPRLKalhHhFzDkloYkU4GdVyLmXPebaJv4yASyU1jtdZZeMJgNuWAoCpZFZIF7bjUvMkcMM4
	7kV4oh/cMjza/3NFJSe/2BbTgzgAW1gprRU9OWt1aXCUUco2huyStEQkx442Dxxzbby48DsCAFw
	n7ugk+XG6BQEGUPxKjEhth3AojCWDwftYTHbNDmFixE3iPOw3nl+yQ+MqwOKbpd9vnrl+eeZjeU
	gZFwu/lbHqQB5dK6MoKDPY1qj/sHv+feQWdn8sRYCzRppORs5VM=
X-Received: by 2002:a05:7301:9e41:b0:36e:b3e6:ebe7 with SMTP id 5a478bee46e88-38a9a516e92mr8240933eec.26.1797826932013;
        Sun, 20 Dec 2026 20:22:12 -0800 (PST)
Received: from localhost ([122.172.87.76])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3375b8sm20712426eec.11.2026.12.20.20.22.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 20:22:11 -0800 (PST)
Date: Mon, 21 Dec 2026 09:52:08 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Ananthu C V <ananthu.cv@oss.qualcomm.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
	Pierre Gondois <pierre.gondois@arm.com>,
	Jie Zhan <zhanjie9@hisilicon.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
	driver-core@lists.linux.dev, Oleg Keri <okerixx@gmail.com>,
	Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>
Subject: Re: [PATCH v5 1/3] cpufreq: fix policy max not returning to
 non-boost freq on boost disable
Message-ID: <ayipcCl0MTt0yy_l@vireshk-B250M-D3H>
References: <20261218-schedutil-boost-frequency-handling-v5-0-9724fe992c7d@oss.qualcomm.com>
 <20261218-schedutil-boost-frequency-handling-v5-1-9724fe992c7d@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218-schedutil-boost-frequency-handling-v5-1-9724fe992c7d@oss.qualcomm.com>

On 18-12-26, 18:08, Ananthu C V wrote:
> Commit 538b0188da46 ("cpufreq: ACPI: Set cpuinfo.max_freq directly if
> max boost is known") introduced a guard for cpuinfo max updates to only
> increase, to preserve driver-set values above the freq table maximum.
> Later commit db80ad776cd2 ("cpufreq: Remove driver default policy->min/max
> init") dropped the 'policy->max = max_freq' assignment from
> cpufreq_frequency_table_cpuinfo, leaving that one-way-guard to be the only
> path for cpuinfo max and consequently policy max to be updated, causing
> both values to be stuck at boost frequency even when boost is disabled.
> 
> Add a forced update argument to cpufreq_frequency_table_cpuinfo() and
> use it when changing the software boost state. This allows
> cpuinfo.max_freq to decrease to the highest non-boost table frequency
> when boost is disabled. Keep the existing guard during frequency table
> validation to preserve driver-provided maximum frequencies.
> 
> Fixes: db80ad776cd2 ("cpufreq: Remove driver default policy->min/max init")
> Suggested-by: Viresh Kumar <viresh.kumar@linaro.org>
> Signed-off-by: Ananthu C V <ananthu.cv@oss.qualcomm.com>
> ---
>  drivers/cpufreq/cpufreq.c    | 2 +-
>  drivers/cpufreq/freq_table.c | 6 +++---
>  include/linux/cpufreq.h      | 2 +-
>  3 files changed, 5 insertions(+), 5 deletions(-)

Acked-by: Viresh Kumar <viresh.kumar@linaro.org>

-- 
viresh
