Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316534;
	b=F8hLHHZCvfiEXr37PHLxuH9EalUg3kHamBDBptNOa4am9rnFFgqQCmerjaP/DJvWWq2x
	 5oMSuh1ReSVi0QJnarND3LZ2c8jf7ulKr3bP/ROQqKL9ZA5iiuAiIxDPzfAptkUvsSBHr
	 Y0GYGbkJaqPPTRCG/Gj1BUUAE/qa1tyFCEz8B5Y1B9pAXMulKjADBriiEPRSIfNQBWJ9x
	 SlzxiPYY4h+S0wynfeZkzIHkJcURWrSR+PoCaH3aVreoeOe+7np0x9sOSLu+/9l5uZK/F
	 rVPJ4e0M08c/oYqKUxLOK7mLbFsOYLSscKQTOa5K5oRbzrDBdEEWzchZ3J2EuU0IpSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316534;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=eaKJMW5czrtyNk+Y7DwUtKuLLjNKrhHtxlBQSUouk8I=;
	b=2GwCyoz5uQ0K6Bzz4/i8ZnzHCAxtJEeXVWBg5QVqU57eEFIljmoGEViMbG4pVkPNqohL
	 DuyaYTTJ9xRAchWqva1Zf9+TDv8j6BO80QL9tsx0lxw14WPAvqz+AvBlCSXhrZIdaXcTP
	 +ZWL5GAZzhygxmNVxWrYe33ihuF9fb7uPcf3k4kgmqkJX2pGhrZjmQvSHXySwinvWgzV3
	 jQrp/YyZYJ/GlOGekIjcnaF5cqmHHnJ/ie35TtGiCcgFsd7z99TIGPaD2TnU6ITvLMCmU
	 VPs/WqoCME9Ad7+aQ/H2ZHK3y9mtYsU4v1ullWvBjNoQ4oNI4kTIHVfli3y5dLuDdDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AZrfmO0A;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37960606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:48:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37960606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AZrfmO0A
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-48e09aa5264so39462f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 08:48:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796316533; x=1796921333; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eaKJMW5czrtyNk+Y7DwUtKuLLjNKrhHtxlBQSUouk8I=;
        b=AZrfmO0AfE57LKkIYbsbI+QJjUX/TAzSQHNtVnu33w9DHqFK04sEashTBZH5U4APUx
         Nc9jvBwhsk0fc3+GDBbmlDAlVIK8tEK7h5NVvZXn6ZQY/Z/5VVg6x9TIKgEbd3WPyPgN
         1yMaHs3rFX+h2FAp9+uODOjAXD/rCuGK0wpXR3SXJrIJbu7gifuXLJnkxf9fiLDp5aPE
         l7lU+uUy9VJsH5m8jpkB2q6Ad1cJb53O2Zt8/PDSNSFIS0lKPsUACDoQDkjxohO3srFb
         3UhsCAFOATRQoo7QiXChkDggyFdSh3k0GwzZRJeYRaRCBAuOzbH3EDgA+C22GrvmWO3r
         YNMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316533; x=1796921333;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eaKJMW5czrtyNk+Y7DwUtKuLLjNKrhHtxlBQSUouk8I=;
        b=A0UH/fDaHVCxiTadeNqrm75+w5WXf2kR1xwbWslzUy6vPBhmMe4HY80m/caLvY4pK/
         lqVw8B3qdgKIiQXKoxrSaZLaxWGKgO776Cjectw512O/ZEi+Hx7OQIv4q3Phe7OeHNTj
         nGsYtkWzZEoofyRUnlZnFdwowbDe8vs8Bku0l8E3X5mMhgT5yO9PSnKH+BnNJ/CscLhh
         Datv+HsyKQIeQrIWUfqtKCIOg/NkCNNzUwjzvr8XakXUheAz9Oa+8zYvhT/UjI5x3BqG
         gZVD+Ewnbmh/zSDFGHuiHbaj1E/EpF34cFLj5lfGZ+Hpra90RqE/vdAUMdZfF4A0nNV6
         mnyw==
X-Forwarded-Encrypted: i=1; AL+hErG5vBc2KST75NUoQgMB1cJkJse6H3N0Z4aNjYLOuKw2fgZMs7482IRCqs28bkP/h6xqYb3FbgSzcNbMG08=@vger.kernel.org
X-Gm-Message-State: APuU4Z+UDXSpRWg/qP0lRKTplE5NSRp+/iF+QpGYNge8Y5i141V7SYXp
	yur20EBwex6uS28CQVTvenYypzY6Z2lqNs8FpoipsxO1pkAhtrrDftiXvLaTplRtGsY=
