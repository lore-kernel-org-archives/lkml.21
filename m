Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796132682;
	b=2g6saGDi6WGlUuIPlA5I78C/LBX4pC5x+1Zi6Ad9JpfmLErzfI7tIBJJURzOuiw8jIWu
	 FBSCFXKrf9kILkWu/NW3CoJRax9bCtCB8EBYFbnwet/zFgTHHihxwd2ECsKf1Lpf8MOYI
	 2v+M/GYY7BwUDSjWPKP4q2qIW1PLpkM9G0bFr3aG9/rh2CshrrU2L+5aIgbO3teVlxQzX
	 IjVLZ/AVCffW7heeW0ew64+S5jbmXKNGYy2y26RVpMVUp7g9EA/+kjGUwOReZCoU3Mp5d
	 5oiiDhMmL7Jih+QkZ+pJZa/oAcKBqQ54gHRt0w+SFhOjeImfWOKG4ijpdUA8+ADUR3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796132682;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=k6pUM3LWhHWfbVEbZBq6AG7JXaf1E/QiRc28CRVro3w=;
	b=3NwAdFGHLG/WIGNUPNE/XuemScVyzOvN12QZULfG5XIXtnH9W86daSTx0MP80ghPNbZI
	 uB6NpGnQMlIbgIcOco6UF3xt7qA8adl30mEZhNi/n3jcqnTlw059dfXO/N/NSlOs4LGL7
	 7NhiBePzXl37Z53I5wBLC3NQetRH752bUKChiUeiKPrptPGyDcgpw7CQXc7bGDvx5Zsdq
	 VGU0RwrGzJd0ESkMZn/tiY862tAoC72MdMse/j6ag57Q1C6ermJBulUs150UHfcYfkiEZ
	 hVMM8+h/itGHOe8HoLlJC3lVDu50mTvlcyC3vb2CLzYKLTutgHFKsVdcVzul5166TUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xzYoRo37;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70844606A681
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 13:44:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70844606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xzYoRo37
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so150329155e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 05:44:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796132681; x=1796737481; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=k6pUM3LWhHWfbVEbZBq6AG7JXaf1E/QiRc28CRVro3w=;
        b=xzYoRo37v5tqFYQ1hygS9Cw/B1OaqVMTWQ/6CBKakOAaBJbI7/etQ8OgI7OAfU0uEh
         psRrQkqFXy9MNfTjedN8jlZBuAONwbts+UehXHDllYL01HFgwVojtCs08h6kAyU6m/d/
         x/OdcgkFqWROalWHTpd2SRjSeCzSg40kc+Oz2oBGaRgnmo6KD9c1hDYMcLZf4nrzqYq0
         5onf2cPdNSkOy6rnGCBsVmAxSo0CQ51bidc9L1qK5XWmLkCP/0AZ2nmXyW3r3DbpVzFn
         n98qU8JE2KRM14asi0m9YOAlSE0Z4CvQFdJKZK8NXnXEZEYRNvj9WEp0u+PPHkjGW3jD
         aoww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796132681; x=1796737481;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=k6pUM3LWhHWfbVEbZBq6AG7JXaf1E/QiRc28CRVro3w=;
        b=Xvz3sURgMDQN7h7CxA+KaiSiYipAqB8RZEmz2bZWByUIFmzmQM4BZaJRcJfYWpDifs
         Z8N5Y+6e037+JZ79/Y3YSyVDv4Y1ugQ05z7L7BGQOnMeCeYyY5UsnqqrtO+RtF4bLgY4
         Oe7OyekVEM5DNwsoYdP1zesY4eSLAhIxplHVSB4pGobZMLZzOj9kIKkehx+BJvPTN2Iv
         gSUfNNJurVFERcWDIWmo/EC35VwzEF4NAETDP2b44OkYZiItFiM0tMLyUdcKmZu1zCpk
         NxIjQpW3xTqeJfWhVg0OWcYqXhJ/FPzNbqhOyNUiykjscs2ejUADzSNXN/b2Os6p0tL1
         ydeg==
X-Forwarded-Encrypted: i=1; AL+hErGeLzQtJBEgSe6aXpRJijY/lUCsU+FU67IPt8S6oKNiX4wViHz1fGyZAErGymGK6eFprTFeiHY2hNRgTi0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9snoL8Z3aEJYYcHgve7afmfVw24A8C+Ci29+OlmrMTQhiHJLut
	1v6D9dwRnLnvHlv5HPvGurjR7TZbJMq+dOjg0KEkmAOSYKKLUj/szWDm
