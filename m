Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797176660;
	b=g/8ItI2cyThz1ESoRTCJV2Fl+n5JKLg5hMpPqvu8MXiUGr18CaPOfyzhtAP/F7LDDdEd
	 UjPywt9hZvAQOWWai41xf9wzMN/nIvH5NZLedEF4xztSnAi981tcm6Sog665IEVV+L8A2
	 HV9cZEI9/WbzjvnxdAuj0Yi+7SdUPy6p4IDZNvgHI5sJ5z08MNuTaUPV79Q1DgZnhOte8
	 fog2Z/fv4PuqPSwEQ9t4JwwMa8IqJC/8adfuxj/+2ZwQMDuB0DWIWTmJuSj5zPgwwDQu/
	 qtANf97064SXvH257XlDLc04UXs2qnvdDrZDK7LrvvqeD97GLVYiOXfrlZ1emPLmgvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797176660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NyJfRr4CcsmU9qALV/l7oqYCRZWA9nLPtm6uZnJOSIk=;
	b=LO4jJGNPdlBVd05iz1Giwq3fk7IGwKzl6yF9WiRpH/mW50xPk66QPX7axp3G9WRENl05
	 QxAx/SasxaX0ou7rTcsecDBR6o1NWVCD7Q3100uI75yTR9Evj2qqWuPOLZUHis0zQyZxd
	 dgJA9FDF/G4fdeIqQkKbb8v8SNG+LbZcqvKGgPyeVp2y2cqKsXzd1qYqIHbhOWpiaFlE3
	 XOyJU2eXymxup0q4UAWsp+etU9wpNj3FozIeaeN/Ypd2xzA0zUkja5UBi7zgbIKHch0pp
	 sGo4deohVbdTGewPPMGDuAomNJCfLtsia+kqZSLmCAPn7Yi86wuHyHAIuOFQEtL+Awg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZonloqkB;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54EEC606A681
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 15:44:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54EEC606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZonloqkB
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so1540034b3a.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:44:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797176660; x=1797781460; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NyJfRr4CcsmU9qALV/l7oqYCRZWA9nLPtm6uZnJOSIk=;
        b=ZonloqkBu4sBa2QS9HqWNOAkKJgnK0npDR99QtFzsUT8nDGu+xTsiYsJbDeiePOoyC
         4tchf97o+VHa7mOntAfEXqGg0pDBgOyrIgfcUi4bSBPuVn3cXu6Fzpyt2W3UlnyEvg5g
         9PTiuBcYT8oLCqKNoWj/JdmdHett9NIUYdYT+WE1bKKLKblr7HDZkKALKzAYbtDbpgHZ
         E7NANOJfppfEMpEoWp1ewBtctfO7unvRXqW5J3496veKZYui3nsvjSeQWMR6hTZC3f8Q
         76XUKtbCVbllj6EIFrgzJUEgDulTWT2LzVWuhm3n5aIgHZ+HbKIPiALkT6A9UYL93c8K
         409A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797176660; x=1797781460;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NyJfRr4CcsmU9qALV/l7oqYCRZWA9nLPtm6uZnJOSIk=;
        b=Hwhry/NuS9IgOpJVMMw3wRtpZZiBd67z7TmhKRwwpVVLtsahVdyNyCTqlv4cJnrrAF
         lHZbSgpMozmlPbJTP7yQsy2RByv60kB49vYbkfP5/zoAXqg5ipm6LuACNCSkWhnLPPUY
         VMCru/zSkmdzztt2AYGVf5mw299xva7ZirMF1ODmWjZKjh7NcfIPMfIO+582883LNXEC
         2fXOeto8L8WzkOg3XyBgoLRIHe0/ykyoygsVI7PPh6z/1IU5mBG3OreGnjWBkGyGTB1y
         zCtPVodHHUt2Eh6aHEP8ssmOuJYd0wOK5Tdfm4aLeiut2DIThhw8qnIbdkgFTgWPOata
         GYBw==
X-Forwarded-Encrypted: i=1; AL+hErEpOhHxsQnBRBYeDWEYicBqFCdFgcRW5HwJgj5vYoioUxaIefghBpNR5xE6Kc2tbuWqF/BON96VvFimv9M=@vger.kernel.org
X-Gm-Message-State: AB4q+uHzNTwr+2VB02YR2hTdPVPc5crzpoWYehKH9+94MOBzpiZW9KSs
	AwQqmgGesVz+IT4QaoRA1sy2PLmZAO3ANMt/ZWfIrm87sU3SOVW5SdkM
