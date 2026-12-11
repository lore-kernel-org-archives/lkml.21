Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984288;
	b=Pf+2k2GubrPtC3pH+fHaiiChqfipjnyr6gbBY/Ndi8A8QFzIllm9rMPtB7XrF9FOg6KG
	 /YbbASZUUw7+FgUjEt6Wt2ENIhKkm9M1c+NQTVq5xsyxkca75ah514PviVvkPXqiP7SYG
	 ScWftKYg9Yiq7hmzYhVNbmNxSH3S2xORBfyDO+7tRWrZaUvnl433GyBOmwYdEzMpE7Fnr
	 XWHcQy+1k0uWVl0vK/5/r44/WYejSHNcEddlMXjHM6HgwJKQBnYjYCD1NU2Mii0+qyKTE
	 9yyS9qm/xmNHjtiM2O3SjqQQvUL1zgO3OIg9TEN9HeG92cxxGMeWkEStA4pyGtbUM1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984288;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Yyfk8X7hQAsUD9G+4fe4CzUE4boCyIRsCV8/4Z21Gnc=;
	b=r89n4awoGOPmFSboFQYycFZAgdrdK+q2LdmeUdRJlOZmGf7qFfzzGvyLxPniIwJO6VLv
	 rfd5wwmk8X8L2Ecad7SJxkHqbYd6qxyEpa+SUiYp4WlwBOsFv53fk+BhKTGbNpDcY8FgO
	 elin+MYpI8pW9AUaCc4QChjVZjQTowbAFBZ2S9CrtdhGY9jiBzl3iPOrYpdJ2zzEtKVP+
	 PSHhfd2qgPYFN1aEGOtgXWIqXI8Mu878+0ApWS5ENOwF090N2Img3cWa9quoAlU6djbLj
	 rlDlLiUSnTiGYD1Vz99O5d1D9jJczVhtG8vNiq01wo4QR85VthuOgLaqqGNFilqkHHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=gpmaNV2D;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 623F8606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:18:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 623F8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=gpmaNV2D
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so4662235e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:18:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796984287; x=1797589087; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yyfk8X7hQAsUD9G+4fe4CzUE4boCyIRsCV8/4Z21Gnc=;
        b=gpmaNV2DncLuKJnipBadNbJyV7ZbblDi5SwUiYphpqCRD2WQ9I6zN6bGaHEKhx71DW
         Sw1zBwdRv440aRb6L2l3mTZ0d8wgDiaENf+jY062+iisCQGpy39m+roU62CAVXHvWYrT
         GxtwUBT+Qw5MfyHkugqOQcPBPZjERJzBJc00lKlo+misrkYu8nXJwyt5PBiePtJKptiD
         l8N2lnyrVVm3Aws6/lXQ8yhYHwtn11vDF9JM+a9pVLokVNPdb8+ZqEZZB3QQUAy+OVv8
         zzsFzZjoWycRVbsDJWLL9UHZsv/vm0E1LRsd4Xpn5q+/aYjunZpEw5cu1fJGNDl/RLD2
         tZXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796984287; x=1797589087;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yyfk8X7hQAsUD9G+4fe4CzUE4boCyIRsCV8/4Z21Gnc=;
        b=b6f76sSTx0kYxnkkwSe1KxML/pxYllSjAlKaEm6F5nXa4Hc2GsS2DRis1OOwlhkzBJ
         CbMOWACIOKLBWwXiz6upGzMOstEuKtr1WckcjRwmqLtOOSZF8NHeoZN7VnKW3E9hGBim
         MtJ6n1hJ1xAfUtK96/3tPMkewAplS8LYnUyTuHhP/twfep45g66YGPj19FLILUBGfn4w
         EjcL++oF38tGBfwzB2U3p/ifM8CkfN0CnYl6BSJuMSoKRJTUfevpWLX2yCjEkav49cp1
         gc9B6/V9zz/UKkZkuhfzdJc/eEPCSNbpmM8BErkJ/54Yd2iEFwakxsAk556/P/fxs9tG
         DpAw==
