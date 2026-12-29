Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798576000;
	b=CM2qRqHwTezz+BzX+TZaQL3BWdme2LMiG9NvNrjJOz456Ie0cj6Q71JwgkUABvIOYMlH
	 PyIydcTJ04lzFmOxlWaXsY4a+vJr0wtwjOQtBT8rkZfxaPDgPo3OJ7uUJAGSgy433ZyuB
	 Pb+k5HAZuzj00kmz3s+QrvVUWae8FhCDz/XQfL9vurO7CyRvdfeZJPYwD71/7gks2ptvR
	 M7r0usC4D/W3jAPUZ6fcjW/mE98ELlW9O5RqVW+Wlz1SZ1X5yanzZge14QeAL1Wthb72u
	 Bco1eMA5DOWH/BFGfJc62yGozAMEHT0YhJZKr2tkSgYzvdaG6EkNBW6QMnr1PJcvRAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798576000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=H7Qqlq1nvG5GiTgbEiwAdS2HD1NKhBS0E5Mmlrx8NsU=;
	b=dzR2GUGigC4pWJZRsIEyQORSmUNL92SSjzl23zO5NgHq/Fo9U8lk576tE04pwW9upBUd
	 w8UUzivIca8xuh8xPecH8fDjcot50C8UDYCKG0OnZ6qZGxGyWMPtH1tlUl8KBrXHX07A9
	 zAGSW6Fh8/j+1KgM+/KMLmRsgStAMnmOfKs2ilq37o1cQ/uNGOwnXIJKbfFohXO/05Au+
	 DrSHMOfLvc6M/nCRAI+k7a8dnyPb6ai/OG7Bv3+gY3YSK3Uo+SldJOAYUcppSXxhIH6FY
	 cqvHLYNINbRqVp7pV/avRNlUnmoXMG3qk7V6qmIhjt4ZlFjbjTN7D7OfSoeZPb7anew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qDs0nFyj;
	arc=none smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A656660A2621
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 20:26:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A656660A2621
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qDs0nFyj
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-926556efd5eso79218586d6.2
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 12:26:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575999; x=1799180799; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H7Qqlq1nvG5GiTgbEiwAdS2HD1NKhBS0E5Mmlrx8NsU=;
        b=qDs0nFyjoecCa8GnoIWV+MAtwa9d2OvNkBf3AWN5O52R80fs3H1jdRV9Lo3syLsOdQ
         pvwAnN0TBiP7DJf9w9JmE5HJ8rpVkkpnunDDS/7Hxf431wbOF0doCME+2uYNYsoLJkMs
         sqEmymq1/+xvl9CbTrVgrJvEJBy9v5X82s6dfmn4I3AG9sLfbCCwjv+uMLnnvvotdujc
         KlTQFVMqx08Lo6FIwpIZm/733u7PDFtM0aMnWtVFnY+oOrOCEV95OdHE2O/I9XVL8nxR
         1lxqVY6xevGbuSKWO/MNlBD5BaVr6M0bISmjG53qBzgBQ+9quV5DnDRFvuMVI1ur5W3a
         wjvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575999; x=1799180799;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H7Qqlq1nvG5GiTgbEiwAdS2HD1NKhBS0E5Mmlrx8NsU=;
        b=lpXmBY0MD0LNucVpOZshYMbZKCe7yqO5cS6vDk2OabNbLIbs/RsmYJHyO4CoPEBTQ6
         gas4/X+UDOq1iFjicJaBWC0AAdWD3fBb9kRxz6WD4tbbcII64Y/wSSVjPc+VXuih0Tr6
         GQ1aF5R3gh5z2h9ZmdyxjD/AODfX1te9wOYdgdFEmixZdl2Ty3G+b3uHDkqJkkuWrHjy
         AXGZoYNceJIomQayAxf7CnL169xYP/Kfj0qzASHO+x3GryiogP00ighqXu3oonnoLsqn
         rlSV5KC7VdoHQQnuIQjgP2g7hsowIk9XUMoBz3U2SGjuXpHK2wsbhxWvbFi13ZVlQbAf
         V2lA==
X-Forwarded-Encrypted: i=1; AL+hErFY967HBRVrQW7N1ReZUgsFGAawllYCpwYwD7ueA5ETMCZIIwSeB/PcnTnOogwYucLmQrQeBA939NCrDZc=@vger.kernel.org
X-Gm-Message-State: AB4q+uH34Mz5wGkb8M/axcV5jNGgNpECAqJ8B7V72eSgZd1n0XQGJrr7
	JpdpgcyatG6eLNEVPtXG+Pjn+0uYODFk56TBD+dc7DYL1ElioANXE0Dp
