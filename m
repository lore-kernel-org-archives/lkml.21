Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796233106;
	b=vPswBIWpjIE3iuBty6nTY/3ITrRSORjnnCugkuXWlnrSVrXQ/vKEkiAOVdnLLkv2ad0Y
	 +qARUcDPlemHdWi3F9XLUxImKhx+DmKMz8p0LLS+OkQQDgxZnQlj25tQ0ynLTyRKLIwJ0
	 sanbICORpkW1oGWz29pYKw0vBbEW5fCdidJbwI0cLoLAbMZnexSV5sm8FcU1ZO/nT4XUl
	 hmiHVsdDWuykcdTrcNf8mZcpL+srsaOB0Yq8t2jaPGf/g1KI66d5aUpVPrmkp/XxFTxN1
	 I2qRHSV9xDR6LVPEXPZEEMETCkthTFMxwfqoKvh+tTppslz2X/9VUClMma/OiS8WJIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796233106;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xpH/p5y8g+jRVNDHItZbf8OEy4pShtxLkHtugKwqE54=;
	b=nxkGepl0+HK+baF2fD1yjIXvtgZL92M/BjQ2cQuJoLspVKecJgCHUUrp5kfZuhNBjzQg
	 Gs+nX+WQIAl6/OnGdhHGDl3oPCrK0Ns/l0CfaPx/TP7O8BmO4I4Bd/GAywbQ2ZfUoAtQX
	 XbJaRXqicDsqD8iUZsJxQJSW8EMRBnQQ76CTGC+WjzNIe0r6WzsA1lHqk9vCakGZgDm6e
	 n4AUfUKluZ39fac937Kku7b/3xM4zFZNgG2ucX5INtTK0xhk+Iqv1nt5PLnSDWj/JTgNP
	 T6HJu/TS4KctmSTFFYUPmByh9zGaWhyv97zwK7qNH/ie/XaRl0NK9qb3rfje6Dkahag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FPbwgkeO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12560606A6BC;
	Wed,  2 Dec 2026 17:38:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FPbwgkeO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796233105;
	b=pPWb59I+4d4FgJ2CfGwrDgfvl3PwJgep9wlQYRGG/pksP3TyvUgqPrSFsg3g6r/XYSFI
	 m5yQ84wnzhon+VfSYAZqWPIgGk62msVpW/jbdXVmXiZ275wAfBoWX0vZrZSdSrLdg3riv
	 QnpjNUWtbyJhJEBxI2r9MZsCFzzSGLSHnaVSm3DyNESqCFtbPV+gEezcDkaoVtGv7GH0c
	 Lt4u88he9zDZnW2KTXlB6sGYvFyY3mn7U/LiZGwBsDba8e7WAHeFCIGu2b3PBotAQUh5Y
	 UmmOcff/D8HHMfC0xu7GWYoMfvfUnvFccosAPUR6AmSQPH1fqf2TMucC5ElLQy8vx7w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796233105;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xpH/p5y8g+jRVNDHItZbf8OEy4pShtxLkHtugKwqE54=;
	b=OFuoQuubuaHLC7w6GmgwBIvCrPQ5PStN6wYoalfeiUDGg/K+5tJ/ER8cThKAhP1/kCZc
	 h+zuMDJT0h3b+oRC/J0frTuc8KtIuNHMBB62SpYO8GSzJhJdMUpDNMv5bKAqvGxdWWf5D
	 UXKelKKefRx6q0kJEXhUWUU5IWH636zNSfrnNTrivG2+kggVS3HDgAAlZjJqghZ0rP4fC
	 SBX5841t2WqqwTiJzgCD1cSumTDxgHdmIZjFZI/8Ya3Sc79GyxNTBt9yY5mzkRQ5aU+Gt
	 sw8zOw0YCKkjmrCisiZzFvqgkWa9d9DXhO8i+E3dtadn8QpUitiv0A/JMZh4FZ+V8Dw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1DC541F00929;
	Wed,  2 Dec 2026 17:38:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796233105;
	bh=xpH/p5y8g+jRVNDHItZbf8OEy4pShtxLkHtugKwqE54=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=FPbwgkeOQ2aNiToJYLD4eSYsh4zXLhyrtBL806MWpRC7vJtks8cyYoIdDzjx/W4Xb
	 SjxdzskZjAY1M5MkIhns/oqjubhc0xnctrROzgVgl/uSk7BxA+FoOAVZePBCeVvU28
	 O5qWw1CudZneXAbScypOsz3i35V0DWwt8IfzgPwLQLem9uUoAyWGva0A7wBAUFsNw8
	 k/fikpnQdVsqb6hR/tsccg8GyKil4IGRIfd5ydfgSGzAh50VPtAmXWOymAqGR3RdoH
	 lk0fY1KRIXs+eSWg4z+Vw+EXVufdJW8PhqxHAg/URwWDhCC/Ecpg096s9NRqdqwbuh
	 ChLYCqG52+6ug==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9F7504F5BC;
	Wed,  2 Dec 2026 17:37:53 +0000 (UTC)
