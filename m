Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408780;
	b=E8DBXxUo5vZXaXX1G08qLZfaHRCTmh7UuE/lSaTLbk8VtObX3OdJtC7IwUSrz1Bl9F1U
	 gF1MYgNRKnLfFxnZ2a+VjOW9VDqR+jiyaDKUcLxuH+vd1tBJvXEfARWF0q/SM12L4e0Wv
	 W1ZCoZqvazd16QmZ0v2sG4/qJpopyY7Acoa52ArGY3xH6c77+A/V5JGAYwaKQrukdJSI9
	 8LlHn1Cu1+3JzUB7CwUw//r2BF+F+jveQ+SX6O6rYk5BzGLC/OAv+vnPY0FEBk8unL+io
	 WziISUei6i1K0ppa7pEztdEpVwc/k6YxZ0ZOhkcfdh7PXGZfq1QTcT4Hd49bn9aQZjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408780;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=eG7eBduCJpT+7h4iPB5EVNTJgzjEcYkc3qGwEyGWmB4=;
	b=As1KKxyiuBzjGJ4pMLBybAAZEBG6qqq1eDkHlBBpXXfnNBBb5umvY10mHPhQtfAj4Z3V
	 SXorpvhGE7HIgbcjgbwKojhi4Qae+MyQ9KGkVdW7m7LIr2UtRHsEVvGEAh2jpYR+thu5y
	 umgWXX2R1TFmBWi8CJqrbi0S5T0JCUPX73leuhiAuPnIUENjcCZ2/VRncpQDiZvAJCo24
	 hHwNJ/P4GhZfewRZvnVaw0f/0o62FBVTF80pOoBY3ZU2fUxiPM07I0QBskyFww8mYfQZF
	 9jIbBm5eKkQvVgWx/BH1bH6pdWaRuijPZGEES83z6f07F1DdWtUH+k0j5uv54T3KzfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=lqhR3mZJ;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 767E4606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:12:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 767E4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=lqhR3mZJ
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-492690dd5daso1287653f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:12:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797408778; x=1798013578; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eG7eBduCJpT+7h4iPB5EVNTJgzjEcYkc3qGwEyGWmB4=;
        b=lqhR3mZJ7vBOx3Wn15PTRjGWz72dEE0bPeRMuYp3Euymxdlll+LN36giKSXW3uJR89
         i+EqYDsvf74X0uooCDcNcmlRcacB9EqoCmMpeLpda5KO5cI7kiPnXX1i7RR6isitzCJX
         tQvjS2Tc6vWQ6iGWShoGDxa03l8jpSstquAoibO8zL2e9hgtg2N4Ue+o6GwBU4mttPpG
         d65PbrIugnsNqWsXTC+woYmenvo0zcXZUzJLI2Sqgc8G7lXLyXre1gY2QKUQz4CgYrQg
         Whs5XvrYODjdo3dNicqCXQXq+2Ryyy0Ewmu9NtULA736ta2yHgDKEmKSI4yi6krvS2Fp
         kxbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408778; x=1798013578;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eG7eBduCJpT+7h4iPB5EVNTJgzjEcYkc3qGwEyGWmB4=;
        b=tgeLNDS9yHiAIgsRAExaG8islcWCptyJtDVe28BCOcZANNXmdShiTZIt0cQZ4ORR5h
         UkcY9E01gUQQ9Y8VAcq0TVZJU9OSdcEadOcftMgvpXgUg/kOOIlUwYodmx8X5JMbWlvw
         3FIGB3VCf2XH7KlfTQvlDKzMbOjvmBgFc4lGbql0ZU0pGUSxLtPTU1Nh4rQA7vg6OZLB
         WVrY3WpjGmwQ3eoUJ23sPUglinfILpfgrA7NdDYX1cVB7IdJqkeyWjdgWTZuwzB81wZ6
         eRhzoGn7VyHFakyduTrl7RcpRAdO0Xv5bUZ4ijtPIeBZt+FMhc20mPCTI3wr8oI9I4DU
         lZ+Q==
