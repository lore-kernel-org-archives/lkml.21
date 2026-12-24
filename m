Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798074221;
	b=U8+EpH0DPhVxK8xK1usk80ECJMl4XXiNsE2T2EcWvTq2VbYdjS2nfUX7AYnC4huFJEAk
	 uv2uI1eBZvMYlqgQEL8a84RuEFmI2dm50uHS4Xd1Zl2lebKSbxvmatvMSTUWWs24FGnFo
	 7uE3inUQFT+e1RTgn5CTbvXluSz2Fsh3jmSuWjq4ryD5ML8bnJ90E3AVv3BhlmYnvcilq
	 JTGMWFGxcVy2LEnbFxCrZ/g5ApDxbfKqDEY6qt7sAUhvJXzk0UIfiKvCMz2ShxzJgoNvc
	 sNxBEnGqn6Ks0noD+KBgJx0D+6ucyagsvPS65aZGrSTSvW/0QmqgEvSlFphnkpExYUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798074221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Vi3gS9CqEY7tJVnNa0ceZbPUAzVL0gXW0HcjqT/m3Ds=;
	b=1cqKxExFQDYgthe2chT8DujWqnAH+6n1ntDZd6TT3WC+qE4oU9KXL49f2yQWTFGYhj9z
	 fZgaETW+3FhzdoUZS0rYPbnX4ZG+theHyoBYINUC39e3QFaDcQUGuq55hvaAk6htSthtl
	 qi/tseu7NbJbE4nxh7ofdDkZjR89Yf+uCAB/R9cZjV/OP4cyCVyG5qyCJQWE3PkW6Pfy6
	 3uGfDPlcLcP4IFHEXhsSGwsAilxowxKQD+l5Mo8Z6tsdixZdLIzcnMvwWttKOulRVxoGQ
	 HDJTabk7jaQCEWVUWzDc7FN/Pi4nxw93O7QRnl7Gtb2kjDESvmN1rVAczMJHQ1tXq9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z5keFI5t;
	arc=none smtp.remote-ip=209.85.161.42
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7E3B606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 01:03:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7E3B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z5keFI5t
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-71e0105c82aso1205055eaf.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:03:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798074220; x=1798679020; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Vi3gS9CqEY7tJVnNa0ceZbPUAzVL0gXW0HcjqT/m3Ds=;
        b=Z5keFI5tfIAOvtuiR6Nfo2LF61RTrt3Cp+7R7BZi0HgbQ2BvNifkEqxwwM6J/aety8
         wuPhjFXfetass7DoTx+GbY3qNKzanGe06pcY0Z9JIyyk2ojD03xjuHuM9/QWxwqxfxof
         QBA4q9Yc8uB2TI7ZUvNBc6bKgnu5tPNkFeE/u6W2VaDgxVFmTMWU16NcMznZAQw55dIe
         AKPnLp+8fWOcHeR90bivkEpTAYaOLY/5B3GZuGIQ9UMCiIBqrEjdVABqeA0W0EhdO6Tc
         4pa3m8gwSt1vA0vv+mbuktPd6E9H/mQ8LQ4FlcX7w41BM7sacmyGKpSAMJ6ElVF6ThQE
         idkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798074220; x=1798679020;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vi3gS9CqEY7tJVnNa0ceZbPUAzVL0gXW0HcjqT/m3Ds=;
        b=zQ0sKTzjOUcgM55Pn8Tba53JHMRgz6Q8N8zbfqLkq4R21oaPnxFpb4YF/Hv16nZehv
         5FIKu3OZA2+aSt+p0VkG0V64oV6naHbGrf5Rh05IvBLGOlM+OWqbhfARzeRnvUlbTB3G
         wJ7mOZJ5j38BoIVCNdZn7o0Av1q2/v4jw18VAXIamAd/wAu3BUpRIyYSpyaQ6KjVK1Md
         U+X73gVDi0Pdy5qOP0d2xkArytnBmXN3dPQcPuwhhOdoPX6YO3dW98Ss5rQKsBkoAELy
         OWqVh+gxEfkXYWtlfR4bs4YbMHmhRZqhBLwRP79WK9XFTWPwLmglMpdXR0CW7vysasHw
         VHyg==
