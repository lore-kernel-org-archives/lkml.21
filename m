Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007760;
	b=fB0xtPBNlxu6cxA0lLiQmZ+jCVuATH1MGdUT5TBsteI27HhK/K3ZU3A5ZLTLaN86iKiu
	 mpJ0DPLZWicOX0Rbk79HRhWNBDCRet0JmiB+a6NFkL7bXrqOfSv/NoLLtIGy+CHoX4VNL
	 InPQJp8icOPjPWKFOq+J2DZdc9rxmJyDJSiORULYOnwTzPp8kWntuVuqd71+dR2jwy2GP
	 +FkOjNhylxlvEtvHe7GEBT5LRdg7U7z5I9SwZI5pl/a16MEjW6GxB4kHpQsYVjoUY9mU5
	 ros0ml2rQXdTr7uXlvUCqdD9+2VVDn0TU9Qj5N+KP7FjdmWMSeAvljup/pdzYEcOJ7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007760;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=QDNbl+Q6vPWeNNNVw1uwDarzoeVF8igABFxZ17LrCCE=;
	b=Btcbl6V63UPC0yUn/PUdU34+W1LDrLTMYAk0+OsF+q06w2DbG/dJVUwajNdBoW8TmgEv
	 VDek8HHvh78zocuOMNXukrE6PcoEsN8Jb6XCzlVg3XhLXENZX3vff4CuNASojOI1M+P/O
	 4ekQ20upOxgFjekH3bFPq+a4O0QDSu4ZKUCZjkS63Lnn4bT9OLvdC4/UI8J3xAXSjxAak
	 dtOqMu2WmFxqB3jj7HvOX/9nI0m/XzJ6FBdciMVPbWpFDneKts2GxQv3l8TKUCj6ckIGt
	 1cr9pC1AixU5cG3pazgsz01WY/yeTIbQKNJqH7/O+4jLPoI6Z0Vz/p2YNutQJXpwpyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KpEvEozH;
	arc=none smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48ACF60A2617
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:49:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48ACF60A2617
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KpEvEozH
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-71c3e90bf4cso692305eaf.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:49:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797007758; x=1797612558; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QDNbl+Q6vPWeNNNVw1uwDarzoeVF8igABFxZ17LrCCE=;
        b=KpEvEozHNU0ZFDNRI4jPm9E6jzhDMpfthooB6+8EJaYS3cbCMdGPpiRkHB4+GJDpng
         iahASzAACgVFTwMozvF2LG5fByYV4GHQedJOB3ea0fJIz3bOrHYFjZ8xKJ5tb1Y3mKvy
         o8oWyFClESzHvu23XxjTfven55xmgkojGGDxv8LmnuMltxN8iNIkRhUjHH71QJakZFQR
         aYoH73fHAWKog5VfKDKz4xG1dF0H1y7So6Hnh7UMJtmBcsyzWiS98zol8TO4B2RsepNa
         wuMGqrwRM9ELnOUTC2Zt8JccYmfPYPZL8QCbenq9LD0MlKYFaBtmcW01jduPB1xlAfOP
         rb/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007758; x=1797612558;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QDNbl+Q6vPWeNNNVw1uwDarzoeVF8igABFxZ17LrCCE=;
        b=p6eGhWTycdiaiYWLFukUADEgWPm3jcUAau8Wnq3Rx7gh2Vplfsa+V8zmJWK1Ox6het
         L//NouXYguVyi7LaLWAveEEMJlDpTSSGgf/g1IIoPcNSmLBLdEtpyUEo9lzR+umGVKyC
         FAEpGdQE0ih7lai61mPT5M8xW9lMz0DJbGjcyvC66Q7myqJkrxCYS7lXa1/RYSFgMm2S
         iNGKRK99njQS6RI80rP4XLGI7lZIhtTA0kjWzwqmkOWdC5R023UxB/E4eEMQb1pz1y7k
         lTCxoQtWQQO3Fr1MxMq8gx8c9aa66Zm97aGit+bv+uT01pfO5qw2Zl1a5nmr+JMAnYaK
         Ae2Q==
