Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798008930;
	b=lIpb3+n0FMRUHYzlleTlF5KFO77OuHT+gtxyX/NGmoUYiWmfKeAECO33++Ra1RR4mFw6
	 idwSJECnK7jvbC38K8vTanuwzrPvg6bu6kymNUxcDANduVnmwu/fi9/xUaOy1k73SuCy5
	 MnEsS2aoE/j9U9JcYQQJCUfY33GNoiOCMfNBMau+/pI8ky5HhkvzyIZ0kQWYSYk4RwmYh
	 FbOR/GCyyxoyf3Zjy7/e56v3SuYMoxR0PoDCKr06gj99YQtUfahsX8vflVa3RsLfunBN2
	 pxGCrNy3E0HsGiiEx0WRZe3QAPHSXDRTMblNk01MRAbvd2yxiQ5guy9vCEMapXpCqWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798008930;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=nrbs/Gh38HFqkH0WH/UggkCz8O76kU1kZFy3lP4CJuA=;
	b=NpxzTw4DSfWCYA/A55k1eOG0y1WikcOaQeZIzXbQ6spQIc5v/j38Mmr8SemqJPY2UnhO
	 v9jqMCDyh/m77soIxJCrRxymZ/VILwYcY15aPhJhaAvHUOsHWFOOTJDeTDp7xx3+d3ops
	 OL8CxJB7keuRBAxpccJrZ3SS9hj5o0qMEbj7QsWhaGxizxSXTJqDtMNDzFEEGnI8yogbE
	 7GlYSGwqNtDb96mN/VcI09zNrlYBIjf8cmW+ltmAi0UDWbVjH3ErRBuxbVajy0VwnrFqO
	 1gi/PT2A8i4kRNQpeYIJXo3cGLhez+nrYbAcVUBrG0GPoSopSZUL418ZKJyp7+m9Gww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yLpZd+pR;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C56DB606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 06:55:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C56DB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yLpZd+pR
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8f237ff31d0so830881b3a.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 22:55:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798008929; x=1798613729; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nrbs/Gh38HFqkH0WH/UggkCz8O76kU1kZFy3lP4CJuA=;
        b=yLpZd+pRrq+LLKb3+0+y9VNlqfSELZ7fyMZTo6z41Y7TJmKfwXOv26HCl3kaQq3DGD
         g+ikcgV5ndWGtvDkuic9jpPmfqjEJ5YFf/38GOCy8jA3bIxd6p58aLr9OMW31XgpdYBg
         GeLB5S6/LDitHBunEuoT3gM5K5vBen5ur0YTifro/m3EoIlZCAC7LfEeZZYSrosyPMoa
         ZeTMwYIAgehdxma0kGPtDFb8jGcntTL5vbgv5dGlCmIJwib9M+Rqud02zm99OsIwc38g
         8DSFcGZ5kL8AK3/BacPl3Lk3ASrmWIAUJ8F+c+3ezz4Ds4i3tqexlpKVeueXoZIE10Pg
         XCRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798008929; x=1798613729;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nrbs/Gh38HFqkH0WH/UggkCz8O76kU1kZFy3lP4CJuA=;
        b=Uax7kHcRdf6mH3CK9NqUBJzV3XhgSOmhyIc36qVl/NAHp548Ob0iK7HQEQsyf7DoS/
         HZRGo9kA1FhR/i6Ls2kWxNxATVsuyK0FG/AtNTUw9MPyRSg2dFVnM1+1ESZ7ikYc+9MR
         uspNkPAKDvyKzFQ0jKuc27JoWYqls7LwJQ7BYmTQa7H25Fc9UxGOGO7z65hDmkErXgDB
         0e4LCiFG+6faNr5+rywdlyVEPqpknXtBHOMQ3STeNpdOTlsJaHEnQGNoK4kpllGj/tOK
         QnK6aQhXXqyZy41pexKfi748BEnv5wJO+m2a915CiLJEkY2Q3Z3YRuCFOtiaP3J0Exma
         EE6g==
X-Forwarded-Encrypted: i=1; AL+hErFiti0tSEaOxgQBReT9L4hLerSIP5ekwXP41xcT6RWPk01D9I67s1o/n5G3RqsbIiZvpfse1h5fjLSWEeY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGW+m4cabLr0f/6xcg3lCqOG3t0V86mXQgFZUhwa1FkZUPR49E7
	Ut8WwSYYkE6uYCACgcN8rBLOQ8NWG3ZGVk7RDIlfVN9p3tnhz46CiP14
