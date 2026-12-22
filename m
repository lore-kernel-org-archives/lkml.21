Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797971586;
	b=DbeA3lL1Bexu0EWqfCIDpMCelKsBuzg5NCsWtpkDRSBwZCBdLJ/2eQ/MlGDg64AWPhc1
	 PyIU1sTFLGoF+GRvkZ+YsB1eKcoCRCVFnRkfxC63a0O4DvNlR2LeCuFMcf7MmQIxEE3S3
	 aUJrje0dbIMQkmq1NRI2YcuIysvwO6wDX9L1sfnYvhjZG0VHFCY3gM2Bd5cAhJgypO8hu
	 mX2ZKM+rqx9B1rzyFVQz/qTITbsB6smf436baU8qbZWLfLhFSWo3eMAksL4A4KV1ilMNr
	 lFjmi2v3K1RQPY0am2TUK4KudDlnxiBkayQbmZJUhK6e8tNjZcml4snZ328jTVhPaXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797971586;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Be80XnqCELdyWKkXHsclgLWBYrsDPbXQ11jSTFWOtx4=;
	b=ScOoH2sgLXfpk/5Ecz1ExPZI+7NISGH77wSOXcVluAeDnp8k5D6sOuSptl30zvLr1O/l
	 W99/4GVyKLAOeOZXxppfK5vWIm2+7NaUy1uigVsPI2EApk4D2nZP7qUZ80A8qHvNPE8et
	 JDeLEIR/jc376OKMgJpRr7cVU84Q8BeFR/trZ4jpdWWUGO29pIU/jyKBdrdpNoKXgH8sd
	 H48WDJIv0Tw8uwx0VSAWEgfRJQbb1K4ooxqlPAQmZ0VrhRMTHGCtjzVZZOEmzeHnD4wbt
	 TOiCGQnn30OE3aj2isI/tKuyBqFozRSKZDM8OtOC+3mcxw6YPGsloB4fmx/MI/keF9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DVFaBXo3;
	arc=none smtp.remote-ip=209.85.167.180
