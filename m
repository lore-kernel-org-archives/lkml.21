Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797975006;
	b=LsVkXk08x9zO2gvwwQF+AiI29p0//ND6/6VsUXZsRTg08LvM2aaRILOtNMrFJEvQa/9S
	 /5KXDO8wARPycIxUBDTB8xrNkf3UqwpCxm6FY9Jwoo1FqJ/EsDHB7WPUBJN7MhWuWXnYh
	 aD41MPc65INgk6jLUUBCrTQsaXU6BloUzthweH1pLnQTAiBKDRbGt7/DvCWsR7iJaCmdw
	 AFb7ESuPt1kTv3rHzZXFKKEUcGFqUXL7kYGNNSITXye/W9QSDwKkD1/2RXp5bPQ7zE0K/
	 2jVrQLFx2BppZNC5ua8FSnW5OscE9I2P7UxayWDI5gAgsWbVXLrTccpxkmiAQVJAdbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797975006;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uwSkUvnW8DCqSl5KUlHPbkOgDrcUozj0eJGV4v4Id9Y=;
	b=CJsLkx51lbvs2ru6TDWhocmasaWrkLHzjM07Hj6O4jGXo47BNdnhi+FwqOPmwR3qeSrw
	 MiujRjYqZULrogfoW7ziSgoBCfPfAc7/ZWW5W2DYYkTK9OjedPqysNkI8MOwSqA774dsf
	 FrEVWb/hupaVfEgbPsRrnVVKbxL0XurHFK3ljeOXDN7H7fltIHgXD8REsAa/nZcFNgUwo
	 YJiKilBaPsrpyWxZj7KM+8uijQkmXe32ZsMg8um44iEAsUjeICVpNHAoPpk9P23dcoNm1
	 NfZccCgcm9JsJbojcEJ0Ap7+gAQoi4mX9eIL06vmCrtseXZTKx2kSGKG2ZuV9DaqYeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="f73C/+ev";
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2F72606A334
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 21:30:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2F72606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=f73C/+ev
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b7ddb99db4so1542094a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:30:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797975004; x=1798579804; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uwSkUvnW8DCqSl5KUlHPbkOgDrcUozj0eJGV4v4Id9Y=;
        b=f73C/+evJMzKAVm9tbKrMIj9yF9xjxoSlznP51/2kD/fEANH3wLdRCDhj4Dt67TNMr
         3QUfF3Agp0v5MFNkoyfk0oizjoMmrMBGSGm81YPUiZ/pxHHz8jCO+KUr40ShcSkje2jW
         yLKeC0c6nSPGztrkHIQI0C6TqiUVbA5Q/WvEVRq3a3srbzP0HMI5fyqDORtfEAO7kS/E
         KitQpX0yuwJviMh2FoDGs+9dozi/C83Sx47obv88RRUfWNRGPpdb5BlNR24or+QbwH1H
         xQBbgkQhq8s6p6zbQCUZzSLeTa8V86uq+L7ggFsz1nQNCRqHPpMwDs0xaIwufJ2r4NdF
         ZLgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797975004; x=1798579804;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uwSkUvnW8DCqSl5KUlHPbkOgDrcUozj0eJGV4v4Id9Y=;
        b=FL3G+5hSuxI41kGTdVLGAP9qAXEYgLBBwnCacGxcxFD2pCH6HP86YNKmkh/UfaZj3b
         zoqilAbh4WXPDwGILInUAhhDl8qZxIOm1tkR6KvbFJbM2Ex9Iz0CdD0K7tha3Zor+KoR
         7RpoGPR/HQ0sl2G4W9qKhDmB9lPDhcg41JcPo+zJK9/q9rkqimadT+Y9pHAfpKJU7QZw
         HQPq2feTr9IpeKr/3oEk/ueRNwHyCquv5FNmYqhCMktoep2zPc7hiyjh12TIMPnN9Vgj
         Fnv0vxDUpHS7D7ADQcOF/WHs55dPC6bPOvlatYGCmWe0TtYouhTFqO3B52kQkecPAyH1
         DItw==
X-Forwarded-Encrypted: i=1; AL+hErEwn/Bce0uS0vUcoMx6pitOnOoxKWTovRI2bZMiT78s7nJ2mGOTsXUJPHPQPtr6sNS4DSguoSKs7KcO0ck=@vger.kernel.org
X-Gm-Message-State: AB4q+uF++YgZLxMo6gaQLn2x4EjLHYCDK9eSO3Jp39lWFugzT0YgpDSD
	R8KVe3prxH7n3S/xpti9KlOKlZ+8Jbmi+9eahDE6PauvJFu2HPh0N8i1F0RaPXGcFQ==
