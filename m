Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331425;
	b=T8MdMdPJoS0qC+qT5X5Rmscw/ymgUEV12ij4pgUzexcy8mW56k513DI1AmvcCfmcwwnQ
	 SWBzk4pZf/eg+yFkrMu8Upn7Cozzpykn1L5BGklzyJYi8v4jQoJZ0Wd05xA7zbaxoxLVr
	 94hGiWUWeoRZl1UKcacjdRpDOPtL7JRt3U//YOtn3iWkcyxDW5ODCDqBRlOJtKt9G2N40
	 ZrauE3Xca9ceVrDm2ceHg9i6aPK87qzPbDoJNiaSJvXxqAa2xMmy49k5+UWXU8YK0J+Uf
	 ARCB4Mf+tTAS0/W3s1S3VZ7rSm/U9KdvUJIzlN/dtrBsBwazFmd62Ol29+RgCybSeWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331425;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QcvEVYzRgpz3bd6gA0+mIfJgDBj45351KZNem5akkIc=;
	b=H/jJZb0DK3WyadyGJR79mnpo58mKM3mMhvuK74cbqZAxoT3dX72DDjmIpCPD6nGHsjTq
	 ync4UVwI8QOWWNJ5TiWptPBxinyX4ySq64XjXYuBotkxSwPATSBNBSxwbi+AuNm/JGg32
	 A44cNzVI42m/Uet0vWZ10PZAoqL06SIi3nZMt86+XpimrWgQN2vlZ/GPvEPClOIjEfg+i
	 sP5Zawf1RA6ty13T/zUvRKA74QdHMNn5vAVQLGDKhSj2oCfrtl9K5BTcHKIwwOkB9TwlP
	 A7/oT6WHSY3qlaRviF67muWgmmFBm+y2E9z3lN2vdkuf/mZIj0oBfe4ZM3u/AArBaLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lOgLBOOe;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C5EB60A2615
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:43:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C5EB60A2615
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lOgLBOOe
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso458791f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:43:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797331421; x=1797936221; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QcvEVYzRgpz3bd6gA0+mIfJgDBj45351KZNem5akkIc=;
        b=lOgLBOOePbvr9YKeIciV2aV3dumYHY7llkkxfM1yR0nsoZrl5w0rvxw3q2dYfcJHSM
         nWVvyOdCeE6fDWoQdogEmYSC6S5LLnhSEsQRrhobtZBuPUCmZjp7IyKicn2gBuPQBNi1
         oFjGgwVKNgFzOOveFZCkFOx6e3Hj6NieHJiPB1Z2e2H9+R1GXlbPjwrcXTXaqaXSSnSy
         vH03WMq4w1VjEflF8h6O6fdBsKHS3uk/FO8mAkO64ba0J/Toec58PCvs9ou2g6AtckS7
         JtvOSZuaB/jqqM2g8cWheai5/cE+NgajnVMw1zsR/fiO03Sp6vGC2zqhkikU1T3vStbl
         D/0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331421; x=1797936221;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QcvEVYzRgpz3bd6gA0+mIfJgDBj45351KZNem5akkIc=;
        b=meWuia+h8IqJjYNQvkof3GbG7PvYCJloc0oaHy9vkU3ZSsCmvSVTjYTNZLHKCBSRlG
         Ld6yOholYBzbA9CoJ0cv2RWl2xdzlnHnfzMBqCvtIOjVuyf0pEDNXOj/ErkjxDT9VCm1
         AzYmF75QUUS2arsIZR2dlHBm9pGzzIZz9zgmYRrciZB/vaD0hRZMXuTez63EUqoRzaHx
         LSdzEMOBTdv5GGXskh78aRH+3yPuhWd+qjj4yu1bsHfUjAH1KZBocbkekJeWiSmKHJu/
         1ce+cSyIl+Z7z6cBtqnbF8qoTvd60FA/M985ttNzYGG94x5d8u5HjaVerXYsOGqBRmPw
         29LQ==
X-Gm-Message-State: AB4q+uHwdQyrQ4RELJK4eRVAqw7tELZAzPuPFFu3VpEgu1IWx5wwGJ7i
	m7RsFAxtN9iP+11abAklM6dbjrwKcGaf6xh9BHuWQ4HScdXbFVeX3cng5qwNe22D
X-Gm-Gg: AZFdTZf7HEowbwPya3TL/WP0egGSRUnj2u02dPfsbSgAzvq3/827vAbFWiv0VBk9XQV
	YO5neXUywovsdlRZEp5fRc/RK87ea+VYSKr5smC65Q3bv3yZlJSqBrfzr20tciiJcJNl+l1sNDF
	5vti3cLoCBtAzLskUXja/BjBZXdfEi9GHwPm4L1DDfdgvPTYigby/Ud7ps+amBcb2vxKzrMmYte
	HxTdHFJBwdFb9k5pNUJ7Ja6EKGQdVaQmo2T6DAyjnIO/4rfAKs9/qKv8Fde/ynpxdRQaU+SyKAo
	0TlSeGVWQ9VlUbVPsuePJxggoaMEQ01eCqK6/mm14ivGvacxOuDb64P3vj/V1BDAzm38dp6jCz8
	yh2EPB13Bkv4+yv0R1VnPI/lYbtpG/BB+IIIMjHVUBSGJTHuU2a4X80xM9M9F+BVrKDpxpYJJNB
	3PN+mrxREXHuFAJdWfsQHPlcMihU3vKAVL2FjdlSIZFujN8iRdZ/tUM5qz2saWCinzwV+F8xrd/
	a6oaKeZslRw2Td5htIltYLlUXzFVilXMRAJZPC9t4gADDG5rDY3DUxPyLuD+1TVmZm32tu5iMn/
	rOlPQQQnWy30REpozqfQm0mUhgziNvnfEbdlmVItH/8Z/AYmG9+gOBN8RSYhhcHkmOdh2s2MCnc
	=
