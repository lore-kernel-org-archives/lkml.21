Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798290516;
	b=RvKTW0jhfSgLWLLHAtVO/rbsFTpvibGImkZolCCkGb/PFCsowS4TN5Lc0Wm9AfRNoFbI
	 XD/SHYt7Fa7lDSYFFdcCrXj3PKQoOOtiYMMf00G5Ux3xKo/Fa4amc92N6PefPAmMCold9
	 iWs2sxZdaSgReUxBWrOuLQ63mVq0X1Ypz73X9damVfUj2ied0B8KgrCxJuZJmSQ6rcNo+
	 d59+TRhzYUsmyK8wnJ5jaMUt8oZDi8TE1997EoKKgUHemTgKuyNtYX94PkFKHU6sX7TwB
	 NIwURDzgJOdjjF4uCcp6V5PNZl5FN3kbA0m3X/ROE2E2GSmht4LDxY9h3T+VRkglAFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798290516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SglgWk4RQaRERRJ9Svn7g/RO7CRFaKM92KpDdVGOE80=;
	b=RvhF7+lW6Qww366SJjShGUL0pAJXulUD38E0SB3rUNdi9zjNAO8njoXX2mGgjWrvB1rd
	 LQUQ5MT0IJr83zqzjDz/UQGjOxCJU62tzmtJBRdNgjWEKbnWyCIm1ykpNJaFiXkiZ0Gjq
	 1qFBgbrE3fLDSmpek3lPkQT1uVTiCGLkuk+/eI+TXQXwSt4B92O+hhLyGwuznFB3ONK2u
	 hhyZdXD2Qhu+c2xnvOZuQr5AuByWdb/FeggnCZX9Hdmoo7va4DMVO2N/8gDgmqjEXy8jE
	 9k9+GvHTso3wXlauvFZU3HACO+KGlJzRRDecGENlH6eY9eiypOgZNqRmxXUhUt28oGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=thinkoid.org;
	spf=none smtp.mailfrom=thinkoid.org;
	dkim=pass header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=S7jLEfJT;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 449D6606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 13:08:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 449D6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=S7jLEfJT
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-56036ab118dso53241611cf.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 05:08:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thinkoid-org.20260707.gappssmtp.com; s=20260707; t=1798290515; x=1798895315; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SglgWk4RQaRERRJ9Svn7g/RO7CRFaKM92KpDdVGOE80=;
        b=S7jLEfJTaLZW79zwSGRSYtMYQ/UpRcf1hoppU6ySjzQ7R5UKYMQzZrnq30XWZZsZ6D
         I/ydWPJJoEV7r2s0tDQG6LeFXkCYxdmuNHBC0ZoRBAftlJzSqx1wGItPYG2JByy6+9FI
         p2gMtmqCINFD+Y/wJukJC649IEsvbFvQ3Oi5hhckEdkcc9JNqC6Vmmg4rzQdlfiU7OKr
         5nY2ktwTk3Jd4uF/+kPbtkyWaBF1LtbfZ2g0fggp/iWnQ35MkiGXCAuRR4UaG2dIYTZJ
         /YuD7IStfmYKdtUxHgLiXdiwoxB7fWF3ZKqVNNTUQg5qk3ZyEmIBJIe28B7A+Xje4Lzw
         RARQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798290515; x=1798895315;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SglgWk4RQaRERRJ9Svn7g/RO7CRFaKM92KpDdVGOE80=;
        b=J9PjW/TdXvKobtL9jWIRUFv9jwN+GCN6znL/VHbvcM/VfORFxAoYtgPxbTQ5notajI
         Kuf6s/ZSfcZT8jHYWzmhuxPQbzlPyMD04fGTm5B7aM7vQ/RLl2R/nlBdeSZjm24LqUl5
         sedsAVrFFaaRJq/7Blab0yQkhz6hgnp1jorEzvzorm/ujrovk9dmcOKrKXarYEfA7eL5
         Y6/XreR09eAXhWRLAwDSXSf7cZin3lSRz8oZ7Tr3i6i6wWdLvJUyi/gDG3lxCf4BxZMN
         Ktpj+RPEDjTg+s0OdYxSAHJ/zxWHAzf/NC40gy0pPs8WVk0c5e30H3yXxJIVSaa3HWA2
         kvwg==
X-Forwarded-Encrypted: i=1; AL+hErHjp0yLiinDPNqm7IZdhR4Hn320pDpoisigMdHHMnNrXw/sxr4bHXigM6O9J0ghIVu+W8lWddxGV4FTFhw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHB04xyNDsnD0ES2zFWT6adUL2z9ExnMrX1p6rRfrs9vPQkJIiF
	NCpx7Xqyy6kfu9s7tWlRHMkl+p8Zejn06kyCtQ7PuDmLHiONV5Lv3pk0KvIIMnNfMNs=