X-Gm-Gg: AZFdTZeb0rIicnF4kNpsOEF4b3EJFQM8/O48Ybipqk0alRYRFrUmgT31je4lSzwOuDK
	aCHUgw8KSgrZ/6CUU1fTfJYxYD9OZXz3oaQOFDLfUXJ7oMbTwRy+3x7Va14Zc+XyhnZBseTr8ky
	UYk77mt6qN3UZwGG6q/O0dKvniha44qnNn7BFTdcsyoXfb3xC6ldzBcx1jDsWaG9qfwHyDRt+dT
	eEsJLBZhb4CKuXTqNdo0cnW5UJlBp8nc++Q8QEViPyMy/N5KVGd6gKiGom5SCV7FFuvVlWTsOdU
	OPDDnbGNwgc4tMYXiq32yu77DuihSmdqry1ljz1nV8KDb/SachBrKzJDSkSWLPwKvfweb6xZokm
	t04mL8nHjDJsoSs6sXYRD7aOIvMNGyq8oop6/hsa3LnFpFAl5SdLJokMR9bD5Q7B9d100tcRs8O
	3GBea6yRTJORehoe/DrKtM7TYyzNNOUVdeyGTBtoB20ABobAi/QSumKBrUP26nD8+5dEJhLdrHK
	5GybYch8uQDVs6vC6riIku0xnRQpqVmT2h6nppZ/OUc8+2dl2A/VUSXHPFJzyRIrBCDVeacEBCq
	AOExbyd9HoxVRKGtpf52zprJKeD61qlwSyB26Tf0khPG3qhAAMGRNM6OagiIJEE98pr1JtEeT99
	GjznjUREIEJSD0ZYVchmkJGFngDjI1G8V0qJ3FWiVmAl0Y4fagvXq/xNUhFU2TnW/DDMTG/GViu
	YP65e7C95P6XOyXPtbfuKo3N9yHi1xjFeCH7TJm7x55OeFddgoqmPLiFjsqb8vFTd/SPkLoCp9Y
	r5QNngXG/9ytMBe
X-Received: by 2002:a05:6a00:23c5:b0:8e1:4716:9386 with SMTP id d2e1a72fcca58-8e9eaea3b0bmr2674530b3a.33.1797176659671;
        Sun, 13 Dec 2026 07:44:19 -0800 (PST)
Received: from localhost.localdomain ([2601:600:9200:2059:95c2:7243:fa9d:4cfd])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea422ff604sm1603126b3a.6.2026.12.13.07.44.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 07:44:19 -0800 (PST)
From: Siddharth Chintamaneni <sidchintamaneni@gmail.com>
To: Prashant Gaikwad <pgaikwad@nvidia.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>
Cc: linux-clk@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Siddharth Chintamaneni <sidchintamaneni@gmail.com>
Subject: [PATCH 2/2] clk: tegra114: set pll_p_out1 to 9.6 MHz before PLL_A
Date: Sun, 13 Dec 2026 07:44:14 -0800
Message-ID: <20261213154414.98684-3-sidchintamaneni@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261213154414.98684-1-sidchintamaneni@gmail.com>
References: <20261213154414.98684-1-sidchintamaneni@gmail.com>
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

PLL_A takes its reference from pll_p_out1, and every pll_a_freq_table
entry the init table can hit expects a 9.6 MHz input. The Tegra114 clock
driver never programs pll_p_out1, relying on the bootloader to leave it
enabled at 9.6 MHz.

Non-NVIDIA firmware does not guarantee that. The UEFI firmware on the
Microsoft Surface 2 leaves pll_p_out1 disabled or at another rate, so
PLL_A has no usable reference, fails to lock, and the sound card never
probes.

Program and enable pll_p_out1 at 9.6 MHz in init_table ahead of PLL_A so
audio does not depend on bootloader state, matching how Tegra20
initializes pll_p_out1.

Tested on a Microsoft Surface 2 (Tegra114): PLL_A locks and the WM8962
sound card probes.

Fixes: 2cb5efefd6f7 ("clk: tegra: Implement clocks for Tegra114")
Signed-off-by: Siddharth Chintamaneni <sidchintamaneni@gmail.com>

Fixes: 2cb5efefd6f7 ("clk: tegra: Implement clocks for Tegra114")
---
 drivers/clk/tegra/clk-tegra114.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clk/tegra/clk-tegra114.c b/drivers/clk/tegra/clk-tegra114.c
index 01c31f62bda16..f89da295ed4b8 100644
--- a/drivers/clk/tegra/clk-tegra114.c
+++ b/drivers/clk/tegra/clk-tegra114.c
@@ -1132,6 +1132,7 @@ static struct tegra_clk_init_table init_table[] __initdata = {
 	{ TEGRA114_CLK_UARTB, TEGRA114_CLK_PLL_P, 408000000, 0 },
 	{ TEGRA114_CLK_UARTC, TEGRA114_CLK_PLL_P, 408000000, 0 },
 	{ TEGRA114_CLK_UARTD, TEGRA114_CLK_PLL_P, 408000000, 0 },
+	{ TEGRA114_CLK_PLL_P_OUT1, TEGRA114_CLK_CLK_MAX, 9600000, 1 },
 	{ TEGRA114_CLK_PLL_A, TEGRA114_CLK_CLK_MAX, 564480000, 0 },
 	{ TEGRA114_CLK_PLL_A_OUT0, TEGRA114_CLK_CLK_MAX, 11289600, 0 },
 	{ TEGRA114_CLK_I2S0, TEGRA114_CLK_PLL_A_OUT0, 11289600, 0 },
-- 
2.50.1 (Apple Git-155)

