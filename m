Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796727955;
	b=fLd6ArefPsoiIs3t+ciMFCfLr2H04Q+oPIOu7h2u39umjR6EFbQ4OutKiFP56cm7Q11q
	 Ck7eWDhCX0DZ8r8LRAsoUG3cBFofB3gmjnr01EJFBLoH0Ca/onQfuXbAXbQb3NcI+1fTR
	 MgimHIhMFQ48mLcw67YG5RBAqcv4S5qD6p5VKLpHHn9NlB9y1W+EPLZxhXry2zpWWKqaE
	 1+jI4gO664TYu4iFAEjQiQf47LUdN3mttOSHsfd9SGtF205/tVKm71ZQYpcKViiakkPlv
	 qGjQY4KUfCelk25w5sHwwtXIhAyd5Rv0qF8ha0k4vVMe7qAXcv+P051W6syPC9zPQag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727955;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=qJhq2c5LgPw6aVm5xdB9sZLeaZV28bLGJtilVHposxw=;
	b=iFtvWNiP30thp6poxcpJTMJGOMe368D1MZsls5U/3OCmmQi7GIurWVB+t1bjAmLUnFl0
	 mcxrYHEeMamVOLo0RROZAb2/m1n00ja7Kii7i0SePGiCeFZ2j/qGHnulGfy79N+hBJvJX
	 inMiAyEhHAHzXBuE+5Bg892z8y66uGo/5RjitVm7hrG5dd3DQ+sipByWq+msNTnNnSZGk
	 M8/tOntUTQoK4eL6rQJJWmOLHl3w6DJKyq47bdN+Wfp/+T6jqQCp2SUBnCXxabx572cX9
	 DkzvZ0GYBeWQkZEZgADQ0kI5Kz9r9vDqlFuxR0Z3+rEtPb99cq2ast+O9GAsjQgKf/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=VVQvSSvs;
	arc=none smtp.remote-ip=209.85.208.176
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF85F606A338
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:05:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF85F606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=VVQvSSvs
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3af959b569aso3325701fa.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:05:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796727953; x=1797332753; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qJhq2c5LgPw6aVm5xdB9sZLeaZV28bLGJtilVHposxw=;
        b=VVQvSSvsf8PENNGewUh5YSeUC3mJajnSIRBe+EvPX/wF2ROouAD3sPMZqFWr83aaNs
         FjSAejWS+u1xIEsoO6/fU5UP90519wWv1nzNMJmoLU9qKo6jgNSQp05Pd/dJFILCx0lR
         Iprq6whuBm14Bwo26BTG908pIg92YaFksPBZl/3pNzvvX7W8GMBXGKbKsof1ePXh8JFY
         rArNRS8pkL0iAdbEcDs+11ED7SYylkU+nkxWL3X57QMC7h+nhfJ/jPjfjgNIMgN8cReV
         XKmluxuybv1a3mpRAjqLVeyge/CNL+8KXVJKgqh4iCTUk9itEjiLRFU521gxzk5TOxdt
         xJDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796727953; x=1797332753;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qJhq2c5LgPw6aVm5xdB9sZLeaZV28bLGJtilVHposxw=;
        b=aLL/EuCX3hN3bKtWoPiWE2lKROy7YU1b2ZGPRbS6B6XTAHFYECvOij9emM5ZOAoc2g
         3a9CPg9U1JITClBlFK5tU85HB6ontExijUPmFpQW/q47OQP6WtONVVVqWpjyJZYWXFEj
         lEwCp4cgpyF2X3ah9YeDaQolq2CRikQNRqI1DDtJ910S89APVEqocEm1uYQUG7Ir9uKr
         kpToGYqpL/TmGA54HvVW5P275YxMMklVBDj6pp8maf0IGQntuKCCS1dDAkWtBzZWF/kv
         A40Bql0IhxZxVwd9NBzCZwQ/GWyMzQsNenyey5TbZ+v4TVqZyfdbIL/YhwpHaKFI71Au
         QLAQ==
X-Forwarded-Encrypted: i=1; AL+hErHrY/vD2so862lU1LN2Dz8FaRH/+ZEM4WP8rLcvYPKNrirbYegxm9+hfCwlufnTQWJcIKycyxoFMQ5QsgA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEoWVGn6QdoJRSLoidpjoAI2IN+UMV3mnPV29VNtn5lnsZxg38T
	SQTkXPFiVYYXBcCZR++fR+lvGS/U2XsVjrkTS9WoyaxyLR9gEbaLbU+eqq3XW2lJIWA=
X-Gm-Gg: AZFdTZexYpaVJhEFAre+WFUCeFX8AUi28kaFGc1PD/Iqcw+3rKibTq28krMplRemvqJ
	3Rm0xmzC1G0vfJnQLH9OtN3lXNwBV9Q1GVMhOh2R9Q7Ugc0nhzlSjYYPO7rz94N9reMc8YTcOIo
	5vMEVrFrm+RfiLIaFoJmWK19C0t5odOWo2H7buHppBdgBDreSMWvYn+m5uLo7IyGdzVdELyyLOS
	exzLblxbEMCKXh2rm7u/IkhuvOwXUErzl0VF5sTH/JrUm6V7EqQtRjPebghh2Gc9zZJ84A9UEXj
	vov2YIr15IPiIhl8TvVtUN8YBQh+cZXjWOuY44HDsiYGe+KLB6hYbdY53PJm7if3n4qsCYjJwi7
	IgRmZkjZhBJrcnCjuqEbOgUbDvlruM9yPPsAp/sWj4FHi9rhp4qWpzzYB4QbIsz2OQhZU/SMzok
	WuC9ETEr/IFXf7xWz7Ol3vteQ40pIxNKenaZ83li8VhO6ksHb2mzlPRMWYhr55plHsJpOmMt28h
	5Ofiy1QIZeTLO2E1LSquT9P1bKd3fVshws62CgSM/vCABIr1MmmFjSW3N8Svk8lEYwFmB+tgZqd
	9nWGnkxGxnj901NQgyKovKonUhm+qm1X6fCC7HbJkbv74Y+McLTO2cBXqWXKI5mDJUc2ePuSZog
	33S1ewZT6Zc+vHBNC5mFe7ogLKH0=
X-Received: by 2002:a05:6512:61a4:b0:5bf:a48b:7827 with SMTP id 2adb3069b0e04-5c38ba42bd6mr3265234e87.2.1796727953026;
        Tue, 08 Dec 2026 03:05:53 -0800 (PST)
Received: from [192.168.1.100] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384a721f4sm3562163e87.37.2026.12.08.03.05.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 03:05:52 -0800 (PST)
Message-ID: <b2e324ed-60ee-4376-9391-1538edf5eb26@linaro.org>
Date: Tue, 8 Dec 2026 13:05:52 +0200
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
Subject: Re: [PATCH v4 03/10] arm64: dts: qcom: x1e80100: Add camera MCLK
 pinctrl
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
 <20261208-hamoa_evk-v4-3-dd77cb623734@oss.qualcomm.com>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261208-hamoa_evk-v4-3-dd77cb623734@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/8/26 12:23, Wenmeng Liu wrote:
> Add TLMM pinctrl states for the camera master clock GPIOs so camera
> sensor nodes can select the proper MCLK pin functions.
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>

-- 
Best wishes,
Vladimir
