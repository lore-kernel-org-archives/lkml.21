Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.228.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418840;
	b=l345HHRALBnGeXD7PTTYMcIU14frs9BILtiaowR8B1KaX/BEWGUoPxYU3KTlpuZHxWoV
	 0dzMZJr0DYzd1TZHGqfFAfK3zHma98orotxUCgNyb+6NYG1P+ktkNDLxsSlFDLmoPqLIe
	 de6JXEtae4qayVjr7goYNh+1IggwUO8slC0F4WNvTr8BZkKJSPERyGknnY0flbF3fOGrs
	 aI1cFLUOnv+Oi+06CiPVREoSKXro6GUsowSX40mDUxl0XId2XRmVnJqvIj7mr84rw9bAc
	 r0kBGnQ/79AG6S5aTp+Dz6h4ppDac/knbZXYe1jaUGsSEpIgOO17e/QboOcDT5/lVAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418840;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/sewwnVx9bayrQWuORGchRsICpDsJ14wu2H0AzKRaBw=;
	b=lPGxKI9HYar3ujpjtAm2HWRU27ciCPwMRjCGca8IyuvF+4WRiuiGAwZh4bbQ1f6rX21O
	 Ls4IfFH6RU+cXDmSy2Tu242iMlfXYkwIiNiqWNo0pkT7DI85kbgx/2yi9W4Ty1Sm9jgIY
	 rbhYJZnsdL8JE8Q6MxvH3kEMw/FaV5TrN/DJx60rGbUy930Llq4Y+k1ZbNChao6fa7tNp
	 mlPWZiaYxSqacvtaDHEdSPaNKXvveWyYSqlLK5MKAoe6MBsza3SOtRo9Nvijn5TZtHCrm
	 K5yg/FSsXSCbcBvqeek4wZ1lgwdsWntHL0YESXWkGUdQUpqlUzX3vt69VYp66JyHOnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OT7Xjtww;
	arc=none smtp.remote-ip=74.125.228.137
