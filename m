Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489390;
	b=Bsw9ZJYq+E/q8t3HGRCJtspZAd4EnQKKou9Rt6vO+S2mwGfzkZBnNJOgmwLR8N/St19Y
	 AzwMMir7qu5FUfUXHKnkWFzcerGSDOW88M2fCfFoZnBk9Bkk1jk+RyPLyLJtibloKcbl0
	 HgpZWmqU+Q7JQmky/suVYQAtFdgi0DWygqzTt6pumWgFHqhiZ48a0JH28hPGKBE+IunZx
	 kJr1lrpXZNlC7IG3JPzG9yEsrCCtHilUtthg7zmG6UKSATYDW866pOFV/FJwEgtlhWOIp
	 Uu+bKRNZSqk7EMR9jZvUl4ujTK3CyZbE+iGL+KJV4s6LljioCpuJfmV858mBN/WJz7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489390;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=dqFaZ5ueql5AsSE/8EWhQLp25K7Sslnvwcq5pC+hXLA=;
	b=IthGw/fIUe0NMAJRUdrUUAVTxEsR2WEl6Xox3pBvg2zzF+PoDYDKcOzew9gtqjON//lb
	 8fBJhRFGhA5GWjJikDbH50QuD9opqQK8QUTCeBOGnfOcIqOxI8x0kZjen/pn72t9A8ln0
	 v3GRw02A48pAzICl3WVoR5YrQSdNZOQTSWECC9RqdzkKGKtbmECMe2oNxE8YJ/9GJG/le
	 Ogn6ueNnjrsI6A8Xh8dIrGPdqBYvOfB8Ot3K1sM9geqVQ8KJJiuR3tmcY5vq92I/yJtaK
	 pARz7OtYR4LAsh9EVvFZz/DiZmhMUxUDuHeOcC6CLNjsdY0wZxmTdltf2KQVS7EWEoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mPshgPWG;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC5CC606A321
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:36:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC5CC606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mPshgPWG
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f03f3631b2so2021245ad.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:36:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797489389; x=1798094189; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dqFaZ5ueql5AsSE/8EWhQLp25K7Sslnvwcq5pC+hXLA=;
        b=mPshgPWGwZbyjfsqp68Nwmeg3uWxtEe+kWSEc+DRsvG49xVoGOEep8U+rZ/AdojWHU
         CPMINIaa9lzUh2EtZpZmEOm5RBC+hgMz6LqHeqbtr5ahsAeY9BpH5+yK43YuYadaiFTQ
         EgeTYJRGUEkEZrcMiX2RQJvHUmBlpRo8GlPUYbWmYUCfihNN8+ReBmOsULKbfWKK6Lne
         kDhnuEA2ORh+qevbt34x7L4HX7BxmlMiDLCvxBSOo9A0zX83KFG9Evh0Q2ZDe2kqxD2+
         t1GU1IQ5p3uC1AzkHi1w+QMIYkeOccYV2eDIwc12dTjOVxTUI+CL5JtiSLVMAbdeyX1u
         rpnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489389; x=1798094189;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dqFaZ5ueql5AsSE/8EWhQLp25K7Sslnvwcq5pC+hXLA=;
        b=yCiqBTudmzFT/IV4R+xysViZ0vvc4xahJ8ii41e1HxJVxTQWVDUgXw2Ni8lmehae+t
         iE0KvV3OjNahHeb4T8XrLvP5ycq9C+lJLhOJOibBq1HHcQUG4qMbowB3STkWCGP+iMZK
         jSQXiD/QcM8VEKwPcPj55L30hOSvqRv+iUSMl2sNiyIH7xD969M3E/doh1FIpHpOYD04
         JJx9cgSf3+Tf8yVwV/ARZmFpc78S5IA88RDtf8fqPvjci4Qf4Rk6HnI4obC0QCdkwE01
         La3451/yvg7Ul258nYnhYOzD5UW06rpmZ0FWSU1PyE5xIQXBajqI5/vs2Z8hn91r7QoR
         dbHg==
X-Forwarded-Encrypted: i=1; AL+hErEwRwgoxevXCK9mTKLGUp7L7J1PbxjxjDEzO47a0iFVJoDjOGXaw7nSPhndfDjmfUpjBNH4lUZvESOWgrk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjWKZkZOCXMSmYpNN0XOdjskMMR1CJrT2hxaQVKd9sbuMd+jcG
	dTtkyZ/V+qaNnJDaHL6gwj9U4TdFjUNnP00mDf5/pRqDBBnaLywhHEd1VdeveB8kV8c=
X-Gm-Gg: AZFdTZd5gOOELD8e7N9mu3/3fL406z78HEGyDcp9kgVzs0in+atQBL7HGCxEXgmfWwd
	PfM6+obcD3rHY+FbVgUbxAPfIxup5ScuheQNq5z+qx+zmToFxPj+UFe1O5HFg6BTc5BY77bZxHT
	GAu1jnq8hDjzbHreF4WzaRK2I/baVCaqHj3nTXphSug7nMc0SlkyU62PStZ6MRu+GUSoAnHzwix
	w9897RH+ZGuw/vXSM3Nx3Unod7i1UlPtCneepNgT0MmONk6xLwGZRFAlIEl9gn3pJCOMFb1tjjq
	wS4M1oVyMVkeE6kF68OAciCG5VAvWljNCky3M4QbmysQgkWgaYdT5d1JklJbNurjuuqr6/YlmV3
	3uC9ZgAq0uWTuTKNb0uhPlnBR2lNSFDRp4U40W/tzxWffmxvVXKxrHMTjYuGGjXz0/bMM6SOr8G
	oeV/pSe/WKrzdQ+bKMnqOtF0GP947l7P6mn1cNPIPoSd3KTlZREPjxlk9b+0tkbBgyzgBR2DwxE
	bMV9mZFDJ5Y/hXh7NevaTL3vLlsEwszewJ/VSwoHmpNfv9xN+MmJMH3vCF/3dQRno8J2Y05SAJM
	P0kCnnPa2U60WyhzKnzEoD9E5Qkh0yojfrQAqGxoXsmdQdRhMmA=
