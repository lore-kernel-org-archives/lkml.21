Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798750562;
	b=jHVqMYEEr5UO8UPqgWjgMdsYiNqMGrhOtTpImI/avsTGdgNlZLYdtH68YYtTfUovGG2I
	 9/2TCVUsmccvrf08UIydM6nidl8mCjSAE5i69Qfp24yoiJ8SYM2wbDzrnLiK/CHQSCfd1
	 ZBivplo95IU4Yb0Ithbyh1ZIaVjBnQuhI3jJmaXQVd0xdexe6JLD3TTVcfjdFzmCEl6ot
	 Ra2LEkhMNzaWu+HuTsgec7nMOsC/nrEpjpXxoSUtQ9tU0ceatUprjg35/7JuMk8RqBDwt
	 Mf+fIY+qxm6+gyMhAFTv7z0mA2kbKRcYWaZiH7i1rZdOVZ6wAOpTmchepKV05ofV8Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798750562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nvWQka6ODPiiFbIjjc5vu63OGZIEIg+/50+wj0SC/Ow=;
	b=5DIdrYziTTH7nvGNBbcimIp523jsDknqwStT/UT7rbrP3rvlCbSmehBw1YGfnztsbH2f
	 0tZ1o9rqIUVlJxhIkLlYyEGdX+im1qodICL327yDQCj1wKXNVtCZBnsJsM99CFmVbRh3G
	 oug0rwEAzrGZDk6Lri5EKs78HVurkk7WPoGjvlun7cNhyu+PaIp5+V3X3SeML63zh982e
	 2aruR764mkJdiCtKfzIaO+k009fS6VstHrFD0byYmq73YKDd8FXkCgUG3LEThtMjg0F6u
	 iu7MqJXjq+FJChvsUETkTKv2voxGM3vs3/FBPc1OJtTc7IDNGYkaQj37w6KR26nddFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hdSKZ2h+;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02912606A6B1
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 20:56:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02912606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hdSKZ2h+
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-387486ad5abso15935652eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 12:56:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798750561; x=1799355361; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nvWQka6ODPiiFbIjjc5vu63OGZIEIg+/50+wj0SC/Ow=;
        b=hdSKZ2h+e4GdzQ5jnX7JJ7x2+pHXsOUMoKRgjEYQF0704uAsdfYlfgQXQof8vig3NS
         YIeDOuAj1V/UdUvDecf7NKfug0vgnRpOYkUzRrdfM0UwT26glrB2/ucPmej8Nl0obqbk
         TCsDuPGOSEQgiTLvhIXpZZVaOR9uab2Xe+FjBUiHPt8AGDmGVGSlBWq6hmK4DBGNTEVP
         bzaYLSLB6U5mrtcV+gVWqpzi7AllK0JEJunufA0xjAuJqOQWeASW4Qu8u6ftafZaZUTO
         rBlMwoXNO8txEWLtYdsHDJZUJTismo3OG0JwE9O4SVhAX+Yp/lvezBQy/V/Ezws8ssjg
         7Mfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798750561; x=1799355361;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nvWQka6ODPiiFbIjjc5vu63OGZIEIg+/50+wj0SC/Ow=;
        b=HujvelhBnTSpyYMQc4Pp/qbw767aS/X2AC/n6wcz5sPi36ZgjQLCt3Ai05YBm0gr6P
         +Q6wpDpPf5ODLizyaL4P27vRq142zmb6YrGczYiGS7867ZL2jFQOgdPw9uu9g4VchU5J
         GJxdQ/0PSAxv1i+kbDZrXmg38Ra8q3Bb2fcVtEfY4x5UY36FXYYTfuwhDwHRHbexwvp6
         hRbZ1XSgOfkVcqI/OzyWhhxFAWwh4lB7E6MNdZmlX9SoCL0bBqlmpXEcc3FSp+Srn7uC
         NQKNqZs7UFFETjxW2eppy6ewlpwhNc1v00QZXRQwAjHIDocC169ijUjNpTTMnc0/EIo6
         z1Sg==
X-Forwarded-Encrypted: i=1; AL+hErHXXAcmnfJuJYruCs5CtpHttHxW3udKI92J15DrzTenRZcx5MbiL52je3OKtqFl241/J3cDe3aZsi0CXIM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFeLGpjMDiQEz7xrVz4tW/uJPOkDe1eas2XAYprdZnq0IGBq4BZ
	Iqej4RopgbgQbQwBp5D5h2aod9b2Wkw0xHFy6j7eS9qeMv4hqvlARZgwY5ENDA==
