Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798699997;
	b=TtisMBRFRkB4bKGXiBmSQ7BozkvVQYMpcQtKgg+Qxa27USIYdGfTS5u5GsXy78eAXSu3
	 PnyrupplKy4eEz+ax5scWLl2cA3eBevwOzEfsaCD12yJEC4c45ZRRx3dpawXQBDUC89F+
	 aHo3mSmeptpJIpEfpCKIVPPfH06HwuD3Cz9dTB80qCVoMiRUK+1mlvbIkrXW1mYwOTdHk
	 saOpZDt2plE5QfFYNriTehGsYUoa001pLlYgrDLXwJJhUb9TxzWfEgmqRKCRsh+3N+WbW
	 xeaTX8scpLpouuwWm4RkMKyS/PUGDUECld8+2RjVQyBbh+OFORA7XVwxvhFT2bNDQNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798699997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Havqx/Sf6QaSiVUFgzlgvbUvstDZ+259BzlB89RV0ag=;
	b=SydGuQqeZeXgcetphxA9n2GT9G/IaNXhjrWLKOU8iYH7qvu/GIQbC59ws4peh8iaMqVY
	 QMTB7gFuYRGh16ioGfyYKjk0wET/yWCIhLekVf9yoRJQij+H2xZilKYDLu+LcTXjPBGpq
	 IOJEA2i8ToVoOqzgpuVHhx2MUcDWG9wEmGOpPegYrK78hveyloA8g/zxKzNQzi1DIMID8
	 rmA4OhpGybWnvkPoQJoUw8CJniIZhXpC8OtaeaJkvhGW9F7BPowfiE0dvpsSe96Xbem3E
	 AqnjcAKnvg/Y0n+koqLKvSNSEfYHLR/et7ZVq7Vn6EWcCx3gj8Fy8eG98+kP9So/zXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M93ti9MM;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B386606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 06:53:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B386606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M93ti9MM
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3bbf844da7dso2919131a91.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 22:53:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798699996; x=1799304796; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Havqx/Sf6QaSiVUFgzlgvbUvstDZ+259BzlB89RV0ag=;
        b=M93ti9MMxvpx7QhdWKHti1oXXDaVAB1vTsCHXZggUaB6ZzqJUUazvFN4V5rA8HRGCB
         XqIXaNZYJsRU6F8G/ZIOaP/L1wmrg3UfNDvXQRibMjyowcNSeW0PzYxoavJvhY7h/+p0
         IfUucXMQJVaz0aGE6Wh6M7MjilS8RmVKmeoNSFc9hu2vPUHgT1oa04iu9SZyM4VbF5qG
         uozomGsc9a0FnN/3dAEqomHsiiT6aLP7u72O6bf9eRHguSLk5wek5sfw0W1pO7HTbV1t
         v+tByA+5WtIO/vglb4VWerjuEAietFpps+bRZ5p5lGV1W5WBRdLNw5lF0i0+cuKMjllI
         xE/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798699996; x=1799304796;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Havqx/Sf6QaSiVUFgzlgvbUvstDZ+259BzlB89RV0ag=;
        b=e2ITF91p9ScHY4W+O+0xlL1Pic/wxk+wgZGW2D+C1BL254PfRJm1iKhFr59FrVmz5a
         LRBRsLcn0wUrl9y5BqoHNk37ekrvnOROh/Li50EqfCvsqoO4AlyOb4MkSDNDBWfPbREW
         y1/CuKzdakgUddvicDbjOBv2VuqjXkRuflDIVsl84c+IyTAXEpHbueuMayyin/xI6WZg
         qZxYMxCEqzXPCbK1mzjpVDCNJWUVU305eIHfhtce+X919WEFKA1gPIEV1R1loxoymrbo
         D7/VM54HHQ/7pfT1r12tclcJUzrRiuATLYrAnDKWVXGXmjl16v3C3aFtkZbAm/IA0SjZ
         A/6Q==
