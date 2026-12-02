Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226883;
	b=L1c8p5W9IbHtWi333r1uSQOGR0sN5zT+py1skOeOxBjoLjkIpOm0ON7DKkHdGjN4414E
	 CXWbxHsEUTq8sUQVDMeVxSco2c89r5iGDMK7LFUMgQsPTuqvpTVxR70osFdH0sFJ46XEW
	 b6cAtf6qkgzWN0644uCrlrfwyN+mvWgtJDI4FBgojJ40MCa0Zibsi8PYbbDJKHxonv2hI
	 1yYEnl/fhmqloX05sXM6ySnpYJH0sqZ7ezC9GKAShiNMT6DXQuzCdigJrC6GLXGhcIvC/
	 AVL4pW1bYXzAykqCRGBxt/SPTW3sq2tcC/twNBYGtpQHtYBI2Opgx8io9PjUj8gTi5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226883;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ObyrYwPtKw3Fh7IaqDAbZjp8IOp2Bdg5ut31jTXVxv4=;
	b=Hhu39xaix+nnA++IdlU21+o161/Yd5j5AiRmco2HkAi2BEhnWQepPYXVkzzUELHU5NdN
	 i26wXjs/HBaMD7WSxuKqk+WgDO5x3EtYAKsivendaGLq3nOetzKyVhONGhn+FzkRNw15j
	 5QxVYEZyTQCuAqfOR+992UOIJzZSWLp1ZCSyjWZhduUbqMTGkfvRloPjNBvg862duOikO
	 WAU/bQz0jqYBIAkUaVyHgYO7fPoLbQJgSpZHvzve03MCW/p9eLj91TfoHW3YkMhDfvDCB
	 FmAll8wh9VfYsDx2tcsyypJiNC3R8YQSd6JviV+EmBTpJDklygPwI2nPgIexZ1f3hKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=XKIhrUuW;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DEF1606A6A3
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 15:54:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DEF1606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=XKIhrUuW
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso2700810f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 07:54:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796226882; x=1796831682; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ObyrYwPtKw3Fh7IaqDAbZjp8IOp2Bdg5ut31jTXVxv4=;
        b=XKIhrUuWZSxFfZYu3JtHCykFrj9ncVfTweDOMoesJsMO8ONJu4wvyr7pImmml3ZO6E
         3jPpCwwn+kkpc2lVh+DS0/9loiG01rBgBL33JwlEMa3+ewuT8Svq1GZWArTTZmpeeThY
         4xp7TxBHU4HWnd5kJtrdAntQgC/Ujw6LxXLbc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796226882; x=1796831682;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ObyrYwPtKw3Fh7IaqDAbZjp8IOp2Bdg5ut31jTXVxv4=;
        b=1qed5XWx09G2TUPE1+PaQLfC/7GL9EkPlCuWRB+9PcNYIJ5/b6iCkv16QO3NG+/sa7
         kvI+UtGuhX+lmVX8XbPdTFv0L85XO54QQMc9trWgy4zjqxhMcUy2CUw3/MNYnuXfLGAg
         NdOyuY/owTrbxwrVbh9NuWiJwPDx8pq+i2G/CVdbrMiOrF64+5lnVc4ESzcYEU2nanef
         AIZq/LSazjToS+SLZ9EP4aCnD7flISqD3io2Rn5KW1eS3ZzjvGCL8VzfZ8gn69lDNK+0
         00KGlZY0cn67ABHlgw4WfkfJXLG8oksSGmR2FD+ae/dqgNvdrsUDjRVyjERei8xfqc7a
         p8ZA==
X-Forwarded-Encrypted: i=1; AL+hErEIXq4vhnBvNy2bVUzGyNU40bQhJ52hDqGPZQJutrgs625s3UuWEF1aSCJNTiHIoN7WD65c8Mw1KnW5L1o=@vger.kernel.org
X-Gm-Message-State: APuU4Z+uo37AdFbJTnHtqF8hyB3akrBz4lQrV+6Zfu2Etzqa/MmKqMLj
	WHx/AaTLz+zsqQJzTBC6/Yds61ktcaV+4GoNqfAD7BQGhgbdukkRprmXhRJYFrugrKw=
X-Gm-Gg: AZFdTZf1BFQsqFE/UhqVBiz9M6vwbDddgsgtxO56grA3L+wod7YxVwHAwSDFcJHwPIf
	cARYoKF4cznGt5qrY1VYcFWHcjoXQSBgsmcHDrjz6PHpHsHLAVkAhQyrwNv4rBwDRkPvgUnFNG1
	ANaITYRgQtMkZqIxrfqyeyzXVczX6+J5vpYWpbaBFR4aaMe2mCnNfUcGEv1mjd9dJQoXyXdShAP
	C49qr1pVG6e68Z78CfRESIvhnbmoXj+ShF4Y0GZNy5G0Wen+3xwXGVjmCQAA7idTiYt7KtgYY6c
	hg6fINwj+KqwrN3rL+WCBF75TE4cJuW/sV+f57yj1Iy81gmhmmSkyYAkGqbRXTgZo9GXpwI4TFr
	mDHze5O5ILBNL26AaTPJSzDQfu1i5lr5Nj1xGPF/rjHsqr07U4sOrYO1ocsBpUuiVlbj5budwpI
	w273tbvMJnH508a7BzBPoZAzAJPyf6YNXtTHY6mBPxuc2uumF4S8e7CwTEBNxk2suF+Zn1qzJjq
	yjrWNfA1dUso8yP6RUUTX0bYX3tdiEF0BddaMPbwVFV29Y1CCYLndKLt1wQxG3xJMAMU1K7FtUM
	CcndP1a7qzluURQdA6/M86SoMqreHq6IxXn67I5Oo3crEE6ELzb+wMa4foTwmGJLb/bI+Oby2wg
	DfkXHzbdL+hvU1dxQpEHk
