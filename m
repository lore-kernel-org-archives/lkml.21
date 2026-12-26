Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798288727;
	b=KcL4BTk3uCzJ2O+VCB4MTbc+uSIY21qW6qPIUlXs5Zup54ANWzoTOULtx0bgeXDwJLO8
	 CXiPia5hgIRsWqvdICt2HX21By16LzkR8rE1ttOYS9gqy3boHNQ5pIG6aKVHRvbxnlTPd
	 WRgV8AeLdW+kyx5MWqmvLjDcQkv1xXoCcqcxrPMm7YJr1l013Th/KLFw0IRi2K2/BGenK
	 +bEL0YFM4GRw/93EvyPw8rrVBSZPKBbzRuDzoAIFAAlVt06UWb4bA8n6Jx9Eh6y2dmKQE
	 rC2aWbY/jTVRa5/GbYeiAaAs1kU9Tzgvd/R364Ikp6sJaQ+6XN3MJNF+eVe2vRGkPLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798288727;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xiSshnxgdP/gjyvku8bMyZ5x9VRhZ06jl+qAgUplGC4=;
	b=EeaC6po7vBl3dQa3TKsGS4Y6QQ8gJryN4bQ87nKlQ376LjPMm7bpyHLTe9/KXJjmOtxT
	 PsukQ/hUaEGXSd5vhfuU4VEeQr4elXx94ye8fNvnZWPMBaObScbhsJmnu9mV3Pb1I6B6N
	 6witcuim9T2qslpKbUTR/1KRJbrD5/5NvBEeDWIA18lX9yXSWL6RpQMVTasHy4sVGFdc6
	 bSN6efquO/uihA5PldAQDEvsIcwgPr+2LIaFLhdCDUIyJc5Kp9yG75jArdFcxh8HgiVyH
	 NE7wv+La/rgVwHr1M66LMvBwGFn6yqEjj54FalDImoQFZ9t3FBPhtGAUcSF6iwRAFDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rkDcV+gz;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C165606A320
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 12:38:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C165606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rkDcV+gz
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38a456f1491so2400504eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 04:38:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798288726; x=1798893526; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xiSshnxgdP/gjyvku8bMyZ5x9VRhZ06jl+qAgUplGC4=;
        b=rkDcV+gzIr6GQtJ3A12mvc1azUUQTrmmATIQtyQE/jZn1k3q0LZ6O37kqhAorrJ4bz
         Ugyk4BXwC51pPUDpnNSc0Uhtd1npf9KB6Or7Dr/hogz5x9xERijWa8/Dy78GSpbn2mPa
         YN3LnMrKtCcqTOzN4AYCicgGF0k8SzXw+0EPKlzgTXvH+qTr2dxewld7jgNAs7/FVpsx
         sOyDr1oLe07I8W9boVCFul372cZ7jPbEYBtYIhJJgLRoK4Za8PT3g9lEOLvrzbgFrp9R
         1o6asl8KmwkIHTidmc2Y6QloNAaowQE8Y76jTXb7Q77k1Wl9F4SFOU1QNmZJ389+v/GV
         EsAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798288726; x=1798893526;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xiSshnxgdP/gjyvku8bMyZ5x9VRhZ06jl+qAgUplGC4=;
        b=UMXIU8vCA0b1fKYjaWLEqa3lwuHak6LYCCZJTwKRPqbq/NiL7jQyBXPXuEglEbAwJU
         3t3Pmo5Wb8OSeDcOfL+JKypVwQr8G9VdGlZBtoJSH9EfnL+NpxIyPsIvIfOETBKEkfQz
         mOzAOuQQDBdtxqadNR5/JxPLlh7dYi1d7kX69zjfLORCyQMHkoxMPfm1WV5V9N1EmuIx
         kQSJPa2h0dDntwbUe0IduZCN5OsVrjSdb7xiSKbbmv6h5YekDUT/Dbas2jSPxQ+QxwQR
         5IxLjsGUaZNoJ8pMBU0vD6WjlixX4+b81quAD7Ccrc7t5S1LNYQSD24/9Q7UyU9P1Zj/
         09sw==
X-Forwarded-Encrypted: i=1; AL+hErGWd9NNM6ji/DGrWXULab7+Hq5ZMCQyEYrEm3xDoYLRc5tgziULHkYNk++hJE3jqCw/oXSlb7NFe777YrU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGapXViJY2lk0scL0r/me/3VSxQwKxQgJF1yco4zbtdSlIpyRL
	cXYjsR/nchBp0peJjSIA/HZIBz8FUnHCyetd6tMpY5g0PyX5KKWPtR8f
