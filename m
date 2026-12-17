Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797471110;
	b=GIK7nBx8AZaHL17oFEa5gVDjRL3BC1owqUx9QQSTmTx6FQIunNHmhGMQlswy8PluaXtQ
	 wB5BSIhGvLm8mkDpbkOA/gn3ghukko34uSO2M3UcAmOObiRNupzPv2YfRanoKGnWrNGtH
	 tOML6xw9sSX0lV7uRK1RGNUHkUOCAjgN0tap+Z4CqTNSiQzu+DyLjVFKaEgvzi8kBKA73
	 3b8dh8JWKe0uskKSif57VXlVAi1gpMuxb6nBURfeN4Y8AF1z48RbC1QQlFkK5neGvZxX0
	 W58FJZk9ZU3hfGbkG+jekEnDuzq5qVmWCs4Fk9DrlQIplg6PlBgxM4GQIZboNHkb+Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797471110;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=0yQMOU4GAVUB7M1MvjnuNyDLJRYRRhAWgHiYSr6OITg=;
	b=gEEF9Vrgw5Xo1X7ituKIZ0BAny9dXIjf494NEF8TcMNsfgzNHgvWIqHyblIDBbmOcV9k
	 7GQ0Uiz6Ije/AxXDKYSp+t6sHgD6+QofeDmi4NmCgM2EsH4qN/AgW1mIsbBZxFRMTbBPC
	 4BF7VL0/BjeL6EWc0ZzIFSL7sdwuo0wOnnUSUSqE7/sqJ6W0OTGsx+aRCiE4tFzzoby68
	 QrufXR2zg+lCz4yLP9dDnnf3Ik70d8McVBe9WV2LD9wS9RMYl5GDkGInfUU+Nq32BFVJT
	 c7SGL0vozA11/bCrpClJT+5K18gw2VbochT6NPmccvA4FjIgi446/CCB3NwmGAy0xrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C7+W7vkV;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F94A606A320
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:31:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F94A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C7+W7vkV
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a32576da88so80143f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:31:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797471109; x=1798075909; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0yQMOU4GAVUB7M1MvjnuNyDLJRYRRhAWgHiYSr6OITg=;
        b=C7+W7vkVas52KGD+y6StIawbal4O3xW43g7wZyBqFFL+2hV+Dac1s5zsVa28wcv0FS
         HRSJBA72R4FK4bHhwN/jsOd19G8BuPxaDBlll3oEGd9c0j3ey7rW4FEyFxz3IEhSfFpv
         6iuuoSo0gd6/JnXWEBNW4l75bkIzHv8HMJXG7Hq4kyjvsswN3D0U0UXe0Y0hlN2nQMhe
         E0xmqXQRygzrf19Tk9NE//SCLMeu8E/+4wNTeMZOmKP4IVfbNpuYcVJodg1OpVbEijQh
         BXWsq3eUphjpPhqYOIZ9UyRaDPlN0DI6O7mVXA0Af7YtdnmJKKrPM2kkBkpdG03XT7u+
         YE5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797471109; x=1798075909;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0yQMOU4GAVUB7M1MvjnuNyDLJRYRRhAWgHiYSr6OITg=;
        b=wr9X9v4F+OOlBbfvsqpRJUb5h+fxTIvHAWd54Tn7UWWtts67Usiad03ZABL8sIcY61
         U7sub7G5Do1XKOs0waC1erGX/Qw4lpRd/qFYUzPTSxxOebQ2Yt27V0ocPNdkMYeZm0pC
         LMMjSU9HenfMMFIdclC0i+suruEw7jRrK8wfCA5Y2Krj+uRJvFOatsZIxRFQkdCCoIuM
         7xiuLxvwnvU33FiMmg0lC1Ps1flChwdTLbr8bVrmEIQx6ktScelPAPGEWk4Cs02g06U+
         b7ktz7z54iCW3nIZYivQLoya9tKmwKiRQAjnY/dtQ6rtBMiBsQE+V64+IomPSreA75Mv
         uiXQ==
X-Forwarded-Encrypted: i=1; AL+hErESZKYcyPPkbViz5XbvWbKDIIgrzxEa2FZjGbVO35rgjz66nelNeF4z2CI02qddKyz/pMIBB4HcYdUua5A=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7EIHp/Aq9Jl0PuhiN1OBWXhCzd8JLodbW6461ynncwf9bFKwn
	eQKcV+dBPQ0lamcVuIlcpkOOBtw/lClEtboLJUUyJOIKh5H0A2GUWneM