X-Forwarded-Encrypted: i=1; AL+hErHePqgEtyilmWCgYUw3GTA53N5MClnOBSQOic34JfziqI6BP8lIn/uj8shHpU+ORnCA8RVIUB0a/rvf5cQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+j1MetA5RRqxUPIZzNqIeMcox5+HkbIaC9USiXNc/7Ax0Gh7h/
	UgPvYwbS1TIGV8G6ID9lOOdqb+tYTpEhL1Pvdw5bRv2d2TysGl6Ug/Zw
X-Gm-Gg: AZFdTZd4YT1Cqca4N+ZBStXGzWY1oA+XG/kJ6CnDGORtymoTVwPPfA+8Z40t5nqIqmJ
	iXIUJz4Oda+f6iuOjtIuJt3PASlDJFtgqdX0N63gSJeuJlvmucBxDU2VFoliPS34gYx/yZgjTK5
	O0UnRYwSVC56ue6bMDwjgO3a0G49R4y8BEzQHFaA6l6+u576DL0smFcO3Agy61d+MWHt+bhZ/h5
	hF4IhKBh8c2QQ9KXVFXpuUw0FSvBZGNjHaRQpJa0FdJQbvS2r/0ngzaqdBmyGNj2JUkasmfXLig
	BhTzzYoFgwREREqgd/14rKMy16GKHTKRWr1zUv1zJdJKKjVtFj2nuW1wEb3+K/koGB4r+TJsJ0w
	dGFA1k5ffqoNLdBaDuSQh1QU4R87XTYATE81ZWY21fbbYqJjaD8Q1l/PPFyx8Hq08nYRze2FlA1
	xG1mus/z9DMNl742zahFO9jEnZM7ZVyWbjJnVRRgh3XYOf0bElegbIEgXDrDbQy0SJMHPkX4+2B
	pkRQvjEW4UuScl4XgJeIr58wmk0/7FxlffYZtjCxFwk1HKOU2KFoPFFnx2GH46L7YDX278EJ4Mb
	9+v3gyQMrsNa/Jl3DM9mUqBc7iV5dXsBDNS0nqwThCLji+4bcI/IqIsKvGuTs5wcQeMrJ0rEM3t
	vJLrwciB2pH54luxSbHiudXI1PNutsYOenDnNqzc95QUlD2byziNgMB5CMH7P4sMIubRcVe6NPZ
	PzB7RuDVapd4oQPf8J84QU2xBRit/p7cWpzqeDeyMYHe214ZrX8emlkrT3XdT3LtYfILTgH260O
	6CQ
X-Received: by 2002:a05:6820:2206:b0:6d7:d91d:d77d with SMTP id 006d021491bc7-71c4cf6e97fmr2531387eaf.58.1797007758191;
        Fri, 11 Dec 2026 08:49:18 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c507906eesm2331352eaf.7.2026.12.11.08.49.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:49:17 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 17:17:57 -0700
Subject: [PATCH net-next v7 3/3] net: phy: acx00: report receive statistics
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
Message-Id: <20261210-submit-acx00-phy-stats-v1-v7-3-d32bb6de5669@gmail.com>
References: <20261210-submit-acx00-phy-stats-v1-v7-0-d32bb6de5669@gmail.com>
In-Reply-To: <20261210-submit-acx00-phy-stats-v1-v7-0-d32bb6de5669@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, Willem de Bruijn <willemb@google.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Oleksij Rempel <o.rempel@pengutronix.de>, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

On AC200 and AC300, the PHY counts received frames, received bytes and
frames with CRC errors. These counters can show traffic that never
reaches the MAC driver. Report them directly as RxFrames, RxOctets and
RxErrors. A frame with a bad FCS contributes to all three. The byte
count includes Ethernet headers, padding and FCS, but not the preamble
or SFD.

Read each free-running counter high/low/high and retry if the high word
changes. If a counter remains unstable, collect the others and leave
its baseline alone. A real MDIO error, including failure to restore the
page, discards the entire sample. Report cached 64-bit totals under the
same mutex that serializes sampling and power transitions.

The frame and CRC-error counters wrap at 2^32, but measurements on both
PHYs put the byte-counter modulus at 4,000,000,000. Reject out-of-range
byte readings and deltas too large for the elapsed time at 100 Mb/s,
keeping the previous baseline. After 320 seconds an entire byte-counter
cycle could have gone unseen, so start a new interval instead.

