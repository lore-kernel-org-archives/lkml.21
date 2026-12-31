Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798708197;
	b=lCpJUNG3KvrgsyCDG+ld70C53ZWku9E2BKKdY70FI0+i9AClKYD1uwwhKc2n9Cj3NM9u
	 I5cfH3qdvqRrDyOCNlwvH8/Vf8ktp5YJT/mOH9olU/B4srNqBN+u4ZAYtHuZCWpfAu4Rk
	 RBD2da9+ufvCoS3ef5BDb/FCmvK4xBHaF8xz5cJ7azPwDh+isVq+g9T6Ef5PjOKbIoKGM
	 E1x/PocA0d5SlRIIDiRAoRawDl0oHsUF5/Z3L+g9Ue7fC2pwzI8t+yeSzcRGuJu5cVzqY
	 MjqYSAcKTb7QTRh1ip9zDUXYmhcFkXfMzIQL6pIe3bPxxHKrG6h3S9Dt4YXTsiV3QvQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798708197;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=M1h3Bwbk+16YVc74N0EMaX8/baBX2M7f3bDqN7a/lwU=;
	b=CREXdiudcJmxORz5EVkKYeYGjzCuaIfyv0X04P4i9eZIdrpmMZgZBxF7VD/gc/c/5eWt
	 Xf0AeoP4OeDO9fo3OJMdnM0HiY0jBeTXpIx31fcfGRdOi8dltbkGb7gjjvoTJy7zvd2px
	 92E6ChEJm5td3IELgo+oXXZ6lsBsuYO5Aw6R0yqMHheZj7mFyMpckGcwDNW6VOOP3xuQf
	 kea2P2xGSD12eFG1o49kv4nvKwtbeKvaqs6p6BU/AwxuzJp5XE9okhd5v9UbSb2eAlON2
	 9GGP1ax79tJ1Z8sN8KsQgQQc2yVg/fErrhO3rWkjpNCJLESS8wZOuho1uswCzEHTWQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jTe0Dmfu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C4FB606A688;
	Thu, 31 Dec 2026 09:09:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jTe0Dmfu
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798708197;
	b=DmjrK7uoY084M4BTBMxEyjhPgJVHmUvS5hhaQSQhyWpNqVnFfPdpmUh9yNzzF8HfFEX6
	 /n4i5hykfBWHhworr4CDSV1fnvIzhIBn/LTHqBfLs9BcW1AeZASxy+mg/PuD7mZSen9QF
	 LZdCOfvhD98+pUHO2kUtpzrp0kFwxwIiOs9Lp+b2XlaA3PdopQTyy3tkg2bRJ6/gGCQMM
	 g6MKoVvjZ8tig7Ihf+t8QmT1aqX2xqXVD0m6j86/8FMe96fFZjrmm4gjs0FUrGQn/kFSw
	 y5l8qwWGTJoVXSEcryUeRazO/6Lpr1LsaW6UX0vqjEWgJFk96CjklacaK9Gp6G1SCtw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798708197;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=M1h3Bwbk+16YVc74N0EMaX8/baBX2M7f3bDqN7a/lwU=;
	b=PITTHP9s9ScSrW6SUDSTYuNT/KfYP86aHEXjuHewnyFqQxowShjDR2WeEuXaLwtwxYvP
	 W0faO8aq/0fjuBT8CoirElb90S/VPg8cqIeANUbLVZADHYUA8mErOIofhBLS6BHD24hiu
	 Db13wPz4f8MF1YzOBxtTRjKJemLqzZd26UtTX11HrT83hyONZ/pLtYrR1yZ0o0Vrie1S9
	 AVvAUeEVIsBC2+9DTPcYJu7P+8RBhwXQuNkbPQCVukjNft4AYb7q0fePzftpPHz9BJ0hn
	 WxdQT0zsBKzWzwCtpDEGgt8LYJ4HBndbz0x3Q+lE5PsCawv/YLXlZ2fTyhp5Sq1dKGQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 832091F000DA;
	Thu, 31 Dec 2026 09:09:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798708197;
	bh=M1h3Bwbk+16YVc74N0EMaX8/baBX2M7f3bDqN7a/lwU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jTe0Dmfu48UHzbPRXsIZSfkWyzhvlrapMROYoIlpfqDx3MEnqA83fMY6WK1bXKvUM
	 m6usIRWSCuDu4b8bVoLtrUlItN43gSzcCsBos0zqg5dHaRDzUoTi+Ts5MUO2KG8Rn+
	 n6Z8dwHJQXHvbM3zSPjriWamfSKVEcPuaxy89z682eTKVUYG3KhrW2VTCngHBSqQLO
	 sztkq1FOmmDhmOAUYiJvxxasWaNGGKv+YngZI4UJTbMvpZG+lWcN3iKjJoDRRzOKZg
	 GnK7F2bIRS35ehJj8V8K28CfX0CLF2ntSZxZwvcdUP+CeqkRO/wKJYkn+TlfDscGme
	 VvtMLlIoHrHYA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0E6D758E0C;
	Thu, 31 Dec 2026 09:09:56 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Thu, 31 Dec 2026 09:09:54 +0000
