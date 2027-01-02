Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798892074;
	b=Ni4wElegXA0COuLSmfu0b/dl3tyjgVtOjxQHdF8Ivx6IzwL6/bCtFIR0buEiICIx8bIg
	 Mar1ep7lNB8Dn5Z7hrnZFpek4+6jCldsnMzI5hrx2FYxmxTqTqjayrjL/qrJM4jD55V3h
	 7q4K6I7GnjavdZeVovfH11b7s1D2KyaMha1AUuc2sB7v1HVea7dgWr0XUACcMAfg6EJKW
	 7Oy8XsXhaLIc2YWexTA42HCSer0VnRQIGm6n5Ka/xDNWjtMLv6cBMeY0aZ8wjUceSowas
	 wDCCV1ixZ1uW0c//GyHf1JF/axGKT2CjPpsNnxLbKZmt72CDUsdyQaApTMj+iaVF8Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798892074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GDmSYHWUq+3szfqNzD2M6Ujb5LjLYA14SGAnRvB83YA=;
	b=4fy5BZMCHIPjYEh+dO+Ghnt+dkt/G9WnpIjbpZQeWWEBy4hDFyoXL4l8/cKrC4GTvrYO
	 ECl9xK7x/fNSFJJZnwSBIHkPz8Hi4kUyYqg4pEQ9MRViGs5EIcJCHSf+rIZ4VS5uWFcw2
	 jrTBZJVd2OTz45/pG0RLWfGJO82v+xlQlu27wqci7VA1WpDtM94hCI0xUdlPM0TgvW8Vw
	 Xf9BHHGzK+qNN44xP3gpAa+M8AZZAXuYhRicH0cMB8+G6NGn50eFZkrDbPnoGAHvzD7Ay
	 D1C7/PQR2cqYIjMRr7EZbfA+35OnpclmYWjdGT1UxxiCn77o5frov51hTU4TX7mKjlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iagm+gnU;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3E22606A683
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 12:14:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3E22606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iagm+gnU
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso9212457c88.1
        for <linux-kernel@vger.kernel.org>; Sat, 02 Jan 2027 04:14:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798892073; x=1799496873; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GDmSYHWUq+3szfqNzD2M6Ujb5LjLYA14SGAnRvB83YA=;
        b=iagm+gnUD0B/MAQ+tsdZrQ9/dScul7DtdYpviFMA4cGN7SMa5CnaON2HTPtm62upUs
         58aGlF70/bOl5Ku184kHDgmUR/hOR3IafxvROr06NWpK9NwMHyd+MoGwbQcwXC1zo7zu
         Ykz/1wB9/cTFeT/yNijAfg76DAVxIJr3Z3KlihMWIbXXawrfxNJhTZ/m+98OdkECpimI
         Z5ZF4O4cTYkzdGBudyWee2IErAK1fRZ6bjg4xEd/TJebqz/tV0FdG6ky0fTrs1WvC7jE
         +Np4yt8MgDlm6STqrG3rRUbyCn4KM+y+4NVyrmaoGsviTS1uURDelU7dOrVqBhOdMV7e
         RrkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798892073; x=1799496873;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GDmSYHWUq+3szfqNzD2M6Ujb5LjLYA14SGAnRvB83YA=;
        b=C5INXkwCK+ixLrojhUCbFqqf5AZ8FtVGOtQJqbo6gzkATc5+5lWyG4SjAH2tBmHyBy
         lWz5kwfW9nAUbjUFEQXq//4WBLucVQ22R2Usu7hW69Zec9oYpPU6E8IW1zH7EWiVkaQd
         jbBrJgqhNJgV0/hs572y+lyMxWkR6Ieihfmbs4e/ZAMkZr9+7YgfiAN7iPDQf2Sq0M2Y
         m8Rpsk5PCMxEnbBmQvBJM+/LAts1Qflceoky9JxDvc2Ta8p2WDRSSUKHnlf3UgVcCZ5S
         0lkUbiFboF/maQi+WglRYR9lPs41Y99+ix25KfdAsrb5UTNwUpjGnRGfKehIG6FxWPOV
         PLDg==
X-Forwarded-Encrypted: i=1; AL+hErGaAkVIdCKO0ep6CBetX//4OfdCuwvtV2T0+AUnVicWOJl3weF++GGDibZe2nSWnCijmoqdv8Ch3QWM03I=@vger.kernel.org
X-Gm-Message-State: AB4q+uHO015OUF95LGHiICIS8KiXdTmRhVsGSOXdmqZlQW678uxVzR/7
	alOliax56tYmLiSkdHYG5v+9sGXeaw2weRWskvUD/n+uYf9RpCp9005U
