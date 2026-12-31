Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798717225;
	b=JXtv4dZBBuCB/SM1kULxnk8pEoRja80v46MJbXs/6t/CRTErZcXtJwm2XFg9ZB74PJgr
	 /oQSAKw0eXyLSFAdlylFME23+wbPjMEhbfuZkeJIczsRCRMxiDQovwaXS9s4M96mEcXkv
	 LaHnCmxl0unQ2HRoaN/9M26395JQYBRGQqLofkHV8mhSR5aNRtbdrPkX+bcHIE1HomhS4
	 PDDyTM9x1zWDmxQsKpU6vcMQBRWwrxPNdtoGY8gNaDYec/J2zYuqvts9PsKvmdPHcGugj
	 FMx3VJ1Le8iR92XgQVF4FQA4TOzxfQJOch4LP+0j4c09AJcKqCg/pt8X0cWosLQd+lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798717225;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=+2A5aCM3tEpY1dPigam4cpe7UEz1ntPJEUDwarV5mkI=;
	b=auOZW0hqZ0PMNSvmRI5mvgQXluBqgCIRf3L0IbzlPjyl6KZdPyDj8QWk8gnm5V+QWd0x
	 8xta7HioEGY3n1L+9JdxA6Esrv7XvcPhJQ4OT3lmSySYC40xbhbtoD8iq4jKi8UZGt5UQ
	 QD/B+QaYR+97IcTHAsknz6FfyvzV70B1XGCXaJMq15f/qt/xKkquamnu49TaJjH1I9rqb
	 k4+0hy7ewHVyeKAZLCebOg8E4DpjjqnCFC3zCvYywyOCGK+9tZms0/Uv3aiorQdF1DyZI
	 hH1Bjd25gLw8BKncsyy5kUP++lQkazkCFFBD/WesNi1ZfgQUVYCHpssT3ooJRUKkJVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="Mgj/jkdi";
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F05A7606A687
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 11:40:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F05A7606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Mgj/jkdi
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bf48982fa0so3542075e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 03:40:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798717223; x=1799322023; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+2A5aCM3tEpY1dPigam4cpe7UEz1ntPJEUDwarV5mkI=;
        b=Mgj/jkdiTNYRNjxBJsSle87D+3EMdxEUmlF+k8Sk1fqylgrfVdoY8Sy3VvuG0OdXyI
         PonBeUlJjmJMPZ5pgnyegW6KGtMZ7zn2RbDohoILQUS73Lp0sFaidvALy1CXLGZTGUpx
         IkOLwdC97pfQ1+8MsN1Lqt3vtxspznw1WWLVdqIwOd/c2/XPsn4nrxyE2aYzEr5E5QYm
         dxjS/v9Mvjd3LGmimO1/YcIkAs9XzEVBUV7HLzy2MDjU624uVJRgn57l2M+zBFQQd36E
         WgPrVVSUYdVcSQf0Ka6ZM0yo+bgP5R8uyzOYgYQhEI0nmCQrpA8BF1P7g5+HBUCnH+LJ
         ORNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798717223; x=1799322023;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+2A5aCM3tEpY1dPigam4cpe7UEz1ntPJEUDwarV5mkI=;
        b=ozHA2G/5FtTQHMUgAokOfZrAE68SGq57A1NryG/WafdES2rwvPYiQ0Xgqjb/XzwuFw
         7jF9d0kfEskff+f7ZFzA1KNyA3j8OzP0odhbJ8dlhA8U5IuiqD/WcBFiedHHxrOjfXAV
         R6pKRPuIsQgtIuZ/tqf2vZcbvoneZhCpuTk9nNwnoOXIDCI7+R34dhk4SUiKPZoxcy34
         m+26DGQDsV/TNxScGAkjDeTo14i1Zhzj2aADIVQRZ09d80+Y8pF17z9Qvkv+MEiqpc30
         mCbBHUztwWizR142AC/39KKztN5HQ04N1J+2MrTcADPTixfhpr7KqQEpQOO2C3+RVF5L
         Xw3w==
