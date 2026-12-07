Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796604898;
	b=hGx9nvDkGZac/9JCnduuNJ2fzQPXUDbjjZaxQk7ltzlX9gJwoeCwcNvl/X5auPjawYKo
	 btkuqBBak30LPEaCtsleEKngWslO2QhF2nnwrai3zKS93h8nFIuSe7LUAGFM+LQRsY9yp
	 AZI9lAzUPrcQ+ZPpX0TppMJqbPNdlzo09To1LjDwFFKp4R41v9p+hmrH13tSLNN5TJbCY
	 AH5n7VbXMYCWJ087aNs4QtdFe+seOzQYgs/LZbOV760he350ISHeCEIveb9Cjc2jHWRaz
	 RAg88S/qP3MWgXMFFGXwJVmTyM66oL4OleWrj6IvjgZyqq1SyzLAwDhSyBShF9v1/ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796604898;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3ZfONt578wY1/Ffl5lYO4YZYCU+kFCS/Q8o5fdJ4S/0=;
	b=iEoDmhAr2TSo2easxvUPuu3kReWozJACO1c6pQ7usGld7AHcOipqM9XWYwHBkOmwZb/p
	 QvmxD9GKF8skXX9GN03pl0/n9PmKiVedFJSa9rtgfgSQhFD4VTuMZIbT0P8Q/3Flk4MRU
	 6W+q8frMGZCFEACeIJOCfwsPcjqERS6EVGPo0zOixVLiyhh/Soqu7A0P+NlFuCERBW3OX
	 RwhqHFD86DBildZXhD6+cfBQFtDMWjBRJSHa5GrEQQY7/HCIY7u+iOXAM8SojQNvD5u3t
	 etOUZ8mjO6JouWQmEqPmJxYuOtt0Us8ryTdljOaXojOYCLsSnnul4EV6IDoQLXE0I8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PCbgWhfK;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C6AE606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 00:54:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C6AE606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PCbgWhfK
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8b271e573adso1161604b3a.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 16:54:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796604898; x=1797209698; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3ZfONt578wY1/Ffl5lYO4YZYCU+kFCS/Q8o5fdJ4S/0=;
        b=PCbgWhfKLxwTOSxxDMcDFwIYRGJSKOcZqGnHddpPUS91f90MhBcJZGalhzUR63AKWy
         100WTjbvawz7P3GDM8XuMpv6L3hatNGYGN4k1UVYio6BNZTIe9qth2MsV6kQ4OWzzgZ8
         EMJf95urY86BxX96K21SMR6+7/azb7xLuj6H9P/wdRqY7l3t6x6UBPz5cBUXMvwC+t71
         AVnDUoE6VKKDTWbWmfpdIzvNuDA5FRnTKk+mFUH0cV3hASGjdm0vYeSKh3T5HCsFVdQr
         SOpAFfTu4zgqTeK5Wt3vQGG16RvEdLHddzyYcOdW0XR53ih4DwY3RB2v383QFr0ZO9Yk
         9tmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796604898; x=1797209698;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3ZfONt578wY1/Ffl5lYO4YZYCU+kFCS/Q8o5fdJ4S/0=;
        b=H2slxIVAHS/LNKMIotq4lxDjb2qSVbhJSBDVfuZtnOVTff3jwdKDbk+l2ziGUTbijQ
         7ZXOX3OMrO+dqh79EQlxRtiNRW5beaNGw+IMYkIZi7jsR8ItY4O513RcXNbMgg+8KByh
         WAHyoPa/kC56OKJ8UpJEG58UHrLwEHVSOsGhdinsI/KsTvUEistMJa1Nf3LQlsqBA3is
         wZIbj0i06e/dBEl+59vLVQwl1fy4AVu0ohYc/kp6KfWgzHxyVnbcuQuxsyNY6opdKSHs
         IhQ2k7ZGtlw8NKNF7QtIgrNmX5zR7DIKw4DVhHuN+yK0uE0YJpaC2z7eMMvSeiaNhiE0
         5UzQ==
