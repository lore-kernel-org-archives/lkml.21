Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796233095;
	b=GBqVa82UXq9zHsoLtNE8vjrPeCby5sETDA28Ayhqd/ruiBy9KJxbaNrbqa2qlpCWsyNg
	 t9HXOG+BWO+F9s9VTtDNKrB2kip+lzff4h3ihiAFANt/ubWgrkpNymQ4u3UqYSDzcuxMD
	 0P1wIQkfuF4pUtyLdA0NdNhNeMwBUG/wGhONGEhDlOFGwuRgIFcY71r6lYHXv64hUgyWo
	 9YoFcM1BjzbmcxoYOmfxXSpD/6nexFLw0+yLQYJLl/Y9rHf8EZsZpGwCFuWpKZ4CwVrFm
	 xjRq8TslQuVZYyW2uAL9kKAzM1RdJgsaGCuOlanb19Zk0AYPvRxkU5voJq6DsoHKn/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796233095;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=s0upXcD4RtcuF6JY7XleBNZsdwfTBKMVkJ1nqumzdrM=;
	b=QMsjc8bqisLPKi0opWSTP7ie+oPhldelwVFvDKq1MggW/tZxJDCMBXxzWDLaUNJtmWnu
	 I+vugeoK9r4clVd3LcqVZPjDDKZaW9qro2WRk76qCColRsBEUSKztV+ZW0YHUw9+03ra8
	 fl0DWhHuDvKvEWNREAnlr6EeicNhvH1B4z99QEFJfeBE4zVjaYN2hhu/UO8OgB8MvaS0E
	 SRr0OIPo4jfzb3GEBHjd2vXU/zaHjsGwKeAK+gmRahr8E5Ay5T1FO5Q9Ynp8OFqVPBcgG
	 T0v2FH65xexEIkkCdfkjPduHAYMzOKR2CwBMdmydm0+2QXXmNr+TrIpGn4nuLRDCDOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TRzLu0aM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8C71606A6B7;
	Wed,  2 Dec 2026 17:38:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TRzLu0aM
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796233095;
	b=vbiHQYiCacF+A/Z7a0KRcV/U+/IiLl2ppuO/7NtEphgWdjJNUOBrFtHmqGe1RvD8tn+S
	 RfMC20GnYiEPgYjaPMmGz07zUrRvQJmRIiuoRHA4HnTLRi97O2LQBmUOUpJP1keK0Z1I/
	 xB7VAtuKWFGAXzoI1YNSM7jZokt2uQ0Ir+DwulNjextf3zkkeq42tgGVbPaZbveDWECoU
	 7VbFlmzWfoRSqW9l0pwgjZcwHLIu5U4FZg3BpYNeb5SMpO8eBsE09bpWfBggTTHeWcjiY
	 OuETgxQi0Y14CLzzklsPcf2xUwvJdVP3xb1xkjPv6tKdpbBkwzcLRchrb9RME3AzIWQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796233095;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=s0upXcD4RtcuF6JY7XleBNZsdwfTBKMVkJ1nqumzdrM=;
	b=tsApbobBK0k2RLGLml8ewOSSUGNrJCp5sJjTU4ziPs/L4IH4edWbdxj/ib3V9v6+HiLh
	 7C5F4LC4djLI19OCO6Lno9/MhmXeyMRqr8111bE4n2PbOpMPo3iDYnSjBhoW7pDli4L0L
	 NEAgp2I7REqGYvYBoZotdhN7A0csqaxvGajbK+Ol3Jhj+ZYMgd1LAA1HO3fFCs3MqoAJb
	 n1DxHyFsS2KscAzs8qXifG82ktFxV+Ah2T4YySSd1Ro6pz34VhTx4B9doTUpRXlQ5DqAF
	 h5v1mR73u7klSomk3VnXZDK9MTVG5jJM+rjZA9QrbuJqaeyQqQCE2JSfcykB6/eRilQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6E5EA1F0089C;
	Wed,  2 Dec 2026 17:38:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796233095;
	bh=s0upXcD4RtcuF6JY7XleBNZsdwfTBKMVkJ1nqumzdrM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=TRzLu0aMvHERHvvRjKqTK7DLeYDrtv5KzHZpPYULLQnbkfOlP1+sNGwU0HwlmyefC
	 74hkRtsGScoH9wNFhFl3gWOFGUIa1z/ru6sYMeMItHsXCiiBlEXa4pYJ1xUxoHxFa/
	 QXOxM87jShlDX5D7ReeJ5CBv029AdaoYsqIbR2Y3MCh5dDC0Wkam0ZC87r+0JgIRSr
	 pHiTw/inG3rnXnz4/xC/RDvpwUDo4A3TlUfZqxzrmGVNCpT6lja1eGtaMDPIbMJtaf
	 +zQHD41vkwst3Mku6hhb/JuywlVK3mC+AONFTEyDPu3+jB55OHgqJ1yDMLhU4ga+su
	 lYadnAkesfavg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9A7DE4F5A4;
	Wed,  2 Dec 2026 17:37:52 +0000 (UTC)