X-Gm-Gg: AZFdTZd7jywsPWvb5FYmNBAS+Mwl1Zc25pr1ZrIC8eFWecFWxJsJw7bsZcn1fu4dqRB
	JvDkydCcDL+udWSD/j7Hno0V4wNWYDJexEvDRv3bEWLJOU2kRgPa5lGpybIXU82BKmKFgknnruE
	q5NQV6tdgrjI10+fv4WdnXCMGyytb7XcEugLngS1Pc7I4elBwe91VmdH2qmA0JwqkV4tcVGupts
	LNslywolohFga5qE6L4yknFSQHpa3ESyqrjCrG6IUAMCxm26R9iVjXzYVok6kv1Jr5xn5hB4LMq
	GXYHgwQKGA23ZuuCpQ+mjvtRpEUpGSEKy4BPE2R66TFnwVdZcu74SD3608/TH87RnbFlUib00VI
	iacG9vfxHwvqpS2r0tfmtiNrlhuick4OKON3//VI8UuRSQbvHynNe1r3VnwCaoFeqD1L2+2NQXF
	0pgyYY0hH80fRDMp/qc7k2RrJQOyulKoo4GRW/0eZskR2SdOR8oGIfPscV5PxG4UAZXdOKx9dnn
	LTTBzzb8PxqT++5X+HsFMEVS2Hatx0O4HhrXQgTQ1ST+MTaP2Kc6fsz4lT5pisoJ0UVAgMY/TWM
	PC7kDGoHDgDk2vniOlGoh5Bw0NMKuM0Dx+groUALZ97oQNkXB50v1ttFuwJt0/SuUaZfjWq/Ert
	pAs0GslCVgkZDdaykH3joaKgnjPxNZe4rCNkoi5GarhQMFG1YaA==
X-Received: by 2002:a05:600c:6308:b0:4bc:36a1:e30e with SMTP id 5b1f17b1804b1-4bd9e0df38dmr4416655e9.31.1797471108750;
        Wed, 16 Dec 2026 17:31:48 -0800 (PST)
Received: from [192.168.0.10] (catv-78-139-0-46.catv.fixed.one.hu. [78.139.0.46])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcacd4sm142621685e9.9.2026.12.16.17.31.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 17:31:48 -0800 (PST)
From: David Virag <virag.david003@gmail.com>
Subject: [PATCH v4 0/2] Add USB PHY support to Exynos7885
Date: Thu, 17 Dec 2026 02:30:31 +0100
Message-Id: <20261217-linux-phy-next-7885_usb_phy-v4-0-ffd69bd78024@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQqDMBBA4avIrDsQ05+EXqWIGJ3UKSWVjCkp4
 t0bdfm9xVtAKDIJ3KsFIn1Z+BMKLqcK+rELT0IeikErfat1bfDNIWWcxh8GyjMaa69tEtdu5ez
 8YDujPCmCcpgiec77/dEcluRe1M/bEtb1D++HH6h/AAAA
X-Change-ID: 20261217-linux-phy-next-7885_usb_phy-3bfd8a70fe0e
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, 
 Sylwester Nawrocki <s.nawrocki@samsung.com>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, 
 Umer Uddin <umer.uddin@mentallysanemainliners.org>, 
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org, phone-devel@vger.kernel.org, 
 David Virag <virag.david003@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Paul Menzel <pmenzel@molgen.mpg.de>, Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.15.2

This set of patches adds support for the USB PHY on the Exynos7885 SoC.

It was split from a set consisting of DWC3, PHY, and DT patches to
support USB on the Exynos7885 SoC [1].

The Exynos7885 has a DWC3 compatible USB controller and an Exynos USB
PHY that theoretically supports USB3 SuperSpeed, but is not implemented
in any known device. The vendor kernel also stubs out USB3 functions, so
we do not support it.

Changelog is filtered to the changes relevant to the split out changes.

Changes in v2:
- Use unsigned long for set_ref_clk_rate
- (from Umer Uddin:) Error-check clk_set_rate, and fail if returns an
  error.

Changes in v3:
- Add Tested-by and Acked-by tags to phy driver support patch.

Changes in v4:
- Split out PHY changes to separate patchset
- Rebase on, and fix compatibility with current linux-phy next tree,
  and fix typo in commit message as suggested by Paul Menzel
- Add Tested-by tag

[1] https://lore.kernel.org/linux-samsung-soc/20261125145458.2594179-1-virag.david003@gmail.com/T/

---
David Virag (2):
      dt-bindings: phy: samsung,usb3-drd-phy: Add Exynos7885 support
      phy: exynos5-usbdrd: support Exynos7885 USB PHY

 .../bindings/phy/samsung,usb3-drd-phy.yaml         |  2 ++
 drivers/phy/samsung/phy-exynos5-usbdrd.c           | 27 ++++++++++++++++++++++
 include/linux/soc/samsung/exynos-regs-pmu.h        |  3 +++
 3 files changed, 32 insertions(+)
---
base-commit: 495f98f8dc61da7c5d9ad11ac7d07ee2cd2154cc
change-id: 20261217-linux-phy-next-7885_usb_phy-3bfd8a70fe0e

Best regards,
--  
David Virag <virag.david003@gmail.com>

