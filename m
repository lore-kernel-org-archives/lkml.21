Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798717482;
	b=YEo335kCTNcoXJvV76wJ0ig5PcwJX8FAGJY1PR1QPRl6fPRXTaKlWYOGoECVR/bwMJaW
	 DZ5RkVF4b0LKaiZmCK10bcKE/Csgn5+6phDG/TfnS2kBIwsBGWNhDy/690PWdWzp/QKNa
	 nXY2RQfNh+a213tFqKM04cnnB7TzLHymCeexnK4W9AVo95mp9TERJRYYqSmwNhXj2+VqO
	 VfIe4O6OSRrpvUWu6RQgwjwzY2ZyhAvg5CXHfK97flSNISSlPKHxFRxOj1bfULIUKasCN
	 nMoe0ngtqSVW0GeF5ydyrsBSsIkah20nyBfqOrpafOd5afDcjbqJGmdkJx6wFTeIF/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798717482;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=gIbps/TL+AeQBLF4bLgCNbYqO0Ww8X4smUTeAM80XqU=;
	b=2tHjv92VzOf/efvoFyo/ragWk4H4Hw2L6KuVdVLmwUuraDuHgh+8Jv6qxiy2SKzPXUxk
	 UqDMYOwEDkSaNA2u5aiMF1QJY5cg1kT6mGTsAkmdFezrQLg7BrNA/rVeMc1eBzj8v3f5I
	 O23YnpsdFRXdDTczGOCGspf3KuAuFRbG9wD9Ks1y6BHf2uh38nlP502CnFAx0SgWiQAUF
	 1HIlDfOrevIFDq6Rrcaj8wQ8dvRFP+Fyp3KNtVObQpI/gRGhCyyGFrFEuFzFctmQGxqht
	 iQNslwQoExGTa1WlDqI7LhBowf49SjaPw7FzjHgDR3Mb8vjPq07DlJFf7QL9gP+GRBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=L8pIZMDw;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24B8B606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 11:44:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24B8B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=L8pIZMDw
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4eff4679153so6859410f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 03:44:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798717480; x=1799322280; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gIbps/TL+AeQBLF4bLgCNbYqO0Ww8X4smUTeAM80XqU=;
        b=L8pIZMDwW5qwEtBGk5kK83DFRO3Wc63TFLN2ctz7Ktg4/htdLOs/Rz+M8ADcbFtHrD
         jCkDGbgbrnuD70meVAXhK39WV7ethLpzv7X1unGpdqtIZBJ1D9teYCgXvh9X5agXl94G
         /YpHA9Nn/wGaWbwGS+jjUKBxwY9svNxZLvw6NgIN8Bft+gRjOh5Zy9f1ghBaxrN12bME
         StW7iG+hmRYNpeABLPq6/7CxDuGbNNes8NI1FOt1KDGrViBpRQYikbvP7Qq2T22Wnv5f
         GyT3yI5e5VmgWmFUFFUrqKuYULubWnjBo2aR5L5JIqxBNBbGnTUyp1Iori6A5uS02QJm
         U/nA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798717480; x=1799322280;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gIbps/TL+AeQBLF4bLgCNbYqO0Ww8X4smUTeAM80XqU=;
        b=gVtZZFZHpdlMN0yl6gH7nSVgjKMutE8kmI7HTTp3hWWQzMey6X0cMbJ6fbgwKAhcUw
         aG06snho44JO2W6LcGDJ40qeSVyDW0iYuWJxu+PBIXALVs145qMJYJ6Kl+7wkB/mtXTm
         QeQSMlqwxydHcU/osWJjN5ZAq7VhnC/eMhSR/KkSZaXwq7J0C2a83oo2vZ2KjrFrAspj
         +ATBfW5biVl63hsbHPabKGfBdfSAejXuD6OQM8OPB4IUPSwjf7gN6k4JacRDP0Enit2r
         yig3+a2B6RGDxGvcuGRkMpz5oVE2sWdW2RuxWAD+j9Mda3+FytF6yK0M2Ov9lAJOCX5k
         mt8w==