X-Forwarded-Encrypted: i=1; AL+hErGaYdykTJEnsl7ddWLbs4MmberdkiqfEWSyFCRVePQplM5kI7SDOa3ELkdd+9w6IokZZq3ItwxgJhXBWio=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYIOZ0ECFp8DuqxPZNOHEz8yXts1I1hTzgrqB+oggIxivprwSg
	DIg6VuxzDjjK9HF1ZcLNELZuWXW/vuSyQ8K8KDVz8sqvTRZ9BVNVS2eECf6x8SHG47+dSC5teq0
	jPDw8uBg=
X-Gm-Gg: AZFdTZfg/Ixv+J7O1wopXbEk7UE+UkeXf7n8oVop5kLIPCXbKDJjfNoHc3Bp2xi+wQk
	sZP1EwgmvQgomr6a88cIwVItKd308Qw/QP1sygJpTqsiVi97uEPoEzrLApYhqiciIdsPilUeeJr
	MRJFhjlKKv8la666jl+6zcZ6KM382qV16q1IXvRjoliieNss2sni6CYcxWSA8+YY/fL6SNBEetZ
	6eE/P49izAPu3uDAqgOOZG3ejHkQemlnxRYUK93G6FIY/Ut/xQFDOQRYJJLB7+TsNysFAaTNHNT
	cOfZsAgOzad6nBXBW8WvRKZi3ymOZ2/WrxuFiJ7oR6dj1Oq7NSLU0ick4Xy8tXquHLD2QI/rZfb
	HVrteQp+d4Npk/fartn0wH9FOwN9DJMfirO803z2k23UfYj4uTIhnFsnUzeYlyhAR274SyH8UbM
	IigXj4IeOsAKR/7LTO9FLeX/2hhWyrqUJ4RfaZ1zNt6qzuH1YMWYd0fxIW8UsNc0J49+kVZxBhj
	kSZGDWeJB8ocJob9GQeTtUTt72Pwcprw8/QQN5AtVcAd4KbpYydwUrpH4EjZ8r+nYggshNuFrkt
	QggH1RiOqHnh/Ko2J+Qu3pQniWmrYyLkBAHcjpX2Z8qDRKk94p+QJdL5QIc0Hw==
X-Received: by 2002:a05:6000:4304:b0:48b:9d2:1a6a with SMTP id ffacd0b85a97d-4ea7a886aebmr2568446f8f.1.1797408777841;
        Wed, 16 Dec 2026 00:12:57 -0800 (PST)
Received: from [192.168.0.167] ([109.76.4.160])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5d4cdsm3822939f8f.31.2026.12.16.00.12.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 00:12:57 -0800 (PST)
Message-ID: <1d0a96dd-39f5-46c5-b5fe-5d256af86945@linaro.org>
Date: Wed, 16 Dec 2026 08:12:56 +0000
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
Subject: Re: [PATCH v3 1/1] media: qcom: camss: csid: unwind the power-on path
 with one error label
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>, linux-media@vger.kernel.org
Cc: mchehab@kernel.org, loic.poulain@oss.qualcomm.com,
 vladimir.zapolskiy@linaro.org, vijay.tumati@oss.qualcomm.com,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261216042310.3583631-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261216042310.3583631-2-xiaqinghuan@mail.ustc.edu.cn>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261216042310.3583631-2-xiaqinghuan@mail.ustc.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 16/12/2026 04:23, Qianhui Xu wrote:
> csid_set_power() repeats the same cleanup sequence in every error branch
> and gets it wrong in the first one: when pm_runtime_resume_and_get()
> fails, the parent device reference taken by parent_dev_ops->get() is
> never dropped, so a failing power-on leaks it and the matching VFE stays
> powered.
> 
> Replace the four open-coded unwind blocks with gotos to a shared label
> chain and route the pm_runtime failure through the parent put as well.
> No functional change on the success path.
> 
> Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
> ---
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
