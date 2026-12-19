Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797711602;
	b=IJInx3LU7Zvaav1cIOThva3eF5HLW9vMcsRRcbLUraa3/9aOmyyBVFfD2S6VNGzqxA6n
	 fYSvJG7njeQ6IIiwSxt2B5mJQfP9J1aFqEQIfZtQhYqb06eP7pZSIzbkVI2WTk54AKJxW
	 GE224VnKp2Q9ZexMFyeL4/N/tmv8Rjqnle4/R6SvQWoIeX4/UFAAe1UdRl/jYL1NS1ByE
	 VXNzPvJ4tnZ4i56adaN3gohVu5pGqPv61nOGwmnBa0D79fZolGHBwRWBkgFaeTDClZ08O
	 aA3tVBOti/foizXzK/YnkuWhD7587fiXNWnzedrQvwjO/gN56Qmg019u0RqoPTnbvKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797711602;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=tw7FZ/hOCnn+hv3ZbNUo9YJIRNpIA8iNWB9AVDhf4DQ=;
	b=iX14ZwM7bUoQ+Kzv7ge6buSN1VFCAjR+Qr1sX4LlJU5+9eiLqdNT2twoARcKxsopTIcu
	 H0PJXoTV2cBaq836KvAQzlAjUtDKsyb4TxA9ge1f94mjdOCnWhPUsraYJ9HM+92o0RESJ
	 kT9khMvfLV9At8ADIPxDB/tIAhbxDHGByzTLzmlhGc4A6UY2FA+vW9Pom+IB6IO2IQhb3
	 3THaQjZxW3XoQy6i322sqytIqInzxsKzaJHwx/ADLhlZKB6H9J8wbweETgblHzS7bSECK
	 aTxORnhQ0vkTsmXTTBfQB36q5utfIFPh/wrrWald17wtoTDpX9N/TjS3FNVudJe1MHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=E+TqxcY0;
	arc=none smtp.remote-ip=209.85.208.173
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com [209.85.208.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75F23606A332
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 20:20:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75F23606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=E+TqxcY0
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3b028238edfso4375831fa.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 12:20:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797711600; x=1798316400; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tw7FZ/hOCnn+hv3ZbNUo9YJIRNpIA8iNWB9AVDhf4DQ=;
        b=E+TqxcY0LUCGH7QxPGLVPjMP7CBsrbFzBbSHMRk5TZiwPdNLIsW4FGoAdd/oG1z7pF
         H3sE4mULqOolXTkLRv84SGmmVblNAxt+sZ2yjyHL2jp0Uf5qMNuZmRTg3xkPhw2CHoSc
         HvhEo4iidduYYQZ+JTF9D2pK3fiZiFR5EeFgpNNUTxFPdkNXZuEDl5M2fV/0+bAMhG+q
         149fnmqwu4Z0iF/DUKzLUKzPCU4eEBd9+sN89ntnETxJo/3NREneM+0pxHsH7gwsJ92y
         mj6NDVJ0/FMcPlFwrjO+h3mfBY2EVPsqYz5x4InNkfvL+Q+KzVxDZlfyfeCWArT3GPUn
         AtlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797711600; x=1798316400;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tw7FZ/hOCnn+hv3ZbNUo9YJIRNpIA8iNWB9AVDhf4DQ=;
        b=pG7ikXvWd1wfcTclcBX1Wyuui99vE52owDQWEGqz76zAWjK7UxxKFbn2u2m9vJr0fr
         zeb3HN3pKAt7Yb6XfQjZEkr5JqGoc0UuE9fl3d13/V1PElPZSChsdXO7uU2D8aPGV19Y
         +ZRzAUrsftemVVPuc6ce6SM1HuEdKZ+rxO0OSy5aNCDsAU6NfSg5RsvzeVoqf3FnsZoB
         nrtJTzk6ZfxZ5WtI9VNVcAU2pvLg4JsmJz7ri4Unx7er6F4SYwAcSQ0ZOJhSOqXShgHB
         XFNwe4D2jZS1XQZMpnR43xRevAX6rNjFj3mugi1ixJ7WaTIpUw3gKVePOEDZxRM4mBSM
         QN1Q==
X-Forwarded-Encrypted: i=1; AL+hErHIOv+6u2jeTcxjAXlFm8+3gi5iWwaj3VNRwtDB5gen6l4UD8ZT5QaPbpYBUBT0D4Mxu9w2SBVeM8Q2Mtk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxCJae1jYu89nWJLslTB/AcAelLPc8+JGL643Mp72OXyRmGXpZ
	gas2SkfrXekqwm3/VaN14YOsSGTdiTa+yzBvCMLYfbAq2txDVzkJVv/7qNWoe+WEZZk=
X-Gm-Gg: AZFdTZe07md2WXWgxhE7r80NlnrFIJ+iOAfJFyon+HufxO1Y+0weVwHfIEIgu0sRNE6
	SKbUAbt3PkjPdWboVNit60/nHHwK/SP+tJr0yCAD+xcMYTt0qRViGW7QMUjbTefTl01TnOuJuCM
	dpEqTp9W6cRJmyjMG3+aqRbWaSQepP9OxEijbfPZygR2QVGx4u9oYYHcuEO6lRpTTsByWo6VCpk
	/X5G68HIKfn1AoU/Pc6sRmAlJ//xZ4q4/x1JDfi9v/VXXlaoBdhKYGuZNpPjKsni5rbDp6mPEXB
	rXo2IHo1FCWJTQ7IZv1GHKc8Hjfpf+G3zttO8z57yvHe7TorR/X1I9023MQjZGGq+NQxO5Yj4FV
	8W46x2YTFrYkwQ/ShAJpSAvC2M8rEmrYgX6WPnfUlwC4Bek2zMXAyT2YvfmVY/gCXlFjufee9Mr
	euOC08pMRRW0xH//V6sljvKWfXj3KsEt4BNvufwKa81TdvPj9bH6cC1ULU3X27Pt+ejTAzS3V1S
	/BeLl6iaq+v2wIM8AuMYA5VQSGnlPECccizpmDF5dRh3vZx541jCypQ5oIhOGS2CBhGb7gOWKGu
	8QxrGNNFsbBvo24wK0nagToEbwTE0kjPyegbUC8HdbyhWtnKUgh/Brxb69Os3DKM+UnJGzYhwqW
	QLTluVtYoEI4Z8Bef2YDjLubRlJvd
X-Received: by 2002:a05:6512:86dc:b0:5c5:834b:9044 with SMTP id 2adb3069b0e04-5c5834b9331mr455036e87.2.1797711599922;
        Sat, 19 Dec 2026 12:19:59 -0800 (PST)
Received: from [192.168.1.102] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea0922fsm533023e87.48.2026.12.19.12.19.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 12:19:59 -0800 (PST)
Message-ID: <c6dd0eca-3a18-42c4-a9ed-9cf01b13ff33@linaro.org>
Date: Sat, 19 Dec 2026 22:19:44 +0200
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
Subject: Re: [PATCH 4/9] arm64: dts: qcom: hawi-mtp: Enable camera subsystem
 for Hawi MTP
To: Tyler Baker <tyler.baker@oss.qualcomm.com>,
 Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
 Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261215-hawi-maili-camss-dts-v1-0-7ab989575adb@oss.qualcomm.com>
 <20261215-hawi-maili-camss-dts-v1-4-7ab989575adb@oss.qualcomm.com>
 <20261219011611.77696-1-tyler.baker@oss.qualcomm.com>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261219011611.77696-1-tyler.baker@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/19/26 03:16, Tyler Baker wrote:
> On Tue, Dec 15, 2026, Nihal Kumar Gupta wrote:
>> Enable the camera subsystem on the Hawi MTP along with the S5KJN5 sensor
>> connected to CSIPHY2 through I2C0 CCI1. Add the camera master clock and
> 
> The S5KJN5 on the Hawi MTP is not on CCI, so it fails to probe here.
> It sits on QUP i2c9 (gpio4/gpio5).
> 
>> +&cci0_i2c1 {
>> +	camera@10 {
> 
> This wants to move under &i2c9. At 1 MHz the bus also needs the TLMM
> strong pull-up, "bias-pull-up = <2200>" on the i2c9 data pins, which
> pinctrl-hawi does not describe yet:
> 
> https://lore.kernel.org/r/20261219011332.67049-1-tyler.baker@oss.qualcomm.com
> 
> With both, the sensor probes and streams RAW10 4096x3072 on
> next-20261218.
> 
>> +		clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK2_CLK>;
> 
> Outside streaming, runtime resume of the sensor fails with MCLK2
> stuck off. The MCLK branches need TITAN_TOP powered, but the
> cambistmclkcc node only votes for MMCX and MX. Should it also take
> the camcc TITAN_TOP GDSC as a power domain?
> 

This is a well known problem, the working solutions has been already
presented with no further progress or discussion:

https://lore.kernel.org/linux-clk/20260331140142.892579-1-vladimir.zapolskiy@linaro.org/

Like in the series add ".cc_gdsc = &cam_cc_titan_top_gdsc," to the wanted
camera clock controller.

-- 
Best wishes,
Vladimir
