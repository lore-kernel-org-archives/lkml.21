Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797646478;
	b=vcGDb5VDeKeJeaCjKEcEXCr1jKSu2NDlhaJ6z9+ME4CKwGLrOWAzZgoooW1Wyhq9tb56
	 IbsVsVNGVyLozo/zQ0RT7dwVdbGXj1iojyEmZM4NOCf/bSMe/BfZ9Nn2n64tz8ahts8dn
	 WrkTGA1+0m1PW9ajyaFDx3zf0m0CNtVX0ovQ2HK+zadNemZjpGZSHlkXVkfmbL1nDA2nC
	 uSEIMte+UoNBZ+f6soS2et9SDT0KMrVI9tgLXNYz2P6EtU73spxGnzsLLM4gg4Mysv+ii
	 ralQceME3dlebCXDUq7DRXLG/kLM/CBwkB+Va1P5rM/NNOEZAFYuCjlY2YV+gM9g2Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797646478;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=LGveGMaxTxNl6KvoR2OeqqJsJD4ayge84+/kifFpHSE=;
	b=Jjv5oK8L4Tey0ddFsHEUCn/ox7mVmYe/n2dPLMCSp/UTNtGH270lW0HkjpDYM89B0YSH
	 ZrsFYjHI3GuSUDom0gFKymX1eU/ZvvTLVmRrur7Ab6eeThq/5mMDscPmq4hNPtdRDdVAE
	 xL8uGPw912Nk1rpQAv5OOM8VsA7UutgUm6EN4h23FN2yNGWcx8KmlatXpauYaU0FJLkZ0
	 Vg7L4er7O+gzd4up5FVA01OaHUP9zzU0KplhedVX3aTQWFPz+LB5B2x10aTH5wn1HfCHA
	 1zELrUKt3sASBRTbhxKcBacScrpWDVpVv5+9DCoU/SewddlXPLhXATpucHPUgMJeFiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--akorn.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=URQocINB;
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F375606A32E
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 02:14:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F375606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--akorn.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=URQocINB
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b9586deea1so1150799a91.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 18:14:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797646478; x=1798251278; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LGveGMaxTxNl6KvoR2OeqqJsJD4ayge84+/kifFpHSE=;
        b=URQocINBHyEiLhCSZqKzr+9BUjMD4ekBN/M8jxbO/xMnlvKRcwgsq9l/BRWypOLdwX
         n1DTcq/SB2clHYG9r86Y1lRCxy+uMbTAOaDuz4JZbxHFRkl9GE5afBUoi9fl8v/GFnez
         kAN7ylOEb3+akCSEBo/n7JeJ8l3j2/VzwtalBlNMKKM0aq3b9SebqJrPu8HsVJB+fDPR
         NN7XoEFMnqgtYmO88E2uiixE/d0teZCMJVgeR6UA8urfRxW0kRpOGrfyJvY6sQ43LMZ/
         UmMd6S3LIhKiJHtisQmkaDPJ2Ko1h3RLW2sFgsXrNQN91+5uUVdt/qm0DfP0fc3sUSOd
         gZ7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797646478; x=1798251278;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LGveGMaxTxNl6KvoR2OeqqJsJD4ayge84+/kifFpHSE=;
        b=JoIST4cCw6oBSI2vGg15DWYo5FcVH6fx2weh5LncqmHSDHt0Rt95NSl6r6WXrkGZm7
         ZGNdaPpg9exlU56JK2eD911plnk/fXU0QGRcLnrBG1HPPxX/yTPD4Q6mwjiChTuB7PW/
         G1AbHkJKZs06RWfJDCBgiCflhL8zE/tCvmSIe1iUG4JTDsq/yfD9dUp3KOrjdfBHEdL/
         CV1UrNrK3WiM1/dMkdgEHU6q1z/A8fCvQ+aRylrVyLhqR0XmeMW57/f7B1CWvKrZGHv0
         r4+r6aH2zmvRHnGn5hyqA3CUJ7EWOyz1H8se3Idq5cpTeiYjeozsPy+ViMMfWNdNmqV7
         YB0Q==
X-Forwarded-Encrypted: i=1; AL+hErGKoZk5nxSXp/obdwP+Z8hUaY3ocaEHX0kcSWpP1p3yb4xFJlY15IVjGEaJ8yBqwBW8hXTzAdzRe/NAZ9E=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/0PRXjiAGm3Z4BCFcGAhmphU7hC1kmaV8Xq2lYFYhnkfLjypN
	aR0HEr8rXGCf2QnDRJ4fv3BcpDhP3K9DNjRIm5fJVH1PyLjHyhNEJ+Y1K3eXRy0hqmerTLXHH1E
	yDw==