X-Forwarded-Encrypted: i=1; AL+hErFi+B+3ryKrf8YZuGVOL4w1/w09u2dVCI1tskRNpTy1jwKzUjIUVrUkb807nll56dgbBc87GI8U9RStX1A=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ZoYWeWAh9QrfdbAyd8wCzjK1m9+dCqx+nuk5yBhdYjaUTlWOJ
	qkSlzURKXH/9gvbZMev3ZA83zPfEfSITyFCqZi+eQaNaBD9HITwou4Ao
X-Gm-Gg: AZFdTZdwJq69pwMhPQfa0ytryHFL7O7C3O4Q0MC90oPI1QkXCx4PwTZHFxwYYN5hFSS
	vRWxksaEhdVi2wrKRJSVuWSofEad9eJsMiHxTFgrosWvx+S70gQ7mBwGkSEWRpIQHtZhcq0ne+w
	v11QmMbeBOcJziCW2s224bJlIwrnsqj64PbNaozIDib09N8HBk4eaGjJOYdhY2gZzeQLvPaaH7H
	wiCkS/Z4KZD/QcQzBj6/hQKm+GAWsQ97crspqGk6n/m+iHhlXlm0HXCmDmkThbR2AkUajA2HEE+
	w6veiwCvOd9p5Y4NnL/CjHNJFP7oji0ljY6yV1hpLNOPq+ZDzrO/Muf14qZOac4CO3WkEsb0Zt0
	OmDOIG1syJmnCFVjAtFpp2X0tENKEAdsMcX1pYH1qStr/26IFkWT8hYDSa2Oyo13Quu9zHpxzQv
	VrkL1bn1sIoA6zgCsONZ1m3pxWtkHhNZHPeri0pJqErI1Y2QB4/5CWVACgsdccTxLtaiUYcZ6c1
	1r/dL3A20hiGOBiEOExmHd0A0lkZ8RdoUJIvfzIO6pcgfbGoLo4v3se/UeutsVZdboKomjv9Es2
	oW+Y+XUye4M6/+yesEghj0XwoOqUZfwVUheXj6s2EEIGQDZYIslFrIEE3VTGiV8MtaeXNA==
X-Received: by 2002:a05:6a00:a256:b0:8b5:b676:4a90 with SMTP id d2e1a72fcca58-8de2a98ee7emr7218130b3a.2.1796604897659;
        Sun, 06 Dec 2026 16:54:57 -0800 (PST)
Received: from eric-N-A (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de1348d14bsm4711137b3a.45.2026.12.06.16.54.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 16:54:56 -0800 (PST)
From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
To: Hans de Goede <hansg@kernel.org>
Cc: Matti Vaittinen <mazziesaccount@gmail.com>,
	Sebastian Reichel <sre@kernel.org>,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH] devm-helpers: Disable work instead of cancelling it on detach
Date: Mon,  7 Dec 2026 08:54:17 +0800
Message-ID: <20261207005417.2257231-1-ericyunlinchiang@gmail.com>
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

devm_work_autocancel() and devm_delayed_work_autocancel() cancel the
work when the driver is detached, but nothing stops it from being
queued again afterwards. devres releases in reverse order, so whatever
was set up before the helper, an IRQ or a registered power supply, is
still live at that point. If it queues the work in that window, the
work runs after the driver's devm memory is freed. The comment at the
top of this header describes the same window for work cancelled in
remove(); the helpers leave it open when the source comes first.

Use disable_work_sync() and disable_delayed_work_sync() instead. They
wait like the cancel variants, and afterwards the work cannot be queued
until it is initialised again, which the next probe does through
INIT_WORK(). Update the kernel-doc to say so.