X-Gm-Gg: AZFdTZfdCVz+nQhXbAUZrU5AUF1SmB6t2EyV7gpRDbEATBy6rt8hVWu2uNuVqsXqYUY
	IOoDEg+sTr21bc20S2ZPFk6gf++hMUa8Yw1FSisErxcOitWLKkGtnLXoWjCOdpJkFg6bJL7PrnF
	m5xmqUePMZxiG39KD6xGkgDQwoLMcwBxRU/e7bQ7ToW3OhALAA5/PWybPgSYiL3KVApt3Oktidm
	ac9ITbTGUzcTowuCr8X4EAHRku7ZWuYJ+j2Y2CzSD1Q791jhmJIorDJDVDVm5SXtC1TDBz/t6HQ
	z3zvfmx3iD0mr8m/XUR41W1nk0BIkTe3ZNTf0Bim7LZgqA7bqUNA2bXFn+uLQmEgtTbSmczVhlQ
	zM6Gq9IdKaiwatAVzk4vNKCgwgOBlATpIX6PH2bidcU4vb+jEGRXddTsJd9yt8rnGBiR7d1dKyj
	hoV6HroMuGvZsTGwAfr7l2EAe7w5fxEbdabvwQKij4kSWR88U8lSRpadYrTUUvgmtx7QtjniDzs
	NbPbiygHdcX2YObYmjYdkpNOfjluhLlXRsZ53zVK1W58jik1tNFBJIIYYni8ufXPwP3oFDSN/sN
	08Py/huqo3Vcfmdylrw3D9U2KekLrNjMJ46WQeA3Yd+viaI8
X-Received: by 2002:ac8:5fd1:0:b0:560:1f8e:947 with SMTP id d75a77b69052e-5608f4606bemr206491841cf.18.1798290515299;
        Sat, 26 Dec 2026 05:08:35 -0800 (PST)
Received: from armok ([2605:a601:9b7d:cc00::9])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a63b11dsm183436771cf.7.2026.12.26.05.08.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 05:08:35 -0800 (PST)
From: Liviu Nicoara <lnicoara@thinkoid.org>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
	Stephan Gerhold <stephan.gerhold@linaro.org>,
	Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] usb: typec: mux: ps883x: gate xo_clk in reset and system suspend
Date: Sat, 26 Dec 2026 08:08:27 -0500
Message-ID: <20261226130827.25702-1-lnicoara@thinkoid.org>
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

ps883x_retimer_probe() prepares and enables retimer->xo_clk once and
never disables it until remove(), even after ps883x_reset() powers down
all six regulators when the port is idle or across system suspend. On
Snapdragon X1E80100 platforms this keeps RPMH_RF_CLK3 (rfclka3) and
RPMH_RF_CLK4 (rfclka4) voted active in the RPMh sleep set during
suspend.

In addition, ps883x_retimer_remove() and the post-reset error paths in
ps883x_retimer_probe() call ps883x_disable_vregs() unconditionally even
when retimer->in_reset is already true, triggering unbalanced regulator
disable warnings on unbind.

Track the xo_clk state under retimer->lock, disable xo_clk in
ps883x_reset() and re-enable it in ps883x_configure() when leaving
reset, reuse ps883x_reset() in remove() and probe() teardown, and add
simple system sleep PM callbacks to disable xo_clk across suspend when
a port is connected.

Fixes: b38fa168a848 ("usb: typec: mux: ps883x: Power the retimer off when not in use")
Signed-off-by: Liviu Nicoara <lnicoara@thinkoid.org>
---
Tested on Dell XPS 13 9345 (X1E-80-100) on v7.4-rc5 (rebased onto
next/master after 1f9d65e06cab and 640d4a56958f): rfclka3 (0x45004)
and rfclka4 (0x45104) now boot at 0/0 when idle and flush s:0x0 w:0x0
across both s2idle and deep suspend, and unbind no longer warns on
unbalanced regulator disables. Combined with fixing tcsr syscon
bi_tcxo pinning, fw_devlink sync_state completion, and disabling USB
host wakeups, lid-closed deep-suspend drain dropped from 1.24 W to
0.78 W (-0.46 W combined delta; per-patch share was not isolated
separately).

base-commit: 742bc5bf1c12 (next/master)

diff --git a/drivers/usb/typec/mux/ps883x.c b/drivers/usb/typec/mux/ps883x.c
--- a/drivers/usb/typec/mux/ps883x.c
+++ b/drivers/usb/typec/mux/ps883x.c
@@ -14,6 +14,7 @@
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/of.h>
+#include <linux/pm.h>
 #include <linux/regmap.h>
 #include <linux/regulator/consumer.h>
 #include <linux/usb/pd.h>
@@ -80,6 +81,7 @@
 
 	enum typec_orientation orientation;
 	bool in_reset;
