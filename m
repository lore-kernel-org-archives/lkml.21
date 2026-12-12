Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065498;
	b=DzFQsNF60ngAx2k+2GCC2dhA5SJ7sowmEde2saobPvVlOefr3KkOqml2nu/q9uqlJ+RJ
	 +9jBYgAxY7nQjuxxRNH8z4lKMsP1QEkm8JhwZdIm8U6wB8FyIwz0Rz6uVi5cw8bShadPx
	 lbCtcmBs22MFfKxexTEH1mJqnfi3SxaGXNn8Je3C81Wc3NXHFqHBQO+YHhCj6DxZe0CC6
	 ZORCDcpMlmPXoS/aGnMW5I346EWRhqldh9KxlrAEKw7qZazz08Zc1Mo/NuFkfly2vzstH
	 7IjdQb//58csyeupKYQxTRXYf/IY+KjHfBL6soAh9Fm++zHq0vDccB0FR2WbEUidFUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7fZLEfQSeibqDYPs0Wr2qXCG5FzOdtrYQMYdFGxG2uU=;
	b=Sux3s49B7+WhB/3U1dInaFaDRnqez9pPJ22tbIN1p/JR4ywEFPhDup3t6ISpE1+9XcWV
	 avnNXDxD8/VdA3SAxnnXw3metY0wF7A1KPIWgnBP1Ls/OQt7rLnY7jsS6LDjyeDqEm14B
	 G0N3YXwswDf3L1HPVw1zwYrr4o0lEH6Zs0TZkQQ+5Nlp9yxX1FGvMpmrmhkECVK7l8SYk
	 P9FUurqxrRdPa35Kftq682pg0Ch3VBG7YHm3+cjgNOKxxAideBBHzLdiSDKrWRy8/fGpl
	 vf1pFNWkdjpHkyPCTgHj9lj7qWP6F2pvhSobIqR89Fy2c5pd8l9o9FLAdGZxS3HJzlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="CUbl/NXC";
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EFA7606A32D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 08:51:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EFA7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CUbl/NXC
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce1a6b24b52so146901a12.3
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 00:51:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797065498; x=1797670298; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7fZLEfQSeibqDYPs0Wr2qXCG5FzOdtrYQMYdFGxG2uU=;
        b=CUbl/NXCFoFPGy55fweqGwgnGNqzZ7Piux6rvxzQOp+GTieVRj65HTMHwXttqmReQZ
         m7MUCr9Fn9rtoLqRB1rrpbCI6Dd1ECe7sm2LFuEQs/tpt/azCxJ5x/xY8Q7Wk0mT03/N
         dxdCPTT2xTAXT8ohzMmpAJ3LAp/JlkmW9Ga+0o+PYcWnWkwLnPNSa2MsuNqY+a+YbYwb
         A/mpYR9f+RvxAkRKkNOP95qRN2AZU8XZC3hqtXcqStAPq2nCRsF6P28x+py67h43v6q9
         ZGLcXYQuNmcdOAfnf3mzZmTP73/87RdSPPt0QRzha2v9rkIKrXfGPftR9MTONveE5u0a
         Tywg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797065498; x=1797670298;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7fZLEfQSeibqDYPs0Wr2qXCG5FzOdtrYQMYdFGxG2uU=;
        b=YsUcSUK0o8PoO6G4/QoZ1j3Jcci5j0tr3cp36gU8df7ovsHYBOTB04+O4hRIsOy2Z1
         aIkvFmqc6HqqskyeFUMTy+SUz5vIOnMdQuMBHgowolrTytrK4cYOWtp6FmavNMwAWBg4
         XUe9nrxzp9MXN5XMUwqnmz5SM+vj4diMmNlWQ6hASvBW4D4zVweFJMHplPobJUim5mjI
         GKKbcJ1g7ZQQU/lpA2YiysctxuLISmgJ6fVfQIZGICP4cTIVY4+oKlqGfm3+guU6RnJL
         vnwzK/KCpNbqi39xBgpny4V8/VWsy3ryHyYMkIhM26tUFQacr2iJghvcwYcSKAl6elpc
         fo7A==
X-Forwarded-Encrypted: i=1; AL+hErFwJYci1+MGqi7w6asYi0VqfDeObnDGU6xar3e6Rr3uxo9bloWGJO1fE1SbBLikMyWRtoaDMGoYIpZMwv8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEuCqbzUmpauxwtaMyYPoVVq5FMMBHPmlqTiAhOYFEdHRTVvs8w
	5Q4JE25lXfV2jo78JnNAwBqgiKWgpO/UR4DLjPZR2ekz/q/QA/XNEcVv
X-Gm-Gg: AZFdTZeV5wGKoKehISDOdAGEFCait5uwNk16AmsEvgclMG3/ztx/a3Ingf8YYgA5Obg
	zwub9HXBrBFMyh3cTj1n771owdyvwlj2Z3P2F3lNT32C+a+gyw4nj0yXYxFTo/qFhr5Jl/Y5qXw
	ThXXpLtJnmZf7LhndimqyXDhs/aIesJYE/c14Z+bBcHn7eKYsC/eGfEtgjGJxDW3kYKjg5THtMo
	GVObViYSTGdMOVKlo0k/z5f+O9ygGg/j09OFpk0G7FXnfPxpDYhmfYGL70SwlDcKfHUpmWFrR6J
	NgC6JpL/e3+TRfEm1HdxZtsetaqF2MeAm7zNxpFBbYNQ09OQualu5NPAiuSKiY3+irT3CIw1VsN
	NQjywE22VCtkKMav8HZNi7bcmFIyyQ6C/e44I3Ot4eLwqF3mMqgPkPScWu9M/D/sShr3FAG4vU3
	BZS3l1YJrmna1Z2O3OMJnULM+J8KA7+MHfpOVBpmduW4CDnshrzLoXZOkRRnQl7WSjbkJX26ahQ
	kFpgS5Pkk8lz1Rub18CSq8NnOO6xpNoTmWg8umbfWvLREmQ7dfGtG2K4BFrfZPGa2z/D+uPFacm
	692tIt/rOfpTKqDjel7TWgQyKz3kVHHVdkbGouhf
