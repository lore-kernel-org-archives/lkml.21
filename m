Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797627072;
	b=egmUuEEJAhCxuhsoHFS22hV6kYnwqgej970ajzkTsQ9SZoOnw0OltykVWI2SlJUCr1EA
	 lxPrHWKonrWnkhi38lxfmVMMry3Q4UNb83LPP6s3ET5VShDsuv0AvsOoGNXBoT5HlFsEm
	 HBsQZc/ia4bt/H2BowaJHFBBPNmoYHJK0qvDrC8oHAg45/3e43qUS9nIND0wMievNgJ49
	 Pt1/sy9SHHJgYzd0u7+BEFXSWxIsrNT2BAFxZCShJ4O3E/bMYxt/Bf1X7msqCJsHJZdDr
	 oPALhcQKtjXCzfaJ5nW/Cvph3w81/NBB7gcQA8ldhIbkLj3StAkZwZA5zWhq7oWCZlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797627072;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=tx8jMfF0VbZ0gD6hIrwj3jRIs0fx4JNGDr0u1/B/8Pg=;
	b=uWrrNC2KKzJIx3JSDOZr0Y/N7N6IHH1GRlwP6m4Pi5YaKMEg2rJwgZbPDpXSl77MoCTX
	 EYrZ02HTLj69uwSD+5qzVlnvDX78umzvNwPSLsc65i7D0xqjx2Wc/D7HSv9TtpzZEi9ZI
	 ZwByQceyTY91GOxTqc8RJIvReW6fyZYyybTefhoGLWXdBiYkB5UF7Hs5HiBtSYxxn6fl6
	 PvToCYq9lxxaTmy+UWOs4j2BTh17YCwKlCkcyF7ej9UwHfGk4+iGIsTSkFhOBSgZkSMuc
	 3lGR0oj3Hj2jTd2FNF+6cqptzzqCxujCWoNTE7KdSwsYSc2X5CJBFMbeYdDFDIIbKMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elbadrym.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=W66dNzSj;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C56FD606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 20:51:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C56FD606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elbadrym.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=W66dNzSj
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386c3309469so3087718eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:51:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797627071; x=1798231871; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tx8jMfF0VbZ0gD6hIrwj3jRIs0fx4JNGDr0u1/B/8Pg=;
        b=W66dNzSj7y80gUSZ8LQT9JAhoV6Hoi/iBgIyySF34Ti4JIUSdZ05pnZUH5QwnuCVrb
         hvBIsi1bpfo/FNPj8EIwkY83yHR3DUQYPe9jqi7Oq4R/Agu0pfYH5ZkV/fUyORP53ic6
         Tu38wP0tGXp39bDGDw0Sh5mD5/bMl2Aq43z+0YQiRy8xCAYWaJ9YdYbBnYb8jIfsjoj7
         KY5kyCgikFLbVr5jUp/Wv+F5rd9lZmo8vQxTx/6fqB0IKHvJyNS3MZAdEa0+Mj4xoylH
         rJ0hia48zaKiQkyQCwku3iLgptNQ2gjWAHoSUvRsMZeODWc0Lhf4g5rzmWwHbS9ebMrP
         L4pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797627071; x=1798231871;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tx8jMfF0VbZ0gD6hIrwj3jRIs0fx4JNGDr0u1/B/8Pg=;
        b=R4DJV51jJa3I4m5z5hZg6+IY4TgyZXDqvBkmzAxEuWB9YqignfxgCeuYprQRXUxWac
         ScfRUcmZkZHeZkBeEBfIFNiRprvlPjjesgAfelYG0o8aoYoyL+UgA5nvnk8hEQPmUpRU
         Qd6xQQSroGW5HMef0S7/tKP/b1Y9l+vhTdFH06vh715BP6xauYSurc/BTNa6uUUNgPfO
         Ldru3vHB/VToHxJ7rpEnmLmqEPd0Lq+PDMZzFEh+PQGbs2TLSan7hYRbow18TjvV5xGN
         pYmaQ43sqGqpjSvDbLniq6kWggeDNNemZ5K3lDcI9T2wfHR0msXtZN6KGxKQXZ3c+jfZ
         dMmg==
X-Forwarded-Encrypted: i=1; AL+hErFE95DpcSA/BqzB7h67sclJCTH1gvKgpg6jXz6GgBLtaq/QA0mhJDtJBd54xi4EuY/qaugn2n2efhI8PuQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2Ns/X3bX034wfLFTyRSCqKdDeLRmuoYkOJIuhU9aXxf8XTapo
	uNW0QOMStNDtRpxPJiyftjq/1sSPhllqGcOPAwL8OthX60BaT5nQDQM8C2TJfpCioAhFMtQgIDR
	Socj2ygGvEGsu0Q==
