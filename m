Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578597;
	b=CQc8aZJybx8WzX9EzKJIMZcZYgRBGICpNqQ0x86lORz2FNNOHO6xvGfjT6o5auSExPRK
	 hpB8N0g7UCYXR0ItRoI0Rdh83RDHK8/J3W2CmVyY3IIDa6BPHBnRD47OguTOykngq8jMc
	 RcC12yy/5nwTx7/ezkjoH1xIM6TyeTokJP74wImP/981ilNvFwa47NTEsAwMDj5kR/ekL
	 oTssiPbrwHFvo0n7j/OKO8RJP300bv91ZlY7E4PGhJj4ABZq7oX7ThNsIJZY3+SP96hPf
	 rG06y3bwFXAu9VBFfOhQwJBteHliyPhNQqYnl5sABPr27cbb8rstOQh4pnYWx0r3ooA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578597;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AuvvspFJmhJUucr8Y+s6O8BBNlQFgliGGujrukWWzqo=;
	b=mAzwNvnlx02P+g2ZOi+VU47lk/yY5qj61JqkDYkGyV8bCeJqZ140JNfsb7LMNGjdwKfE
	 e+OcGQA3VjQACSJjPfQ2Z+RH58TxBz3bkogsK3Bh5ere4L8M5TdqLLHTd4cQh2lLjf7g0
	 7rvF/g8Si5bZO4/aDa0lHF701m91mMhQy+kyWMnFUYxA65ZgYOwiz7VwMEMk5MudJ3+ot
	 tq/ucIgIza03obQuRPZMFJoxB4uYSXpl/Hc4VeKeHTBP7BcUpecZsvD8PR/7WtMH0mEZy
	 4Gjg98t9yHJv2TbvqYwpOlV8UTRAsd4fyfHrTghzoVCe8O8M41gPP2MUvaYcNt5HvRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZThOijuy;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4491A606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:23:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4491A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZThOijuy
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8f0bb67c65eso1309225b3a.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 23:23:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797578595; x=1798183395; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AuvvspFJmhJUucr8Y+s6O8BBNlQFgliGGujrukWWzqo=;
        b=ZThOijuyABKYNRYimzMAW6aIbwZJYyOwZsBExRmNr8WevSvqOt8P8Pg5Z1T4n9P/MD
         B1oXC2kZUaEAO5OImgcl9rc4HYz6m81owSMylUWYT3ZggAZ6XyaC9dMJdJzVCP+uwr3h
         7PaGxze/BU0bdyEVixJO3fPiYEv/TcdYiaPLZ1WOG51/xsrjYQWkfUypfV7cuOd0mN4v
         +cI8zSvXNZ3YzVTULR83Vef+D4k0YY48gka+hIS4JQEQtD1CQ/4zXvmb2p8Tl7WTfDKh
         QmgsP7sMG2cClTiiGttpkzlfkKEblcVMVVPfILpVDRmzW5UmOv+S5OqW6XN2fdKkiNV+
         nquQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797578595; x=1798183395;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AuvvspFJmhJUucr8Y+s6O8BBNlQFgliGGujrukWWzqo=;
        b=DdB1Kep8AyzTe9gRUCuhIRyoSo183u2e9AiEXE7ICcshFXpzOdFDqe/v6guXUKfe07
         1AiplmHxvn3ID3r+Fr8ioxsXR2frQS3FL4zsu5NlfF9+FRJimXPA9jhJCu8ucwkqag8J
         IFX0OVMYjyrwaS3aFl1uO6nsECP7c50HhmYz+G1JjhB45/hhGContwtbtG9dSfBjwjur
         UzeopyOSscBzRl1DBl7ocBQacMy6h8vsMzEoFcyT5hStucL/aGxHhOjUn2Qqaaj7tm7N
         DiifzlaU37GVevEGIJc9bPDDUW0VaMXED/zVwWhxkcYM2Y6N7Fb8JPbphfZthO6Ltw6O
         QqNw==
X-Forwarded-Encrypted: i=1; AL+hErEyk5w7jmIz5y2kIOb9V+hYskavvSN0Gyf8Rb3P3Arkikdqt7zLtQohGAy1/xYlZi6fK2BB9bKmNMWICco=@vger.kernel.org
X-Gm-Message-State: AB4q+uEryxuM1L3axYa5N1MnSfgrwz0GM0nqkPTdIp/qkWETQN1geJ+E
	ofWGJy9Bqs7hz+S0prrO4rZm0VcrCUDc2fwReln32P4pp4q9UHFUz5M2