X-Gm-Gg: AZFdTZdkFXL8LZ9JRgFQItYNYBmiZ5gUq/oh0hhgKLVD8038RdLxnteGCXBDdOZPMe6
	cRB4jnLuqaKuGrkBBcQ060vhO4vzK5ebsDKHM5t76uC4z8V/W/F7JzCbXrokYmnpQnesqViCwRi
	d1N+6A6Hni2bp0YoexcWs85x51362Qc5G2xNpvWsv26osx92m6+w9cfz/HoCyxs1DMO1UnLzjAw
	RsferH2zEKiyTVFwcS+6VCs/EBS1M5lSqxIVUUur9Q2j9sxeyRk88InJbnHP/lel2OeShurPMrq
	PhagpaGLwjaFuxbU05exgX1v9QXV7ekMzlVH/k9zMWaNWXswGNiPxMPXN0OMSAh0LoFk2w2lq2u
	jtRERenMqerVFIraVSRoBo/NqcGWF2ErrTcO5euN5vDLe0hGMEJOsPpOvq+90ut/ZsaFniUDlZc
	BTHMS85soe/JALZ1q46atRM0br+/6EQPGCGkDnbtPci7OFTCNERTHWiazqLsSMr4yvsv7Mp5ZiW
	t3TAAIJx0pHVryw56EDApfAvEcTb16L165eg5cnS6NWYM4LTJXkV0Pj6bFRb1cm21alFH6+ROUX
	0VqBNGf4Te7v++TXNZMaXhSPc4a81nu+K5sgEokOWlT0fFWDc/vHeU78jdqIeJj7+GKrRCLz65V
	R/7yNxOATXgS0HTbqZpDow/KToXosia/grxN3l6//8ZrpSPOAXvT0zekdyYcX
X-Received: by 2002:a05:6214:8791:10b0:925:7315:d70d with SMTP id 6a1803df08f44-9257315d8a9mr279931906d6.58.1798575998724;
        Tue, 29 Dec 2026 12:26:38 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef15f87sm268036966d6.8.2026.12.29.12.26.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:26:38 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Peter Griffin <peter.griffin@linaro.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Tomasz Figa <tomasz.figa@gmail.com>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 5/6] pinctrl: samsung: Support system sleep in the system core callbacks
Date: Tue, 29 Dec 2026 15:26:26 -0500
Message-ID: <20261229202627.735341-6-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229202627.735341-1-trijalsaha2012@gmail.com>
References: <20261229202627.735341-1-trijalsaha2012@gmail.com>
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

On Google Tensor G3 (GS301) and Google Tensor G4 (GS401), the firmware
resets the pins in suspend-to-RAM, among them the power and reset lines of
the modem. The driver restores the banks in the early phase of resume,
after the noirq phase in which PCI devices already use their pins. The
noirq phase is also too late: it starts after all CPUs are back online, and
the modem has stopped working by then.

Add an option to save and restore the banks in the system core callbacks,
as the vendor driver does. They do not run in suspend-to-idle, where the
pins keep their state and nothing has to be restored.

Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 drivers/pinctrl/samsung/pinctrl-samsung.c | 54 ++++++++++++++++++++++-
 drivers/pinctrl/samsung/pinctrl-samsung.h | 10 ++++-
 2 files changed, 61 insertions(+), 3 deletions(-)

diff --git a/drivers/pinctrl/samsung/pinctrl-samsung.c b/drivers/pinctrl/samsung/pinctrl-samsung.c
index 05d7abd75af2..db90c17ffc02 100644
--- a/drivers/pinctrl/samsung/pinctrl-samsung.c
+++ b/drivers/pinctrl/samsung/pinctrl-samsung.c
@@ -27,6 +27,7 @@
 #include <linux/seq_file.h>
 #include <linux/slab.h>
 #include <linux/spinlock.h>
+#include <linux/syscore_ops.h>
 
 #include "../core.h"
 #include "pinctrl-samsung.h"
@@ -1192,8 +1193,11 @@ samsung_pinctrl_get_soc_data(struct samsung_pinctrl_drv_data *d,
 	return ctrl;
 }
 
+static const struct syscore_ops samsung_pinctrl_syscore_ops;
+
 static int samsung_pinctrl_probe(struct platform_device *pdev)
 {
+	const struct samsung_pinctrl_of_match_data *of_data;
 	struct samsung_pinctrl_drv_data *drvdata;
 	const struct samsung_pin_ctrl *ctrl;
 	struct device *dev = &pdev->dev;
@@ -1210,6 +1214,7 @@ static int samsung_pinctrl_probe(struct platform_device *pdev)
 		return PTR_ERR(ctrl);
 	}
 	drvdata->dev = dev;
+	of_data = of_device_get_match_data(dev);
 
 	ret = platform_get_irq_optional(pdev, 0);
 	if (ret < 0 && ret != -ENXIO)
