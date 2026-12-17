Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533680;
	b=wixVS9PxjsDH8eXWmjQvx7Q1Wm09tbedwIIsuBkK0KrJc++F60WQszLhTsvpHYPVvcNe
	 ooWeyMFr690tl90yZmL6TUrN0RTyLjf9hw6yQ9KzCJ/T4U09oIPVxbFF1S3bXsrxsarb7
	 wFFLlBI9JGUV63J+30g4ZJn9CkwTlA+lk2TuB35oLNCNyqktADdnPQFULqOGUJ/D3BzH5
	 HG6Gxbx2sX2MA47bgLtBK3yKR7xQfM/wNVvd1ZJMbix/djH0da4hmk+EQWMFyr/ygeERn
	 IpoMkij2ukyr7pvXMBD1xfP7QZ2Ogro2pb1WBWU1KHGhApvYBwRjP8B9VUs7SGpoEWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533680;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 Message-ID:Subject:From:To:Cc:Content-Type;
	bh=OTUAA0RYaOZoCa4u97XidvbZHQxEyHNfO+ZzZLz5khw=;
	b=U60+TtmrsRgDQrWPfMvCxnYgSOuBVJZwHGy/B7FZvdeaf94mFh305KfPFzq3YF7whB0n
	 M4GDRY0ifvJFLgjltDXwgeS0H3iKE08GW58umXWrMtOXeqi/OgaAsiBgPF+jtQJslAPyI
	 zX507er0JN8IDmIOJ9ap6CWuFO8kU8aHNNFxqbcbJxvVjuduc9hpBt3pmkPHtKp77Kib+
	 tO9NRP0dTgUS8Pns9l3XGyYRLigY7mco4s6diIOpbunfyT6kcKorkY0qzNY9k7UIvMrbM
	 PD4Uof9fLdYJkcl+/40vlU/T2NxVfrh1P72AWxMDT1oCqZH/XvAQRWHzb5oRBVSKSrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elbadrym.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YD9qWbzF;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AE00606A687
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:54:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AE00606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elbadrym.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YD9qWbzF
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38a4824d836so2460602eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:54:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797533678; x=1798138478; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OTUAA0RYaOZoCa4u97XidvbZHQxEyHNfO+ZzZLz5khw=;
        b=YD9qWbzFfLIcYsYx/zdGHJuePbnvKkTQDN3O1QByloBwUKkRHuCBAzNYlVyblFlHz8
         sfdezIUKSGUfD8bkngX4WgRiqMWuJLyc4jx8BdP9egv9vdmUG2odENluXuZYXOZpsPNs
         D4hQT/ZGZwgO+XKOkmPV3pQki5zVVj2Cpjq74FsDTbjb6ECu9UdIIQkO8Wb+bI7CMtGR
         qkMcKSMfXEMXG7aavfHA8xmmwcxfcpOjuVA5coy0Gb597tid4mTBrBfjqpaXBxnoq1f8
         t2d9aBP6YTs7iCcfRoXVmg/XbXolL3ia/6iYCgPpdTU9j1LN3RhCKS5+0Fd5gZxqAWGP
         mpkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533678; x=1798138478;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OTUAA0RYaOZoCa4u97XidvbZHQxEyHNfO+ZzZLz5khw=;
        b=Fgtix5R7XoRZVqFwDBLRcrC7bgdOi/7lKNSLHfmSBPtEz1LuDHrJd15i3zX2GbP5Wj
         6rrKbqDUJx5UO4Yqmss42UF3Sghmd3TjoVP1PhUv7Go8BmmTbUU5u5qhlwExJN2XSUQb
         Gv1PrYZ8VQUgsk5suZA7m68oY0qJA3XpM3/Ns9HMUopC+Uy7bGPL/n0w1+rVlpenpHYJ
         JmSDt6jUeAxzj95z+wCFJ1JrTGxT2G9gMD0UbByV+s8daEgS6nG5auxdeQ9IUdTHHbse
         EtbB2Hd6kbaKZl1V5vJZWNf5R7AjSPBHrLWOE83wECE0XXwtzrA/R5F+YvA2fxdoOHGI
         cbxg==
