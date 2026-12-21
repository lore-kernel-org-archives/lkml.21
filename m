Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860691;
	b=hXnVQl1WNzhlaa9xjZmR55DVGoROxtGXSgAhEawPLYRPIpcwjSFsEXYUpXdE2okVwQfG
	 rKik9nWAQXCPdKDvfmvvqGImcR12CimScPO62xxFgHR5ypQ/6azQUYnGQ/qarSfLSdPS5
	 A71kV0mqeDy10nBLZIQF8xJVrKBJycAdk2JcfV8ijY/FG1tg0MVoFtGxwTQxNizjzn2dX
	 c9UlyOO23j7T7bzNPzdeP+VbEUbinSZTgFiFCXgZV3vEXhKDCg3MFHZiQJZiiyU9SOtDe
	 B8a2gNDOg4mUitLhS6ZUWxJdA9+rTXJN0sBtuVWCWzwpjfSMU8EzsunFwqfUi56H+7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860691;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LFoVkc8lVAtqeFsAFAqLxcOIqYcRnt+Wv1F00Jm9W3E=;
	b=sD99VzJgdnQUGAIq+MRE3nRVrop+HWvxcql72rVhMFQo9k2tAtbau6q1f1loOcsLqW6y
	 Ug+9Jn0m7liOaN0sdeuZsYSmDru/j4yUYwRMobyTH6tw0bIqH3Eqeus920NQJ3Ps5E6wt
	 PDL1hhDSqkQOAqXKoZNmCdA/Vh39sQhm4NbxNTCYXGRk2Io5npe9g+ld7FOTJXeAm7GtF
	 mUJqwNer2AQBdJtzM91nJMjIRbTgisA7dT5dJIPfvut5PCjCqq8+HImLhPlQRxgJ6JLe1
	 5A13VMBT8PX/qnJIi4Vd0A2D1Dt/ziw4Oj7zHzHgQDW2I+IY6d+frmUVwPMbA/d9rnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0bwn2tqf;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0216606A696
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:44:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0216606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0bwn2tqf
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38aa42d64daso2983146eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:44:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860690; x=1798465490; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LFoVkc8lVAtqeFsAFAqLxcOIqYcRnt+Wv1F00Jm9W3E=;
        b=0bwn2tqf9MMSHc3pyO2GtNMsAz2OwbcCPjKVJPhP2XJveukLUZGtzmzWTYVTl9uShS
         jgCkoAlsxu6nhr2nKEVGmV3vmGjFQziLeZOI6jMkx+N9MQOTl1vva7xM5fpiLqXE8wU2
         henTCgHF44izgx/vHJGjdBT+ybASY0Yso7/yolihJUvx65v/Ddyg7k2UniI9GELWu3u4
         7pvnzvdhjgFG6GcloL5x9/MuuIdgO8LjIFYvtfScL3XyBlK8I9F/qphnyCrJhyJ3m3Da
         ANz+t0xUX9jhhUPaJo0ZugKMba/xPCEr7NfKbH9P9ol45HsFoVTOb+gSeHtbAhxKLk+W
         9Zow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860690; x=1798465490;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LFoVkc8lVAtqeFsAFAqLxcOIqYcRnt+Wv1F00Jm9W3E=;
        b=D08PpUZmtElJDpUGmfsIEiJhcbVThbGlOgHkRAYt2Ng9wvVqLIJWR3qTyk87rdZqdM
         77O6obuM8+gjQtnZoJSPrnZunEwo5hQGBtiCE2XZNDM4fH0x5SSxICvudgkz5EplD/4f
         ipqbQrL4h2alBEb6jP4lD+bY2CXSCauQkePpg639D2Bim7kXL8MAoXO9XCR/TeJh/Dty
         A+F1+cUMuYgmtxS0qcFaGRDN+hhkZ7rp4oghxyoNNL14Jt3/JcvyLJD7MOtzMJfY+dk5
         NwuA0jO1FRgT8kPnqKdmE8BYfMnh8iElWW8k+QLqkWTuY5sRrjOPmJTdb7icRlU/7GAc
         rFkg==
X-Forwarded-Encrypted: i=1; AL+hErEh820ojrodi9BEU2hPl66OA6pColKRP1L9xQZvdUxlfcTvacUOWhFxRWnfQBQruu9elPIh0hE1OWlvnrM=@vger.kernel.org
X-Gm-Message-State: AB4q+uESgmSvuoOLdQboypSWFBQ4bMnuVu3RuMt7j5QF9J06b/EptP1K
	PFs3tQzVBQVWIe31X+PqS7lX55wwPIkMRpVEPCIbpKOW7GX8f0UUBwLZMCevjg==
