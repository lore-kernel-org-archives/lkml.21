Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797291524;
	b=glrm1hSv5HhtiCzeeOJJrpWunrle6gX4x5adkG/d4mTtE65QrkP9psVWtf31ar+3/m2S
	 ekGuhWwM4RBMXmABiGda5vIfRyZ626og4eGnKDjIcGJN7cAtPC6UAYOW6X3FBqFhBqo9+
	 3Kl7XMirtC35PrCJm6q/qs3DPCwFYSCBwalTe0mIjEilfu+HrcnmbEOXuE4W/SlEvMfL9
	 cIGN3XDvLR8m6jsu+oPKONlHLAH0bz4BuvXceL1Ob3WjawgGSHDZjEwwO3qvwv4fErLPt
	 XlPc4lXY81ovXhn8qkg6wCMQyCAZAhaE0DdOL5zCf3hgKyEFHcvGvDMzi8u0omgOi9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291524;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Yej9qxR2+1YSF2pYAVkW+UjTE6cq3z317Fp34aLmNnI=;
	b=qfX0iehyaOtAB80IF8yQ/xPHFkp8vzfninviJXo5yKEYHdz3T4GEeZ97t4erfzh82tNg
	 AmvVvGAxwGvX49JPtO29ztqMEhYH4o91+NxfG7Acf91eQtvwjAjmQuMD446nsE7H5gHUm
	 od+7sQh7ShwTmHSqmal0Pxw83F/QjEgTGkoEC/uA0PUwa5Ti5V5ETZteEke3T7ED5uy59
	 Wln8tZO+pTdgKqxx83OxWDbmOHtmYJQxCJcolN9fE0CyEdDp9BCIYFgORMqS9fRVXCH1j
	 0M+4kJZWMQR1PQYHtbWyz2h872C0NmPdB27Lnhn3Zcvyidq7cKOMLFw4EqiN1pmYr9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KUp1dskb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51F70606A691;
	Mon, 14 Dec 2026 23:38:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KUp1dskb
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797291524;
	b=HJreuBbKXJeryrt+PuE+V7pFMCB8aFS971S/3vjpt2lSj3BUO5DC5+sBENrOmlI6mZxv
	 c/N9uHuakXoZlnQ8PVnJo+Gu3xV97UXoY5E3aXjGLHXzZxifm2w40nhXy1SSfeoieMXy/
	 oypVyrh4LVAY9g/DR3GafIbTGe19/p7agYquuM6qPeYVHV8K2/axZTcrR5Y2TdPqEoIpA
	 wYH+37gBmMqreaLkl4WBrejJfZNxN/olFwMyi9CdSnLdb5/mSE9AF2Fyta4cucVEGOQCC
	 9BE+UmE5B5rSDV41CbnzHghrTUj/pf8iHlGvhC8CEt8cbjf8qUGG8TYs9eHNXVlwymg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797291524;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Yej9qxR2+1YSF2pYAVkW+UjTE6cq3z317Fp34aLmNnI=;
	b=fKqIY1Us9ccXs7kQpB6BCIDp8iZ7YoboJ2pZvUGGLulDFIgukw3+oXYGoRn5dOOqKXN0
	 tR0DoFWSMrrvAZoXAQd4JAeYJaPpA8SGKAOiZnJC3/3tzwBslCTLqnKKFuqCjsLaaINFv
	 O3ihFq1l6yJpZzhCFYUPs3lBVtTHVh7GxNoCRIHK4MJmhYNxCl+y1WKFwWV40vCGfgHEG
	 EjwnR+wUlqTN5iSWMjgjwwy/wvAHp+IbNrqj4W1Ms7TeyheDxlT54bFK2iV4V25q+5v/3
	 W460LhCQmZzFyt/cqoO4x1aejvSbf/yFFtNV71LNjK0T1y/wq9BZq7GKLinm3isWtUw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DF44D1F01573;
	Mon, 14 Dec 2026 23:38:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797291524;
	bh=Yej9qxR2+1YSF2pYAVkW+UjTE6cq3z317Fp34aLmNnI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=KUp1dskb0bqdnlA7me+ah4qZPy1VVbB3w7AZB2DWS6ezW3MURRtD/i6GLRmqa9XMM
	 ahRIUCNzQ/bXiIWr3aOXzodkp8uV5UJLU3Nch0yVVtcTZgcZRdUwZ1cSQmbRai4a1x
	 DWYl6Yf1j1mVULcs0NCEbEbylBd131zygF+XXmd8fX9pgjLFuwT62gl6g4Ap5Rt6Ag
	 7FInQE/9sYHyIGWb1gpivhZKVYwpO1EvODDd+1ltIwQPM9W1/csoqjseVOL60Rl6i2
	 cSks8SyArNHpJ7O4kN9rjonR43bzdATgQMaV5gQ2q4hRC7w60KRN4BZKv3jyZXVZ/M
	 1ifv8zdWZtfjw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 192FF53DF0;
	Mon, 14 Dec 2026 23:38:39 +0000 (UTC)