X-Received: by 2002:a17:90a:e7cb:b0:3a4:ba6e:65c9 with SMTP id 98e67ed59e1d1-3b97001eb94mr588424a91.59.1797489388510;
        Wed, 16 Dec 2026 22:36:28 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79be2b51sm7325270b3a.28.2026.12.16.22.36.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:36:27 -0800 (PST)
Date: Thu, 17 Dec 2026 12:06:25 +0530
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
Subject: Re: [PATCH v4 1/3] cpufreq: fix policy max not returning to
 non-boost freq on boost disable
Message-ID: <ayOC6RNMwOiQAXEE@vireshk-B250M-D3H>
References: <20261215-schedutil-boost-frequency-handling-v4-0-815d46bee40f@oss.qualcomm.com>
 <20261215-schedutil-boost-frequency-handling-v4-1-815d46bee40f@oss.qualcomm.com>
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
In-Reply-To: <20261215-schedutil-boost-frequency-handling-v4-1-815d46bee40f@oss.qualcomm.com>

Hi Ananthu,

On 15-12-26, 14:11, Ananthu C V wrote:
> diff --git a/drivers/cpufreq/cpufreq.c b/drivers/cpufreq/cpufreq.c
> index 48b2ccaa8c0b..80c3f6b8c3c9 100644
> --- a/drivers/cpufreq/cpufreq.c
> +++ b/drivers/cpufreq/cpufreq.c
> @@ -581,6 +581,7 @@ static ssize_t show_local_boost(struct cpufreq_policy *policy, char *buf)
>  
>  static int policy_set_boost(struct cpufreq_policy *policy, bool enable)
>  {
> +	unsigned int max_freq;
>  	int ret;
>  
>  	lockdep_assert_held_write(&policy->rwsem);
> @@ -596,7 +597,16 @@ static int policy_set_boost(struct cpufreq_policy *policy, bool enable)
>  		return ret;
>  	}
>  
> -	ret = freq_qos_update_request(&policy->boost_freq_req, policy->cpuinfo.max_freq);
> +	max_freq = policy->cpuinfo.max_freq;
> +
> +	if (policy->cpuinfo.max_boost_freq) {
> +		max_freq = max(policy->cpuinfo.max_base_freq,
> +			       policy->cpuinfo.max_boost_freq);
> +		if (!enable && policy->cpuinfo.max_base_freq)
> +			max_freq = policy->cpuinfo.max_base_freq;
> +	}
> +
> +	ret = freq_qos_update_request(&policy->boost_freq_req, max_freq);

I think I get the problem now. I think the problem is only related to
software boost, where cpufreq_boost_set_sw() is called.

What about this ?

diff --git a/drivers/cpufreq/cpufreq.c b/drivers/cpufreq/cpufreq.c
index 4332cb114070..40f0456d025b 100644
--- a/drivers/cpufreq/cpufreq.c
+++ b/drivers/cpufreq/cpufreq.c
@@ -2872,7 +2872,7 @@ int cpufreq_boost_set_sw(struct cpufreq_policy *policy, int state)
        if (!policy->freq_table)
                return -ENXIO;

-       ret = cpufreq_frequency_table_cpuinfo(policy);
+       ret = cpufreq_frequency_table_cpuinfo(policy, true);
        if (ret)
                pr_err("%s: Policy frequency update failed\n", __func__);

diff --git a/drivers/cpufreq/freq_table.c b/drivers/cpufreq/freq_table.c
index ea994647abc8..1ee30d3d7ddd 100644
--- a/drivers/cpufreq/freq_table.c
+++ b/drivers/cpufreq/freq_table.c
@@ -28,7 +28,7 @@ static bool policy_has_boost_freq(struct cpufreq_policy *policy)
        return false;
 }

-int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy)
+int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy, bool forced)
 {
        struct cpufreq_frequency_table *pos, *table = policy->freq_table;
        unsigned int min_freq = ~0;
@@ -54,7 +54,7 @@ int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy)
         * If the driver has set its own cpuinfo.max_freq above max_freq, leave
         * it as is.
         */
-       if (policy->cpuinfo.max_freq < max_freq)
+       if (!forced && policy->cpuinfo.max_freq < max_freq)
                policy->cpuinfo.max_freq = max_freq;

        if (min_freq == ~0)
@@ -351,7 +351,7 @@ int cpufreq_table_validate_and_sort(struct cpufreq_policy *policy)
                return 0;
        }

-       ret = cpufreq_frequency_table_cpuinfo(policy);
+       ret = cpufreq_frequency_table_cpuinfo(policy, false);
        if (ret)
                return ret;

diff --git a/include/linux/cpufreq.h b/include/linux/cpufreq.h
index be1eaa43aeb0..17beab6eac69 100644
--- a/include/linux/cpufreq.h
+++ b/include/linux/cpufreq.h
@@ -795,7 +795,7 @@ struct cpufreq_frequency_table {
                else


-int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy);
+int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy, bool forced);

 int cpufreq_frequency_table_verify(struct cpufreq_policy_data *policy);

-- 
viresh