From: Selvamani Rajagopal via B4 Relay <devnull+Selvamani.Rajagopal.onsemi.com@kernel.org>
Date: Wed, 02 Dec 2026 09:37:57 -0800
Subject: [PATCH net-next v13 14/15] net: phy: dp83867: Use
 genphy_loopback_no_speed()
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
Message-Id: <20261202-s2500-mac-phy-support-v13-14-a2908fad2693@onsemi.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796233066; l=1434;
 i=Selvamani.Rajagopal@onsemi.com; s=20260531; h=from:subject:message-id;
 bh=6WrC+2Z9ZXcehynbUzNcp2gavOcG7S3SKpgerJ0nHRk=;
 b=p7CbWboh3Z3aW0P/NxM7vb4GPWXZ/y8DBFxt0MUR6N10R2dxZM5w1R+2pmnh3clnxEkSKz0nU
 ATdSU3HOOy1AIJctHeOQ3rtSLiQ88mEd1nmCLvESukCxqon4iNt7XyL
X-Developer-Key: i=Selvamani.Rajagopal@onsemi.com; a=ed25519;
 pk=5QRdM0HS/LGWWcUZZ9hVfZ+qbPQGZCumcTXOiN7Fyug=
X-Endpoint-Received: by B4 Relay for
 Selvamani.Rajagopal@onsemi.com/20260531 with auth_id=803
X-Original-From: Selvamani Rajagopal <Selvamani.Rajagopal@onsemi.com>
Reply-To: Selvamani.Rajagopal@onsemi.com
Content-Transfer-Encoding: 7bit

From: Selvamani Rajagopal <Selvamani.Rajagopal@onsemi.com>

Replace dp83867_loopback() with genphy_loopback_no_speed(), which
does the same. No functional change.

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
 drivers/net/phy/dp83867.c | 11 +----------
 1 file changed, 1 insertion(+), 10 deletions(-)

diff --git a/drivers/net/phy/dp83867.c b/drivers/net/phy/dp83867.c
index b4b4931c6f8c..dc00484c6c7a 100644
--- a/drivers/net/phy/dp83867.c
+++ b/drivers/net/phy/dp83867.c
@@ -1057,15 +1057,6 @@ static void dp83867_link_change_notify(struct phy_device *phydev)
 	}
 }
 
-static int dp83867_loopback(struct phy_device *phydev, bool enable, int speed)
-{
-	if (enable && speed)
-		return -EOPNOTSUPP;
-
-	return phy_modify(phydev, MII_BMCR, BMCR_LOOPBACK,
-			  enable ? BMCR_LOOPBACK : 0);
-}
-
 static int
 dp83867_led_brightness_set(struct phy_device *phydev,
 			   u8 index, enum led_brightness brightness)
@@ -1291,7 +1282,7 @@ static struct phy_driver dp83867_driver[] = {
 		.resume		= dp83867_resume,
 
 		.link_change_notify = dp83867_link_change_notify,
-		.set_loopback	= dp83867_loopback,
+		.set_loopback	= genphy_loopback_no_speed,
 
 		.led_brightness_set = dp83867_led_brightness_set,
 		.led_hw_is_supported = dp83867_led_hw_is_supported,

-- 
2.43.0


