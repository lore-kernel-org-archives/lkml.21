Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796233094;
	b=QthQwBJFodoraUzNzw+1el4b+SZKX3PC+IHaA5dTaFO1xrKiZ+XxRMCT1uRMIzlruk3t
	 pI7cncaTRJqoOLAKVAdKWUAqGEa8cy2GekGsHA2UMuvsqrp5vNJX2gpc8HhVvjzMGp3/S
	 Ciygdjdgq67NWeSghzoI1+uxQMVGGFL5Kx/0ShyVgewOyvs+p+MPpGhdxZJdXQGEfRMIw
	 tWRNMcQC3t45itl9JPwWd9t31l6nsCEhuHhJ2uXibh1QgumPU7doyiRAqBkP7/hDmvUgb
	 CVOl41yLCBOR30osu9F47vnL2nSIJSGsl9GbVIp4MoWUcqm1CRn4ihodOaGFPw55pLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796233094;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/h+1vYj1aQ1BPL9vX+rlTaC9kPTGBKWaZKIQJh0eIjU=;
	b=zT+1ogIcC4ugDvpPmrsgXJ/nyWPBd8aCQA4j6v8aHKcaycDtIWQXVR/5fJ+GHxjNhQE9
	 JbyzoCCUH+XfmIs9otlI8UEDXZH+3Pd/YPSZYdWOtUDEqjK2+gz3jqPZZcNGNkfLHx15y
	 amnzzbjo+dmfxcHLYSdTuXqLmZal6oMPIiegchY+x9gadDcnqEEiRPHhiNdO4IKPWx957
	 ZZxRMT83sqUYhyOfmgH0lbmhWdWZBJgLoS6iN1Qi+PhjI8CKPO7oW3wGHTMY7NFXKgEUB
	 7OppPFMi71XD70D9jY8LHdIMjFenB6JPv7s/qBHWwI/Gdh0BMTfzKD4Mf0YduGky/nA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="PBAyFR/X";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FC40606A68C;
	Wed,  2 Dec 2026 17:38:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PBAyFR/X
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796233094;
	b=glVqL3oYbeGbl/hXMmYkSxJFKW5WPB2P+kRcI6h7EDvOmZ1FPoixutdlkGyAIx8PhUd8
	 9zaKjEEi7tbwsBt75RQSS+jVoyRqPcUqwCeFUgz3CjtKZccErz1utCe+HOLYj3Q5J+unp
	 81jTqh0pz8UxGiQfhfgC3Ihii9Pij222JXPrKvWxft2Rb6Pwu0NTKzY1h90CMgJyPxhhr
	 JbCGZ87Y677aFWSKNHj4+Sla9OgZ1osQIsBM4nYeT0zjF2UP1v04l/cUL/pHKANzHqMK4
	 Zn3m9huwwJUCK6Y4/NNouR4hJ1iAA2NhjmV/uM3PgMMmfG5d5GdZYGpktZv2y7OoH/A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796233094;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/h+1vYj1aQ1BPL9vX+rlTaC9kPTGBKWaZKIQJh0eIjU=;
	b=asGAvqlDqBmsT2/ZrO2c3i/gDTNvMRHfGj9w31kkhY8IHpZP7VNeiCwsVjf1wgsfia3I
	 WpbcrOW3bZgEb7b8azT6t95Hd1Go4SDeVgH4XulwxWnmHtSwv+QXEsdLHm/GwRsSi3Tn1
	 kixmlUf1yoBMEE/kskyaJuV50rdfp8goQJTKMwlQjSyxX4oyG8rGSIAkDKLqf5geAmYPT
	 6ls8IhIggA4dx5ENENWNqCBoKBX+PQ8rZtr7J3ejfLHGqv7PnzwzmEQnnTTO8K2lSQWPi
	 J4Htl4ZAHlfMol79o9Z7NIGYNIvNOjAhEn5BeSpv7EYGpOeUYKKlPA4cNIeclY+jPiw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 159FF1F00929;
	Wed,  2 Dec 2026 17:38:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796233094;
	bh=/h+1vYj1aQ1BPL9vX+rlTaC9kPTGBKWaZKIQJh0eIjU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=PBAyFR/X7Ni4wioOJkKsUZzGaqyzOjOJdl/og9Nx4ZzhDhsxDiU4weNWjUBPjHLd6
	 Xllse2lcHS3xQxTd/5f5YE7a+bkEcxcrlvmuXSoP4g8nlWebD6PC0kejco2/tNhz8n
	 /lQZ51xdPjfbQTAU+y/uBq+Ijq+OBrpzXH7rZEqVezXZ2h5qWdt3qh4wLYtCOvZRhv
	 9rip4UfLbZ9sBzdkd6n4ifsVew3bTx6c5FBKBJEaXZqPYra5aNcqhr9olYqnFr+A44
	 6SZWEn/EsfEdCN03AjRy+VNMnYVs9MCHX6kumA9Pej0JvVgNeSY6i+NeFmmYyfyUI8
	 CTSXYDWwm40Gw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 498E64F59D;
	Wed,  2 Dec 2026 17:37:52 +0000 (UTC)
