Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243973;
	b=ovqUWSRoR6DEg+KRL9xgNccTLxXztgiT+AeUUswnMZLRqU7MZgYkPwKEApT/1Bt49GID
	 9+MsYyWKPFCrizKpB9XFdee0LCMPRS64eRakRVKDQ0yu9k388JXgd8XmfAPU4cXBiIXQj
	 PCr50Gt+kdmBzm8+Vd6wMiEHpkvmUCytX+LkI66OTZv2Q1MnVBoBncGlK+etFD+6DV3d5
	 k8zlsGqddX8yq4yBkVAzTuMXCcCIB24gOZNSQGuQnugUh5zukk3pXhReqwrWofn9ruw4X
	 OF/2B8SwqQilQA4cZc0nQVlxVkL/mzXhmIKA3l+mwiwXyxaK6GPf/3g6N7mrtFTFoJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243973;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=bLVY5ivTqT8xegYjZtsBi+nUBv8T5GM/M6y2T0MeF7I=;
	b=mSmyaBdQ2Pfv5bRllkwNe3GJg1Oi0nh+1m2b+sN9LjuTrTpCmUXP0/jEka4O1jcuBHG4
	 R1mluh3cIXBChpFX3vvmrX4VzoUEuMLAAOcHBXM+kY54mwUFIFqNLCdM+0MafG11WWZoc
	 zEDI/6UU7O/f/C/ihTwejwhMxe2QHp+gvcAO8ZdTmvYolgv8I63GfK2gE+ofAabzZmvzR
	 iQyuLN/XIKaB06jTcQc3XitOVwMXEhd54nS8Er+TZQoFHPkGq/tx7B34LRj8vXa8OgE8y
	 BTyzEs44OJMsaRlMJQHBztuQMvXtWri4J0tOyN3pQtLdOBMUecxnhL4exiZzopj/HcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dakUkIUF;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71FE6606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:26:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71FE6606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dakUkIUF
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so2271818f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:26:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797243972; x=1797848772; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bLVY5ivTqT8xegYjZtsBi+nUBv8T5GM/M6y2T0MeF7I=;
        b=dakUkIUFhl7zXukmZxVs8yiqQozBcNSImTtvfxBEtLLMZMVx3kZOb7+yhmoNUTHohK
         uPqf5j1h29hjxsaHoCcVB2IaCN3DXdpqRqpe4AyU7NWiHb95QjrqadOttfLD1hiAGuwF
         y80LekdyGbWwwMBUWrqHByTvo3wM/1Iogay1y0qJAg4kMtk0JAdrmSLpIQrAhzZ/hQMa
         awahF/Vpl7zStL1luQC1TMPvcnMkFI2powQwuXYYIoZI8H6liEnrND0faYqTMZ/sk0xH
         BTYpPytjyGOC2eRXfYhZ1JmmdAp7f6c4c4BAfKQdt3ULeqGnjSWXaORMdShkSSj+gxcL
         xPyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797243972; x=1797848772;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bLVY5ivTqT8xegYjZtsBi+nUBv8T5GM/M6y2T0MeF7I=;
        b=MupCUe74zDRM9LSZrueFi1MPDDCjMBo9xWZEHIhAuJ84onIsAiEZj0qSOPnEC3fw0p
         T7xkhqrq3PQR6A0/AsIQU7lW6WCHX5OQWIbhv2+2bthKmIHyob3hkFwPjgmda6+pe9vO
         Bvk3x0yGyTBV6NN8Ntd1lGoGevqmbNKN7IMKhUdSQDo1HML/bzn33iN9aVbmJI2jXVkF
         XbJ+ZkUXHdVe2vF1+0OtD1SG1J3PfXQVF+SM98M1n/M4BVbS/Ndn9+ROMHwkHdM5N+tO
         IKhgGNdzgGMtzzD2kYG+9HX2AE3p2SmUs31bdJODHzSCtSJNJ7tC3jpHd6VC/dIZsz5z
         eJFA==