X-Received: by 2002:a5d:5f95:0:b0:49f:eb4b:faa3 with SMTP id ffacd0b85a97d-4e5582403d7mr17875493f8f.9.1797331420684;
        Tue, 15 Dec 2026 02:43:40 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b51sm2810436f8f.15.2026.12.15.02.43.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:43:40 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net,
	heiko@sntech.de,
	ogabbay@kernel.org,
	joro@8bytes.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	Midgy BALON <midgy971@gmail.com>,
	Jiaxing Hu <gahing@gahingwoo.com>
Subject: [PATCH 09/15] accel: rocket: Count the RK3568 command stream in single entries
Date: Tue, 15 Dec 2026 11:43:26 +0100
Message-Id: <20261215104332.1959585-10-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215104332.1959585-1-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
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

From: Midgy BALON <midgy971@gmail.com>

PC_REGISTER_AMOUNTS tells the PC how much of the command stream to
fetch. On RK3588 and RK3576 it counts in pairs of 64-bit register
commands, hence the (n + 1) / 2 - 1. The RK3568 counts single entries:
the vendor driver has pc_data_amount_scale = 1 for rk356x and 2 for
every other SoC.

With the pair count the PC on RK3568 fetches only the first half of a
task. A convolution then never reaches its CMAC, DPU and RDMA setup or
the final op_en, so the CNA never fetches weights and the job times
out.

Make the scale part of the per-SoC data, 1 on RK3568 and 2 on RK3588,
which keeps the existing SoCs unchanged.

Tested on a Radxa ROCK 3B (RK3568) and a TaishanPi 1M (RK3566): with
the single-entry count a convolution completes with output matching
the CPU reference within 1 LSB (MobileNetV1 int8, 99.2% exact);
with the pair count it times out with no weight read.

Originally-by: Jiaxing Hu <gahing@gahingwoo.com>
Co-developed-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_core.h | 5 +++++
 drivers/accel/rocket/rocket_drv.c  | 2 ++
 drivers/accel/rocket/rocket_job.c  | 6 ++++--
 3 files changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/accel/rocket/rocket_core.h b/drivers/accel/rocket/rocket_core.h
index 5a600bec2..f3062ae0a 100644
--- a/drivers/accel/rocket/rocket_core.h
+++ b/drivers/accel/rocket/rocket_core.h
@@ -25,6 +25,11 @@ struct rocket_soc_data {
 	unsigned int num_cores;
 	unsigned int dma_bits;
 	int (*noc_init)(struct rocket_core *core);
+	/*
+	 * PC_DATA_AMOUNT counts the command stream in units of this many
+	 * 64-bit register commands: 2 on RK3588/RK3576, 1 on RK3568.
+	 */
+	unsigned int pc_data_amount_scale;
 };
 
 #define rocket_pc_readl(core, reg) \
diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index cb1e16bc9..9f567082c 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -279,11 +279,13 @@ static const struct rocket_soc_data rk3568_soc_data = {
 	.num_cores = 1,
 	.dma_bits = 32,
 	.noc_init = rk3568_noc_init,
+	.pc_data_amount_scale = 1,
 };
 
 static const struct rocket_soc_data rk3588_soc_data = {
 	.num_cores = 3,
 	.dma_bits = 40,
+	.pc_data_amount_scale = 2,
 };
 
 static const struct of_device_id dt_match[] = {
diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index ccd46ad59..8c4d04880 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -135,7 +135,7 @@ rocket_copy_tasks(struct drm_device *dev,
 static void rocket_job_hw_submit(struct rocket_core *core, struct rocket_job *job)
 {
 	struct rocket_task *task;
-	unsigned int extra_bit;
+	unsigned int extra_bit, scale;
 
 	/* Don't queue the job if a reset is in progress */
 	if (atomic_read(&core->reset.pending))
@@ -161,8 +161,10 @@ static void rocket_job_hw_submit(struct rocket_core *core, struct rocket_job *jo
 					    extra_bit);
 
 	rocket_pc_writel(core, BASE_ADDRESS, task->regcmd);
+	scale = core->soc_data->pc_data_amount_scale;
 	rocket_pc_writel(core, REGISTER_AMOUNTS,
-			 PC_REGISTER_AMOUNTS_PC_DATA_AMOUNT((task->regcmd_count + 1) / 2 - 1));
+			 PC_REGISTER_AMOUNTS_PC_DATA_AMOUNT((task->regcmd_count + scale - 1) /
+							    scale - 1));
 
 	rocket_pc_writel(core, INTERRUPT_MASK, PC_INTERRUPT_MASK_DPU_0 | PC_INTERRUPT_MASK_DPU_1);
 	rocket_pc_writel(core, INTERRUPT_CLEAR, PC_INTERRUPT_CLEAR_DPU_0 | PC_INTERRUPT_CLEAR_DPU_1);
-- 
2.39.5

