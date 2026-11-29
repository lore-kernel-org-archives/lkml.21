Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795911219;
	b=AK9FCzXnCxd1EJctWTNqQC61cnWz4g3Lzz3sHxdKVGXsWEWq6mdlSeSvzfuVNzZU5xFR
	 WBoeaESU/E/ZLP62tzNSLZW1iYwwB5jn3UnKZDnqQbGnrgLCfQAnhog39JlEvePJHCjK1
	 87sKkffAbP7tOcGZD5I62Ib6iuh1W7MUrB6nA2lktZ75CFwG2FlP+Triw2PAPTX5OmPz3
	 9qy+i8IXp3h6AFOCERbMgPJodHmY7FSmfhovV7eHyGx0WO/NGzHFxp1Jfhc5R2gUbky6u
	 rXAE3Eppxd0c8rshtfi8h0n7GBjVL9wERksOaBLrTNMlueBgkkg0/YxoNCIAyTLglIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795911219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=seoPJrdmjSMc+CfNF8AsQEV1gbbSb49v1jbvt6ZOiUc=;
	b=vqql5gEVsRU5sE0K/FI9Mwvg29D1wsI7YqZGe59N30tN5K9IvkqECfHCjeaaE5DPS/OL
	 Q1CRFsQ3EYjSdbsGMnt7Y627rmubBqAM8Q/LeAFOLaLQ1FzP4gIoTEp8wFlPBTy6Yjcd9
	 9JnQoV6trB3N4+OSBxr+HNV6/p049dTiBoi6w9lyoKgRGrTDyOm0neBHtRIlSEBsor9jF
	 IKjMtHsqJ5z+W3Qsd4a7vtfNVT+piBCz+Up8Fj/5lTn4h2IntG1di6fQdTYwDc3egnWiy
	 u6zpZXGTcNxB1poyabT2Aj74OoS+Hhz/54dtBbVUoAD5aUWdHHsWS8PQjxyg5go6AqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dTJB6XFO;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FD93606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 00:13:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FD93606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dTJB6XFO
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo116373f8f.0
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 16:13:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795911218; x=1796516018; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=seoPJrdmjSMc+CfNF8AsQEV1gbbSb49v1jbvt6ZOiUc=;
        b=dTJB6XFO9/jNnalfurJWfbtKeJaOZ6/4S1VfrWys9E0vHKCu7sIeYhulff7q8zaGOx
         W9Wmm3MPA/7YtPyLDpBuw5jCT8oYdFEILlP6w2zDfVpOJ4n5gcp641OZ8c4x4lXuONVh
         IIWE+KKxAXr3wMrb2eb1NfhIsRsBxgngVMr6gLLCi8T2uicdpY0KZq1lmZdgVPnoWUFy
         AMjbdvRAvhlpUV88PnFI9yZgQu8REHHppswZNBV5crv4R5+DAVY+855XWhtzXMCM8Mzw
         oGwut4QKo5oMHIgEl5Rm2Uo/+wFwd3ZnsGHaXUZw0VuTCgYGcMsdcfqynddUZICNUeyD
         nMMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795911218; x=1796516018;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=seoPJrdmjSMc+CfNF8AsQEV1gbbSb49v1jbvt6ZOiUc=;
        b=vNkwrns/ckRJBrEglsUqCNGWqA80AzG6NzBlAZqvekezeDYWDMKZ89QxaDwoH6HvzB
         37h6dffNixYtFSic9UdP5P9nhRd0DQ4kjFx3eWJTRBhspl/pQMFP9ybBwxDXZxPn7Ca8
         x24D1YPMOjGCy87bCdHTdU63ArYmoiiYnVIdLMgVKi6inVsp72RYwRAxucE7zRtc0UyL
         nO+y5iCVc5rzuNfO6JI6yW96iMSL9x39a1aax+vHGNyUlykUMEFvhE2A2jUZ+evVuwGN
         5DR/T3+h0v56SWS2aLYCshVOpIYweQcD7HHXDLrMK9JY+eMA7MiYMpWXVV+8L5qJkw22
         qhWg==
X-Forwarded-Encrypted: i=1; AL+hErGoRlheHH+By7PnNzKYZAwpcwux2GG9i7EfcndoFy5/uyz8OgY7b+1fwE4NPARvkr4BNkeK1aimrdp/ess=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ovZINyIQebMfpev9HF01KXNjJejb3PJoonaKc0+IRIkegJH0/
	x+R7Td6hJdX06DteWz7IUVpqkow7iJZtLM3QMw4pfCTawwBy7MQNRL3v
