Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351978;
	b=2piHg5JmCkn09otkdd1QAIRYYjBFvjOHJnE1jp+EZY3/MJzNw2PsR4AaE0eYfgkoCg3J
	 XEnLgNNJ6QJjYXBd/SIN0yE5kQongnZ3dVL5PdGkphz9O2Ylu7h+SnVJtdXL9h30ufqcV
	 UJIkhxq0n62GQjt67loI1MUiO42ex8G9RRVca2KU/qdClHMhcaozNL/Vj7LnWbLydbD8K
	 UvuhzuJT6EF+Lm1IJHDLMT506/aSFUyT+zfAsf1QDHHE9ljmKr/tINE7zplTlU4/zWORz
	 N5o0MdAWrVkcruBpiA2Bk5E39Z7DIAwiMrEs/Jjs+LQKyru+Wc5GICwJHELSziXcf1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351978;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Last-TLS-Session-Version;
	bh=RprTxWuXAwVWKdfAQuYIvWW6af225nCMqUcZtlmVuYA=;
	b=KKStNDKineEqFAK1uucRJnJNttzPvbcpmqPvStvTde/lWSrqOcnCmaX86SCppQvZAATI
	 vdMu+74qbFDaBF5/hPO2pqltniOxQvG8VVM3JE6cl0lQ0pqChgssfNbFfKUjjzvFxEd4c
	 RH9gQcyKj1+0twQb83NAzytfyrD/xMvo2daPsqZOfLnrAlWcAO72Qtaa4a88xFcuz4Qcw
	 2OO9g6SFVwPOwKTD2Z17AQv9OH+BLt+2uCCEnl3b9nyQn4c2zmbpGjft6Ue5GQkXjQVaf
	 ozibGtYi31Itm7O77lTG9ZucYRTuSvghkT3ghjCp6VXEZzIiGWkH9rqBBzxpaDo47Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=zeCdbgjE;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A7BD606A326
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 16:26:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A7BD606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=zeCdbgjE
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id D7793C07285
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 16:26:32 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 24BAC60080;
	Tue, 15 Dec 2026 16:26:16 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C801E103C1470;
	Tue, 15 Dec 2026 17:26:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797351975; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=RprTxWuXAwVWKdfAQuYIvWW6af225nCMqUcZtlmVuYA=;
	b=zeCdbgjEY3WnAdkQZqG/2ZXnxWmtx9rdzCFTMY0GN9HEZpBURyJdz2l4zhXNbtiTJm62S9
	LyxSSFHr8mvQBhxNq6tf/hn+x+au2eAYOqLtsLNvbOfBxFUDWMrChL1SpsqnBYXp+vtMlW
	kWg3vA7oaYBbjhZC5/WvQU/6Y8SDteEdq5ehaCJ5Csgd8Q8uy6dmyCGjTj3+/sk2WokKiY
	1P4rTQsAvYHo0ek0Ojm+OpyfCnAGBcfdmzqh8xLosxWqEpH8btXjYtIt9T8dAEEUVwutZF
	+hEqwKZII4fd9PfXuWPEbNKS0JLQabG0nxsEKdoWl+21cwgmjBIQTnXjbTa2tw==
From: Paul Louvel <paul.louvel@bootlin.com>
Date: Tue, 15 Dec 2026 17:25:45 +0100
Subject: [PATCH v6 6/6] watchdog: w83627hf_wdt: Add minute mode counting
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-w83627hf_wdt-improvements-v6-6-5c8f4498d1aa@bootlin.com>
References: <20261215-w83627hf_wdt-improvements-v6-0-5c8f4498d1aa@bootlin.com>
In-Reply-To: <20261215-w83627hf_wdt-improvements-v6-0-5c8f4498d1aa@bootlin.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>, 
 Guenter Roeck <linux@roeck-us.net>
Cc: Tzung-Bi Shih <tzungbi@kernel.org>, linux-watchdog@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Paul Louvel <paul.louvel@bootlin.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797351947; l=4599;
 i=paul.louvel@bootlin.com; s=20260313; h=from:subject:message-id;
 bh=haWLMYfFdGN2f7SfDX3PMuNJK1wHCtomJKEzIc/N1pQ=;
 b=AyS2KFc7MnfLciH/L1KSWKFswi/w44TmEekFpmWOZj6xihe844Mk3L7dqoGMAQiqdetqVMSwC
 6intyM/r82nAzF4iozp9MdYH34n55gWH5xGN2ogAHpsJTLJv5Z/KvaH
X-Developer-Key: i=paul.louvel@bootlin.com; a=ed25519;
 pk=eLW50NT18UAvUT5cAcYf88zNbBCZDLFXuptpyLVhVIU=
X-Last-TLS-Session-Version: TLSv1.3

All of the chips supported by the driver can be set to minute mode,
allowing timeout value up to 255 minutes.
Add it to the driver.

Signed-off-by: Paul Louvel <paul.louvel@bootlin.com>
---
 drivers/watchdog/w83627hf_wdt.c | 38 ++++++++++++++++++++++++++++++++++----
 1 file changed, 34 insertions(+), 4 deletions(-)

diff --git a/drivers/watchdog/w83627hf_wdt.c b/drivers/watchdog/w83627hf_wdt.c
index 5fc8d48e4fb3..4cf97fdafce2 100644
--- a/drivers/watchdog/w83627hf_wdt.c
+++ b/drivers/watchdog/w83627hf_wdt.c
@@ -41,6 +41,7 @@
 
 #define WATCHDOG_NAME "w83627hf/thf/hg/dhg WDT"
 #define WATCHDOG_TIMEOUT 60		/* 60 sec default timeout */
