Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797568664;
	b=EdjOZRmuSxnvilsr769RcsS++o8ZDDFfzVC0Ab71elg1TdXVLux0yTVejgdWLlie+PHu
	 uP81ERiUsezpPKttTY1yCZrybZ7iOf1EaSh0v924cMuPMOaK+lxlb3mOzSUh2TavLgK6l
	 TfnUaIrPg6JfTbRjanW3+MdW3rce4GPVyIt+T8iwjqXC8IZxSRTmFvgrPwURxm+ArkG+w
	 YMtTMjX15jrDirp55bfRf/1niqCfDIFf8HkYZd8JCmL49mMiM8OfItkKjz56sTutEfvky
	 AZXlq3xbDonbQ7MhSgLQ9wDMx7EyygnQznS7Xj3EzlvKNMEX4JtqakoHBciOki2s2tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797568664;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Q3vx3nFHE5negqfJ3QgpAcB/mdDjRBMKUUcdrIsn4Rs=;
	b=cjyPN3S2Yi67C2lNb8LAEFZHnm3dsRA8IO8kSfjDleZlae/O+Cki47wugH2g4Qcg9fzP
	 UZ2r5jnMA5i1BHJCUaDvCBJRitRabPwEO2P+m6LuZr8M1zXZbsqpWAIwPjYUGcnnYaJBs
	 XWkAW9ofEsMe1p/2F0pBYKmiR4+T/ZUTfGaB6gyuCBsOhc1+7qW0bn+LClY71Hf5gJHbX
	 BMWJNjEpwsGJGID5gsn2m4CZrfGIQWsRyCpl/womN+XTjnW2rP8j69rWOdYVO9Cup+IA8
	 Jm6HYlw9t2k3/T9a/fweJvsi6fGaXDRkc1ef1BVRGz+o8mSO+7YJlh5IPcAjuZV7qdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Jimzpp3S;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35041606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:37:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35041606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Jimzpp3S
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38a2dca7d39so2366839eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 20:37:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797568663; x=1798173463; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Q3vx3nFHE5negqfJ3QgpAcB/mdDjRBMKUUcdrIsn4Rs=;
        b=Jimzpp3SxUZzk3ro3gMoJ+N871AUWgbBBOQ7IKoOvrly3xfLz04evozYA3ryBiWM5t
         vr/+9gE6vf5RPqr/ErAJW7dpWui9YqfPivdleNSgOtSPwEh+rzgNr4UteNsNP0NHfZEW
         kQgL9TlwXWtiYMPAqWTYmNrhRidaaW5TrmsrzVSmjQQQxTwhBGrMU9zBtxuLKfC988Ov
         TtkqvR6bM8pscj6xmzJI7BZYbmVJkkQfE2hwqs54u6raVieDuwK9E1hZkSSFPUKejpgX
         Wtv0sJtUbAHK7S3Qze/RlwRuWeplo5Nofhtv/4s/D2Xlr+PLFBmutEhSm2u9qhAGcVW7
         E9jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797568663; x=1798173463;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q3vx3nFHE5negqfJ3QgpAcB/mdDjRBMKUUcdrIsn4Rs=;
        b=LMmLtvPGuTK5G+V/57okWBx2vw+IJPHlOeq6TcOlmh7kjulqgjYhGakwNLUAlsWyXj
         3NsXVcot5vdBQ0CSzUvKORDufahIOK8y4wUaedkLUx0eLkpD7elX+oFBF3GUCbzTVf0W
         dAHeR6VtTvUJsH2NnxJYhMgyqKMvYlNXmEiXqBsWr4xt/V4CkBn/uFErllWreJMZ2jf4
         Zs9BmIezFZLpZaLUEJ10eyHJtRYUsmNYB9r2iwg+Jo7pvlrHQihH7NDIBBewH1DNQN2F
         5H5mEOEbOf7fhco78CaaRh3hx1h3pUC51inbVPY5kYP4c6ZZEje9utb0BrvZgjDFmn66
         UPQw==