X-Gm-Gg: AZFdTZdJ1CBo2u1sNBlCXC4r55KkFOgXzKGzmAQHNKR4kaToCBHW5yGCPYU3pSWinVh
	Lth/LshelR4DEU1yKfMSXIlThigR53vL71f46t0UptguQABS61tx9TbRe39Pi7d1WvWLe8Z1hZV
	vas3pZJtrarY6wsfSAwwI7Go9Dgaq6QOVIIxy2m/GBaZMEfb18bKGs9XiGQkZxIO3/45TC8Dc3F
	0Q2OVi8iiBk4UveXNKfWWEZ+NKXfpBJ6jvaI3qRWTTWyXaluSG2OLyY9SpJAsM9RFQusxSsuY6F
	SVfy2yIhvU3+tIAq4kKeneLwdU+tRl8dC6zEm7X6a1O5e/3du5KyYT+A5tEL5Fywa9eF4MZMYvb
	YbuqnoJN2hKTMYiYCtUeFd7zELdfJUGif3TZjxtbIaG8zClUAgARuPRbVRGpDpm98eyzOHu2Ce3
	Y4B9/i2zq9kjGMwRJn7xSgoeru7o1CJbwnOA7iT7ro0fOplh3sIHV/Tjj7q2+Lc9uy+sbZJLWow
	eX0cJLIsy3ZpDgc+xMwqGucQ4j2D1UCQyRGj6MrxBcSMCK7HGJJYzHf8AmfcJ+LufMvBvsNac7/
	hrGPL/z6/48DLqzpNNIv6TFfqw0xPg==
X-Received: by 2002:a05:7301:9f04:b0:385:4c54:3c8c with SMTP id 5a478bee46e88-38b180cde9amr44493413eec.1.1798750560971;
        Thu, 31 Dec 2026 12:56:00 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm86673377eec.11.2026.12.31.12.55.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:55:59 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Jijie Shao <shaojijie@huawei.com>,
	Simon Horman <horms@kernel.org>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	David Yang <mmyangfl@gmail.com>,
	Herbert Valerio Riedel <hvr@gnu.org>,
	Danny Kukawka <danny.kukawka@bisect.de>,
	Mugunthan V N <mugunthanvnm@ti.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	linux-mips@vger.kernel.org (open list:MIPS),
	linux-kernel@vger.kernel.org (open list),
	Manuel Lauss <manuel.lauss@gmail.com>
Subject: [PATCH net v9 11/15] net: phy: support MAC-managed PHY startup and suspend
Date: Thu, 31 Dec 2026 12:55:15 -0800
Message-ID: <20261231205519.1376908-12-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261231205519.1376908-1-f.fainelli@gmail.com>
References: <20261231205519.1376908-1-f.fainelli@gmail.com>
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

Au1000 needs the PHY to supply MII clocks while it initializes the
MAC. It must wait until the MAC is ready before allowing link changes.
Calling phy_resume() and then phy_start() invokes the driver's resume
callback twice. A driver that enables a clock in resume can acquire
an extra reference on every reopen.

Add phy_start_resumed() to start link management without repeating
the resume callback. The caller must prevent state machine work
between resume and start. Au1000 uses polling and stops the state
machine before changing PHY power.

Also provide phy_suspend_for_pm() for a MAC that can leave a wake
source powered. Report success when phylib skips suspend for WoL,
while preserving driver errors including -EBUSY. Keep the existing
phy_start() and phy_suspend() interfaces and behavior unchanged.

A MAC that stops a running PHY for system sleep also needs to know
if the driver failed to suspend. phy_stop() discards this error.
Provide phy_stop_for_pm() for polled PHYs. Drain the poll before
halting the PHY, then call phy_suspend_for_pm() outside the PHY
mutex and return the result to the caller. The MAC can unwind the
stop if the PM core is going to abort suspend. Keep phy_stop()
unchanged for existing callers.

This is a prerequisite for "net: au1000: keep the MAC stopped until
the PHY link is ready" and "net: au1000: stop the MAC before PHY
suspend during system sleep".

Sashiko AI review prompted the PHY power sequencing audit. A host
test using phylib and simulated clock operations reproduced the extra
resume. A simulated PHY timeout also reproduced the lost suspend
error. OpenAI Codex assisted with implementation and testing.

Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
---
 drivers/net/phy/phy.c        | 89 +++++++++++++++++++++++++++++-------
 drivers/net/phy/phy_device.c | 26 ++++++++++-
 include/linux/phy.h          |  3 ++
 3 files changed, 99 insertions(+), 19 deletions(-)

