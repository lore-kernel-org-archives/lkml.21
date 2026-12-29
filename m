Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798544675;
	b=2KJqkjnT+3qJfgh8BgmaLgEJmgxA5RCL/CxqUlb1Ikw7EPyQYgbHuJOJIUyQxG+zCdF1
	 Q+iKEcizFvoBv/63hOAc12S0hEk4IbyPfNMeJlZDsyqhzmlwSBQDOjG5OaSvJEr68sJpW
	 zqmQ3t+FsL2YYfymaEW7MPTUpg7bief7Ir13Crxy5Wh5ST07p2Zp8ktFcnS+r3/+iKeI3
	 iOY3lUCddrar0PyEiWCcz01wttL2o2e906r6y4p8sqvrVO4Wm74l2Xx/C3TY0i4URweek
	 JsIB/Ei4sGoE3IOsHiWC2mQ0EUSQFYXAsSHwL66BtxHDTP3gR6I6R7RW1PJakrTYFHA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798544675;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WIPeTxD/1oThiMZyHXL0zDk8wCDTPwXcfsAMkEhBj04=;
	b=RGG/D2pAKHhaDiGXltr3v7dVUun2yfzjdtsfqABsov2a/C/6KkQFvFZkV713sRCYFsa1
	 +5GzZ5JPNPkbAaTE7f1JNefcsjoilipqVngUtD6NQrvJ/qSgDSoTKMQ3rcAdAmPMtWmIs
	 MxP7yo5sEikFi8MEfdzXegsJ5kh3AhZHMjf9Qcb1tUlyHaMobTJd3ck3wm3z6ZxLfgDsd
	 qsBOk1P6oJZu3jdh5+roWC1XQMqiE1SrmqsFWe9r7bzj5LFT5+JnJQ6Tn1khGLHW8kfcP
	 Q0MjB/6mDPm5FFfcjEmWPfWkUls31wi/bCgFdavkgNXmAEAN2WoQh09B0fGsufASrww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ZML+8o/j";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A166D606A684;
	Tue, 29 Dec 2026 11:44:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZML+8o/j
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798544675;
	b=hCfY/RWSDg+eXTCGH7d/70z5wOOPUJxEGvRd7cuGob1XInOozgNMBRoQjhdnsBwI7vhU
	 HiGD9Ukv11LwjudBEBpx3XqMfKEzt/CNICdnjZtc0kveYmjYqjx9B8J4Zl9FCAzOFP8Nr
	 z/ueRkzzGsH7QdvtM2AjM1OYI+opXBJa23OYrsRTpOC4ggmT273HKtOEYKjuOterVKHRP
	 N/+KKgp+bPxVIFwR25Pb/ksx/c5R6RU7geWaowWPR3p02Teoz1R0EmkBsrl9iGJksMFip
	 QE8UItY0ZHTKPwMq6bTvkrdKk8OY+FaF8y5e9zNDgyXQ+M07Nbngb8MaW2OBKzIgFhA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798544675;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WIPeTxD/1oThiMZyHXL0zDk8wCDTPwXcfsAMkEhBj04=;
	b=GPrgMfS1odGVzZDn+olDXNg18iRVCaV2APRAELE2sobOcUg9DiT4tzuIqW2v2I6qRYVY
	 dJt9D7yHGnK/6a5zu74S+PfW47vd/YbreFpO+7LuzRsnlRvUsfm0H9fTA75Uqt+9AGg2y
	 8JzBOqd+CIuUVrA4n4woG0/rxTZGl44Q6qylOLecrCwRaqpzLzg7+ImgphJwGU4ux08ZO
	 5MJAWdkKupKYykOHWudUi6I2OXh4m1OAxmTc9FzRuB5A/tPMGqWRg7mvHlIjI/17NyF7z
	 GccKHggtbw/LWhJ0u+AmtiiZZQESsaHIepPiwMgCyihgnT6usHSwdBTD8mM8rvJNgSQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1CE3B1F00936;
	Tue, 29 Dec 2026 11:44:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798544675;
	bh=WIPeTxD/1oThiMZyHXL0zDk8wCDTPwXcfsAMkEhBj04=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZML+8o/jNxciifl26PEp7+ThsseLijIsxUYocEUvD06rcEumFvD3PZVhlOdydO1U4
	 NJ+FohVy4zXue4lASfHt14/1GdU6EMlZ3JOv/GxxvhSH353eUNx7rNF10gDxdTqNRz
	 k7PPFbFsviGH9r6TUqq1ImmkD67WjKabfBPMYbJ/mHzgBf/CXgHrmpWL5yHc1okErg
	 4P7upSi9xG3GpCNNk/VsfxYUX5sgbOuVPJBn6p0d7fM12UPbhZQYKVGn9w5VhieZmB
	 TsLDvA7OEkso05gRHaVFAheE5giSJQOP8D5rj1YhtFiFp49iR+chX42DmQ35vydy9B
	 Wl4VnXEqL+UAQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C6A9358633;
	Tue, 29 Dec 2026 11:44:31 +0000 (UTC)