X-Forwarded-Encrypted: i=1; AL+hErFYMn8zMFjaBjiX2BT84nhKEqxzlDU7CXRY41uyINW2rzGIVqEkx7Pml4qQs0I8PRtdOkLk3/ujYyQ6kRo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHMpzlMFCsF58GJso3Q4UZyFBGvkkkvp7Pet1oepPTw28ybxlyw
	DneEq+ZIJwUs7CpmvJXOSw08Ntbrrdy8nhA/Yhl7/xwN8U2wuN7aVeXpnIsoYX0pP80=
X-Gm-Gg: AZFdTZfnYVq7tVQ+ibFj2k340tqLIAZc7i1YesP5Ylw/osouFaRxDPzSi19SBoHdbz1
	P91UzI6IMKw3eAu6LvLJkgOIvc+XknGAbCAmb2K50D64nKA2F5O06vO6jtFiapU8FHRK96e+/3S
	LrJIO6fjHjrm+8RyP/hNxhSyqonFcYsmM0LKV0VMO6+s4EpX5H2Q9hBdD3TUSvL2P1x2FT6/QNQ
	ID4CLq5uSzTEWFaQt/rYLyk/TyFRc5K7AGUQVuOOYCSKqdiD2OxRUevO8Fk7Pn1uL6KAmY6aPFx
	XBNoU9v/ROQ+Py+IgnQ/keb4kwZZOYdwOf7iCF6qOn4JtON9/1ZMrrmxfP991GjvZaU+0U0VrG/
	YG99halFvpxhcSuPcvetzCQX2arOCV0GAyDr9KzFRzMfcGEvIVK6mmRkFtlKAR33w3uQDPGKC/5
	BcaKcqnr0k7V6EKygQud2mUwdRWL4sQjnJZlD5rGpOhdy+6Vb44nFoZuJzBWTtEKqxmGLiGd+pW
	aN8iewxP+CfMZTfZm3eB45GOHOooScDoikM+B9B0K1VAxOVP+igd7F+B16JYD6GoWFRDzIujqjR
	p4ZJX9ynvp0b16mES+mvzXrzDK10FIxeZEdgUNlPgS+vwjrC8NmbiQxSYpsZ
X-Received: by 2002:a05:600c:3489:b0:4bd:99cb:5dbc with SMTP id 5b1f17b1804b1-4bdcf85be6dmr455258255e9.4.1798717223341;
        Thu, 31 Dec 2026 03:40:23 -0800 (PST)
Received: from [192.168.0.167] ([51.37.66.79])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm1097558945e9.3.2026.12.31.03.40.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 03:40:22 -0800 (PST)
Message-ID: <89992d68-53a5-40c9-a2bd-2bc57e9d9963@linaro.org>
Date: Thu, 31 Dec 2026 11:40:21 +0000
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
Subject: Re: [PATCH 6/9] media: qcom: camss: vfe-vbif: Add support for
 settings for vbif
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
 <-aFlW6-YZzG98WaK8a8ZLDVaAggt1RP3UrKg2_GkC6pZ8eLSDKzdq5Q5aYNicMgeQ_5IVOmwW1MqKY7cGLwreA==@protonmail.internalid>
 <20261222-msm8952-camss-support-v1-6-a709c141d393@mainlining.org>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261222-msm8952-camss-support-v1-6-a709c141d393@mainlining.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 22/12/2026 08:16, Muzaffer Kadir via B4 Relay wrote:
> From: Muzaffer Kadir<muzafferkadir@mainlining.org>
> 
> VBIF settings are different on MSM8939 and MSM8952. Convert
> VBIF settings to be specified by soc specific vfe resources struct.
> 
> Signed-off-by: Muzaffer Kadir<muzafferkadir@mainlining.org>
> ---

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
