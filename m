Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798290501;
	b=1Kqf6RbcTHsaOydj1b3mAJnPv8WTWuvwneOnOgOjwh26BreYwa/PeXqa9DO7Nx+z26fS
	 xTn0tlId9uj++xcPo9Cm5vq9vGh6zo0V/K1FnSWRnYeU41R4SPylhpiJ8H9QbpMwHal+X
	 yBBBxk+DF89O4/CL/KqBz3Lsdj+QEhriEJLKwY71buj2u6In632KoaEUJAvG0QiIsp2hb
	 qZZ8+kLSErtkMdaur52HP/D44K4ZVYn3ewtY6wHe2nlmOz6FKvhMBqqUsG8t599mv+b2X
	 MfM/SVfXh3ywIPCmgwNfMrY2HAmDNHz2mBBcNdK1+KSTSbrZ7LlBa3LZjyY1lC77YjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798290501;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=47i7EgDlBU9bUZdtrfxT4LjPRusYPmVWIbYbts16rbY=;
	b=uwv9HwNX1bwOQNI0TSs2gB1pbc0NEKKXGqlg9aZUj69EUAdO4OUAthDBXAfxQGo9MLqG
	 Ks7sMcY/pjm4QKAqnilSZnpwHWMtCI8tghvExdbEfh/PtZYNgG0A7XEb9j7UW3bimXjsI
	 6/DSFaIo2Ufv6KjPohvQ9SoRfaVP2r0+k68JxvytPoYbRPUnxDmnmeXxpb+Q4juzH+eQa
	 tTFC45MnyfRUPMK3hnEYQn95jbPpiuuovX8hS9k0pFZUnk4v6DtHpckto90DYswonOOrE
	 wMkJiwombzGnx+AH/VjVoZpVIH7PSTVCfsY69ULnZjYAC/+VvoZ0OIQ5bEJjqqAVN7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=thinkoid.org;
	spf=none smtp.mailfrom=thinkoid.org;
	dkim=pass header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=HMsCY2nH;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C4CE606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 13:08:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C4CE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=HMsCY2nH
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-95157d59e0cso450011785a.2
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 05:08:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thinkoid-org.20260707.gappssmtp.com; s=20260707; t=1798290499; x=1798895299; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=47i7EgDlBU9bUZdtrfxT4LjPRusYPmVWIbYbts16rbY=;
        b=HMsCY2nHqmN5N2FFyyROotqINIi+lkSvvo9+0I4dcrWjiBzUfomruUBUJg8R5fJNsq
         IMZiY1eI0VHW6TcX1P9MKts7ELo5F79K9rNcy+vrCVuWFtsymN0aS2WCb+aPMiC8pplz
         wJ03MCuxALrLFRdqYUEZ44kVxY7V3mRf56UPDhe+DJfECKLKK3tWofttcIIUwxSXsHfi
         3JDAQVNLxMKwuhfpoHoGyzUvKtQgEYRVxGB766e1N4Vs3F2V//Q4irG1zJBiWu5bHqwN
         vVO3jgu4MwcXysgbnBsJwWmmHaPSVRrQ36E10Xk8QuRS9E9VVGHFhSNs+AZj9ttdVdj5
         XXzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798290499; x=1798895299;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=47i7EgDlBU9bUZdtrfxT4LjPRusYPmVWIbYbts16rbY=;
        b=Fh2yGHCXcHpTEbTelHcOzat9796vcIZOty9e3pmxZ6vfLgt9qKfOhxi+DPf6NQBZyn
         IjkBv70lxbELinZw75FHHOr/oKAxuLgAV2MWwCO+6wYsbZfrzK2O/qWUGErxisRZ5pJA
         1ghqQ3fquS7/s5B+UVgCc9pSzP76pIaKcbS7hUy6ML4NIC/KNHU/U2ufC6hGaHhdI/wC
         DIRr9/cn2GoP78eUoNvA7pBUs9Z5U9unsqFoquz+wKJjimvqGsmH5t/n3rJT7hvWc6Cq
         K3S28cduwi25QWFYFYhbMj9iNFC1izSzLyf3pO5iaicSoder4Fzh9Roqdz1vAt+miP3o
         TIug==
X-Forwarded-Encrypted: i=1; AL+hErEF8xEMN8Y9yaqtOp19yrrB8obtL8w2I6mLweD78gmRhXH7g+R9jxbKrIz1iUp0HDxrqL7HySj/ppK8J8c=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPj7AJnxiLCDqGc5bH4Ap2wDsvvHkbh554OUVd9BHVjoh8QB5y
	3OVBFMDSHjtQCv9aO0v3rVeJC6rtbzelffGU8mJcLkz15OVaWrtwPxF52tvO86AJWBs=
