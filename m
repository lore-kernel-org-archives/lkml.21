Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914586;
	b=r9BcV9L8uGJwvMrxgQjdMGIe2ECGPchb6li66IvsEb4/P8Q3Y1zUomTnxRXrPinTXjbb
	 vzelSygmKa4XFWMwvAbVlfUjCeOlrMnk1I9PdfGgONl7/svBbE4IY08DZ4YHpzTY0U2j2
	 4sEUqmzzGJVXkqG61WAgdwOuggy9LssKnzx2jPLFtH8VVL5132snS8qm9xhW27+cc74dh
	 I9rjR4KXv7vi7tSvb9QZb/eLJf89NsgWXeSH4Xdfh4fsD6UVxotGwNjHCzT94UsWGNO9z
	 re0pJFjF6hCFnwO34e715f2aOwOS14ghjQQlpxBhbaR6lLxkHKC5bueZVqmRaoY+llg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914586;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=oKGWDYXz2y4kcbEVHcykQqRwlHXVLe4WhXdg9CRupkU=;
	b=tQHyZJhke/KWg48/spKbuyP1viSeDrEJxKDmZqVJYwyCjJRRW3KISIh29ZyTK6dcVpYx
	 4CH2pYk3BmZd6QVaZl8Y6nGaob0dDz8ric1PtP0BWGT5++IpG4PpcF0eJh2AKlPEPVVC7
	 GxnPWR8+hLEpeEC+ds1IFoWiWSjc1dEC/TvK2dqC9/XlAlkzG+fs9+P8LMrthAGOJ79YX
	 edxVcY+2BonFPrjQUWUR3XtwNc2ljps1/RWDhqC+THNDSsWv1mFbfma1KAQOhTIZeTIon
	 qhtzbBRjpj7UdMeFtYbdqAGc7YagNfpe/r5L3OtAFOUyqw0EZwMuVunekGUnazO2L8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=kpJmAXLn;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F25E606A336
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:56:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F25E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=kpJmAXLn
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so11785305e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:56:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796914585; x=1797519385; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=oKGWDYXz2y4kcbEVHcykQqRwlHXVLe4WhXdg9CRupkU=;
        b=kpJmAXLngiH2JLkV26usvVh9Pj2fjvwrcUa2kGLWXcy6fMO/UNjAfCS7DWKLXCV9qL
         5SvnuUTB3pcWiM3o+AFbmVhXA8+9UkeVzd/EZDmAUo+FSqRDBUCsucjz8DgIHZW8U4ir
         2pw24IbJ+X9K3zg+2pvCQpmzlKF/zmlwN9S2D9RaIlFIzDZEmtBlVNfi/L11fFhEDttZ
         bTq0UXRCRDXRlYHxI8EfH1VAawS4vMq6juIwPoaWyWEUtEWxx8UC6t3dEaSdVVLR4xDi
         40isZgeHKxfj9TVuwwJK1d/q+6ITFf6ePbPFEp8+Epyw6DAdl64BXiD87AJ3ihSmoI7e
         Mg+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914585; x=1797519385;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oKGWDYXz2y4kcbEVHcykQqRwlHXVLe4WhXdg9CRupkU=;
        b=KaylSUws2He1lyl4ZcIvd8V1HvsbYMuaizgYLa9c0bBeMMauF2tqxMOylKIaD6fSJx
         1Ncz2MAWjta7zK9vMpESOVJrbB4ueitDftaD+IOosRe8qquJIStgozt28ig/N0n6hf8Z
         aSUVysgUTnhGct8lsYU+q2hwaW1CYo2PwVYudhYLrapou3B6aecSeV8UIbS3s/bkbHNy
         hoevyUajij5Z2XT8hy9nRZWehYcBhvObBVda14DJPxZY0zcOhSK/L7O6IEpgXOOSECsM
         Yb2bmEJrDn4yJdnRkTvK9jJduoDmQ4uWrO+cTpI20lUOtFhCUxdaFfjLqNjGU4FfPRxQ
         48rQ==
X-Forwarded-Encrypted: i=1; AL+hErGeMJRBENXUL+XsrVhJ9zbspj5F5nnhcGXnojYWP8IuClgwEaj3psFpWPkP6JCqXs83EJ/Jff6iqfQyJkY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/vBqALJIi0eFRinuRjTc+QMUkTisW/gJKFw8h8p+hgXIeI6r7z
	JjvJUrncg6i3JMUNMzzlkJP7sUkgx78ndKmwqGwJMAxVp/5hfCgrNRZR5WRC5CHAmu8=