X-Gm-Gg: AZFdTZdvvEg42pXIuHLYTK3CaCruDVRotM39jj55A60tL0fWiZWIATduKKlQ/4QYENz
	ttfdYI3gACw+92eYLYzAYWQAA2jC8Xn524BElel691MDS16xDLgv4hWLInoX3hnKA7CQa9LoVS1
	og8rntvqck/8FHyE3HD7TVNRdKjDMGeZdAGoae7oE+06F6H0thlCDTtAML9wwk5k5qg2X0lMQ9z
	UoWS03mnuppUez/xBBe2UK4gfkx9ojTZwcC2gtcrimU8/b/bwnGMmo3yDMMLACogz6mS33Ic/Pq
	/BquXOyVP6txyPzE3rQ9IPEgELxvSrBhezw5/GEZ/vWwBwDbIXV7thrlly0e4BhdWbwSqTMSaLt
	qozUXijg2ekVnYvrP1hMkuAvIChLP/2Bd1ky1MnQTri/c2kNarlxsq+6jEW5ZaJfZy/JTsYv+QO
	dZJNIx7ILBwnDyZjCM4OUWqizf6VSexlqVSiKAVyUQsplhv4pEWEwc5QVABtsTXY04cfKyhGWk4
	3zu1STuoSViJXko2o6TjJ4DqsARzD6cx/hB4KhzAXnV7fysStRKe6yL9ZnONc7pVTUp08m0vtmT
	8V84Fit79gJw1/1TyJfpHm8p31rLv+romUJ+pXIZ4ghgVcNf2hOl3dqs87NPfAFNj/QhwOIXI2C
	JlLFp3uOyQiEgmWBT/g==
X-Received: by 2002:a05:600c:37c6:b0:4a1:88df:8a2a with SMTP id 5b1f17b1804b1-4bb88812a84mr756509745e9.13.1796132680686;
        Tue, 01 Dec 2026 05:44:40 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ab65cb4341sm70195987f8f.4.2026.12.01.05.44.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:44:40 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Qingfang Deng <dqfext@gmail.com>,
	SkyLake Huang <SkyLake.Huang@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Ahmed Naseef <naseefkm@gmail.com>,
	Joris Vaisvila <joey@tinyisr.com>,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH net-next v6 2/6] net: phy: add additional helper for PHY package
Date: Tue,  1 Dec 2026 14:42:03 +0100
Message-ID: <20261201134415.137116-3-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201134415.137116-1-ansuelsmth@gmail.com>
References: <20261201134415.137116-1-ansuelsmth@gmail.com>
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

Add additional MMD helper for modify/set/clear and poll register in
addition of read and write. These additional helper follow the same exact
implementation of the normal PHY helper.

Also add a helper to derive the offset of the passed phydev in the PHY
package from the PHY package base address.

These additional helper limit complex code in the PHY driver that requires
additional operation on the PHY package like specific PHY calibration that
needs to operate on a specific PHY address of the package.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/net/phy/phy_package.c | 59 ++++++++++++++++++++++++++
 drivers/net/phy/phylib.h      | 78 +++++++++++++++++++++++++++++++++++
 2 files changed, 137 insertions(+)

diff --git a/drivers/net/phy/phy_package.c b/drivers/net/phy/phy_package.c
index 735806c5bea8..6235762d28c0 100644
--- a/drivers/net/phy/phy_package.c
+++ b/drivers/net/phy/phy_package.c
@@ -75,6 +75,21 @@ void phy_package_unlock(struct phy_device *phydev)
 }
 EXPORT_SYMBOL_GPL(phy_package_unlock);
 
