Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796045002;
	b=iFSo4E/fOHnluxVfUPcje5IJ7tEiVMoizF8OASJsiA2CbqMmUtwRFEoq4evN2BuiJv/z
	 S+kGmzfZWyPjvgo3bjzuP3qJV7z4b2PDQXBnpVF94Gj1XHjnmojHbMKTqdiAcSJoRyZyR
	 0CgjhikSgncWFlKWrHzfzV8V2WRuxbNu1TH9k4FgxOHwNZ+JX5chb27h2UnUWKqm4K9/9
	 IGE7JCjsjXP1B5IcqAC9ZutKZqxRcH0hV3Y0VY+e4DGLjPXL64P7UDYNN0sHv/+8AEO9S
	 o/uFvJD47jvJp6sweLEjh3x8bSJxfpJa2UsREosK2caA6LM7HL3V2wEPHECIw+Jv2Dg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045002;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=PVWostQf4Xv1xroYBjDqX//uJlyL0jx6X5GHLKTPNe0=;
	b=Fp/EkBKban37Gm7PsXwUnJKXpCN8DT+QybMjCa1k9CQDIp0mBfBZs33tfmB+r0flT4MV
	 l2WLTRV5eCJNgPHZgeteT7WD/yiTZp9lO9cvLuoLKRO918KO8dOnjw8F5Odh/B2P5FR63
	 RwrGt6MtxUSCVDQZv6r2OS94UBSMEaexJ5uydkw/mrlUJCXuaIMiYlj3SwgS06fYhmmtD
	 WhPgPasnE7xRRdyn7yiVAWY1TiRI9grty/HsWIihZYSrScztZyDSRdC/qEj1qXuN71UUb
	 eVLI76yfEWHs1ZyZ9nIqk1PjF4yizxSY+lOZR877I8asb+EDhzKphF4B06Dvo+ox/dw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=fAP9uLqY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5766606A31C;
	Mon, 30 Nov 2026 13:23:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5766606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=fAP9uLqY
