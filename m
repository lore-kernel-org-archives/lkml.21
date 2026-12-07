Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646664;
	b=fKQ4qA3/qvG5UfNDP0xb94nR6LVXnxSVj7+eKMLDNQpKghwE/11fqfqUx25M35r/UkIh
	 Z8nIbCBXmDwqA9zr5oXlFVCUKwrWHFm34blY8unWm8FUPlXVO9dvOKZVnp5vIfWGXJMDa
	 I+sDRdT1a6tvfu6KONspHpTpqNCmuoJ8FfeXB8Ygak3eLSjpt1jz85HoXJS/3olWE4yMh
	 LPNAEn+0UIKtSpi+VX7gdlIRoX4pkD7VNKV1mTMp9H60Xchc5lsqFjLtKtSZnEO5zkpWk
	 wRp1n2sEDPQDj/m9Vjv5NTvVjzULr+nQi2PoEwx0EHPDipsG8hGbcAhuwUH7AOjet7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646664;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=cZgWzkKfzYTS/VE6TSNrQcO+Ai5N/w9w7gbZfOmEFlM=;
	b=ykEku0yx2AICEPISf9Ic5CP0JNCIxjHVDGSfVpHPoTWclwjjKP9Kvr8Bx4lW8EmpaeJz
	 Y6pfhNdlQobjjjKn0Qz3FbJeJ89BaVmbZXjBHMyLqizj3p3TwMfGP+2BXTgYjA3KoFAAX
	 ypnXp1vOLblnF0k6HcmKApkitTqEAt9XBN1n69hL2v0ljvkrsuWfClme9wux0uKuEWiN+
	 KgYlgGYCS0bPQEcDSWKbtkDlJ5c8QeY5LNAnmyTdAIvmWNI/dzm84S6c4MadMUMdmJPQg
	 vcVR8buocgCXYyYuY2w4zIZP5bSYyYMnf37RoBKnrn4DLgSBPzlE1aoL6Ky3cNS/9Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fKdCpEKz;
	arc=none smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7ECF606A696
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 12:31:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7ECF606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fKdCpEKz
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c39f4c0791so68372e87.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 04:31:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796646662; x=1797251462; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cZgWzkKfzYTS/VE6TSNrQcO+Ai5N/w9w7gbZfOmEFlM=;
        b=fKdCpEKz5cgzWATDX5trlZeAAly7opdN83XXHwOEoMpZ5W00F5jwWnzx1nBv6elblI
         qpnyTqW+H/SBl3jRo7meAz9hnzFyJe8sCtUJNTinAHC2+3TuAxcrwPhszmxRD9MHZffP
         wloMEDu6zS7Qi5AoqGWeQG8pBhXfK31KM+WHbPJqQ30Y1JeiAQaF6LkD2d7hHCX6O2YS
         RIbr8Afy3Kg67gHI56VobIw1SOsUoxQNG/iQfUk5NXY/sRU2AlwV83znI/by8Qm98BCV
         le/Aw5LSXknScbUR8I+p1GqKhL3TjUe93ulYYI//i6MKuZoDpwyw3QJTO33xfbQHvL6+
         XJ/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796646662; x=1797251462;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cZgWzkKfzYTS/VE6TSNrQcO+Ai5N/w9w7gbZfOmEFlM=;
        b=XIL7+YsW1cEFfQs0t7Y/TMqsby87X68w4AQ09252Z11ZFO1QXjo71ymYQIxCjq8Pm+
         aG58Hf0GCJhrGptV9LyMm/8Hil2p+CnPhXEpqKtaTREe1MUyp41D3yAMs6aWNpEk5ebc
         oaT5/IbSLB7jyGAti1gU1rvdF29/gwXKXzkNpoN80AGIYX/c3fCpFws2z3VxXsFx4xcL
         KCtGT08TBi0wLXNWUkOpYwqX2VdHvWTavFFEWrF5eVU3zi3LWIVVqOvCrf6OWwFGMYZJ
         UYh26CNWLrw2+it0N1NbL3Ho8o3Ds+4zLjmMiut+Otrm8P0JDDkVx0uDhR2IJ5hm5sDB
         jo2g==