+#define WATCHDOG_MAX_TIMEOUT (255 * 60)
 
 enum chips { w83627hf, w83627s, w83697hf, w83697ug, w83637hf, w83627thf,
 	     w83687thf, w83627ehf, w83627dhg, w83627uhg, w83667hg, w83627dhg_p,
@@ -50,7 +51,8 @@ enum chips { w83627hf, w83627s, w83697hf, w83697ug, w83637hf, w83627thf,
 static int timeout;			/* in seconds */
 module_param(timeout, int, 0);
 MODULE_PARM_DESC(timeout,
-		"Watchdog timeout in seconds. 1 <= timeout <= 255, default="
+		"Watchdog timeout in seconds. 1 <= timeout <= "
+				__stringify(WATCHDOG_MAX_TIMEOUT) ", default="
 				__stringify(WATCHDOG_TIMEOUT) ".");
 
 static bool nowayout = WATCHDOG_NOWAYOUT;
@@ -136,6 +138,8 @@ struct w83627hf_data {
 	struct watchdog_info info;
 	const struct w83627hf_reg *reg;
 	const struct w83627hf_sio_pdata *sio;
+	bool minute_mode;
+	u8 timer_val;
 };
 
 static void superio_outb(int base, int reg, int val)
@@ -260,7 +264,7 @@ static int w83627hf_init(struct watchdog_device *wdog, enum chips chip)
 		set_bit(WDOG_HW_RUNNING, &wdog->status);
 
 	t = superio_inb(data->sio->addr, data->reg->control) &
-	    ~(WDT_CTRL_MINUTE_MODE | WDT_CTRL_RISING_EDGE_KBD_RESET);
+	    ~WDT_CTRL_RISING_EDGE_KBD_RESET;
 	superio_outb(data->sio->addr, data->reg->control, t);
 
 	t = superio_inb(data->sio->addr, data->reg->csr);
@@ -278,6 +282,7 @@ static int w83627hf_init(struct watchdog_device *wdog, enum chips chip)
 static int wdt_set_time(struct watchdog_device *wdog, unsigned int timeout)
 {
 	struct w83627hf_data *data = watchdog_get_drvdata(wdog);
+	u8 ctrl;
 	int ret;
 
 	ret = superio_enter(data->sio->addr, data->sio->cfg_enter);
@@ -285,6 +290,14 @@ static int wdt_set_time(struct watchdog_device *wdog, unsigned int timeout)
 		return ret;
 
 	superio_select(data->sio->addr, W83627HF_LD_WDT);
+
+	ctrl = superio_inb(data->sio->addr, data->reg->control);
+	if (data->minute_mode)
+		ctrl |= WDT_CTRL_MINUTE_MODE;
+	else
+		ctrl &= ~WDT_CTRL_MINUTE_MODE;
+
+	superio_outb(data->sio->addr, data->reg->control, ctrl);
 	superio_outb(data->sio->addr, data->reg->timeout, timeout);
 	superio_exit(data->sio->addr, data->sio->cfg_leave);
 
@@ -293,7 +306,9 @@ static int wdt_set_time(struct watchdog_device *wdog, unsigned int timeout)
 
 static int wdt_start(struct watchdog_device *wdog)
 {
-	return wdt_set_time(wdog, wdog->timeout);
+	struct w83627hf_data *data = watchdog_get_drvdata(wdog);
+
+	return wdt_set_time(wdog, data->timer_val);
 }
 
 static int wdt_stop(struct watchdog_device *wdog)
@@ -303,6 +318,17 @@ static int wdt_stop(struct watchdog_device *wdog)
 
 static int wdt_set_timeout(struct watchdog_device *wdog, unsigned int timeout)
 {
+	struct w83627hf_data *data = watchdog_get_drvdata(wdog);
+
+	if (timeout > 255) {
+		data->minute_mode = true;
+		data->timer_val = DIV_ROUND_UP(timeout, 60);
+		timeout = data->timer_val * 60;
+	} else {
+		data->minute_mode = false;
+		data->timer_val = timeout;
+	}
+
 	wdog->timeout = timeout;
 
 	return 0;
@@ -320,6 +346,8 @@ static unsigned int wdt_get_time(struct watchdog_device *wdog)
 
 	superio_select(data->sio->addr, W83627HF_LD_WDT);
 	timeleft = superio_inb(data->sio->addr, data->reg->timeout);
+	if (data->minute_mode)
+		timeleft *= 60;
 	superio_exit(data->sio->addr, data->sio->cfg_leave);
 
 	return timeleft;
@@ -492,7 +520,7 @@ static int wdt_probe(struct platform_device *pdev)
 	wdd->ops = &wdt_ops;
 	wdd->timeout = WATCHDOG_TIMEOUT;
 	wdd->min_timeout = 1;
-	wdd->max_timeout = 255;
+	wdd->max_timeout = WATCHDOG_MAX_TIMEOUT;
 
 	switch (chip) {
 	case nct6102:
@@ -514,6 +542,8 @@ static int wdt_probe(struct platform_device *pdev)
 	watchdog_set_nowayout(wdd, nowayout);
 	watchdog_stop_on_reboot(wdd);
 
+	wdt_set_timeout(wdd, wdd->timeout);
+
 	ret = w83627hf_init(wdd, chip);
 	if (ret)
 		return dev_err_probe(dev, ret, "failed to initialize watchdog\n");

-- 
2.56.1