X-Forwarded-Encrypted: i=1; AL+hErHoGjN0+D2E/NGrVWCXBOpyUmy7zaRYyGj4bPtW1HLT92OIAhVAxwqnwQkeOhui2xgtOKPq1s4Z+lRBZ08=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHT96pu0N/lSu+iB2lcDdJ+iXIRP4J99dGIjTJYoklwt1Ow7R4
	pGQLZKPFN2010XMiV7oP8tVK7gi21zwpgWepU6HOo+UsojvVnUJCjvE2fidPp7jNawx4Xugqaxs
	jYf3SHHcR449bRw==
X-Received: from dycoi2.prod.google.com ([2002:a05:7301:da82:b0:384:e0d0:f88e])
 (user=elbadrym job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:693c:2d89:b0:38a:55e5:5aa2 with SMTP id 5a478bee46e88-38a725b210amr3128936eec.13.1797533677859;
 Thu, 17 Dec 2026 10:54:37 -0800 (PST)
Date: Thu, 17 Dec 2026 18:54:36 GMT
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Message-ID: <1797533676.series_3_mmc_hs200.00.elbadrym@google.com>
Subject: [PATCH] mmc: core: Gate HS200 on 4/8-bit hosts and reject 1-bit fallback
From: Mo Elbadry <elbadrym@google.com>
To: Ulf Hansson <ulfh@kernel.org>
Cc: Ivan Semenov <ivan@semenov.dev>, Alex Hu <alexyh@google.com>, linux-mmc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

JEDEC eMMC HS200 requires a 4-bit or 8-bit data bus, but
mmc_select_timing() invokes mmc_select_hs200() even on 1-bit-only hosts,
and mmc_select_hs200() treats a 0 return from mmc_select_bus_width()
(1-bit fallback after 8-bit and 4-bit tests fail) as success. When that
happens, mmc_select_hs200() returns 0 without restoring the previous
signal voltage, and mmc_select_timing() skips clearing
EXT_CSD_CARD_TYPE_HS200 and skips falling back to mmc_select_hs().

Gate HS200 selection in mmc_select_timing() on MMC_CAP_4_BIT_DATA or
MMC_CAP_8_BIT_DATA so 1-bit-only hosts skip HS200 cleanly without
logging spurious errors, and convert a 0 return from
mmc_select_bus_width() inside mmc_select_hs200() to -EBADMSG so
mmc_select_hs200() restores the prior signal voltage and
mmc_select_timing() clears EXT_CSD_CARD_TYPE_HS200 and falls back to
High Speed or legacy mode.

Fixes: ff3206d2186d ("mmc: core: Fix eMMC initialization with 1-bit bus connection")
Signed-off-by: Mo Elbadry <elbadrym@google.com>
---
Testing: compile-tested only on mainline v7.4-rc7 (ARM64 and ARM32,
W=1 with -Werror, CONFIG_PM=y + CONFIG_UBSAN_BOUNDS=y and CONFIG_PM=n).
Runtime testing on a 1-bit-only eMMC host has not been performed yet.

Disclosure: An AI coding assistant (Gemini) assisted with drafting and
compile verification; the patch was reviewed by the author.

 drivers/mmc/core/mmc.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/mmc/core/mmc.c b/drivers/mmc/core/mmc.c
index a02b04938..3d82e1e4e 100644
--- a/drivers/mmc/core/mmc.c
+++ b/drivers/mmc/core/mmc.c
@@ -1502,6 +1502,8 @@ static int mmc_select_hs200(struct mmc_card *card)
 	 * switch to HS200 mode if bus width is set successfully.
 	 */
 	err = mmc_select_bus_width(card);
+	if (err == 0)
+		err = -EBADMSG;
 	if (err > 0) {
 		val = EXT_CSD_TIMING_HS200 |
 		      card->drive_strength << EXT_CSD_DRV_STR_SHIFT;
@@ -1566,7 +1568,8 @@ static int mmc_select_timing(struct mmc_card *card)
 		goto out;
 	}
 
-	if (card->mmc_avail_type & EXT_CSD_CARD_TYPE_HS200) {
+	if ((card->mmc_avail_type & EXT_CSD_CARD_TYPE_HS200) &&
+	    (card->host->caps & (MMC_CAP_4_BIT_DATA | MMC_CAP_8_BIT_DATA))) {
 		err = mmc_select_hs200(card);
 		if (err == -EBADMSG)
 			card->mmc_avail_type &= ~EXT_CSD_CARD_TYPE_HS200;

base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
-- 
2.98.0.rc2.307.g244b56dba8-goog
