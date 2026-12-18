Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797601215;
	b=2skj2GFTo5LINVmnF3RqdAWe0gjhARlOGxAgpdR3SErEZDWtl+NToiNlXVwARokcHe2r
	 lEtWJYVTXBp2q59zyR0BFuAvYr7Wm4IPtUB/a3tueDYoVEgabAsXjPBt5KQhC5meFTvye
	 On7ysFjzuIRgXH90zDPS/b//Olf85KOIH9TNHOV1iF25RfwqiKG3sXOowRbeEZ+fDa2sZ
	 SAqG+8GMYGdNfIVBBfGzUcO26qoDfxrijovRyg/U/AfFy3AhYwhCizCpVgDtt6Qbz6mFB
	 3rhfFEn0AldPg9v/UTGysJZMpFz3YsXVGYl4j4Jo7+NvKLDlAO2vRwwKjxQSs14IcsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601215;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=smHVh7/md0rJAttbgPwzrdttOBwY9x7keP9JFvpIPsE=;
	b=DfHlntkhZrCnSUORX5V8U6IsqqD8GGM1HoOCtyB4r1NNrQlIVwUal6i/ZSo+2o8PYmdQ
	 p77Ca26gkIODNCrourY7qZTc0ezs456FatrXvEAygYfXGHNWLdfseDK0cscKqTSB1wD+J
	 vQ8LLuKlupp0N5Aw8wvZB4VhgjjnGqJ5I+BOk8tQucLQU847J1HQaQdCQVSlkpH/z+W3a
	 JQTAlgiO90Sl5jLtEtah8FZarSGjuvP6WDBHeEYUV1MfFi5qhq9lNkuhYVh1vUQCQ6MZg
	 nHbBe1spzaGZV7AnG8KrcS4s/cIHpjLWq3KMcm1+mYek9/kAWCubVXwdq56Ikmh3+qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PKeLsNxK;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4506B606A33F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:40:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4506B606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PKeLsNxK
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c5690bc00e9so335543566b.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:40:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797601213; x=1798206013; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=smHVh7/md0rJAttbgPwzrdttOBwY9x7keP9JFvpIPsE=;
        b=PKeLsNxK609lOkc+K1rRqHtwxbgTuVhxLAPPPj8FgPCp/Xo4Y+mMNSGIZFb9P3xw9s
         8HX3MUHFcKkQlXDiZXWz0XukkX5tyZA9bkzqn/6IUUHuQl9q/do3OkofkNu6lrxsc+3i
         JU1YbvrQZGkg4/v6xCMHWRwGfthjjjuHux8G6mGshy8hGyi0lyApeFkIZa1qzw7ZfSWc
         rsrVHMk9/+/Pm9ynJhmTVOnK49DBR5uu/nu2nBotlf4EcTUQx0VGQt9GGtGxg9Hh2Zzp
         YaoQVU3Qi4vCw584OlbEW9qBvSBwtXdYTB1tYRCu8/MZ0wRX+veHdBeljwtK0z6CeQZ/
         A76g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797601213; x=1798206013;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=smHVh7/md0rJAttbgPwzrdttOBwY9x7keP9JFvpIPsE=;
        b=huRsRgeZGNglWA5tQCfSJnymudowfjUd9r3/uSbyV74o215CO+Pod7WKTzYahmaj8s
         8zmFep0u80nIn2f82dAMMUbA5iXGpG36aMZvaRjeCewTBUmrYkIETg8A1sILyubLvTdc
         T9ptoKcDT2hHs4roy7elS80q6I7ELh4jkXPrxDffuaIWqkF9zW/LMi/zuoVqgBQFQc+5
         othYLrZPkb3e/9C5UULlQ5ZbsUR9XNKjfPI0oVzbcex2DvBqzPhzLSDsXOU3nAP+Ej/f
         kwymtfrO8WFXlMglhqAvyNFBr3Sp4UmuiWGa4xN0FnZFrpCf2nSB4fby5/cGOQaERWBX
         3v3A==
X-Forwarded-Encrypted: i=1; AL+hErEFecyHZ2COGE5qPirxyDNFql91CTFBgiQ9jXnndAUAgZ6X6oyNEUNL69PlH5j2dO0woI4lEjkOwWgfbms=@vger.kernel.org
X-Gm-Message-State: AB4q+uE281TjlwpNVgSx0Y+Aqam3HXt9YV/FZJ226lQk8UDNjtLxA6+V
	iia+h+T+XCCq0MnAYn8I5ILeFRpcefTQLfwcU3DBP470TqabeQMi+wQI
