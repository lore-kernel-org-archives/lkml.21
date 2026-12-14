Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797291522;
	b=u4nExsmUjwp0QLOuYuv1gvpUbiTx2hmuwafy/ska5BIatWoXpR4glyq8GDm/4NSrcnK7
	 Jup/ZfVGEBonhSlPFd6j+bjIwvp6o87liQy4hHUU+s2K6ijHqkfYGrUVC34ytSoF5UWe9
	 BpWPYEOWOqzS8CTjn7JsYQzEBlFDcw0T8sXHVZukVklJdVuO4Vkm0jmsEKZ3HapH0Id7b
	 RiEK9FNX2mc5oRj5GZGpaJp0l0xrrLkf+KVEjqpXlAPUTJQ0O/M7eiB4DA0rR9mIrxSdX
	 u4QQA69TcwnNLVlVrs040wfDwku8lCDLba3WX+N54/uAXOsLzxe9q43FeKnkHMQGBmQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291522;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=p6HN9YTEHseN3Ac4lALQPPp0I4UgVSv3dhTJU5C4JmQ=;
	b=ntYn3lKIXR0exBp/17KK820ONgpQBw6CQpLqT514n6KjOW7H28t1b727m2JftA0PZz/t
	 B3VJCvYbYltgk7Tr+0e8EpyO7UJAk1GBiZzhPIIeBD44+zJ8KJrv58EnjA2S+V6SdMmAD
	 XKh/vuda4fOk6fLYnDx4i92FKxoa8p8DYDSk51nrQIging6i/naxmSRNtvlqsTDILauhL
	 NuNZCxf+Trtlm/xIdpy5M9S67Ff8diEOXR9j48FL029jEvhlJeJbg33TV6JUG8RA1xCOH
	 ZlwEfqJVuF320AHeXAKs2/mhMp023Ms7uqVwyVReuUa11A/siAVAnFqh6y5YDwziyog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M3sXQCrg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C2AE606A685;
	Mon, 14 Dec 2026 23:38:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M3sXQCrg
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797291521;
	b=tgUgiIqH8VfZss1U6hKLdwAwgcuD4GwD5dq+uf3eJL+9N8RC+GVes3xK4JtPMj0ov3S1
	 Q17LaCWJC+WiThIdakOS5wPD+L7CIHbnX+LNYJBe/yPXF/5qt6NsyijsAjxIhRA/fKuox
	 PdZqzOZhK5aL4Ye0UxWoY9t44KYCqB5N/l9SXuwcG5gWGNiAF+LsiMN3IW2Gl1qoI07VR
	 t//7Lulwd48m9EA7HeQEyTsCuHCOeHT9u8Kihug4JwUnsJoyPE7oc+b5kGqDA8MKU70Sc
	 978dIy9ujiF4oOighracn4jyGGbBUIBIqBe/AKHsPU0Lrb5bzK7cDUTU/XJBepEeZmQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797291521;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=p6HN9YTEHseN3Ac4lALQPPp0I4UgVSv3dhTJU5C4JmQ=;
	b=bZzH1KGx6UgFoMCJW1oWPVGqhxRj1nOn/v8XN5pg3/91xZfB/qk1tjpNmHGCDzb1I5Q9
	 bNhR7eNorrYsiBSYVVhQdaCY0iSbSitY+zvdcLZl3KGCtu0CcdM9L1QF2bCVi7dGlJr4Q
	 vHWcb48h9EaIESeGxEGyKsLb+MYvmVagnwsn4++WUZ5UCFv2YeFxpgNUc3dJSUWcUCuAA
	 /B7Ao95BwMH9zZuawbaNp8vH1Pr1W7GYM410Z0VJvjWuz80qsOqqmf0x6fWUHVjbKgliH
	 7ePlUkSzzCjH/PkyLeOSKndeUDEZLV5gNPrfDmoLUn3cRqCaJLZuVTIoMWl0NAfbH0A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A3C8D1F00936;
	Mon, 14 Dec 2026 23:38:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797291521;
	bh=p6HN9YTEHseN3Ac4lALQPPp0I4UgVSv3dhTJU5C4JmQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=M3sXQCrg5Vyptii++XOBCl9j0pG6eqBDhe/zh3dnEe990i6pG5inAnTNq0cVLbEkd
	 1Xg7p5GY53Jcsm4wdGZN6nPZj9bcK9GVO9HsIgMr4E5fvetuj+18XapCTzadd1BC5l
	 DqWhQm8/QQbUiq7wpytkckvNFgMmqb93RUQC/giDKtmyHhI5oUQ0CJXZFtKBmdyagv
	 9Fc7qQowa1lpwQr0GHw1quvwFGVJqQOmdvAejM5IIqds/c2e+t8JAx7xR+0OZvZhxR
	 s+jfGaqsYfaGbMdWXHa3LSsQ2JEws9GPUCmTHeg5d7OgM/dFXEGmPW9Qszm/clV3nj
	 TxKT6QMsxfQaA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5B72D53DE4;
	Mon, 14 Dec 2026 23:38:38 +0000 (UTC)
From: Selvamani Rajagopal via B4 Relay <devnull+Selvamani.Rajagopal.onsemi.com@kernel.org>
Date: Mon, 14 Dec 2026 15:38:04 -0800
Subject: [PATCH net-next v14 05/15] net: ethernet: microchip: lan865x:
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
Message-Id: <20261214-s2500-mac-phy-support-v14-5-75475944266b@onsemi.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797291488; l=1088;
 i=Selvamani.Rajagopal@onsemi.com; s=20260531; h=from:subject:message-id;
 bh=1s3w9R+kbFdgW4ULU9ZSpLhckgA1mUedfqhTNPN1HQc=;
 b=F4I+jr+nuNfGj+XJtktvpOUDorNQppFRTZiygTubi4AF13O8Hkfu2WmeczugoVDtJZNoZsBSA
 1M+/+0vQzQ4ATPKMteFtBCK3wcg3jEnvRLtVCcxslJQ04QBYY+2XFJL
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