X-Received: by 2002:a17:90b:5348:b0:3b3:b595:2473 with SMTP id 98e67ed59e1d1-3b8e066ea99mr919700a91.24.1797065497675;
        Sat, 12 Dec 2026 00:51:37 -0800 (PST)
Received: from shan-YTG-XXX.. ([23.151.104.235])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4ad4943ffsm1806125ad.6.2026.12.12.00.51.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 00:51:37 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-kernel@vger.kernel.org
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-rt-devel@lists.linux.dev,
	mfd@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH 1/3] spmi: hisi-spmi-controller: Use raw spinlock
Date: Sat, 12 Dec 2026 16:51:16 +0800
Message-ID: <20261212085118.67875-2-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212085118.67875-1-shanshanzhang711@gmail.com>
References: <20261212085118.67875-1-shanshanzhang711@gmail.com>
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

The SPMI transfer lock protects the controller registers and the bounded
MMIO polling loop used to complete a transfer.  This operation is reached
from PREEMPT_RT atomic contexts through child PMIC drivers; for example,
the Hi6421v600 IRQ chip callbacks run with the genirq descriptor raw
spinlock held and access the parent regmap, which forwards register I/O
to this controller.

On PREEMPT_RT, spinlock_t becomes a sleeping lock, so taking it in these
paths is invalid.  Use a raw spinlock because the critical section only
performs MMIO and never sleeps.

Fixes: e562cf3aea3e ("spmi: hisi-spmi-controller: move driver from staging")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
 drivers/spmi/hisi-spmi-controller.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/spmi/hisi-spmi-controller.c b/drivers/spmi/hisi-spmi-controller.c
index 122140b97579..e9476ee631cc 100644
--- a/drivers/spmi/hisi-spmi-controller.c
+++ b/drivers/spmi/hisi-spmi-controller.c
@@ -75,7 +75,7 @@ struct spmi_controller_dev {
 	struct spmi_controller	*controller;
 	struct device		*dev;
 	void __iomem		*base;
-	spinlock_t		lock;
+	raw_spinlock_t		lock;
 	u32			channel;
 };
 
@@ -147,7 +147,7 @@ static int spmi_read_cmd(struct spmi_controller *ctrl,
 	     ((slave_id & 0xf) << SPMI_APB_SPMI_CMD_SLAVEID_OFFSET) |  /* slvid */
 	     ((slave_addr & 0xffff)  << SPMI_APB_SPMI_CMD_ADDR_OFFSET); /* slave_addr */
 
-	spin_lock_irqsave(&spmi_controller->lock, flags);
+	raw_spin_lock_irqsave(&spmi_controller->lock, flags);
 
 	writel(cmd, spmi_controller->base + chnl_ofst + SPMI_APB_SPMI_CMD_BASE_ADDR);
 
@@ -172,7 +172,7 @@ static int spmi_read_cmd(struct spmi_controller *ctrl,
 	}
 
 done:
-	spin_unlock_irqrestore(&spmi_controller->lock, flags);
+	raw_spin_unlock_irqrestore(&spmi_controller->lock, flags);
 	if (rc)
 		dev_err(&ctrl->dev,
 			"spmi read wait timeout op:0x%x slave_id:%d slave_addr:0x%x bc:%zu\n",
@@ -224,7 +224,7 @@ static int spmi_write_cmd(struct spmi_controller *ctrl,
 	      ((slave_addr & 0xffff)  << SPMI_APB_SPMI_CMD_ADDR_OFFSET);
 
 	/* Write data to FIFOs */
-	spin_lock_irqsave(&spmi_controller->lock, flags);
+	raw_spin_lock_irqsave(&spmi_controller->lock, flags);
 
 	for (i = 0; bc > i * SPMI_PER_DATAREG_BYTE; i++) {
 		data = 0;
@@ -248,7 +248,7 @@ static int spmi_write_cmd(struct spmi_controller *ctrl,
 	rc = spmi_controller_wait_for_done(&ctrl->dev, spmi_controller,
 					   spmi_controller->base, slave_id,
 					   slave_addr);
-	spin_unlock_irqrestore(&spmi_controller->lock, flags);
+	raw_spin_unlock_irqrestore(&spmi_controller->lock, flags);
 
 	if (rc)
 		dev_err(&ctrl->dev, "spmi write wait timeout op:0x%x slave_id:%d slave_addr:0x%x bc:%zu\n",
@@ -298,7 +298,7 @@ static int spmi_controller_probe(struct platform_device *pdev)
 	platform_set_drvdata(pdev, spmi_controller);
 	dev_set_drvdata(&ctrl->dev, spmi_controller);
 
-	spin_lock_init(&spmi_controller->lock);
+	raw_spin_lock_init(&spmi_controller->lock);
 
 	/* Callbacks */
 	ctrl->read_cmd = spmi_read_cmd;
-- 
2.43.0

