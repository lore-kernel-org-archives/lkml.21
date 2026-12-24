Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798108500;
	b=j5KsirilF+7v8DvbakWogs4MtQsW+eudQh9S313hUzWDZV5Izm8K0HL03Cu3BqRaEJXU
	 Rqfd/0zRrsvo3SiE5utkRoAJvaAKKiFNGSk4wTDY8fem3PRgskFWTwtILGtDKp21Dvy8U
	 AbAoartupmLn2fPeuN2omymRU/lKGdNu3FnRu6tNoYHHj/i2IvDxfsjwmd6DbA3es3ROT
	 Wnb9HqnYyMl2335FmNuadzKluXEjT2bwvEXVg8JUs95cqXjh+r9Dhzj3psbF6S7H/DUP0
	 52B0Cgr7lCPtQtnp/ewwslc5G6wP8yILT9MukAqp9DLCQbnUS/iagAsFVAS0eIW9e5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798108500;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=yW+DynLkA/4N0gj89LA7kSbOuSqg/Y9saATKx8chOrg=;
	b=V34opVmW3V4rv7Gr7blGIjO4/GATHWyekU3q/7YG4u8Kj8WVN36HFxxEVBZhssHDMcs7
	 0hyX3dFG/K+oO70rxjGXVnDTLlkzvkMFtCov0m2uz641odP3u0+M1lSyZLjPJ2N5kD1zQ
	 07OLFgs5vNkUWVcuuxdr5vOT8tdxs3ZvIGCEGfJnPGWdAVjWBjJQQAy1pW0vGWNewtHAZ
	 1iyln6XIBXwRS+muqHJf4KUWduVSpgtUA5M6eXsq9nARbIsOVtYFB4kLHlsqUKz4yw/4S
	 ++Jd1stq8legPOibE2uXnJW2R0kBDZEbTsHrssLZ//GfNE4oDQwZw2k2CzKDOqHSt/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rWcokGwi;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1F71606A682
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 10:34:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1F71606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rWcokGwi
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4efdb556955so1350819f8f.3
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 02:34:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798108498; x=1798713298; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yW+DynLkA/4N0gj89LA7kSbOuSqg/Y9saATKx8chOrg=;
        b=rWcokGwiozOPwWmIvZKyrQFDPxGUINiN5+oEV7mkw7f1mLVjz85dB3OttdVC1MKMPa
         sy0vvyQm9YYzKKvfhayGoH101mHtBG6K09HOc3CFLL8+mmHQruL3hGktRVeeH/sY/4DW
         kOGnJmbWijKzv8XA1dNgCifdccqG0+nU0ol6WC+EKUU1BTD/CVNFU1EyoMy3ps0HOr9k
         5DJLs+K9fHVXnR/nezq50JvURfqzo9UGJVRR/QhI9TcTkQ0FhnEbsOyER7VovoZyY6OW
         TGv1AqhnpOhVsmE8LWVtENvFpY78PwI0tjBNOoyR/B5poZtcU8hM2eyi4GEv7lswEuO2
         lYnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798108498; x=1798713298;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yW+DynLkA/4N0gj89LA7kSbOuSqg/Y9saATKx8chOrg=;
        b=bYS9vUeiU90bNoO++z51pt8U8Ftfhit/DpJsA1ljxOykgw4/9/3knPKoY1tz6TUQQY
         bS3G74J6Uu1sn5WpOl/FRPmx4uUolUXYJfLGP748xGZUrzaOx/HlSHGuImgx/AjMcnbl
         yUuCxvXowToKhO27E+kxrn68sLcEuwWOPCDT7CG1LwZgyOI6e6E+h4Q3IJezHBECxI8Y
         q2OKESOvqYmlyuPHwj+Z4zIp1VLAQfgHZFdeWhkMwAsu9DoP1c37n9tSeW6mGEc9fP6a
         +rsb/M5koty8/u13ljgmOrs36Sn92tIDo8QkDcmbMvlFVNzF36GzG80jLn4YoX5UeJtR
         Sjaw==