X-Gm-Gg: AZFdTZePt+HawzG80kp0Yoz/cujOR+4KkJWtJ5p379uA9yAdzMnKJCF6uLC3ZbYQlFI
	WXyt/aeCOqW10k/P3RCKJnf18yJd8skA2ZQkDwHeZsOqAehcAxBaeqaNbkB3pPxVC5qrdWFdeaB
	qULc+Z5a+9VDi4kkaySPxk9TKucsseDtPF/FyoOCNjxQTZ7Pid61YIWkNySzYZ1pENUXc3wHOHd
	ki7mdrMA97pu0W66rqOySqXaeFfQO5cx2KNWovNsrrd4AVbOfjfnXKaI6JgM0XfGpVnmQSY4mMb
	GcPLrPKcVrjyNOAuGblytwd7Pl0yywiFBh0I3hSYCnPCWsCjdpl5eRNzIt8NjWAYkKCTR5KmvIH
	KlvqEK9QRbiXUj7h/qP6JtR4Alj8lNqEZ9FIvnHz2xbGNKa+yoADh2eY9VtuVVEm77GAzV5dZNO
	y59R/w+0GB3xnUU4vapFCrlHb7VsfNs2Gt4QQAQG5UcngbNM6PGwecBxp5JbxNMN+uq3uQ0N6ZD
	xyfKekBqCMXwYpn/1XE4+c13ghhjktwMOvarqHCt263BvneMS5fMsZffgCu9ex1L/xfHOLwQYbs
	RZtZKASWULVWw0wOCf3vcupAB3k53abGYGoev2Dmzucug7jnwZ/a5UiMnucQVMl4cyoF1Qar3sx
	eB3U4XEiSqdDC3pXfpLLZq2gUojZdw9g16kZi6yluFW2m2QEtEJ2NPANkE5emDjTjxWG11f6mnp
	MiCL1Kw1nw1eEywA==
X-Received: by 2002:a05:6a00:4147:b0:8f2:3809:58c2 with SMTP id d2e1a72fcca58-8f23809593dmr427412b3a.37.1797578595360;
        Thu, 17 Dec 2026 23:23:15 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef797055f3sm10096699b3a.16.2026.12.17.23.23.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:23:14 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] hwmon: (xgene) fix teardown race in xgene_hwmon_remove()
Date: Fri, 18 Dec 2026 15:23:11 +0800
Message-Id: <20261218072311.3168254-1-shunsheng1218@gmail.com>
X-Mailer: git-send-email 2.34.1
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

Commit cb090e64cf25 ("hwmon: (xgene) Fix use after free bug in
xgene_hwmon_remove due to race condition") added cancel_work_sync() to
xgene_hwmon_remove(), but async_msg_fifo is still freed before the
mailbox channel. An RX callback (xgene_hwmon_rx_cb() or
xgene_hwmon_pcc_rx_cb()) firing before mbox_free_channel() or
pcc_mbox_free_channel() can push into the freed FIFO and queue
ctx->workq again right before devres frees ctx.

Moving cancel_work_sync() after freeing the channel is not enough on its
own, since in ACPI PCC mode xgene_hwmon_evt_work() reads
ctx->pcc_chan->shmem, which pcc_mbox_free_channel() unmaps.

Unregister the hwmon device first, use disable_work_sync() to drain
ctx->workq and block further queueing while the channel and PCC shared
memory are still valid, then free the mailbox channel, and free
async_msg_fifo last.

Fixes: ed42cfa881e1 ("hwmon: Add xgene hwmon driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
---
v2:
- Update the Fixes tag to the original driver commit (ed42cfa881e1),
  as requested by Guenter Roeck.
- No code changes.

Tested in QEMU with KASAN using a virtual SLIMpro mailbox; the ACPI PCC
path was checked by code inspection only, as I don't have X-Gene
hardware. Used AI assistance while auditing the teardown path.

 drivers/hwmon/xgene-hwmon.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/hwmon/xgene-hwmon.c b/drivers/hwmon/xgene-hwmon.c
index 0823882189aa5..fe8629163fa3b 100644
--- a/drivers/hwmon/xgene-hwmon.c
+++ b/drivers/hwmon/xgene-hwmon.c
@@ -720,13 +720,13 @@ static void xgene_hwmon_remove(struct platform_device *pdev)
 {
 	struct xgene_hwmon_dev *ctx = platform_get_drvdata(pdev);
 
-	cancel_work_sync(&ctx->workq);
 	hwmon_device_unregister(ctx->hwmon_dev);
-	kfifo_free(&ctx->async_msg_fifo);
+	disable_work_sync(&ctx->workq);
 	if (acpi_disabled)
 		mbox_free_channel(ctx->mbox_chan);
 	else
 		pcc_mbox_free_channel(ctx->pcc_chan);
+	kfifo_free(&ctx->async_msg_fifo);
 }
 
 static const struct of_device_id xgene_hwmon_of_match[] = {
-- 
2.34.1

