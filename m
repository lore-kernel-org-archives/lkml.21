Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795997212;
	b=xk2ITEoc7403EFZkHvno3iDvV7ctpZikg2rcWs+/JqySRX7HcMuI7Pdj2A5HJps00KkS
	 0qn6aXwPnSJGCEMJjnQ44DNq1zkHyZCPKq+cfqWphDqXts/6rdFn5PEQ0WSgcZkrtb0vc
	 Zrlkuz1BYWOH3++2GGUFh/V4/sd3HyJSg0C3+sz2Cm5QJMQnp7fHhzgpl2wa9ycHToSOg
	 4zNDlNS6yLPYoeuwOKRf3mxzmK68saIRPRW8OWb/Yv2uRGfsst4At+P7sEqKBr5SYFC6A
	 QaYMiTjNkdaaGDNOvPZhUWTJedwcDkM6+WvaH3rrYuP7RfpkhFlxDTDEG9/mANh4EYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795997212;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RTsk+AfDQMFYla+ab+BAmMqQmP4uypNP1vHpM/OkMhQ=;
	b=kZ1KH3VV/LbHDPSLjgzZd7GkxZDvxnk4HBkQNBC1pIMo0HoYzM3Vhu+LUkM/S5sFxAOd
	 H7T62ZlBAJrwFavTdXxJpL/8V+OgqQK0cyU3g20yC7QVQj7IYDzwDlPCcpQxZ9ecAZTmG
	 hiAPW9qoXuQ7B62nzL5r5xZ4luqoPRrNtdDIYsqG5TOhyXoyXJ2qrchHZCayxuSzMxMo7
	 jp8SG3Zg3X6MGcC6cX1mIg6VtIBaeV3SSUud8ICUWFANIKvoOwt/EkxK4i5NLe8FsOEhh
	 JkvaYpqB1kJjkkOJ45aaOOEJibgyz4orXLJC3zp+yQ3TrCL88QuCGE7QGwjjfLG+GvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rR7QLLp7;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73CD9606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 00:06:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73CD9606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rR7QLLp7
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-8253bc5a613so6243575a34.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 16:06:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795997211; x=1796602011; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RTsk+AfDQMFYla+ab+BAmMqQmP4uypNP1vHpM/OkMhQ=;
        b=rR7QLLp7upvJbojv8deTjV5gmXRxZKMDWT7sZMieK4vU2f3sf3Kjg06JqijRFs04kp
         Z705HqXaKk2J8m/XZAok315D8PVB62N+pBapo0sWMmcO23mfHw3ztDfiFLS/XqDZeOJK
         nZeIkrKePprTANOFuQtcLqu+phlm7S5ED0P0rTsYfjKbbkC4/n3EBFVDDsQ25fAUsPTp
         48zv67Tu8RxXc1ALIboQUKWJVg3ZjwH+kcfT4l/Gt6aI9D4tyzGJ3KQwizIbyZX//qsf
         6AxGCMwUgxiPO8Ru94DWPspumfBfDt9chFZ0mA24JnEaouNwwoc/skRvcC7PbAtt302x
         Zmow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795997211; x=1796602011;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RTsk+AfDQMFYla+ab+BAmMqQmP4uypNP1vHpM/OkMhQ=;
        b=o0mAQVjshh1gsNFK8YFkjP2XSTNwcteR5GsWEjATRLbX83aZ1yK0pBCt/3oUthHVW2
         rL2U4zctTkuQwkSUqXifZWLNnCS390UGJ+JkXH7x389uyQmKx+1btcfshh3QMq9kWO1l
         yb0bKj4PjmENROooPOIWg3qZckePtp0Rk+BruME4JfD55m5wYnZqGvaAj0Je50xOigGY
         nUXUQqRkYKV/+EToxGiTo4V5kexB2LCOjCX6uFPjGKM83i4hOhy3ibULktdEs8m5p1Z1
         2zdGltJRT/QjfqZlzmL0hUnC1PfMK7Q4tf4w5ZPQId9J4twpYflEqCc5RsoMSr8qDDtx
         jcVw==