diff --git a/drivers/net/phy/phy.c b/drivers/net/phy/phy.c
index fce9bc7be330..ae5cb367badd 100644
--- a/drivers/net/phy/phy.c
+++ b/drivers/net/phy/phy.c
@@ -1655,21 +1655,18 @@ void phy_state_machine(struct work_struct *work)
 	_phy_state_machine_post_work(phydev, state_work);
 }
 
-/**
- * phy_stop - Bring down the PHY link, and stop checking the status
- * @phydev: target phy_device struct
- */
-void phy_stop(struct phy_device *phydev)
+static int phy_stop_internal(struct phy_device *phydev, bool for_pm)
 {
 	struct net_device *dev = phydev->attached_dev;
 	enum phy_state_work state_work;
 	enum phy_state old_state;
+	int ret = 0;
 
 	if (!phy_is_started(phydev) && phydev->state != PHY_DOWN &&
 	    phydev->state != PHY_ERROR) {
 		WARN(1, "called from state %s\n",
 		     phy_state_to_str(phydev->state));
-		return;
+		return -EINVAL;
 	}
 
 	mutex_lock(&phydev->lock);
@@ -1689,27 +1686,55 @@ void phy_stop(struct phy_device *phydev)
 	state_work = _phy_state_machine(phydev);
 	mutex_unlock(&phydev->lock);
 
-	_phy_state_machine_post_work(phydev, state_work);
+	if (for_pm)
+		ret = phy_suspend_for_pm(phydev);
+	else
+		_phy_state_machine_post_work(phydev, state_work);
 	phy_stop_machine(phydev);
 
 	/* Cannot call flush_scheduled_work() here as desired because
 	 * of rtnl_lock(), but PHY_HALTED shall guarantee irq handler
 	 * will not reenable interrupts.
 	 */
+
+	return ret;
 }
-EXPORT_SYMBOL(phy_stop);
 
 /**
- * phy_start - start or restart a PHY device
+ * phy_stop - Bring down the PHY link, and stop checking the status
  * @phydev: target phy_device struct
+ */
+void phy_stop(struct phy_device *phydev)
+{
+	phy_stop_internal(phydev, false);
+}
+EXPORT_SYMBOL(phy_stop);
+
+/**
+ * phy_stop_for_pm - stop a polled PHY and report suspend errors
+ * @phydev: started PHY device
  *
- * Description: Indicates the attached device's readiness to
- *   handle PHY-related work.  Used during startup to start the
- *   PHY, and after a call to phy_stop() to resume operation.
- *   Also used to indicate the MDIO bus has cleared an error
- *   condition.
+ * Like phy_stop(), but return the result of phy_suspend_for_pm().
+ * The caller must serialize PHY state changes and prevent new work
+ * from being queued. The PHY remains halted on a suspend error.
+ *
+ * Return: Zero on success, including when keeping the PHY awake for
+ * WoL, or a negative error code.
  */
-void phy_start(struct phy_device *phydev)
+int phy_stop_for_pm(struct phy_device *phydev)
+{
+	if (phydev->irq != PHY_POLL)
+		return -EOPNOTSUPP;
+
+	/* Drain the poll before entering PHY_HALTED so a queued worker
+	 * cannot run the suspend callback and discard its result.
+	 */
+	cancel_delayed_work_sync(&phydev->state_queue);
+	return phy_stop_internal(phydev, true);
+}
+EXPORT_SYMBOL_GPL(phy_stop_for_pm);
+
+static void phy_start_internal(struct phy_device *phydev, bool resume)
 {
 	mutex_lock(&phydev->lock);
 
@@ -1722,8 +1747,8 @@ void phy_start(struct phy_device *phydev)
 	if (phydev->sfp_bus)
 		sfp_upstream_start(phydev->sfp_bus);
 
-	/* if phy was suspended, bring the physical link up again */
-	__phy_resume(phydev);
+	if (resume)
+		__phy_resume(phydev);
 
 	phydev->state = PHY_UP;
 
@@ -1731,8 +1756,38 @@ void phy_start(struct phy_device *phydev)
 out:
 	mutex_unlock(&phydev->lock);
 }
+
+/**
+ * phy_start - start or restart a PHY device
+ * @phydev: target phy_device struct
+ *
+ * Description: Indicates the attached device's readiness to
+ *   handle PHY-related work.  Used during startup to start the
+ *   PHY, and after a call to phy_stop() to resume operation.
+ *   Also used to indicate the MDIO bus has cleared an error
+ *   condition.
+ */
+void phy_start(struct phy_device *phydev)
+{
+	phy_start_internal(phydev, true);
+}
 EXPORT_SYMBOL(phy_start);
 
