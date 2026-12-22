Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.250
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797969093;
	b=sK+98QPGhr750SHOdZVUr+VVlqLst9ChiKkttDVQ49Qyqdz6RBkpqezNfbPmdAsuaow4
	 /doL/+6p5nSMg6QdVbjlJ3OzfZ5yhWef1wV4r+k88JETrUay6LQ9639r9BNmzf2Nyz2b7
	 YpCr13NRMtxw1kGnIKE6BlaHvvCIUJjFpMXZgxPY9U2xyBw4dti/P41ayuEUDKTD98lhK
	 FMreDI1rk1fBSiTMlNllItvdgvPxv82U6bWWeP7vyYvPjcXO1t+XpOaqH484jhKNqkTOM
	 7QMGkDqO1Gdij5CT3xpGMuXb0C5AmyWzBtCICBn7kbMz7npOperxofNHZfWRfNyhMqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797969093;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=JZTc0slONAf/6oM+PEBH+cSLeTsePmFmdJMu1aPu7O4=;
	b=rp9DIRtoptuaFJ6lwKAKPR/REwVsy7KSWsm9iyf3fRqwJ5kJxZWRDynNlonVT/2Oirfa
	 l7ZuRPJ0RYdgBRYH/KVp9wmvjtRU2YXrQAJM4OBrzP2eja6J+VPIgGKsKMSdfaIX4syZg
	 TIKra4aCTH/rTGGCaveG5sOTVC72b5k9txh/1Qh97NKLkOlXjQtTARCU/2+j8X22QUgzS
	 l/Nlj/IvfmrGQY5s9RJp8HOGJ1G+nlElWsiqz8o7hLWa3o76yUi9WXfMqdusmn5mLbPP4
	 n7Wi2awlRrBEFsJv7i0BXh3plbO51YXY0Jg4glEq9JQ457LKs459HNszGgSwzgr1vXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=daika.dev;
	spf=pass smtp.mailfrom=daika.dev;
	dkim=pass header.d=daika.dev header.i=@daika.dev header.a=rsa-sha256 header.s=key1 header.b=DVhL1Ns5;
	arc=none smtp.remote-ip=91.218.175.250
Received: from mta0.migadu.com (out-250.mta0.migadu.com [91.218.175.250])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85EDF606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:51:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85EDF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=daika.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=daika.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=daika.dev header.i=@daika.dev header.a=rsa-sha256 header.s=key1 header.b=DVhL1Ns5
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=dK86DzhBQaTuzoLswurm+Yp3B0iLqo/1Kq/Kce5IQSE=;
 c=simple/simple; d=daika.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797969090; v=1; x=1798573890;
 b=DVhL1Ns5tH358pb3xu0ow5SyuPJF3ehHPL8FnC52WDFEGQglU6tRWk4jAwK+hf9F6t/xEdU1
 w3oy6hmQto09OOtt9FqvxAMHtfqcMXFowxzDuOmDapVL5ABNwhysPq7tVJNrSmY/W2+FjWsoaXl
 cC3mTNL1LOCiv82lWzs2DFi0zt0aVxndGMBEk7hYXMvhi4vmWbwB0SLm3m44OG847jV5Iqt14uP
 +LQQJhWle2eZJXmtLJAkUx4K8O5upt1F0QK/OpFy380LN/1ySLlKepTKHXObEj4sNXg7ZR+g9x5
 co3ODE9SwZ2c+72IYxHYtg4n3/DH5ki5WA0NQa1BZmh/Q==
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 6e010f2472170aac;
	Tue, 22 Dec 2026 19:51:30 +0000
X-Mizu-Trace-ID: 6e010f2472170aac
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
Subject: [PATCH v2 0/2] arm64: dts: amlogic: add Xiaomi TV Stick 4K (soul)
Date: Tue, 22 Dec 2026 21:50:55 +0200
Message-ID: <20261222195107.440675-1-david@daika.dev>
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

Changes since v1:
- Patch 1:
  - Collected Acked-by from Conor Dooley.
- Patch 2 (addressing Sashiko AI review feedback):
  - Drop permanent gpio-hogs for MT7663U power (GPIOD_6) and BT reset
    (GPIOD_10) so they do not block proper power/reset management once
    upstream S4 USB support is added.
  - Fix vddcpu regulator supply property from vin-supply to pwm-supply.
  - Drop unused pwm-dutycycle-range from vddcpu (voltage-table mode is
    used).
  - Bind pwm_j_pins via pinctrl-0 on &pwm_ij.
  - Rename pwm-leds node to generic led-controller.

Notes on testing and limitations:
- Bindings and the compiled DTB were validated cleanly with
  dt_binding_check, dt-validate, and checkpatch.pl --strict.
- Hardware configuration (eMMC, memory layout, PWM regulators/LED) was
  derived from the vendor DTB and verified on real Xiaomi TV Stick 4K
  hardware running a downstream 6.18 Amlogic kernel carrying out-of-tree
  S4 USB nodes.
- Because S4 USB/xHCI nodes are not yet present in upstream
  meson-s4.dtsi, this mainline DTB has not been boot-tested end-to-end
  on mainline yet (the stick boots external Linux installations over USB
  OTG and has no exposed UART console header).

Tooling disclosure (per Documentation/process/generated-content.rst):
An AI coding assistant was used during vendor DTB analysis, hardware
bring-up debugging, and drafting the DTS and commit text. All changes
were reviewed and verified by the submitter.

David Lishchyshen (2):
  dt-bindings: arm: amlogic: add Xiaomi TV Stick 4K
  arm64: dts: amlogic: add Xiaomi TV Stick 4K

 .../devicetree/bindings/arm/amlogic.yaml      |   1 +
 arch/arm64/boot/dts/amlogic/Makefile          |   1 +
 .../amlogic/meson-s4-s905y4-xiaomi-soul.dts   | 172 ++++++++++++++++++
 3 files changed, 174 insertions(+)
 create mode 100644 arch/arm64/boot/dts/amlogic/meson-s4-s905y4-xiaomi-soul.dts

-- 
2.98.0