X-Gm-Gg: AZFdTZdPqHoPxaJZCMI1url3pLFCY4pN+otacUCv+qmD8ZNYCKKpeThSfuVaP1V6P5r
	kxbEWE/T7Azvfql+Z9zgd3/DO7Y5fuJ5vg5LySBVVV63J3iXxkHPSnHBw3xs2ZQ41l3JCfxJS7B
	IEHMXFbL477PJi8LESLQdRnav9pwvGA2PBrQFAlPviyKAvM5Mpsf+yxrirpoDwRNk1qEjwHK94a
	Ru4afWXGj4d4IHQe3yo584qAq5J+vEfjCebWOikc61uaOOX9jQ9Pxuz/DKpfHGAB5mZ7ncilCui
	CLY14uP7T7UsAHdSwZ8JOuAI5ItO/YdoGj8vGmqEDiQeloJkwgx/UxNwXy5hydIQ+PztBz1rM4i
	LbDnSgbTml/9xKa4ZZtOYNt7FlxMALD83dN2Oo473Hy1IDxxIBpQKXXWHbR22sh9B/6kolWcnfs
	9zWgNkwMO37EJ5wPxGst+YKCEYxO2LrJd3yWu1CO8TOmedjpxBcTLkHAeNmRDiTNKG1RKBscsEo
	xgL0cuM+ThUbLn70sZ1hb8NEB6kecm1F3ji0wpWzV+xeEgQP0TuEZ6WzjItOxBCIQiVpbd2UFKR
	PK+WlWlIXB4Ksrh9u9VpIRLdcevTynZ/wEN9rslUbENqJ6Zcfzw=
X-Received: by 2002:a05:600c:314a:b0:4bc:ae4:81f2 with SMTP id 5b1f17b1804b1-4bc0ed12538mr113859645e9.9.1796914584537;
        Thu, 10 Dec 2026 06:56:24 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a019dfdsm72306135e9.8.2026.12.10.06.56.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:56:24 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: [PATCH 0/2] arm64: qcom: sm8650-valve-deckard: enable the MAX34417
 Power Accumulators
Date: Thu, 10 Dec 2026 15:56:17 +0100
Message-Id: <20261210-topic-sm8650-deckard-iio-max34417-v1-0-602e53b62f57@linaro.org>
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
X-B4-Tracking: v=1; b=H4sIAJK9GmsC/yXNTQ6CMBBA4auQWTtJW1pQr0Jc9GfU0UBJBw0J4
 e5WXX6b9zYQKkwC52aDQm8WzlOFPjQQ7366EXKqBqNMp41WuOSZI8p47JzCRPHpS0LmjKNfW2t
 1j860IZyM832wUDtzoSuvv8dw+Vte4UFx+YZh3z9lgjk9hQAAAA==
X-Change-ID: 20261210-topic-sm8650-deckard-iio-max34417-523bb925a7b4
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Neil Armstrong <neil.armstrong@linaro.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=702;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=6QXzGHgOySd6SVOEkEIzkckhMewuOB4w/uBENE483ds=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrGr2WvZEWpuUzb4iHXmXbpEmrGw96gfXQKkKUvGpj
 W3+qpHOJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxq9lgAKCRB33NvayMhJ0QdTEA
 DOx4AZEqVyn5zty53B5AX5pPs1JmORVzF9l0rYJfe7nTRaebF/xXUgXG2IqnRYFBlP2+pi0psFanW3
 /ktPcU0CvYESrdPN/+StlZCfXVSECykA/PXTlEl+LZTNG8g3Qw7t0NUM7dJNkVYmdylAuSCdpmTqsh
 m7JewK80f8B2djH36Ac+70goAP3vFKlLe8JfLDNhIZsqtELIo6r8Q7jpqHcMv9Ufu5nz6QzPBXt49k
 d9T2OrQhEMowwAQ10QzXso1FRJGoGK+03LyDLFBWMaw7XlAn2wmtKCs9q9V7KK8eU3NnMCl9OEpbtc
 AUC1g2AR30gQXs60fkqXqjlNKpVZhN7EaVXqgDP2YPK8VQUckALcYhsoLTRyQ172cjyWtfKrmFaX7H
 LeAf/yvkMagPGbClB5dPF7feT73RDP3mh2ViZ6myUtFc8JqULWOHN62PZ7e3N/k8dMtlnvNYikmN0n
 uBRuVrAp47dJw5KogfFlaobIDzYCtDn/LcTz/Fz3YUVJwOfqR8o5kUmu0w95QqJor7/TvRk7JJLtDf
 1t3s/iCwFcqfBCSzloIQ7kcEte8SuvjZTgeoqo6akNHGDl2W3AbhEURcq0Tra5eTARtlVt9J2XXxg9
 f0X+X6XpHSEwCRe3oE0b+JMI9b65cKEbQozOd3zY9O2wa3OlKfV6aDKU30Rw==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

Add the MAX34417 Power Accumulators nodes and enable
the driver as module in the arm64 defconfig.

Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
Neil Armstrong (2):
      arm64: dts: qcom: sm8650-valve-deckard: Add the MAX34417 nodes
      arm64: defconfig: enable the MAX34417 Power Accumulator driver

 arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts | 101 ++++++++++++++++++++++
 arch/arm64/configs/defconfig                      |   1 +
 2 files changed, 102 insertions(+)
---
base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
change-id: 20261210-topic-sm8650-deckard-iio-max34417-523bb925a7b4

Best regards,
--  
Neil Armstrong <neil.armstrong@linaro.org>