X-Gm-Gg: AZFdTZeZ/GKa42R7hdGz5Y/wZHmiuqVUPU8vDR2sitx+hX/JKEvobito9CAo5qL1liY
	SHM/THLts26LfOvN1b0L3Y/3VNagltgGK4ESj23ceZiMBDDV8aA3nRvGiNmGmaMbquouJHiTHGz
	3Wa08VRLkwrEOB1+wO/Bjdz7/1PsXv21klVzjl2DR44q0gnyZRTBML2Ca4tjGLeWFCubwdYLQQ8
	W2ITBy9l7WsRGEVWhBMmq9nH1Rom444bPSoXjEF9giXsNFq0xudc7oYD4EhxwGYGcxtZj1njMlN
	a0VrLNw2S1tPjkbxBB1XbIJ0uJlZ9aCI1SCerrQQJJf78goJAWeYrb9kBM36K5cT7SYSdVF+Al8
	uyzh0HbJLprvnJBnJecIatiZ8Zeekxt0RhyPnCKyn3nZ4PZVSTAqNwpprS/m83Ouh5LlsZqHoWa
	RByXVc2fEUkdBMSBySACfI3Y0g+xWgBtqmRm6fDEn09rcDihFxzn7zSemIZcmAewaIg1r7M9F/o
	qE+LkcSwdaJoLObjmadWJ7jFGwcrHAspsUX0wmgN97ehlnED6osBMI6+EK2JscH4fdmO78fQZO/
	CF0nyy5UM9/LY0JLSTnzcBQvs240jOPbz/4nlVcOKjF2ysiu/rc3NJbSM3/BfceD
X-Received: by 2002:a05:7300:d0b:b0:38a:7078:1c21 with SMTP id 5a478bee46e88-38a9d0406f5mr11015149eec.20.1797860689669;
        Mon, 21 Dec 2026 05:44:49 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm25041143eec.1.2026.12.21.05.44.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:44:49 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Ryan Brue <ryanbrue.dev@gmail.com>,
	Akari Tsuyukusa <akkun11.open@gmail.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Daniel Golle <daniel@makrotopia.org>,
	Jianhui Zhao <zhaojh329@gmail.com>,
	Ryder Lee <ryder.lee@kernel.org>,
	Sam Shih <sam.shih@mediatek.com>,
	Miles Chen <miles.chen@mediatek.com>,
	linux-clk@vger.kernel.org (open list:MEDIATEK CLOCK DRIVERS),
	linux-mediatek@lists.infradead.org (moderated list:MEDIATEK CLOCK DRIVERS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS)
Subject: [PATCH v2 07/18] clk: mediatek: mt7981: Keep mux parent arrays alive
Date: Mon, 21 Dec 2026 22:43:51 +0900
Message-ID: <20261221134402.3672780-8-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221134402.3672780-1-akkun11.open@gmail.com>
References: <20261221134402.3672780-1-akkun11.open@gmail.com>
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

The topckgen and infracfg mux descriptors reference parent-name arrays
marked __initconst. Although CCF copies the names during clock
registration, the descriptors are retained and may be used again if the
provider is probed after init memory is freed.

Keep the parent-name arrays in permanent memory to avoid
dereferencing freed init memory on a subsequent probe.

Fixes: 813c3b53b55b ("clk: mediatek: add MT7981 clock support")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mt7981-infracfg.c | 15 +++---
 drivers/clk/mediatek/clk-mt7981-topckgen.c | 58 +++++++++++-----------
 2 files changed, 35 insertions(+), 38 deletions(-)

diff --git a/drivers/clk/mediatek/clk-mt7981-infracfg.c b/drivers/clk/mediatek/clk-mt7981-infracfg.c
index 68a102d21380..ca7efd412539 100644
--- a/drivers/clk/mediatek/clk-mt7981-infracfg.c
+++ b/drivers/clk/mediatek/clk-mt7981-infracfg.c
@@ -22,22 +22,19 @@ static const struct mtk_fixed_factor infra_divs[] = {
 	FACTOR(CLK_INFRA_66M_MCK, "infra_66m_mck", "sysaxi_sel", 1, 2),
 };
 
