Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797380749;
	b=2Fyv0MFbq9NecTSUo22GW834xPNIi5eLTRecHjwexWj5XtlmE4YsRyqiuB4rQq0RtudQ
	 tv+2WpYo+JSr74U6LY+Eku+KMmVPMUCkaYjtig8KECVJItHTywcT6QntJBGYwNphsNyn5
	 Cq9R71NBAPYbtRKrdEZ2pU7NNElHE0LW/lMgtfmdGBWvBgCchEp4l6T5DJ4PyILUy9VDk
	 wzW3DNe6669PMJRCiOkDzVYYFfbPveMjO4vF9ChEAmDpDfjQuILqsFClW8Vyb6Ha4yNoQ
	 d/ekeZ/1EP0mZ9hI9hrH/yyodIMOUPTJXAWcigdALjg32fm7Q7bxXdXg3vtSGUJTQsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380749;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=7x5WqjeuV3EZNBJNYnb1OpAFUgj6l1QXHTdSc4JZEBE=;
	b=GUne6ugASHjnx1fapHusb4N+eQ9DbjCkZBtXvL0NcIy0jCh4p0v5jITW81hQslSMyjez
	 qE/yzJOvGvtOe3ZmDYc4jieWXngsvy7sUEstrqsMurGyChdPSoACthae8pMkWYnPBLSs3
	 wVwSbmygQFoTbL4Nn0dqx3wcSlFW2sI1DfywQDIfuHYMseTypb2Ti0JYSzhW976PxMQRC
	 xmZLtUCV6Qz8hvhZZlBGq/0y5Z+m4w22cm3zsfopKf5bPsdVne1LpwbhSokWqPYiEg8KR
	 7c7n+m1/Po+dqW8/9GRvzwtsbJY8/fA3pH9uegnRM8RJ0Jv8tAbn9873ebqc8PRS0Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="W3BY/0Pv";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E78A5606A31F;
	Wed, 16 Dec 2026 00:25:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W3BY/0Pv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 03CD21F01565;
	Wed, 16 Dec 2026 00:25:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797380748;
	bh=7x5WqjeuV3EZNBJNYnb1OpAFUgj6l1QXHTdSc4JZEBE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=W3BY/0Pv5KmvzHGAXcx1S1/c4tgSGWkMsr3nHyMWqrXXI+c57doUfNI5aM87yg7Jo
	 rTxFf3m5FdA70SJQL9SGa3HIzGGLkHFDg6gzceQBPXq/C4jh4VsLb4sfsuWb/96mOQ
	 jr13+VbVhW2+JC5Mf+BXjmFfD3bntXsYzJSHabi719WDyIzgpe/iC4zz+aKKaywfp2
	 KX+GjhjwUjFjqyqAZI+0GpBlUOZoTWRwwpcEBeagENMCdZpqhS0kNzkydKh39qeyzV
	 NCDnIyW6/mwsq1LKdSvOECeaI/V+LF6slL7Zo3zf+yIwEvRi1bPWvuLO06Ip6qNO+D
	 MW0zPJZAe94Fw==
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 16 Dec 2026 01:25:36 +0100
Subject: [PATCH net-next 1/3] net: dsa: realtek: add shared DSCP APP update
 helpers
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
Message-Id: <20261216-rtl8366rb-dcb-v1-1-fe0f9044c4cd@kernel.org>
References: <20261216-rtl8366rb-dcb-v1-0-fe0f9044c4cd@kernel.org>
In-Reply-To: <20261216-rtl8366rb-dcb-v1-0-fe0f9044c4cd@kernel.org>
To: Linus Walleij <linusw@kernel.org>, 
 Oleksij Rempel <o.rempel@pengutronix.de>, 
 Luiz Angelo Daros de Luca <luizluca@gmail.com>, 
 =?utf-8?q?Alvin_=C5=A0ipraga?= <alvin.sipraga@analog.com>, 
 Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0

The shared QoS layer can initialize and read DSCP mappings, but does not
provide the DSA callbacks needed to change them through DCB APP.

Add common add/delete helpers using qos_set_dscp_prio(). Translate APP
priorities to internal traffic types at the shared layer's boundary.
After deleting an APP, select the highest remaining APP priority instead
of discarding other mappings for the same DSCP. Restore the initial IETF
mapping when the last APP is removed.

Document the switch-wide mapping contract and the corresponding DSA flag.
Keep the helpers buildable without CONFIG_DCB; DSA cannot invoke the APP
operations in that configuration.

Signed-off-by: Linus Walleij <linusw@kernel.org>
---
I don't know if this is also helpful for RTL8365MB, I just assume
it is.
---
 drivers/net/dsa/realtek/realtek.h     |  3 ++
 drivers/net/dsa/realtek/rtl83xx-qos.c | 78 +++++++++++++++++++++++++++++++++++
 drivers/net/dsa/realtek/rtl83xx-qos.h |  5 +++
 3 files changed, 86 insertions(+)