X-Gm-Gg: AZFdTZesUdRO3+LLQv82n2gfZZBdSVP39ttj5VWqBH773IPJgGPPvn6i6nJaURa4KIY
	FiwcW2BsmVpwj3h5bLaQj7F09JXMJhFIaNS0wHhuyCiaXB/gDxf3oQf4Sp96iygNsjuIgXDCSXO
	FQKjKhY4WkfZKVJU4mAKZ1i/WzywNtiiS+86g3mTDRA1d6TBJN8XsuUjMIZs3yt2w9B0ghm2Yna
	hqQsgPbJ9L5l/sT0TX3lFA76JularGJP3Ku0/xOAcCCOYa13tXU9C58uhw4mEXxdDvQKTpYtu/3
	EfimWHUfSpfLWpUUmHLycaHXj9cF9essbhRqo/oAZfLiNjrM2cxvYVJrtQC47F9v88HOBRAaZCt
	Pt2bbVR0zauprvBv/orVhgJQxU++Na7WKbzx6441tRQBdVmc/zAZ7V/URAkuqYLEOrIQKic8ZAw
	0qpRz+OVRtfMBXn94GH/A7ikYS1/3XCtcSB0E3Zpsk1qVp+ig7XZ4QgnAu0ymO5BTgWvI2iy5rj
	WQhPk+rlq/bZ3moreyVZxfakmAiEH6GnL27GXIULFLFVMJq0ixAmSoxAzRw/SEpN5f3VbXKHs/R
	GMQi5UJir3oo5riS78Ffo0kgnhi0yBXhxD0HQm6zxf8XC2ljoz5j/qM287Y+NyQ3
X-Received: by 2002:a17:907:d9f:b0:c55:47e4:6869 with SMTP id a640c23a62f3a-c56bfbc519bmr176968566b.16.1797601212621;
        Fri, 18 Dec 2026 05:40:12 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ecf0absm262451866b.57.2026.12.18.05.40.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:40:12 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Subject: [PATCH v2 0/2] arm64: dts: qcom: sc7180: enable GPI DMA
Date: Fri, 18 Dec 2026 15:40:05 +0200
Message-Id: <20261218-sc7180-gpi-dma-v2-0-60700ae295c5@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/12NzQ6CMBCEX4Xs2TW0KH8n38NwKMsKa4SSFomG8
 O4WjBfn9iUz3yzg2Ql7KKMFHM/ixQ4B9CEC6szQMkoTGHSsUxWCnjKVx9iOgk1v0GRZkSZNwYo
 Iwmh0fJPXLrxWX/bP+s40bZat0YmfrHvvj7Paej+5/pfPCmPUJmfi+lSc0+TS9kYeR7I9VOu6f
 gBklUn3vgAAAA==
X-Change-ID: 20261111-sc7180-gpi-dma-a77963d9e1cc
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, cros-qcom-dts-watchers@chromium.org, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Erikas Bitovtas <xerikasxx@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Vitalii Skorkin <nikroks@mainlining.org>
X-Mailer: b4 0.15.2

Enable GPI DMA controller for SC7180 SoC. This can be used to
make access to I2C, SPI and UART peripherals faster.

Tested on Samsung Galaxy A72 on an I2C peripheral, in particular the
Samsung S3NRN4V NFC module located in i2c0 0x27. The peripheral driver
is not upstream yet, submission can be found here:
https://lore.kernel.org/all/20260811220135.472380-1-jorijnvdgraaf@catcrafts.net/

Signed-off-by: Erikas Bitovtas <xerikasxx@gmail.com>
---
Changes in v2:
- Aligned interrupts by the property.
- Left GPI DMA enabled on SC7180 by default.
- Updated the author's email.
- Link to v1: https://patch.msgid.link/20261112-sc7180-gpi-dma-v1-0-2a8eceb49563@gmail.com

To: Vinod Koul <vkoul@kernel.org>
To: Frank Li <Frank.Li@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: cros-qcom-dts-watchers@chromium.org
To: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: dmaengine@vger.kernel.org
Cc: devicetree@vger.kernel.org

---
Erikas Bitovtas (1):
      dt-bindings: dma: qcom-gpi: add SC7180 GPI DMA

Vitalii Skorkin (1):
      arm64: dts: qcom: sc7180: Add GPI DMA

 .../devicetree/bindings/dma/qcom,gpi.yaml          |  1 +
 arch/arm64/boot/dts/qcom/sc7180.dtsi               | 99 ++++++++++++++++++++++
 2 files changed, 100 insertions(+)
---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261111-sc7180-gpi-dma-a77963d9e1cc

Best regards,
--  
Erikas Bitovtas <erikas99876@gmail.com>

