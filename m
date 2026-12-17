Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797508338;
	b=uPGqZDnb7sJmxM2fPoBYI0M+wUMYJHNcXb058k4vrv1UaNoRMEBDdv+GyY4o4z+cBg9F
	 GgtbM31Kkig4Ftycv+2Ssl92Mu1Au0EPtUTCyRPkT8MxWXSbbpLkRNNHRCYxzsVLgtuJ5
	 JzgKNoJ1AcCEP0HecaenQ3c4okek1qI40MADW2QmerXbNvBTOoJUywbP/f7m5SZL0MGtd
	 tfMtA1vOnJGnRphoiykqpqZlARxQDEK/OvqC7EKgwLIuLzS6k4BHMnw5GJQrfLx1uW9Av
	 gEYM2pFErR6aH84PtwErszPK6Pf0sy7DLARq54kbyXSkNMo5mmLF++wQWmYMQ5vgz8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797508338;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=3wVcGGhlhStcRL0Du6JRzbauPa0XBn2nuhxm5UOT1fg=;
	b=Mi7H9FyLIPzocOlrD0AOci9em7YotOkb6+kUK6aS2H+ETucF5K1glo/iAAHCvMtG/Bjf
	 BPml9mSotd11jIwAzsHdnkrXnkl3edXQEBM0TN2goAQtmFAZa7xOWRnzXR2kZYfXx5ywc
	 g8/Oc8R+iQ+JPTVLdddbty8PJ+ZHUE2delkAICQS6vgYykiJygtdFR8O57ScuUS++1ruJ
	 6CJAOL1UCq3E7qDGX9ZP8fXpqTZD9gWh90LItMav8Y7hxpIgE6tLISQfUzjuLqtaaaYCZ
	 VlDuDTdJW8HOJi+CbYH0su3Mj3bu+BPj05nh6MayMm+aJVq46N2BUSlf487Nzsksciw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=lTicy0Rx;
	arc=none smtp.remote-ip=185.125.188.122