diff --git a/drivers/net/dsa/realtek/realtek.h b/drivers/net/dsa/realtek/realtek.h
index 977a5183141c..7f01d7a5f502 100644
--- a/drivers/net/dsa/realtek/realtek.h
+++ b/drivers/net/dsa/realtek/realtek.h
@@ -145,6 +145,9 @@ struct realtek_ops {
 	 */
 	int	(*qos_set_port_prio)(struct realtek_priv *priv, int port,
 				     u8 iprio, u8 untag_pcp);
+	/* PCP and DSCP mappings are switch-wide. Drivers exposing DSCP APP
+	 * updates must set ds->dscp_prio_mapping_is_global.
+	 */
 	int	(*qos_set_pcp_prio)(struct realtek_priv *priv, u8 pcp,
 				    u8 iprio);
 	int	(*qos_get_dscp_prio)(struct realtek_priv *priv, u8 dscp);
diff --git a/drivers/net/dsa/realtek/rtl83xx-qos.c b/drivers/net/dsa/realtek/rtl83xx-qos.c
index f294222987ef..38f0f7b0d137 100644
--- a/drivers/net/dsa/realtek/rtl83xx-qos.c
+++ b/drivers/net/dsa/realtek/rtl83xx-qos.c
@@ -13,6 +13,7 @@
 #include <linux/build_bug.h>
 #include <linux/dcbnl.h>
 #include <linux/errno.h>
+#include <net/dcbnl.h>
 #include <net/dscp.h>
 #include <net/dsa.h>
 #include <net/ieee8021q.h>
@@ -153,6 +154,83 @@ int rtl83xx_port_get_dscp_prio(struct dsa_switch *ds, int port, u8 dscp)
 }
 EXPORT_SYMBOL_NS_GPL(rtl83xx_port_get_dscp_prio, "REALTEK_DSA");
 
+/**
+ * rtl83xx_port_add_dscp_prio() - update a switch-wide DSCP APP mapping
+ * @ds: DSA switch instance
+ * @port: User port receiving the APP update; the hardware table is global
+ * @dscp: Differentiated Services Code Point, from 0 to 63
+ * @prio: Highest configured IEEE 802.1p APP priority, from 0 to 7
+ *
+ * Convert the priority selected by DSA to an internal IEEE 802.1Q traffic
+ * type before programming the backend's global DSCP table.
+ *
+ * Context: Process context. The caller serializes DCB APP updates.
+ * Return: Zero on success or a negative error number.
+ */
+int rtl83xx_port_add_dscp_prio(struct dsa_switch *ds, int port, u8 dscp,
+			       u8 prio)
+{
+	struct realtek_priv *priv = ds->priv;
+	int tt;
+
+	if (!priv->ops->qos_set_dscp_prio)
+		return -EOPNOTSUPP;
+	if (dscp >= DSCP_MAX || prio >= IEEE_8021Q_MAX_PRIORITIES)
+		return -EINVAL;
+
+	tt = ieee8021q_pcp_to_tt(prio);
+	if (tt < 0)
+		return tt;
+
+	return priv->ops->qos_set_dscp_prio(priv, dscp, tt);
+}
+EXPORT_SYMBOL_NS_GPL(rtl83xx_port_add_dscp_prio, "REALTEK_DSA");
+
+/**
+ * rtl83xx_port_del_dscp_prio() - update a DSCP mapping after APP deletion
+ * @ds: DSA switch instance
+ * @port: User port whose remaining APP entries determine the mapping
+ * @dscp: Differentiated Services Code Point, from 0 to 63
+ * @prio: Removed IEEE 802.1p priority; the remaining APP table is consulted
+ *
+ * DSA must remove the APP entry before calling this helper. Program the
+ * highest remaining APP priority, converted to an IEEE 802.1Q traffic type.
+ * If no APP remains, restore the IETF mapping used at initialization.
+ *
+ * Context: Process context. The caller serializes DCB APP updates.
+ * Return: Zero on success or a negative error number.
+ */
+int rtl83xx_port_del_dscp_prio(struct dsa_switch *ds, int port, u8 dscp,
+			       u8 prio)
+{
+	struct dcb_app app = {
+		.selector = IEEE_8021QAZ_APP_SEL_DSCP,
+		.protocol = dscp,
+	};
+	struct realtek_priv *priv = ds->priv;
+	unsigned long mask = 0;
+	int tt;
+
+	if (!priv->ops->qos_set_dscp_prio)
+		return -EOPNOTSUPP;
+	if (dscp >= DSCP_MAX)
+		return -EINVAL;
+
+	/* DSA has already removed the entry. Keep the highest remaining APP
+	 * priority, including when userspace replaces an existing mapping.
+	 * With no APP left, restore the same mapping used at initialization.
+	 */
+	if (IS_ENABLED(CONFIG_DCB))
+		mask = dcb_ieee_getapp_mask(dsa_to_port(ds, port)->user, &app);
+	tt = mask ? ieee8021q_pcp_to_tt(__fls(mask)) :
+		    ietf_dscp_to_ieee8021q_tt(dscp);
+	if (tt < 0)
+		return tt;
+
+	return priv->ops->qos_set_dscp_prio(priv, dscp, tt);
+}
+EXPORT_SYMBOL_NS_GPL(rtl83xx_port_del_dscp_prio, "REALTEK_DSA");
+
 int rtl83xx_port_get_apptrust(struct dsa_switch *ds, int port, u8 *sel,
 			      int *nsel)
 {
diff --git a/drivers/net/dsa/realtek/rtl83xx-qos.h b/drivers/net/dsa/realtek/rtl83xx-qos.h
index 06dbfd24b1af..ebaaa0224feb 100644
--- a/drivers/net/dsa/realtek/rtl83xx-qos.h
+++ b/drivers/net/dsa/realtek/rtl83xx-qos.h
@@ -17,4 +17,9 @@ int rtl83xx_port_set_apptrust(struct dsa_switch *ds, int port, const u8 *sel,
 			      int nsel);
 int rtl83xx_port_get_dscp_prio(struct dsa_switch *ds, int port, u8 dscp);
 
+int rtl83xx_port_add_dscp_prio(struct dsa_switch *ds, int port, u8 dscp,
+			       u8 prio);
+int rtl83xx_port_del_dscp_prio(struct dsa_switch *ds, int port, u8 dscp,
+			       u8 prio);
+
 #endif /* _RTL83XX_QOS_H */

-- 
2.56.1