X-Gm-Gg: AZFdTZf1HR52LhFguNYjyVp83U4t6McghCdMNhSoNGRXn5RuNZRKz40mhRmVQFpXV2D
	Ghag2NKGtQaO3kYoo9V0VTuE/TPbyt6C3dPJq9AaTdj56m49Yudyvex6HjLRS9fhJsI7uCUPQaR
	1WXNji3uwWr6oHrbLMgpl6dWmyxiHubxPBpNdChbWhJ4l3z1citbtRbEXhayDa+gmyWD5Wy8Vi9
	bJryI9t4M+Mix7dMBuQFxvw6Pu4An3AoRXfhlf+ThbqNF265eFmJYIlRrLicujB6vQ/TpGPdIMR
	NFYFXEvjK2ShECdS6vI+Obk2a4k0Z7i8VZkoi5dhceMMswalnNFIicKwPad/jhtnc0B38fTMBVU
	hBWlbFuBVH5VZM/NK8UmpsIz9gCWIQsCdIDWV13yz7CeHqGNM6s3nF+fp3Q3bcjrWFPk/1abf8J
	e+gQg5MbCUb6hR/zs16H/CfsvIry8OOHPUvqmCGuwPjDTV4AgBXReF/gU7E9fWxCB4LYav7ntYL
	Ep5npru5nsbTTiXFSnjTQxYEnlRo/Kzc8tL0rrY+17m8UX8GiAACapLFId7H7v9jVc6rbTBsE4A
	FMHpeRXWJ0tv9kJmekBH5Z+rYJf4cr2kbhbspIjP87miKhOhVKX0/fJktyAPMI4+4KLWQsAGCjy
	3pLeIxGjy3vs7MfF8
X-Received: by 2002:a05:701a:cc4c:10b0:1dd:cca0:f921 with SMTP id a92af1059eb24-1ddcca0faaemr13412860c88.21.1798892072797;
        Sat, 02 Jan 2027 04:14:32 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm120378256c88.12.2027.01.02.04.14.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 04:14:32 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Detlev Casanova <detlev.casanova@collabora.com>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Lin Huiyi <xinghui79@qq.com>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: rkvdec: vdpu383: Set the address of the last HEVC reference
Date: Sat,  2 Jan 2027 17:44:26 +0530
Message-ID: <20270102121418.e2a14ea0484cac43@lapis-mainline>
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

The decoder has address registers for 16 reference pictures. The driver
sets the first 15 and leaves the last one at 0.

A stream that lost pictures, for example to packet loss, makes the hardware
read from there. On a PamirAI Lapis One (RK3576) with v7.4, GStreamer
played a 1080p clip with 8 of its 240 pictures removed. The IOMMU reported
page faults at address 0, the decoder stopped after 44 interrupts and the
player never finished:

  rk_iommu 27b00800.iommu: Page fault at 0x0000000000000000 of type read

With all 16 addresses set, the clip plays to its end in 2 seconds without a
fault, and an intact clip after it is still decoded correctly.

No picture of the clip has more than 4 references, so the 16th entry is not
one the stream asks for. It seems to be what the hardware falls back to
when it does not find a reference.

Set all 16 addresses. get_ref_buf() returns the destination buffer for an
entry that is not in use, so the fallback now reads valid memory.

Fixes: e3b5b77e3689 ("media: rkvdec: Add HEVC support for the VDPU383 variant")
Cc: stable@vger.kernel.org
Signed-off-by: Utsav Balar <utsavbalar1231@gmail.com>
---
With v7.4 the clip hung the decoder in 6 of 6 runs without this patch and
played to its end in 6 of 6 runs with it. With next-20261229 and KASAN it
was 3 of 3 and 3 of 3. Both kernels had a few more patches that the board
needs, none of them for the decoder.

Lin Huiyi's "Fix off-by-one in DPB POC setup" limits the loop for the POC
fields to 15 entries and names this loop as the model. The two do not
conflict: the parameter set has 15 POC fields, but there are 16 address
registers.
https://lore.kernel.org/all/tencent_686D20895E59693EE0103399340AD321AC09@qq.com/

Based on media-committers next.

 .../media/platform/rockchip/rkvdec/rkvdec-vdpu383-hevc.c   | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu383-hevc.c b/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu383-hevc.c
index 6223b89e2d91..b194781cc11f 100644
--- a/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu383-hevc.c
+++ b/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu383-hevc.c
@@ -406,8 +406,11 @@ static void config_registers(struct rkvdec_ctx *ctx,
 
 	regs->common.reg016_error_ctrl_set.error_proc_disable = 1;
 
-	/* Set ref pic address & poc */
-	for (i = 0; i < ARRAY_SIZE(dec_params->dpb) - 1; i++) {
+	/*
+	 * Set ref pic address. No picture uses the last entry, but the hardware
+	 * has been seen to read from it when a reference is missing.
+	 */
+	for (i = 0; i < ARRAY_SIZE(dec_params->dpb); i++) {
 		struct vb2_buffer *vb_buf = get_ref_buf(ctx, run, i);
 		dma_addr_t buf_dma;
 
-- 
2.98.0