X-Forwarded-Encrypted: i=1; AL+hErEDMytcdM3F0PDDiWjFdKY1aN7imfTH4s9o9xsncJPXyRCECGDoC4HTFw9TODt313kMtFNgvG41+lDNJOY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+8IMABCmKcTcFfrbWJ5xjHcRUCQvpQrrCXo5ka+GQivp9s41Kn
	fk6r5EAPPNmpkeHjP/BI5RJF7MPVOPmBBkUEEBglcLn81AfOzuJGV7gJ
X-Gm-Gg: AZFdTZflEsmw/vFJK8qFTNjUPLKmOL7yRLic8Zo8SU22JDFqO1gbgpzaDZE96XeY95+
	tXKIJmt89fp01CFDD52QXJFAK9AL6N7AEEOlbGuRfsmnjijpE0cskw10lmJEx033s131ne4/GuC
	ZZr202jhVLhpmRPCQPgLxNkaVSCxxgDCvAyzUtAFgnQjwcY5uvc2fSOo4m1YYivI+rRVPaUcyj8
	uE6YAQSg3Ep0mIXBd64mT+CViPnqBYyY0r8uvR6Ff22yHxN1kDjLhGG2NSMiXZE7Sm/eh80Mibt
	meoNkTo2zZbkNHkqx7HVsUtqPu3Jw5Sn5dOHhBtMF2AwQfduWGU7ZH+HaERIyhbsDQgM8MWOlC5
	Nr0+sTer3c1o3q8cUrr4jxdgC9oiGg+OnMM0L8CuIudtBeldxQ/t31pPksfSZXwnPv402h2FmA0
	3Cv3Spd3KRmZMNxDLDRR6Pd/3L8Egl/32nxf6h9La4q1AUz6TaprGPGpFfpvamqWxaIRJMIkhmn
	1iYntmmpYZR5y/pxCQ4GuADv6YKSqgB59dRGFvpgKKdf9GOxaeDsrG3GVBDgQ6DTYtfGDWBV36y
	X/u2e0uNe0X1wE+IWVOT4G5nDAvyvxsoYmh2+hGLglCrpJMlcdoDIb9Gj7xxc4cKP6QNS74eMJT
	TMuq4dnUtLtKRt+jUyij/szpR+Ml/ZHGu2hFqIaH/3w2C/SXRq/PE1edS9XBohheCnwg=
X-Received: by 2002:a05:6830:438d:b0:84e:4a6e:5ced with SMTP id 46e09a7af769-863159f0374mr34164720a34.19.1795997211363;
        Sun, 29 Nov 2026 16:06:51 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8639825528bsm6084751a34.1.2026.11.29.16.06.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 16:06:50 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Arthur Kiyanovski <akiyano@amazon.com>,
	David Arinzon <darinzon@amazon.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH net] net: ena: reset the device before freeing admin queues on restore error
Date: Mon, 30 Nov 2026 00:06:33 +0000
Message-ID: <20261130000647.1158646-2-oss.patchbox@gmail.com>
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

The ena_restore_device() error path frees the admin queues before it
resets the device, so the device can still write AENQ events, such as
the keep-alive, into freed memory. Reset the device first, as
ena_destroy_device() does.

Fixes: d7703ddbd7c9 ("net: ena: fix rare bug when failed restart/resume is followed by driver removal")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
I used an LLM to help write this patch and its changelog.

Compile-tested only: QEMU has no ENA device, and KASAN cannot see
writes made by the device.

 drivers/net/ethernet/amazon/ena/ena_netdev.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/amazon/ena/ena_netdev.c b/drivers/net/ethernet/amazon/ena/ena_netdev.c
index 560b20a5861c..5ef9c0967bb4 100644
--- a/drivers/net/ethernet/amazon/ena/ena_netdev.c
+++ b/drivers/net/ethernet/amazon/ena/ena_netdev.c
@@ -3370,8 +3370,8 @@ int ena_restore_device(struct ena_adapter *adapter)
 err_device_destroy:
 	ena_com_abort_admin_commands(ena_dev);
 	ena_com_wait_for_abort_completion(ena_dev);
-	ena_com_admin_destroy(ena_dev);
 	ena_com_dev_reset(ena_dev, ENA_REGS_RESET_DRIVER_INVALID_STATE);
+	ena_com_admin_destroy(ena_dev);
 	ena_phc_destroy(adapter);
 	ena_com_mmio_reg_read_request_destroy(ena_dev);
 err:

base-commit: fad0d57b12f6979bc0127f0a4f704c6d7177ca78
-- 
2.56.1

