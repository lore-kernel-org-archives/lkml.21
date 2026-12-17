Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500274;
	b=G3Jc5l432BF9mLgo+wiGML5FflqUj+x89xqwI3Ig0ilGwFUHWqeL3B0REFHQuJobj26J
	 jjKPCW8wWBteP9ZZ6MU5xO6Mf+UiDakk8bwWzfFhtmE8FwKoJHexdwAvLtZht8MKi7/8n
	 Tkfh+iTTVF1wvMicmXNZar/dRUJpCOvxUEScxLdqx3jZM4AhEBTPAAZs0Q1JwBx6L1m4Y
	 7XSHe3JdTuGaWedF7JoW4SxKkrfX2THyeOj2PyCF/j/IXWYuSGxFpO/eOqixGh8/Bin0+
	 QipGdPUpEuq3BbJKN7B5FGF57rpwsWzSSIDcnqLlvzKmnJY3DCA1HpKksGqclTDE1Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500274;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=7Sju4GGWP+sCKOYsr4jqY0uKi4LqtjQtVceUshXOVh4=;
	b=brln6uv6uF7259SzanEXD4ZaZCyjQ1PCmq8g74yJ8jNHaP2ym4rZXFT2PgyxQHo6XBxj
	 14WVQ19Rrlfm7dxR4aDokuo6gaRIRsOSbEJhTGAinTu+FOP7ume/tYwj1JrnGIUuXwfEq
	 Er1Ay7UG5vGV9oQ04TAZH9gj7D8TyvykYQrlA0Fd4bPuw6hgt8Aup6lmVDlgNzuWisd9c
	 JSfaVvgmV0zMbwx7FyWQp/qW8mnURPVMR83VlKXuVaIFf6DX0nUQW63sJ2Ysuynap1fHC
	 A8TIRfU/uwPrUoQwiCWpvGEG55dv8DVRBvaf5js9/EsqBO6H4zCSlOrhXzlVrXjEJXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jKBna5Xq;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4E90606A683
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:37:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4E90606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jKBna5Xq
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so5784225e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:37:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797500272; x=1798105072; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7Sju4GGWP+sCKOYsr4jqY0uKi4LqtjQtVceUshXOVh4=;
        b=jKBna5XqGpXbQgtFYJa6g4lGHVSkHyDsVBsh1DNB+YGGp/g2koB3B1yTtKaSWVSBHP
         Pb7ioEFqCXi2hco3AD+BCYFpb+JiYlYyC6pCQdUjiEw6/v2bHDRKC2xSRFSq580pH4AV
         6oTBaPL8nIb+0TGXOm4NL10aoKFhI0IlxL0YnQicMlIRZfQQOSFnlJCWMtW9F0X7B/4b
         wulalyy5pqYbOLlB2alR1X1yM7k24X1LYGB5ntjFxrBeBisf2IYjMjG+hlxFskkNPgUg
         wllK48fkr+oprPKR6q+cW30EvvvA/t10Zd57eCB5VcCe3yW5Su0v2tptP7aa8vqFmhHz
         3G5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500272; x=1798105072;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7Sju4GGWP+sCKOYsr4jqY0uKi4LqtjQtVceUshXOVh4=;
        b=0ePg1n3oN95u97CIFR+Ahswgj07hm1cOcX/G8SCzI240eyykputVWmYCjoo7JompEV
         IeKm5pdloMOTApsz02XPX2KtX+rsnY93zH+Hey2m1uRwGYnnOKDy1NFdCfsZgxYV9ex6
         U8Zu4KStYvwqE/sJajNIBCXtXlBgFVJh7A43roDrf16dZG57yYMo+u0YCNUHHEH8VAcX
         cunxPw6OyKS5kAxjkf/r8yWNWZNOk6GSS8HToBUKuVbf0DxAyfFamsUUjOU7o5oTKRh3
         Jlu8rAaQTdBEoR++pX3tZgJU/RnObh2G5Vpgv3wBNDxrTx7XcreluqNlFVryMr4PlQjG
         dNPg==
X-Forwarded-Encrypted: i=1; AL+hErF4Aj9H4kMScBVaWfPA1/dWlJ64GQ/eC5CMeZXiTYlfpl/4g8BgsY6Lfo1ZvaudtBydy9r/Y6exyGuZ9VA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDAvKCu2zZTyHNOR3U+19Fsv9EeOTvlmmQykJLGnOumibf3/Kj
	+asULQjGl1ajs7bKh6GjZMKrDifKBBuNcbINkY8Jnlnz1O3Rf92FDiQGDCLvRJqWZ2o=