Received: from dude04.red.stw.pengutronix.de (dude04.red.stw.4.pengutronix.de [10.17.1.12])
	(Authenticated sender: relay-from-dude04.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id D4814205BA8;
	Mon, 30 Nov 2026 14:23:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796044998;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=PVWostQf4Xv1xroYBjDqX//uJlyL0jx6X5GHLKTPNe0=;
	b=fAP9uLqYNccmB6HOhO659mLUFBANSp5wXTvhsimr4R4MdwJQc1W15e2eO0EI8nvpzCHrFx
	thEjp3MZf8tc1/ebsRbVWVhOn4B/UBWjb6CmAaZcr3lKG/8WmJ2IGKV42XTMutpYDvjqee
	a5AdDNBUmvYaGA+wN3YuOeYCPe0Kd+D1FX5MLWmN1qU4bn7UmNsddwLL4c9zCpHfjwO05e
	KgrDANiXNlGhaYbTdkxJ2VEHVMWeXj3Q5agrE8Fvsvpy3z8wN47B815PTbXG3fZI4Rb7b6
	MDKFZq0xCnJnrRqFkdzNpa9qkGbZ+UaCeR+Zl7SZpOJyytykxZQiPaVIpNApNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796044998;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=PVWostQf4Xv1xroYBjDqX//uJlyL0jx6X5GHLKTPNe0=;
	b=Gz6SN4kPks9Ev/oZ5GR4/oowoyzzGdB76eZmPUDf7XBIwj2zYK3s993y39x23vGnp8lvaT
	3ESENLjaEFRjGRvIpHVQOKUuHtLQ/rIsnn1NrQBpPQFpDOOn2UhY9ammZunZXMOypPrwXD
	JAO45fz4srsDmy5osKb/CDUVEFDx/SjO1ohBb8aBPbsxG0DVk5kg/9coCH+AoTszhscsK+
	FxVwuJ2xUiwtEKyfcFxqCneNY17Vd6vfGEQBADCPiLxzOlJsyU/0uzq0h1+2bDomGDLRSY
	CTo7Uc38T0w8uI1cwBXidioo3jrcKfreO8mxeBbM+gtJyV6fHDdK0kqQm7OIiw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude04.red.stw.pengutronix.de smtp.mailfrom=ore@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796044998; a=rsa-sha256;
	cv=none;
	b=KUAdh1z+wb6yW2d51G/BBx82wx4Kha7pmlYlOtm5C/SfS7yUYK4DkhuqDf2ZM4BA5fcl1w
	GgBB6DV97wjIP/2ka8D8bPbjjkvWqums0Ey0slqpbWF5naI13BjFb2mEAGeiOXKnN/1rSu
	FLHv81kaoiEHKe4OywxaVZCcJKWQwQn9yAki65YR4rOVFd3wpncuBng4FVsctcJwBzthfz
	cTCmnjbc0btXJ7FivZ54J5NDnXxdN2gfiOyLeQvTE7irFGaBe2fIzilNJHTOwCnjWmO4MH
	opRhe56JCly1m17O2M2ahEVBTZ1sIKHhRoVR5QxALakBkvPaRe4yx9srbiEtxQ==
Received: by dude04.red.stw.pengutronix.de (Postfix, from userid 1058)
	id C644538056C; Mon, 30 Nov 2026 14:23:18 +0100 (CET)
From: Oleksij Rempel <o.rempel@pengutronix.de>
Date: Mon, 30 Nov 2026 14:23:14 +0100
Subject: [PATCH net-next v2 1/2] net: dsa: realtek: rtl8365mb: default the
 egress scheduler to WFQ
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
Message-Id: <20261130-rtl8365mb-ets-strict-v2-1-9639f6f40499@pengutronix.de>
References: <20261130-rtl8365mb-ets-strict-v2-0-9639f6f40499@pengutronix.de>
In-Reply-To: <20261130-rtl8365mb-ets-strict-v2-0-9639f6f40499@pengutronix.de>
To: "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Linus Walleij <linusw@kernel.org>, 
 Luiz Angelo Daros de Luca <luizluca@gmail.com>, 
 Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>
Cc: =?utf-8?q?Alvin_=C5=A0ipraga?= <alvin.sipraga@analog.com>, 
 Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, kernel@pengutronix.de, 
 Oleksij Rempel <o.rempel@pengutronix.de>
X-Mailer: b4 0.14.2

Set the egress scheduler of every port in use to WFQ (weighted fair
queuing) with equal weights at setup. WFQ serves all queues of a port
in turn, so no queue is served before another.

The chip resets every queue to strict priority. With strict priority a
busy higher queue can starve the lower ones.

By default every frame gets the Best Effort traffic type and uses one
queue. The scheduler change therefore shows only after apptrust or the
default 802.1Q priority of a port is configured.

The next patch lets tc switch a user port to strict priority. No tc
interface reaches the scheduler of the CPU port, so it stays on WFQ.

The microchip ksz9477 family driver uses the same default.

Signed-off-by: Oleksij Rempel <o.rempel@pengutronix.de>

---
Changes in v2:
- No changes.
---
 drivers/net/dsa/realtek/rtl8365mb_main.c |  4 ++
 drivers/net/dsa/realtek/rtl8365mb_qos.c  | 90 ++++++++++++++++++++++++++++++++
 drivers/net/dsa/realtek/rtl8365mb_qos.h  |  1 +
 3 files changed, 95 insertions(+)

diff --git a/drivers/net/dsa/realtek/rtl8365mb_main.c b/drivers/net/dsa/realtek/rtl8365mb_main.c
index 6c11c3631eb10f8eebdb8526908534c2256ed12d..a81ef9dfaf970f45a988a1b496c011e0824ba939 100644
--- a/drivers/net/dsa/realtek/rtl8365mb_main.c
+++ b/drivers/net/dsa/realtek/rtl8365mb_main.c
@@ -3199,6 +3199,10 @@ static int rtl8365mb_setup(struct dsa_switch *ds)
 	if (ret)
 		goto out_teardown_irq;
 
+	ret = rtl8365mb_qos_sched_init(priv);
+	if (ret)
+		goto out_teardown_irq;
+
 	/* Start with all ports blocked, including unused ports */
 	dsa_switch_for_each_port(dp, ds) {
 		struct rtl8365mb_port *p = &mb->ports[dp->index];
diff --git a/drivers/net/dsa/realtek/rtl8365mb_qos.c b/drivers/net/dsa/realtek/rtl8365mb_qos.c
index 5b9e1abe75c8b43b0cb6d07de0fd2ac09353f9d1..25d18cbc6fd1228fb0bf5c535b2a16548d614087 100644
--- a/drivers/net/dsa/realtek/rtl8365mb_qos.c
+++ b/drivers/net/dsa/realtek/rtl8365mb_qos.c
@@ -90,6 +90,38 @@ static_assert(RTL8365MB_QOS_1Q_REMAP_REG(IEEE_8021Q_MAX_PRIORITIES - 1) <
 static_assert(RTL8365MB_QOS_DSCP_PRI_REG(DSCP_MAX - 1) <
 	      RTL8365MB_QOS_PORT_PRI_REG(0));
 
+/* Egress queue ids per port */
+#define RTL8365MB_QOS_SCHED_QIDS			8
+
+/* Egress scheduler queue type: one bit per (port, queue id), two ports per
+ * register
+ */
+#define RTL8365MB_QOS_SCHED_QTYPE_PORTS_PER_REG		2
+#define RTL8365MB_QOS_SCHED_QTYPE_REG(_p) \
+	(0x0302 + (_p) / RTL8365MB_QOS_SCHED_QTYPE_PORTS_PER_REG)
+#define RTL8365MB_QOS_SCHED_QTYPE_BIT(_p, _qid) \
+	(((_p) % RTL8365MB_QOS_SCHED_QTYPE_PORTS_PER_REG) * \
+	 RTL8365MB_QOS_SCHED_QIDS + (_qid))
+
+#define RTL8365MB_QOS_SCHED_QTYPE_STRICT		0
+#define RTL8365MB_QOS_SCHED_QTYPE_WFQ			1
+
+static_assert(RTL8365MB_QOS_SCHED_QIDS *
+	      RTL8365MB_QOS_SCHED_QTYPE_PORTS_PER_REG <=
+	      RTL8365MB_QOS_REG_BITS);
+
+/* WFQ weight of a queue: one whole register per (port, queue id) */
+#define RTL8365MB_QOS_SCHED_WFQ_WEIGHT_REG(_p, _qid) \
+	(0x030c + (_p) * RTL8365MB_QOS_SCHED_QIDS + (_qid))
+
+/* The unit of the WFQ weight is unknown; the driver writes the same weight to
+ * every queue.
+ */
+#define RTL8365MB_QOS_SCHED_WFQ_WEIGHT_DEFAULT		1
+
+static_assert(RTL8365MB_QOS_SCHED_QTYPE_REG(RTL8365MB_QOS_MAX_PORTS - 1) <
+	      RTL8365MB_QOS_SCHED_WFQ_WEIGHT_REG(0, 0));
+
 /* Priority-decision weight tables. In the driver's model of the decision
  * hardware, a source ranks by its highest set weight bit (a one-hot rank), not
  * by numeric magnitude. A weight of zero disables the source.
@@ -294,6 +326,8 @@ static int rtl8365mb_qos_set_qmap_qid(struct realtek_priv *priv, int qmap,
  */
 #define RTL8365MB_QOS_QID_TOP				7
 
+static_assert(RTL8365MB_QOS_QID_TOP < RTL8365MB_QOS_SCHED_QIDS);
+
 static u8 rtl8365mb_qos_tc_to_qid(unsigned int num_queues, u8 tc)
 {
 	if (num_queues > 1 && tc == num_queues - 1)
@@ -334,6 +368,62 @@ int rtl8365mb_qos_qmap_init(struct realtek_priv *priv)
 	return 0;
 }
 
+static int rtl8365mb_qos_write_port_sched(struct realtek_priv *priv, int port,
+					  unsigned int num_queues)
+{
+	u32 weight = RTL8365MB_QOS_SCHED_WFQ_WEIGHT_DEFAULT;
+	unsigned int tc;
+	u32 qtype;
+	int ret;
+	u32 reg;
+
+	if (!num_queues || num_queues > RTL8365MB_QOS_SCHED_QIDS)
+		return -EINVAL;
+
+	reg = RTL8365MB_QOS_SCHED_QTYPE_REG(port);
+	qtype = RTL8365MB_QOS_SCHED_QTYPE_WFQ;
+
+	/* Program the queue ids that the traffic-type-to-queue map uses */
+	for (tc = 0; tc < num_queues; tc++) {
+		u32 mask;
+		u32 wreg;
+		u8 qid;
+
+		qid = rtl8365mb_qos_tc_to_qid(num_queues, tc);
+		mask = BIT(RTL8365MB_QOS_SCHED_QTYPE_BIT(port, qid));
+		wreg = RTL8365MB_QOS_SCHED_WFQ_WEIGHT_REG(port, qid);
+
+		ret = regmap_write(priv->map, wreg, weight);
+		if (ret)
+			return ret;
+
+		ret = rtl8365mb_qos_regmap_update_field(priv, reg, mask, qtype);
+		if (ret)
+			return ret;
+	}
+
+	return 0;
+}
+
+/* The chip resets every queue to strict priority. Put the ports in use on
+ * WFQ with equal weights.
+ */
+int rtl8365mb_qos_sched_init(struct realtek_priv *priv)
+{
+	unsigned int nq = priv->ds.num_tx_queues;
+	struct dsa_port *dp;
+	int ret;
+
+	/* Unused ports carry no traffic; their scheduler is left alone */
+	dsa_switch_for_each_available_port(dp, &priv->ds) {
+		ret = rtl8365mb_qos_write_port_sched(priv, dp->index, nq);
+		if (ret)
+			return ret;
+	}
+
+	return 0;
+}
+
 static int rtl8365mb_qos_set_pridec(struct realtek_priv *priv, int table,
 				    int src, u8 weight)
 {
diff --git a/drivers/net/dsa/realtek/rtl8365mb_qos.h b/drivers/net/dsa/realtek/rtl8365mb_qos.h
index 9602807f7db5b9c5bf0202612e4cd77b85079cb7..1daeee16e47294dead49b0843a863991de9731cd 100644
--- a/drivers/net/dsa/realtek/rtl8365mb_qos.h
+++ b/drivers/net/dsa/realtek/rtl8365mb_qos.h
@@ -19,6 +19,7 @@ struct realtek_priv;
 
 int rtl8365mb_qos_pridec_init(struct realtek_priv *priv);
 int rtl8365mb_qos_qmap_init(struct realtek_priv *priv);
+int rtl8365mb_qos_sched_init(struct realtek_priv *priv);
 int rtl8365mb_qos_get_port_prio(struct realtek_priv *priv, int port);
 int rtl8365mb_qos_set_port_prio(struct realtek_priv *priv, int port, u8 iprio,
 				u8 untag_pcp);

-- 
2.47.3