+	bool clk_enabled;
 	bool disable_usb4;
 };
 
@@ -164,12 +166,40 @@
 	regulator_disable(retimer->vdd33_supply);
 }
 
+static int ps883x_enable_clk(struct ps883x_retimer *retimer)
+{
+	int ret;
+
+	if (retimer->clk_enabled)
+		return 0;
+
+	ret = clk_prepare_enable(retimer->xo_clk);
+	if (ret) {
+		dev_err(&retimer->client->dev, "failed to enable XO: %d\n", ret);
+		return ret;
+	}
+
+	retimer->clk_enabled = true;
+
+	return 0;
+}
+
+static void ps883x_disable_clk(struct ps883x_retimer *retimer)
+{
+	if (!retimer->clk_enabled)
+		return;
+
+	clk_disable_unprepare(retimer->xo_clk);
+	retimer->clk_enabled = false;
+}
+
 static void ps883x_reset(struct ps883x_retimer *retimer)
 {
 	if (retimer->in_reset)
 		return;
 
 	gpiod_set_value(retimer->reset_gpio, 1);
+	ps883x_disable_clk(retimer);
 	ps883x_disable_vregs(retimer);
 	retimer->in_reset = true;
 }
@@ -202,6 +232,12 @@
 		if (ret)
 			return ret;
 
+		ret = ps883x_enable_clk(retimer);
+		if (ret) {
+			ps883x_disable_vregs(retimer);
+			return ret;
+		}
+
 		ps883x_release_reset(retimer);
 
 		retimer->in_reset = false;
@@ -493,11 +529,9 @@
 	if (ret)
 		goto err_mux_put;
 
-	ret = clk_prepare_enable(retimer->xo_clk);
-	if (ret) {
-		dev_err(dev, "failed to enable XO: %d\n", ret);
+	ret = ps883x_enable_clk(retimer);
+	if (ret)
 		goto err_vregs_disable;
-	}
 
 	/* skip resetting if already configured */
 	if (regmap_test_bits(retimer->regmap, REG_USB_PORT_CONN_STATUS_0,
@@ -515,7 +549,7 @@
 			dev_err(dev, "failed to read conn_status_0: %d\n", ret);
 			if (ret == -ENXIO)
 				ret = -EIO;
-			goto err_clk_disable;
+			goto err_reset;
 		}
 	}
 
@@ -530,7 +564,7 @@
 	if (IS_ERR(retimer->sw)) {
 		ret = PTR_ERR(retimer->sw);
 		dev_err(dev, "failed to register typec switch: %d\n", ret);
-		goto err_clk_disable;
+		goto err_reset;
 	}
 
 	rtmr_desc.drvdata = retimer;
@@ -549,8 +583,9 @@
 
 err_switch_unregister:
 	typec_switch_unregister(retimer->sw);
-err_clk_disable:
-	clk_disable_unprepare(retimer->xo_clk);
+err_reset:
+	ps883x_reset(retimer);
+	goto err_mux_put;
 err_vregs_disable:
 	gpiod_set_value(retimer->reset_gpio, 1);
 	ps883x_disable_vregs(retimer);
@@ -569,16 +604,37 @@
 	typec_retimer_unregister(retimer->retimer);
 	typec_switch_unregister(retimer->sw);
 
-	gpiod_set_value(retimer->reset_gpio, 1);
-
-	clk_disable_unprepare(retimer->xo_clk);
-
-	ps883x_disable_vregs(retimer);
+	ps883x_reset(retimer);
 
 	typec_mux_put(retimer->typec_mux);
 	typec_switch_put(retimer->typec_switch);
 }
 
+static int ps883x_suspend(struct device *dev)
+{
+	struct ps883x_retimer *retimer = dev_get_drvdata(dev);
+
+	guard(mutex)(&retimer->lock);
+
+	ps883x_disable_clk(retimer);
+
+	return 0;
+}
+
+static int ps883x_resume(struct device *dev)
+{
+	struct ps883x_retimer *retimer = dev_get_drvdata(dev);
+
+	guard(mutex)(&retimer->lock);
+
+	if (!retimer->in_reset)
+		return ps883x_enable_clk(retimer);
+
+	return 0;
+}
+
+static DEFINE_SIMPLE_DEV_PM_OPS(ps883x_pm_ops, ps883x_suspend, ps883x_resume);
+
 static const struct of_device_id ps883x_retimer_of_table[] = {
 	{ .compatible = "parade,ps8830" },
 	{ }
@@ -589,6 +645,7 @@
 	.driver = {
 		.name = "ps883x_retimer",
 		.of_match_table = ps883x_retimer_of_table,
+		.pm = pm_sleep_ptr(&ps883x_pm_ops),
 	},
 	.probe		= ps883x_retimer_probe,
 	.remove		= ps883x_retimer_remove,
-- 
2.56.1