X-Gm-Gg: AZFdTZdJAFmmRSAYHDLgI34MwPHkrJ6+NfGT45sLyCloJbAiJ4gHFdCaCajyct+urfP
	/a/UdshFn1erAOQFKp8tQML4uOMlsG+wH0B1yPo9Pt4IOieoHZrEYHQEDTeoaW1O61+3Z18Jy1B
	zgUzl6VFYFUONZFbr8ykm5GukOZQQl5vc0PJgu6aewMtwh9zPjbuDtLbmTQdEBQWHh0r9XGa7B7
	28T1PVcjkRQOSguD5R33uKO/JSac+kIyhySuKNXC8hl0NRJpZuRRxv0SDBKChtTyZosS7cBg8Sw
	ULdurcPRL5E2EKdAPISArCKl5jmwXuANk2wi0BdymHBl8/bbzOJfsrLR7rrN6Lr5fmEJG06Mwd3
	oi7ElV+rwBcpzljDXwtnWxhP29Jix2sBkK9c9jP5z6OJaZbamRJo+SrFUXVguRBl3gbDoNjINfL
	dWDV5bJ7Y8H6ev2Km93IOKBQVbPNVZg2ugOdb1eDaeeoMCE39fhx2pncS7brQqyjeVWhMPiA91Z
	KwCSgb9npUWpOU2qB2VIW9uvW5k4Q1c2SLrOAbOdeLk85d1Yi1SUmWsDG8c2weVuC0lO0S8dlnS
	BNvAtuY58Ckr0jUGaeVyFx0e2pQ6d0d4ZVPhmdMw54mofdp9/9egTBOuZOC9SzzSe0Re5JKB
X-Received: by 2002:a05:600c:871a:b0:4bd:8c0a:3193 with SMTP id 5b1f17b1804b1-4bd9e0a5ed6mr21844565e9.9.1797500272115;
        Thu, 17 Dec 2026 01:37:52 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec04sm92862075e9.4.2026.12.17.01.37.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:37:51 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Thu, 17 Dec 2026 10:37:48 +0100
Subject: [PATCH v2 2/2] arm64: defconfig: enable the MAX34417 Power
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
Message-Id: <20261217-topic-sm8650-deckard-iio-max34417-v2-2-ed354fefd742@linaro.org>
References: <20261217-topic-sm8650-deckard-iio-max34417-v2-0-ed354fefd742@linaro.org>
In-Reply-To: <20261217-topic-sm8650-deckard-iio-max34417-v2-0-ed354fefd742@linaro.org>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Neil Armstrong <neil.armstrong@linaro.org>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=735;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=+O9sksb9FhfYJ3H144aevux+xig7gO8ykU2Wol3xg3s=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrI61tagTf7cJt62Ln9EOwfKqjH4FBjrSzxQhjlq19
 Yugy8LWJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCayOtbQAKCRB33NvayMhJ0TZ9D/
 9h0LMeiUo0KEqUBg7jcNtFUKNc1a0sSGkdE8abnKNwzcRBpSY6Y+J8P9+eJ6vz22caQZ+oiQbOJUOH
 n1gGK8WLBh2+cPWiwlfD2ekyjJU7CTyxgwdsgLxfZW6VJORzxndcWhGQlUtjymlLHsU+ZiTgwRbczV
 AxmbEkPKZyDJNYnMtbIzo7lfZkvYxJUzHie1jOGqEPzHmstPuzTvI6NMe/meW/BXwtOMJObD6w9IDM
 CTe9c+KQB+tGYziSC3bPo47jyzJ2Hmbl4RK+TjiBxIE2xQ+ne10/zi+5kd9J/EawrgJKzzpbXSlyRL
 SpalqbSexOcrdP5twyA0r9tGeqSMxQB3pemwAEbQScA1XjQbbDwFy1zVgDbEO336URD/DewzMHFd3q
 FqS46hBdUsg67Mk4Vm66wWr83SN2Mk91NzESlmpTSMcSir7chOKbftm3aHGVI/16peUEutuIr/6udB
 2zd6DdHeDksNbSz3LX258FesY95HI0ej00BiMCFbaLVt5y24iDbIeJ+Ku+rfZxl1d/ukJ1XrfUS+Og
 9kajOkseZzsrrxlhS3s06IAJnLmbMXEicwz4tFajFHPrVm+bHnRfImnW0mKa+fCGSP3r7JNgcTu5QP
 r3pc6Lyi04QlpKOC/DYJEHSxVpVlnFgoupuhc1unFrRf/boH1FCqO+Yjy5lw==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

Enable the MAX34417 Power Accumulator as module being used on
the Valve Deckard headset to monitor the system power rails.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index b1d57aa26cff..e162c945068d 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -1593,6 +1593,7 @@ CONFIG_IIO=y
 CONFIG_EXYNOS_ADC=y
 CONFIG_IMX8QXP_ADC=m
 CONFIG_IMX93_ADC=m
+CONFIG_MAX34417=m
 CONFIG_MAX9611=m
 CONFIG_MEDIATEK_MT6359_AUXADC=m
 CONFIG_MEDIATEK_MT6577_AUXADC=m

-- 
2.34.1