Take a best-effort snapshot before suspend. Invalidate baselines before
reset or power-off and establish new ones on initialization and resume,
preserving the totals across these transitions.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/net/phy/xpowers/acx00.c | 212 +++++++++++++++++++++++++++++++++++++++-
 1 file changed, 209 insertions(+), 3 deletions(-)

diff --git a/drivers/net/phy/xpowers/acx00.c b/drivers/net/phy/xpowers/acx00.c
index cee6c7ff0278..1527f6c59157 100644
--- a/drivers/net/phy/xpowers/acx00.c
+++ b/drivers/net/phy/xpowers/acx00.c
@@ -8,12 +8,14 @@
 
 #include <linux/bitfield.h>
 #include <linux/device.h>
+#include <linux/ethtool.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/nvmem-consumer.h>
 #include <linux/of.h>
 #include <linux/phy.h>
 #include <linux/slab.h>
+#include <linux/timekeeping.h>
 
 #include "../phylib.h"
 #include "acx00.h"
@@ -31,6 +33,7 @@
 #define ACX00_PAGE_2				2
 #define ACX00_PAGE_6				6
 #define ACX00_PAGE_8				8
+#define ACX00_PAGE_9				9
 
 #define ACX00_PAGE0_GLOBAL_CONFIG_REG		0x13
 #define ACX00_PAGE0_XMII_RX_CLOCK_INVERT	BIT(12)
@@ -76,6 +79,35 @@
 	(ACX00_PAGE8_AUTO_CAL_TX_LEVEL_ADJUST_BYPASS | \
 	 ACX00_PAGE8_AUTO_CAL_LOW_CAL_OPAQUE_BITS)
 
+#define ACX00_PAGE9_RX_BYTES_HIGH_REG		0x19
+#define ACX00_PAGE9_RX_PACKETS_HIGH_REG		0x1b
+#define ACX00_PAGE9_RX_CRC_ERRORS_HIGH_REG	0x1d
+
+/*
+ * AC200 and AC300 hardware testing confirmed that the receive byte counter
+ * wraps at 4,000,000,000 rather than 2^32.
+ */
+#define ACX00_RX_BYTES_WRAP			4000000000ULL
+/* Treat each received byte as one frame for a conservative event bound. */
+#define ACX00_RX_COUNTER_RATE			(SPEED_100 * 1000 / 8)
+/* At 100 Mb/s, a full byte-counter cycle takes at least 320 seconds. */
+#define ACX00_STATS_MAX_INTERVAL_MS		(ACX00_RX_BYTES_WRAP / ACX00_RX_COUNTER_RATE)
+#define ACX00_COUNTER_READ_ATTEMPTS		3
+
+enum acx00_ephy_stat {
+	ACX00_STAT_RX_PACKETS,
+	ACX00_STAT_RX_CRC_ERRORS,
+	ACX00_STAT_RX_BYTES,
+	ACX00_NUM_STATS,
+};
+
+/* The frame and byte counters include frames with a bad FCS. */
+static const u8 acx00_ephy_stat_regs[ACX00_NUM_STATS] = {
+	[ACX00_STAT_RX_PACKETS] = ACX00_PAGE9_RX_PACKETS_HIGH_REG,
+	[ACX00_STAT_RX_CRC_ERRORS] = ACX00_PAGE9_RX_CRC_ERRORS_HIGH_REG,
+	[ACX00_STAT_RX_BYTES] = ACX00_PAGE9_RX_BYTES_HIGH_REG,
+};
+
 /*
  * Another integration of this exact-ID PHY documents its digital vendor
  * register map, which also matches the observed ACx00 reset values. The ACx00
@@ -86,11 +118,16 @@
 struct acx00_ephy_priv {
 	struct phy_device *phydev;
 	struct acx00_ephy_control *control;
-	/* Serializes package state and multi-register power sequences. */
+	/* Serializes package state, power sequences and statistics. */
 	struct mutex state_lock;
 	bool is_ac300;
 	bool use_low_calibration_tuning;
 	bool xmii_rx_clock_inverted;
+	bool stats_active;
+	u8 stats_valid;
+	ktime_t stats_start[ACX00_NUM_STATS];
+	u32 stats_last[ACX00_NUM_STATS];
+	u64 stats[ACX00_NUM_STATS];
 };
 
 static int acx00_ephy_read_page(struct phy_device *phydev)