X-Gm-Gg: AZFdTZdtBNktKEOOs7Kn/V1fifY+e6x3UqMl0/Ku/memKkW0ea5QCWqRiwYGm8yWqLe
	9NbwUQY6VXZjvpWeGyON7qpPSiPCoHpYsaLNBbTCjYKGH33ejGZ394VQzcEANUFjK15hyGPso6x
	kIOYSRvKmO3BZeBgEcarXq3CnCUJTGmJcxGolqrxY5JauQMmK+QEghn3jGZmQHCiVLrG0s4bS1A
	KwAJtgJQ3Z0W7iUlT57dGGWfjO2ySM3a9UHzCWW5tXGndSDLXkGXxhJGkiYIQJycQwXT82cnlzj
	hPuSF1FKLhyCUiqWYUT0D7SatXWU1lUcpPLaAdt+Pw/YcBcj7cCyiGWAlbs3IazBu4mGOagxMRx
	mfk6tjCkikCio3UJHYHcytBG8l+uG8t+WBb+DTKUPhOsq7dz+qFCrkWs/XsX+QFSa8xHhIwpjgM
	QaNcLzqYrwod+CkPD7xYKvfz1O3fSUs3Sz8FDAzZd74Jy9y1ycB1uCIcKYHkM2REUPl/2CVvqwP
	Pt3y/FCPthBjC68K0809j8fEq2NROJlTf4gaEJqxMb8PjoLdq6uMcQNuZ7pAiM4Xe/F1D8YJATO
	Ic0S613zpEtLO3JTkFjAI2lIviEOs7B9lmTrkdB3RrrDnPfqwhm3mEJAhJ4oVw==
X-Received: by 2002:a05:6a00:94c4:b0:8f2:272d:aa86 with SMTP id d2e1a72fcca58-8f274c6476dmr3748637b3a.12.1798008929005;
        Tue, 22 Dec 2026 22:55:29 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b282sm9722457b3a.11.2026.12.22.22.55.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:55:28 -0800 (PST)
Subject: [PATCH net v3] bng_en: add the 800G CR8, SR8 and DR8 PHY types
From: Alex Guo <alexguo1023@gmail.com>
To: Vikas Gupta <vikas.gupta@broadcom.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: Bhargava Marreddy <bhargava.marreddy@broadcom.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 06:55:23 +0000
Message-ID: <179800892337.3074526.7902873349824461875@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

bnge_phy_types[] translates the PHY type reported by firmware into a media
type, but it ends at 400G_BASEER4 (0x37), while the firmware interface
defines PHY types up to 800G_BASEDR8 (0x3d). For the 800G types,
bnge_get_media() returns BNGE_MEDIA_UNKNOWN unless the firmware reports
DAC media.

On an 800G SR8 or DR8 port, bnge_get_link_mode() therefore returns
BNGE_LINK_MODE_UNKNOWN and link ksettings fall back to the default speeds.
The supported, advertised and link partner modes list all media types
instead of the installed one, and the preference for the installed media
in bnge_set_ethtool_speeds() never matches. In addition, no table entry
produces 800000baseDR8, so it is never reported and a request to
advertise it is ignored.

Map 800G_BASESR8 to BNGE_MEDIA_SR, and 800G_BASECR8 to BNGE_MEDIA_CR like
the other CR types. The latter only matters if the firmware reports CR8
without DAC media.

For 800G_BASEDR8, add a DR media type. Give it link modes for all PAM4
speeds and not just for 800G, as for the other media types. Otherwise, a
DR8 port that also supports lower speeds would no longer list any modes
for them.

Leave 800G LR8, ER8 and FR8 unmapped, as ethtool has no link modes for
them.

Fixes: 169f6e8dd149 ("bng_en: add ethtool link settings, get_link, and nway_reset")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Changes in v3:
    - Add a DR media type and map 800G_BASEDR8 to it (Jakub Kicinski,
      Sashiko review).
    - Do not overstate the effect on CR8 ports in the commit message: with
      DAC media they already resolve to BNGE_MEDIA_CR (Sashiko review).
    - Drop Bhargava Marreddy's Reviewed-by, as the DR part is new.
    - v2: https://lore.kernel.org/r/179730623930.3231201.14266343274211646282@gmail.com
    
    Changes in v2:
    - Map only 800G_BASECR8 and 800G_BASESR8, and leave LR8, ER8, FR8 and
      DR8 unmapped, because the 800G row has no LR_ER_FR entry (Sashiko
      review).
    - v1: https://lore.kernel.org/r/179707933665.2595447.7615587290635743770@gmail.com
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code.
    It has not been reproduced at runtime. Compile-tested only (x86_64
    allmodconfig); not tested on real hardware.

 drivers/net/ethernet/broadcom/bnge/bnge_link.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_link.c b/drivers/net/ethernet/broadcom/bnge/bnge_link.c
index 3b0dfcf27376..d2a0218f90d9 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_link.c
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_link.c
@@ -13,6 +13,7 @@ enum bnge_media_type {
 	BNGE_MEDIA_SR,
 	BNGE_MEDIA_LR_ER_FR,
 	BNGE_MEDIA_KR,
+	BNGE_MEDIA_DR,
 	__BNGE_MEDIA_END,
 };
 