X-Gm-Gg: AZFdTZc7M6ivmJnBfwUHocovyBv9erYX5eDxoWzfRupvg5gXTc7308a1uRgCLRa8fm/
	0Hisi+NYRBr6ZAeHdhmy+9VSzvxMU5IHPzJtcsg+jMqEfGCXV9fslZp6YUmQ7cFGLrgF1Nt/RaL
	a/U0vlDlxUbJYmi5arAzpM9JLMCyQdIS/6ZHqFAl+HOT27q2yFQCeGNyiKtUbH5A3pFv+dGXXdu
	6N2sSCgA8MStvQc3tVG+04FpuLPNxGwLK3t7TlvJ5R0hOtXqsLPbFS3/7xtT03/f97vlNwqnLZi
	4M2lPfNb4dtuekMlro04ZR0ZtzTl34I9+wVHMKvyPQ2wYq7oTxQ+JtnvvTFdg3CFnPKISfw692B
	xddmQVHveH7H0bbEWd0UERvRaKMAfPAnukvFePXpvJsl8b1cu13YqZkPAWgDSIwnXHXuqOn2KYP
	JU8ZGc2ZMWbvNYZ9Ik6Z/y/fmyE7WiuPShjJwSvOy3w5FqHhtZ9N+tZDsgRowH2mnRFWlBFXYnf
	Lo42cpch1x8v3X/lOPxA8nn/tpZQkb6Dp91muvJYNDOVA7mQZBE6opetpOzBEgsJDYIO3M1ojhW
	ijrC2Pr9Cg9DrpJFnSzgVgiXT1M=
X-Received: by 2002:a05:620a:450e:b0:95c:5f1f:88bd with SMTP id af79cd13be357-95c5f1f89fbmr979355885a.77.1798290499415;
        Sat, 26 Dec 2026 05:08:19 -0800 (PST)
Received: from armok ([2605:a601:9b7d:cc00::9])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951def4ca31sm1699949185a.15.2026.12.26.05.08.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 05:08:19 -0800 (PST)
From: Liviu Nicoara <lnicoara@thinkoid.org>
To: Bjorn Andersson <andersson@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>
Cc: Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Stanislav Aleksandrov <lightofmysoul@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] clk: qcom: clk-ref: register clockless regmap with syscon
Date: Sat, 26 Dec 2026 08:08:09 -0500
Message-ID: <20261226130809.25524-1-lnicoara@thinkoid.org>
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

Qualcomm TCSR clock-controller nodes such as x1e80100 and glymur carry
both their clock-controller compatible and "syscon", alongside
clocks = <&rpmhcc RPMH_CXO_CLK> as the parent clock input for the TCSR
reference clocks.

When a consumer looks up the TCSR node via syscon (for example
phy-qcom-qmp-pcie reading qcom,4ln-config-sel on x1e80100),
of_syscon_register() treats clocks[0] as an MMIO bus clock and calls
of_clk_get(np, 0) followed by regmap_mmio_attach_clk(), which calls
clk_prepare() on bi_tcxo once at boot and never unprepares it. Because
clk-rpmh votes xo.lvl in both the wake and sleep sets from .prepare(),
that permanent prepare count pins xo.lvl at 0x3 across system suspend
and blocks CX/AOSS power collapse.

Register qcom_clk_ref_probe()'s clockless MMIO regmap via
of_syscon_register_regmap() when the node is compatible with "syscon",
after qcom_clk_ref_register() completes (so deferred regulator probes do
not leave a stale regmap registered) and before publishing the clock
provider. Also expand tcsrcc-glymur's max_register to cover its 0x21000
TCSR window so glymur's qcom,link-mode lookup at 0x5000 stays in range.

Fixes: 22c70e573200 ("clk: qcom: Add generic clkref_en support")
Signed-off-by: Liviu Nicoara <lnicoara@thinkoid.org>
---
Tested on Dell XPS 13 9345 (X1E-80-100) on v7.4-rc5 (rebased onto
qcom/for-next after bd5d4cb7ebee): bi_tcxo boot counts dropped from
en=12/pr=13 (with a permanent "clock-controller@1fc0000" consumer) to
en=12/pr=12, and rpmh_flush during suspend dropped xo.lvl (0x300e0)
from s:0x3 w:0x3 to s:0x0 w:0x0. Combined with ps883x xo_clk gating,
fw_devlink sync_state completion, and USB host wakeup disabled,
lid-closed deep-suspend drain dropped from 1.24 W to 0.78 W (-0.46 W
combined delta; per-patch share was not isolated separately).

base-commit: fe13a9e3e62e (qcom/for-next)

diff --git a/drivers/clk/qcom/clk-ref.c b/drivers/clk/qcom/clk-ref.c
--- a/drivers/clk/qcom/clk-ref.c
+++ b/drivers/clk/qcom/clk-ref.c
@@ -8,6 +8,8 @@
 #include <linux/delay.h>
 #include <linux/err.h>
 #include <linux/export.h>
+#include <linux/mfd/syscon.h>
+#include <linux/of.h>
 #include <linux/platform_device.h>
 #include <linux/regmap.h>
 #include <linux/regulator/consumer.h>
@@ -189,6 +191,13 @@
 		if (ret)
 			return ret;
 	}
+
+	if (IS_ENABLED(CONFIG_MFD_SYSCON) &&
+	    of_device_is_compatible(dev->of_node, "syscon")) {
+		ret = of_syscon_register_regmap(dev->of_node, regmap);
+		if (ret)
+			return ret;
+	}
 
 	return devm_of_clk_add_hw_provider(dev, qcom_clk_ref_provider_get, provider);
 }
diff --git a/drivers/clk/qcom/tcsrcc-glymur.c b/drivers/clk/qcom/tcsrcc-glymur.c
--- a/drivers/clk/qcom/tcsrcc-glymur.c
+++ b/drivers/clk/qcom/tcsrcc-glymur.c
@@ -102,7 +102,7 @@
 	.reg_bits = 32,
 	.reg_stride = 4,
 	.val_bits = 32,
-	.max_register = 0x94,
+	.max_register = 0x20ffc,
 	.fast_io = true,
 };
 
-- 
2.56.1