X-Forwarded-Encrypted: i=1; AL+hErFcBq4BTJeTyQIeJS65Vma402CwqofEQkTK/Uk/frkocneZ5W2eX/wHkbdr7rxrudWKJLu9N+f1UHwtlPM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCV86s1b06vulMPmr22lET/H2fBX+0xJOTVoM+EEkPiQtYuRqz
	2KQAgyLhOLwH7sayA5cE5oCR2iSH6ALBjkQWeKazec39V+C00R/VQeME
X-Gm-Gg: AZFdTZc+7E6cwZFStGuBJIy6qxMLYsEQNwAvXlRDH9XaFxRE3xPmdB6sa7mVY68rkqJ
	FppXYXlPYhKJ58JbiH0B6Aba/tb2r4ZEXXbRK0Z4AULzkt/GNVxH9hl4qVH9eMQLtyZEi0I3gs1
	lOrPXEoAfMdKyk7OrRralKrQOWUmZ9Glg+PgRoorbZIoj+WTlR6j7LRvBQ00BXxhGUbLsT5yC4d
	HNN6r5hwPF3mtYPltwxjeGZuNuPGZlrK6zYUcnPr3LvzBrZhgsru1jh2BOcTqPx5vUx6dM0zjJA
	pyhXf6zU9QjS7eSYL72byWEon17gCEbkOoGlAKTsDB0/3QV3DndCJxNIJv83kZgFO4npc+psnn/
	IZQFErv+11sBgLTP06LA85WDamtLTm0ylFWSGHRDRfalfJmXu3FF8+s+ubaVDM8mj5dAjirpPR3
	E1rri67ooz3q/7knmrIKWy3fpVsxxtAzgBGTVRW9RAQr2ZBOqB0jWNIBAmMQaBKk7fRqF0i52OW
	hpJ932RxuUTcYH/8uZBhpIZls7dOn6ZMAWRRc1sAfQVgWKqjS8diN98uICOxFXep7yjeo3UNIe5
	rbJdj4gACrgstpr0hjT2rQyQXhGOqTFpiUZJkfGjPEA/mUoksfyOzxSbyP5fO0XPWRiKB9V/Sgr
	zbZysG/QTGa/RfaRpLkUQLWMRK8zmiVc=
X-Received: by 2002:a05:6820:c2c6:20b0:728:b3fe:18e8 with SMTP id 006d021491bc7-73ac74ec183mr4236638eaf.69.1798074219615;
        Wed, 23 Dec 2026 17:03:39 -0800 (PST)
Received: from rain.luddy.indiana.edu (rain.luddy.indiana.edu. [129.79.247.43])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6b8164fcsm11275724eaf.13.2026.12.23.17.03.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:03:39 -0800 (PST)
From: Gengda She <sgd1818520@gmail.com>
To: Sebastian Reichel <sre@kernel.org>,
	Steffen Dirkwinkel <s.dirkwinkel@beckhoff.com>
Cc: Luyao Bai <bailuyao1997@gmail.com>,
	linux-pm@vger.kernel.org,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <linux@weissschuh.net>,
	linux-kernel@vger.kernel.org
Subject: [PATCH] power: supply: core: register LED triggers outside extensions_sem
Date: Wed, 23 Dec 2026 20:03:27 -0500
Message-Id: <20261224010327.3592841-1-sgd1818520@gmail.com>
X-Mailer: git-send-email 2.34.1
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

