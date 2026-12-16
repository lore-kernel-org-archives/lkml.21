Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797405751;
	b=QfFe6zXCG4in79DYTODCz8fV/YCWBaezid1DAzZ0VUv7XwMjNxtjNjAu7JbTvwBXTNop
	 JfvdGqf4c8rexzfmnM+jvgpUzbSgAGRrlYBJNqW6TB+7PjlH6KZsX25WHHJPp30/IVSDF
	 FM7D4XIH6ivzVFVhYWUFvwvgdCCD1XnWqYJd5v0QyP4WSdFSHfXsSgxRMseEoIU9KaWTY
	 CiBFhScxTSqIQoPNdnmLPzY6Z75/Hnu+d0RawnbVS85RzJqil8d5p8zCgWuTNwfHe5qsn
	 hphYDOuBZCC9tgbI1PrbG+8JFad0Z0m67hHHjEsVd6UGU5h1I+VYT2E0lgLRnIXURlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797405751;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=BE24ghsB7lW+LlMAL0HMQYjuhZMkL9xWjNz/+cx92ZM=;
	b=nHuVJurbiu99DUKMAGJKS03xdUAsiwrMI9ppdx+5xhB94c7otQ2jTclxRhFbTRRhyuuu
	 WBVOziF64LmdYd9zx0pe1gNcBBpB/j2X8OFmK6PGYYriV4Xpo8d2eGsTaJE8KsG61vas3
	 eY9TqrXXoY+G+x1sdlDGJQUkiUHZE41LOEQCS6V/HHNSJF6vHMa5JNTM2kV6qNHCHbLtF
	 XyTNg6taemUiPAB7XYtSkNr3IJoifVW6/a2TYC/wQBWiQD2EQyVelbK0hYa3nSnXdapY/
	 KtBTDMMepD0shGZeAlyssI1KA7hLGDJIYbS8Kfoqty+dll6Gcd4wFzs4p6oAGHNAUQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D62D6606A33D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:22:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D62D6606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-921cf98f9e4so8791286d6.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:22:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797405750; x=1798010550;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BE24ghsB7lW+LlMAL0HMQYjuhZMkL9xWjNz/+cx92ZM=;
        b=ZMw/EYE1bEsPV7w0aFWImj9iBwV4V7eKQ0WIXIeOGKvb09TqqL5fL41Z8lWaWulr7c
         vdtda3lwvMXsRDE6EBYc8JpeikRJeZosXVgqXOWC0eEC7ntY15G0hRssFij0vvapBYoc
         5qVX7EFZaC3SGkMJIrxXeIHzxhK0uTKvCE0Y0uQFJdgRQtzGBuamsdSkIJl/irngrJmy
         0Po2HRxosQPMQgqsscDDlpcSFRWbdSq5wgmFk9sFmwoij3KuRQ9nowMUdeG/oNnxqLtI
         nOYoEcM5JXjxW9yGzEW43hxqDTEG3GeyySR6E6q658goKm1ZI5iocRLeC6Zif6//osir
         5OAg==
X-Forwarded-Encrypted: i=1; AL+hErHSCycJcDqV1s7N/ubA6KuyB8ljW93N3uftYB7s5C4DhPizoiKdoyLAaenu17et3+aEwRyTFKbsQnRCWWg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFAsauIInYYyWR8jHCQEl8vtH00XgUDe+t2VwCAH0YWl69EINF
	HicBo6LqBrU4+Sl6HrjjzAlqMOkECS6BwcJ8o5C3NhhMG2YSFoU3qein
