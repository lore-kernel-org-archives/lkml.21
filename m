Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796001942;
	b=aIuSVkRqCrvOA4bVeOCh9bbG7qjUn1H5/35zSluyegTi+C5oVxD4VdU/xyhpUVKmfTL3
	 A6LnwLnwAmPVJIM++yTotWdeiZRLLq9xRC5Ctq40KBUHgPtzhhNd+o3kmsLNWB6g2ThUk
	 iOVBqWuRRD4CpPb5TURA3N8l99rrXMB2s4gzpyxHAJAcl+AWxOsEGGioWKH1TOCLxaH7d
	 y+OJAbkYiqTcXN+G4ienWHdii3TsYtIwBossQ8kVFzOKINSeAsknsSKH3Z1oNvXAivmVv
	 qJU0IcSwBn4WQkT1SatBjHT7C16aODC1m+pQmDgqHuH3/AlqRCmIYwGbySu2UtWZcMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796001942;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RvA1pJ3Ucm1JTE35ma9D7fs3k/eFtJusaa0Fl8CVpkE=;
	b=hvGKwmfPHk/UxTofIDvlN0MuHzC5mnAhQYed+Ml7M4kCoJMx4Dr9bjuYXjaDbrYWaHAl
	 rZOFh441tV6Tzjh8r1ByknpZR8t3LP2Ip9o1uLsn2LdfubpO4GmOpgI3kYMgtfgWCzzlq
	 6Vpj7n4STQHG+4Nb+d18mxU6P+dBUZTZljfSPygVkR+NSevvraSmUh9hVReVdt3Fi3f97
	 z7iYQtbiGKFuAbnfkFIUkyZLNSK6SNg73w16UtRzYfH4Q4Nhepl0vfjUCfFPslocfPm2b
	 cKE9swZ4V/zBoIBNT9zEt4V0QX0YBTrhZvHGdvyIYq3KJsIP81VWnASs/WT7PSuweBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k87c24gC;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39B87606A329
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 01:25:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39B87606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k87c24gC
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so8971845f8f.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 17:25:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796001940; x=1796606740; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RvA1pJ3Ucm1JTE35ma9D7fs3k/eFtJusaa0Fl8CVpkE=;
        b=k87c24gCXsIbpL6j3N3EySTRShTkdhAowU+qvvExkx3A6P9vfMj5bSW5eRJuR5OXda
         5usp+gNIPNZUIuKtvfRDkySwYsOKvB7wkP/+qgdWaoipP6JthlbZDOx82QKb/iFaNeZ4
         kSGFd8h0n44oyJyGWzwaLcLGuK3kDdiWkcS1bbSmcGFQbHIP6wlmXLiy3MjwZg2gWQ9J
         vXSgffB9SSSTe5dlV0CWLKAfnGQWtosutS6jnt1B1gH9OxmK0RgFPUCixm3yeqnXEY+3
         c1jVxq/HpvrA3vPeuKfGotXa4fCTMtvDoCUWztxrIrlTHlRtOAX5Z+9SD/GrBNs0KYYe
         XCpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796001940; x=1796606740;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RvA1pJ3Ucm1JTE35ma9D7fs3k/eFtJusaa0Fl8CVpkE=;
        b=bsHD95kQjbBClsIdnV5qmhWK9xPquYn2vOlx6vMzyIR1xULMew6X0xggIBbnr05sba
         lGAVDbfgKvZnBRkN7AGUQlJqvEFBp6+OWbN6l7zWIIljIMQjnoJSKOEXsUgxOuJWCkhG
         p3wHZyDFF3cZjWPnQ3sI6iKJYRf0SeHB+v5ggdINFskTZDfIhGGD+TGRBfS+5HUfvzjj
         DFv7XOpd/i+aulIsNJl0FXwI9BYSWsFpFa49iA5dD4k/ixDW57xx1Na9VnV2fzVu0+1P
         GdIO0q5c+V10armdLsSX3QfhhA6dXlcUeFgQ2DmioHuogZYGfxgpgwSYV4Ao0dPhnx1f
         dqiQ==
X-Forwarded-Encrypted: i=1; AL+hErHzLPpaJ4jBi8ALlwPNbJd9bmVAykNw8pRxZaO/5Zz3e94cKyjl7WaUxbEvIHEsnhLs74iWz15S1mycgRQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8EKyZUazqIdgQI17pxMNHI3TuLdja54NtEusfnoP3F1dfyuhqd
	Y1PvKJozNMWbaJvRfwFpa0n8t483/XIMRM9xZDpIm6Zt8C+KOeMVFx5d
