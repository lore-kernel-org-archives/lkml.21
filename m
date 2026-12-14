Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797291524;
	b=fRLRIcFtRtltggVveQS+Odj8mNkvs0DLhNIHuj3W41d6NGtODFbqc1qZ9g+qDygJ0107
	 NIg/cDhZAGmUbAwdYXQPz06SUdWG4mJFlnYlp5MvLWAaaQVPLvDIESV3Xv4COLhYy5fP0
	 OPUp5aS25S4d9OVu6ZJRih2j88gz0TxbSvSoQQWE0C0QrGMMj5Jm6numc7PuucPt3mgUY
	 uX4Arnt0VPP3ktpoozr/fyNocSfe4BfZIfyU1ObWSCLNji9cb/ajLjRog4TAuuKwrjl/y
	 NaghQ8gDzPVez6OrxCSLAi7ZPO9DXP2WGsgKc1Wihantgqc3YsIQBMIvNWwQA4P4cBw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291524;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=p5QjnRCSz+evffuTNZOLFB1CRRApDnMi7l3SevZSkpQ=;
	b=wg7eslterhO1PeFxKKb/H2p5XfExVUH/uj7g1X0MbeewmrDJGTq7yETZSG4XycKhFG05
	 2gx+6JYmAx2R2udzG8aALgH3lzX6XQ/NvEvQvuP5LwtfEwL9MtTV5/lIz7POuB6aOV2+J
	 ObjStDtmawJ6RTL+zgCEblLSFJa6UsHZL2xIu0Nw48xG/omgkcwwbXgy9glZHIjaevYBw
	 qOb3tTvVMCdamkizm/iH0jpzk1MbsDnD5ZOtZupKKZ+gFirhtwAH8WK8MYnqjE2A/v9nR
	 nl0wqKNMATq2HnA1UIiOlw8hkWk7bux9LCVdEszspIkktYHDKsN0YFbX436zvnrq0wA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mB81jmZT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B23E0606A693;
	Mon, 14 Dec 2026 23:38:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mB81jmZT
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797291524;
	b=RThUUQxga40m9VhqH0U2bmxf6bjhFkjkHptP2tUGFBIcCLiRWzc+tBo3rtFHYvA0gx9n
	 W2Z/hPs+urSyK/GF+9u5ePCVACYKvN7UivtLWz1swuH3k7HQYTWy3Jw5kIdUTLk960UG4
	 T/4+WGreBIQG6oegsmTH6WxaQsMNkPgMxoGGygGgH+20QjN4+qOGd7pKy/t/i5ZowcwqC
	 OVaGeRxd1NVp5nnB2O+hyB93xFUq1K1rK/yabvO3vPWvfJKT8nd9gED2D5UxBvl3LhLeS
	 aON3bVPP8SjDJ5y0Xqxy/zDwOjKCPprk05CXAY2b/sfV/hRSykAo2SwV5c4bOBrHFMw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797291524;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=p5QjnRCSz+evffuTNZOLFB1CRRApDnMi7l3SevZSkpQ=;
	b=fVcZzIyeSS1As6IMz1wXJsQvfWaVawEZFTkTl4Ly6ZTBjAK9cZcp2EsANQ/98cveXJ0h
	 hER62ggV/GSzEfRnJ286RAzW+spGXS/GKzxZAqp+0XSy9zG0gdgR5cITqqSzCTsE9X2MA
	 zBmAJChCjfxiT5L9MCF7R9Kk0zoa7F5cC43mnjiHPjQvEb/RztqHwm5RUWGH/xKUkklLj
	 1BIdGGvsE0DtaNfx2BNu1xSFQTlKSenEEgrV5wmVHEYIuOVLdR4GMDwabYBXXq4Ek+3cn
	 Z+ZI8i85RHNzKVn/0OFvsquIWXFQn//vqhLLA41rAsLyJ+hH725C/1CkfwoDu0v2k7g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 897671F01579;
	Mon, 14 Dec 2026 23:38:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797291524;
	bh=p5QjnRCSz+evffuTNZOLFB1CRRApDnMi7l3SevZSkpQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mB81jmZTcdvLhBwEjd5RGYK0s3j6P4H9jR5d9NCF0ecfBs3sYOqT3Bg4qNu1ZEx7f
	 lWhKh4IzApLRXmFjJ0EZ+ze/tAjCdAjQSAWTpL9Ai6qYcp0SFApB6F2KUvIgVvqGFM
	 oYh3nWrfY52kspP33Fnc+hv53WzZWOuUcF/iSd73iihLGi5M1+TVQBXIFtecoX80xD
	 coFai/4UsoWUfC/cQI5Bf2+pqHVDjdA3WrIdw+1doX7b0YJKqe3kE11BCO4WmpSN0I
	 50QbZVNs0riT6GoHoId/0mRY33V6Dbr+wRHrY6eUWbyTN057KTjlbq4nzSJXYHvgRn
	 4VW7f5KCKyNuA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8E5DA53E06;
	Mon, 14 Dec 2026 23:38:40 +0000 (UTC)
From: Selvamani Rajagopal via B4 Relay <devnull+Selvamani.Rajagopal.onsemi.com@kernel.org>
Date: Mon, 14 Dec 2026 15:38:13 -0800
Subject: [PATCH net-next v14 14/15] net: phy: dp83867: Use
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
Message-Id: <20261214-s2500-mac-phy-support-v14-14-75475944266b@onsemi.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797291489; l=1465;
 i=Selvamani.Rajagopal@onsemi.com; s=20260531; h=from:subject:message-id;
 bh=xz9sKIodmKNOdohVp11Cs8i1rdyaB9pkBTrlMId1IeY=;
 b=gH1DsLTXo096x6fxiyHcVC4uW69O1+2SU70WE6NtZHQ7biPQN/cV7zI5abpagWWE0ivZNwcbS
 dIKsQb6Q1cIBXKmTcLqJcyQ9TOlINaWrZkNKFygIX6I4+rAMudAs2j5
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