X-Received: from dycue8.prod.google.com ([2002:a05:7300:88:b0:387:4468:72c7])
 (user=elbadrym job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:3251:b0:383:600a:4577 with SMTP id 5a478bee46e88-38a72670a72mr7840303eec.23.1797627070299;
 Fri, 18 Dec 2026 12:51:10 -0800 (PST)
Date: Fri, 18 Dec 2026 20:51:09 GMT
In-Reply-To: <1797533676.series_3_mmc_hs200.00.elbadrym@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <1797533676.series_3_mmc_hs200.00.elbadrym@google.com>
Message-ID: <1797627069.series_3_mmc_hs200.v2.elbadrym@google.com>
Subject: [PATCH v2] mmc: core: Reject 1-bit bus-width fallback in mmc_select_hs200()
From: Mo Elbadry <elbadrym@google.com>
To: Ulf Hansson <ulfh@kernel.org>
Cc: Shawn Lin <shawn.lin@rock-chips.com>, Bart Van Assche <bvanassche@acm.org>, 
	Ivan Semenov <ivan@semenov.dev>, Alex Hu <alexyh@google.com>, linux-mmc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On a 4- or 8-bit-capable host with MMC_CAP2_HS200 set, if an eMMC is
wired for 1-bit mode or fails 8-bit and 4-bit bus-width selection,
mmc_select_bus_width() returns MMC_BUS_WIDTH_1 (0). Because
mmc_select_hs200() only enters the HS200 switch path when err > 0 and
only runs error recovery when err != 0, it currently returns 0 without
restoring the previous signal voltage, and mmc_select_timing() skips
clearing EXT_CSD_CARD_TYPE_HS200 and skips falling back to
mmc_select_hs().

Convert an MMC_BUS_WIDTH_1 return from mmc_select_bus_width() inside
mmc_select_hs200() to -EBADMSG so mmc_select_hs200() restores the prior
signal voltage and mmc_select_timing() clears EXT_CSD_CARD_TYPE_HS200
and falls back to High Speed or legacy mode.

An AI coding assistant (Gemini) assisted with analyzing the mainline
code, drafting the patch, and compile verification; the patch was
reviewed by the author.

Fixes: ff3206d2186d ("mmc: core: Fix eMMC initialization with 1-bit bus connection")
Cc: stable@vger.kernel.org
Signed-off-by: Mo Elbadry <elbadrym@google.com>
---
Changes in v2:
- Dropped the redundant MMC_CAP_4_BIT_DATA | MMC_CAP_8_BIT_DATA guard in
  mmc_select_timing(), as commit e98f926e5a2d ("mmc: core: Validate
  UHS/DDR/HS200 timing selection for 1-bit bus width") already clears
  MMC_CAP2_HS200 in mmc_validate_host_caps() (per Bart Van Assche and
  Sashiko AI).
- Narrowed subject and commit message to the remaining ff3206d2186d
  regression (4- or 8-bit-capable host falling back to MMC_BUS_WIDTH_1).
- Switched from "if (err == 0)" before the switch block to
  "else if (err == MMC_BUS_WIDTH_1)" after it, with a brief comment
  explaining why -EBADMSG is reused (per Bart Van Assche).
- Added Cc: stable@vger.kernel.org and moved the AI-assistance note
  above "---" per Documentation/process/generated-content.rst.
- Dropped Shawn Lin's v1 Reviewed-by due to code changes.
- v1: https://lore.kernel.org/r/1797533676.series_3_mmc_hs200.00.elbadrym@google.com

Testing: compile-tested only on mainline v7.4-rc7 (ARM64, W=1 with
-Werror). Runtime testing on a 4- or 8-bit-capable host with
MMC_CAP2_HS200 set and an eMMC wired for 1-bit mode (or failing 4/8-bit
bus-width selection) has not been performed yet.

 drivers/mmc/core/mmc.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/mmc/core/mmc.c b/drivers/mmc/core/mmc.c
index a02b04938..f7d432059 100644
--- a/drivers/mmc/core/mmc.c
+++ b/drivers/mmc/core/mmc.c
@@ -1538,6 +1538,13 @@ static int mmc_select_hs200(struct mmc_card *card)
 			mmc_set_clock(host, old_clock);
 			mmc_set_timing(host, old_timing);
 		}
+	} else if (err == MMC_BUS_WIDTH_1) {
+		/*
+		 * HS200 requires a 4- or 8-bit bus. Reuse -EBADMSG so
+		 * mmc_select_timing() clears EXT_CSD_CARD_TYPE_HS200 and
+		 * falls back to High Speed / legacy mode.
+		 */
+		err = -EBADMSG;
 	}
 err:
 	if (err) {
-- 
2.98.0.rc2.307.g244b56dba8-goog

base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
