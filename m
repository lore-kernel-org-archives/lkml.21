Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797151965;
	b=R/Iw5ExDnQ4HGI9JTGWz3rZGUkrECC+JWOTYsue830zN0HGTx6zW/lwI+HF3s7JQvI5I
	 iVvzhLwuhGjSGetJoXKaMeBjW1tCDg7diXT1TzYbwSr99w3LAAg2aIb9jTFdvcwhF29Gl
	 uPMpipJyf+FEsYsgriiF89gH9HhFtjsqqeX41ksOhSXbiiVXGgIj6i7bwUCOOwREzckLj
	 AhaLHYy8yPj5qPBU3uW1W5YQmVu/h6WO4xTXBLBw6i9WmJl/QECgNfOCeSXMoNyfbmReR
	 UZQ5ie+ZaOtQyFivPcmU2+35UG7TZGffRrNk/mDFI/UIdsFq+Rw2uCgj/MtgbEmb9jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797151965;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=DPZnmPAo4gDBTEK2s9AlVxYOCDVCaF+Fz8zVsa1jMIw=;
	b=1DloKMaT/9m/+ocR1bzStq109bE49KCxGQ3OheoFrXOdoOrw0Aga3XOckncR/Iv/s3yQ
	 Cl6z9pxmbEP4l98kYZ5v8qaeFl8OpqPPRQzM8bq6/fTnDBh2xbhNi5s6clxxg0fGnhfVC
	 v5GXuqe3FNDPfBCOpOjN1h/qjHP4fEzHbjxTu68psP9ZIHySWmZFtB1KLbvnbo0vYXg72
	 EmdJxM5oLHZUVX6Z5zOa5ITMXxo0SVnPB2AcIqL9xDgXJlce5dQAP//QNc81v1wR0mOKQ
	 WzzinUvGmdezMZYyq7Z58UnoZSSfnZ4KP1JHJfUVLc4534IeThyVNrgg919jCwaEdLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kIljItmC;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F5F2606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 08:52:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F5F2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kIljItmC
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce1b586179dso192027a12.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 00:52:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797151965; x=1797756765; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DPZnmPAo4gDBTEK2s9AlVxYOCDVCaF+Fz8zVsa1jMIw=;
        b=kIljItmCJoKKLXR17aYn4ragU+5YoPn274skPbuiMSDHhfqFJQQBHRMwVQ87/EV43b
         50DHyg88MkzDklWmGJTR3RyoQmKuqFiuxEy4tXG/8hYA8C4z0MSrU30w+BgZSWHALx1O
         MkFyaeaWHWmwDKaZqyCRE1aOFy9P0nOlGBOQp7IchlkSSemy2gmcvnipqCRYb6UkmaGX
         pqUVbZbpdtTWrMw9zIWjELtUp8zrpnhaMDnELMp70sxeA5vkG9S/6k3+koyW18m61Tny
         XQnO4mvRrXo5EL+Utfr7UbY5Cmz/bzuaapNKijaV3tmjLl+vth+haGpY6C3KUilrrqxY
         ET2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797151965; x=1797756765;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DPZnmPAo4gDBTEK2s9AlVxYOCDVCaF+Fz8zVsa1jMIw=;
        b=sczKB3XwC+EQOoOSXyhqs84JocLYbydhRDEKOXwNIMDYJ/y6/0pAWjgosvDiamHkQ2
         7aneEk6mMLfMS7LJaRyLmygQVdME6m+ZzLiPR9QZ87A2dtFh4JKAakE2kM1gYhk02dnm
         i1/XY+il1BOUMOL64Ix/5S/yVi784O15LzMiPZY5x1xtTdM+LHPRnPji0AR0Z2KoIp0G
         1Lwily7+HJ8LLGCnzWpOLRkY8NrrRQUpIsDLsIaXsCL0vHFIjMp9coBb6kXSt374DHgy
         lAsvyJ53DGkN4TsIhpwc54XEyH9bUeK8QF4vkQ1bisbyLRMYuE/OF7yi9/TdCjxTt1n9
         7kmQ==
X-Forwarded-Encrypted: i=1; AL+hErFeLSLmYEbJxxznhKbW9uU35mPfHZBtQ8WzRxDLVc++rwTNl0jZsb12MyFL15TR9mEXMK6vyMk9tiwLUK4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFBZzYR57Y1ziN6w0Tr7Irti+ZcfAWJkaLljsN6RvovDvXmKLHy
	cx7LymFOaEawfiMsW2Lvb0UPui1nowWhOVqb7H7WR4HbI6FM+TTaF+NW
X-Gm-Gg: AZFdTZeZbHZ/LIaQ6/MFKBrjJlu8O3Sl5q0n/FMzsE6aEpbmFQ9We3FQJRSencJ1gVq
	zhMcgaPh9mhuutgNxGhuQkiuFRT52Br3Bn7O9uqwaW4ZqMo/NUALVlTFo/+cQXaTXygL//J/9q5
	fHqU54ElKBxFV/sfnLewaNFAq83Ixt0MeoCm0N72gWh5SnQUom738qKBqaDvrBX4bhrzCgRp6+H
	DVKA8/P/03aKaMUONmkJA1icGnTVmdIRvA6SZR5IrmJ3IK8ajWVVmkFNOaykFn2bmc9tcVt6dkH
	SjKEF31IzQRb4QpARr7R3NOozPOZ2LqJnZDqvMYYMIyH7OepLD0ySLOd8Widngci8z6tzRLHuy4
	oVV9kjJ9xd0HbXHulTNvb+zaM1pB2JdVZxckMZ+U+UEHMZRX3cz7S4KO14b+OjMrzclPSzoVNGb
	bZ0YeV8ZGMNYmb/OlKaiyiclLIhDBSoBMtv1xbWMpphXdOetxFgP2h7mmhWZDt6yDMTep4MGchd
	xwsjWHYdaq798nJZTjBlE6H8A4M34XSMIPjEMorbyhzGRx5hmlUMMKP0go3MhiJHJHS7lBdkEv3
	OXY6g1VZvU971HVPlCe9eFJjSmtrJ+dvnFpshOBLsRFrQHoznLID2rDqtA==