X-Received: by 2002:adf:e197:0:b0:4a4:14db:233b with SMTP id ffacd0b85a97d-4abb3678774mr70293307f8f.12.1796226882042;
        Wed, 02 Dec 2026 07:54:42 -0800 (PST)
Received: from localhost.localdomain ([2001:b07:6474:ebbf:6962:3ebc:7df:e6bf])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c340df4sm88736914f8f.55.2026.12.02.07.54.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:54:41 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Sudeep Holla <sudeep.holla@kernel.org>,
	Cristian Marussi <cristian.marussi@arm.com>
Cc: Peng Fan <peng.fan@nxp.com>,
	linux-amarula@amarulasolutions.com,
	linux-kernel@vger.kernel.org,
	michael@amarulasolutions.com,
	arm-scmi@vger.kernel.org,
	imx@lists.linux.dev,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	linux-clk@vger.kernel.org
Subject: [RESEND PATCH v15 2/2] clk: scmi: reject SSC configuration out of the OEM field range
Date: Wed,  2 Dec 2026 16:54:27 +0100
Message-ID: <20261202155430.918884-3-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202155430.918884-1-dario.binacchi@amarulasolutions.com>
References: <20261202155430.918884-1-dario.binacchi@amarulasolutions.com>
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

The i.MX SCMI OEM extension stores the spread in an 8-bit field, in
tenths of a percent, and the modulation frequency in a 16-bit field.

FIELD_PREP() silently truncates values that do not fit in the target
field. Moreover, the conversion from permyriad to tenths of a percent
turns values below 10 permyriad into zero, which is then passed to the
firmware as no spread at all.

Reject these cases with a warning instead of silently programming a
configuration different from the requested one.

A request with no spread method disables SSC, so send a zeroed
configuration to the firmware in that case, without checking the
spread and the modulation frequency, which are meaningless then.

Reviewed-by: Peng Fan <peng.fan@nxp.com>
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

---

(no changes since v14)

Changes in v14:
 - Send a zeroed configuration when no spread method is requested,
   instead of rejecting it, so that SSC can still be disabled.

Changes in v13:
 - New patch

 drivers/clk/clk-scmi-oem.c | 25 ++++++++++++++++++++++---
 1 file changed, 22 insertions(+), 3 deletions(-)

diff --git a/drivers/clk/clk-scmi-oem.c b/drivers/clk/clk-scmi-oem.c
index c1ebbdc6bbc5..29acd2923fd6 100644
--- a/drivers/clk/clk-scmi-oem.c
+++ b/drivers/clk/clk-scmi-oem.c
@@ -35,19 +35,38 @@ scmi_clk_imx_set_spread_spectrum(struct clk_hw *hw,
 				 const struct clk_spread_spectrum *ss_conf)
 {
 	struct scmi_clk *clk = to_scmi_clk(hw);
+	u32 spread_pm = ss_conf->spread_bp / 10;
 	int ret;
 	u32 val;
 
+	if (ss_conf->method == CLK_SPREAD_NO) {
+		val = 0;
+		goto oem_set;
+	}
+
 	/*
 	 * extConfigValue[7:0]   - spread percentage in tenths of a percent
 	 * extConfigValue[23:8]  - Modulation Frequency
 	 * extConfigValue[24]    - Enable/Disable
 	 * extConfigValue[31:25] - Reserved
 	 */
-	val = FIELD_PREP(SCMI_CLOCK_IMX_SS_PERCENTAGE_MASK, ss_conf->spread_bp / 10);
+	if (!spread_pm || spread_pm > FIELD_MAX(SCMI_CLOCK_IMX_SS_PERCENTAGE_MASK)) {
+		dev_warn(clk->dev, "%s: spread (%u permyriad) out of range\n",
+			 clk_hw_get_name(hw), ss_conf->spread_bp);
+		return -EINVAL;
+	}
+
+	if (ss_conf->modfreq_hz > FIELD_MAX(SCMI_CLOCK_IMX_SS_MOD_FREQ_MASK)) {
+		dev_warn(clk->dev, "%s: modulation frequency (%u Hz) out of range\n",
+			 clk_hw_get_name(hw), ss_conf->modfreq_hz);
+		return -EINVAL;
+	}
+
+	val = FIELD_PREP(SCMI_CLOCK_IMX_SS_PERCENTAGE_MASK, spread_pm);
 	val |= FIELD_PREP(SCMI_CLOCK_IMX_SS_MOD_FREQ_MASK, ss_conf->modfreq_hz);
-	if (ss_conf->method != CLK_SPREAD_NO)
-		val |= SCMI_CLOCK_IMX_SS_ENABLE_MASK;
+	val |= SCMI_CLOCK_IMX_SS_ENABLE_MASK;
+
+oem_set:
 	ret = scmi_proto_clk_ops->config_oem_set(clk->ph, clk->id,
 						 SCMI_CLOCK_CFG_IMX_SSC,
 						 val, false);
-- 
2.43.0

