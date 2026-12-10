Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914588;
	b=3fa0h2gDPqIWM9SV+7PrfTERUX2i14k1lDWL9U0/lmaRMEbeWcJU53L48Sh+f1gwmyvU
	 L0ritlrLuEj3uC4HtEBfVhX+Kpxbq9UFCm7q3bQZAk7CQH8sEOrQn52xMxMus7Hv2LpXA
	 cRmvi9KOlH9UA2xqZNlTO8Dp0qVBULfTSZOckQ2TuQr4y94CnSzt6QBFubrYkVy/FdFOj
	 7XuhW/Mlcdxaj9/FqhSw8qoOpaURj6GsKiqExCu584wX5b3KAn8DHUvR4qBasEe68zHqW
	 577lfxlWCqi/pgZrR0JH3RW9dz90xWw6hTKhq5G7yke34UEDeRmbkoj69HSLzjHU78A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=VVl8QA7k/0Q63+EIbiSXCtERYZ2097UCtEIH+dMRaDY=;
	b=UvrisJl0We49vuBH2INPSWyNsPxw31Y3RrT10MWtkQniRtoCwjm6VkN4Oz7xRn2RgxaV
	 TiFsqqa7RKn/hOkxK4YFSw0RCl6LgCgR//d3uGyy/Zzo6cnEdxWuX09W8uTkSqckL+0dj
	 Zxvwo0ArG+zRHFoVCHi1n5dR0G27H8EJH16r4Xh+UE13i3kAdY/hwfOM5hTBFcci5DAEQ
	 UfFdF7RpefVjQLZ+Sb4biCnONXvDDTb6zX0bys961bz8xWxk7gxhHax3TVeX3q4uCA7ap
	 aERIZkfXR+mcspCaaHdsPnytyhQJAC4bjaC4ZxKG1nMa3g+BKfB7eOA2bR+RQIBJp+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ARSfWveS;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1F1F606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:56:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1F1F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ARSfWveS
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-48e47347279so1384692f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:56:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796914586; x=1797519386; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VVl8QA7k/0Q63+EIbiSXCtERYZ2097UCtEIH+dMRaDY=;
        b=ARSfWveSHjNr5De4kKYSTb0ZM1vQKHliGMtR4RRXmGWniUXzH7PDxFEShF043zHY5n
         /HA6ozs2QsgEoMabrJfDzJPU8zE1e5O6bMcwgSc3gS6Ven+chUU9gHCqnUKVX2NqviPC
         f73C/VSeUXS23I/FT/RfRkif2/IY2HdOCHLaMcXPCt7b3i2ehXEvGY6X/mqhG78tSupK
         Q9BFTtyYE/dgL7ZgUN53Es9dxVPr5a0CofKhldMbwpFVNMKaOGgvbTy+LjAxAEE4QPYl
         w7GYbhMIfZpOgjVg/SiUPilPfSc0pJcPu+nTsL9S6bHk8tEAK0oIDJ1jSxHQIqCfIADn
         jcaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914586; x=1797519386;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VVl8QA7k/0Q63+EIbiSXCtERYZ2097UCtEIH+dMRaDY=;
        b=D8zzai5CjjEpig/3H5TOB8Yy21dPAJpYIj90VDEL6fNm72scYqkw6YRb7X8HOsrfqB
         wf+zTySplyXz/MOanJLHyTD2J+DGJB/rGw93SpAWKoMMCWSmCR2NsT/ixaEOayKQ/1Mq
         NbPX8JMa13NbpKAPjuWmMwjxg4LIkscs1ix6TThyCc++f6hxeuZEaD+PKytrpOPCyA2L
         QWPg8DtMPx39w6hNndACqvvE5AwwpZRd5WVMDrC0FqSDXl0tCYNmUP96S8qpy6xf91cZ
         XdFkxBW9QhnMuwLOI26nHnjTkSVfiDQ/nmGic8Zx2b9YGm4SIEfHtAsT+W7g3LsUEEKV
         Tflg==
X-Forwarded-Encrypted: i=1; AL+hErE85/2l7myxg3fz7lWo0YzSUd7f3biwPV2TBuzQ9du1ag+Wc9jk2oe84MeDSIt/4cxc8WrrsbhQ9aLHKPg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8OGHXO4v6aMP5ArRsyl+z0Dar7l00VGN+/g7J5s+9QsbgsDzEg
	mImf+IXdDKNMGFlIAgu7NSl7KaWed6Ds4oR65iNdn5naGZNCY1519o99gZTs4hZilLQ=
