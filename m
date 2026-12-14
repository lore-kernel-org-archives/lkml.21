Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797291520;
	b=P8kWBqPUDCkVFheuhEt8kF9EqXXoDpjUKCU8NHaJCUvOm0fNijJkz4OM8WYknbg2zzQb
	 yKEA7zHyA5vIxiGGofo+9H2OkeBVGg73zqv6GWLqjP/jE3DahzAEqLWcTXxjpupdtally
	 ZHIxq1Y8fuKZUsGie4T7sHp5KaHqrvdxgq9vR1VJd45EF5d5MX/2firoU531M0dYtuzUC
	 OdR+yVv2X0+lcRcvWNuPPtDr4lLXzKz50YUAFczXgvsoIUPdX67zikjvjS1CloD3+iwkm
	 OcbeHqWBQUfrJD477caV0+PYJtLQEzDluKhbKRrf1iIekKGJaOFVJR5v11cU1R1zcKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291520;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BaTr7bZPBUDNq16nVQjvqTfwBkLYR89/OeiiPftD090=;
	b=siWmWHdsN3PAooBJHaEy+jHlrLFiK9q4EpaarY37HypRjsjzQVGE/cjiKokwPhODFAX+
	 HQUdj6+UNMLxKGOSuoBcd8VmzE8dT4AcbWwLriQFIubAV7YSkkfp3Ekhf5zcaS/NozD2L
	 QKw/TnjP3xtdCqhnGc+/errxKk6NpVWpgU3oztDyUKzI10nRlcnD72tuOg/PxGeO9hJVI
	 0gokME6Y7jm1Dypt2mb0Vp/lwncz8o1tg6hmZUm1cq0mxnnmXgjy/yK4dM92avEd0X4Vy
	 n5d0QGGu8sEVJCKHn0PJfGsHmksoY5ZG/+M/MntoND7MEhr/HWqQfMdcuBjDQPH52Cw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CdWTB7ki;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77FAE606A32F;
	Mon, 14 Dec 2026 23:38:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CdWTB7ki
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797291520;
	b=N2o2wUip82Qx9M2bLOzbqPDSy3UlrAU3Myi9JeA4capZAce6K9KyOz4cWiiBlG821Pzg
	 AFZl5x9eBEY+Kz6Ynv/p3SiPA9rriDKZonRH0AwZCzb9ewEX4m8utPY6FuSv6oFTZd+td
	 p+Bza1wJmlgJMIRBaomRbjPTRd2ZxegSjUsOQdkh1pFUZQRrGJ7DapXOlOagYgOE/sz/k
	 1pnwmtyyxKax6S0L5jhiXyxmt5D6KaAImTUH/d+UBy6PzASNuVgv3mE4mgfdLSHpvtxsC
	 KEvj3Dw2+3rqpIVi359rhBOwFYAxMWS2LPqTnPw2tMBmd/Xx5Ov5pw/PsHaAGLLQtwg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797291520;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BaTr7bZPBUDNq16nVQjvqTfwBkLYR89/OeiiPftD090=;
	b=YZMuVlx3RzKsbI9BCQjZZ8JhJ6sdZ3So3sxmPoPtVKuGli5ifftomm21Se5Xs9E7hT4z
	 9wBNWeCorNFSoxXDSp7+ne492RUvs+cYzuWpEuC6ZkRBH6yNsR8BLlgd5pub9v3Tjta9V
	 26XspgkjPDCP4H/7LNKRYXRb4fN5tVLD2/UfpeK0R8bDBUqjP45onVZ+MOKjTUlq25PMs
	 O99tHym6AGaGfyGTutlaegGaeOOh8WToKgDpPg0nCK6YOhXuOxbozJ5nqjgIG6CvRRmXR
	 MeyAAUoUl65GMaein6yy4pifSSqxr1/LWXqldVLzrBjQ/qQyFO2nv97iOZhZImSaNog==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2B5A01F01568;
	Mon, 14 Dec 2026 23:38:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797291520;
	bh=BaTr7bZPBUDNq16nVQjvqTfwBkLYR89/OeiiPftD090=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=CdWTB7kiD1ypi/62dqByF/QKVabA8MHoMOWjgLtlnZy5+kReAtSQaqslJNwxKEK4V
	 4+dwkxLarMJj6H2SuqsuUbQYC2c6Zfup2kaq/TiwgaSJM7phPvxc3bwl9f2PI0Escr
	 p69y7/SsLhTC02YruVAG8r7Elh1XBOK0TJTEuSR6T2jJtL/ceo8n6hyu3asdYJc3Iu
	 2oHcAvPPiOPv/hHJilXuWF2nzlbgbUQgSZBTGcicdr5+msNOnuLdxnLEkDNsrnuC0v
	 8UTS07umAkcVR0cpOUGfhG8JnsMM1ZWgPQcTBzClkSHURKt/1N01JttNDDKR+cZ4lo
	 sRXsTD1A9tFfg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AB5A953DD8;
	Mon, 14 Dec 2026 23:38:37 +0000 (UTC)