X-Received: by 2002:a17:90b:1fc5:b0:3a4:b509:88bd with SMTP id 98e67ed59e1d1-3b8dd5e4486mr2190284a91.2.1797151964630;
        Sun, 13 Dec 2026 00:52:44 -0800 (PST)
Received: from [58.206.202.11] ([104.28.215.69])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b90bc98bsm7591548a91.0.2026.12.13.00.52.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 00:52:44 -0800 (PST)
From: Haoran Wang <haoranwangsec@gmail.com>
To: Lee Jones <lee@kernel.org>
Cc: mfd@lists.linux.dev, linux-kernel@vger.kernel.org, haoranwangsec@gmail.com
Subject: [PATCH v4] mfd: stmpe: Disable regulators on probe failure
Date: Sun, 13 Dec 2026 16:52:41 +0800
Message-ID: <179715196167.11240.9292514264951889089@mail.zgclab.edu.cn>
In-Reply-To: <179619572843.13140.11186460469603468044@mail.zgclab.edu.cn>
References: <179619572843.13140.11186460469603468044@mail.zgclab.edu.cn>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

From: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>
Date: Sun, 13 Dec 2026 10:00:00 +0800
Subject: [PATCH v4] mfd: stmpe: Disable regulators on probe failure

The VCC and VIO supplies are enabled in stmpe_probe() but were never
disabled if probing failed later, leaking the enabled regulators.

Register a devm action to disable each supply as soon as it has been
successfully enabled, and drop the manual regulator_disable() calls
from stmpe_remove() so the supplies are disabled exactly once via
devres.

Fixes: 9c9e321455fb ("mfd: stmpe: add optional regulators")
Signed-off-by: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>
---
Changes in v4:
- Rebase onto linux-next. The patch previously conflicted with
  c561dbffefb5 ("mfd: stmpe: Fix potential use-after-free during
  removal"), which moved mfd_remove_devices() to the top of
  stmpe_remove().

Changes in v3:
- Register a devm action per regulator as soon as it is enabled, using a
  stmpe_disable_regulator() callback, instead of tracking the enabled
  state in vcc_enabled/vio_enabled flags (suggested by Lee Jones).

Changes in v2:
- Track whether each supply was enabled in dedicated flags rather than
  consulting regulator_is_enabled(), which reports hardware state.
- Drop the manual regulator_disable() calls from stmpe_remove() so the
  supplies are disabled exactly once.
---
 drivers/mfd/stmpe.c | 28 +++++++++++++++++++++-------
 1 file changed, 21 insertions(+), 7 deletions(-)

diff --git a/drivers/mfd/stmpe.c b/drivers/mfd/stmpe.c
index 879124d..608372e 100644
--- a/drivers/mfd/stmpe.c
+++ b/drivers/mfd/stmpe.c
@@ -1362,6 +1362,11 @@ static void stmpe_of_probe(struct stmpe_platform_data *pdata,
 	}
 }
 
+static void stmpe_disable_regulator(void *regulator)
+{
+	regulator_disable(regulator);
+}
+
 /* Called from client specific probe routines */
 int stmpe_probe(struct stmpe_client_info *ci, enum stmpe_partnum partnum)
 {
@@ -1408,14 +1413,28 @@ int stmpe_probe(struct stmpe_client_info *ci, enum stmpe_partnum partnum)
 	stmpe->vcc = devm_regulator_get_optional(ci->dev, "vcc");
 	if (!IS_ERR(stmpe->vcc)) {
 		ret = regulator_enable(stmpe->vcc);
-		if (ret)
+		if (ret) {
 			dev_warn(ci->dev, "failed to enable VCC supply\n");
+		} else {
+			ret = devm_add_action_or_reset(ci->dev,
+						       stmpe_disable_regulator,
+						       stmpe->vcc);
+			if (ret)
+				return ret;
+		}
 	}
 	stmpe->vio = devm_regulator_get_optional(ci->dev, "vio");
 	if (!IS_ERR(stmpe->vio)) {
 		ret = regulator_enable(stmpe->vio);
-		if (ret)
+		if (ret) {
 			dev_warn(ci->dev, "failed to enable VIO supply\n");
+		} else {
+			ret = devm_add_action_or_reset(ci->dev,
+						       stmpe_disable_regulator,
+						       stmpe->vio);
+			if (ret)
+				return ret;
+		}
 	}
 	dev_set_drvdata(stmpe->dev, stmpe);
 
@@ -1491,11 +1510,6 @@ void stmpe_remove(struct stmpe *stmpe)
 	if (stmpe->domain)
 		irq_domain_remove(stmpe->domain);
 
-	if (!IS_ERR(stmpe->vio) && regulator_is_enabled(stmpe->vio))
-		regulator_disable(stmpe->vio);
-	if (!IS_ERR(stmpe->vcc) && regulator_is_enabled(stmpe->vcc))
-		regulator_disable(stmpe->vcc);
-
 	__stmpe_disable(stmpe, STMPE_BLOCK_ADC);
 }
 EXPORT_SYMBOL_GPL(stmpe_remove);
-- 
2.55.0.windows.4