From: Selvamani Rajagopal via B4 Relay <devnull+Selvamani.Rajagopal.onsemi.com@kernel.org>
Date: Wed, 02 Dec 2026 09:37:51 -0800
Subject: [PATCH net-next v13 08/15] net: ethernet: oa_tc6: Drop frames if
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
Message-Id: <20261202-s2500-mac-phy-support-v13-8-a2908fad2693@onsemi.com>
References: <20261202-s2500-mac-phy-support-v13-0-a2908fad2693@onsemi.com>
In-Reply-To: <20261202-s2500-mac-phy-support-v13-0-a2908fad2693@onsemi.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796233066; l=4213;
 i=Selvamani.Rajagopal@onsemi.com; s=20260531; h=from:subject:message-id;
 bh=tKwg7HJI307YfQPePKbqk0kbU81/W+K6gP7Xeo6eluA=;
 b=9c58b6u46L7AD2TgY8o2XER1RrtgFz3Ov7M+w8DZoP3yP2G2wiV5pQG8HccqXGbSjhUn6OJys
 /vZpODdwjWkAdZMquEUgbPeKBkZLIQ3wHVy8tzZYtg46xy6ssm+WRcF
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
 Documentation/networking/oa-tc6-framework.rst |  5 +++++
 drivers/net/ethernet/oa_tc6/oa_tc6_main.c     | 23 +++++++++++++++++++++++
 drivers/net/ethernet/oa_tc6/oa_tc6_std_def.h  |  1 +
 3 files changed, 29 insertions(+)

diff --git a/Documentation/networking/oa-tc6-framework.rst b/Documentation/networking/oa-tc6-framework.rst
index 2df8455bf3ba..390529419133 100644
--- a/Documentation/networking/oa-tc6-framework.rst
+++ b/Documentation/networking/oa-tc6-framework.rst
@@ -324,6 +324,11 @@ FD (Bit 15) - Frame Drop. When set, this bit indicates that the MAC has
               of a received Ethernet frame (EV = 1) and shall be zero at
               all other times.
 
+              The framework accounts for frames it discards in response
+              to FD in ``rx_errors`` rather than ``rx_dropped``.
+              A partial frame already discarded during receive recovery
+              is not counted again when its FD footer arrives.
+
 EV (Bit 14) - End Valid flag. The MAC-PHY sets this bit when the end of a
               received Ethernet frame is present in this receive data
               chunk payload.
diff --git a/drivers/net/ethernet/oa_tc6/oa_tc6_main.c b/drivers/net/ethernet/oa_tc6/oa_tc6_main.c
index 3bb274d0f647..1740b9d00a3c 100644
--- a/drivers/net/ethernet/oa_tc6/oa_tc6_main.c
+++ b/drivers/net/ethernet/oa_tc6/oa_tc6_main.c
@@ -1185,6 +1185,7 @@ static int oa_tc6_prcs_rx_chunk_payload(struct oa_tc6 *tc6, u8 *data,
 				       footer);
 	bool start_valid = FIELD_GET(OA_TC6_DATA_FOOTER_START_VALID, footer);
 	bool end_valid = FIELD_GET(OA_TC6_DATA_FOOTER_END_VALID, footer);
+	bool frame_drop = FIELD_GET(OA_TC6_DATA_FOOTER_FRAME_DROP, footer);
 	u16 size;
 
 	/* Restart the new rx frame after receiving rx buffer overflow error */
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