@@ -110,6 +147,149 @@ static int acx00_ephy_write_page(struct phy_device *phydev, int page)
 			   FIELD_PREP(ACX00_PAGE_SELECT_MASK, page));
 }
 
+/* Return 0 on success, 1 for an unstable sample, or a negative MDIO error. */
+static int acx00_ephy_read_counter(struct phy_device *phydev, u8 reg, u32 *count)
+{
+	int high, low, check;
+	int i;
+
+	/* The free-running counter can carry while its two halves are read. */
+	for (i = 0; i < ACX00_COUNTER_READ_ATTEMPTS; i++) {
+		high = __phy_read(phydev, reg);
+		if (high < 0)
+			return high;
+		low = __phy_read(phydev, reg + 1);
+		if (low < 0)
+			return low;
+		check = __phy_read(phydev, reg);
+		if (check < 0)
+			return check;
+		if (high != check)
+			continue;
+
+		*count = (u32)high << 16 | low;
+		return 0;
+	}
+
+	return 1;
+}
+
+/* Return a mask of usable counters, or a negative MDIO error. */
+static int acx00_ephy_read_counts(struct phy_device *phydev, u32 *counts)
+{
+	int valid = 0;
+	int i;
+
+	for (i = 0; i < ACX00_NUM_STATS; i++) {
+		int ret;
+
+		ret = acx00_ephy_read_counter(phydev, acx00_ephy_stat_regs[i],
+					      &counts[i]);
+		if (ret < 0)
+			return ret;
+		if (ret)
+			continue;
+		if (i == ACX00_STAT_RX_BYTES && counts[i] >= ACX00_RX_BYTES_WRAP)
+			continue;
+		valid |= BIT(i);
+	}
+
+	return valid;
+}
+
+static int __acx00_ephy_update_stats(struct phy_device *phydev)
+{
+	struct acx00_ephy_priv *priv = phydev->priv;
+	u32 counts[ACX00_NUM_STATS];
+	ktime_t start;
+	ktime_t now;
+	int oldpage;
+	int valid;
+	int i;
+
+	lockdep_assert_held(&priv->state_lock);
+
+	if (!priv->stats_active)
+		return 0;
+
+	start = ktime_get_boottime();
+	oldpage = phy_select_page(phydev, ACX00_PAGE_9);
+	if (oldpage < 0)
+		return phy_restore_page(phydev, oldpage, oldpage);
+
+	valid = acx00_ephy_read_counts(phydev, counts);
+	valid = phy_restore_page(phydev, oldpage, valid);
+	if (valid < 0)
+		return valid;
+	now = ktime_get_boottime();
+
+	for (i = 0; i < ACX00_NUM_STATS; i++) {
+		s64 elapsed_ms;
+		u64 count;
+		u64 delta;
+		u64 max_delta;
+
+		if (!(valid & BIT(i)))
+			continue;
+		count = counts[i];
+
+		/* Include sleep and read time; unseen cycles cannot be recovered. */
+		elapsed_ms = ktime_ms_delta(now, priv->stats_start[i]);
+		if ((priv->stats_valid & BIT(i)) &&
+		    elapsed_ms < (s64)ACX00_STATS_MAX_INTERVAL_MS) {
+			if (count < priv->stats_last[i])
+				count += i == ACX00_STAT_RX_BYTES ?
+					ACX00_RX_BYTES_WRAP : BIT_ULL(32);
+			delta = count - priv->stats_last[i];
+			max_delta = (u64)(elapsed_ms + 1) * ACX00_RX_COUNTER_RATE;
+			/* Keep the last accepted baseline across an invalid sample. */
+			if (delta >= ACX00_RX_BYTES_WRAP || delta > max_delta)
+				continue;
+			priv->stats[i] += delta;
+		}
+		priv->stats_last[i] = counts[i];
+		priv->stats_start[i] = start;
+		priv->stats_valid |= BIT(i);
+	}
+
+	return 0;
+}
+
+static int acx00_ephy_update_stats(struct phy_device *phydev)
+{
+	struct acx00_ephy_priv *priv = phydev->priv;
+	int ret;
+
+	mutex_lock(&priv->state_lock);
+	ret = __acx00_ephy_update_stats(phydev);
+	mutex_unlock(&priv->state_lock);
+
+	return ret;
+}
+
+static void acx00_ephy_get_phy_stats(struct phy_device *phydev,
+				     struct ethtool_eth_phy_stats *eth_stats,
+				     struct ethtool_phy_stats *stats)
+{
+	struct acx00_ephy_priv *priv = phydev->priv;
+
+	mutex_lock(&priv->state_lock);
+	stats->rx_packets = priv->stats[ACX00_STAT_RX_PACKETS];
+	stats->rx_errors = priv->stats[ACX00_STAT_RX_CRC_ERRORS];
+	stats->rx_bytes = priv->stats[ACX00_STAT_RX_BYTES];
+	mutex_unlock(&priv->state_lock);
+}
+
+static void acx00_ephy_snapshot_stats(struct phy_device *phydev)
+{
+	int ret;
+
+	/* Save what we can before suspend powers the PHY down. */
+	ret = __acx00_ephy_update_stats(phydev);
+	if (ret)
+		phydev_dbg(phydev, "failed to snapshot statistics: %pe\n", ERR_PTR(ret));
+}
+
 static int acx00_ephy_control_power_on(struct acx00_ephy_priv *priv)
 {
 	lockdep_assert_held(&priv->state_lock);
@@ -122,6 +302,10 @@ static int acx00_ephy_control_power_off(struct acx00_ephy_priv *priv)
 {
 	lockdep_assert_held(&priv->state_lock);
 
+	/* Even a failed power-off can have reset the hardware counter. */
+	priv->stats_active = false;
+	priv->stats_valid = 0;
+
 	return priv->control->power_off(priv->control);
 }
 
@@ -350,6 +534,10 @@ static int acx00_ephy_soft_reset(struct phy_device *phydev)
 
 	mutex_lock(&priv->state_lock);
 
+	/* phylib may already have reset the counters before calling us. */
+	priv->stats_active = false;
+	priv->stats_valid = 0;
+
 	ret = acx00_ephy_set_interface(phydev);
 	if (ret)
 		goto out_power_off;
@@ -475,10 +663,21 @@ static int __acx00_ephy_config_init(struct phy_device *phydev)
 
 	/* Restore the standard EEE policy retained by phylib across resets. */
 	ret = genphy_c45_an_config_eee_aneg(phydev);
-	if (ret <= 0)
+	if (ret < 0)
 		return ret;
+	if (ret > 0) {
+		ret = genphy_restart_aneg(phydev);
+		if (ret)
+			return ret;
+	}
 
-	return genphy_restart_aneg(phydev);
+	if (!priv->stats_active) {
+		/* Establish a new baseline after reset, retaining the software total. */
+		priv->stats_active = true;
+		return __acx00_ephy_update_stats(phydev);
+	}
+
+	return 0;
 }
 
 static int acx00_ephy_config_init(struct phy_device *phydev)