@@ -1256,6 +1261,14 @@ static int samsung_pinctrl_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, drvdata);
 
+	drvdata->syscore_pm = of_data->syscore_pm;
+
+	if (drvdata->syscore_pm) {
+		drvdata->syscore.ops = &samsung_pinctrl_syscore_ops;
+		drvdata->syscore.data = drvdata;
+		register_syscore(&drvdata->syscore);
+	}
+
 	return 0;
 
 err_unregister:
@@ -1374,6 +1387,43 @@ static int __maybe_unused samsung_pinctrl_resume(struct device *dev)
 	return 0;
 }
 
+/*
+ * For firmware that resets the banks in system sleep. This runs after the noirq
+ * callbacks of the consumers in suspend, and before them in resume.
+ */
+static int samsung_pinctrl_syscore_suspend(void *data)
+{
+	struct samsung_pinctrl_drv_data *drvdata = data;
+
+	return samsung_pinctrl_suspend(drvdata->dev);
+}
+
+static void samsung_pinctrl_syscore_resume(void *data)
+{
+	struct samsung_pinctrl_drv_data *drvdata = data;
+
+	samsung_pinctrl_resume(drvdata->dev);
+}
+
+static const struct syscore_ops samsung_pinctrl_syscore_ops = {
+	.suspend = samsung_pinctrl_syscore_suspend,
+	.resume = samsung_pinctrl_syscore_resume,
+};
+
+static int __maybe_unused samsung_pinctrl_suspend_late(struct device *dev)
+{
+	struct samsung_pinctrl_drv_data *drvdata = dev_get_drvdata(dev);
+
+	return drvdata->syscore_pm ? 0 : samsung_pinctrl_suspend(dev);
+}
+
+static int __maybe_unused samsung_pinctrl_resume_early(struct device *dev)
+{
+	struct samsung_pinctrl_drv_data *drvdata = dev_get_drvdata(dev);
+
+	return drvdata->syscore_pm ? 0 : samsung_pinctrl_resume(dev);
+}
+
 static const struct of_device_id samsung_pinctrl_dt_match[] = {
 #ifdef CONFIG_PINCTRL_EXYNOS_ARM
 	{ .compatible = "samsung,exynos3250-pinctrl",
@@ -1441,8 +1491,8 @@ static const struct of_device_id samsung_pinctrl_dt_match[] = {
 };
 
 static const struct dev_pm_ops samsung_pinctrl_pm_ops = {
-	SET_LATE_SYSTEM_SLEEP_PM_OPS(samsung_pinctrl_suspend,
-				     samsung_pinctrl_resume)
+	SET_LATE_SYSTEM_SLEEP_PM_OPS(samsung_pinctrl_suspend_late,
+				     samsung_pinctrl_resume_early)
 };
 
 static struct platform_driver samsung_pinctrl_driver = {
diff --git a/drivers/pinctrl/samsung/pinctrl-samsung.h b/drivers/pinctrl/samsung/pinctrl-samsung.h
index 0a8c51c3ff8f..58a546853c2c 100644
--- a/drivers/pinctrl/samsung/pinctrl-samsung.h
+++ b/drivers/pinctrl/samsung/pinctrl-samsung.h
@@ -20,6 +20,7 @@
 #include <linux/pinctrl/machine.h>
 
 #include <linux/gpio/driver.h>
+#include <linux/syscore_ops.h>
 
 /**
  * enum pincfg_type - possible pin configuration types supported.
@@ -314,7 +315,9 @@ struct samsung_pin_ctrl {
  * @suspend: platform specific suspend callback, executed during pin controller
  *	device suspend, see samsung_pinctrl_suspend()
  * @resume: platform specific resume callback, executed during pin controller
- *	device suspend, see samsung_pinctrl_resume()
+ *	device resume, see samsung_pinctrl_resume()
+ * @syscore: system core callbacks, only used with syscore_pm.
+ * @syscore_pm: save and restore the banks in the system core callbacks.
  */
 struct samsung_pinctrl_drv_data {
 	struct list_head		node;
@@ -339,16 +342,21 @@ struct samsung_pinctrl_drv_data {
 
 	void (*suspend)(struct samsung_pin_bank *bank);
 	void (*resume)(struct samsung_pin_bank *bank);
+
+	struct syscore			syscore;
+	bool				syscore_pm;
 };
 
 /**
  * struct samsung_pinctrl_of_match_data: OF match device specific configuration data.
  * @ctrl: array of pin controller data.
  * @num_ctrl: size of array @ctrl.
+ * @syscore_pm: save and restore the banks in the system core callbacks.
  */
 struct samsung_pinctrl_of_match_data {
 	const struct samsung_pin_ctrl	*ctrl;
 	unsigned int			num_ctrl;
+	bool				syscore_pm;
 };
 
 /**
-- 
2.98.0

