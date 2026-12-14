Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797291523;
	b=HZX0ATrTiWizVJlYXAeiKC8SpndaH5eF32tnv4Eywt6YMb27R00rDv/OyNOCyS8AsLmX
	 HrzFJQpX3697o3Pf4ljEJipwpPFHl1CIgD6dZeNHg/x2I/Leg2cLFzRubG/AiiAnPHDpw
	 GXxT+FQAu0M2uISt1760nIAfMaLGaqDFE02MKT9bhlvPtaraJGncnrFCM1IhJ1/HsePe6
	 1bXeaVxkGeCCl2mlZd1a6/nJ4G0aO2i7Rf/JoEXVtko3VcGpWWpYxfE6weAKQtXjc7OvS
	 nTzote4+TG1BKzuI1CvolvBIMP4SQ7LPJgWaaOMG1mcREtixqd+TS2YnwWLLhWbx7Ug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291523;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6h4Uw81rffzmVgFoJ+SWSnp7kIyXsNVFu8ii7R854wU=;
	b=CmO7keiFu52BTxHCkyqDPHHc4Zabs4MzBbfDN4t0Slwd2X4SCNu6hgBHIUmOvcN6/siG
	 wqA1ievHQzEy7ClTjTD1kF/cNjtvxOMWiIP1/sO3nfA2cSvS3vDonwy67uN+cYqU8vyi0
	 s3EoKy/50HlaSEs+QB7BsfTP4DA8POypZLJKCPBW6d6YKz0kt4mw0IPBKqvHD6jZVKLX+
	 Rt3XjXzhpwjDHUf9riMx6jJ2X6qSRiau99Fzf6wwAfYvGoZF05tpb95JRLt4bP3grz6ym
	 nPu54nWlHpqwnWDsQcsj8P3hjPp6WsWmHMH1lgYwDndawM8zBVvPan3dHA45sHl8GUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KQmQmouO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5EC4606A68F;
	Mon, 14 Dec 2026 23:38:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KQmQmouO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797291522;
	b=pnnN39zk0JmB7lTB83eK+N0TfejvcKy8cEQzxx/X44Yg2SV+ivIESHq73pEYwjmOEAnW
	 FR79QS9T6nAXlMv0EB0DtF9Wp/n5M85KCC1nLSFniWf7kr78uFsIf9HdkfDG+bZ0R631I
	 XU6fFmLZkc0+cERyg/xtC/IsE/GY/IruDC2fp9xivSwlOOkEgFGW/FyC0V1pjxkf07cKg
	 j8HICEMtQ+lZVvgV/AIHL040IEXFUFl+sGbr/lTVXLq9zJqF5hdcJWvlwUp7yM/qdBJt1
	 ssTt2j7yZWQMeD1GZK6hsnSaqCI0561F0jDzKsZ1PcVOfqWSPLP2wAHxRgBp35Liq4g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797291522;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6h4Uw81rffzmVgFoJ+SWSnp7kIyXsNVFu8ii7R854wU=;
	b=aukBoRlkvaOXhW7trKo2wYdkGYpb74i1NAqbNngUg8SjoNhKXjTgMmuUVAsqJc+nt4JE
	 zZSVBlcBcFBa4ae7sYEUF6iuZktln7yexG9gzf00YA9NK4TXrkx88ZbBNFTV/LwVtoryk
	 KcLspH3YQx2/4CqqDeoZTHnZYspIztAsJU5bErifyC6PHLLrPBU/jo+4GbnwrDA897hF/
	 m7zYH7C6dZqjCwnwaQhyphnCM6iAl9U/XPdicq9wW68eojr59aZ2TBxDjlzlAWyXORMj0
	 uyzVg+fXCNyScAcwJjNhJmGpPf4iztYs08dk3af9zl4jOkiOds8L9Fy3QzrDnVM8maA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AA73E1F01565;
	Mon, 14 Dec 2026 23:38:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797291522;
	bh=6h4Uw81rffzmVgFoJ+SWSnp7kIyXsNVFu8ii7R854wU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=KQmQmouOg8ZQXMPhHZjDQKSMQRuVBNeLQ9c0GovkiA3WDKVk8FQ2VtKvDnOmC1NhZ
	 X9S54oJkzVyuxUBHU9m57emhvmedNuw28rWadjzEQsRO69HCUlAUaX/cQAiyPTz51b
	 aiLV3dzYGhg+Z5AwRom7bFHiKexZYuO0jIv+h86Ol1c/qsO+oPkb9ofop5uDHDIij+
	 JY6OhvWNE3kWWWWFcX7Ve4bLwpeXeKr0V02x2NMeRurYykOHE7tBHuyzxu7Kzdetks
	 K+Iv6tiCLDpNOSu+gUMf/JtQ6+xUjynmyN+B8rK7CpUHNeQVW+uySGfnLPuV7UwA7o
	 kgE7v9pUaSkcw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9ABDA53DE8;
	Mon, 14 Dec 2026 23:38:38 +0000 (UTC)
From: Selvamani Rajagopal via B4 Relay <devnull+Selvamani.Rajagopal.onsemi.com@kernel.org>
Date: Mon, 14 Dec 2026 15:38:05 -0800
Subject: [PATCH net-next v14 06/15] net: ethernet: adi: adin1140: Depends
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
Message-Id: <20261214-s2500-mac-phy-support-v14-6-75475944266b@onsemi.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797291488; l=1033;
 i=Selvamani.Rajagopal@onsemi.com; s=20260531; h=from:subject:message-id;
 bh=OCrS5l9JtJ4YDyrd7I+MQ4IWPtWbIZaKIiWaUIXyk8Y=;
 b=WrG4XV1PYi0nd2Qr5Furwn+JdUjyJB2BGofz5op07BQZvq0u8ndGXOeAv7hecif7RJz7PbIo+
 UVll/+xxEicBM3Sj5MdMEpmx+VDxlYf++qLMT+wy+WZ0PtR0htxwarO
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
changes in v14
  - No change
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