From: Selvamani Rajagopal via B4 Relay <devnull+Selvamani.Rajagopal.onsemi.com@kernel.org>
Date: Mon, 14 Dec 2026 15:38:07 -0800
Subject: [PATCH net-next v14 08/15] net: ethernet: oa_tc6: Drop frames if
 footer has FD bit set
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
Message-Id: <20261214-s2500-mac-phy-support-v14-8-75475944266b@onsemi.com>
References: <20261214-s2500-mac-phy-support-v14-0-75475944266b@onsemi.com>
In-Reply-To: <20261214-s2500-mac-phy-support-v14-0-75475944266b@onsemi.com>
To: Selva Rajagopal <selvamani.rajagopal@onsemi.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Parthiban Veerasooran <parthiban.veerasooran@microchip.com>, 
 Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Richard Cochran <richardcochran@gmail.com>, Andrew Lunn <andrew@lunn.ch>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, Eric Dumazet <edumazet@kernel.org>, 
 Piergiorgio Beruto <piergiorgio.beruto@gmail.com>, 
 Willem de Bruijn <willemb@google.com>, Eric Dumazet <edumazet@kernel.org>
Cc: Selva Rajagopal <Selvamani.Rajagopal@onsemi.com>, 
 netdev@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
 Jerry Ray <jerry.ray@microchip.com>, 
 Ciprian Regus <ciprian.regus@analog.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797291488; l=4176;
 i=Selvamani.Rajagopal@onsemi.com; s=20260531; h=from:subject:message-id;
 bh=EELZ/61ii+vLo9Uzo14fiZsQHPiVdhFpFAgh4JPHEXE=;
 b=kt2DBuUzdgtAW43qPcvJMumBK1d5YI+TwuEGO+2EFAR7dTtMLoz7zE7S6UT3I7pGaYFa2F6NZ
 FyNckm6sx6WBC2/LtkNdN1Vp2Q45wFVft/Oa2doYEWgePdrSCwkUt9A
X-Developer-Key: i=Selvamani.Rajagopal@onsemi.com; a=ed25519;
 pk=5QRdM0HS/LGWWcUZZ9hVfZ+qbPQGZCumcTXOiN7Fyug=
X-Endpoint-Received: by B4 Relay for
 Selvamani.Rajagopal@onsemi.com/20260531 with auth_id=803
X-Original-From: Selvamani Rajagopal <Selvamani.Rajagopal@onsemi.com>
Reply-To: Selvamani.Rajagopal@onsemi.com
Content-Transfer-Encoding: 7bit

From: Selvamani Rajagopal <Selvamani.Rajagopal@onsemi.com>

Drop a receive frame when the data footer of its last chunk has
the Frame Drop (FD) bit set, as required by the OPEN Alliance
specification. The dropped frame is counted in rx_errors.

Here is one scenario when FD bit will be set. With RX cut-through
enabled, the MAC-PHY can start forwarding a frame before it knows
the frame is bad, and uses FD to tell the host to discard it.

Signed-off-by: Selvamani Rajagopal <Selvamani.Rajagopal@onsemi.com>

---
changes in v14
  - No change
changes in v13
  - No change
changes in v12
  - Moved the OA_TC6_DATA_FOOTER_FRAME_DROP bit definition to this
    patch as this is the patch where it is used.
  - Dropped frames are counted in rx_errors.
changes in v11
  - Act on FD bit on the footer in the received data chunk.
  - New patch in v11
---
 Documentation/networking/oa-tc6-framework.rst |  4 ++++
 drivers/net/ethernet/oa_tc6/oa_tc6_main.c     | 23 +++++++++++++++++++++++
 drivers/net/ethernet/oa_tc6/oa_tc6_std_def.h  |  1 +
 3 files changed, 28 insertions(+)