X-Gm-Gg: AZFdTZdWe2xO7kvUYsdIhUDf7fjxxnVwsKCkZwjD84+U0a++CgKS/Hyi4fjrqPdPF/S
	mx8IqeXqspCIZwYsDuhAI9ZNZrfpgccH/Piu2MXPJB82kclQrfLdsdeN/O+Ucgq/UNCvfysLA6C
	63zpw3FfgveeJM4QBrk57fSqzLiMhfic2LFvoMSY430nhEvPKAxhOzUsD8NTY0eeuuKUHf/FNF7
	CjrZOzYDKhRScc0nEKjuUgcoom9o8E2OHDci5r2+vw3Xf+mjyw3v4a6/QNFI3+iyIF7udeZIK+H
	hjokS/I6q4EM/HdxZpXR3sKa0dXJJ2K+lS9K+IGmDSbTLFr2jNSFEdlqDQHzMdKeJItBdc23Aqb
	h+XaSDmYbsYqAwSWf8AbyIlrixhzwcimeaV0shY9sry/6QKxS/Y9qu69M3abXQe64DzcFvO6prj
	ey35T38eXtG7WOVnqWNvIEHitC20HOzRSZJY+tkUqtwMF9BYDqnGj6S519irR4eixXwmrb5MXVR
	ZNula8InMMNwTQ+RjxvUwutNMXDKTicOq9+ZzWUk1t5z2obxAz5LWNKpvF1/+NSu/Ziu+GoYhW8
	bVpSWU7+MkeDN9YO+57Mm1LKZbl5gAd3ZkR/RY6y7spwv/ZbL1eOvMkctOz7/9CRTeHBrfWx9Go
	Q95JNDuEeXFN+rOygY+fF01z+uEcItl5Vj/yKJP8jrqnoWpTR5dwT+SkoKAGL9U/wu3yNKjImU2
	CikTG61HpGBxDedQNTUwDeXQ==
X-Received: by 2002:a05:693c:2202:20b0:38c:ff4f:45a7 with SMTP id 5a478bee46e88-38cff4f46f4mr14860183eec.1.1798288725462;
        Sat, 26 Dec 2026 04:38:45 -0800 (PST)
Received: from localhost.localdomain ([118.69.116.162])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm76772181c88.11.2026.12.26.04.38.41
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 04:38:44 -0800 (PST)
From: Adrian Nguyen <thenguyen1024@gmail.com>
To: Sebastian Reichel <sre@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Casey Connolly <casey.connolly@linaro.org>,
	Adrian Nguyen <thenguyen1024@gmail.com>
Subject: [PATCH v4 0/2] power: supply: Add Qualcomm SMB1351 charger driver
Date: Sat, 26 Dec 2026 19:38:24 +0700
Message-ID: <20261226123826.63923-1-thenguyen1024@gmail.com>
X-Mailer: git-send-email 2.98.0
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

The Vsmart Active 1 (SDM660, PM660) has a second charger, a Qualcomm
SMB1351, next to the one in its PMIC. Nothing controls it in mainline:
when qcom_smbx stops charging, the SMB1351 keeps charging the battery.

Patch 1 adds the binding. Patch 2 adds a driver that keeps the SMB1351
from charging. Parallel charging is left for later.

Tested on the phone with a 7.2 sdm660-mainline kernel [1], plus
backports of the power_supply_desc.init callback and devm_kzalloc_obj():
- With the PM660 input suspended, the battery now discharges. Without
  the driver it charged at about 390 mA.
- After an unplug the charger goes offline in about 2.4 s. After a
  replug it is configured again within about 0.4 s.
- Unbind/bind, module reloads and probing without VBUS work, with no
  kernel warnings.

I used an LLM coding assistant for this series. It found the cause,
wrote the code and the texts, and ran the checks. I chose the design,
did the cable tests and reviewed the result.

[1] https://github.com/sdm660-mainline/linux

Changes in v4:
- Patch 2: fix races between status reads, the retry work and probe
  (Sashiko); read the battery info in an init callback (Sebastian); use
  guard() and devm_kzalloc_obj() (Sebastian, Markus).
- Rebase onto sre/for-next.
- Link to v3: https://lore.kernel.org/r/20261114112155.85068-1-thenguyen1024@gmail.com

Changes in v3:
- Patch 2: set the retry deadline and queue the work under a spinlock
  (Sashiko).
- Drop the Assisted-by tags; the tool use is described above.
- Link to v2: https://lore.kernel.org/r/20261021082841.79147-1-thenguyen1024@gmail.com

Changes in v2:
- Patch 1: drop monitored-battery from properties (Krzysztof) and add
  his Reviewed-by.
- Link to v1: https://lore.kernel.org/r/20261011072135.12757-1-thenguyen1024@gmail.com

Adrian Nguyen (2):
  dt-bindings: power: supply: Add Qualcomm SMB1351 charger
  power: supply: Add Qualcomm SMB1351 charger driver

 .../bindings/power/supply/qcom,smb1351.yaml   |  69 +++
 drivers/power/supply/Kconfig                  |  14 +
 drivers/power/supply/Makefile                 |   1 +
 drivers/power/supply/qcom_smb1351.c           | 476 ++++++++++++++++++
 4 files changed, 560 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/power/supply/qcom,smb1351.yaml
 create mode 100644 drivers/power/supply/qcom_smb1351.c


base-commit: 0573359ca7a313cfe272982d817e128af914aac5
-- 
2.43.0