From: Selvamani Rajagopal via B4 Relay <devnull+Selvamani.Rajagopal.onsemi.com@kernel.org>
Date: Mon, 14 Dec 2026 15:38:01 -0800
Subject: [PATCH net-next v14 02/15] Documentation: networking: Add
 timestamp related APIs to OA TC6 framework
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
Message-Id: <20261214-s2500-mac-phy-support-v14-2-75475944266b@onsemi.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797291488; l=6136;
 i=Selvamani.Rajagopal@onsemi.com; s=20260531; h=from:subject:message-id;
 bh=dzQeqJxtEjvYzKN58ArDuI16Ny9WfX/PtNNOXbTJc9M=;
 b=uDn1sspTjB6fyI67VCJp8XwMTgKap0bx/RaOzs97HagTsiMP2pEUb5ibBElSIQyKptwYDe4+P
 069LZzygbxRApQmjJbSSzJQR7GxkxR2d322csdKVsgwJHHGFXkBHxDW
X-Developer-Key: i=Selvamani.Rajagopal@onsemi.com; a=ed25519;
 pk=5QRdM0HS/LGWWcUZZ9hVfZ+qbPQGZCumcTXOiN7Fyug=
X-Endpoint-Received: by B4 Relay for
 Selvamani.Rajagopal@onsemi.com/20260531 with auth_id=803
X-Original-From: Selvamani Rajagopal <Selvamani.Rajagopal@onsemi.com>
Reply-To: Selvamani.Rajagopal@onsemi.com
Content-Transfer-Encoding: 7bit

From: Selvamani Rajagopal <Selvamani.Rajagopal@onsemi.com>

Add new APIs to support hardware timestamp feature as defined in
OPEN Alliance 10BASE-T1x MAC-PHY serial interface specification.

Add the newer read/write APIs that take MMS as one of its parameters
as these were not documented so far.

Reviewed-by: Andrew Lunn <andrew@lunn.ch>
Signed-off-by: Selvamani Rajagopal <Selvamani.Rajagopal@onsemi.com>

---
changes in v14
  - Minor update to document the existing TX timestamp disable
    timeout behavior.
changes in v13
  - No change
changes in v12
  - Updated rx_filter behavior and return codes for oa_tc6_hwtstamp_set()
changes in v11
  - Changed the wording of timestamp support to make it more clear
changes in v10
  - Added new API oa_tc6_tx_credit_threshold_set
  - Vendor introduced APIs to vendor support patch
changes in v9
  - Added Reviewed tag
changes in v8
  - Updated the order of the parameters in oa_tc6_read_register_mms
    and oa_tc6_write_register_mms apis.
  - Removed the reference to ioctl
changes in v7
  - No change
changes in v6
  - No change
changes in v5
  - Fixed "no blank line" issues in four places
changes in v4
  - Added information for new APIs in OA TC6 framework
changes in v3
  - Added more information for documentation
changes in v2
  - Removed the changes to the existing API
  - Updated information about newly added APIs
changes in v1
  - Added changes to an existing API
  - Added documentation to new hardware timestamp related APIs
---
 Documentation/networking/oa-tc6-framework.rst | 78 +++++++++++++++++++++++++++
 1 file changed, 78 insertions(+)

diff --git a/Documentation/networking/oa-tc6-framework.rst b/Documentation/networking/oa-tc6-framework.rst
index 2545ef694016..12d87cfc285b 100644
--- a/Documentation/networking/oa-tc6-framework.rst
+++ b/Documentation/networking/oa-tc6-framework.rst
@@ -153,6 +153,13 @@ OPEN Alliance TC6 Framework
 - Forwards the received Ethernet frame from 10Base-T1x MAC-PHY to n/w
   subsystem.
 