X-Received: from pjzp16.prod.google.com ([2002:a17:90b:110:b0:3b3:87bf:2187])
 (user=akorn job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90a:fc46:b0:3b0:9bfa:72ac
 with SMTP id 98e67ed59e1d1-3b9b417fd6bmr266634a91.21.1797646477502; Fri, 18
 Dec 2026 18:14:37 -0800 (PST)
Date: Sat, 19 Dec 2026 02:14:30 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <cover.1797645133.git.akorn@google.com>
Subject: [PATCH v2 0/4] hwmon: (pmbus) Select page 0 before reading registers
 on probe
From: Arthur Korn <akorn@google.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: "=?UTF-8?q?Nuno=20S=C3=A1?=" <nuno.sa@analog.com>, linux-hwmon@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Arthur Korn <akorn@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

pmbus_do_probe() initializes data->currpage to -1 and calls
pmbus_init_common(), which reads PMBUS_CAPABILITY, PMBUS_STATUS_WORD
(or PMBUS_STATUS_BYTE), PMBUS_WRITE_PROTECT, and PMBUS_REVISION before
pmbus_set_page() is ever called.

Hardware testing on both Delta Q50SN12072R (bound via the generic pmbus
driver, which enters pmbus_init_common() with info->pages =3D=3D 0) and
Infineon XDPE1A2G5B shows that when a chip is left on the PMBus
broadcast page (PMBUS_PAGE =3D 0xff):
- PMBUS_CAPABILITY returns 0xff without PEC and fails with -EBADMSG
  with PEC.
- PMBUS_STATUS_WORD returns 0xffff, PMBUS_STATUS_BYTE returns 0xff,
  PMBUS_WRITE_PROTECT returns 0xff, and PEC reads of PMBUS_PAGE itself
  fail with -EBADMSG.
- Binding the generic pmbus driver on Delta Q50SN12072R fails with
  "PMBus status register not found" (-ENODEV).
- On Delta Q50SN12072R, PMBUS_WRITE_PROTECT is also paged (0x80 /
  PB_WP_ALL on page 0 vs. 0x00 on page 1), so probing from page 1
  misreads WRITE_PROTECT and exposes limit attributes as writable.

Writing PMBUS_PAGE =3D 0 without PEC succeeds on both chips and restores
valid PMBUS_CAPABILITY (0xb0 / 0xd0), STATUS_WORD, WRITE_PROTECT, and
working PEC. Selecting page 0 in pmbus_init_page() right after clearing
I2C_CLIENT_PEC and before reading PMBUS_CAPABILITY therefore solves
both the probe failure and PEC detection on the first pass, with no PEC
retry logic.

Series overview:
- Patch 1 marks max20826 pages as virtual in direct addressing mode
  (where Rail B uses a separate I2C client and PMBUS_PAGE is unused).
- Patch 2 marks fsp-3y pages as virtual so pmbus_init_page() does not
  issue raw, undelayed PMBUS_PAGE writes behind fsp3y_data->page.
- Patch 3 ignores 0xff when reading PMBUS_CAPABILITY.
- Patch 4 adds pmbus_init_page() and runs it before PMBUS_CAPABILITY.

Changes since v1 (<cover.1797575971.git.akorn@google.com>):
- Patch 1 (max20826): Picked up Reviewed-by from Nuno S=C3=A1.
- Patch 2 (fsp-3y): Dropped the four speculative write/block-read
  wrappers and -ENODATA translation per Guenter's feedback; kept only
  PMBUS_PAGE_VIRTUAL to avoid bypassing fsp-3y's 20-30 ms settling
  delay and page cache during probe. Moved Fixes: below the AI note.
- Patch 3 (pmbus/core): Split PMBUS_CAPABILITY !=3D 0xff out into its own
  patch per Guenter's review, with Fixes: tag.
- Patch 4 (pmbus/core):
  - Moved page-0 selection before PMBUS_CAPABILITY (while
    I2C_CLIENT_PEC is cleared) and dropped the v1 PEC retry logic.
  - Restricted scope to !(info->func[0] & PMBUS_PAGE_VIRTUAL) &&
    (!info->pages || info->pages > 1 ||
     (data->flags & PMBUS_FORCE_PAGE_CHANGE)), preserving generic pmbus
    auto-detection (info->pages =3D=3D 0) while leaving explicit
    single-page drivers untouched.
  - Read PMBUS_PAGE first and only write 0 when the read returns > 0
    (caching data->currpage =3D 0 with zero writes when already on 0).
  - Added real-hardware repro and verification results (Delta
    Q50SN12072R, Infineon XDPE1A2G5B, Renesas RAA228234, TI TPS546B25W).

Based on groeck/linux-staging hwmon-next (cc857992480e,
hwmon-for-v7.5-rc1).

Testing:
- Compile-tested with W=3D1 (ARCH=3Dum) under both CONFIG_PM=3Dy and
  CONFIG_PM=3Dn with CONFIG_PMBUS=3Dy, CONFIG_SENSORS_PMBUS=3Dy,
  CONFIG_SENSORS_MAX20826=3Dy, CONFIG_SENSORS_MAX20826_REGULATOR=3Dy,
  CONFIG_SENSORS_FSP_3Y=3Dy, CONFIG_REGULATOR=3Dy, and CONFIG_DEBUG_FS=3Dy.
- Runtime-tested (backported to 6.12 on arm64) on Delta Q50SN12072R
  (pmbus), Renesas RAA228234 (isl68137), TI TPS546B25W (pmbus), and
  Infineon XDPE1A2G5B.

These patches and this cover letter were drafted with assistance from
Gemini.

Arthur Korn (4):
  hwmon: (max20826) Mark pages as virtual in direct addressing mode
  hwmon: (fsp-3y) Mark pages as virtual
  hwmon: (pmbus/core) Ignore 0xff when reading PMBUS_CAPABILITY
  hwmon: (pmbus/core) Select page 0 before reading registers on probe

 drivers/hwmon/pmbus/fsp-3y.c     | 11 ++++----
 drivers/hwmon/pmbus/max20826.c   |  6 +++++
 drivers/hwmon/pmbus/pmbus_core.c | 45 +++++++++++++++++++++++++++++---
 3 files changed, 54 insertions(+), 8 deletions(-)


base-commit: cc857992480e1d4a9a945bbdcc3c63770cac488e
--=20
2.98.0.rc1.278.g4ba0cf19fe-goog

