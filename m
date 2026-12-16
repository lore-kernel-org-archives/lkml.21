Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.228.74
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418842;
	b=abosqwWGKrzlq+LfEIJLyyU4sVgxtNyayQQl4Ru/93y8rVBRKQm4oGBRO7KLwR97wWdX
	 zvvuyDXYmWQI3EKSck054RQUCtUagDBVHt7IDOHLwKaS/zsMGOTlD4kYrk6vsetFFkvRQ
	 uvT4k/SMQRphvHDYuVzsbbpyqW/+HoHFBPblLr3bUEthAmCZmwZ1d1B0e5l+t/xzeu3X/
	 PQ9bC8mNfJ1XrcAxM1c+BigGEQBDpgM1zUqZDcZWS4JnioU2buhnNtcxwG8tSOxym4+FE
	 DtakUnQA7j46EWu7iIYKRjyDHkkpmeLkp4CPEOIkI3okcg4rPPAe1xgmE2krOfOkCVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418842;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Hk5xPHp5Z2SCerOUGU3hNhPUlMFd1QCeqgOt9DmPlTg=;
	b=ksePeI/wPBJxQoioRMX/Rj0Fd2dXAGDXe3FjSHqT9aDaRy31toZDhOa0M9/H34bykNG8
	 fvZxS0PNw/Vgx50MxenFNVvmJaf0aFEjSYuqGKR/cfKcpx2JpJky+24q8IgH5ZYU0QgX9
	 4u5P3OjqVH3pUuKh6KnCPP0qUldJxkxe9FsJnHNU9ArALUTO0PpY7PRbQ2xEdwJ5XO9wQ
	 sLUJ0au2LwEcjSejeiYeOK1bKkXex/vhTHEHZ/6q8bgscNQCZcZcWyLJ/ANYtDOSo/ZrU
	 cscEAjB6RWNejqbUb3DvAvGXWE3nx9XELh8E3CkOadlc7QxSOT446hSFYoxioXGDeGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZnjBIQdp;
	arc=none smtp.remote-ip=74.125.228.74
Received: from mail-ed2-f10.google.com (mail-ed2-f10.google.com [74.125.228.74])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3651606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:00:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3651606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZnjBIQdp
Received: by mail-ed2-f10.google.com with SMTP id 4fb4d7f45d1cf-6b85f086202so1032227a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:00:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797418840; x=1798023640; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hk5xPHp5Z2SCerOUGU3hNhPUlMFd1QCeqgOt9DmPlTg=;
        b=ZnjBIQdpMy8ys13bhk+PKEkezk8d1x/xJ5GVvB36k+ziuzXQRoFxfbdwdOTX5NeqTS
         4W8CJsUV3gAIpUec2z6tcX1Oz8XgYAzmOBJ/z4CxdTxwQCoVxB44HCvP2rFnffAryDLI
         HUFB/EBlLus5FVtrq6ihWpqwDloHjuoO80dJ5zWo6XqW+xrhmuJjWTOp7lO5H45Gqa8I
         GbGc5xUQlmIvkSjT8lA4NG2T3mHl60MM98Gzg+oV3JWeP/hLMSGM0UESvJT4SQtuYm2q
         hIZte3hxNCougq6uVMjzrws2z3givHziK2LMgv9X8k29yfnF2gFyYUAqWSTlQOxE9vMl
         6FDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418840; x=1798023640;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Hk5xPHp5Z2SCerOUGU3hNhPUlMFd1QCeqgOt9DmPlTg=;
        b=Iif2+1pK8iy5etNZU9HIUB21sgxAFjroMTic6TJ71OeWgx7Q2BKVV7E5q9WItfJzxP
         XJJaMgpEhdWucncWYbvLCFCsQ5VGA88g9bOQsRNDkscgf5QYQRB1rDW0/vyqKvpO954j
         1STDUIkfaAxuS4qqh/4rDvwg9Pau9EotK8sjjQzwlTo5ph5l30FwlFSxF+6EtE+Q1Lno
         dz/zO2ZOWu7KkfmxSDJtgwcivC4J+5/5L1JWZQE3F4fyDlmTAM4UrKFcxGBfNDOiYmgB
         tAbyohgp56fTCUAcQCktDM6kZSLMOdvGtxKC4j0nZvX3JPIUHktfwQcFYa3k8bShj4Gk
         1dtw==