Received: from smtp-relay-internal-0.canonical.com (smtp-relay-internal-0.canonical.com [185.125.188.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CDC5606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:52:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CDC5606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=lTicy0Rx
Received: from mail-lj1-f198.google.com (mail-lj1-f198.google.com [209.85.208.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 56246401D2
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:52:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1797508329;
	bh=3wVcGGhlhStcRL0Du6JRzbauPa0XBn2nuhxm5UOT1fg=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version;
	b=lTicy0RxVKL/fKaeEBMDmAm1GGhLDSRQEIyae4VGehGyioFxry1IfwLtFL5ZwLE1g
	 daNU0NdyrmtGELeXQVGZjDU4ZMtpVo5ryXT1o+StiK8lB4SDR9XJdfPgMK4+8o1eBw
	 tWlZO/uweqJoB1rkDPwXU4p7E65OgHzRKO1tSC84febY1WGIBoN2mgfvvurWrnekfx
	 V1LaqnNbfTTs5za2Eh4fDiQc+bJQo5094qUHAuII8RxsGCtpPlAtDuaqAhGJcdGz8x
	 pQbN9hbXWbf0Od9ai0xdw0lnmaEZEidHO8t2BpTNInrFtrleEIiAVuREFmL8uc8hqU
	 TNAVOd9Da5FGDIpRoXXVlrvun0QJrRroZMszsMZF2zaNy3SXNdBlNA7SpEYR4+tZyB
	 Ep8mXn2cJFzgANXdIpNmpNsZGMoJTc2nZDAZ4pUlm/mR/UWXZZcEQOu9zyZ1AbUdgs
	 uAVYJdLa+V9uO6fX63RzU+BTr204laFY7cc8q/4UTiwrM19QWaG20kOyqb1Wd/IfJ9
	 nk1Dw5gnneFfxKle99mTrzeU/Ws69/17fmd+BWkXcInDpn4RVVIldewcJdmCInGmFQ
	 zL/+qubMvuxCS7+ql9OjrCHhyAwr6tAD5jY3udYB0fVQOx7/zp97LDyczzss5yjRZa
	 BQHNWKQKSbYmX8dy6E32dKYI=
Received: by mail-lj1-f198.google.com with SMTP id 38308e7fff4ca-3b9a89ea8easo2623471fa.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:52:09 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797508328; x=1798113128;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3wVcGGhlhStcRL0Du6JRzbauPa0XBn2nuhxm5UOT1fg=;
        b=fDkPfU6P4XCS6jL5o69sfrM3MyKyvCLsistSeNQqGp24JINcszDy2B3JXvtA9pCmkL
         PfU9eb90Vm3Xe//yjug0AzF4ynu7PgzUBLA4278QueK/QAlFphSm7tBHLYrGWkqtAn0s
         pctdzbA/XPKGb9duUBe4FtAWMjVbay5Ri7d/X8+XdBaOqvnGnuXQxXXLohE+UYBZw2eM
         AeL55Xyc43fOgZxnjZC+cRp9ycjGtj5KHk+pIBREsBittZdFZljPiwt5a6XozzS2CI8L
         c7UZIpuoUTl5MVmODoX/Gu9xnhimuNkQfDvaHvGX1YcIymMu8an5e7XzOXkaf0EtjIz6
         Hxwg==
X-Forwarded-Encrypted: i=1; AL+hErH2/yv9a+MOoPuFrESfffUoqgHMaFvxS0BfGx2GvxLP2mPGB1DJKn12kUA/JDv4I3Um2vvrZgGwEHSq23U=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7FbLnW7weD/j9LCqueW4FkntIQ+0xDAATAGGSunHBIGER9Bqa
	R3/yHBZa/7nYYXkcApr1GhwC7y5ghJGH2Yj1sVdpbL2lo9L9vMk/M8m8TcEbM7sAqqBrh6t/LDE
	AORvuXEdjl9jdZ5l1aRdxnBvsaTotfTwHq/WD/Bctebq0Vje7jrawyRXYobSZWCT8nSEhe9w3L2
	Z5xW+4uw==
X-Gm-Gg: AZFdTZeYLXrPpCXK/qd8QoJRQo2yzRcyJAr2PwKwfRJj2QP/IjOuPPZoQ2xc5w1x5OE
	f0llWxcbn9WkWKf6Yq5BXCFEWuu5a4sMB0MG7QddP3pGtwpcFKdlaEIeNXx9kzngCcSinXw3hta
	0tRak2hAACmPWbA4RsFlsyxUn/GnAGM+alFq0CvqYHiT0hub9nQglZuk3DIJEFW+h4BBAGUZdA9
	xK4jwZY/jP9LzlN2iqvVChUylnSSTfBy56IbAO+pCvqyLtgXta2XqPdStmDcH2UNEFJ7Rmtjisl
	oruC4yGwpL5zRfCSTrRuGTaiAx6pTnTvMtzk86dkzWlqsWlzu3Kg0uwCATrZDqLtdEyaKENJS+c
	i5KqFYPf6Fq/N1UpgfzGTo999gDKy18y4Fua9dzXptfeuzJysFnnjeyh4uE7qEnjJxEt/PjuYCl
	91RC4hDqG0Mmz1igKgHY2ET3bzQKzsyu6uxx/vsgESZrrtXJa5fA6Tovx+HCZCJWdWG3ZMpHanf
	uGOEtM/BWq9
X-Received: by 2002:a05:651c:a32c:b0:3ac:429f:6d99 with SMTP id 38308e7fff4ca-3bba1c52ff7mr4514731fa.2.1797508328635;
        Thu, 17 Dec 2026 03:52:08 -0800 (PST)
X-Received: by 2002:a05:651c:a32c:b0:3ac:429f:6d99 with SMTP id 38308e7fff4ca-3bba1c52ff7mr4514641fa.2.1797508328150;
        Thu, 17 Dec 2026 03:52:08 -0800 (PST)
Received: from localhost ([2001:67c:1560:8007::aac:c3b3])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bc43bd1281sm351711fa.31.2026.12.17.03.52.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 03:52:07 -0800 (PST)
From: Krystian Kaniewski <krystian.kaniewski@canonical.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: Michal Simek <michal.simek@amd.com>,
	Harini T <harini.t@amd.com>,
	Tomas Melin <tomas.melin@vaisala.com>,
	linux-rtc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Krystian Kaniewski <krystian.kaniewski@canonical.com>
Subject: [PATCH] rtc: zynqmp: reprogram an implausible calibration at probe
Date: Thu, 17 Dec 2026 12:52:04 +0100
Message-ID: <20261217115204.3539127-1-krystian.kaniewski@canonical.com>
X-Mailer: git-send-email 2.53.0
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

On boards without an RTC battery, RTC_CALIB_RD holds an arbitrary value
after a cold power-on instead of the reset value 0 given in the Xilinx
RTC driver headers. On KV260, 0x001fffff and 0x001fffbf were read, i.e.
max_tick close to 0xffff. Since commit 07dcc6f9c762 ("rtc: zynqmp: Add
calibration set and get support") probe programs the calibration only
when the register reads 0, so such a value is kept. The RTC then
increments its seconds counter about every 65536 cycles of the 32768 Hz
oscillator instead of every 32768 cycles and runs at about half speed.

Keep a retained calibration only when its max_tick is within 1% of the
nominal value, derived from the rtc clock or the calibration property,
which is far beyond crystal compensation, and program the nominal value
otherwise. A calibration set through set_offset within that range is
still preserved across reboots.

Fixes: 07dcc6f9c762 ("rtc: zynqmp: Add calibration set and get support")
Signed-off-by: Krystian Kaniewski <krystian.kaniewski@canonical.com>
---

Notes:
    Tested on KV260 with this change backported to a 6.8-based kernel: after
    a cold power-on without a battery, probe reported "Invalid calibration
    0x1fffbf, setting 0x7fff" and the RTC advanced 60 s per minute instead
    of 30 s. The mainline version is build-tested only.
    
    The 1% limit is a judgement call: set_offset accepts any max_tick from 1
    to 0xffff, so a deliberate offset beyond 1% would no longer survive a
    reboot. Crystal tolerances are in the ppm range, so 1% leaves a wide
    margin while rejecting the observed values.

 drivers/rtc/rtc-zynqmp.c | 29 +++++++++++++++++++++++++++--
 1 file changed, 27 insertions(+), 2 deletions(-)

diff --git a/drivers/rtc/rtc-zynqmp.c b/drivers/rtc/rtc-zynqmp.c
index 5bcb7536e973..9d063b9c1fa9 100644
--- a/drivers/rtc/rtc-zynqmp.c
+++ b/drivers/rtc/rtc-zynqmp.c
@@ -44,6 +44,8 @@
 #define RTC_FR_MASK		0xF0000
 #define RTC_FR_MAX_TICKS	16
 #define RTC_PPB			1000000000
+/* A retained max_tick may differ from the nominal one by up to 1% */
+#define RTC_CALIB_TOLERANCE_DIV	100
 
 struct xlnx_rtc_dev {
 	struct rtc_device	*rtc;
@@ -273,6 +275,23 @@ static irqreturn_t xlnx_rtc_interrupt(int irq, void *id)
 	return IRQ_HANDLED;
 }
 
+/*
+ * The calibration register is kept across reboots and, with a battery, across
+ * power cycles, so a value set through set_offset survives. Without a battery
+ * it can come up with an arbitrary value instead of the reset value 0. Keep a
+ * retained value only if its max_tick is close to the nominal value.
+ */
+static bool xlnx_rtc_calib_valid(struct xlnx_rtc_dev *xrtcdev, u32 calibval)
+{
+	int max_tick = calibval & RTC_TICK_MASK;
+	int freq = xrtcdev->freq;
+
+	if (calibval & ~RTC_CALIB_MASK)
+		return false;
+
+	return abs(max_tick - freq) <= freq / RTC_CALIB_TOLERANCE_DIV;
+}
+
 static int xlnx_rtc_probe(struct platform_device *pdev)
 {
 	struct xlnx_rtc_dev *xrtcdev;
@@ -280,6 +299,7 @@ static int xlnx_rtc_probe(struct platform_device *pdev)
 	u32 pending_alrm_irq;
 	u32 current_time;
 	u32 alarm_time;
+	u32 calibval;
 	int ret;
 
 	xrtcdev = devm_kzalloc(&pdev->dev, sizeof(*xrtcdev), GFP_KERNEL);
@@ -352,9 +372,14 @@ static int xlnx_rtc_probe(struct platform_device *pdev)
 		return -EINVAL;
 	}
 
-	ret = readl(xrtcdev->reg_base + RTC_CALIB_RD);
-	if (!ret)
+	calibval = readl(xrtcdev->reg_base + RTC_CALIB_RD);
+	if (!xlnx_rtc_calib_valid(xrtcdev, calibval)) {
+		if (calibval)
+			dev_warn(&pdev->dev,
+				 "Invalid calibration 0x%x, setting 0x%x\n",
+				 calibval, xrtcdev->freq);
 		writel(xrtcdev->freq, (xrtcdev->reg_base + RTC_CALIB_WR));
+	}
 
 	xlnx_init_rtc(xrtcdev);
 

base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
-- 
2.53.0

