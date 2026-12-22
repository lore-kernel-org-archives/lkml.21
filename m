Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797961567;
	b=E8d529QDkXIhgbenCn7USIt+0JlF9OW0yneRMuhZE8/dz5QvgImCQ+EjVcC8QwvNQcdO
	 4bZ7L+nUdXHVQmkIuubA38z6N4klLScXQzH2C5m4F8Ga6n9THIXpymjfiBcjQ/t4zpLFP
	 o41SM7peHg9FuG73xvdWqKP2tcVQSZli3fws7OnZ7VHBHuot0OcXR3G0fa0iHXOWJ5WtA
	 boqNvDnYxoLcZ1c0krV8UGT/7LrGtXa8TngMAGcwqZkrYpcBF93U8SYoTcmLeyoZrE9FA
	 3bHQfDibOBnUMILJgl4j1Zsvf7f8bxE6n74N0mZL/Xp5Gli6M1B//CkQmaJdBb7pKvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797961567;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=utEnQuz9qOH4RLcUizRoSigCkAcc3hwGQ4IWeO9o3Ho=;
	b=J/Tx7lhxgM1Vmq6UFi6ItURAzLG/2qbH+BBscT0sUV6P56YncDh1EsTu5NBP+bll2WWO
	 jDPS8lqUpzc9nwVqj+o/WhRqrMUdVh2pE6ppz2Re4Ygw6s/aaXDzx83WL+qoymouQ9aSb
	 k9JMQ5Cexdun5/t37eykoTYTK20mMPPwT23BNIthaMq73QQW53eH9v40IszKYCrU38UZO
	 lIZPF2QhismNPc5QSoajEh0mOa7QbqqyQR984UmtdEtGlDvcBpWDyrMqXsz+2lqiEgvO5
	 4tmHOsFh8HfMA2ocvcfU1lXZ6dTBWX8N9yug73KwHbsC1PF1lbB5yXmVSzM8UsJuJww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L6pUk9nU;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51E33606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 17:46:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51E33606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L6pUk9nU
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b589050416so889594c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 09:46:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797961566; x=1798566366; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=utEnQuz9qOH4RLcUizRoSigCkAcc3hwGQ4IWeO9o3Ho=;
        b=L6pUk9nUhCYXdSw/oL6d4q14srlF0KEYasI8fs/2jx3ChfEjtLHhQlhJt+DFOa7Edg
         iLBu2JS6mWiaxRf7lhGmeESljmqQIGDGY9Iy5yAqv+HOQyA4rIu4akZdSgqNrKK6rWY+
         3zg+O05vbQvvVmWfkBPq8KD5+py1Brcbgs1vhUNu10Iu0jWFWfP1csUHgxmnsOaaAgWx
         NUhPymLnwDRAI491jC/heKCyQ6CXOIEcNDl+XoGUxWrfiyK+B5sSgpuHQfUfkv17oZRp
         2nCgpWwo80nZV1QGIcTI+XZBJzkWN3YPQryac7HuzYpGXPRiBDNQIGSmmqTo8NIOmUpX
         4tHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797961566; x=1798566366;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=utEnQuz9qOH4RLcUizRoSigCkAcc3hwGQ4IWeO9o3Ho=;
        b=mVbWvJAiXn/dvuKrPRrT3guwQ8xDGVK3OZfQCvVhK7oD+KGEgxLtTbt4dRHi1PIEfZ
         RbPA0cp/AajX0vaEPEu1rY3z3bBPU9LDOix7UYf1fVekBLdNr690klkLZ/uY3hfvGrk/
         5TF1tpzpUYar/DXo0wcAqJbslE7DaTzQwCtOz5Lpa2qicdhymhpE0rFj2EmkwTEcrxlD
         d2wHMB/2HlM5KsbkC8UBwuj2bM6MgxwHr7j6icnNY7dfMh2dD5s98tu/dc+8kcbGAGb2
         TL1c1rgIykx7eKoHzQuVFDo3j3etw3FR8Qs9FxmNB/dN7VKDz8gP0vBTaD+8t6Mc6Irg
         kXYA==
X-Forwarded-Encrypted: i=1; AL+hErETfR6RAUKnnR6vG12PiP+IXfyPX19xsKN6EJeWwOOvAGI7s3/LEkBA46neHI28siu5omefWO4PXdzTdio=@vger.kernel.org
X-Gm-Message-State: AB4q+uFTvGu7oU/tlo1p6cBTPrx2XvQjDRaG/qBNgK4uIuR1rRCVctza
	6g6dr1kUv7nYVniKsITCG2nfvgr8APGql92bP5JDia0ReY7jQHaiRQ+3