Since commit 25453aaffac0 ("power: supply: hold extensions_sem when
creating LED triggers") __power_supply_register() calls
power_supply_create_triggers() with extensions_sem held, and that
function calls led_trigger_register(), which takes LED subsystem locks.
In the other direction, activating a power supply trigger on an LED
reads a property of the supply with LED locks held, and the property
read takes extensions_sem. Commit 64dd6edfc421 ("power: supply: core:
Fix extension related lockdep warning") had removed this lock order. It
is back, and lockdep reports a possible circular locking dependency
when a power supply trigger is selected for an LED.

Only the two power_supply_has_property() calls need extensions_sem.
Make them under the lock in power_supply_create_triggers(), register
the triggers after it is dropped, and call
power_supply_create_triggers() outside the extensions_sem section of
__power_supply_register() again.

A static analysis script flagged the lock ordering. An AI assistant
helped review the finding and draft the fix, test steps and commit
message.

In QEMU with test_power and CONFIG_PROVE_LOCKING=y, writing
"test_ac-online" to the trigger file of an LED produced a lockdep
report before the fix. Repeating the test with the fix produced none.

Fixes: 25453aaffac0 ("power: supply: hold extensions_sem when creating LED triggers")
Signed-off-by: Gengda She <sgd1818520@gmail.com>
---
 drivers/power/supply/power_supply_core.c |  8 +++---
 drivers/power/supply/power_supply_leds.c | 33 +++++++++++++++---------
 2 files changed, 25 insertions(+), 16 deletions(-)

The test checked lockdep and did not reproduce an actual deadlock.
test_power registers its battery extension after the supply itself,
so the test did not cover a supply that already had an extension
when the triggers were created.

An extension that is registered after the two properties were looked up
still gets no triggers because power_supply_register_extension()
does not create them.

diff --git a/drivers/power/supply/power_supply_core.c b/drivers/power/supply/power_supply_core.c
index 8196d23af534..c2b64ef650df 100644
--- a/drivers/power/supply/power_supply_core.c
+++ b/drivers/power/supply/power_supply_core.c
@@ -1838,11 +1838,11 @@ __power_supply_register(struct device *parent,
 	if (rc)
 		goto register_thermal_failed;
 
-	scoped_guard(rwsem_read, &psy->extensions_sem) {
-		rc = power_supply_create_triggers(psy);
-		if (rc)
-			goto create_triggers_failed;
+	rc = power_supply_create_triggers(psy);
+	if (rc)
+		goto create_triggers_failed;
 
+	scoped_guard(rwsem_read, &psy->extensions_sem) {
 		rc = power_supply_add_hwmon_sysfs(psy);
 		if (rc)
 			goto add_hwmon_sysfs_failed;
diff --git a/drivers/power/supply/power_supply_leds.c b/drivers/power/supply/power_supply_leds.c
index 538cc0440e53..7a33b1f36dcf 100644
--- a/drivers/power/supply/power_supply_leds.c
+++ b/drivers/power/supply/power_supply_leds.c
@@ -137,9 +137,6 @@ static int power_supply_create_status_triggers(struct power_supply *psy)
 {
 	int err = 0;
 
-	if (!power_supply_has_property(psy, POWER_SUPPLY_PROP_STATUS))
-		return 0;
-
 	power_supply_register_led_trigger(psy, "%s-charging-or-full",
 					  &psy->charging_or_full_trig, &err);
 	power_supply_register_led_trigger(psy, "%s-charging",
@@ -170,9 +167,6 @@ static int power_supply_create_online_trigger(struct power_supply *psy)
 {
 	int err = 0;
 
-	if (!power_supply_has_property(psy, POWER_SUPPLY_PROP_ONLINE))
-		return 0;
-
 	power_supply_register_led_trigger(psy, "%s-online", &psy->online_trig,
 					  &err);
 
@@ -187,15 +181,30 @@ void power_supply_update_leds(struct power_supply *psy)
 
 int power_supply_create_triggers(struct power_supply *psy)
 {
+	bool has_online, has_status;
 	int err;
 
-	err = power_supply_create_online_trigger(psy);
-	if (err)
-		goto err_remove;
+	/*
+	 * Check the properties under extensions_sem, but register the
+	 * triggers without it: led_trigger_register() takes LED subsystem
+	 * locks, and activating a trigger takes extensions_sem under them.
+	 */
+	scoped_guard(rwsem_read, &psy->extensions_sem) {
+		has_online = power_supply_has_property(psy, POWER_SUPPLY_PROP_ONLINE);
+		has_status = power_supply_has_property(psy, POWER_SUPPLY_PROP_STATUS);
+	}
 
-	err = power_supply_create_status_triggers(psy);
-	if (err)
-		goto err_remove;
+	if (has_online) {
+		err = power_supply_create_online_trigger(psy);
+		if (err)
+			goto err_remove;
+	}
+
+	if (has_status) {
+		err = power_supply_create_status_triggers(psy);
+		if (err)
+			goto err_remove;
+	}
 
 	return 0;
 

base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
-- 
2.43.0

