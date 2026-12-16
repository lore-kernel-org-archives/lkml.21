Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797411912;
	b=0kjm43q0VXub+3rXzQLgqVJBYhTgjmBtpQSkp58xHzAwgtolpndYO+doLhz7kMZ1Sm/U
	 5u2bTDoJeK9piq2+8XIu4AmnkmAQQD4cSxmrDo0Lsy1NRYaQ1Q/uNDrxLJS1UT9uiNvwX
	 HyEywbFFGbx3TVOdooZzec0zWR8uLnkpjPU/+Wf3V9M7cJFx3MfS2GKow0gOFeOHNwk/3
	 Wgv0G9y0nUl41X01bTF/tQMMqXN1e733zRO/139nDXgQE4zOWqmiGn09diVP26OFSQ5L0
	 jFmvvaE8s/dD9UPk5gG/PdI8EKrC2Wq24FLcJSGkVxJYBdZi9E90esMRlganZx6kcvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411912;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iH6XjuBJB2qbBQJq0wiFWHcSDbVPqq6y+9pDvbRb0CE=;
	b=F5Vzp0A0ElZI+oOQmooPjklG/7r/RDQWOZapFTtO8PxmpPrD8ASvcxjFAFQ4hR9s/y24
	 4ecnnFK+uGZBLmAGFDZ77dsjqf124ReToN9hZFlbPZzZPmj0rC118U7WZw9la+QS86Br0
	 +6DBePGD48+li2YHi7F5N0r2M23rJti6Pi+3SFl2DGB0aW+/LmtVEheUWPOudo2+qrR/5
	 97jbMqs2hcbG3SPbtw/iarVLV+gyUiIJK1snPFwULFQzq0u3PAso0mre0fU3ZO5y11/8P
	 BET6N6x4yEAZjkmCFFFB6Iu8cSMOC4q2+7IKJ23pFLgy7zEDWkvo983/g4GGo18ojoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bxIZmtbp;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4C04606A331
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:05:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4C04606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bxIZmtbp
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so12386055e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:05:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797411910; x=1798016710; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iH6XjuBJB2qbBQJq0wiFWHcSDbVPqq6y+9pDvbRb0CE=;
        b=bxIZmtbpU1IKEYTFe6Dy2apavLsJIJEbWc5wCV8fqHsaB2G3Fh6+JUzYZJzwipayte
         gkAeMcNmoKcVuIZCttv35lPc+TrEqxtjOak3kp3FdBUAwl19P0T8VnBmlNPkY/rxFWej
         JHQIxF6BPmzWv6PfJFdLT2bs+Dhl7JCQacuH8ItLBmR0YoDaTdGBS16GAZzYPLOWZIlY
         2skWHBHgTEAJwYBx4bb+OMk23r3T0eguiebj2mUc09+4A/uMaTKsikIc4W2+uRfZb8Ue
         ArhVN1hXkJMIzdB+NsOXxTh8ttrLqbEjF+eYZ/QiIBpu8jWA9tM7x6X50NRp3Zi7CtUz
         B7TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797411910; x=1798016710;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iH6XjuBJB2qbBQJq0wiFWHcSDbVPqq6y+9pDvbRb0CE=;
        b=0pKQYuef+EURVsqO4Nv7c8BuGwHE8by/hZ40XKMmH+Fwh9Qp7eEkargUq8GwpNqc75
         4F69CZ+rLTszGRRSW05kjsowxA2X1JFe6K7n6ZL99kI6SqGQ3B7vkjk25Helt9MMf4CP
         4f6M2zlxvlD7Ud0bvFnCRcOzsz2Jk3ugbL2IN0I5MKbF6OZZ3El5eZUgwL77KK2gGtRy
         8eJJf9J7f8R1DDuJAk5pNB0hM/ZXMY0vG8aQKwQ5uZsoFuvU5r1cvvCqO//hfRyhIa73
         l2l8pVP8FQkej/u5jxoE9pTrubR01g4uhnUTBLO7TMVjvrKgUuJ0kDurdNCSNL8q6rxn
         Pv8Q==
X-Forwarded-Encrypted: i=1; AL+hErEQ8ELh50DFDTYy0JNP72wnGPSWtMqsF2UHLTgg5W4AOw4NC2f4DXR7cRCGf1T03IDy3FLSkP/YvQmmTKw=@vger.kernel.org
X-Gm-Message-State: AB4q+uElJAUiXn7QM2lD4DLF86nonMkOOtxz7OhJ5OeLjPDUnPvaPtXp
	rX6ocPD6+txJFN0IyUeGYEq/MryxnvWpVgFbpbnYD2MHDgYTaz2XfGxM
X-Gm-Gg: AZFdTZck+7IGAvllC7NK6XuEdVOUiy+b4K7DKjqhRSFRYXm3TmgrkK23TYSWq6A5q6N
	IJ2IDohf4qaHCt1EAC5LZPaqWf/enl+Ni2ENifnfbLfOn2cEy46/5KY+3TKDYxypMU7bWj+wfq0
	cdZeP/4bqadGq5dA1FwUh/H0nm3rYK/mPrte/vapg/R7hAN2bM5auSvE91daQ22QtxqMIDWcFRn
	UP0kbx7BLoaHoec9bJgkGJ20BPmtSZ1S/hgKhhOjV1iGjiJAQBH5jH5TS3MAyld/iZo2Llr8O61
	hVfFH2hoE96YvLNBf8k9jV8Cwx+lVxgzlrJHQjH7wKQIVhZ8SIjYinjctuykICBgBvInsxy3QLm
	dC5agf9T6TmgVGmOSH4UFHhSuBi1HZND3IX5aMud6k8oIsTxAVwM2/FuEeS0oXbwR5ApyD2S15x
	0LP20TgJdEwmldJaHkQhetsOQnyTXq4ix4c7+Dh46XRZR++I6RWSn/zx2kkS9LBOn5HdQabz2mh
	VUho2ixMU7oB47CYL8S/iT8bLKgVi06g3cg7p1UezYQikgFYi/uy0dzPymzNtJJxwBaomWFQIjq
	kOpoIFmQULPSP3W3BhSfWTSoHZjiDAeN22ndUE+imD0k1wZT50uj4tGUo9Zy8xdPJKtFNgnm4Vb
	gFSwVJA==