Received: from mail-oi1-f180.google.com (mail-oi1-f180.google.com [209.85.167.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A70B606A334
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 20:33:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A70B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DVFaBXo3
Received: by mail-oi1-f180.google.com with SMTP id 5614622812f47-5848dfa446cso610182b6e.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:33:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797971584; x=1798576384; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Be80XnqCELdyWKkXHsclgLWBYrsDPbXQ11jSTFWOtx4=;
        b=DVFaBXo3Bt1UQopADjMbP/THDqUdmyYOQ/hBR13KgfRnxXB+m41CZlZ+tnnEdum+aQ
         orpLOMEJMRo2MPgNhVbXmj52u0skZVkLxBE9ckTwXx4KuCJzxfP2kuFQyUCREG6nVsnP
         ITfA6nRNNDqeEzLnJ3Ca67mP6foTwvAmODy+4Wd4ILGOtcFOww2Wl8NkyJUuL3qio1b6
         rrywpczc+51B0ZMOqOLpNrAVw1q8w+RdzquXCWGQWjGV4XPeSh8nmrccKUDjiDVlCF9U
         pcUMJTt+ewLlsWxrmYli/rvbpbvT7kadK1PcxP+/HLU5pGJJBFcmiBRLBaVwhhP4FalG
         rIRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797971584; x=1798576384;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Be80XnqCELdyWKkXHsclgLWBYrsDPbXQ11jSTFWOtx4=;
        b=b6fi2VXgw2EiwirJlIDgWu7U16fAmaT5hNr9g8DxB9tH+wYWpu3s5sIx936W05yvi+
         j4UZkE4x+Ur1xZONdsS6TFae1RTU/68Ng3FuaKHVNTRizxQTDR20Btn5LFdZ/LGQEJ/O
         qhOQL0EROBWVcwJgBbNjdNC12SKBtsBckkd/gVtczXdd5Dlk1ZjQBRFClfR/+NIX7gby
         6dUxl3ULgO6gFMqBkceyvr6G4HEr6boe2fgJcnyKKzFKwa251MqzdGG14BmjOxpuWcPX
         kWywrsE/J8pMIpNdkJenDj4JEDmMbIThWgC/0CU9GioEyXzOZSPJoOQuXQoRKiKYc+FS
         sVjw==
X-Forwarded-Encrypted: i=1; AL+hErHuXCzpUc2EV7LqCTuxkONMY+DXVG+0oaUlG0U3x531H0abF0tcuDiQQQfHI16y1FY5MmSGQxRDoU/xwKU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgZ/sozbGDD55kSS8b/K0MqNIuusjCFtS4YMjXoCbdBQD6RnB3
	+zTm9Z6V6NpWmaQX3NN+sVGmK+D7dFVJ2I/ICBxzO5jHGCpL0m1TzxWzf5mKpy0Q
X-Gm-Gg: AZFdTZfi3wbso8udZKC+ScX4PLEdRD4ytcbt4mnyGEUGyQIWSbDi4ulyGIOPfJa6I7M
	/d886ng6yHhvsLZUhhF4u43INxytiA1MchSWHaW86BnOhQ1NdP9k2PvG3PDXuKYlGLPfFQwZ3YS
	UzN+HuEfRtc79g1y8zNzkA0JO1f2nL/HbIMqf5XF7S+yZu0wYczUgqcDlGAcnQ64lZIsFRFa6j+
	qqfLvgRHquUOcqxpqNK3NybCaFB9Bppgcl3l09mneumaSQzMLltwCkoTibNXmTN4i5OUbrB2HvQ
	CekNfWaXbSOra2JBVa2B9NjBepdofxYAxezoBKeH+NGYVwmLmUj5b8r41mIf3adCLoBSXSQJywA
	8xd9NDM9DN8owFiUu0/F6TRgtia+K0fZv/9iMRZQDo6MawqTVvZx/eQzBAvcxRN6YUZBJCzSHLz
	qNHS4oVEAkY+Z/n/FQlXWOFZ5y4PlAbY6DKrJ53ArczKz9uTlTL0/w74RkZzIgAm8EwSQJNn57Y
	56cYY23LiXfaTot1Chy2JoD2AUWe+W7tp0qEfwDhvjMhngSrm2fzIlrxSUXKbaekhuAFvN5H3h8
	NO1IeCX75uPgmlAm/0slYEXByKHkJjzeA8bAx+z80dS0Qs1N+/xGa7l0uBcMtfGocTWlnJ8SXCH
	feI+lMCl8sMMpfTdWd7uBoB/UQBuuEmhe8bx/OXI=
X-Received: by 2002:a05:6808:6415:b0:580:4df0:4650 with SMTP id 5614622812f47-5899c7bb2d9mr2834572b6e.17.1797971584488;
        Tue, 22 Dec 2026 12:33:04 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669e8674sm7621590b6e.13.2026.12.22.12.33.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:33:04 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Peter Huewe <peterhuewe@gmx.de>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Jasob Gunthorpe <jason.gunthorpe@obsidianresearch.com>,
	Stefan Berger <stefanb@linux.vnet.ibm.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] tpm: tpm_i2c_infineon: Fix locality leak on registration failure
Date: Tue, 22 Dec 2026 20:32:52 +0000
Message-ID: <20261222203253.2452010-1-bailuyao1997@gmail.com>
X-Mailer: git-send-email 2.43.0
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

tpm_tis_i2c_init() requests locality 0. The error paths after that
release it at the out_release label. The last step, however, returns
the result of tpm_chip_register() directly. If the registration fails,
for example because the first command times out, locality 0 stays
active until the device is probed again.

Go to out_release when tpm_chip_register() fails, like the other error
paths.

Fixes: afb5abc262e9 ("tpm: two-phase chip management functions")
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 drivers/char/tpm/tpm_i2c_infineon.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

Changes in v2:
- Rewrote the commit message; no code change. Thanks to Jarkko for the
  feedback.

v1: https://lore.kernel.org/r/20261221235609.1020626-1-bailuyao1997@gmail.com

I found the missing release with static analysis, and an AI coding
assistant drafted the code change. I don't have this TPM. I tested in
QEMU with a test module (also written with AI help) that emulates the
chip on a fake I2C adapter and makes tpm_chip_register() time out.
Without the patch locality 0 stays active after the failed probe. With
the patch it is released.

diff --git a/drivers/char/tpm/tpm_i2c_infineon.c b/drivers/char/tpm/tpm_i2c_infineon.c
index fffa235068df..55b9e52059d5 100644
--- a/drivers/char/tpm/tpm_i2c_infineon.c
+++ b/drivers/char/tpm/tpm_i2c_infineon.c
@@ -655,7 +655,11 @@ static int tpm_tis_i2c_init(struct device *dev)
 
 	tpm_dev.chip = chip;
 
-	return tpm_chip_register(chip);
+	rc = tpm_chip_register(chip);
+	if (rc)
+		goto out_release;
+
+	return 0;
 out_release:
 	release_locality(chip, tpm_dev.locality, 1);
 	tpm_dev.client = NULL;

base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
-- 
2.43.0