Received: from mail-ej2-f9.google.com (mail-ej2-f9.google.com [74.125.228.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6628C606A329
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:00:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6628C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OT7Xjtww
Received: by mail-ej2-f9.google.com with SMTP id a640c23a62f3a-c559627ebd6so95198866b.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:00:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797418839; x=1798023639; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/sewwnVx9bayrQWuORGchRsICpDsJ14wu2H0AzKRaBw=;
        b=OT7XjtwwY/Aa2TSWud1Z5DgQmUBg+0FONwmXztNro65/2OiFBfAODjnt2r0Cim5xy8
         yEB34+5UC7ew4FBuAdYfK/v6Ix+z/kRXxEtyNx2L19cHDpTZynMxflxO0IFcr29XLbao
         56nbD9TERAMszrW0ngrOvT7sJSoB71mJw8GmMtNxJe3np++nJPduJtI5vrUdyJIH9yIV
         AwjWdX/eLljyQxn0n43pHrqJHKQQv2KQckyWvqEgdalYLX0T9sw7JRV0K1+hERUgEXQq
         6BZPf7z50J5W3puDAcOxgJzYKAeRxqzWJ6pPcPQBcAXNgLORB7qP+G6Y7LP8dBlhyRwG
         02cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418839; x=1798023639;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/sewwnVx9bayrQWuORGchRsICpDsJ14wu2H0AzKRaBw=;
        b=CInvzF383QFJSi48Xxx4kLl0ELcyVixBkf7QRZN20fzAZl3TlZNn4P0YYUFNUbAdqc
         p9dxjZWoCZCnZhAS9l75ceFlVH5Lqfb82eZH01UiwN+hJyHYINa4IaDZh5+Toz3zTVHu
         hJGG2nhtx+D5eE2huMAXA2rLV6Mdv9QB+wYc821zaGuBC2gOfY0w4lmZ1NIxYKZZv1q5
         qzfadyqg7xNAA3teJQOZWRquJd5BzKzCBOeTiP9IhzbhCQBw7j+ZYr399FFP9ToeE3Ze
         mte4886ct5Wjy5/uOhmvUkbXqcCL32H/U0uJUv3aOIlXNc13pl1ySHaHfbQko6RFmnvm
         JhNA==
X-Forwarded-Encrypted: i=1; AL+hErHScWvvwwe8xGrjXV0N0W7OKXhR440dJe+XC4TsNB3DP/uX5Q/oBJ3xVDBk32KkdLN40gaPefE8ucrVAaI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRp0dzW4VOxFCFezjPok1qCgyL7boaxyumjZlx9v7+c4fIxhdl
	KxJ6zO2GTPX1EoYsLtjiKhgarg1+oZhCOoKcYA9xOnPT0MZBkqOZeL/V
X-Gm-Gg: AZFdTZd3yiS5lbgxBCQNtU9zM9EQR9qSkJ4l6YUUwtXT6GbnvONCLxDx5wd0Q4WKryE
	Idlhhc7s8McNBof6MoqJHjkwOB+JagLc9ebSMM0xP9IHMiO5OqCpycTlvy+xrh5aEqls1JWmN9s
	pP2D7BeaUrEoX/DHNuv9IWQpoXJYDPepXDPo8ObyIK5ExDNQi/KZtQLLV0p4qI44eu5EOksG0sV
	YLz7JxfPPLOtXcJ742xbE3vRl0ADjdid8SI6/NjmB1UskaEeTxxLM9fSuh3ADhzGjC+l77h/U8c
	UQEDPn5D2H7T0d9DKsYqz12YrK3pBs6W8zz/HGTltNnjbtmSB5KN1zHHNGtlxQ3DrTV9vZgJSTE
	fUMXjbbs6eVFAklhY4BR8oTdG4VnP6o4+JRQBhnD4DP9/4aAFO4HjvBu1WDb62dl75AYBESih5+
	KO+1wx4sg/TREAcGZ5mvZO0l7wcPz9zFWLz8RJzVLJ2/J2n0G7c3et0qJ8GksTKN/qYNiDJ4LJE
	8apMZj/yfI/aDzsdK4gtTUK1/qPu6vYmwxLMXo+POb3gFWAbB6HJ4ofTTUsfDVZtUEQv/euGnWf
	GPiZThBHhcLyB+PhCxDSkBe384GRvQ7DJocqm+BeLEPGZm6Ud8HSpDek5Y52ESQw8EqwSVtaIm9
	dr3jSIdQHCggF0XRDmOisPRZsQ1dxHywy78CJbycMoGGoazioKK/YiRZyqotFysVeSDyzNFu6b1
	KY
X-Received: by 2002:a17:907:843:b0:c55:5de2:9e3f with SMTP id a640c23a62f3a-c566e443f92mr226460266b.17.1797418838449;
        Wed, 16 Dec 2026 03:00:38 -0800 (PST)
Received: from thi-server.fritz.box (dslb-092-076-092-047.092.076.pools.vodafone-ip.de. [92.76.92.47])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef5ec3sm69020966b.73.2026.12.16.03.00.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:00:37 -0800 (PST)
From: Thilo Zirnstein <thi.zirnstein@gmail.com>
To: michal.simek@amd.com,
	andi.shyti@kernel.org
Cc: linux-arm-kernel@lists.infradead.org,
	linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Thilo Zirnstein <thi.zirnstein@gmail.com>,
	Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
Subject: [PATCH v5 1/2] i2c: i2c-xiic: fix clearing of bnb irq
Date: Wed, 16 Dec 2026 12:00:31 +0100
Message-ID: <20261216110032.351321-2-thi.zirnstein@gmail.com>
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

Add a function to clear the bnb bit. It waits until all preconditions
are met before clearing the bit, or times out. The maximum timeout
is set to the minimum I2C start-condition hold time in standard mode,
which is the upper bound for when the bnb bit should become set.

Reviewed-by: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
Signed-off-by: Thilo Zirnstein <thi.zirnstein@gmail.com>
---
 drivers/i2c/busses/i2c-xiic.c | 40 ++++++++++++++++++++++++++++-------
 1 file changed, 32 insertions(+), 8 deletions(-)

diff --git a/drivers/i2c/busses/i2c-xiic.c b/drivers/i2c/busses/i2c-xiic.c
index ab7916745ad3..6f4128e3d1ae 100644
--- a/drivers/i2c/busses/i2c-xiic.c
+++ b/drivers/i2c/busses/i2c-xiic.c
@@ -233,6 +233,8 @@ static const struct timing_regs timing_reg_values[] = {
 #define XIIC_RESET_MASK             0xAUL
 
 #define XIIC_PM_TIMEOUT		1000	/* ms */
+/* timeout waiting for bus busy */
+#define XIIC_BB_TIMEOUT_US	4
 /* timeout waiting for the controller to respond */
 #define XIIC_I2C_TIMEOUT	(msecs_to_jiffies(1000))
 /* timeout waiting for the controller finish transfers */
@@ -394,6 +396,30 @@ static int xiic_wait_tx_empty(struct xiic_i2c *i2c)
 	return 0;
 }
 
+static void xiic_clear_en_bnb(struct xiic_i2c *i2c)
+{
+	u8 sr = 0, isr = 0;
+	int ret;
+
+	isr = xiic_getreg8(i2c, XIIC_IISR_OFFSET);
+	if (!(isr & XIIC_INTR_BNB_MASK)) {
+		xiic_irq_en(i2c, XIIC_INTR_BNB_MASK);
+		return;
+	}
+
+	ret = read_poll_timeout_atomic(xiic_getreg8, sr,
+			sr & XIIC_SR_BUS_BUSY_MASK, 1, XIIC_BB_TIMEOUT_US, 0,
+			i2c, XIIC_SR_REG_OFFSET);
+
+	if (ret) {
+		dev_err(i2c->dev, "Failed to clear bnb\n");
+		return;
+	}
+
+	xiic_setreg8(i2c, XIIC_IISR_OFFSET, XIIC_INTR_BNB_MASK);
+	xiic_irq_en(i2c, XIIC_INTR_BNB_MASK);
+}
+
 /**
  * xiic_setclk - Sets the configured clock rate
  * @i2c: Pointer to the xiic device structure
@@ -883,9 +909,6 @@ static irqreturn_t xiic_process(int irq, void *dev_id)
 	}
 
 	if (pend & XIIC_INTR_BNB_MASK) {
-		/* IIC bus has transitioned to not busy */
-		clr |= XIIC_INTR_BNB_MASK;
-
 		/* The bus is not busy, disable BusNotBusy interrupt */
 		xiic_irq_dis(i2c, XIIC_INTR_BNB_MASK);
 
@@ -1030,7 +1053,7 @@ static void xiic_start_recv(struct xiic_i2c *i2c)
 
 		xiic_setreg16(i2c, XIIC_DTR_REG_OFFSET, val);
 
-		xiic_irq_clr_en(i2c, XIIC_INTR_BNB_MASK);
+		xiic_clear_en_bnb(i2c);
 	} else {
 		/*
 		 * If previous message is Tx, make sure that Tx FIFO is empty
@@ -1097,7 +1120,7 @@ static void xiic_start_recv(struct xiic_i2c *i2c)
 
 	if (i2c->nmsgs == 1)
 		/* very last, enable bus not busy as well */
-		xiic_irq_clr_en(i2c, XIIC_INTR_BNB_MASK);
+		xiic_clear_en_bnb(i2c);
 
 	/* the message is tx:ed */
 	i2c->tx_pos = msg->len;
@@ -1181,11 +1204,11 @@ static void xiic_start_send(struct xiic_i2c *i2c)
 		/* Clear any pending Tx empty, Tx Error and then enable them */
 		xiic_irq_clr_en(i2c, XIIC_INTR_TX_EMPTY_MASK |
 				XIIC_INTR_TX_ERROR_MASK |
-				XIIC_INTR_BNB_MASK |
 				((i2c->nmsgs > 1 || xiic_tx_space(i2c)) ?
 				XIIC_INTR_TX_HALF_MASK : 0));
 
 		xiic_fill_tx_fifo(i2c);
+		xiic_clear_en_bnb(i2c);
 	} else {
 		/*
 		 * If previous message is Tx, make sure that Tx FIFO is empty
@@ -1227,8 +1250,9 @@ static void xiic_start_send(struct xiic_i2c *i2c)
 
 		/* Clear any pending Tx empty, Tx Error and then enable them */
 		xiic_irq_clr_en(i2c, XIIC_INTR_TX_EMPTY_MASK |
-				XIIC_INTR_TX_ERROR_MASK |
-				XIIC_INTR_BNB_MASK);
+				XIIC_INTR_TX_ERROR_MASK);
+
+		xiic_clear_en_bnb(i2c);
 	}
 
 	i2c->prev_msg_tx = true;
-- 
2.43.0

