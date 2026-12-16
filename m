Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797404311;
	b=IXSm3KRrTs4ethk0QckMCiDX5VYKqMBFT3i52394seEhyHBxKkl5syTCPWm0fqR7dTo5
	 2MUYWqrISDTbJs4cFGMcwOdhAEIK9JvcJhuEzFcpzDH+kSpc5TFFlXSbjrxW1LL5jbpYW
	 J0cdyPIpgk03/FgpDHoO5p/0c2uZYgYD7667r/HN2uG4ujnXbwbEKr3Ln2mPpSoFUd5y8
	 XrXxwn0/k16Ay/2miTbyHqWV+0nTuLNqrsNGaNrvEQbKZ1Rv33VgpsUDjiQiqXBc8y5Nm
	 nKkoh/hGQJ3gs61ZBGekAYceBgatzCseKEN9LeTt30KaPHACB2J705z3eT8TC/eTbGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797404311;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MyBLBGHONiN06l4Fp4IoYwQYv/hXboAZ0s1oha6VRrw=;
	b=vmAMYHs3H4cBjNsU4cUqHzWRtC160ioPxSC4uOWlE6WrF15PUxvbaqxVOXWLyD7/P/P5
	 /3egwsdCM4ZPOvy0QFF262Tjl+GSY5OU8fPOf26xodLO2qeztfGqGDc3WVas+0GZEJ07P
	 Fh0NFZXeDzOnA8qOhRCHFgJTxtq88/YIsj8Tdin/xWTofxpYiQUO5DL4VSYV6+aFESvwK
	 1GnrX+glu+xKGPWn7ISX++g9hSl2+vBZln1xyVEVd07juvPQFeReEL4PU67amVFu2m+WL
	 maIWiJEayjqUk2wccf5OiUmKxoc9cfC5WqabB6gv2pz2LCs9SxULtn6ZdQWI6DGemzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LfPg2gF8;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4CE1606A33A
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 06:58:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4CE1606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LfPg2gF8
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd8494aa62so13969825e9.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:58:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797404308; x=1798009108; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=MyBLBGHONiN06l4Fp4IoYwQYv/hXboAZ0s1oha6VRrw=;
        b=LfPg2gF8AB/fEeZ6XnvtDvGL/i3PmMnx/AWz9n9m1sFhP8Ablbpq+rzDXyq53dszlJ
         dvN/Rjcuuey0zV+bJCw4s22VzrJzeDp+R9xe0rAtN2R6FOGNgA9kk8gWxsjC+yxSGOhp
         3X19b28zKhH0rdej/cg4tdg7fsMi/yZhvNXQ3zAfIzmX9avcBo/yM9ea4424UTYzyQ7/
         kkTQ9d4ck+YZAIjM56L9LFOajHeNJG2XhSA1ghDKub2dEfJJEwB84kHh+jT2ohtmxQG/
         1+/q4j64hleN+BZCKguIXQ517RMJXWSpMc2H5ByBCX1cwbBR7Vxmbl9tLkDysmQ3dubl
         Jwjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797404308; x=1798009108;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=MyBLBGHONiN06l4Fp4IoYwQYv/hXboAZ0s1oha6VRrw=;
        b=tacRO6SG5Fams7kg7jW5WSmCEsnzajUfnb5eawD2191FM+ujxZfi1b3R8uUJNPaUoO
         nM9+6kMpvRYkqCaOmyAlKWMEGRR7vgntyRuFKLZimaKj7UbPNTf9fCjT+EjuLRKy5KSl
         Tutifu2cai0Ds5c/p5lc0g4EzaeS966z0fJveatzx6ZD7yBCxZXgPZvgJXhmf7eJQdZI
         PG0mNO2fYXUUmdKmJPTtkl5cXu9x1zCZOR5ufutZ9xvVgxQhd+DA6i1VOysxQInD8110
         Dwul3vcjrBb2S3kswhgYvkDuLFcNDwP4774kLc513f8/lbykTKbU64tq2cr+3Q/n9mH+
         KgaQ==