X-Gm-Gg: AZFdTZcEbFNzlKlwWwD8KZLq5x8LXbkou0SXTxuczFTP8nqGO/JqRJx5OE3BTY+lZg1
	yeFv9g+i/DJcZLGSED8JkglUKaWmJzVtxe9O56bVWNFPjZpj8/jImELZsZ1VZ/bM9n4LoQbx4jX
	ynHFJE0spyCy50AZQ9GIdxRoCo2CA9J3Gw1iaQ8uK85Nm4aYaZV1+BAHslVmSdlQVsFa8c/Ud+1
	W3HI7yk2kKJHYrlVgtnAXO0Kjfa0ypQgKFx86RYQHfa1qiJUeWFKrm9cRZNu28IdWG+1tTTxUys
	MszOqtIwAaXtW/e9bDiplsAAAwHg61fROrko4ewL75O56VAn+tIkm2tIgPBZALEKww5o7NxtwT1
	oOHp7srHNs8jcaB/Q8h/e462COqx3HSx1VBdCXweehqTijSMckWqzTvh6uI4zFvtqwxh+T1r5ae
	dtI+d5H5t0ZebkYwIIKvIxC7K0NFWmtKQjRVqeOcX9H1m0xV0pQsfmrCgdzVUE0h9XxFruM9KD9
	bfepDgfN2n2SHEgOVvu5djvSNj2GuFzWeapHGra/Sgs7yWRSmGE+SJkCDtdq443jFW25Ypjkmrc
	r+1+NYCjvxpUPviUywYwFU+WHY/JUJ7JSCCn+6rZythBkGhA99Y=
X-Received: by 2002:a05:600c:8b01:b0:4bc:aa2:3079 with SMTP id 5b1f17b1804b1-4bc0ec703c4mr120230725e9.0.1796914585835;
        Thu, 10 Dec 2026 06:56:25 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a019dfdsm72306135e9.8.2026.12.10.06.56.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:56:25 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Thu, 10 Dec 2026 15:56:19 +0100
Subject: [PATCH 2/2] arm64: defconfig: enable the MAX34417 Power
 Accumulator driver
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-topic-sm8650-deckard-iio-max34417-v1-2-602e53b62f57@linaro.org>
References: <20261210-topic-sm8650-deckard-iio-max34417-v1-0-602e53b62f57@linaro.org>
In-Reply-To: <20261210-topic-sm8650-deckard-iio-max34417-v1-0-602e53b62f57@linaro.org>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Neil Armstrong <neil.armstrong@linaro.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=674;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=UmvqhXKtlAEgE4Mmzgx+igq/glb91XJLa10S/bkgLyU=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrGr2XBuk4hY0z/X6f/RSS1J7KKsBotsmwI4E7TvGV
 bP+/kXuJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxq9lwAKCRB33NvayMhJ0S7pEA
 CSlkzFiXSCTqd8o6Hl7FJar3LyI9j7J8EJGR2+jd/YIHGpVDu2zqb3UKNjcLrBdH9hMxTP691vJDhj
 gYF+X7bqHJNrcxEb3L/Luy9+ftjdhyFfg3/d9t4qyr7nYrOahsWsn3Li0+kkkNPLIHoSj98nG+3pZB
 egJzQOBZ/zEwL5JkeOicS1WjwZPfhPs52UQH23vpwMCRYLdt1Q2KNFzq9Fo4ryQ8uvRP9DkHisuZli
 xGgrIhIgqOWJoXFI8PNsMj7DSopx4p1gxWRZ42HWmN0/Dbt4LadgWqxJTXOMoqBM553sRndvsE0Iq/
 qaF/+sOlrAJx/n44r6UO0vJq/MDPXzNs2ROqCFh4JB6kd2tcN+qoYGNIv0pmoC1WVQU7TJNRHR2hLs
 /KrqtH0oKWZ80PTbJ0pSQ8dzSU4KydfUDqnmDhPsIBIYdYPg67PnhxyePjjgvdq4Q4FVU/HmLFSsw1
 zJUu5SHpewBvnN9RL27sMK37LvZiM9GktkFxPnalxtyiLOypFOoI7dNAzTrfvp5sUsu6c7N9gPFXwt
 b2ozB0XLN0212u97UNNE37yu0jTXnB+K0mhBEFFDCYYbY4TESp+m96d9RQV/iXTmYhJqlB1rlprSsC
 B1ReSs3j1KCH32X5K4CzsUe4BLoOkEFK7pacKc7SzUFJsBK4sJdy9v+cKrmw==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

Enable the MAX34417 Power Accumulator as module being used on
the Valve Deckard headset to monitor the system power rails.

Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 815d609dcab7..71324302e44f 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -1588,6 +1588,7 @@ CONFIG_IIO=y
 CONFIG_EXYNOS_ADC=y
 CONFIG_IMX8QXP_ADC=m
 CONFIG_IMX93_ADC=m
+CONFIG_MAX34417=m
 CONFIG_MAX9611=m
 CONFIG_MEDIATEK_MT6359_AUXADC=m
 CONFIG_MEDIATEK_MT6577_AUXADC=m

-- 
2.34.1