X-Forwarded-Encrypted: i=1; AL+hErElzQNroRxmf2LjmQod8LC16ltNaHCfUglZKOFyJeyR9TgRhj3FtLWTPWcgsrwXx+VD2Yy8sfnL9QYkOCg=@vger.kernel.org
X-Gm-Message-State: AB4q+uE4ZVYBZwW1jjU0UQZiBlK3Ax7U/hpgkclZ1uZ+nb7kQVTHXJMV
	41Iz+E4z7fST2tZNa7UXCTWbFerfp0qwgn5VxGXbpt2kR6AP9ciWuwc73odBs9Qe3FE=
X-Gm-Gg: AZFdTZe0aMjxAXHJZljXkxhVsApNWf8sBg641sG2WIw06icDnKuKmyumIS06ItTl1gW
	1tPrCnX1uvCOSZKufXyVXBDx/BMGJ67P0doU8RAN8ryZHrW/djPsW62h25D3H+aZMAlb6FuUjKg
	xnB4F93GDcJFwGg7b1R1qYsUzQ6xlwZwOD0IWlbvWsK7Ghb+hDc/sASA3uYopjf53HuOyvOkIL4
	KYkecCtNEw3cALLEqma73J7tDti7OLUcA/T5XbrXo2rUgRLYQOQaCruCYpllGsOv5L3/+uuu9bK
	bjHj/fRXQnsdBu/lOEEc6sFhZGhtG79CGSGoiggb/fZBW/NSLUJWXWSQ/3M400Kgnzs0QaQLL/i
	7tMUj6wyGACwlLUaZMCMzKxq5B6/YPAvLXI8mtNCBrnJxGcL3j8LfIJBeAZ1vtIwwvp6MT6C5wR
	IhYOUaNL38FtYLUMJhje0Lj762d+uBukrgfLluyXr2C/M/9jYnlz/2tHOfo6/rwzm/WVCCCMvUB
	gfih2PrD4iUsmIlkrY5H5TwhuhUW3qJHp5NRN6j2aUcP83xGYKOUBtk/qZ5O6jByQqDCXR0vg6Z
	kkqeYgfEAl+uwQd6V8WTQZDhsZiw/h/nws0I9kDvWaab+61+bw4MfMSpbMKKMAEB9E3klqBr
X-Received: by 2002:a05:7300:80d0:b0:387:717a:9086 with SMTP id 5a478bee46e88-38a725f0702mr5303171eec.21.1797568662792;
        Thu, 17 Dec 2026 20:37:42 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a60b81sm27440189eec.22.2026.12.17.20.37.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:37:42 -0800 (PST)
Date: Fri, 18 Dec 2026 10:07:39 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Cc: "Rafael J . Wysocki" <rafael@kernel.org>,
	Ananthu C V <ananthu.cv@oss.qualcomm.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH] cpufreq: Handle tables with only boost frequencies
Message-ID: <ayS4kzgzM8RNwxg5@vireshk-B250M-D3H>
References: <20260929-schedutil-boost-frequency-handling-v3-2-68de169498c7@oss.qualcomm.com>
 <20261218020803.3984944-1-jiangtianfeng@linux.alibaba.com>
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
In-Reply-To: <20261218020803.3984944-1-jiangtianfeng@linux.alibaba.com>

On 18-12-26, 10:08, Jiangtian Feng wrote:
> cpufreq_frequency_table_cpuinfo() skips boost entries when boost is
> disabled.  If every valid entry is a boost frequency, min_freq remains ~0,
> max_freq remains 0 and the helper returns -EINVAL.
> 
> A fresh policy starts with its local boost flag clear and validates the
> table before the final boost synchronization.  Normal fresh online of an
> all-boost table therefore fails before QoS initialization even when global
> boost is enabled.
> 
> If an enabled all-boost policy is nevertheless constructed, a dynamic
> disable also exposes inconsistent rollback: policy_set_boost() restores
> policy->boost_enabled after the error, but the cpuinfo range written by the
> failed helper is not restored.  The policy can therefore remain
> boost-enabled with cpuinfo.min_freq set to ~0.  This dynamic state issue
> currently has synthetic-state evidence; normal fresh online fails earlier.
> 
> Track the minimum and maximum across all valid entries and use them only if
> boost filtering removed every valid entry.  Empty and all-invalid tables
> still fail, and mixed tables do not use the fallback.
> 
> This is an RFC because the disable semantics for an all-boost table need
> confirmation.

Why will you ever have an all boost table ?

[Also please don't post news patches as an reply to other threads].

-- 
viresh
