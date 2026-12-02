Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796233094;
	b=fRyHtfuGSuSeqbtp/5iVOCYt1Z7/A3xKdNc5oDrF+qk3fchKu9jpSCeZHqeGvTQXxmz+
	 +rHIDIJmV1a49SpBgIk25uFiT98N4pCn7ZFTno4fSSqeMlbcEd7pOtlJRT4BDDT4oPsvi
	 X1indohi/yhUDXRUrgRlfHgTQ8rRN+f1tQ5e3rFQJcFF982Cfh63HHeBuoK4DfATSeBeo
	 C09iuygwlb4/5xP0hPaQ0qQ7Rlsz+Rgy0KXU4HzgMGcl8MO43r8XjV8sRbpeEv2kJ0tsL
	 pD1chZ9C7TtVX5fxes/7viPkNnh4mHaWegSf9RxRnLt1aM/jNzMt/QwqasEc6Vg7bgw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796233094;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FuzTWFGCCQFEJ7qpN+P/GBMzwAonZ6KgU7n4epYV62g=;
	b=Ab9jAgr+JcuYOAyodBq28T0NIGrwNgcEtSL8sXrsCD+bGzD/Yx2LEGthhpgBSFfeLhmZ
	 1InRfnAbPvkWtdM4oaEK50JlLW6dAshefP7MN0SsAcQMFyS2CXtrEJ0Sc3ixTCup9OZqV
	 hSf9rvVq8FEcqv2nTufOHu+dO5ChDnQrcEmWb+A7QHTNKpxcGF8BZlu0htXcO5GGGWfd4
	 pQiSCXp3KuvBSgatRi6O5DzJhIeECHwowXgcpGl16y8iD9I4I6b/fiFOYr0rfsadfuGju
	 NUGQHgEgiLOVJq//eG8VfjLNVivCTY65EFr6MzpxY7HgKngHIsdR+4EA4Cm/83/6guA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z90j8fA3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ECD6606A68A;
	Wed,  2 Dec 2026 17:38:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z90j8fA3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796233094;
	b=hMCQT1ho7I33poHy+nwSc0YHzcJF0KO6bzgNHJt5dMOn0CTwEzsF7bUg4Z/8tCXAfkML
	 vRZNKjrhkacBHEaXGRdWjn8NT3ncdfQdaz3kZaJ4oDe1H5QC3kuLjbqzH0DQCePiE+woR
	 l0mulpvhEi9nj9Icu2AIRoCmL3rxmlCq3jngPmAz0Kokso3XAhckdP+eJt1MLDGiMoOWH
	 xBx0TGGiNelU9B7L3oyWrzKt7bJbmpFcltuPAGGHVZGt2zTIUdsc4OFRer4rWKwy4beG/
	 hF+PTc9u8+E0dor+m2KZIvjvL5kE3ViTKRfSjpAWq/QFxZxTH6vriH5DsR1DXTKcWCw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796233094;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FuzTWFGCCQFEJ7qpN+P/GBMzwAonZ6KgU7n4epYV62g=;
	b=2SvwW5cCksBgofFY4SeeLPZnGK6eFKPtUAzWSwV+VY36iMcYWkPaT7smJA4G/bx+A2UE
	 7Z6HuD/HJlAZ1umLXDsfoZqdKn6co9QVMn1uPdQKWhqNqQb94hhmoDmTciLZUjsHCsmNr
	 4ekhATuM+smiqJC8btcHaDBaKhvQiUrxGJqVO/TjgX6pltGw390q4Lmp8IUGlhQSRRORB
	 koHiMsfSweHrCrOUXl4cesbf45wEPbKWr1XLeEhbdAmpsfsFXM96KpB1/VdxfxMCnPt8M
	 xphnwVJNKPB+tz/nMSDa9h+Ai4dfX5ig07yzaI9txQtwxtz+g4msT7OqshvZSbK98VQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 106801F00935;
	Wed,  2 Dec 2026 17:38:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796233094;
	bh=FuzTWFGCCQFEJ7qpN+P/GBMzwAonZ6KgU7n4epYV62g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Z90j8fA3QY6KZEHiFHVFnRiz9RIoiQTSFwSf0auV+uIG1c56buGadn+3fAHw0J7f9
	 /DUqCBRQpMS4Q06IOTm4z+OS0sr55a0ILhFOq8xBdNMJHgGSLXUKokj9hLJNK0MNMA
	 c8SuOwbTDJisq6ReATbV2epQWtWznxVb85EIp/04FWu4ZfE04I6qnjjU+UO4AMqrqO
	 QRvxhvdkJTKpVo2nkuvFw+lJuzIK9t/kDeTz4+lRD9+rqLBboHq0r97xDCvklvCqwI
	 sZm/zQqnfUx6Au9LTZxV8ufNmeMpN4muYYZvya6yr6l2bYP3sSBhkD94t5FbPtER2+
	 3KSWjvTp5a7Ow==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1D1574F599;
	Wed,  2 Dec 2026 17:37:52 +0000 (UTC)