Subject: [PATCH net 2/2] net: dsa: mt7530: keep the rate limit of a
 replaced TBF qdisc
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
Message-Id: <20261231-mt7530-tbf-net-v1-2-782ad4fb1fc8@gmail.com>
References: <20261231-mt7530-tbf-net-v1-0-782ad4fb1fc8@gmail.com>
In-Reply-To: <20261231-mt7530-tbf-net-v1-0-782ad4fb1fc8@gmail.com>
To: "Chester A. Unal" <chester.a.unal@arinc9.com>, 
 Daniel Golle <daniel@makrotopia.org>, Andrew Lunn <andrew@lunn.ch>, 
 Vladimir Oltean <olteanv@gmail.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Russell King <linux@armlinux.org.uk>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798708194; l=2977;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=mZKllcFSxlJS0h9Ak2SMf/yRtU8KxNieQUOhwNG8j7U=;
 b=hCz/P/gRk6tRB9UZ2xs+VfDAlx53GDf9v5IofOvWUFU0DQuIXPn0MCktEtI8TxivK0KJJ/pQk
 vTeGitcRJiBCS4m9nZK2WtwAppLNY0Y/EmzBOiICARKET0BAj/p4HoW
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=A9dcnfxBrYDlj5dPQTucdRt6lwNSvfpq1s18faLUrSk=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/netdev with
 auth_id=1799
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
Reply-To: dormancygrace@gmail.com
Content-Transfer-Encoding: 7bit

From: Gleb Pesin <dormancygrace@gmail.com>

When a TBF qdisc at the root of a port is replaced by one with
another handle, the new qdisc is set up before the old one is
destroyed. The offload takes the destruction for the removal of the
limit and disables the one that the new qdisc has just programmed.
The qdisc is still shown with its rate, but frames that the switch
forwards by itself are no longer limited.

On a ZBT-Z8102AX (MT7981B with MT7531AE), with 600 Mbit/s of UDP
routed to lan1 through the hardware flow table:

  tc qdisc add dev lan1 root handle 1: tbf rate 100mbit ...
      register 0x0c35c20f, 95.3 Mbit/s
  tc qdisc replace dev lan1 root handle 2: tbf rate 100mbit ...
      register 0x0000470f, about 596 Mbit/s

three times out of three. With this patch the second command leaves
0x0c35c20f in the register and 95.3 Mbit/s, also three times out of
three, and deleting the qdisc or replacing it by a pfifo removes the
limit.

Remember the handle of the qdisc that programmed the limit and ignore
the destruction of any other.

Claude (Fable 5.2) assisted with the analysis and the changelog.

Fixes: 2e570cd187e3 ("net: dsa: mt7530: Add TBF qdisc offload support")
Cc: Lorenzo Bianconi <lorenzo@kernel.org>
Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 drivers/net/dsa/mt7530.c | 7 +++++++
 drivers/net/dsa/mt7530.h | 2 ++
 2 files changed, 9 insertions(+)

diff --git a/drivers/net/dsa/mt7530.c b/drivers/net/dsa/mt7530.c
index 07c4751566d9..f41a2e604631 100644
--- a/drivers/net/dsa/mt7530.c
+++ b/drivers/net/dsa/mt7530.c
@@ -3342,10 +3342,17 @@ static int mt753x_tc_setup_qdisc_tbf(struct dsa_switch *ds, int port,
 	switch (qopt->command) {
 	case TC_TBF_REPLACE:
 		rate = div_u64(p->rate.rate_bytes_ps, 1000) << 3; /* kbps */
+		priv->ports[port].tbf_handle = qopt->handle;
 		fallthrough;
 	case TC_TBF_DESTROY: {
 		u32 val, tick;
 
+		/* A qdisc that replaces this one is set up before this one
+		 * is destroyed. Leave its limit alone.
+		 */
+		if (qopt->handle != priv->ports[port].tbf_handle)
+			break;
+
 		regmap_update_bits(priv->regmap, MT753X_GERLCR, EGR_BC_MASK,
 				   EGR_BC_CRC_IPG_PREAMBLE);
 
diff --git a/drivers/net/dsa/mt7530.h b/drivers/net/dsa/mt7530.h
index fd87a15e216a..6897f65809a9 100644
--- a/drivers/net/dsa/mt7530.h
+++ b/drivers/net/dsa/mt7530.h
@@ -823,6 +823,7 @@ struct mt7530_fdb {
  * @pm:		The matrix used to show all connections with the port.
  * @pvid:	The VLAN specified is to be considered a PVID at ingress.  Any
  *		untagged frames will be assigned to the related VLAN.
+ * @tbf_handle:	Handle of the TBF qdisc that last set the egress rate limit
  * @sgmii_pcs:	Pointer to PCS instance for SerDes ports
  * @stats:	Cached port statistics for MDIO-connected switches
  */
@@ -831,6 +832,7 @@ struct mt7530_port {
 	bool isolated;
 	u32 pm;
 	u16 pvid;
+	u32 tbf_handle;
 	struct phylink_pcs *sgmii_pcs;
 	struct rtnl_link_stats64 stats;
 };

-- 
2.53.0