X-Forwarded-Encrypted: i=1; AL+hErE4XlZ7rjozdJP5b9jaMkkItFq9ty/SXfYE1pVfh2IoTeacgDOJv8CXxqePo+huftRosngzCrekqkNxHw4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+GZdY01kviuWp9heMjBHVOCHl4iJLLgT6DYpWGKuBUm9fm3vcM
	d7VKRjacprfKGpY9YzCUCaoWBHZS8IJY248HPDIblsJvtUqrTFj+p7svHo62ym0/wuA=
X-Gm-Gg: AZFdTZdfqMqcpj+Qzc1i4/KbwJGzHeqO25qe8lJgavRanim8E0+7J02oVdbaMgyN7rk
	7DQ9WUJzeQ0WBn+ppBjFFX0T3ixPgdHoZc6T7SFbOBw7+DDrmZtdrXPIAUtOL1dwX5KiXS2aTbn
	9zm6aQxurRcyKPuC7yVXUbuo1LvkpChPotBknJaIvauTd9UJSTiQ8XcIQbrYKJon5Pf8haWTrtL
	dH6EK2x5S0LsVQD/VkduKugqLW5/j7KWXWk892jVGFfBIQRLJ59AnuBRpr2og0+sSPO9gLXN6Xh
	EC95/U/uuC7gBx+MVE7ZaGM2lJhHJEUuroqu51O2JYWVf1Nb1bSnPRx/WyV+zXbXTCxACoteGH1
	a4BGSB3jQiqAYuPjMo+un58Zw+x/vECwPiTo3D6NCdSKE8nLJaTOH9fyYei4P/gnh4I7dezvd4p
	9rsMIYq0+EOaNR1BUgquQDgcvJBTyjfDM40tO65/qud/8Sf5/z5b57DyXY+pFzvLiHJxVM2OotS
	CEJJSNSu1vR7nZqFfyjqOeWsjxFsJ3m3vyOfjO7Y5dAAXuRfCPGb4cur3gfavrJ+DQFLDsqZjna
	g/YnFannF3opeUlrn+7bWSnBPyQZshztCk8Q9RHuoYXizcNScpa5W2URojejGxc=
X-Received: by 2002:a05:600c:310f:b0:4bb:7581:2bb9 with SMTP id 5b1f17b1804b1-4bc368a4f9fmr101969255e9.22.1797243971845;
        Mon, 14 Dec 2026 02:26:11 -0800 (PST)
Received: from [192.168.0.167] ([93.107.68.199])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28aef2adsm161805695e9.4.2026.12.14.02.26.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 02:26:10 -0800 (PST)
Message-ID: <ce86d792-23df-4294-888f-d27fd92467fc@linaro.org>
Date: Mon, 14 Dec 2026 10:26:06 +0000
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
Subject: Re: [PATCH] media: qcom: camss: Manage shared PM clocks with clk_bulk
To: gollusciolorenzo@gmail.com,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>, linux-media@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261213-camss-clk-bulk-pm-v1-1-97b87738f212@gmail.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261213-camss-clk-bulk-pm-v1-1-97b87738f212@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 13/12/2026 22:59, Lorenzo Golluscio via B4 Relay wrote:
> Commit e4a73365ec8c ("media: qcom: camss: Add PM clock support and
> integrate with runtime PM") registered shared CAMSS clocks via pm_clk.
> Because pm_clk_add() prepares branch clocks at probe time and
> pm_clk_suspend() only calls clk_disable(), the shared camera AHB clocks
> stay prepared while CAMSS is idle or suspended.
> 
> On Qualcomm RPMh platforms (such as Kaanapali and SM8750), keeping these
> clocks prepared pins parent RPMh oscillator clocks (bi_tcxo) requested
> across s2idle and blocks XO shutdown and deep sleep states.
> 
> Replace pm_clk with clk_bulk_prepare_enable() and
> clk_bulk_disable_unprepare() in camss_runtime_resume() and
> camss_runtime_suspend(), with a devm cleanup action and a
> devm_clk_bulk_get_enable() fallback when CONFIG_PM is disabled. Also roll
> back previously configured interconnect paths and disable the shared
> clocks if icc_set_bw() fails in camss_runtime_resume().

Just in terms of a patch this is a classic LLMism - too many things 
happening in one patch which should be separated into at least two, if 
not three.

You're trying to fix two regressions here - so each requires an 
individual patch and appropriate Fixes: Cc: stable etc.

---
bod