From: Selvamani Rajagopal via B4 Relay <devnull+Selvamani.Rajagopal.onsemi.com@kernel.org>
Date: Wed, 02 Dec 2026 09:37:49 -0800
Subject: [PATCH net-next v13 06/15] net: ethernet: adi: adin1140: Depends
 on PTP_1588_CLOCK_OPTIONAL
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
Message-Id: <20261202-s2500-mac-phy-support-v13-6-a2908fad2693@onsemi.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796233065; l=1002;
 i=Selvamani.Rajagopal@onsemi.com; s=20260531; h=from:subject:message-id;
 bh=wv+YHehYHQ4B33a6sZOBUor3PVJaq0HZzNZsRduCpnM=;
 b=2EnnMRMEu0m2npS0ePILrPUVUqZLS95LDx4v3rzLX4V1oZKSTeZvA+87+fiDJY05RQ9RGniP+
 ixEHvd4GV8FB5FOhhCkCjRiwSJFY4/nBSW1wZUOs5zqdNEsbQkj8+xj
X-Developer-Key: i=Selvamani.Rajagopal@onsemi.com; a=ed25519;
 pk=5QRdM0HS/LGWWcUZZ9hVfZ+qbPQGZCumcTXOiN7Fyug=
X-Endpoint-Received: by B4 Relay for
 Selvamani.Rajagopal@onsemi.com/20260531 with auth_id=803
X-Original-From: Selvamani Rajagopal <Selvamani.Rajagopal@onsemi.com>
Reply-To: Selvamani.Rajagopal@onsemi.com
Content-Transfer-Encoding: 7bit

From: Selvamani Rajagopal <Selvamani.Rajagopal@onsemi.com>

Add the PTP_1588_CLOCK_OPTIONAL dependency to ADIN1140. A following
patch makes OA_TC6 depend on it, but "select" ignores that, so
ADIN1140 built in with PTP_1588_CLOCK=m would link-fail on
ptp_clock_register().

Reviewed-by: Ciprian Regus <ciprian.regus@analog.com>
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
 drivers/net/ethernet/adi/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ethernet/adi/Kconfig b/drivers/net/ethernet/adi/Kconfig
index bdb8ff7d15da..120a52e6b283 100644
--- a/drivers/net/ethernet/adi/Kconfig
+++ b/drivers/net/ethernet/adi/Kconfig
@@ -29,6 +29,7 @@ config ADIN1110
 config ADIN1140
 	tristate "Analog Devices ADIN1140 MAC-PHY"
 	depends on SPI
+	depends on PTP_1588_CLOCK_OPTIONAL
 	select ADIN1140_PHY
 	select OA_TC6
 	help

-- 
2.43.0