X-Received: by 2002:a05:600c:3e19:b0:4bd:813f:5583 with SMTP id 5b1f17b1804b1-4bd936c9750mr29083635e9.30.1797411910162;
        Wed, 16 Dec 2026 01:05:10 -0800 (PST)
Received: from angelo-Precision-7550 ([45.139.101.255])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f27bbsm4013218f8f.48.2026.12.16.01.05.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:05:09 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	linux-spi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH 3/4] spi: msc313-qspi: Refuse dual and quad reads the window cannot do
Date: Wed, 16 Dec 2026 10:05:02 +0100
Message-ID: <20261216090503.1033030-4-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216090503.1033030-1-angelo.compagnucci@gmail.com>
References: <20261216090503.1033030-1-angelo.compagnucci@gmail.com>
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

Only the window reads on 2 or 4 lines: the FSP uses one line. But
supports_op() accepts a dual or quad read op without data, which is how
dirmap checks its template, whatever its address length and dummy
bytes. It also accepts one from the address it is given, while the
SPI NOR and SPI NAND cores check a read op at one address and then
send it at any address. When the window is smaller than the address
range, a read past its end then fails with -EOPNOTSUPP, instead of the
core picking a single line read op at probe.

Accept a dual or quad read only when the window can send it, with or
without data, and when the window covers the whole address range. Also
refuse such an op in adjust_op_size() when it does not go through the
window, rather than cutting it to the FSP buffer size.

Fixes: 5e184658110a ("spi: Add MStar/SigmaStar SPI flash controller driver")
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 drivers/spi/spi-msc313-qspi.c | 40 ++++++++++++++++++++++++++---------
 1 file changed, 30 insertions(+), 10 deletions(-)

diff --git a/drivers/spi/spi-msc313-qspi.c b/drivers/spi/spi-msc313-qspi.c
index 8dca04e84f582..0c435f0a9dae2 100644
--- a/drivers/spi/spi-msc313-qspi.c
+++ b/drivers/spi/spi-msc313-qspi.c
@@ -182,21 +182,34 @@ static u64 msc313_qspi_window_end(struct msc313_qspi *qspi,
  * Each CPU access sends a new command, so a read cannot rely on the chip
  * select staying asserted.
  */
-static bool msc313_qspi_is_window_op(struct msc313_qspi *qspi,
-				     const struct spi_mem_op *op)
+static bool msc313_qspi_window_can_send(const struct spi_mem_op *op)
 {
-	if (op->data.dir != SPI_MEM_DATA_IN || !op->data.nbytes)
+	if (op->data.dir != SPI_MEM_DATA_IN)
 		return false;
 
 	if (op->addr.nbytes != 2 && op->addr.nbytes != 3)
 		return false;
 
-	if (op->addr.val >= msc313_qspi_window_end(qspi, op))
-		return false;
-
 	return op->dummy.nbytes == 1;
 }
 
+static bool msc313_qspi_is_window_op(struct msc313_qspi *qspi,
+				     const struct spi_mem_op *op)
+{
+	return op->data.nbytes && msc313_qspi_window_can_send(op) &&
+	       op->addr.val < msc313_qspi_window_end(qspi, op);
+}
+
+/*
+ * Only the window reads on 2 or 4 lines: it must then reach every
+ * address, as the FSP cannot take over past its end.
+ */
+static bool msc313_qspi_window_covers(struct msc313_qspi *qspi,
+				      const struct spi_mem_op *op)
+{
+	return qspi->window_size >= BIT_ULL(8 * op->addr.nbytes);
+}
+
 static void msc313_qspi_update_bits(struct msc313_qspi *qspi,
 				    unsigned int reg, u16 mask, u16 val)
 {
@@ -249,12 +262,19 @@ static bool msc313_qspi_supports_op(struct spi_mem *mem,
 	if (!spi_mem_default_supports_op(mem, op))
 		return false;
 
-	if (msc313_qspi_is_window_op(qspi, op))
+	/* Also for templates with no length, as dirmap checks them */
+	if (op->data.dir == SPI_MEM_DATA_IN && op->data.buswidth != 1) {
+		if (!msc313_qspi_window_can_send(op) ||
+		    !msc313_qspi_window_covers(qspi, op))
+			return false;
+
 		return op->addr.val + op->data.nbytes <=
 		       msc313_qspi_window_end(qspi, op);
+	}
 
-	if (op->data.nbytes && op->data.buswidth != 1)
-		return false;
+	if (msc313_qspi_is_window_op(qspi, op))
+		return op->addr.val + op->data.nbytes <=
+		       msc313_qspi_window_end(qspi, op);
 
 	if (op->data.dir == SPI_MEM_DATA_OUT)
 		return hdr + op->data.nbytes <= FSP_WRITE_MAX;
@@ -278,7 +298,7 @@ static int msc313_qspi_adjust_op_size(struct spi_mem *mem,
 		return 0;
 	}
 
-	if (hdr > FSP_WRITE_MAX ||
+	if (hdr > FSP_WRITE_MAX || op->data.buswidth > 1 ||
 	    (op->data.dir == SPI_MEM_DATA_OUT && hdr == FSP_WRITE_MAX))
 		return -EOPNOTSUPP;
 
-- 
2.53.0

