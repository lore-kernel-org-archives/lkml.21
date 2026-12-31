Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798717407;
	b=F7MnwBbMCjADX6cNg/8w/+tqRmeCasUHHGOIF6cpSRb7Xh90hrM2XK+PAe4Y0hBiEYRN
	 hyX8elt5WI2bSwHLEl78BveWd0UDq5ZVdRt4bVvL7uAAF6vK1S5aOs2jqjDeyX4RJw2oQ
	 o2pWHJXI1nmUNjGdF1adOUNw6bkxSHn8cDFNb8h8dAPL1PuFehXB1qQPDIMeH17qptosw
	 hytWnBz+762O17J2b8WoguUNBAEK10oCDvXyDV7+OK9Sl1aM7IpMpwPrYBqydAAa9Fj88
	 6UgYWUo1A8taUYHQ7zKGrGTNg7xy1QbbyF8w56R8+pXnKB44bSdk45DDi4utNcEHqXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798717407;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=4U2G9E1fMFU521fa41NcpVhji2CdQ26zxFqVrSMG9sI=;
	b=nQNI4yfQhkVHVS+jodnQU+8S/YC99mw6Pqe4baJDIppv+WDNqA49kPxBDePrTxKReTY3
	 BhPwafri5cdz0Etj0VvyyzSolVL2mmxJiok9gkGVBE3++tnLSzdOPWk4l/PJZKiXV01W6
	 HygY31M+awaiTBSkO5Rs8eQACIgt7Fhhc+6zCLZB+wmoIC8NIgViSJaHY/AOB5iPgbVOD
	 G359P2Q6xrLiEvf4NuM3tK15f4Zjv7QPGoAY21kjWLD7xLi6OMn0aceX/yasqTY+ntql8
	 bsiTcDQnlYG/2l1aeeUop5rePygHJMczcqbspn9CKaqeW5mTiOJ2lC+mrj1cjM5/G+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=SXjkmUxb;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CA0F606A68F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 11:43:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CA0F606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=SXjkmUxb
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso56783895e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 03:43:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798717405; x=1799322205; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4U2G9E1fMFU521fa41NcpVhji2CdQ26zxFqVrSMG9sI=;
        b=SXjkmUxbM4LpYO911mUd6I5qYl0C/Xy0sfixaiy39hdYXH7mXzn0za731z+Qy+50dw
         1p/6B7Ew3YRVs9ENz5nC1R03drEwOlTQB+/kJqCpjB+NpYIu8ayk52KILGazMIo6We6s
         l3VH9yeZq9cW/FGYp4HJYRi0bojOelQX1AFdQ2xRhU8NOYk1HJdvGP8yZZHAQnkxzG4b
         xZGeEr12HnzPJFHffz+82cY352Wgz41EaOWGPtND8ZNrR/TiSI1JUaa2MMxU1VMl7D8D
         KugZFzg8JdkUV/9pAXjRbAouB0bvylHHy4Hzx0aNSEQrTzZ1gm7XDmwTOVMlE5blOO7+
         WthQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798717405; x=1799322205;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4U2G9E1fMFU521fa41NcpVhji2CdQ26zxFqVrSMG9sI=;
        b=Q298xnOeF84Wvr5kyBJP1Wcv8r9Cl+DkI8spj8O/ZO6rLqU1xwSkcH2QRKCr9NX6yU
         70tbznRuGQsfe3LI4WElPuvX2NDiXS3i3d698tGxW+eKHNyq0CcvVwJcAIhxxNGCnQWz
         uM+U87FCopprv2T65m/Qc7PWr/FtzLjHsUhOa9O+Q+9XHq8UIZLp16uQp1D+FeV7kfgD
         l4s0RZ8kGRmTxMy1Mh862tQYIkqgSH2EscsjRGEMnUi3TfgIJCTv/P16WeQyTng4IKaX
         XEVlD8Yuvfs7U078VZcpDbFVCAU5FOOXuwDoxDgZny/TJToX9aWaBhx2+n5XHmwgfWyH
         60+A==