In-tree drivers that set up such a source before the helper:
- qcom_spmi-regulator: the OCP IRQ handler queues ocp_work;
- adc-battery-helper (used by ug3105_battery and intel_dc_ti_battery)
  and generic-adc-battery: external_power_changed() queues the work,
  and the power supply is registered before the helper.

Signed-off-by: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
---
Sending this as RFC because it changes what the helpers do for every
user. A queue attempt after detach is now dropped instead of run. I went
through the 66 in-tree users and found none that queues and expects the
work to run after its own autocancel action; their flushes are all in
probe, remove(), suspend, resume or shutdown. The other way to fix this
is per driver, by setting the helper up before the source. That works
for qcom_spmi-regulator and generic-adc-battery, and I can send those
instead if you prefer. It does not work for adc-battery-helper: its
documented usage asks for adc_battery_helper_init() after the power
supply is registered, and the init reads psy->battery_info.

The four drivers above were found by reading the users. I looked at IRQ
handlers and power supply external_power_changed() callbacks as
sources; other notifiers and timers I did not check across all users.

Tested: a local KUnit test, not included here. A device-managed timer
that queues the work is set up before devm_work_autocancel() and keeps
queueing while the device is unregistered. Without this patch the work
runs after the devm memory is freed and KASAN reports slab-use-after-free
in every run; with it there is no report. Ran on UML and on ARM32 QEMU
(ast2600-evb), both with KASAN. The same test passes with the source
set up after the helper, and when unbinding and binding again (the
second probe can queue the work as before). Built all 66 users with
allmodconfig, x86_64 and ARM, W=1: no new warnings. Not tested on the
affected hardware. I can post the KUnit test if it is useful.

This change was prepared with the help of an AI coding assistant
(Claude); I reviewed it and stand behind it.
 include/linux/devm-helpers.h | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/include/linux/devm-helpers.h b/include/linux/devm-helpers.h
index 708ca9131..16071e3e2 100644
--- a/include/linux/devm-helpers.h
+++ b/include/linux/devm-helpers.h
@@ -28,7 +28,7 @@
 
 static inline void devm_delayed_work_drop(void *res)
 {
-	cancel_delayed_work_sync(res);
+	disable_delayed_work_sync(res);
 }
 
 /**
@@ -37,9 +37,10 @@ static inline void devm_delayed_work_drop(void *res)
  * @w:		Work item to be queued
  * @worker:	Worker function
  *
- * Initialize delayed work which is automatically cancelled when driver is
- * detached. A few drivers need delayed work which must be cancelled before
- * driver is detached to avoid accessing removed resources.
+ * Initialize delayed work which is automatically cancelled and disabled when
+ * driver is detached, so that sources released later, such as an IRQ requested
+ * earlier, cannot queue it again. A few drivers need delayed work which must be
+ * cancelled before driver is detached to avoid accessing removed resources.
  * devm_delayed_work_autocancel() can be used to omit the explicit
  * cancellation when driver is detached.
  */
@@ -53,18 +54,19 @@ static inline int devm_delayed_work_autocancel(struct device *dev,
 
 static inline void devm_work_drop(void *res)
 {
-	cancel_work_sync(res);
+	disable_work_sync(res);
 }
 
 /**
  * devm_work_autocancel - Resource-managed work allocation
  * @dev:	Device which lifetime work is bound to
- * @w:		Work to be added (and automatically cancelled)
+ * @w:		Work to be added (and automatically cancelled and disabled)
  * @worker:	Worker function
  *
- * Initialize work which is automatically cancelled when driver is detached.
- * A few drivers need to queue work which must be cancelled before driver
- * is detached to avoid accessing removed resources.
+ * Initialize work which is automatically cancelled and disabled when driver is
+ * detached, so that sources released later, such as an IRQ requested earlier,
+ * cannot queue it again. A few drivers need to queue work which must be
+ * cancelled before driver is detached to avoid accessing removed resources.
  * devm_work_autocancel() can be used to omit the explicit
  * cancellation when driver is detached.
  */
-- 
2.53.0