X-Forwarded-Encrypted: i=1; AL+hErHDJbKcVbjTMVv0Xyg9j/fuiwQBDgXxb4DMLhsMQSLJntenMUO/E1nL2yMNDPJBLUZ3vBoIzBnQmkYX0Sk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMXfHbZ28pUHS3cPa+M1qb9+RHAamvjoSqevc9nAO2Vn6Pytlq
	/ocI+DL+SKtAItym5AMlD9MrH7a3ke6jm42BAwQdgr5YwKsB2JEnMLlHCvAz70k=
X-Gm-Gg: AZFdTZcpQPpUb32/NAQFzy4gfjq4ufv5x/VHe36CR4lgu4Sns7SAsldwqKi9W487zwO
	2U7F197rw7wUIOrxaoTS9HQPOK/IqsxpnfeW3GGm1TR04KipIm7gGzFbm0mOlHmCuFD4itFHI7d
	MbKbMBd0f2mPBR7jn6xpHC5o90fikZzVa4P9JBA2lujht0R7oa2tNMVhBdopLBB31R7cTqxrX++
	ZFkwSU8Lz2wPKsLDelTUbQDWKsQ5W0WCjo4ZSXRxmcabEEm/z5P7TPVcFcy6NxhV/4xdETNqsN9
	CHSgnFyfg+MV9qnAAiO37TpOmzXd5DBoRjUQLdfqRSwSD77Npjsa7+7TKDdbNVG4o5LgyqehdcL
	oUaMjv+fdC+AOTzRp2uKYyyCM6hUNsnFYvTGw83ItyImQf2wuiawTyXV64hL2wbJNf3WsBRFnAO
	M/b5RSiYR54CyNipfxjkkEG5qMed5D1caEMFyPMLXNhzwQUBcS4yGIDezrCthaAVheeOlh0RCAt
	1bgPnN+O1jQTW6ZMbjVnn1etf+Y0xwUCweFFj8coTe1PuYavpLpI+yAhhbBEk9whrHNvWq7Z5Eh
	CDChD+oCz0wlD8LxfyVKhnFUwxJdqfUZxn1b6RBLwxchtNi2tD99OK4p8LQqdkFg
X-Received: by 2002:a17:90b:4c48:b0:3bb:a838:3e42 with SMTP id 98e67ed59e1d1-3bbbb450b55mr21184818a91.16.1798699995746;
        Wed, 30 Dec 2026 22:53:15 -0800 (PST)
Received: from CONGTHANH ([2405:4802:1bb5:ee70:95b2:4c86:5ea2:ca15])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb71eab5csm6284084a91.0.2026.12.30.22.53.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 22:53:15 -0800 (PST)
From: Nguyen Cong Thanh <congthanh.ml.2509@gmail.com>
To: robh@kernel.org,
	tomeu@tomeuvizoso.net
Cc: ogabbay@kernel.org,
	Frank.Li@nxp.com,
	tzimmermann@suse.de,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] accel: ethosu: Read the NPU ID before configuring AXI
Date: Thu, 31 Dec 2026 13:52:58 +0700
Message-ID: <20261231065259.266496-1-congthanh.ml.2509@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.2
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

ethosu_reset() uses the NPU ID to tell a U65 from a U85. On probe,
ethosu_init() can read the ID only after ethosu_device_resume() has
enabled the clocks, and that call already runs ethosu_reset(). A U65 is
then set up as a U85: AXILIMIT0 and AXILIMIT2 get the values meant for
MEM_ATTR0 and MEM_ATTR2.

They stay wrong until the next reset, normally the first runtime resume.
On i.MX93, inferences that read their weights from SRAM hung at the first
convolution when submitted before that:

  NPU sched timed out: NPU running, cmdstream offset 0x14c: 0x2