X-Forwarded-Encrypted: i=1; AL+hErF1Y9zAF5mECW8wt1tcL+GsGRsZd/9QPj003VhtRDrROru7zLavWNJcRIHqzlrRp/8UMGM+Q9P6Q/FUFoQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/oDXl8E+PKdmq3uiIzayVu9WW1vH7R7SMuNbg7kczKeyN4fEH+
	EPdQY7xMabKlMlp/fRhs6PeXYaJxIz5nJ5as/yyQSvo2MiOLnjP63uZO8COBUim7Usw=
X-Gm-Gg: AZFdTZeC0OTgsqeVEm5rKbsHPaiY2sjrHaKeJKcAkMdY1WduRIet9stjz/fL3eYQ3Zk
	N2Ez7Mwuz5wELSg5iDxZCCETiK4v+4HQDLjK1TiUEWvra7nsqSAQooSu9SUe1L91TuxHiroXKOv
	ZlN6sBIamvesQXdShBTXi8D1Ix47HbIpYqdSUBYp/+58PeB7v7htcIX7yELb6SFbPnjezMfczIX
	39pWq/ek846ppyQX/WMTeXPwwrp/ffYzg7CS2cDRdDfcqo2vfcCu2HQz4xk4nT/Ayr6eIhgvMPx
	18319a7T+n425yP3vrYq9wqN7JfZYEDpcfh7sO5Yw9wco2Hgi7pPrUrXfFRDajcn6ZzYK0yn7of
	E5zVHmf+AbU9SRxvOURWrzb2GDxrnt5aza2CPFZnaGIV+zNV1/+tUAch/byCYew7E9HKIqM9TWx
	aSAJvJL7xiPRxwAhXxiu6JzuHIVJo0ix9F5Rx1vdgyWhAj+3WlN7needbESyuVZBHPkpEregIvZ
	Vp0X9wakMOUqTJrCm0GLa5YG6otlDzQDU/jIlodkUp1y9SK50eaPIxq3RucEE2nLsovmQzzk4iW
	wRQLGNtydjiD4WBVn94JmBp9I0FnY78pUaHwTDg=
X-Received: by 2002:a05:600c:5007:b0:4a1:88df:8a2a with SMTP id 5b1f17b1804b1-4bc2c93e8dcmr19688155e9.13.1796984286724;
        Fri, 11 Dec 2026 02:18:06 -0800 (PST)
Received: from [10.11.12.111] ([79.115.63.240])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28aeaa8fsm20232735e9.2.2026.12.11.02.18.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 02:18:06 -0800 (PST)
Message-ID: <e054059f-a450-4f4c-a22f-6faec8e49ce5@linaro.org>
Date: Fri, 11 Dec 2026 12:18:03 +0200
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
Subject: Re: [PATCH v4 1/4] mailbox: Allow #mbox-cells = <0> without
 specifying a custom xlate
To: Douglas Anderson <dianders@chromium.org>,
 Jassi Brar <jassisinghbrar@gmail.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
 Joonwon Kang <joonwonkang@google.com>,
 =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>,
 Subhash Jadavani <sjadavani@google.com>, Lucas Wei <lucaswei@google.com>,
 =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
 Brian Norris <briannorris@chromium.org>,
 Peter Griffin <peter.griffin@linaro.org>, linux-kernel@vger.kernel.org
References: <20261211025619.3129204-1-dianders@chromium.org>
 <20261210185604.v4.1.If447263dcf15e73068905eb9c21a9e630f749615@changeid>
Content-Language: en-US
From: Tudor Ambarus <tudor.ambarus@linaro.org>
In-Reply-To: <20261210185604.v4.1.If447263dcf15e73068905eb9c21a9e630f749615@changeid>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit


Reviewed-by: Tudor Ambarus <tudor.ambarus@linaro.org>