X-Forwarded-Encrypted: i=1; AL+hErGMuvSUkvHSKQVszAYj0M+Vj4AvQGBSzemPzW9eIs2l89CKhDLn7Hx/hNf2WDdh5dfyBe6T5cVcLdHrwUY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGL5ghmmGO0p5nMjwhEEtolwPC0K+s62ItHuhAnuJYAENJEbCuj
	XtBOKCR2u81jL4vhr5QJSeLu3E0nQpZdrgD5dfZ7YzLH080TNQxnnRWx
X-Gm-Gg: AZFdTZeFH+QldWU6gcu+hDKWFO3v7iFyfRWjYrtShbLo/5Xj2FLv0zTQbsA7VUyaHLg
	1wfgIbNJrBFBhCZJ+j9gF1f7dO+34s4KrlYh3mhW/VJ8ZTKkn7OnPONhzmqKUaht/ib4b52juME
	KSJ0ohXNSDOKC40Hv8pP2kpZOUr8ALR0lXIFA1EPtGstc0zxB9gzeeow+iwdg5K04j1ufBnW7yx
	NS4HYsXOXtirJ6IXitg33wb3vOE2J0wpKVS/Y8U3kisDQMas9c15vQYJRQjIz/yN2r7lkKJVzSQ
	7ovTnKETG3x2uQLDPjPva6KOxc/9ajvBVFR3xypL51o84XDsS5TBv1fKt0+bRRddsfBPciMspxC
	TtJH0sWqI2A1a82Xo+qLZuje5NVr+jSO5c2aIHzkFJb9DGciGVOo3FHOotmYfdTglmbOd87mJPg
	NB3EUy27p1ctF0RDvxFzir3Qmpi9SsISsuq2yhVZNQWdTQ6tJ1/S9F30vQ8fD0YrqqW0LL1OITq
	IbEb2+4yNfsWUy7eunM+CyjJgdPkRiyxbw86A6IVeqxIAKax8OsZScIkBRAjq99m08K3Js5dBOy
	z2Kb3DOPR+lrDbso7VBJAj77Mi87KkxX4mUNJAIPHVi2M/fvdYROobPm4iRSPRQ/plnhJPtXyVd
	isut4U6eWy9ty0w6jZOFFQ5dLiQLho1IfzjDKEpXqhZqM/qLDBTkgAAqAwx3Op8AOG2PWzGaK9e
	r1AqqHnjmYTZmYWzX7ema8Lg==
X-Received: by 2002:a17:907:661c:b0:c52:7015:5e88 with SMTP id a640c23a62f3a-c5675167f50mr128720166b.33.1797418839945;
        Wed, 16 Dec 2026 03:00:39 -0800 (PST)
Received: from thi-server.fritz.box (dslb-092-076-092-047.092.076.pools.vodafone-ip.de. [92.76.92.47])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef5ec3sm69020966b.73.2026.12.16.03.00.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:00:39 -0800 (PST)
From: Thilo Zirnstein <thi.zirnstein@gmail.com>
To: michal.simek@amd.com,
	andi.shyti@kernel.org
Cc: linux-arm-kernel@lists.infradead.org,
	linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Thilo Zirnstein <thi.zirnstein@gmail.com>,
	Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
Subject: [PATCH v5 2/2] i2c: i2c-xiic: fix waiting/clearing while atomic
Date: Wed, 16 Dec 2026 12:00:32 +0100
Message-ID: <20261216110032.351321-3-thi.zirnstein@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216110032.351321-1-thi.zirnstein@gmail.com>
References: <20261216110032.351321-1-thi.zirnstein@gmail.com>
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