X-Gm-Gg: AZFdTZeVRQfwseuPjELxnuFxXb69g6lNEPxu1JnxS165IwpIlDJhQxDrGreR4XabdjM
	iFV0+7b3AKpopIa59dk8GIoA9zEuwkW4/5+PUHTzTVIqsVd2i/eLShW0zxLhDJbSd9N3z36NYcr
	ICoypiccbPjh2aLiVT0u7rOJ9FiZdbtiOQhBo7oU5slD6toIX/VhfN6jk+8Egf+a0Qk5yFzg7xU
	SeI1TJmyEkkJi7PdwKrUjXNBlxabZcdMOY6BcGH7Sg8a9Fp3s5MT2wibxyr6SoXtAbhzY6A8618
	gErie6Eq/3mrrdCXG9kFt6TPWzI/j+1R3jw6RRjeXMKD4Ub5sFsFoxU8oqeCFmfO+b3B+wm224M
	j+fSbgsDXgSklplYd/y+0/x5o3lqAeUc2lsCMCvDTASDX9UwSGfnujzCqWdFWEJNn8ITreS3+C5
	YxJ7lroOkuStt9vkadBMWFOL8blmR0OVQ7bBcsM1HVS7yK62sOxvJIbqOZvMG1WiwzROhe5Oz7+
	0SAj21osp7iKy7RLvN+IsAKigHjl4SE4Q7PbM7vaJO3/0lKOcQ53OOxx9wuGc4xpuRipdNsPimT
	MBZmPAl/nAXRgnWN5zMn/3zBzyUfn+/gD2aX617WU6821aXPCOZd1UOITxr4HG+a1u+BdVcRy3F
	8iutjup0aXjKTpMKcs67TkmZiWwQ5di1K5B2W+/gab/HjxEKRAyboCMApRO9W+PNKe2peqMstEY
	1xIDy29U0B48NQEevf2gETeKNazbvuF5hfLXhnDEMtWn5l/ZlqOL3WUKvRKliMnwC9/iL2XJqBM
	1s4lDv6ydjyiFhvg5kjWH0F3tET2EwlMew5uGid87X9l8NI1zgYpKR/w4gp8r/Mz8t7OT/3DfeD
	ddK8nytCkzjS12bl/m+kcHNINY2c1g8=
X-Received: by 2002:a05:6402:cd8c:10b0:6d1:c8a5:cadf with SMTP id 4fb4d7f45d1cf-6d2ffda18d9mr1461082a12.37.1797975003966;
        Tue, 22 Dec 2026 13:30:03 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d077ef6f15sm2202864a12.26.2026.12.22.13.30.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:30:03 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Bjorn Andersson <andersson@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>
Cc: Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Abel Vesa <abelvesa@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Taniya Das <taniya.das@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Robert Marko <robimarko@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] clk: qcom: gcc-ipq8074: pass the USB3 PHY PIPE clocks through DT
Date: Tue, 22 Dec 2026 22:29:58 +0100
Message-ID: <20261222213001.1600696-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

The two QMP USB3 PHYs of the IPQ8074 feed their PIPE clocks into GCC. The
binding does not list them, and GCC finds them only by their global names.
The PIPE clocks of the PCIe PHYs are inputs already. Do the same for USB3.

GCC falls back to the global names, so existing device trees keep working
and the patches can go through the clock and the DT branch separately.

Tested on a Xiaomi AX3600 with kernel 7.3.10 and both controllers enabled:
clk_summary shows the PHY clocks as parents of usb0_pipe_clk_src and
usb1_pipe_clk_src, and the first xHCI controller registers. The second one
stops earlier, because its USB2 PHY gets no PLL lock on this board, which
has no USB port.

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (3):
  dt-bindings: clock: qcom,gcc-ipq8074: Allow the USB3 PHY PIPE clocks
  clk: qcom: gcc-ipq8074: Align the USB3 PIPE inputs with the binding
  arm64: dts: qcom: ipq8074: Pass the USB3 PHY PIPE clocks to GCC

 .../devicetree/bindings/clock/qcom,gcc-ipq8074.yaml       | 4 ++++
 arch/arm64/boot/dts/qcom/ipq8074.dtsi                     | 8 ++++++--
 drivers/clk/qcom/gcc-ipq8074.c                            | 4 ++--
 3 files changed, 12 insertions(+), 4 deletions(-)


base-commit: fe13a9e3e62e03e2d6daa2754c77a6377b1b12da
-- 
2.53.0

