Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796322567;
	b=EkowjoWcZ85i3TyI41/MYomiLjBD0DCM88y6rIL8ZQa7YlrZsct8ZPXMBIBKEoKzFqqp
	 S4FVYZyEgEQ3gqS4NeSWrdY/B6tYc1CehRSIW4oTo8z6SIjjrQGJZ9/jtUq2Vbl91f8zG
	 5iYrF0n4987i3WTP2j4D1ngLmLFUMZmeUsqRFVipfl1QV/BD/mPm40PMBCAa8SYygNAk6
	 BckUe0NNqQlvptR1kSUghrF6vL55UV8kZeZIfIOQ3ZeYWaozoHDjyEk/gRGF0xRLn6Rt9
	 jmcNdPPfI6/bavB0VrZh4HHsVu/RcU5THrR6vQ5vtXud3fFVypZQLV5eaJqenXIb9gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796322567;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9V0Q6ubNuac/JRpy0O4rDYE5wqK1sM9D1r4SXjq9ZfI=;
	b=dsNlANqKGZf906JE9qPFBJK3mB899/B33H04UiMh0FWLzp4Va1Q1/fS23SljRp7tjawk
	 z/3+2lLwJiD5ERil53svLoLzlQlINQ+ik4BxjEwIrdL3592lIKn7iIgC+eXDaXpIcppin
	 QhR0c/lcpXg5Sm5H/t1HZu3bSQrWzokwU1qnhTBWzN0Zw1/vyGo4v8LBt9OdgOmZzyV0L
	 lB0M60WtnDjc+5O0ROJ3lxjB3XbDo7yEQwNBhY8B9RVO2nB1T8aVkaHVpPQn04beyCRQ4
	 YVIh11ZZ0URxRBQEpe7qRSTgrBJg0HkwCZ9GUh0iv4RumBQRTGAfJ9HHThpl0Q2zDhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=siaIsxlP;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3BB8606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 18:29:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3BB8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=siaIsxlP
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so764595e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 10:29:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796322565; x=1796927365; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9V0Q6ubNuac/JRpy0O4rDYE5wqK1sM9D1r4SXjq9ZfI=;
        b=siaIsxlPLB3rwUgI8MyWZpfq/pA6edctuKQZkPBIoDfvUEAEPE3dSD19CRE1qlgUPv
         niQrtubfQY52vtpr8+2HCREz+w+reX5yKTdKNpw8Y3PldX/ZfywK78f0NFzSciWTST87
         lB3C6hNg5z9mZvVLKtNYpZn7PbtdNCuLC+ci8reFGkoblnFiZZx6B8P1VToS9hQF44Q2
         lbnoAeYu2oFi3j5TqMYfnSuiODAp8rqljDYr2mwAEEQ/sONpRQaOa5ay0OqV/rZLfEFN
         d1fpLjbYawvFnubZCYv/IDrLdCcST7olu9hbcMEck80b1wjWqkz78nbzGDNR7sHvPlbG
         ejqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796322565; x=1796927365;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9V0Q6ubNuac/JRpy0O4rDYE5wqK1sM9D1r4SXjq9ZfI=;
        b=yEG8uFYyo73tbG+LP4CDWwqrsi12CCjCWlsUF0fwCuv4HgkUNqGdynvG7Ruyp7Pfj+
         jZ/N8HJpaGjL61VjVnjUmHVfSjiTI6XsZWpkEd3/BbkYCQ/ozDqkEiClTxzXYKAlBrAm
         A50VvVAx0Gp1cckyh0eeNhJoUiOY9EUFaY3Elr/FVTTBNtn7kLnTDGHSPW45hN249geJ
         y9BjJK+3AXYxAq9Fp2aoQJjBqvdejU+Cc/jMNPofbM01Fthyvi/6d3C6Phze05/Y1qzT
         Je6yenXppohFIeoqOlwquDouchac7v2EYCpxm0lJhSatwTS+xcK0z/uvBAT8PAJFf6Dv
         +14g==