X-Forwarded-Encrypted: i=1; AL+hErGOSvcavBboMxcgjRZMjBzg7iAy2JnG7Se3b1IRNqth3kAMKOFCloSdbLoWVPwu17+mtOdd7tnJM8tEyb4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFUr6d2nPcEOMfQFtsoselTr9aUwER7ElaRN6iT1SrgGprlG3uh
	I4nGIT5OhFXwTy4SVd26oPj5/6ELeMN/GgxQdLm7kZvDOFnAK0leTtkvfkf8Psvmc9c=
X-Gm-Gg: AZFdTZcsL9n1mzVV9/+5fbxRPZbsH/sEmeyb6DwQKCNBKLlIBjwCFgAdgm9qgqrMFz9
	zUL9pJxQsmvIQvzafugaWrQhxZuDAewtWeiVR8KirqpYJlqOT+9rnDFiaC6CpY4qaQVjuQ3lap2
	+viBg20lOTTF3fDwNGih/Pbnv5Cy2ZgMBKqQa3gSp2BtcIFlGV3KrOEoZ9oqJQg3OF8JmcbiO8V
	hCMexirpKjNyVlZDYtIMLGuxoTjkjpVN39EDWuaGuXJUMQnKH48c0ZWM42ymiBxu+2JX0Jqhptk
	CqhA4/MJ3AxiOGP+6e0EKHDs9SKTNHQy/t4NVi1LG8TmE4pltiaEeldpZGV/KIHsYezmOOAUOsF
	9qVyxCFPWEDBojqzhjV5w3jb248aiuisKEw9tjBc3cjyitrP81g0pOhiWylhWt6o3eF43Si7PrI
	qyyZtmj1GaOr0G4DtH1cZyGHB84aK3lzUzaKU7AeAtfSxZvioAUOqUxgrQfS7wsRznUvBCR3ABW
	2MRvUqQkNB5JW23XKJKJvNnWryAJBSrencviF0KPMeFXrcencZvMFmzp654DczRxcZ6xAjVDRSA
	RlS+5OQs1johcZnBxP4F0MXFrGTWsusAEo6l56gPnltfzWBI0tTfpNGM72VT/nHr
X-Received: by 2002:a05:6000:43d7:b0:4ef:82e:c82a with SMTP id ffacd0b85a97d-4f00ba95d90mr12156382f8f.15.1798108498390;
        Thu, 24 Dec 2026 02:34:58 -0800 (PST)
Received: from [192.168.0.163] ([78.152.199.105])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efce5163f6sm27116605f8f.46.2026.12.24.02.34.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 02:34:57 -0800 (PST)
Message-ID: <6a22119a-4b56-484b-867d-2383bd6b17e4@linaro.org>
Date: Thu, 24 Dec 2026 10:34:57 +0000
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
Subject: Re: [PATCH v2 3/3] arm64: dts: qcom: sdm845: Add CAMSS interconnects
To: emcp@enser.io, Bryan O'Donoghue <bod@kernel.org>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, Robert Foss
 <rfoss@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261224-b4-camss-sdm845-icc-v2-0-eecdfc9d4822@enser.io>
 <20261224-b4-camss-sdm845-icc-v2-3-eecdfc9d4822@enser.io>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261224-b4-camss-sdm845-icc-v2-3-eecdfc9d4822@enser.io>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 24/12/2026 03:22, Erik Peterson via B4 Relay wrote:
> From: Erik Peterson <emcp@enser.io>
> 
> The CAMSS node has no interconnects, so CAMSS cannot vote for the
> bandwidth it uses and capture stalls when the display is off. Add the
> config path, and the two camnoc HF ports and the SF port into DDR.
> 
> Signed-off-by: Erik Peterson <emcp@enser.io>
> ---
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
