Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399605;
	b=shBxOQL/Ah+tnbmBebTSjX4+hfq7oM7Zff8EQkqG5cj2dbSyVOTuIvX2wPy7qOBV1kJV
	 d1Na/4c6EBtRwCBIGVGdEW+7CkRIkQx2oqm8A9JzihV5qIQrl0z/Saw3sQ0s5wgu2WHyF
	 BVr2us+oHrBEbE+gaFNM/NZajGemNpPvI9AEu82x3w/4K4NTv+sclcHAVnP6qfRYGFnuN
	 7YGwHyXs0E/+7d9RnbdcdO+Go/alz97ypOareKhH9g7G4ESHItD4IbqHvnSnmTdQ/yygf
	 UcNQrxVrh8oNhvHg9duMe9YTYSy7TC+AEll6nEH1grNyVJgtHhrgRNwPf1r9QEfv/Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399605;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=E1l3muk9mvj2eUO9vG6GnMDOjISfB3yngVtzlHm1Fos=;
	b=bWHSyk4pnLjEiFsSwjyi3htwWodGpdMRlTuxnh4frhJ4hXBWJz1U9aPqydSIeh2tcOrS
	 z+q4yJmZcgh1coz35cNvLGeTkS441Rsw2r9jP7JsFkUoEVMs0Nnfm2bI3DbfDHwR73qTn
	 NBatsAKnjiEOn5hRFnJ/1d7Bvn9T0If2xdd0n09GMAVIHpTB3YYiGKT8U5+S6JeIOxwhR
	 VddzlyI2YSnajNvuHFPCRIWGQoiBPdtQ9dMmaNmetQRP0+1byzzpx188NbJNPvEHfwjg7
	 glebIcmdFfMpSVc1xjI+cY6eqWSf713mmjvonOxCFjbuZpz1oKXM1jqjNlYNej58lDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=E4F6Dccs;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EDFF606A335
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 15:53:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EDFF606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=E4F6Dccs
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso6831135e9.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 07:53:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796399604; x=1797004404; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E1l3muk9mvj2eUO9vG6GnMDOjISfB3yngVtzlHm1Fos=;
        b=E4F6DccsZhbQZecVfAKQ2yrG+WmmrMfkyFuVXNIrX4t+aH3GWrVv+133PIeePCn4ak
         HLcZNvR2QKo9wZVBgzHRw9Q8JzY3dF/q+2hJq/voReEsrUuE+9P+QMDWJsOilfsoZpSn
         TXhae9UNaut64lpOs61XXP8S/aPicu3pKMHJ9vWgu+9OXU19tr97BHAWoUDOSuJqbKE7
         eDkVB3X6V+/cW5Q1uNxsyyQl6eXHhKG4HaEkJoQLBezFhUubuZj5MszpSlG5wjX9805T
         71OIMnyQWJ760CeVLauIvxnjHD78QbI7I0I5RKeIX9eztWnpIGVfEgROKaNnLHAZdur4
         ketg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796399604; x=1797004404;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E1l3muk9mvj2eUO9vG6GnMDOjISfB3yngVtzlHm1Fos=;
        b=arkf4bL/sav24vwc+wiNFMMD9SEamV9pxRjnAsuhZdpF8glzVUNH4S/M17jtBn8TW3
         CQUdNaYfKZYSfRcze71JyZ/qJTpBMdiQeH4205ptm6gq7jUonx4xcRMQhjmVf1+vzsov
         kZIJZIqI/zm7r097vIPtZTkEKMZScIckKhg/QkJLd2FFYR1Hrt9qDUcID5F8aCGl/+4k
         MyhCqTA0lDI8oPrXwUjDAoZGjS9ZhwN1GlHCf2OJbPWkRA2k0byL49msWqYwTYT+2/5c
         WtAP3n9S2LBrBO+VZ0M0kGJZNuLN7CpyewZaJ1VScap52wQXLk04T/NLsFljtBg6Gny7
         g/WA==
X-Forwarded-Encrypted: i=1; AL+hErFtDFqXrHTD31oSPhJTr5gGClE94hQdbngKfBUt+EalKJcoyxqGK8sXoVXfNhN0XqCncW7W3j3znRZ1Ess=@vger.kernel.org
X-Gm-Message-State: APuU4Z/7MN5wVjOXVyYs9ENfS53dmUwzmUByhHPk+MsHClFdV6Aqyelk
	f2A0bAiayA1nW8jt6JxWp1JFk/Z+hhv8Ix05/ZvqI9ipKfcxNe7QcH8CKYV3vb+5Dfw=
X-Gm-Gg: AZFdTZfPpcHcHIOqepEaCj6mfjtFTsZc5zxVwsU0amGOKAoEaQyMopikJZPqTjIdfNU
	OuaiHbhGgd2+ml5fBn7nliRJIJx7ML5jnW78MhcGp6mFTkiOh3Ly97kzmY5WH2i3C337NH6PF69
	aAM4IIG54Yk+XJ8hYxGfLRO9AM8amjuY30ZAWr5tLq1KQjRRroc7fiEIMpWppb4rUmXkOiye5yx
	VtYMhwFQ8jKMCvVu6LtgyvcVL0P1k/X1ZWXKX/WxnEJl1jg4r5l8Z8QaWzvs5eBRxBtLZTHH/dD
	LdHmwMVx/v2BvOljiSP/z9pXq/h9I2mXBF7e4YE3cw1buzhRoYgIZSTufh7ZaBzublHlT9CNxb/
	vH1O/7gRXrcy8C1IXS6Qavq8gVt4nAZOXB+GqCPBu+8Yk8aR4q0O8GQU/gEXK3mHRadXShf0Xzq
	z8WvIpce5KXX7lIC/OSMD96RN791Znaj9C7TkR61uf807cpsQy4gOxXHf6YDJ0CLjoDZsGE9Wft
	60GyfWLgdEmNEhz6TyB/4tTgD+FobwKecAD7ALim6lCf+oIDJFUislevwsQMkYaibkLfYu6X1Ym
	mRNw9NyN3f4g+CKd/p6aH41/tdmyx5f5tXcuwy80m666N69Dbw==