X-Gm-Message-State: APuU4Z8hoshaTMJ7jBbIzvLtpseWSo6lSaRatpieJ8YUO/2gLYAy4lCy
	yaWyBhi1YkF0Yli6wWmOqmQ/UydltGpplDENIASiP2v9qxqLVXcfuVPi
X-Gm-Gg: AZFdTZfr6mMeEY4TE2/K8e+3XZrPL3A28iyBV3dTjSIR9Gmt9/Vb5BjtSdJV9eTxnO9
	YNM3BsbQeJiAjW+g1/Jh1rObZU7Vue+XiH7j16OWV0D5+M16Iwx3uGhEnEjCuneEgsbT3XfGbuw
	DLihfWuU4DcqCHY0xzOoEGMCRGjb3pZASC2CLNoz8b9ExTWJmEfsor3E5VBiSTkaLq+Jn7vyRJY
	Yp12FKJBKuQSElJzj5Sp4TLLkGunDK6GsSpU28fsBhaa5CJou6eFJHDwe9ITennyg1HWPdQ97io
	QBziKvBocPP6NRk1bSTtL5jSX9UHVOlNUzJajfckTOzgVTB+uZMkmKI+AuZb6HWF4XB+pkgdEej
	vrGVMrdgfDFfKtz+uQHnXpfumBlIpHpZJytQMqUQ7cw0KyFhiDd2wep2N7IXzgGrd7KeFh9zVuI
	kn+nOcEI0KEd7s4b+85PbyUXyHYClVh3yGpuNtf6rH3uCDq6wY9KEUuCxnzjDKnh6ElUnMMBAVD
	57VCawCSaAsU/FDUAOZJ3XgnX3K0NjWHO3Q1JQv/tewo7sfJtLrD0OfTrCKxXIW83+cYNgX/Cd/
	DRXTRguMxHmmUM0CPJofVI2LC0mmLvQJTZscekXUuhRnZe/I0dmN2v8TdCLmWKuRerOPbBaLOnl
	c24WEFcSBnhMT1d1qKQ==
X-Received: by 2002:a05:600c:5306:b0:4b7:6aac:7406 with SMTP id 5b1f17b1804b1-4bb887ca0bamr781968615e9.3.1796322565216;
        Thu, 03 Dec 2026 10:29:25 -0800 (PST)
Received: from nixos-office (195-23-151-163.net.novis.pt. [195.23.151.163])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe008d0c8sm100890535e9.6.2026.12.03.10.29.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 10:29:24 -0800 (PST)
Sender: Julian Braha <julian.braha@gmail.com>
From: Julian Braha <julianbraha@gmail.com>
To: pkshih@realtek.com
Cc: linux-kernel@vger.kernel.org,
	linux-wireless@vger.kernel.org,
	Julian Braha <julianbraha@gmail.com>
Subject: [PATCH] rtlwifi: rtlwifi: remove dead halbtc8822bwifionly.c and header
Date: Thu,  3 Dec 2026 18:29:22 +0000
Message-ID: <20261203182922.2544575-1-julianbraha@gmail.com>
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

halbtc8822bwifionly.c and header halbtc8822bwifionly.h are completely dead
code. No Makefile builds the C file and no C file includes the header.