By default, jobs can hit this before the first runtime suspend. The
driver sets a 50 ms autosuspend delay. With power/control set to "on"
before probe, the settings stay wrong until something else resets the
NPU.

Set npu_info.id and npu_info.config in ethosu_reset(), before the ID is
used there, instead of in ethosu_init(). ethosu_reset() also runs on
every resume, so read the two registers only if npu_info is not filled in
yet.

Fixes: 5a5e9c0228e6 ("accel: Add Arm Ethos-U NPU driver")
Cc: stable@vger.kernel.org
Signed-off-by: Nguyen Cong Thanh <congthanh.ml.2509@gmail.com>
---
Changes in v2:
- Read ID and CONFIG into npu_info together, in ethosu_reset() (Rob)
- Drop ethosu_id_is_u65() and leave the ethosu_is_u65() check as it was
  (Rob)
- Link to v1: https://lore.kernel.org/all/20261227100404.9310-1-congthanh.ml.2509@gmail.com/

Tested on i.MX93 (Ethos-U65-256, MYIR MYD-LMX9X) with the driver of
mainline 204d9a62039b. First inference after loading the module, output
compared byte for byte, number of correct runs:

                                    without the patch   with it
  NPU not suspended since probe     0 of 15             15 of 15
  NPU suspended once                10 of 10            10 of 10

Of the 15, 10 had power/control "on" before probe and 5 the default
settings. Every failure is the timeout above. The driver of linux-fslc
7.3.9 gives the same four numbers.

In 10 more runs of four jobs each, with the unpatched driver loaded once
per run, the first job timed out and the next three were correct (30 of
30).

After a small copy as the first job, AXILIMIT0 and AXILIMIT2 held the U65
values in 3000 of 3000 module reloads with the patch and 0 of 30 without
it. On a kernel with KASAN, UBSAN and lockdep, 1000 reloads and 108
inference jobs with the patch gave no report. Not tested on U85 hardware,
where the branch taken does not change.

Tools: Used Claude (Anthropic) to spot this ordering bug during code
review and assist with drafting the patch, test scripts and text. I
reproduced the hang on my i.MX93 board, verified the register behavior
and edge cases, reviewed every line, and take full responsibility for
the patch.

 drivers/accel/ethosu/ethosu_drv.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/accel/ethosu/ethosu_drv.c b/drivers/accel/ethosu/ethosu_drv.c
index 4a24bbd2bb61..6ae941ebb956 100644
--- a/drivers/accel/ethosu/ethosu_drv.c
+++ b/drivers/accel/ethosu/ethosu_drv.c
@@ -233,6 +233,15 @@ static int ethosu_reset(struct ethosu_device *ethosudev)
 			 readl_relaxed(ethosudev->regs + NPU_REG_PROT));
 	}
 
+	/*
+	 * AXI setup needs the ID on the first reset. Avoid rewriting
+	 * npu_info on resume as DEV_QUERY reads it without locking.
+	 */
+	if (!ethosudev->npu_info.id) {
+		ethosudev->npu_info.id = readl_relaxed(ethosudev->regs + NPU_REG_ID);
+		ethosudev->npu_info.config = readl_relaxed(ethosudev->regs + NPU_REG_CONFIG);
+	}
+
 	/*
 	 * Assign region 2 (SRAM) to AXI M0 (AXILIMIT0),
 	 * everything else to AXI M1 (AXILIMIT2)
@@ -315,8 +324,8 @@ static int ethosu_init(struct ethosu_device *ethosudev)
 		return ret;
 	pm_runtime_get_noresume(ethosudev->base.dev);
 
-	ethosudev->npu_info.id = id = readl_relaxed(ethosudev->regs + NPU_REG_ID);
-	ethosudev->npu_info.config = config = readl_relaxed(ethosudev->regs + NPU_REG_CONFIG);
+	id = ethosudev->npu_info.id;
+	config = ethosudev->npu_info.config;
 
 	ethosu_sram_init(ethosudev);
 