X-Gm-Gg: AZFdTZeg8c9hiiAc3RIYxCzfj1uwaIrIerBpuFOXgF27H+KJkSFnZgjDKxApO5Ailr5
	mXWQKbhVBBYlTjpqPlSa8bCpyyLHAR5UOXFJuQe4/Ix7WGzrIJdVhVFu4PpNByfu+KNC00rgXE8
	9M0PQXyFVvs8cCoaOKUZS9fHvhD44i8jSKSfBpWcJw4FJLckGOKlP+FmlN8sqX8/FlpoUJWFVuG
	g9j7CZnfRmuURYVOqteI95ptDLyandifBg1FX0Ir6f361blf9REQV67pvjKNGDYK0UZXl2k9wbU
	2SY9NATb4KYs2rMcCFEvKOlJwRdj5tYSJHv6+eSyeU7I5ipbPCc7G1CK6m8iFRx5p2NG16bgSQw
	cxPZtBCVar8qhj6fSBTl73bnbWh8tuT4HKWhJuHDg6eoPDlK04F/2uCp0DyrYJ42aACQ9OvYKMY
	NwXlXS6G7Zn9MnVUp9OL3zHAlQGhJO1GO3tyJANUNgUUojl1NkD9OxyaGrXIdxtocr89LnyEZRm
	O4P/CPmhj2wNYQjizc4z1V5fZAxQs/t2pJnfUuaP1bW6Y22F8sttlhcOENjAmT45vfBvj9umB7m
	J/RhnWPGhWaUu6u9fuKnbpqHwgEjRUOJ6jj7LNvr6jqIPmZ1OPI79jflrkXMU+ljV/tOAcB76l8
	t8iErjqztqqH/S/xA7bTeM3Zyv+nAy3NsBxI+0fnc/Fbg5QUGxLeKqWDug09ya5LVQwjptJIiGB
	cHfVxKxOeQLxjBQqBcJK+na2X/ZWn0AezakpCjkHJcJitmng==
X-Received: by 2002:a05:6214:4991:b0:924:3760:c8f1 with SMTP id 6a1803df08f44-9243760c91amr23300496d6.51.1797405749735;
        Tue, 15 Dec 2026 23:22:29 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9243581e516sm12852896d6.27.2026.12.15.23.22.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:22:28 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Date: Wed, 16 Dec 2026 02:22:23 -0500
Subject: [PATCH iwl-next v5 3/4] e1000: attach a CE4100 PHY through phylink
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
Message-Id: <20261216-e1000-phylink-v5-3-61d881e9e2c7@telaak.dev>
References: <20261216-e1000-phylink-v5-0-61d881e9e2c7@telaak.dev>
In-Reply-To: <20261216-e1000-phylink-v5-0-61d881e9e2c7@telaak.dev>
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Russell King <linux@armlinux.org.uk>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Joseph Telaak <joseph@telaak.dev>
X-Mailer: b4 0.16.0

If the device's OF node has a phy-handle, let phylink connect the PHY
when the interface is opened; the PHY can be on any bus. The MAC adds no
RGMII delays: phy-mode goes to the PHY as is, and the RTL8211E test
board runs 1G with rgmii-id.

If the node has an "mdio" child, register the MAC's MDIO bus with the
devices it describes, with a fixed-link as well as a phy-handle. phylink
is set up first: the bus is only registered with phylink, and a deferred
probe then doesn't register the bus and bind its devices on every retry.
An mdio child with neither property is refused: e1000's own PHY code,
which scans the bus for a PHY, would drive the bus too. With phylink,
e1000's own PHY accesses are refused, so the bus lock alone serializes
MDIO accesses and they can sleep while they wait. The bus is
unregistered before the MDIO registers are unmapped.

With Wake-on-LAN enabled through ethtool, phy_suspend() leaves the PHY
up when phylink stops, so it keeps its link for the MAC's wake filters.
As the MAC manages the PHY's power, resume initializes the PHY again
before phylink resumes, since the PHY may have lost power and with it
its setup. phylib doesn't quiesce the PHY's interrupt for a MAC that
manages its power, so this holds the PHY's lock, as phylib does when it
resets a PHY itself.

Without an "mdio" child or a phy-handle, nothing changes.

Signed-off-by: Joseph Telaak <joseph@telaak.dev>
---
 drivers/net/ethernet/intel/e1000/e1000.h      |   1 +
 drivers/net/ethernet/intel/e1000/e1000_hw.c   |  63 ++++++++++++++
 drivers/net/ethernet/intel/e1000/e1000_hw.h   |   2 +
 drivers/net/ethernet/intel/e1000/e1000_main.c | 120 ++++++++++++++++++++++++--
 4 files changed, 180 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/intel/e1000/e1000.h b/drivers/net/ethernet/intel/e1000/e1000.h