X-Forwarded-Encrypted: i=1; AL+hErHmpVQZH23PqTAa+PsirhTcoJaxJStZOyd81d3M9owJMVrbFpJoRU0gW//62AGFg5Yx82YhPw+5XNej1aM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHCCGVNuubUo/q3kHpVeedNRdfM8s3e35sE/xF2/WJcANBMKWM
	KexyCjh8gnqPqyT+oO2Su+tlEDEYsA9WM5yzYaHsDKiKlXMwtQCNc5ORL6T71wb8vwY=
X-Gm-Gg: AZFdTZciSJCzWTLWFfLVnZJZG+wqW7jpqjKo7wWCIp4sWdCNs8hEo1rk25eadsKkw8r
	p+5Do/v6g7fA2yLKXmEagu+0KGDpt7eSSXEYQQeOTh2HsKJKbX7WZtYE9b8MWrGQktPCxFyz3F+
	+ErDXRFRfSvEiUU77eaOKMiNkclXba/A4G0TxBHChldhFxsws8T3JieRDl5VZJfKiexNo+kw/1h
	EYuQnyxdRTOoXL+whJzQipxL1C2nh7xH32MFOe4M+E99jjZpck0ygkwD4ksVADS0IDcSFBXz9gv
	ZJiLe4K87PQYpoDn8pG64nlJ0dKiq7oZ7iHn/oX3v9iAWblK/Woi8x9ZU4qX0IPZJ1Ve3NmLY86
	evjSAd5ASujqlIiAnZ9W9YgoFvXbe5u8fjgj/w1Wq+sipb2H7mi4oLCzzOSLnaI7HPsk9aBc/vq
	e+zLw5QoO1mWh32HoVcxDvAC0Ylk2wF8ZlR9jyORUag/10RsyI1tQEoobFDN9kLJQ9iWOysnCjZ
	x4xBkSEUJUclctsVpYETCjUjUeJAZthYS+D7nGRKd7KA8JEXakEbIVhn51JQ8VCkdPJ8wvJMfgG
	fgBPwD902Y38LwfQCv96f9d0hjI4Eb19nq4j5ABSIWCIvrHgEpN358IGvXAo
X-Received: by 2002:a05:600c:83c8:b0:4bd:c650:f6c4 with SMTP id 5b1f17b1804b1-4bdcf8c6e6bmr469381875e9.14.1798717480586;
        Thu, 31 Dec 2026 03:44:40 -0800 (PST)
Received: from [192.168.0.167] ([51.37.66.79])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f96d9sm1194797265e9.8.2026.12.31.03.44.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 03:44:40 -0800 (PST)
Message-ID: <5d9f4c22-0cd9-4799-a1d3-e11bd7d93651@linaro.org>
Date: Thu, 31 Dec 2026 11:44:38 +0000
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
Subject: Re: [PATCH 2/9] dt-bindings: media: camss: Add MSM8952 Camss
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
 <h8PbtSc1ZwqtXFtfi0Urwtwkp-9dOnJlofH-DF7_ePMV9aactMVO1c21MpQYFyUs1cSSP1XN8zOlXMMwAgOLFg==@protonmail.internalid>
 <20261222-msm8952-camss-support-v1-2-a709c141d393@mainlining.org>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261222-msm8952-camss-support-v1-2-a709c141d393@mainlining.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 22/12/2026 08:16, Muzaffer Kadir via B4 Relay wrote:
> From: Muzaffer Kadir <muzafferkadir@mainlining.org>
> 
> Add bindings for qcom,msm8952-camss in order to support the camera
> subsystem for MSM8952.
> 
> Signed-off-by: Muzaffer Kadir <muzafferkadir@mainlining.org>
> ---
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
