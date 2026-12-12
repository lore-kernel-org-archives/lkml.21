Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065506;
	b=AuSqNgV2tCrzjc/8ONTDfMOHTOL5WpNnoGEAkNZqyZsHXZkiIW23UFB2m0EzIlWasZm7
	 fMKTcLzGKS8DxYZhrkFKl5A907AH6Visn4XZIYBPv9BvZJTIk5pZgC2VNiDF3Wcp639UM
	 xVzgYmKQOwmv6EJKXWEBtGir7zonUDdA/oaFAZHGIdY+huT7xkBzTMahcEC4qvUVrCos9
	 7alRLiF9fo3+8zpgmAZNSVHFmzmHuX5ituuWSVom/vDCyNVnl2eIe3CNXXUWIfeSJBUl3
	 L0cDEh61b8nJPwG7yN4dKGqEJlnNvqjqKzXq2DfMw8WD5jiO24GQZ218imKczpCJ6Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065506;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pslJ9urWmV2BL4WSe7wwadVZBor2Dx4BVqA3zgXWWcM=;
	b=npXbZHD93BC5HocuvdhdB2hruo3y0x0rnGqmLqNyOpB+SPAbxTDvKHgTX61DxLhcvw/e
	 /cTIHi81oO0f3LFXiqOuhhj8zxa2Bmhf2K82dhKn/K7EzT6q4FxcdmegcCWrgzI7Zk7w8
	 SbughWRSk9/wivpuKI9+o07WqY+2mQfszbqzFiPoPPQq+tn6ElD3ABrdoQjujTD85Zs9o
	 r9MKdBhf7E1UXAA73Vj93xg7PFkmDGpKm4Yn0rYnlU821+BDj0gE8i9Mc30tiyEONTc9a
	 6eDhs3BheQVIzcEurH5FVy9leQh4l9T9+vvR/lwniZ1ZQSiKSHIcdq6OSFELFYZEYhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hBhC2d5h;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16B38606A338
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 08:51:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16B38606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hBhC2d5h
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f0426a65e0so9795745ad.3
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 00:51:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797065505; x=1797670305; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pslJ9urWmV2BL4WSe7wwadVZBor2Dx4BVqA3zgXWWcM=;
        b=hBhC2d5hOIhQVjMXGn2oqTSn7NEti7Lj5Z8nkSz3gnadBAZBuUIgEy7wd7bAiAXSq9
         YJAtn5icN0kKGyZSA1eAhSs+yCJkW9TkOGbk/cAc62zWrYNesTnInWQtqnQClQtgfpTd
         OQETkwTwk2xX/tYLfnZra4XJICwevkIHB3uWJpiyC4+hoRvuoKvw65yPnkiZAh14ZMZy
         8mWijV4VZ0JN8VJZrlfXozTqgiMLw2PLNfAslYLHfXuIXeqbSeTJ6oM7NT3VNNz0h2O0
         Wjdx5YyYG+p8L4wwpGxHqYfOid92V9671NRMvHR8ppLNlJs/h2zSyF7VtdzX52kPR980
         ok8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797065505; x=1797670305;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pslJ9urWmV2BL4WSe7wwadVZBor2Dx4BVqA3zgXWWcM=;
        b=Cjs2ar+uGXjyR7HBLLyAkSh3dyWzjMNNsUHgUwbmW4G2wIIChhCuSY47Rj89hITzkn
         dnxajN//jI1H1ulwwS2lhveyfHJ4EtX9INEcl5TAYjt27E6mYWSf0sijSdFQ90oHyiRh
         nLZ+Bxwpw/wGHuS+NmtUKMBGBeAvM7NsitO5i0wofvr1BgwVgGyRNYvE/i02KmxSOKmt
         uMIMl14ipa5P63YSq1iEfgYPgzhv2ZLfvjBdoNI9vzOyyEzhDyG1hf6OcYM0V7g3Zn5D
         dU554ELpe8kLQ5UEdSDR+mIUuTTPoJj9jwG/TkOB7q5QEZ7bKKgksMRd8V/40V4L4/Tt
         VH7Q==
