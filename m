Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796727739;
	b=YGVw3Z1YnbPNRpI+f6WEMtJHVUsl/aAaT3yb3Kzb/yTZATIdcu0yF/rmhC1V8qo7w295
	 oggspIULitYtRMuDWU8y+RKl0gtIm+Xph7DJSj6UGABpYTrUMB0PPB88rl45pJT0eNbgg
	 Grjug279Hs+i9O7cSY5yySE3FyzA2/USAOJyOaDH8F2uTOPM3UMVR7E/L1HAlTtBcN90+
	 l3BH1d6jocwfeq7VRbgEp5TrK5FltsaFBLrQtosMkf3E7dJ2nPFcG8vZRqMg5qEMt/IHN
	 usG0nws0QTgje+85+FX2gN4Y46TstmUakNKQ6cw1ClRkVd/XBdmPNWrsNnGU36BjTIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727739;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=H02U1v6PmodZPScGqjbPS44NuNkRnX8Mxm1gAXcmywc=;
	b=rUsGtihNsGBjX7gM5fyLKmirQbL6LQYkwJacNlI0Lw5AT1okQ91wdF7TdfPTd91m8htA
	 Skruyrtd0yQ9ds7LrrZtijPyu0x9AYaknSvi2GyjDPkPMDmssEHr+HbmFSrhVNo8HzDLS
	 KIY3F+1LagNU/rH5tDULJlkA4MoDzBrY9aaJEm/fbCMzMnHRaMsp0qmwfwzq7/jVnDOEW
	 uRPZItyd2mEoUXATWl3vXTeiNUBY3AtZcfheU3LaBmrXv+251buL1f7o5L+XqNeQoMKoX
	 ZCrZI+CtMjPEvFyRzr7mH+w8FhO8a1PJqh+vOaNNz84ZoDKSZOjidbh0mX82nWrPIwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=txAmc7Kp;
	arc=none smtp.remote-ip=209.85.208.177
Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com [209.85.208.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3925606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:02:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3925606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=txAmc7Kp
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3b02bf2d335so1306531fa.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:02:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796727737; x=1797332537; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=H02U1v6PmodZPScGqjbPS44NuNkRnX8Mxm1gAXcmywc=;
        b=txAmc7Kp+vNENPT729V8BL2OpmiCPRbboAwz5eRSS9IT44THqZdyUgrci1PxX+9KAh
         vjeSwolUWW+cEvsn0APb0PKyPOyjI7hJtgj1emTIW/2w+Z6SITZAycpA6wUrV7jV8Q0O
         mfDsTA/a4nXRIRuNWVzvy55g+f3JlX4wUOvqbX/09Lui5TmE6l13Vp2zuWHCPBF4CVCh
         OooveIRGQy+PJEkCMkBG5J+IYDZL9n2iImqCqEbZoHy1y/yyECtYBA+WUNCaFICS1ezM
         c0E5lGO8JArj4l/IXx5iSRFpdWSLpnUCKNDC7RqtNEvz6B6TRKh0TPeOgAA2LU+JD+1B
         Xolw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796727737; x=1797332537;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H02U1v6PmodZPScGqjbPS44NuNkRnX8Mxm1gAXcmywc=;
        b=o4C1+SPlXIgpHN4QRkCpa72riZjckVrpILpZvIhio1WlYHfNja6IqXrPTKGtEkw5/N
         UL39VSolpWDdAp6SISHWT1au7LneFBmDC7N0dN8pph4lJSgUgLUl/ri0PzmKtK6ZvMmW
         xAPU936vv3PBW7Q9L2J/2PJfDYk7nw7XIH2hEhuc4vmD43vHXvZIP/e9kP6MUsyhkXyU
         K2KUQymtpfs/aR5CTss+Fe+i+WwgyQiSeL1CZz4vHNH8nnF0r5ZcTPfIrsKLkWNc9zar
         S5WqTBb77et916BEsFnDY/n2hKEOkCJGSb4iS+OOMyeliPx7/9kjD6Y18JuemXvP7MvI
         SYQw==
X-Forwarded-Encrypted: i=1; AL+hErGE3LbuseIxJs81p3+I7gqNU4ePqAS1CRIhqIU1b27tknrp7hPNNMvtvBtJSeCvZWElyxmmk4ClGaQj/nA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEueh73h3KNkLXBelrOdhJbflByifEag254ugYXhUs8NuyMjiP0
	qBEAm+NzIjhq3yG5pHfOGGseOrd921rRDiERJNULgCpzQ8nswV8+M/r4DlCc17ghN4E=
X-Gm-Gg: AZFdTZdp8/qP4kHnEpmowzcSSgqWkjoOCpmSSg3m1KlYaDRqloFzgu8oHM2hWnHzq/I
	Mbrm347WmnLHqGyOqj7jSf2M1fhctfu7EKIXsImUBXQ8sNRFsxNnwMaa/d8jSk53wx1w+Pv6Fvd
	MiQrPwOoqrme3VRR1GItveDNFPQrszONUVNfkdI7qM8cbKqzhTP0wV0M4FwOlN6DWTJaggHvUtF
	uc4pQ14OlksQw3JJ5p01m5uoEuo4iQAWYHVwEmSMK1Gw6HRmyWYvXKYM84UuoZqIbnlI1elktsw
	FU/Kc28GvGZe9yuoBjyQEEtsnloP8cYvg6abvbuU1cc6V+BoBzvmd+Hj5vWpMbR79vR7vjWbK34
	NdsT0kTEJNxNfWMkKvozDsGyjAWQxvZnqXzMJIuUTOaU4CqfGlu/+y6fqdbfvsPADk1qODZRJEh
	XK/h9yghY1pZRdCU+SioxhVjsv8jjp192VM/0FyZPgur1Sbbap2Yde6QRqOL/YfBsut/XpWHL1S
	o0/awuOVeqspLA34sv5aClr8KCpF5B/9HgGGJ6CzpCK3DFikvIQOyFdrmdpkksK4ZWZA+rM1zXt
	kRWHAJQW2kSKeDup4+pjNW7JM3N10AfzqJHxPd8jSTtIsnylJiM46kC9J3nrc4iMLIt0786jfCl
	BZ0GM1g==
X-Received: by 2002:a05:6512:440b:b0:5c3:99ad:64cf with SMTP id 2adb3069b0e04-5c399ad678amr1876167e87.6.1796727736889;
        Tue, 08 Dec 2026 03:02:16 -0800 (PST)
Received: from [192.168.1.100] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c39c81a77dsm1580161e87.53.2026.12.08.03.02.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 03:02:16 -0800 (PST)
Message-ID: <9fdb3caa-7b8d-4c37-b45e-4f09dfb9e570@linaro.org>
Date: Tue, 8 Dec 2026 13:02:15 +0200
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
Subject: Re: [PATCH v3 3/6] arm64: dts: qcom: glymur: Add camera MCLK pinctrl
To: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, Suresh Vankadara <svankada@qti.qualcomm.com>,
 Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
References: <20261208-glymur_camss_dts-v3-0-29cfeb218683@oss.qualcomm.com>
 <20261208-glymur_camss_dts-v3-3-29cfeb218683@oss.qualcomm.com>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261208-glymur_camss_dts-v3-3-29cfeb218683@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/8/26 11:03, Nihal Kumar Gupta wrote:
> Add pinctrl definitions for camera master clock pins on Glymur.
> 
> Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>

Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>

-- 
Best wishes,
Vladimir