X-Forwarded-Encrypted: i=1; AL+hErEG38HjthESL39+4PjTGnZS+gZoLWNxRs27lMtp5bona8FCwfvqdIwzbMS6OoltrKC869i8+PVwPQ4WBc4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmQq01EcLNFKdvLEPvcTco83LrkM6rHFxz8Ii+rm5G2YehZOH/
	O3RYUV+CyOgKMYjP0wM2udWE2+xe7YaQbDtcbSRTcTQ+1JLfvHDUINxmlZwPOpdGU5o=
X-Gm-Gg: AZFdTZdDsEtMpISwjPd+Hfpz8gActp6DJ6iO/xDTQe2ZCZEOBv+UrKaQ3PCVGmTEfpc
	ZG+57Y03YnlG/KcYv8dty9JIuvys/KMXXiE64e80vRS0U0kV01m4dTaPS+vZ/LacOxOoAplpV1M
	66tdRZyBiUkwEXLrU/yjErczv3L1dGOCXN48XShvWAhu0wo0xiTz2xdgGWFKCDL4VNQflYw5iSi
	VvJdoSaYwst7x/B86SQyjg3ZjgwKV5Pwnz1hLrmWfZMwcW0XKk/DvU9WbSFDCaLQfVG7jqSj7Y+
	gGd6rRA5QyxtJ/JJ54fTqFBzMuP5C5srpOYBnhiNcn80sSBYBn0brecqEBQnPmRPBlySNRG/wZ/
	/AoCdH2i49cxU9cNBQMCeJkEqxdu0iS2YtoqG56XE5frQQmfpcfAfwT6zd2yTREeb5usVqyDXVh
	A9+WXmen+240XO4f+zkOD/GXl5UuqC3xS6RM44U4SAQFR/dKofBdbAwFgr0gsqLwwzl3ETtF64p
	+Ug5x7r0bqVFmLb9OfStkw5F/lnbfEiS95zbi9l1kTM/GoJ3gHNMkgVHek1BOFO2/FViBkRpDz6
	EVBpwXXcWKe4VHYH4+aXAv+I4u5bReSUwCPFPAFXC3dwZ8K8kLy7jYyVLYVH
X-Received: by 2002:a05:600c:6287:b0:4bc:c059:a342 with SMTP id 5b1f17b1804b1-4bdcf891a69mr439975125e9.9.1798717404861;
        Thu, 31 Dec 2026 03:43:24 -0800 (PST)
Received: from [192.168.0.167] ([51.37.66.79])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101d0a1sm932738715e9.5.2026.12.31.03.43.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 03:43:24 -0800 (PST)
Message-ID: <038583b6-205c-422d-825f-ec0ab87c718d@linaro.org>
Date: Thu, 31 Dec 2026 11:43:23 +0000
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
Subject: Re: [PATCH 7/9] media: qcom: camss: Add MSM8952 resources
To: muzafferkadir@mainlining.org, Loic Poulain
 <loic.poulain@oss.qualcomm.com>, Robert Foss <rfoss@kernel.org>,
 Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-i2c@vger.kernel.org,
 phone-devel@vger.kernel.org, devicetree@vger.kernel.org,
 linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261222-msm8952-camss-support-v1-0-a709c141d393@mainlining.org>
 <a1-mAltRnWVtRKze4vitepDv9MYP8mDmNYgj7GiirANMcxPAtq3XNU_SibMhsj0ctOvQdSR-UJGVt7KNXAkoIw==@protonmail.internalid>
 <20261222-msm8952-camss-support-v1-7-a709c141d393@mainlining.org>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261222-msm8952-camss-support-v1-7-a709c141d393@mainlining.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 22/12/2026 08:16, Muzaffer Kadir via B4 Relay wrote:
> From: Muzaffer Kadir <muzafferkadir@mainlining.org>
> 
> This commit describes the hardware layout for the MSM8952
> for the following hardware blocks:
> 
> - 2 x VFE, 3 RDI per VFE
> - 3 x CSID
> - 2 x CSI PHY
> 
> Signed-off-by: Muzaffer Kadir <muzafferkadir@mainlining.org>
> ---
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