X-Forwarded-Encrypted: i=1; AL+hErGOvRvu3uFIoFU0j+QJ528RYAYYZBJI8mhf87/TxvmNB6uTnbzIchKINB1pO1yUK6EWIHrhzgJn/DNuMCc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZuLrXpmKmUtXhIlY5Ir/ytW/yirLZ0EAGtBfhGvzJY07XM3uW
	PSg2APaTcOKm+YgCE/JtRbS3quP2HS6RFWFR/0X73bNdjgKEqxupr9GU
X-Gm-Gg: AZFdTZdGicSsPuZExRj6kdqfRBLTE+G6Tlmyp2Hfr0d5JNmt9AusB7rCiq2tBaR30j1
	ZjvDnQGkQ4Jwmm6svAX4PPDHht/0DQVMxpuDDAzaagdl1mozkyU6cCZ4pLfExBXczxwPYgk4tMb
	rN5faaEKA7xoJDXE1xToHlXrneUuiKsqgargjk0oM9Srto4PB/dJsELb5GULDQh+4k3cgM9qs4B
	WLOdmbgh2K2CRV7PwkxUHnJdShaSoYEYc6D+laiX+hwYzPROVEBWVzL0ygf2z3ndk93IE6yaPG6
	NoForLEr8frceTKhodiuQlteaLLqvbBt2y+d6ikUAGw9bC9ddNOw0k4nwl0W8bbUo+zMxnceRME
	NMH9ATCLvbuM9zmuYuHTM91h7fCD3xrhIwR9RJ9fK0HXqGL+bKDchhBzTF1WI2CROV4IIzewbU0
	pyJlptVc1OyWKwL0IAx6fo/N/3MUeMRF2Wi0VjZDhDFZh37E4SCFUIbXqabHwisP2ARVzLZyL5V
	LuNuKx0c3tiSoi2ylAIGfmo5WuigXznG4APw8+gmlB7NLys58rgEAygS6s7guH0z7x5zW0wTy/5
	Uay8dxEE3P12U0/pPYlznaNLLSHGq4e0eWso/qyQQbwDNp7iXwAXEA1OKX3Lt4Q=
X-Received: by 2002:a17:902:f609:b0:2f1:8fcd:80d5 with SMTP id d9443c01a7336-2f49f38930fmr8887115ad.2.1797065505411;
        Sat, 12 Dec 2026 00:51:45 -0800 (PST)
Received: from shan-YTG-XXX.. ([23.151.104.235])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4ad4943ffsm1806125ad.6.2026.12.12.00.51.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 00:51:44 -0800 (PST)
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
Subject: [PATCH 2/3] mfd: hi6421-spmi-pmic: Use raw spinlock for regmap
Date: Sat, 12 Dec 2026 16:51:17 +0800
Message-ID: <20261212085118.67875-3-shanshanzhang711@gmail.com>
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

The Hi6421v600 PMIC IRQ chip callbacks are invoked from genirq with the
interrupt descriptor raw spinlock held.  They perform read-modify-write
operations through the PMIC regmap, whose fast_io lock is a plain
spinlock_t.  On PREEMPT_RT that lock can sleep, so masking or unmasking
an IRQ from these callbacks is invalid.

Use a raw regmap lock so the atomic IRQ-chip path can safely serialize
register access.  The child IRQ driver is updated separately; the SPMI
controller transfer lock is made raw first to preserve an atomic-safe
lock hierarchy.

Fixes: 9bd9e0de1cf5 ("mfd: hi6421-spmi-pmic: move driver from staging")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
 drivers/mfd/hi6421-spmi-pmic.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/mfd/hi6421-spmi-pmic.c b/drivers/mfd/hi6421-spmi-pmic.c
index c9c0c3d7011f..c8ed288d52a0 100644
--- a/drivers/mfd/hi6421-spmi-pmic.c
+++ b/drivers/mfd/hi6421-spmi-pmic.c
@@ -23,7 +23,8 @@ static const struct regmap_config regmap_config = {
 	.reg_bits	= 16,
 	.val_bits	= BITS_PER_BYTE,
 	.max_register	= 0xffff,
-	.fast_io	= true
+	.fast_io	= true,
+	.use_raw_spinlock = true,
 };
 
 static int hi6421_spmi_pmic_probe(struct spmi_device *sdev)
-- 
2.43.0