From: Jian Hu via B4 Relay <devnull+jian.hu.amlogic.com@kernel.org>
Date: Tue, 29 Dec 2026 19:44:28 +0800
Subject: [PATCH 04/12] clk: nuvoton: ma35d1-divider: Handle
 divider_get_val() errors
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
Message-Id: <20261229-clk-divider-get-val-checks-v1-4-7a2384e5ab56@amlogic.com>
References: <20261229-clk-divider-get-val-checks-v1-0-7a2384e5ab56@amlogic.com>
In-Reply-To: <20261229-clk-divider-get-val-checks-v1-0-7a2384e5ab56@amlogic.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 =?utf-8?q?Andreas_F=C3=A4rber?= <afaerber@suse.de>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Biju Das <biju.das.jz@bp.renesas.com>, 
 Zhangfei Gao <zhangfei.gao@linaro.org>, 
 Haojian Zhuang <haojian.zhuang@linaro.org>, 
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>, 
 Bintian Wang <bintian.wang@huawei.com>, 
 Michael Turquette <mturquette@linaro.org>, 
 Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, Arnd Bergmann <arnd@arndb.de>, 
 Vladimir Zapolskiy <vz@mleia.com>, 
 Piotr Wojtaszczyk <piotr.wojtaszczyk@timesys.com>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>, 
 Chen Wang <chen.wang@linux.dev>, Inochi Amaoto <inochiama@gmail.com>, 
 Orson Zhai <orsonzhai@gmail.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Chunyan Zhang <zhang.lyra@gmail.com>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Maxime Ripard <mripard@kernel.org>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Archit Taneja <architt@codeaurora.org>
Cc: linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-actions@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-renesas-soc@vger.kernel.org, Inochi Amaoto <inochiama@outlook.com>, 
 sophgo@lists.linux.dev, Chen Wang <unicorn_wang@outlook.com>, 
 Stephen Boyd <sboyd@codeaurora.org>, linux-sunxi@lists.linux.dev, 
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, Jian Hu <jian.hu@amlogic.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798544668; l=1371;
 i=jian.hu@amlogic.com; s=20261225; h=from:subject:message-id;
 bh=LeFaIpYF3Eu9T4AAyRJK5aF3PTRa7oMtUVf5X9aSs00=;
 b=3+1FIDxuxLo9i6x9fsTmQWDUdc6s9KShvtObratXAKUe7SJcSKsM1iL0OgJlnDGxelbDUN85j
 70I8JbQ3QAcCxKVUDIGwdZEoqlOzyWaLZuK/6kqEJTJneoUAm3yVMNv
X-Developer-Key: i=jian.hu@amlogic.com; a=ed25519;
 pk=s0vLpX6fGNATP1IjsnrN0QwjwQX4WKz+dLjyhwULRvU=
X-Endpoint-Received: by B4 Relay for jian.hu@amlogic.com/20261225 with
 auth_id=1994
X-Original-From: Jian Hu <jian.hu@amlogic.com>
Reply-To: jian.hu@amlogic.com
Content-Transfer-Encoding: 7bit

From: Jian Hu <jian.hu@amlogic.com>

divider_get_val() returns -EINVAL when the requested rate cannot be
represented by the divider table or flags. ma35d1_clkdiv_set_rate()
subtracts one from the result and writes it into the divider field
without checking for an error, so an invalid rate corrupts the register
instead of failing.

Return the error before touching the register.

Fixes: 691521a367cf ("clk: nuvoton: Add clock driver for ma35d1 clock controller")
Signed-off-by: Jian Hu <jian.hu@amlogic.com>
---
 drivers/clk/nuvoton/clk-ma35d1-divider.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/nuvoton/clk-ma35d1-divider.c b/drivers/clk/nuvoton/clk-ma35d1-divider.c
index e992e7c30341..fd2907939e67 100644
--- a/drivers/clk/nuvoton/clk-ma35d1-divider.c
+++ b/drivers/clk/nuvoton/clk-ma35d1-divider.c
@@ -57,12 +57,14 @@ static int ma35d1_clkdiv_set_rate(struct clk_hw *hw, unsigned long rate, unsigne
 
 	value = divider_get_val(rate, parent_rate, dclk->table,
 				dclk->width, CLK_DIVIDER_ROUND_CLOSEST);
+	if (value < 0)
+		return value;
 
 	spin_lock_irqsave(dclk->lock, flags);
 
 	data = readl_relaxed(dclk->reg);
 	data &= ~(clk_div_mask(dclk->width) << dclk->shift);
-	data |= (value - 1) << dclk->shift;
+	data |= (u32)(value - 1) << dclk->shift;
 	data |= dclk->mask;
 	writel_relaxed(data, dclk->reg);
 

-- 
2.53.0