X-Forwarded-Encrypted: i=1; AL+hErEbUm6R9yHFSv9e/aL8CY0DMJjqg39nnRGc+caQeiJyhdIqlQ8PXeupQxKp/nljKrQNJJvyipAsh7r3Geo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHiP2Jzyj05jhoi3H1flqdSk8VectW1AhEqKPGikS4cI6kX+7Cd
	t9SmPHS2QaaX29GqQzhYQnReJmsK/oJtBHG96kYWhoWr0P1Id6wTZ8hL
X-Gm-Gg: AZFdTZduw1EfPd/BcfxLxncVlN6X7EgbXzcaEohE6H3wipU0J8hC16kgnzEKktlPz+N
	nrRo0FywbtmbIJByYvIJhPPsc7z7EH+ppeo3lO+CVZv0wfUp3Wtq2a8WokzjDi+scAoE1ruSPBa
	kNjnx2SXMiOozRJ9+JqHGSaga6ooTz4WyTgbSTXsdzviSKYJ+L1S+cqwv1zPNzCQve3MFVLK5jR
	F6lP0iPUpicCl+CxE3v8EjuURZaCEciQj6mOXW8DIrVhuRQaK4kOx0g2rvCG6pPKUu2+29Cm3EH
	GKylxPyLNNsqazg/7T3gKkRODuaZoZWeVukbeE27fHV2UkpXy3O9jOmYT47gbk6O+D4T7AhcWJW
	BjfGNcJQroHbDN2S8Y4093Ao9SIloF3Q92P+tRtMDvEmBcW82y2Bzj0Spd733kSjTh748FT1Vld
	shLutht5LKC2hx+Ul7dfauBFHH10Q3QnCNexOEOdHfrNC7wejJZVjHh8fP8B8LC7wT8uTvOM+Y9
	eHwUBF4J2VzM01SwAVODr7lJWUUmmXabzpgwrkrbPFTpstkz87whj9mDxy0b6W9nm7eOlGcBKG0
	TbQvSTbkppi+Zat6cV9MC3jHi3gcr5w+erfXjNe1ajHNEOOlCw0dYwhAv/4PDwQ+ifkQXsXeAc7
	Xdu96eyLPCx+EyakoosFdyEoiisn4YEt7bLSeHf5+AIo37+3Q8NpZeDI=
X-Received: by 2002:a05:600c:5250:b0:4bc:3509:a3b8 with SMTP id 5b1f17b1804b1-4bd936bde90mr22997005e9.22.1797404308209;
        Tue, 15 Dec 2026 22:58:28 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm177643475e9.15.2026.12.15.22.58.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:58:27 -0800 (PST)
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
Subject: [PATCH net-next v8 3/7] net: phy: add additional helper for PHY package
Date: Wed, 16 Dec 2026 07:58:07 +0100
Message-ID: <20261216065812.1788737-4-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261216065812.1788737-1-ansuelsmth@gmail.com>
References: <20261216065812.1788737-1-ansuelsmth@gmail.com>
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
 drivers/net/phy/phy_package.c | 61 ++++++++++++++++++++++++++
 drivers/net/phy/phylib.h      | 82 +++++++++++++++++++++++++++++++++++
 2 files changed, 143 insertions(+)

diff --git a/drivers/net/phy/phy_package.c b/drivers/net/phy/phy_package.c
index 735806c5bea8..d97e636ee85f 100644
--- a/drivers/net/phy/phy_package.c
+++ b/drivers/net/phy/phy_package.c
@@ -75,6 +75,21 @@ void phy_package_unlock(struct phy_device *phydev)
 }
 EXPORT_SYMBOL_GPL(phy_package_unlock);
 
+/**
+ * phy_package_offset - get the PHY offset relative to PHY package base addr
+ * @phydev: PHY device that has joined the package
+ *
+ * Return: PHY offset relative to the PHY package base address.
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
@@ -179,6 +194,52 @@ int __phy_package_write_mmd(struct phy_device *phydev,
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
+ *
+ * Return: 0 on success or a negative error code on failure.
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
index c6e26ac6b28f..73c28183003f 100644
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
@@ -24,6 +26,86 @@ int __phy_package_read_mmd(struct phy_device *phydev,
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
+ *
+ * Return: 0 on success or a negative error code on failure.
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
+ *
+ * Return: 0 on success or a negative error code on failure.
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