+- If supported and enabled, timestamps are stored in the skb. Transmit
+  timestamps are requested via the TSC header field and read from
+  timestamp capture register A, B or C. If the next capture register is busy,
+  the frame is transmitted without requesting a timestamp and the TX
+  timestamp error counter is incremented. Receive timestamps are
+  prepended to the frame when the RTSA footer bit is set.
+
 Data Transaction
 ~~~~~~~~~~~~~~~~
 
@@ -496,3 +503,74 @@ the MAC-PHY.
 Zero align receive frame feature can be enabled to align all receive ethernet
 frames data to start at the beginning of any receive data chunk payload with a
 start word offset (SWO) of zero.
+
+.. c:function:: int oa_tc6_ptp_register(struct oa_tc6 *tc6, \
+                                        struct ptp_clock_info *info)
+
+Registers the PTP hardware clock (PHC) with the kernel. Returns 0 immediately
+when the MAC-PHY does not support hardware timestamp. Otherwise it sets the
+name field of ptp_clock_info and registers the clock. Initialization of the
+other fields in the ptp_clock_info structure is left to the vendor as the
+PHC registers and their programming are vendor specific. The fields max_adj,
+owner, and all the functions for the clock operations, like adjfine,
+gettimex64, settime64, adjtime are expected to be initialized in the
+structure before registering the hardware clock.
+
+.. c:function:: void oa_tc6_ptp_unregister(struct oa_tc6 *tc6)
+
+Unregisters the PTP hardware clock.
+
+.. c:function:: int oa_tc6_get_ts_info(struct oa_tc6 *tc6, \
+                                       struct kernel_ethtool_ts_info *info)
+
+Reports the hardware timestamping capabilities and PHC index in info when
+a PTP hardware clock is registered. Otherwise, info is left unchanged.
+Returns 0 (success) in both cases.
+
+.. c:function:: void oa_tc6_hwtstamp_get(struct oa_tc6 *tc6, \
+                                         struct kernel_hwtstamp_config *cfg)
+
+Returns hardware timestamp configuration. Part of net_device_ops callbacks.
+This is the last successfully applied configuration, or the initial default.
+
+.. c:function:: void oa_tc6_get_ts_stats(struct oa_tc6 *tc6, \
+                                         struct ethtool_ts_stats *stats)
+
+Provides hardware timestamp related traffic statistics for ethtool.
+An unexpected TX capture for a frame still being transferred counts as a
+timestamp error, not a lost timestamp. A request abandoned after its frame
+was transmitted, without a capture, counts as lost; a late TTSC event for
+that request does not count as an error.
+
+.. c:function:: int oa_tc6_hwtstamp_set(struct oa_tc6 *tc6, \
+                                        struct kernel_hwtstamp_config *cfg)
+
+Helper to set hardware timestamp configuration. Part of net_device_ops
+callbacks.
+
+The MAC-PHY timestamps all received frames, so any rx_filter other than
+HWTSTAMP_FILTER_NONE, or tx_type HWTSTAMP_TX_ON, results in
+HWTSTAMP_FILTER_ALL. The rx_filter field of cfg is updated with the
+filter that was programmed. Setting TX timestamping to off may wait for
+outstanding TX timestamps and may time out.
+
+Returns 0 on success, otherwise:
+
+- -EOPNOTSUPP: no PTP hardware clock is registered.
+- -EIO: the interface is down, or the framework has stopped handling
+  traffic after an error.
+- -ERANGE: tx_type or rx_filter is not supported.
+- -ETIMEDOUT: the request was not picked up within 100 ms.
+- A negative error code from the register access.
+
+.. c:function:: int oa_tc6_write_register_mms(struct oa_tc6 *tc6, \
+                                              u8 mms, u16 address, \
+                                              u32 value)
+
+Write a single register addressed by @mms and @address in the MAC-PHY.
+
+.. c:function:: int oa_tc6_read_register_mms(struct oa_tc6 *tc6, \
+                                             u8 mms, u16 address, \
+                                             u32 *value)
+
+Read a single register addressed by @mms and @address in the MAC-PHY.

-- 
2.43.0