From: Selvamani Rajagopal via B4 Relay <devnull+Selvamani.Rajagopal.onsemi.com@kernel.org>
Date: Wed, 02 Dec 2026 09:37:48 -0800
Subject: [PATCH net-next v13 05/15] net: ethernet: microchip: lan865x:
 Depends on PTP_1588_CLOCK_OPTIONAL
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
Message-Id: <20261202-s2500-mac-phy-support-v13-5-a2908fad2693@onsemi.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796233065; l=1057;
 i=Selvamani.Rajagopal@onsemi.com; s=20260531; h=from:subject:message-id;
 bh=pzp5kLTIHPyS2kNW/UXIdjUBSMpcEFsbjef2gCu6CPc=;
 b=DtOVZBwV0zgjklqWp0rw4F+rbYZkyX9lKGLM9gCLURuBSkwvedSP0apIK+uWBQCrqYcDWCQYP
 aiAGOAgUWcHA2SbDMoDrk3k/iFbrS/zG8yxgbxJsLRlkoLXsdpX99Nn
X-Developer-Key: i=Selvamani.Rajagopal@onsemi.com; a=ed25519;
 pk=5QRdM0HS/LGWWcUZZ9hVfZ+qbPQGZCumcTXOiN7Fyug=
X-Endpoint-Received: by B4 Relay for
 Selvamani.Rajagopal@onsemi.com/20260531 with auth_id=803
X-Original-From: Selvamani Rajagopal <Selvamani.Rajagopal@onsemi.com>
Reply-To: Selvamani.Rajagopal@onsemi.com
Content-Transfer-Encoding: 7bit

From: Selvamani Rajagopal <Selvamani.Rajagopal@onsemi.com>

Add the PTP_1588_CLOCK_OPTIONAL dependency to LAN865X. A following
patch makes OA_TC6 depend on it, but "select" ignores that, so
LAN865X built in with PTP_1588_CLOCK=m would link-fail on
ptp_clock_register().

Signed-off-by: Selvamani Rajagopal <Selvamani.Rajagopal@onsemi.com>

---
changes in v13
  - No change
changes in v12
  - No change
changes in v11
  - Moved the vendor changes into its own patch.
  - New patch in v11.
---
 drivers/net/ethernet/microchip/lan865x/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ethernet/microchip/lan865x/Kconfig b/drivers/net/ethernet/microchip/lan865x/Kconfig
index 7f2a4e7e1915..342172cb8837 100644
--- a/drivers/net/ethernet/microchip/lan865x/Kconfig
+++ b/drivers/net/ethernet/microchip/lan865x/Kconfig
@@ -8,6 +8,7 @@ if NET_VENDOR_MICROCHIP
 config LAN865X
 	tristate "LAN865x support"
 	depends on SPI
+	depends on PTP_1588_CLOCK_OPTIONAL
 	select OA_TC6
 	help
 	  Support for the Microchip LAN8650/1 Rev.B0/B1 MACPHY Ethernet chip. It

-- 
2.43.0


