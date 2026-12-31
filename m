Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.149.156.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798710468;
	b=KNQIxu1HyG5q2M+sJH9F347FpPqkhBDbCNy+JAiWEKK2wl81LR9qHp5C8I36OKLYcXcb
	 P0H9N7mJkMOKfqqwncYUbCoT90I6dYpUWmDrjl99A0XMLQYV3idfCEBrZjmmpEzk4qNu8
	 6M5SInijs3SksO8bRaDfpUNcfBXRa2C4kpzqPuScFyDQ2BjOOKOmaeEfwKjYwQRLmOBZM
	 2w0iTruKZYc7+4CBp6bkRX5//UBWg3dATdSXJsc6xglldRLzehdUu+ZV/k3ND9c+x/O1V
	 IVRprgYYdOblaCLHwzcHMFXQX1pxMCvny1jhWkNQS0fTLSmRWH7g/iqcUij3O+DFV6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710468;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CMAE-Envelope;
	bh=r/UcM+3DgJEx/3TW6OwR7ps/Z5l5vrLLSMW3oqy20fU=;
	b=PPJnP73abc8RevxmfJaHLRpAcrousUNAylq5dfeYRnBCuAkb55WKQRZOHbWpBUiBt0yc
	 FJQVHrW6pohu/qOf+NVYu15WcBAXyKd4B70UBqPJDxLrr2kfrBkuTCn9rpzddkS8t1W+r
	 C8s0+wwgMO99aZTrkAm7A/gvGrp08+DrNd4A/dFzE/SiVw801wQN5W6KEK1mN6A0xkjyf
	 Lz7w7EvqntFJjwwvmjX3Jbtzdpa7H+3tbx/wBoHEzdXb0X0RutQb0b+Fz/DncEUIh9TjW
	 XEO7rZt6cKAQZh+1SU32/HhzCcqCIB9egTC9s/XH3xhTScNWlhw65zvu+2txIoQc4SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=benettiengineering.com;
	spf=pass smtp.mailfrom=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=jK2S3iBB;
	arc=none smtp.remote-ip=62.149.156.147
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E379606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 09:47:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E379606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=benettiengineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=benettiengineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=jK2S3iBB
Received: from localhost.localdomain ([87.2.175.133])
	by Aruba SMTP with ESMTPSA
	id jCl0xwck0ct6mjCl0xe4rS; Thu, 31 Dec 2026 10:47:39 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
	t=1798710459; bh=7vLjPFATTBuwNi9GQ90Jvhvo7ZoOVkVbc3MRxXqDVOs=;
	h=From:To:Subject:Date:MIME-Version;
	b=jK2S3iBBNtVou9TLu1XnLs45O/vEAOdYfotebTm7SBjOZ0JXxms7I3cjkHqeoMqOc
	 FnTbteV9gnz+2kb5nUdSDubDaRKeNskIaIRSq5J7ZtAdrKF1fIqQwwqzCytMfWYToe
	 qR5a+lsyE/7PdijD2eZg9sPy0cWWoim4Ad3FdqiH7gmBwZVyPWnTcT1Wi+7a6wJAbZ
	 Pw2SZjN8B43ml+zaPJpi2/ALB8a9b954w/+ys4PrByFtdcPjo0iKt4imWF5NDJ5c/f
	 z3LkcYNunvWx429dNATlsyYPQ6WUslO2n+WruJwTVi2v6Vd5Ghv3ddznRYFKdZcaBi
	 iqR9RRarnWvLA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Heiko Stuebner <heiko@sntech.de>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Elaine Zhang <zhangqing@rock-chips.com>,
	Finley Xiao <finley.xiao@rock-chips.com>,
	Jagan Teki <jagan@amarulasolutions.com>,
	linux-clk@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Giulio Benetti <giulio.benetti@benettiengineering.com>
Subject: [PATCH v2 1/3] clk: rockchip: don't ask a fractional divider for more than its input rate
Date: Thu, 31 Dec 2026 10:47:35 +0100
Message-ID: <20261231094737.1916649-2-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261231094737.1916649-1-giulio.benetti@benettiengineering.com>
References: <20261231094737.1916649-1-giulio.benetti@benettiengineering.com>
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
X-CMAE-Envelope: MS4xfNK0+0r5KSKxARbeNDhlSw2EKir5QOo8rFFRw6P+wCV2QmvOgrLuNgaTdv0nhb/R7cYxS5pO5IiMwfqcyb+770Ar67wvFLc+8q3LSIfhkR4M1etp/Nu+
 ccsAN5WBzsukCxTsIuHOu8r90gIFcuA9m3Io/9xPwS4nFfOQ1j6vFK4F6mj9AHBguuOtz0r9Z1p4jHIVIMQ2C4Uy8RyTKURTGZqNE9enWbjOlMJ4adXn1Neo
 pFVG8tasw4ZwJPrKXjgJncyrq3/OXSqhhh92HDuyoIEqwKH8A2XDfSpI2HPFX6/9FDE3S7qcfK9liy+GA8Yl/D1Kzpj6KmjvZuWnBA7Pt5xtGCAgAuGnR9Tt
 h++V7BsOwlg3vPs9JpZOZfBs1Q8lH6cvJXea3pmOeVpmUHFyTd9wDujUjsjMGNJarUC9HIjsGFwa9HPVViD4VSUJI8a+qlqssHseOCoi101um5lf8CVdi1p9
 jNPYDtbxObmTaH4Kf7c6/+x+0n1hinpGXGX3PlemaAbUOaRkVsS8iuC0bs92pauv6H6tfYxqyjIdEfqRxYihXGgZavG+PC8XI1xbQ29UyBduW2aImJqPe8S1
 FzjBGd7hKjTx0NyLWlBCsV2h6RK49EAfSjRylpmElhXYyOckxfCbIlfQKr3g4O91HEXi6WUwsEqdNRFpWTOLAnYe

When the requested rate is higher than the input rate of the fractional
divider, "*parent_rate / rate - 1" in
clk_fractional_divider_general_approximation() wraps around. The rate is
then shifted by 48 bits on 64-bit and the result is a divider of 65535/1.

This happens for example when a UART asks for 48 MHz while its divider is
fed by the 24 MHz crystal.

Use the input rate in that case, it is the highest rate the divider can
give.

Fixes: 5d890c2df900 ("clk: rockchip: add special approximation to fix up fractional clk's jitter")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 drivers/clk/rockchip/clk.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/clk/rockchip/clk.c b/drivers/clk/rockchip/clk.c
index 8160e07ed102..bb148737b5ae 100644
--- a/drivers/clk/rockchip/clk.c
+++ b/drivers/clk/rockchip/clk.c
@@ -195,6 +195,10 @@ static void rockchip_fractional_approximation(struct clk_hw *hw,
 
 	fd->flags |= CLK_FRAC_DIVIDER_POWER_OF_TWO_PS;
 
+	/* The divider can't multiply, its input rate is the most it can give */
+	if (*parent_rate && rate > *parent_rate)
+		rate = *parent_rate;
+
 	clk_fractional_divider_general_approximation(hw, rate, parent_rate, m, n);
 }
 
-- 
2.47.3