X-Gm-Gg: AZFdTZcm23wI4B30w+stT9QIkV43SIu1OI+A/P1Q5Kxd6cYtYoYYbhz6DoGtSyFARb3
	GNDjNl5lRBeSCtK6FSxV5A2wYnxCviR/bX9O68ANDSGS9t9gyK0jtx+1Vc2Z/MK1LSjP5y6zf2D
	cAYeaEsm4PdUeygCsHrYKTBPxX1M/O9reI15mT2Lt6DjXfm1HXaguvo5q4ZbH6ysMhJttzCfIm7
	bWnZousHjHuu0p+MOhBrwP/aoT8LYxBkq87RCmHBlQyaPKbjghEN/5nTP6MdDwi+B9aNUBfa5j5
	YeS9z1hQ9mgTfLnJk4rAwPKvInrEBKRZI3X6dUVEHN0jQekLprJAewelGht8hvn5zTWi8mp1wNt
	/cdYs4o/s3gcu9b9mdi7+90eJygLMORdxL/72UQ6VUAEa1fe6/QPzzjQmNHnZLSLn5I3nxRd305
	y742uXTk7Q3TAhWnUyKRqgSRSLZhTGPxHkJUcjoDFhxNZNwhfhBbnzBlOP3PXDTWyTk+R6e4hQG
	z5z9wx1E9SsQiYKiXgi2rw8tV7qPneRQBgtqknGN6SPj9RNkcttl4V2N6//HBE/peNv7oOcYAyo
	hGeptx5dc7U0AfjgaMjrNB+KzHDq8g==
X-Received: by 2002:a05:701a:cc4f:10b0:1a4:c892:b14f with SMTP id a92af1059eb24-1c9b8188813mr2281863c88.29.1797961566314;
        Tue, 22 Dec 2026 09:46:06 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm33569833c88.9.2026.12.22.09.45.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:46:00 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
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
	linux-kernel@vger.kernel.org (open list),
	Manuel Lauss <manuel.lauss@gmail.com>
Subject: [PATCH net v8 09/12] net: phy: add helpers for MAC-managed PHY power transitions
Date: Tue, 22 Dec 2026 09:41:30 -0800
Message-ID: <20261222174133.2885567-10-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222174133.2885567-1-f.fainelli@gmail.com>
References: <20261222174133.2885567-1-f.fainelli@gmail.com>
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

Au1000 needs to recover the PHY before enabling the MAC and to stop
the PHY before gating the MAC clock that supplies MDIO. Setup errors
and Wake-on-LAN both affect whether it is safe to suspend the PHY.

Add phy_init_hw_and_resume() for a stopped PHY. On initialization
failure, honor the suspend state left by phy_init_hw(). A successful
soft reset clears that state. If a suspended PHY has no soft reset
and configuration fails, invoking the suspend callback again could
unbalance resources such as a PHY clock.

A failing resume callback may have already powered up the PHY. In
that case clear the cached state so cleanup can try to suspend it.
Drop the PHY lock before checking WoL, since the driver's get_wol
path can take the same lock. Preserve the original setup error.

Add phy_suspend_for_pm() for callers that can leave a wake source
powered. Return success when phylib skips suspend for WoL. Propagate
all driver errors, including -EBUSY from a PHY_ALWAYS_CALL_SUSPEND
driver. Keep phy_suspend() semantics unchanged for existing callers.

Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
---
 drivers/net/phy/phy_device.c | 64 ++++++++++++++++++++++++++++++++++--
 include/linux/phy.h          |  2 ++
 2 files changed, 64 insertions(+), 2 deletions(-)

diff --git a/drivers/net/phy/phy_device.c b/drivers/net/phy/phy_device.c
index 06c5a8c8cc2a..a6720ce35870 100644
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
@@ -2141,6 +2163,44 @@ int phy_resume(struct phy_device *phydev)
 }
 EXPORT_SYMBOL(phy_resume);
 
+/**
+ * phy_init_hw_and_resume - initialize and resume a stopped PHY
+ * @phydev: PHY device to bring up
+ *
+ * The caller must serialize this with other power transitions and keep
+ * the PHY state machine stopped. On failure, try to suspend the PHY again
+ * before the caller removes access to the MDIO bus.
+ *
+ * Return: Zero on success or the original setup error.
+ */
+int phy_init_hw_and_resume(struct phy_device *phydev)
+{
+	int ret, err;
+
+	ret = phy_init_hw(phydev);
+	if (!ret) {
+		mutex_lock(&phydev->lock);
+		ret = __phy_resume(phydev);
+		/* A failed resume may already have powered up the PHY. */
+		if (ret)
+			phydev->suspended = false;
+		mutex_unlock(&phydev->lock);
+	}
+
+	if (ret) {
+		/* On init failure, keep the suspend state left by reset.
+		 * Checking WoL can take phydev->lock.
+		 */
+		err = phy_suspend_for_pm(phydev);
+		if (err)
+			phydev_warn(phydev, "failed to suspend after setup error: %d\n",
+				    err);
+	}
+
+	return ret;
+}
+EXPORT_SYMBOL_GPL(phy_init_hw_and_resume);
+
 /**
  * phy_reset_after_clk_enable - perform a PHY reset if needed
  * @phydev: target phy_device struct
diff --git a/include/linux/phy.h b/include/linux/phy.h
index 21afc2082b17..64069320e853 100644
--- a/include/linux/phy.h
+++ b/include/linux/phy.h
@@ -2190,7 +2190,9 @@ void phy_device_free(struct phy_device *phydev);
 void phy_device_remove(struct phy_device *phydev);
 int phy_get_c45_ids(struct phy_device *phydev);
 int phy_init_hw(struct phy_device *phydev);
+int phy_init_hw_and_resume(struct phy_device *phydev);
 int phy_suspend(struct phy_device *phydev);
+int phy_suspend_for_pm(struct phy_device *phydev);
 int phy_resume(struct phy_device *phydev);
 int __phy_resume(struct phy_device *phydev);
 int phy_loopback(struct phy_device *phydev, bool enable, int speed);
-- 
2.53.0

