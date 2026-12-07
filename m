Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796607372;
	b=ac6EG2Ude2LW45xYbcbGvC0GGdD7vExROG9BPUtTihFwyxVx4vxGiRXJokxJfmRllBrv
	 W7MlS1xDDahOnXMaoZlZ7mXtOGrsgJEk3AWJZfMbwa/JI1zOYLWhsa9V1QoqJ6ghQQ5xq
	 nSISxTY9ZXvqbKyPKO712GQZzPzxUyB6pXm91HHYUxp/n5Xo1OXCvGPU5+dAOYqtWKK7r
	 LlPcArCJWsPt/ITb+bzoNb3WzFzFdWsLgCMJmjj+RUldgY9TMbF2IQgEO6/kOv/r+LLRC
	 uadwnuJa2c2RjyBIBnGZ67zVr5KgTJgzVqa27hOOdpB3/EO/vNXxQv5iz5OJXQsdQ5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796607372;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=k6pUM3LWhHWfbVEbZBq6AG7JXaf1E/QiRc28CRVro3w=;
	b=RkI7jX7nxjYyxIVe6phme6hyUSNE3vn3cyGTs42iai/46IZyd5VbJ1KioURFIDQNL4lW
	 jNoW0VeX5faow3Gmwfm3934s3acByu4u9T26OWohgy1t8t8sJ45eoa8IZIwHie/gfojtz
	 /0JrFh1jJD2h9ilUf6eD7cKTmU+T7TU5C8DFsLEvNPfbTZjTjtqvXqPSjthuF0pBh5ojm
	 +7nYWj22hm2MRhe17oQuV0pQFcQ6Cp9+TPl5CzyQjSuiDhaqsVdzK2RXd1rUKDn50HQFL
	 pK2HGipM88wpNdHclnTFbTOSfkFTW/GdRuio09pJT9wxZofOqtL0liVeKrG7agBbrsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WqTMW9aJ;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76ACE606A690
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 01:36:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76ACE606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WqTMW9aJ
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-498f5fa5103so1793301f8f.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 17:36:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796607371; x=1797212171; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=k6pUM3LWhHWfbVEbZBq6AG7JXaf1E/QiRc28CRVro3w=;
        b=WqTMW9aJSLdkUSDIIis0UHtHxD25t5+zCemZCulSmiqxuYtUTuSrmCD9vll+RlPmKc
         T3filHQpfn3xqvC/UPuPtjifKhj8APzHgbrBlpG7IOXgLbyGVSQ++KQnjg5xrQcPh3Fu
         LQa8/kL3Q1zwekLPVRCamgeI3S94HrfKE30Es8avARL37tFWDkCJGdaJHQIPy31y2Mjd
         autntzD2+TbXf4EFGwqlVW/dLGwZV5Eeay7k7czp6gw2OiX0ipggUCN/ixIuVaary0MP
         0+Eht0Yj38oGJkhIr2P4M8NedmR5Z1zZxcGn6raCEhO85gpCMolqWTKL6vuV4b4zal+n
         +y+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796607371; x=1797212171;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=k6pUM3LWhHWfbVEbZBq6AG7JXaf1E/QiRc28CRVro3w=;
        b=RVhgGg9y367v43jy8NJKfEh18oVFsC/01JWYQWLDvHhAU2LYDn3NsodgVQQ7meaXlK
         GllHWepboQ/8nOWtvdKWiN3s/NboemLGLCsjRahdkuMJZkLnuy+xZHSDZXt0QMqIEp29
         3+hYhpe4091te8DbFD3YFAfs8anBCcqeG5YGhokouDbHv36I9b96ojXMbpaY1Bu3M7m0
         vgxA0ltEgno2B8kI16NWKjx2+igVFFukAZu0CgMPUwJkt8o4FGcC/CsdtlK1LHypfUzV
         F4CRYs3YuBR1w5HuVXSgKuA1rj6hARdWAQR/OKmXgne8C68bmzWauqcIJrcWgUnoKQzf
         GSkw==
X-Forwarded-Encrypted: i=1; AL+hErFZuy9636rK2a/nL5CYOm7MZpGqJuXyplpj20gBdt+OOs2Dcdu22pT5DiplU+/Mh6YiHt4n1SF7B0CUskU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHeXX3iClCEumA+vxE1gxno8FZfOpMM+BMMc2/cmgIRNcufzvqM
	WLo97xLTcIXBGukv8NpB4l3Dq13M9z+4guCZfdW5/rgI3TwLMWIB3bUa
X-Gm-Gg: AZFdTZc4vyix1GuuDD/3LpGEvvGFSnxUvLLn88a/kb9o4h1GXMho5U/nz0xV14Sq0vZ
	wCMdYXSIhwHpHCmxy/l81GSbyfEi85NGaCg2lRZ0jq7yVhOiaWTnZChSWVPwYTGK/5V2UWuAXBf
	M+yTxBS4XyTZUHzQRHUgq1lKaisQcZxLt80tPuDR1UGidUYqTFpp0Ho8cVu+rk0gFzc2k7nwfEs
	qxVWf2hdVggG59fg40TlRrvnDvcJ0TPQ0HoXb2v41ASAWh17Fj8IFHfj/wXkQHCBNuqwD2iTt6C
	ND37UInkjLiz0Cn7hWyUr2TbKvsbR9CSpLnFKMFKOHiEqvQNHqyesU458/a8zFF86ErqgNygkky
	hKDZS92HVQC6DYCSwAsqLqyOOzCvEN+kTtHmMjLuZUq4dmzpKZCm0spzikZFXhTgOOJJ7xusG47
	HDqrqKSay53AFaKA4WhOWXibbp/x83nRNY1ybbkWavEfxgU5t+rgO1K+WHJRUIJmWvOLjCZulCI
	Edu/7v5Wf0u/nmyN4mEbH8MBlslEWl9EzGoYanY3NQNng9we9y/CTrIMgdw5bsgB9drsnAbRT/E
	0cDuXHGI0GLoKbcmzxp9fTAYEq4Th7LU55hKqjN1926q0W7mc/wwqg0tZ9Pd1hkGgcwI8k4XHIW
	pd+Z20tdDgIJa/bDBrQ==
X-Received: by 2002:a05:6000:4a01:b0:490:a481:7ac8 with SMTP id ffacd0b85a97d-4d1e8dbcc68mr15103618f8f.29.1796607370684;
        Sun, 06 Dec 2026 17:36:10 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4d1723b8a92sm20367225f8f.19.2026.12.06.17.36.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:36:09 -0800 (PST)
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
	Joris Vaisvila <joey@tinyisr.com>,
	Ahmed Naseef <naseefkm@gmail.com>,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH net-next v7 3/7] net: phy: add additional helper for PHY package
Date: Mon,  7 Dec 2026 02:35:31 +0100
Message-ID: <20261207013537.329845-4-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261207013537.329845-1-ansuelsmth@gmail.com>
References: <20261207013537.329845-1-ansuelsmth@gmail.com>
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