@@ -50,6 +51,9 @@ static const enum bnge_media_type bnge_phy_types[] = {
 	[PORT_PHY_QCFG_RESP_PHY_TYPE_400G_BASESR4] = BNGE_MEDIA_SR,
 	[PORT_PHY_QCFG_RESP_PHY_TYPE_400G_BASELR4] = BNGE_MEDIA_LR_ER_FR,
 	[PORT_PHY_QCFG_RESP_PHY_TYPE_400G_BASEER4] = BNGE_MEDIA_LR_ER_FR,
+	[PORT_PHY_QCFG_RESP_PHY_TYPE_800G_BASECR8] = BNGE_MEDIA_CR,
+	[PORT_PHY_QCFG_RESP_PHY_TYPE_800G_BASESR8] = BNGE_MEDIA_SR,
+	[PORT_PHY_QCFG_RESP_PHY_TYPE_800G_BASEDR8] = BNGE_MEDIA_DR,
 };
 
 static u32 bnge_fw_to_ethtool_speed(u16 fw_link_speed)
@@ -570,6 +574,7 @@ bnge_link_modes[__BNGE_LINK_SPEED_END]
 	BNGE_LINK_M(50GB,  PAM4, SR,        50000baseSR),
 	BNGE_LINK_M(50GB,  PAM4, LR_ER_FR,  50000baseLR_ER_FR),
 	BNGE_LINK_M(50GB,  PAM4, KR,        50000baseKR),
+	BNGE_LINK_M(50GB,  PAM4, DR,        50000baseDR),
 
 	/* 100GB NRZ */
 	BNGE_LINK_M(100GB, NRZ,  CR,        100000baseCR4),
@@ -582,41 +587,48 @@ bnge_link_modes[__BNGE_LINK_SPEED_END]
 	BNGE_LINK_M(100GB, PAM4, SR,        100000baseSR2),
 	BNGE_LINK_M(100GB, PAM4, LR_ER_FR,  100000baseLR2_ER2_FR2),
 	BNGE_LINK_M(100GB, PAM4, KR,        100000baseKR2),
+	BNGE_LINK_M(100GB, PAM4, DR,        100000baseDR2),
 
 	/* 100GB PAM4_112 */
 	BNGE_LINK_M(100GB, PAM4_112, CR,        100000baseCR),
 	BNGE_LINK_M(100GB, PAM4_112, SR,        100000baseSR),
 	BNGE_LINK_M(100GB, PAM4_112, LR_ER_FR,  100000baseLR_ER_FR),
 	BNGE_LINK_M(100GB, PAM4_112, KR,        100000baseKR),
+	BNGE_LINK_M(100GB, PAM4_112, DR,        100000baseDR),
 
 	/* 200GB PAM4 */
 	BNGE_LINK_M(200GB, PAM4, CR,        200000baseCR4),
 	BNGE_LINK_M(200GB, PAM4, SR,        200000baseSR4),
 	BNGE_LINK_M(200GB, PAM4, LR_ER_FR,  200000baseLR4_ER4_FR4),
 	BNGE_LINK_M(200GB, PAM4, KR,        200000baseKR4),
+	BNGE_LINK_M(200GB, PAM4, DR,        200000baseDR4),
 
 	/* 200GB PAM4_112 */
 	BNGE_LINK_M(200GB, PAM4_112, CR,        200000baseCR2),
 	BNGE_LINK_M(200GB, PAM4_112, SR,        200000baseSR2),
 	BNGE_LINK_M(200GB, PAM4_112, LR_ER_FR,  200000baseLR2_ER2_FR2),
 	BNGE_LINK_M(200GB, PAM4_112, KR,        200000baseKR2),
+	BNGE_LINK_M(200GB, PAM4_112, DR,        200000baseDR2),
 
 	/* 400GB PAM4 */
 	BNGE_LINK_M(400GB, PAM4, CR,        400000baseCR8),
 	BNGE_LINK_M(400GB, PAM4, SR,        400000baseSR8),
 	BNGE_LINK_M(400GB, PAM4, LR_ER_FR,  400000baseLR8_ER8_FR8),
 	BNGE_LINK_M(400GB, PAM4, KR,        400000baseKR8),
+	BNGE_LINK_M(400GB, PAM4, DR,        400000baseDR8),
 
 	/* 400GB PAM4_112 */
 	BNGE_LINK_M(400GB, PAM4_112, CR,        400000baseCR4),
 	BNGE_LINK_M(400GB, PAM4_112, SR,        400000baseSR4),
 	BNGE_LINK_M(400GB, PAM4_112, LR_ER_FR,  400000baseLR4_ER4_FR4),
 	BNGE_LINK_M(400GB, PAM4_112, KR,        400000baseKR4),
+	BNGE_LINK_M(400GB, PAM4_112, DR,        400000baseDR4),
 
 	/* 800GB PAM4_112 */
 	BNGE_LINK_M(800GB, PAM4_112, CR,        800000baseCR8),
 	BNGE_LINK_M(800GB, PAM4_112, SR,        800000baseSR8),
 	BNGE_LINK_M(800GB, PAM4_112, KR,        800000baseKR8),
+	BNGE_LINK_M(800GB, PAM4_112, DR,        800000baseDR8),
 };
 
 #define BNGE_LINK_MODE_UNKNOWN -1
-- 
2.43.0