index d01944eda1a17..9d98051a80a66 100644
--- a/drivers/net/ethernet/intel/e1000/e1000.h
+++ b/drivers/net/ethernet/intel/e1000/e1000.h
@@ -273,6 +273,7 @@ struct e1000_adapter {
 
 	/* structs defined in e1000_hw.h */
 	struct e1000_hw hw;
+	struct mii_bus *mii_bus;
 	struct phylink *phylink;
 	struct phylink_config phylink_config;
 	/* phylink's link state vs. MAC resets and TX enable */
diff --git a/drivers/net/ethernet/intel/e1000/e1000_hw.c b/drivers/net/ethernet/intel/e1000/e1000_hw.c
index f367b87938f14..1842fec4f16ca 100644
--- a/drivers/net/ethernet/intel/e1000/e1000_hw.c
+++ b/drivers/net/ethernet/intel/e1000/e1000_hw.c
@@ -6,6 +6,7 @@
  */
 
 #include <linux/bitfield.h>
+#include <linux/iopoll.h>
 #include "e1000.h"
 
 static s32 e1000_check_downshift(struct e1000_hw *hw);
@@ -2837,6 +2838,68 @@ static u16 e1000_shift_in_mdi_bits(struct e1000_hw *hw)
 	return data;
 }
 