@@ -534,6 +733,9 @@ static int acx00_ephy_resume(struct phy_device *phydev)
 	int ret;
 
 	mutex_lock(&priv->state_lock);
+	/* WoL can keep the PHY counting while phylib polling is stopped. */
+	priv->stats_active = false;
+	priv->stats_valid = 0;
 	ret = __acx00_ephy_power_on_and_resume(phydev);
 	mutex_unlock(&priv->state_lock);
 
@@ -550,6 +752,8 @@ static int acx00_ephy_suspend(struct phy_device *phydev)
 	mutex_lock(&phydev->lock);
 	mutex_lock(&priv->state_lock);
 
+	acx00_ephy_snapshot_stats(phydev);
+
 	ret = genphy_suspend(phydev);
 	if (ret)
 		goto out_unlock;
@@ -616,6 +820,8 @@ static struct phy_driver acx00_ephy_driver[] = {
 		.soft_reset = acx00_ephy_soft_reset,
 		.config_init = acx00_ephy_config_init,
 		.disable_autonomous_eee = acx00_ephy_disable_autonomous_eee,
+		.get_phy_stats = acx00_ephy_get_phy_stats,
+		.update_stats = acx00_ephy_update_stats,
 		.suspend = acx00_ephy_suspend,
 		.resume = acx00_ephy_resume,
 	},

-- 
2.53.0

