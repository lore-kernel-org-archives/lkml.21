Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.188
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510827;
	b=xjU+qDRwBfwahkwLjwrMcYyOl1n7BNvRd/PJaJArJrnX4c/9LOyquGO1K431uaPdLlRp
	 xaB/LvCudCro8IA4HzgCXLoyvtZAodMt5TGUqVfp6CQqmlJJNs4tQsABgZzSEv9YQ3omu
	 m6VPJbEhQ9eRc7wKuIRxXZa4wGZ4HJR+Be94W8VydWM6GiXj84s+adAqmPJsueS0c/wOd
	 rpALwGdcdT5NQgbcluwZ1Lcvfw+N3yZdXGRai85vtfV2DGuVWKPJGJemQF1mQJNL7IrzP
	 bLwXVXpHxMbc/OYOUXZgISGQMT/lI+mTbZYK7xPIiH8D+lpWzMjAh1iW5JDtKCv2rvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510827;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=O4y1Raq2ClXUwVbDKRwv1lwErwX0haNheg4zzohFkTA=;
	b=LlhRAF3fhdeJhOygJ9P3WpbmsLGdF0D+04dweQquNLOS11DfJ/KP5kVYRQi0FVmzPvOU
	 xue0bKp6sjtM5xqHKpElFkh99iM8CYzmPjlASiWHGjfaftYDdpor+yz0g20PmLHlW1XqH
	 DJykniHT4V1VRy/uMe0iYIxp5K8+0OW5wZoSQSDn+LDv4IRos6C9VSN0oa8Od0SpWP6sD
	 lpZaWIAcRDxxtGwiCN7LB/vBeE1wdoofBADBDYLerqJrZkPLK5yWi0UxZXN0rPSzPZlcX
	 PBIfj+fK8SdVYnp6o9UPfnLVCcAQfYhe7OLzhyRJCmjnRQXaJjIAGiJ/0ngTpyJKSQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=daika.dev;
	spf=pass smtp.mailfrom=daika.dev;
	dkim=pass header.d=daika.dev header.i=@daika.dev header.a=rsa-sha256 header.s=key1 header.b=mHew6QEi;
	arc=none smtp.remote-ip=95.215.58.188
Received: from mta1.migadu.com (out-188.mta1.migadu.com [95.215.58.188])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1DD5606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:33:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1DD5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=daika.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=daika.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=daika.dev header.i=@daika.dev header.a=rsa-sha256 header.s=key1 header.b=mHew6QEi
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=vCN2W35p4wmO+ul7P6QXsq8u0PXsnX4YsOzc1PSAWug=;
 c=simple/simple; d=daika.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797510824; v=1; x=1798115624;
 b=mHew6QEidLMTFm/LpCHkYFt3cLAwoGvliFdtBtmgnkbmyzxFXfaYpeFH/yVMd+9bp3E6iXrn
 uyTnlbxRcoIMrFyf3+vQP4Z9RpVH73FOAhzLj9TntSAIG7UMYFw2aJGLB29fWEg35UyblwkFKM4
 STjyhzGXCvvkbS3Vt+W/W06UlKRv8CmaMg8MsQLMgU6nnYovpn4Z24eifFLJqgCCb7y2E9ujRWG
 z3rwumV4scxWQcV6zWv50gE6ngEMP/E4pkkcgWvZ2/2SEUxDlvyY7KFTFjSZfefyyJOAsamkp34
 ICCpQr5LIEdotTMBpfMBwKlx/80lw0TIKUUxAwpMKK1lw==
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id c1ba010690d5fad4;
	Thu, 17 Dec 2026 12:33:43 +0000
X-Mizu-Trace-ID: c1ba010690d5fad4
X-Migadu-Flow: FLOW_OUT
From: David Lishchyshen <david@daika.dev>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Jerome Brunet <jbrunet@baylibre.com>
Cc: David Lishchyshen <david@daika.dev>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org
Subject: [PATCH 0/2] arm64: dts: amlogic: add Xiaomi TV Stick 4K (soul)
Date: Thu, 17 Dec 2026 14:33:12 +0200
Message-ID: <20261217123324.454337-1-david@daika.dev>
X-Mailer: git-send-email 2.56.1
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

This series adds initial Device Tree binding and board support for the
Xiaomi TV Stick 4K (codename "soul", model MDZ-27-AA), based on the
Amlogic Meson S4 S905Y4 SoC.

Device specifications:
- Amlogic S905Y4 (Meson S4) quad-core Cortex-A35 SoC
- 2 GiB LPDDR4 RAM
- 8 GiB eMMC storage
- Onboard MediaTek MT7663U USB2 Wi-Fi 5 / Bluetooth 5.0 combo chip
- White PWM status LED (PWM_G)
- Micro-USB power/OTG port and HDMI output

Notes on testing and limitations:
- Bindings and the compiled DTB were validated cleanly with
  dt_binding_check, dt-validate (full kernel schema), and checkpatch.pl
  --strict.
- Hardware configuration (eMMC, memory layout, PWM regulators/LED, and
  GPIOD_6 / GPIOD_10 Wi-Fi/BT power and reset lines) was derived from the
  vendor DTB and verified on real Xiaomi TV Stick 4K hardware running a
  downstream 6.18 Amlogic kernel that carries out-of-tree S4 USB nodes.
- Because S4 USB/xHCI nodes are not yet present in upstream
  meson-s4.dtsi, this mainline DTB has not been boot-tested end-to-end on
  mainline yet (the stick boots external Linux installations over USB
  OTG). For reference, once upstream S4 USB support lands, the Corigine
  xHCI controller node will also need "usb2-lpm-disable" to prevent
  MT7663U bulk endpoint timeouts during firmware download.

Tooling disclosure (per Documentation/process/generated-content.rst):
An AI coding assistant was used during vendor DTB analysis, hardware
bring-up debugging (including USB LPM diagnosis via usbmon), and drafting
the initial DTS and commit text. All changes were reviewed and verified
by the submitter.

David Lishchyshen (2):
  dt-bindings: arm: amlogic: add Xiaomi TV Stick 4K
  arm64: dts: amlogic: add Xiaomi TV Stick 4K

 .../devicetree/bindings/arm/amlogic.yaml      |   1 +
 arch/arm64/boot/dts/amlogic/Makefile          |   1 +
 .../amlogic/meson-s4-s905y4-xiaomi-soul.dts   | 192 ++++++++++++++++++
 3 files changed, 194 insertions(+)
 create mode 100644 arch/arm64/boot/dts/amlogic/meson-s4-s905y4-xiaomi-soul.dts

-- 
2.56.1