It seems these two files have never actually been in use, because they
were originally created by commit 94907e8d135b ("rtlwifi: btcoex: Add
8822be btcoex supported files for wifi only") with the intent that the
r8822be driver in staging/ would use it for antenna control, once the
driver moved out of staging.

However, the staging driver (and staging copies of these files) were later
removed completely in commit ef4a0c317373 ("staging: rtlwifi: delete the
staging driver") without these two files being removed with it, leaving
them as lingering dead code.

Let's remove them.

Signed-off-by: Julian Braha <julianbraha@gmail.com>
---
 .../rtlwifi/btcoexist/halbtc8822bwifionly.c   | 44 -------------------
 .../rtlwifi/btcoexist/halbtc8822bwifionly.h   | 14 ------
 2 files changed, 58 deletions(-)
 delete mode 100644 drivers/net/wireless/realtek/rtlwifi/btcoexist/halbtc8822bwifionly.c
 delete mode 100644 drivers/net/wireless/realtek/rtlwifi/btcoexist/halbtc8822bwifionly.h

diff --git a/drivers/net/wireless/realtek/rtlwifi/btcoexist/halbtc8822bwifionly.c b/drivers/net/wireless/realtek/rtlwifi/btcoexist/halbtc8822bwifionly.c
deleted file mode 100644
index 145d6f9c017a..000000000000
--- a/drivers/net/wireless/realtek/rtlwifi/btcoexist/halbtc8822bwifionly.c
+++ /dev/null
@@ -1,44 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0
-/* Copyright(c) 2016-2017  Realtek Corporation.*/
-
-#include "halbt_precomp.h"
-
-void ex_hal8822b_wifi_only_hw_config(struct wifi_only_cfg *wifionlycfg)
-{
-	/*BB control*/
-	halwifionly_phy_set_bb_reg(wifionlycfg, 0x4c, 0x01800000, 0x2);
-	/*SW control*/
-	halwifionly_phy_set_bb_reg(wifionlycfg, 0xcb4, 0xff, 0x77);
-	/*antenna mux switch */
-	halwifionly_phy_set_bb_reg(wifionlycfg, 0x974, 0x300, 0x3);
-
-	halwifionly_phy_set_bb_reg(wifionlycfg, 0x1990, 0x300, 0x0);
-
-	halwifionly_phy_set_bb_reg(wifionlycfg, 0xcbc, 0x80000, 0x0);
-	/*switch to WL side controller and gnt_wl gnt_bt debug signal */
-	halwifionly_phy_set_bb_reg(wifionlycfg, 0x70, 0xff000000, 0x0e);
-	/*gnt_wl=1 , gnt_bt=0*/
-	halwifionly_phy_set_bb_reg(wifionlycfg, 0x1704, 0xffffffff, 0x7700);
-	halwifionly_phy_set_bb_reg(wifionlycfg, 0x1700, 0xffffffff, 0xc00f0038);
-}
-
-void ex_hal8822b_wifi_only_scannotify(struct wifi_only_cfg *wifionlycfg,
-				      u8 is_5g)
-{
-	hal8822b_wifi_only_switch_antenna(wifionlycfg, is_5g);
-}
-
-void ex_hal8822b_wifi_only_switchbandnotify(struct wifi_only_cfg *wifionlycfg,
-					    u8 is_5g)
-{
-	hal8822b_wifi_only_switch_antenna(wifionlycfg, is_5g);
-}
-
-void hal8822b_wifi_only_switch_antenna(struct wifi_only_cfg *wifionlycfg,
-				       u8 is_5g)
-{
-	if (is_5g)
-		halwifionly_phy_set_bb_reg(wifionlycfg, 0xcbc, 0x300, 0x1);
-	else
-		halwifionly_phy_set_bb_reg(wifionlycfg, 0xcbc, 0x300, 0x2);
-}
diff --git a/drivers/net/wireless/realtek/rtlwifi/btcoexist/halbtc8822bwifionly.h b/drivers/net/wireless/realtek/rtlwifi/btcoexist/halbtc8822bwifionly.h
deleted file mode 100644
index 5fc66cea74b2..000000000000
--- a/drivers/net/wireless/realtek/rtlwifi/btcoexist/halbtc8822bwifionly.h
+++ /dev/null
@@ -1,14 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 */
-/* Copyright(c) 2016-2017  Realtek Corporation.*/
-
-#ifndef __INC_HAL8822BWIFIONLYHWCFG_H
-#define __INC_HAL8822BWIFIONLYHWCFG_H
-
-void ex_hal8822b_wifi_only_hw_config(struct wifi_only_cfg *wifionlycfg);
-void ex_hal8822b_wifi_only_scannotify(struct wifi_only_cfg *wifionlycfg,
-				      u8 is_5g);
-void ex_hal8822b_wifi_only_switchbandnotify(struct wifi_only_cfg *wifionlycfg,
-					    u8 is_5g);
-void hal8822b_wifi_only_switch_antenna(struct wifi_only_cfg *wifionlycfg,
-				       u8 is_5g);
-#endif
-- 
2.56.1