+/* The CE4100 MDIO bus is only registered along with phylink, and e1000's
+ * own PHY accesses are refused then: the bus lock serializes these.
+ */
+static int e1000_ce4100_mdio_cmd(struct e1000_hw *hw, u32 cmd)
+{
+	u32 val;
+
+	writel(cmd | INTEL_CE_GBE_MDIC_GO, E1000_MDIO_CMD);
+
+	return readl_poll_timeout(E1000_MDIO_CMD, val,
+				  !(val & INTEL_CE_GBE_MDIC_GO), 50, 3200);
+}
+
+/**
+ * e1000_ce4100_mdio_read - read a register of a PHY on the CE4100 MDIO bus
+ * @hw: Struct containing variables accessed by shared code
+ * @addr: PHY address
+ * @reg: register number
+ *
+ * Return: the register value, or a negative error code.
+ */
+int e1000_ce4100_mdio_read(struct e1000_hw *hw, int addr, int reg)
+{
+	int ret;
+	u32 sts;
+
+	if (reg > MAX_PHY_REG_ADDRESS)
+		return -EINVAL;
+
+	ret = e1000_ce4100_mdio_cmd(hw, FIELD_PREP(E1000_MDIC_REG_MASK, reg) |
+				    FIELD_PREP(E1000_MDIC_PHY_MASK, addr) |
+				    INTEL_CE_GBE_MDIC_OP_READ);
+	if (ret)
+		return ret;
+
+	sts = readl(E1000_MDIO_STS);
+	if (sts & INTEL_CE_GBE_MDIC_READ_ERROR)
+		return -EIO;
+
+	return sts & 0xffff;
+}
+
+/**
+ * e1000_ce4100_mdio_write - write a register of a PHY on the CE4100 MDIO bus
+ * @hw: Struct containing variables accessed by shared code
+ * @addr: PHY address
+ * @reg: register number
+ * @val: value to write
+ *
+ * Return: 0, or a negative error code.
+ */
+int e1000_ce4100_mdio_write(struct e1000_hw *hw, int addr, int reg, u16 val)
+{
+	if (reg > MAX_PHY_REG_ADDRESS)
+		return -EINVAL;
+
+	return e1000_ce4100_mdio_cmd(hw, FIELD_PREP(E1000_MDIC_DATA_MASK, val) |
+				     FIELD_PREP(E1000_MDIC_REG_MASK, reg) |
+				     FIELD_PREP(E1000_MDIC_PHY_MASK, addr) |
+				     INTEL_CE_GBE_MDIC_OP_WRITE);
+}
+
 /**
  * e1000_read_phy_reg - read a phy register
  * @hw: Struct containing variables accessed by shared code
diff --git a/drivers/net/ethernet/intel/e1000/e1000_hw.h b/drivers/net/ethernet/intel/e1000/e1000_hw.h
index 31a916be4ec0b..74fec65188183 100644
--- a/drivers/net/ethernet/intel/e1000/e1000_hw.h
+++ b/drivers/net/ethernet/intel/e1000/e1000_hw.h
@@ -273,6 +273,8 @@ void e1000_set_media_type(struct e1000_hw *hw);
 s32 e1000_setup_link(struct e1000_hw *hw);
 s32 e1000_setup_forced_link(struct e1000_hw *hw);
 void e1000_set_fc_watermarks(struct e1000_hw *hw);
+int e1000_ce4100_mdio_read(struct e1000_hw *hw, int addr, int reg);
+int e1000_ce4100_mdio_write(struct e1000_hw *hw, int addr, int reg, u16 val);
 s32 e1000_phy_setup_autoneg(struct e1000_hw *hw);
 void e1000_config_collision_dist(struct e1000_hw *hw);
 s32 e1000_check_for_link(struct e1000_hw *hw);
diff --git a/drivers/net/ethernet/intel/e1000/e1000_main.c b/drivers/net/ethernet/intel/e1000/e1000_main.c
index 7519e56362023..e593a3a7ff7f7 100644
--- a/drivers/net/ethernet/intel/e1000/e1000_main.c
+++ b/drivers/net/ethernet/intel/e1000/e1000_main.c
@@ -943,6 +943,80 @@ static int e1000_init_hw_struct(struct e1000_adapter *adapter,
 	return 0;
 }
 
+static int e1000_mdio_read(struct mii_bus *bus, int addr, int reg)
+{
+	return e1000_ce4100_mdio_read(bus->priv, addr, reg);
+}
+
+static int e1000_mdio_write(struct mii_bus *bus, int addr, int reg, u16 val)
+{
+	return e1000_ce4100_mdio_write(bus->priv, addr, reg, val);
+}
+
+/**
+ * e1000_mdio_register - register the CE4100 MDIO bus from the device tree
+ * @adapter: board private structure
+ *
+ * If the device's OF node has an "mdio" child, register the MAC's MDIO
+ * bus with the devices it describes, so that their drivers probe. That
+ * takes phylink, set up first: e1000's own PHY code stays off the bus
+ * then. The bus goes before the MAC's registers are unmapped, so it is not
+ * device-managed.
+ *
+ * Return: 0 if there is no bus to register or it is registered, else an
+ * error.
+ */
+static int e1000_mdio_register(struct e1000_adapter *adapter)
+{
+	struct device *dev = &adapter->pdev->dev;
+	struct device_node *np;
+	struct mii_bus *bus;
+	int err;
+
+	np = of_get_available_child_by_name(dev->of_node, "mdio");
+	if (!np)
+		return 0;
+
+	/* Without phylink, e1000's own PHY code would drive the bus too */
+	if (!adapter->phylink) {
+		e_dev_err("an mdio node needs a phy-handle or a fixed-link\n");
+		err = -EINVAL;
+		goto out;
+	}
+
+	bus = mdiobus_alloc();
+	if (!bus) {
+		err = -ENOMEM;
+		goto out;
+	}
+
+	bus->name = "e1000 CE4100 MDIO";
+	strscpy(bus->id, pci_name(adapter->pdev), MII_BUS_ID_SIZE);
+	bus->priv = &adapter->hw;
+	bus->parent = dev;
+	bus->read = e1000_mdio_read;
+	bus->write = e1000_mdio_write;
+
+	err = of_mdiobus_register(bus, np);
+	if (err)
+		mdiobus_free(bus);
+	else
+		adapter->mii_bus = bus;
+out:
+	of_node_put(np);
+	return err;
+}
+
+static void e1000_mdio_unregister(struct e1000_adapter *adapter)
+{
+	if (!adapter->mii_bus)
+		return;
+
+	mdiobus_unregister(adapter->mii_bus);
+	mdiobus_free(adapter->mii_bus);
+	adapter->mii_bus = NULL;
+}
+
 static struct e1000_adapter *e1000_from_phylink(struct phylink_config *config)
 {
 	return netdev_priv(to_net_dev(config->dev));
@@ -1012,9 +1086,10 @@ static const struct phylink_mac_ops e1000_phylink_mac_ops = {
  * e1000_phylink_init - hand the link of a CE4100 to phylink
  * @adapter: board private structure
  *
- * If the device's OF node has a fixed-link, let phylink manage the link
- * and force the MAC to whatever it resolves. Without one, the MAC
- * manages its PHY itself as before.
+ * If the device's OF node has a fixed-link or a phy-handle, let phylink
+ * manage the link and force the MAC to whatever it resolves. The
+ * phy-handle may point to a PHY on any MDIO bus. Without either property,
+ * the MAC manages its PHY itself as before.
  *
  * Return: 0 if phylink is not used or is set up, else an error.
  */
@@ -1026,7 +1101,8 @@ static int e1000_phylink_init(struct e1000_adapter *adapter)
 	phy_interface_t interface;
 	struct phylink *phylink;
 
-	if (!np || !of_phy_is_fixed_link(np))
+	if (!np || (!of_phy_is_fixed_link(np) &&
+		    !of_property_present(np, "phy-handle")))
 		return 0;
 
 	if (of_get_phy_mode(np, &interface) ||
@@ -1347,11 +1423,18 @@ static int e1000_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 	/* initialize the wol settings based on the eeprom settings */
 	adapter->wol = adapter->eeprom_wol;
 	device_set_wakeup_enable(&adapter->pdev->dev, adapter->wol);
+	/* phylib keeps a PHY up across suspend only if told of WoL */
+	netdev->ethtool->wol_enabled = adapter->wol &&
+				       device_can_wakeup(&pdev->dev);
 
 	if (hw->mac_type == e1000_ce4100) {
 		err = e1000_phylink_init(adapter);
 		if (err)
 			goto err_phylink;
+
+		err = e1000_mdio_register(adapter);
+		if (err)
+			goto err_phylink;
 	}
 
 	/* Auto detect PHY address */
@@ -1405,6 +1488,7 @@ static int e1000_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 	e1000_phy_hw_reset(hw);
 err_phylink:
 	e1000_phylink_destroy(adapter);
+	e1000_mdio_unregister(adapter);
 
 	if (hw->flash_address)
 		iounmap(hw->flash_address);
@@ -1454,6 +1538,7 @@ static void e1000_remove(struct pci_dev *pdev)
 
 	e1000_phy_hw_reset(hw);
 	e1000_phylink_destroy(adapter);
+	e1000_mdio_unregister(adapter);
 
 	kfree(adapter->tx_ring);
 	kfree(adapter->rx_ring);
@@ -1552,6 +1637,13 @@ int e1000_open(struct net_device *netdev)
 	if (!adapter->phylink)
 		netif_carrier_off(netdev);
 
+	if (adapter->phylink) {
+		err = phylink_of_phy_connect(adapter->phylink,
+					     adapter->pdev->dev.of_node, 0);
+		if (err)
+			return err;
+	}
+
 	/* allocate transmit descriptors */
 	err = e1000_setup_all_tx_resources(adapter);
 	if (err)
@@ -1612,6 +1704,8 @@ int e1000_open(struct net_device *netdev)
 	e1000_free_all_tx_resources(adapter);
 err_setup_tx:
 	e1000_reset(adapter);
+	if (adapter->phylink)
+		phylink_disconnect_phy(adapter->phylink);
 
 	return err;
 }
@@ -1642,8 +1736,10 @@ int e1000_close(struct net_device *netdev)
 	set_bit(__E1000_DOWN, &adapter->flags);
 	clear_bit(__E1000_RESETTING, &adapter->flags);
 
-	if (adapter->phylink)
+	if (adapter->phylink) {
 		phylink_stop(adapter->phylink);
+		phylink_disconnect_phy(adapter->phylink);
+	}
 
 	e1000_down(adapter);
 	e1000_power_down_phy(adapter);
@@ -5420,8 +5516,20 @@ static int e1000_resume(struct device *dev)
 
 	if (netif_running(netdev)) {
 		e1000_up(adapter);
-		if (adapter->phylink)
+		if (adapter->phylink) {
+			struct phy_device *phydev = netdev->phydev;
+
+			/* phylib leaves the PHY's setup to us on resume; the
+			 * lock keeps its IRQ handler and state machine out
+			 */
+			if (phydev) {
+				mutex_lock(&phydev->lock);
+				if (phy_init_hw(phydev))
+					e_dev_warn("PHY setup failed on resume\n");
+				mutex_unlock(&phydev->lock);
+			}
 			phylink_resume(adapter->phylink);
+		}
 	}
 	rtnl_unlock();
 

-- 
Git-155)