X-Forwarded-Encrypted: i=1; AL+hErE15SuYnQXH1O/V+I+Nu77agebL07QmN530HxuFaUWVkVd/i2Woizkvt9ic6iK5kzLjJDX2INV8OQptK5k=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6VZ6KXBxoqAgGT8MQLblsFrsn3R1CTdz10FFbRVRVs2Dr0w+V
	Cp8YE9d/5Mc9ewYQLi6CMQCcllXe4TzVu+9I8Dr8hiMo9tSxKcjiq48fXZC1bOPWEvc=
X-Gm-Gg: AZFdTZdkh4rpqHEL+GaoCFLMqmUL0nuInWOoOvKKsOxEG6Kf3XNDRlxGiirL9uu703D
	Gdl1V9nLcL6ylYjvZ3TuddZho40kPKWYzyaEwU7GLzZpVnaLaVapqilVJFyuZHuSCfqTUe9rgjV
	xy206R6KXmiY9SzUxkRiSDa8KTmyj5AdKhlcaxnkyFiLcxQExfrjGVT8JAzhFAWxTeQbfE8zy36
	FKQXcpPrEhDiiEGBCPRAjR7o+TJZy3ltopLRItTvVVlUxxC1Sl9ghvFc9E/TrD8vZomSrY+woWY
	cgrDzkjjWOQo+OzLjZ5ROiKtbybm3KEXIFzKr/YBknb5jTyJTwneM/FyXCrPibBJ9d2m+RNJ14G
	01xMnt7Jc1RcgjGxm2llMzHOyVWD+D14g2q5Q5n4kvBS6ydebeva6mljcin/VV94fBz8sbH+BLy
	UQF3FnESq7ZUdSsZbG1CPqj8dUamdO+4/jXap8T/usclHq6RdxFzpB/wC2jJHlB9ogz6EnvuAZU
	A6pLmnZlUf+/7giGn8OIlaJeEa6MetsIALkF0yiRNTYfwhs8f+Dtwm/xShrj8VieMuCCGOy4k1S
	5pUi0sRMeykcCpIaxBRHQe8HgUnO0euFJiBI/nuGgSLFkozhkqdJ72OK68uuEE0/uPIIigWoCOE
	l0PustQ==
X-Received: by 2002:a05:6512:440b:b0:5c3:99ad:64cf with SMTP id 2adb3069b0e04-5c399ad678amr1032905e87.6.1796646662023;
        Mon, 07 Dec 2026 04:31:02 -0800 (PST)
Received: from [192.168.1.100] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3a58fa29fsm214792e87.29.2026.12.07.04.31.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:31:00 -0800 (PST)
Message-ID: <76185278-a5f4-4914-9717-1f0a2f6fc61a@linaro.org>
Date: Mon, 7 Dec 2026 14:31:00 +0200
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
Subject: Re: [PATCH 1/2] dt-bindings: i2c: qcom-cci: document qcom,sc8180x-cci
To: robertijtsma@gmail.com, Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
 Wolfram Sang <wsa+renesas@sang-engineering.com>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261207-sc8180x-cci-v1-0-ecab520a9597@gmail.com>
 <20261207-sc8180x-cci-v1-1-ecab520a9597@gmail.com>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261207-sc8180x-cci-v1-1-ecab520a9597@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/7/26 09:50, Robert Ijtsma via B4 Relay wrote:
> From: Robert Ijtsma <robertijtsma@gmail.com>
> 
> Document the Qualcomm SC8180X Camera Control Interface (CCI) v2
> compatible with qcom,msm8996-cci as fallback.
> 
> Like SM6150 and SM8550, camcc-sc8180x wires the internal RCG parents of
> the CPAS AHB and CCI branch clocks in the clock controller driver, so
> the node consumes the three leaf clocks (camnoc_axi, cpas_ahb, and cci).
> 
> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>

Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>

-- 
Best wishes,
Vladimir