+/**
+ * phy_package_offset - get the PHY offset relative to PHY package base addr
+ * @phydev: PHY device that has joined the package
+ *
+ * Returns PHY offset relative to PHY package base address.
+ */
+u8 phy_package_offset(struct phy_device *phydev)
+{
+	struct phy_package_shared *shared = phydev->shared;
+	u8 base_addr = shared->base_addr;
+
+	return phydev->mdio.addr - base_addr;
+}
+EXPORT_SYMBOL_GPL(phy_package_offset);
+
 static int phy_package_address(struct phy_device *phydev,
 			       unsigned int addr_offset)
 {
@@ -179,6 +194,50 @@ int __phy_package_write_mmd(struct phy_device *phydev,
 }
 EXPORT_SYMBOL(__phy_package_write_mmd);
 
+/**
+ * __phy_package_modify_mmd - modify MMD reg relative to PHY package base addr
+ * @phydev: The phy_device struct
+ * @addr_offset: The offset to be added to PHY package base_addr
+ * @devad: The MMD to write to
+ * @regnum: The register on the MMD to write
+ * @mask: bit mask of bits to clear
+ * @set: new value of bits set in mask to write to @regnum
+ *
+ * Convenience helper for modifying a register of an MMD on a given PHY
+ * using the PHY package base address. The base address is added to
+ * the addr_offset value.
+ *
+ * Same calling rules as for __phy_modify_mmd();
+ *
+ * NOTE: It's assumed that the entire PHY package is either C22 or C45.
+ */
+int __phy_package_modify_mmd(struct phy_device *phydev,
+			     unsigned int addr_offset, int devad,
+			     u32 regnum, u16 mask, u16 set)
+{
+	int addr = phy_package_address(phydev, addr_offset);
+	int new, ret;
+
+	if (addr < 0)
+		return addr;
+
+	if (regnum > (u16)~0 || devad > 32)
+		return -EINVAL;
+
+	ret = __phy_package_read_mmd(phydev, addr_offset, devad, regnum);
+	if (ret < 0)
+		return ret;
+
+	new = (ret & ~mask) | set;
+	if (new == ret)
+		return 0;
+
+	ret = __phy_package_write_mmd(phydev, addr_offset, devad, regnum, new);
+
+	return ret < 0 ? ret : 0;
+}
+EXPORT_SYMBOL(__phy_package_modify_mmd);
+
 static bool __phy_package_set_once(struct phy_device *phydev, unsigned int b)
 {
 	struct phy_package_shared *shared = phydev->shared;
diff --git a/drivers/net/phy/phylib.h b/drivers/net/phy/phylib.h
index c6e26ac6b28f..1abfe367cde4 100644
--- a/drivers/net/phy/phylib.h
+++ b/drivers/net/phy/phylib.h
@@ -12,8 +12,10 @@ struct mii_bus;
 
 struct device_node *phy_package_get_node(struct phy_device *phydev);
 void *phy_package_get_priv(struct phy_device *phydev);
+
 void phy_package_lock(struct phy_device *phydev);
 void phy_package_unlock(struct phy_device *phydev);
+u8 phy_package_offset(struct phy_device *phydev);
 int __phy_package_read(struct phy_device *phydev, unsigned int addr_offset,
 		       u32 regnum);
 int __phy_package_write(struct phy_device *phydev, unsigned int addr_offset,
@@ -24,6 +26,82 @@ int __phy_package_read_mmd(struct phy_device *phydev,
 int __phy_package_write_mmd(struct phy_device *phydev,
 			    unsigned int addr_offset, int devad,
 			    u32 regnum, u16 val);
+int __phy_package_modify_mmd(struct phy_device *phydev,
+			     unsigned int addr_offset, int devad,
+			     u32 regnum, u16 mask, u16 set);
+
+/**
+ * __phy_package_set_bits_mmd - Convenience function for setting bits in a register
+ * on MMD relative to PHY package base addr
+ * @phydev: the phy_device struct
+ * @addr_offset: the offset to be added to PHY package base_addr
+ * @devad: the MMD containing register to modify
+ * @regnum: register number to modify
+ * @val: bits to set
+ *
+ * Same calling rules as for __phy_package_modify_mmd();
+ */
+static inline int __phy_package_set_bits_mmd(struct phy_device *phydev,
+					     unsigned int addr_offset, int devad,
+					     u32 regnum, u16 val)
+{
+	return __phy_package_modify_mmd(phydev, addr_offset, devad, regnum, 0, val);
+}
+
+/**
+ * __phy_package_clear_bits_mmd - Convenience function for clearing bits in a register
+ * on MMD relative to PHY package base addr
+ * @phydev: the phy_device struct
+ * @addr_offset: the offset to be added to PHY package base_addr
+ * @devad: the MMD containing register to modify
+ * @regnum: register number to modify
+ * @val: bits to clear
+ *
+ * Same calling rules as for __phy_package_modify_mmd();
+ */
+static inline int __phy_package_clear_bits_mmd(struct phy_device *phydev,
+					       unsigned int addr_offset, int devad,
+					       u32 regnum, u16 val)
+{
+	return __phy_package_modify_mmd(phydev, addr_offset, devad, regnum, val, 0);
+}
+
+/**
+ * __phy_package_read_mmd_poll_timeout - Periodically poll a PHY register relative
+ *                                       to PHY package until a condition is met
+ *                                       or a timeout occurs
+ *
+ * @phydev: The phy_device struct
+ * @addr_offset: The offset to be added to PHY package base_addr
+ * @devaddr: The MMD to read from
+ * @regnum: The register on the MMD to read
+ * @val: Variable to read the register into
+ * @cond: Break condition (usually involving @val)
+ * @sleep_us: Maximum time to sleep between reads in us (0 tight-loops). Please
+ *            read usleep_range() function description for details and
+ *            limitations.
+ * @timeout_us: Timeout in us, 0 means never timeout
+ * @sleep_before_read: if it is true, sleep @sleep_us before read.
+ *
+ * Returns: 0 on success and -ETIMEDOUT upon a timeout. In either
+ * case, the last read value at @args is stored in @val. Must not
+ * be called from atomic context if sleep_us or timeout_us are used.
+ */
+#define __phy_package_read_mmd_poll_timeout(phydev, addr_offset, devaddr, regnum, val, \
+					    cond, sleep_us, timeout_us, sleep_before_read) \
+({ \
+	int __ret, __val; \
+	__ret = read_poll_timeout(__val = __phy_package_read_mmd, val, \
+				  __val < 0 || (cond), \
+				  sleep_us, timeout_us, sleep_before_read, \
+				  phydev, addr_offset, devaddr, regnum); \
+	if (__val < 0) \
+		__ret = __val; \
+	if (__ret) \
+		phydev_err(phydev, "%s failed: %d\n", __func__, __ret); \
+	__ret; \
+})
+
 bool phy_package_init_once(struct phy_device *phydev);
 bool phy_package_probe_once(struct phy_device *phydev);
 int phy_package_join(struct phy_device *phydev, int base_addr, size_t priv_size);
-- 
2.55.0