+/**
+ * phy_start_resumed - start a PHY that is already awake
+ * @phydev: target PHY device
+ *
+ * Like phy_start(), but skip the driver's resume callback. Use this
+ * when the MAC needs the PHY clocks before it can handle link changes.
+ * The caller must keep the state machine stopped from resume until
+ * this call, including preventing PHY interrupts from queuing work.
+ */
+void phy_start_resumed(struct phy_device *phydev)
+{
+	phy_start_internal(phydev, false);
+}
+EXPORT_SYMBOL_GPL(phy_start_resumed);
+
 /**
  * phy_mac_interrupt - MAC says the link has changed
  * @phydev: phy_device struct with changed link
diff --git a/drivers/net/phy/phy_device.c b/drivers/net/phy/phy_device.c
index 06c5a8c8cc2a..855e6cfc6282 100644
--- a/drivers/net/phy/phy_device.c
+++ b/drivers/net/phy/phy_device.c
@@ -2085,7 +2085,7 @@ int phy_attach_direct(struct net_device *dev, struct phy_device *phydev,
 }
 EXPORT_SYMBOL(phy_attach_direct);
 
-int phy_suspend(struct phy_device *phydev)
+static int phy_suspend_internal(struct phy_device *phydev, bool allow_wol)
 {
 	struct net_device *netdev = phydev->attached_dev;
 	const struct phy_driver *phydrv = phydev->drv;
@@ -2098,7 +2098,7 @@ int phy_suspend(struct phy_device *phydev)
 			      (netdev && netdev->ethtool->wol_enabled);
 	/* If the device has WOL enabled, we cannot suspend the PHY */
 	if (phydev->wol_enabled && !(phydrv->flags & PHY_ALWAYS_CALL_SUSPEND))
-		return -EBUSY;
+		return allow_wol ? 0 : -EBUSY;
 
 	if (!phydrv->suspend)
 		return 0;
@@ -2109,8 +2109,30 @@ int phy_suspend(struct phy_device *phydev)
 
 	return ret;
 }
+
+int phy_suspend(struct phy_device *phydev)
+{
+	return phy_suspend_internal(phydev, false);
+}
 EXPORT_SYMBOL(phy_suspend);
 
+/**
+ * phy_suspend_for_pm - suspend a PHY unless it must stay awake for WoL
+ * @phydev: PHY device to suspend
+ *
+ * Like phy_suspend(), but allow the system to sleep when phylib keeps
+ * the PHY awake for Wake-on-LAN. Drivers with PHY_ALWAYS_CALL_SUSPEND
+ * still get their suspend callback.
+ *
+ * Return: Zero on success or when keeping the PHY awake, or the error
+ * returned by the PHY driver, including -EBUSY.
+ */
+int phy_suspend_for_pm(struct phy_device *phydev)
+{
+	return phy_suspend_internal(phydev, true);
+}
+EXPORT_SYMBOL_GPL(phy_suspend_for_pm);
+
 int __phy_resume(struct phy_device *phydev)
 {
 	const struct phy_driver *phydrv = phydev->drv;
diff --git a/include/linux/phy.h b/include/linux/phy.h
index 21afc2082b17..3d857991e23f 100644
--- a/include/linux/phy.h
+++ b/include/linux/phy.h
@@ -2191,6 +2191,7 @@ void phy_device_remove(struct phy_device *phydev);
 int phy_get_c45_ids(struct phy_device *phydev);
 int phy_init_hw(struct phy_device *phydev);
 int phy_suspend(struct phy_device *phydev);
+int phy_suspend_for_pm(struct phy_device *phydev);
 int phy_resume(struct phy_device *phydev);
 int __phy_resume(struct phy_device *phydev);
 int phy_loopback(struct phy_device *phydev, bool enable, int speed);
@@ -2206,7 +2207,9 @@ struct phy_device *phy_connect(struct net_device *dev, const char *bus_id,
 void phy_disconnect(struct phy_device *phydev);
 void phy_detach(struct phy_device *phydev);
 void phy_start(struct phy_device *phydev);
+void phy_start_resumed(struct phy_device *phydev);
 void phy_stop(struct phy_device *phydev);
+int phy_stop_for_pm(struct phy_device *phydev);
 int phy_config_aneg(struct phy_device *phydev);
 int _phy_start_aneg(struct phy_device *phydev);
 int phy_start_aneg(struct phy_device *phydev);
-- 
2.53.0