X-Received: by 2002:a05:600c:4514:b0:4bb:60b1:4409 with SMTP id 5b1f17b1804b1-4bbeb8d1ff0mr50197975e9.19.1796399603732;
        Fri, 04 Dec 2026 07:53:23 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfb63sm6397857f8f.37.2026.12.04.07.53.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:53:23 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Fri, 04 Dec 2026 16:53:09 +0100
Subject: [PATCH v3 01/19] ASoC: qcom: lpass-cpu: fix RXTX WRDMA current
 address register readability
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
Message-Id: <20261204-topic-sm8650-el2-v3-1-8384ef0ac751@linaro.org>
References: <20261204-topic-sm8650-el2-v3-0-8384ef0ac751@linaro.org>
In-Reply-To: <20261204-topic-sm8650-el2-v3-0-8384ef0ac751@linaro.org>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Srinivasa Rao Mandadapu <quic_srivasam@quicinc.com>, 
 Venkata Prasad Potturu <quic_potturu@quicinc.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Rohit kumar <quic_rohkumar@quicinc.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1433;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=ZWtXXIAu1ROHouXHoyzPIX41ZECCUibcP81WQj1ZjMA=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrEuHpobOFBH4KpY/Sgq0uunTFa1XhEW8M6dcK80Tw
 18G0ynyJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxLh6QAKCRB33NvayMhJ0RPeD/
 9kwQnH99iWTwLwBUH6nYbs8cqSaKMe5Zpm2RLiLWcaXxTwuslO2NGMrvwEWmaGQnfYjw9pipsbbZU5
 m3q7PPMB9C/sMox1ovfOr4ufHZ2QJrsnwDj+K6oPHTtmfJk05zKQK89ASYUSjfkQxTK12uO0nbtVvv
 NLSZC1N/zFHfpReNp1ZLT1Q8dDkK1srIS67IFMyw0oOQ9shwOdfBNqkzaYkNuCbp+6ZL1pWgul7rN8
 Vb2XsDvpHOA6P3q7ZUb/vIxgQoIbracBKLmpDVDMUXZCv6058cISFRKDnwG+gm3aJWsZuKJI2nq20W
 pup5SIGLKEEpAiPj7W6djBd2Mruk6awrab3qCf9cKGdWPV5U5qh12QLG4N7G0P4ZDZLFEH5d8npRYG
 GsVKSAmEDGp2BLXMao20oXoCLB1n2a6j3yPbJgy2LvMU3bxZMNk3xtH8TA1XaIaLOYbeoQE3Ht+C9n
 MlmxKDZMO22wkb5K8IdqyEkkk6NTtxeFk9w0wOJuc0vxlPyg71hSutkUOxM3KNwMprOnRW51CzTExM
 EujPa98cJeXdlb4Bgp5+AdSvVqRpLHjqEmLdsS3rJBi4oX2k9VlSgeTxPurZn49nMvhYQP9lbmo3tO
 C5YKn5SNfVO1eJtpieg+Aoln9kJ+EiYgRbtFy7rF/jw+Ci/8SL7sspckGtHA==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

__lpass_rxtx_regmap_accessible() checks the RXTX WRDMA current address
register without adding rxtx_wrdma_channel_start to the channel index
while all the other RXTX WRDMA registers do, so the current address
register of the last WRDMA channels is not readable and
lpass_platform_pcmops_pointer() fails with -EIO on those capture
channels.

Add rxtx_wrdma_channel_start like for the other RXTX WRDMA registers.

Fixes: b138706225c9 ("ASoC: qcom: Add regmap config support for codec dma driver")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-213518@kernel.org
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 sound/soc/qcom/lpass-cpu.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/sound/soc/qcom/lpass-cpu.c b/sound/soc/qcom/lpass-cpu.c
index 81eebfabcc9f..5fb20e284afe 100644
--- a/sound/soc/qcom/lpass-cpu.c
+++ b/sound/soc/qcom/lpass-cpu.c
@@ -843,7 +843,8 @@ static bool __lpass_rxtx_regmap_accessible(struct device *dev, unsigned int reg,
 							LPASS_CDC_DMA_TX3))
 			return true;
 		if (rw == LPASS_REG_READ) {
-			if (reg == LPAIF_CDC_RXTX_WRDMACURR_REG(v, i, LPASS_CDC_DMA_RX0))
+			if (reg == LPAIF_CDC_RXTX_WRDMACURR_REG(v, i + v->rxtx_wrdma_channel_start,
+								LPASS_CDC_DMA_TX3))
 				return true;
 		}
 		if (reg == LPAIF_CDC_RXTX_WRDMAPER_REG(v, i + v->rxtx_wrdma_channel_start,

-- 
2.34.1