Use non jiffies based waiting functions,
if in atomic context.

Reviewed-by: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
Acked-by: Michal Simek <michal.simek@amd.com>
Suggested-by: Andi Shyti <andi.shyti@kernel.org>
Signed-off-by: Thilo Zirnstein <thi.zirnstein@gmail.com>
---
 drivers/i2c/busses/i2c-xiic.c | 30 +++++++++++++++++++++++++-----
 1 file changed, 25 insertions(+), 5 deletions(-)

diff --git a/drivers/i2c/busses/i2c-xiic.c b/drivers/i2c/busses/i2c-xiic.c
index 6f4128e3d1ae..58c4ce8900c9 100644
--- a/drivers/i2c/busses/i2c-xiic.c
+++ b/drivers/i2c/busses/i2c-xiic.c
@@ -237,6 +237,8 @@ static const struct timing_regs timing_reg_values[] = {
 #define XIIC_BB_TIMEOUT_US	4
 /* timeout waiting for the controller to respond */
 #define XIIC_I2C_TIMEOUT	(msecs_to_jiffies(1000))
+/* timeout waiting for the controller to respond in micro seconds */
+#define XIIC_I2C_TIMEOUT_US	1000000
 /* timeout waiting for the controller finish transfers */
 #define XIIC_XFER_TIMEOUT	(msecs_to_jiffies(10000))
 /* timeout waiting for the controller finish transfers in micro seconds */
@@ -359,16 +361,28 @@ static inline void xiic_irq_clr_en(struct xiic_i2c *i2c, u32 mask)
 	xiic_irq_en(i2c, mask);
 }
 
+static int xiic_poll_rx_empty(struct xiic_i2c *i2c)
+{
+	if (xiic_getreg8(i2c, XIIC_SR_REG_OFFSET) &
+	    XIIC_SR_RX_FIFO_EMPTY_MASK)
+		return 1;
+
+	xiic_getreg8(i2c, XIIC_DRR_REG_OFFSET);
+	return 0;
+}
+
 static int xiic_clear_rx_fifo(struct xiic_i2c *i2c)
 {
-	u8 sr;
+	int rx_empty;
 	unsigned long timeout;
 
+	if (i2c->atomic)
+		return read_poll_timeout_atomic(xiic_poll_rx_empty,
+				rx_empty, rx_empty, 10, XIIC_I2C_TIMEOUT_US,
+				0, i2c);
+
 	timeout = jiffies + XIIC_I2C_TIMEOUT;
-	for (sr = xiic_getreg8(i2c, XIIC_SR_REG_OFFSET);
-		!(sr & XIIC_SR_RX_FIFO_EMPTY_MASK);
-		sr = xiic_getreg8(i2c, XIIC_SR_REG_OFFSET)) {
-		xiic_getreg8(i2c, XIIC_DRR_REG_OFFSET);
+	while (!xiic_poll_rx_empty(i2c)) {
 		if (time_after(jiffies, timeout)) {
 			dev_err(i2c->dev, "Failed to clear rx fifo\n");
 			return -ETIMEDOUT;
@@ -383,6 +397,12 @@ static int xiic_wait_tx_empty(struct xiic_i2c *i2c)
 	u8 isr;
 	unsigned long timeout;
 
+	if (i2c->atomic)
+		return read_poll_timeout_atomic(xiic_getreg32, isr,
+				isr & XIIC_INTR_TX_EMPTY_MASK, 10,
+				XIIC_I2C_TIMEOUT_US, 0, i2c,
+				XIIC_IISR_OFFSET);
+
 	timeout = jiffies + XIIC_I2C_TIMEOUT;
 	for (isr = xiic_getreg32(i2c, XIIC_IISR_OFFSET);
 		!(isr & XIIC_INTR_TX_EMPTY_MASK);
-- 
2.43.0