diff --git a/Documentation/networking/oa-tc6-framework.rst b/Documentation/networking/oa-tc6-framework.rst
index 12d87cfc285b..f50199897c06 100644
--- a/Documentation/networking/oa-tc6-framework.rst
+++ b/Documentation/networking/oa-tc6-framework.rst
@@ -324,6 +324,10 @@ FD (Bit 15) - Frame Drop. When set, this bit indicates that the MAC has
               of a received Ethernet frame (EV = 1) and shall be zero at
               all other times.
 
+              A frame discarded because of FD is counted in ``rx_errors``.
+              A partial frame that receive recovery has already discarded
+              is not counted again when its FD footer arrives.
+
 EV (Bit 14) - End Valid flag. The MAC-PHY sets this bit when the end of a
               received Ethernet frame is present in this receive data
               chunk payload.
diff --git a/drivers/net/ethernet/oa_tc6/oa_tc6_main.c b/drivers/net/ethernet/oa_tc6/oa_tc6_main.c
index 3bb274d0f647..6a02e264ec83 100644
--- a/drivers/net/ethernet/oa_tc6/oa_tc6_main.c
+++ b/drivers/net/ethernet/oa_tc6/oa_tc6_main.c
@@ -1184,6 +1184,7 @@ static int oa_tc6_prcs_rx_chunk_payload(struct oa_tc6 *tc6, u8 *data,
 	u8 end_byte_offset = FIELD_GET(OA_TC6_DATA_FOOTER_END_BYTE_OFFSET,
 				       footer);
 	bool start_valid = FIELD_GET(OA_TC6_DATA_FOOTER_START_VALID, footer);
+	bool frame_drop = FIELD_GET(OA_TC6_DATA_FOOTER_FRAME_DROP, footer);
 	bool end_valid = FIELD_GET(OA_TC6_DATA_FOOTER_END_VALID, footer);
 	u16 size;
 
@@ -1194,6 +1195,28 @@ static int oa_tc6_prcs_rx_chunk_payload(struct oa_tc6 *tc6, u8 *data,
 	if (tc6->wait_until_start_valid)
 		return 0;
 
+	/* Drop the frame, if footer sets FD bit. Checking FD bit
+	 * becomes important, when cut-through operation is enabled.
+	 */
+	if (end_valid && frame_drop) {
+		/* Any buffered frame precedes this complete frame. */
+		if (start_valid && start_byte_offset < end_byte_offset) {
+			tc6->netdev->stats.rx_errors++;
+			oa_tc6_cleanup_ongoing_rx_skb(tc6);
+			return 0;
+		}
+
+		/* Recovery may have already discarded the buffered frame. */
+		if (tc6->rx_skb) {
+			tc6->netdev->stats.rx_errors++;
+			oa_tc6_free_rx_skb(tc6);
+		}
+
+		/* The chunk carries only the end of the dropped frame. */
+		if (!start_valid)
+			return 0;
+	}
+
 	/* Process the chunk with complete rx frame */
 	if (start_valid && end_valid && start_byte_offset < end_byte_offset) {
 		size = end_byte_offset + 1 - start_byte_offset;
diff --git a/drivers/net/ethernet/oa_tc6/oa_tc6_std_def.h b/drivers/net/ethernet/oa_tc6/oa_tc6_std_def.h
index 3edc3834f7b4..ec9a9bb03c0d 100644
--- a/drivers/net/ethernet/oa_tc6/oa_tc6_std_def.h
+++ b/drivers/net/ethernet/oa_tc6/oa_tc6_std_def.h
@@ -50,6 +50,7 @@
 #define OA_TC6_DATA_FOOTER_DATA_VALID		BIT(21)
 #define OA_TC6_DATA_FOOTER_START_VALID		BIT(20)
 #define OA_TC6_DATA_FOOTER_START_WORD_OFFSET	GENMASK(19, 16)
+#define OA_TC6_DATA_FOOTER_FRAME_DROP		BIT(15)
 #define OA_TC6_DATA_FOOTER_END_VALID		BIT(14)
 #define OA_TC6_DATA_FOOTER_RTSA_VALID		BIT(7)
 #define OA_TC6_DATA_FOOTER_RTSP_VALID		BIT(6)

-- 
2.43.0