X-Gm-Gg: AZFdTZfkzXIipvmBmqrwsBdue3dtyZBr1xPaOepuRMIDOP58z4A4mcb0Ckmhum85Tbt
	V2FGmOFvqGWEN31jlWIUrfxWRYrL+uFi5kCOugK2wzoJMSvj21bNw32X5oJ+wazm+TlwvD4KFJu
	kkFEd7xtJh5VFtgfbWmfFcyFH5epeh/nB7KU7X42jPHmJxmg2gacosmY/6lLuiP3PoKnoFFegaT
	7sv/zdhA2aXZNH6NxK1sGHew29lJ9SIpsE5QolKV9dscdDTXkAUrA6nFXwJ31Dk6dS1YvdHhivF
	zX4++cpiy8zyT+7CAZVpmrFw92qMneOi6bkmkYmRTiw0mE1btRSAXcl2TUt/rAyJ6j4+GIEnKEU
	QnIiVbsEkmF91QN2pjHjquCo/N/0Tfmp9CKwr+v9Kn0Lx69Q9o0MnUrb7552D3W+7M4xyfksTD/
	OkQggCtcm68mdlPJvtZ4oxtV+3LPOwgOFMn82fiUmSkuziZoIH6OlBfePmhdl1/JazEio9sRrs2
	JcIbGbSHVfkh2iBIDPATBVn81n3clpBfNX1IGTg/RnFpLsSuQeqRek0XiKtj6H3LfpYWL41AF+S
	65VxxFRNPPXiR4vYnCN4jArmRoYyvjg8EUSIsyprrQv9+15wjVztE12Nz9cq5MD3474QMSKc272
	CffCA5FcNFChrlVQQ5aSmyUbAWJk3Qvn9hR4uZE4=
X-Received: by 2002:a05:6000:26ca:b0:4aa:8fc3:2909 with SMTP id ffacd0b85a97d-4abad5ac730mr56464153f8f.2.1796001940399;
        Sun, 29 Nov 2026 17:25:40 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4b70c05b9desm36833570f8f.54.2026.11.29.17.25.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 17:25:39 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Felix Fietkau <nbd@nbd.name>,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Christian Marangi <ansuelsmth@gmail.com>
Subject: [PATCH v16 0/8] clk: add support for Airoha AN7583 clock
Date: Mon, 30 Nov 2026 02:24:58 +0100
Message-ID: <20261130012507.660547-1-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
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

This small series introduce some cleanup and support for
clock and reset of Airoha AN7583.

The implementation is similar to EN7581 but AN7583 introduce
new reset and more clock divisor support.

Changes v16:
- Add num_base_clk extra variable
- Add .set_rate patch
- Use dev_err instead of pr_err
- Use dev_dbg in hot path
- Better organize patch order

Changes v15:
- Fix num_clocks with new implementation for AN7583

Changes v14:
- Fix wrong definition for chip-scu
- Use scoped guard and guard API in reset
- Rework for better num_clocks handling
- Address some forma impovement suggested by Brian

Changes v13:
- Use guard API
- Drop spinlock on read operation
- Use enabled/disabled now that they don't sleep anymore
- Rebase on top of linux-next

Changes v12:
- Fix dereference on pcie early unprepare

Changes v11:
- Move to global spinlock
- Move pci ops to sleepable prepare/unprepare

Changes v10:
- Fix whitespace in include patch
- Add reset and phy cell as required
- Add additional patch for devm variant
- Add additional patch for lock for clock and reset access

Changes v9:
- Fix compilation error for priv (again) (this time fixed)

Changes v8:
- Add ACK tag by Connor
- Fix missing priv->base assign

Changes v7:
- Add further info for DT patch
- Add serdes selection support
- Rebase on top of linux-next
  Link: https://lore.kernel.org/all/20261009070725.13196-1-ansuelsmth@gmail.com/

Changes v6:
- Address bot suggestion for DT patch
- Add further information on chip-scu phandle
- Add dedicated PERSTOUT reset and PCIE_HB reset
  Link: https://lore.kernel.org/all/20260819221458.30040-1-ansuelsmth@gmail.com/

Changes v5:
- Rebase on top of linux-next
- Drop even more patch to reduce patch delta
- Make chip-scu specific to AN7583
  Link: https://lore.kernel.org/all/20260528190000.9164-1-ansuelsmth@gmail.com

Changes v4:
- Add review tag for DT patch
- Fix clock patch to use en7581-chip-scu compatible
- Drop PCIE SCU SSR write

Changes v3:
- Drop .set_rate patch (will be proposed later)
- Drop chip-scu binding and related patch
  Link: https://lore.kernel.org/all/20251106195935.1767696-1-ansuelsmth@gmail.com

Changes v2:
- Add .set_rate support
- Rework DT to EN7581 implementation (clock driver is parent)
- Add additional cleanup patch
- Merge binding with schema patch
- Add chip_scu phandle

Christian Marangi (8):
  dt-bindings: clock: airoha: Document support for AN7583 clock
  clk: en7523: use devm variant for clk_hw_register and fixed clock
  clk: en7523: don't call PCI clk OPs for early unprepare
  clk: en7523: protect concurrent access to reset and PCI register
  clk: en7523: convert to full clk_hw implementation for en7581
  clk: en7523: add support for .set_rate for en7581
  clk: en7523: generalize register clocks function
  clk: en7523: add support for Airoha AN7583 clock

 .../bindings/clock/airoha,en7523-scu.yaml     |  26 +
 drivers/clk/clk-en7523.c                      | 806 ++++++++++++++++--
 include/dt-bindings/clock/en7523-clk.h        |   3 +
 .../dt-bindings/reset/airoha,an7583-reset.h   |  65 ++
 4 files changed, 808 insertions(+), 92 deletions(-)
 create mode 100644 include/dt-bindings/reset/airoha,an7583-reset.h

-- 
2.55.0