-static const char *const infra_uart_parent[] __initconst = { "csw_f26m_sel",
-								"uart_sel" };
+static const char *const infra_uart_parent[] = { "csw_f26m_sel", "uart_sel" };
 
-static const char *const infra_spi0_parents[] __initconst = { "i2c_sel",
-							      "spi_sel" };
+static const char *const infra_spi0_parents[] = { "i2c_sel", "spi_sel" };
 
-static const char *const infra_spi1_parents[] __initconst = { "i2c_sel",
-							      "spim_mst_sel" };
+static const char *const infra_spi1_parents[] = { "i2c_sel", "spim_mst_sel" };
 
-static const char *const infra_pwm1_parents[] __initconst = { "pwm_sel" };
+static const char *const infra_pwm1_parents[] = { "pwm_sel" };
 
-static const char *const infra_pwm_bsel_parents[] __initconst = {
+static const char *const infra_pwm_bsel_parents[] = {
 	"cb_rtc_32p7k", "csw_f26m_sel", "infra_66m_mck", "pwm_sel"
 };
 
-static const char *const infra_pcie_parents[] __initconst = {
+static const char *const infra_pcie_parents[] = {
 	"cb_rtc_32p7k", "csw_f26m_sel", "cb_cksq_40m", "pextp_tl_ck_sel"
 };
 
diff --git a/drivers/clk/mediatek/clk-mt7981-topckgen.c b/drivers/clk/mediatek/clk-mt7981-topckgen.c
index 8df0dcfe30c6..4e9368861330 100644
--- a/drivers/clk/mediatek/clk-mt7981-topckgen.c
+++ b/drivers/clk/mediatek/clk-mt7981-topckgen.c
@@ -97,7 +97,7 @@ static const struct mtk_fixed_factor top_divs[] = {
 	FACTOR(CLK_TOP_USB_FRMCNT, "usb_frmcnt", "usb_frmcnt_sel", 1, 1),
 };
 
-static const char * const nfi1x_parents[] __initconst = {
+static const char * const nfi1x_parents[] = {
 	"cb_cksq_40m",
 	"cb_mm_d4",
 	"net1_d8_d2",
@@ -108,7 +108,7 @@ static const char * const nfi1x_parents[] __initconst = {
 	"cb_m_d8"
 };
 
-static const char * const spinfi_parents[] __initconst = {
+static const char * const spinfi_parents[] = {
 	"cksq_40m_d2",
 	"cb_cksq_40m",
 	"net1_d5_d4",
@@ -119,7 +119,7 @@ static const char * const spinfi_parents[] __initconst = {
 	"cb_m_d8"
 };
 
-static const char * const spi_parents[] __initconst = {
+static const char * const spi_parents[] = {
 	"cb_cksq_40m",
 	"cb_m_d2",
 	"cb_mm_d4",
@@ -130,13 +130,13 @@ static const char * const spi_parents[] __initconst = {
 	"net1_d8_d4"
 };
 
-static const char * const uart_parents[] __initconst = {
+static const char * const uart_parents[] = {
 	"cb_cksq_40m",
 	"cb_m_d8",
 	"m_d8_d2"
 };
 
-static const char * const pwm_parents[] __initconst = {
+static const char * const pwm_parents[] = {
 	"cb_cksq_40m",
 	"net1_d8_d2",
 	"net1_d5_d4",
@@ -145,21 +145,21 @@ static const char * const pwm_parents[] __initconst = {
 	"cb_rtc_32k"
 };
 
-static const char * const i2c_parents[] __initconst = {
+static const char * const i2c_parents[] = {
 	"cb_cksq_40m",
 	"net1_d5_d4",
 	"cb_m_d4",
 	"net1_d8_d4"
 };
 
-static const char * const pextp_tl_ck_parents[] __initconst = {
+static const char * const pextp_tl_ck_parents[] = {
 	"cb_cksq_40m",
 	"net1_d5_d4",
 	"cb_m_d4",
 	"cb_rtc_32k"
 };
 
-static const char * const emmc_208m_parents[] __initconst = {
+static const char * const emmc_208m_parents[] = {
 	"cb_cksq_40m",
 	"cb_m_d2",
 	"cb_net2_d4",
@@ -169,55 +169,55 @@ static const char * const emmc_208m_parents[] __initconst = {
 	"cb_mm_d6"
 };
 
-static const char * const emmc_400m_parents[] __initconst = {
+static const char * const emmc_400m_parents[] = {
 	"cb_cksq_40m",
 	"cb_net2_d2",
 	"cb_mm_d2",
 	"cb_net2_d4"
 };
 
-static const char * const csw_f26m_parents[] __initconst = {
+static const char * const csw_f26m_parents[] = {
 	"cksq_40m_d2",
 	"m_d8_d2"
 };
 
-static const char * const dramc_md32_parents[] __initconst = {
+static const char * const dramc_md32_parents[] = {
 	"cb_cksq_40m",
 	"cb_m_d2",
 	"cb_wedmcu_208m"
 };
 
-static const char * const sysaxi_parents[] __initconst = {
+static const char * const sysaxi_parents[] = {
 	"cb_cksq_40m",
 	"net1_d8_d2"
 };
 
-static const char * const sysapb_parents[] __initconst = {
+static const char * const sysapb_parents[] = {
 	"cb_cksq_40m",
 	"m_d3_d2"
 };
 
-static const char * const arm_db_main_parents[] __initconst = {
+static const char * const arm_db_main_parents[] = {
 	"cb_cksq_40m",
 	"cb_net2_d6"
 };
 
-static const char * const ap2cnn_host_parents[] __initconst = {
+static const char * const ap2cnn_host_parents[] = {
 	"cb_cksq_40m",
 	"net1_d8_d4"
 };
 
-static const char * const netsys_parents[] __initconst = {
+static const char * const netsys_parents[] = {
 	"cb_cksq_40m",
 	"cb_mm_d2"
 };
 
-static const char * const netsys_500m_parents[] __initconst = {
+static const char * const netsys_500m_parents[] = {
 	"cb_cksq_40m",
 	"cb_net1_d5"
 };
 
-static const char * const netsys_mcu_parents[] __initconst = {
+static const char * const netsys_mcu_parents[] = {
 	"cb_cksq_40m",
 	"cb_mm_720m",
 	"cb_net1_d4",
@@ -225,23 +225,23 @@ static const char * const netsys_mcu_parents[] __initconst = {
 	"cb_m_416m"
 };
 
-static const char * const netsys_2x_parents[] __initconst = {
+static const char * const netsys_2x_parents[] = {
 	"cb_cksq_40m",
 	"cb_net2_800m",
 	"cb_mm_720m"
 };
 
-static const char * const sgm_325m_parents[] __initconst = {
+static const char * const sgm_325m_parents[] = {
 	"cb_cksq_40m",
 	"cb_sgm_325m"
 };
 
-static const char * const sgm_reg_parents[] __initconst = {
+static const char * const sgm_reg_parents[] = {
 	"cb_cksq_40m",
 	"cb_net2_d4"
 };
 
-static const char * const eip97b_parents[] __initconst = {
+static const char * const eip97b_parents[] = {
 	"cb_cksq_40m",
 	"cb_net1_d5",
 	"cb_m_416m",
@@ -249,39 +249,39 @@ static const char * const eip97b_parents[] __initconst = {
 	"net1_d5_d2"
 };
 
-static const char * const aud_parents[] __initconst = {
+static const char * const aud_parents[] = {
 	"cb_cksq_40m",
 	"cb_apll2_196m"
 };
 
-static const char * const a1sys_parents[] __initconst = {
+static const char * const a1sys_parents[] = {
 	"cb_cksq_40m",
 	"apll2_d4"
 };
 
-static const char * const aud_l_parents[] __initconst = {
+static const char * const aud_l_parents[] = {
 	"cb_cksq_40m",
 	"cb_apll2_196m",
 	"m_d8_d2"
 };
 
-static const char * const a_tuner_parents[] __initconst = {
+static const char * const a_tuner_parents[] = {
 	"cb_cksq_40m",
 	"apll2_d4",
 	"m_d8_d2"
 };
 
-static const char * const u2u3_parents[] __initconst = {
+static const char * const u2u3_parents[] = {
 	"cb_cksq_40m",
 	"m_d8_d2"
 };
 
-static const char * const u2u3_sys_parents[] __initconst = {
+static const char * const u2u3_sys_parents[] = {
 	"cb_cksq_40m",
 	"net1_d5_d4"
 };
 
-static const char * const usb_frmcnt_parents[] __initconst = {
+static const char * const usb_frmcnt_parents[] = {
 	"cb_cksq_40m",
 	"cb_mm_d3_d5"
 };
-- 
2.56.1