X-Gm-Gg: AZFdTZftL3HOZiBlFl0tabbm5XAEcH+NTOsQ5SNQRW7/CgOzIM8uAy3sv5aaFmSXlyJ
	KlcJFTWyOZei1IaOzrQNXvvkDs3y3A9puw286KdxlyAbCK+U7+5zVZ4+4iJ/fTTw4RCPGBLiJ13
	IIXiX5F35aYAukje4pruzS6KUtMHxo5dY0/kt5rOWObP65UWd9bAoyY9QgEfuyuO6X3Lte8WuB9
	cqzu+8pQMQewyyoWADTokOmWGgoRcMbz6HHmf1M+cK0iTIH4YPjvbV3kOzik7Z2zmaWD5Yqs0oK
	SgNgad1UuFBT5wvL4kd+On9Nc5ZhiJn+PtqQ+aySL1eouikXy7FihBxXX8RY2sdaS9N4NF3fTbj
	lN4B/2EZtdHUAl2GDBszu6Vqobp3Jk7COgLFxmb64SKUJorA6brq+xNFpfAJ4MUHv6KA5NZgzIj
	+C69kkjkUfPrX30ywwt/INhzs1z/iOi85OuPUVNvEgSk0m7RjWGHsXQ0IdBhCajP9RfTp116W+M
	okZ/+GP5Tu1dtemk7fZ4ABrJ1cC/3Ki5U/stuM7WwRLfhIqUIkJsDrtwCJpbjNKShy9gWXNeFKL
	01ba1fLTGhByxF544Ha2O0Tzsvrvy3ZnVZTzS2vu64TqNXct3GiTjle87ISaUxO+V5up/ZsmLPg
	=
X-Received: by 2002:a05:6000:40ce:b0:488:8347:a110 with SMTP id ffacd0b85a97d-4abafd02fa0mr61109352f8f.7.1795911217641;
        Sat, 28 Nov 2026 16:13:37 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2d1bsm57854451f8f.8.2026.11.28.16.13.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 16:13:37 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Stephan Gerhold <stephan.gerhold@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Vladimir Bely <vlwwwwww@gmail.com>
Subject: [PATCH 0/3] arm64: dts: qcom: Samsung Galaxy A3 (2015) fixes and SM-A300F support
Date: Sun, 29 Nov 2026 03:13:31 +0300
Message-ID: <20261129001334.988276-1-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This series enables MICBIAS1 external bypass-capacitor mode on the
Samsung Galaxy A3 (2015) devicetree and adds dedicated DT support for
the SM-A300F (a3lte) variant:

- Patch 1 enables qcom,micbias1-ext-cap on &pm8916_codec in
  msm8916-samsung-a3u-eur.dts to eliminate microphone noise on
  AMIC1/AMIC3.
- Patch 2 documents the "samsung,a3lte" compatible (with
  "samsung,a3u-eur" fallback) in Documentation/devicetree/bindings/arm/qcom.yaml.
- Patch 3 adds msm8916-samsung-a3lte.dts for SM-A300F with its smaller
  mpss_mem reservation (0x5100000 vs 0x5400000 on SM-A300FU).

Validated with dt-doc-validate and dt-validate (0 warnings) and tested
on Samsung Galaxy A3 (SM-A300F).

Vladimir Bely (3):
  arm64: dts: qcom: msm8916-samsung-a3u-eur: Enable external cap for
    MICBIAS1
  dt-bindings: arm: qcom: Document Samsung Galaxy A3 (SM-A300F)
  arm64: dts: qcom: Add Samsung Galaxy A3 (SM-A300F)

 Documentation/devicetree/bindings/arm/qcom.yaml   |  5 +++++
 arch/arm64/boot/dts/qcom/Makefile                 |  1 +
 .../arm64/boot/dts/qcom/msm8916-samsung-a3lte.dts | 15 +++++++++++++++
 .../boot/dts/qcom/msm8916-samsung-a3u-eur.dts     |  4 ++++
 4 files changed, 25 insertions(+)
 create mode 100644 arch/arm64/boot/dts/qcom/msm8916-samsung-a3lte.dts


base-commit: dde0308a2f8867806a444df1fdd7e685b1c56d5b
-- 
2.43.0