X-Gm-Gg: AZFdTZciISEWMmWb7/0XaiOtHMIEXy0LHt7QKR5Tvf7LGcKzPwvSeonunr9nwKQLrnt
	Q6a5OQR1DTV5WpaueduLPGnBdIxeF0QjbFuy38i6f5uMGp1Yy0b2rIeGp3zT4NTjLRGq/ngnHPI
	nRQm0qvTuNK6SIk+/3cHExCTjhYDO3By6+h+DLd5wW4+6DOqGwTFaTSw7t3cJGd7Oz/zZtZ8WOb
	1Y5r90LaAzgoNNuMWjNZoM8euSNW7RYnXa4w4IUYTZeFbRYzh8gLFwyjDP4U3CzNnVakGMZi8KN
	VHHaOnQc2491d72CBoRHSLwGGBKIZToXFzOVWRVhR/p7vsV0QPlli1fFU2NpUOwZbUkqN8c3W4U
	f+tY9dz45EiRnNbxqTXF0krqL2yTdSU+K5sy+vXgDaYRcnsKxkqdT0dhPeMrokMGTv72sDGF0Y4
	SV0E0kmGmoHmXIaWP+q4t4hTUdvDfAOtS5ksRy4YrzYElONIMqsL5X2GRKjmzW3IwbirSElHRzf
	hzQlxV4feRlHQwpMjpXWfTip0uOd1D1Ete9tCf6GDxIg63ZUfvYYkw3XDpNRpqLsOdTxurF7ize
	AHXiZTX9QPkH5ee/ZXjLdX5C+M+cUvPf4kYNd2TL
X-Received: by 2002:a05:6000:41d3:b0:48e:d36:77 with SMTP id ffacd0b85a97d-4abaa97737emr84186516f8f.4.1796316532677;
        Thu, 03 Dec 2026 08:48:52 -0800 (PST)
Received: from [192.168.0.167] ([109.76.79.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172f363b8sm192315f8f.22.2026.12.03.08.48.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 08:48:52 -0800 (PST)
Message-ID: <cb5bd749-ddef-4939-ba72-99fb2d438223@linaro.org>
Date: Thu, 3 Dec 2026 16:48:51 +0000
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
Subject: Re: [PATCH v5 1/2] dt-bindings: media: qcom,glymur-camss: Use linear
 CSI ports
To: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
 Bryan O'Donoghue <bod@kernel.org>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-media@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 Suresh Vankadara <svankada@qti.qualcomm.com>,
 Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
References: <20261203-glymur_camss-v5-0-960a6030ca6b@oss.qualcomm.com>
 <20261203-glymur_camss-v5-1-960a6030ca6b@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261203-glymur_camss-v5-1-960a6030ca6b@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 03/12/2026 16:21, Nihal Kumar Gupta wrote:
> Glymur has three CSI2 PHY connections: CSIPHY0, CSIPHY1 and CSIPHY4.
> The binding documented CSIPHY4 as port@3 because the initial driver data
> reused the X1E80100 CSIPHY table, where entry 3 maps to hardware PHY id 4.
> 
> Fix the current v7.4-rc ABI to use linear graph ports 0-2 by replacing
> port@3 with port@2 for the third CSI2 PHY connection. The matching
> Glymur driver data maps port@2 to hardware PHY id 4.
> 
> Fixes: 1e0c8f82d710 ("dt-bindings: media: qcom,glymur-camss: Add Glymur CAMSS")
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
> Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
> ---
>   Documentation/devicetree/bindings/media/qcom,glymur-camss.yaml | 6 +++---
>   1 file changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/Documentation/devicetree/bindings/media/qcom,glymur-camss.yaml b/Documentation/devicetree/bindings/media/qcom,glymur-camss.yaml
> index a0b77edc212319fad69113f3d55ca24f184d4b23..18a38fc4f9025f6b927780f55ed4fab194091c02 100644
> --- a/Documentation/devicetree/bindings/media/qcom,glymur-camss.yaml
> +++ b/Documentation/devicetree/bindings/media/qcom,glymur-camss.yaml
> @@ -109,7 +109,7 @@ properties:
>         CSI input ports.
>   
>       patternProperties:
> -      "^port@[0-3]$":
> +      "^port@[0-2]$":
>           $ref: /schemas/graph.yaml#/$defs/port-base
>           unevaluatedProperties: false
>   
> @@ -288,8 +288,8 @@ examples:
>                       };
>                   };
>   
> -                port@3 {
> -                    reg = <3>;
> +                port@2 {
> +                    reg = <2>;
>                       camss_csiphy4_ep: endpoint {
>                           data-lanes = <1 2 3 4>;
>                           remote-endpoint = <&csiphy4_out>;
> 
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
