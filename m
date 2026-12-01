Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796132685;
	b=RQYgPX30O5nVxZFY2s8j6fmpeSgTq+H+PzeKzFSeDO70uKx2SFbuJtBHLQVPWtwx//KN
	 xBii8wZGZNc8c5GJXsJuRFYwaOWocstKZ2dQLk4l/qaWOUTGkF5edsWDdCGEiyO6MuKMZ
	 TGvkxdcMEKVwHqFHKurAHGMDH4J8jwe9E0jUyfmj3wI4c7MzjzrTDM/h5s7rn6iEtVBpM
	 djEL9jiU7njefIR0gyrj3tWgfc6Q9evyJSqu0KitkAt7SYJkeAwfu5MZV6f4fiAlrzAXt
	 rOl+9PVcucXy+1A8GhfznI0x5uC+FuGunxWMh3ABgHIyxXyEgSpuV33G84FmRDLPJPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796132685;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kjaGJ56GeHv95dC+DtYzUIw6odyh3qui1pEt4uJ/oos=;
	b=OsanIypTXxl2pJrErffLTsuFQE4uLuMDSFp8aOrNQCYiors/+g0RphsnaUgTtRTILSKp
	 c9Fu1X0/ydXdmi9WTunTnwapeYK8kOeNO9EbRcjGvEtMS3MPHM0+2X03xUVdiNU0ACB83
	 WAQklZahW3ILkvVPdaJBMkfFVj/UrfcGgznicwLvmTn0XtO2ESfAweSMqpkLkgtGfdrtA
	 jo2VSPiLt1gw9Pxwth5sDQ5sPNScSh9z/Nqag3OngUMBbj7QMxAAEmSrZgJi3NU3LxseN
	 g1CJaMeoeZ0kX0YJz/bIidBF6xwR/gHlbdz2jTGku9TBj1dtCGxE5/M2NwG1brCUnqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J3JEHzDp;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E740606A33C
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 13:44:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E740606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J3JEHzDp
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a357b1c649so6711199f8f.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 05:44:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796132684; x=1796737484; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kjaGJ56GeHv95dC+DtYzUIw6odyh3qui1pEt4uJ/oos=;
        b=J3JEHzDpRJpUbh4ATBHLraiXUyoo0lq6ahw2ljnd3F4ZDZzp9bbPk5+S6jjKH9NpCK
         Poa47k1IWrMbYolNm9hvADjTf1P9vUwkEGEAZKRBHJGKlPPKiT82+wibsV5Vg0S0VJKX
         A9RcLAbQYpFKAUEWo/pHdAxvLzK5oediaM/0qqKTg30oYmcH/QAA/D6/UK9zR4tP7ELB
         FO0lr/GUJm8cCLhZmic4qXQ6A6lT/T2eewKDJ09kh96i74M5GGKw7z9FAnh4OEqKZKlX
         99xNuW8ovz1xeAhtUTIwS4CqK1S+TFasl/iBTNwKbxQPMm4Zf4BzThQrts2zV8UMjluY
         6U1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796132684; x=1796737484;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=kjaGJ56GeHv95dC+DtYzUIw6odyh3qui1pEt4uJ/oos=;
        b=ZGRXvNMb/DKmY4W9MHswVrM0LPypRaeRBbA0iDjZwr0J14gdNVUOHboOeiH5/U3nee
         J/PrgbpdBQBe7dp/9MUml9cE/zsmlrEY2luPT2zEL4WNtnkecTqPa/FGJO9BexI7+7tP
         swdqiTjD01dix2lY4ZT20AV+IceuhsbRdyK0G4BrZAGoTRVJw/4iIz/3zMQAOjGgX9fT
         9dXgLf4RIli3QzW2Y5l82PE5ThucTmc4sbCezyCxWJ1nv/XqVgm4Xysj1GRgxKl99VRD
         U2boagCEiKFQg1MwmnXj/pqbpDQ+WWbXKsCrX6Ey9NAO9qmgT5fFPS9IGz2DR85su+8H
         f3tg==
X-Forwarded-Encrypted: i=1; AL+hErGXvgQc/dgwnPt9LAU4Bx4yEcgtPt1yUcyTgf0i3UlWIoUWHAC5fLWgXwxXgcqy4M53XE55ZhruEXoYwBs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/sEJmsuJvQq7g2WmjJ6/asfQzlgA6b6d5Gs1R3pMeMSanM/zBK
	8LZyVzrVbN86UXdGgy2DQPLgwKzkKbDC42LRyknNntrKYYjnsyrbpp+J
X-Gm-Gg: AZFdTZepE9X7lPr+ic6nIIP2j61u90oxvppB89VJHcUKkj/jKACKOCxe9wKS82wP7Ob
	zGgBjU32ylJFgnjb+AVYogACyaH71DMeut7FvS9OKjkVq041TcuSy6tTehudYyeyMZMIoLZTLFF
	4/8WeJwZI4e1vki0Xu65H6dq/TlQCI4k1F/6Ii9puStHTlXmPOUW/24rLpkPxf8S8AJr61VBoIO
	0/O/PH7zoetHNgESypOmFgxiPFePSeuVXh1/ItrtxnRn7CGYOyiAHnZaSnYrU70p6A+x1Z9lebL
	J4uUEN5EsIKUHEPQwenFRQ5tz5/kry1g04lUkD/PXqY4d+KLxUrJOeOPvZCdQ/O7XO7fp+RzXEs
	axEZVJWBccVr5THPtY/9e8Gpv/MgTAO6x19+EXeR/CL9HjRyL1VlYTBQJmitSS4GaSzsEFEQTfp
	eNrU2suy9tc7ElhzFSIL+fPzVzmNiINEVJlHuo1r+HPdNBFSApyNAc+jgHCDNWSfT6VHwX9dvRD
	yOq6HbgnSVHkZq+XI2HdsQJMOkm0ovUBH4Q/tT4thxyV+ozV7Jw21I+iID8mXHAoQRnHWeyifMN
	oxJH06ACIl4IZilihjvGDkgTnIqH6a5L/VDoWQmUTopnbh4IVX/tiEUDKHepSowQ/Dq49bPAgSS
	f/+q/6z6eo8i5WMjB9Ws=
X-Received: by 2002:adf:e010:0:20b0:4a8:647c:f965 with SMTP id ffacd0b85a97d-4abb348dae1mr53710871f8f.41.1796132683807;
        Tue, 01 Dec 2026 05:44:43 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ab65cb4341sm70195987f8f.4.2026.12.01.05.44.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:44:43 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Qingfang Deng <dqfext@gmail.com>,
	SkyLake Huang <SkyLake.Huang@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Ahmed Naseef <naseefkm@gmail.com>,
	Joris Vaisvila <joey@tinyisr.com>,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH net-next v6 4/6] net: dsa: mt7530: mmio: Impl AIROHA_GE_SOC_PHY for Airoha SoC
Date: Tue,  1 Dec 2026 14:42:05 +0100
Message-ID: <20261201134415.137116-5-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201134415.137116-1-ansuelsmth@gmail.com>
References: <20261201134415.137116-1-ansuelsmth@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Now that the Mediatek GE SoC PHY are split to their dedicated config for
Mediatek and Airoha, we need to imply also for this new Kernel config.

The correct config will be selected automatically based on the GE PHY SoC
depends rule.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/net/dsa/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/dsa/Kconfig b/drivers/net/dsa/Kconfig
index d62f0cccf13d..0283bbbb77d7 100644
--- a/drivers/net/dsa/Kconfig
+++ b/drivers/net/dsa/Kconfig
@@ -56,6 +56,7 @@ config NET_DSA_MT7530_MMIO
 	depends on NET_DSA_MT7530
 	depends on HAS_IOMEM
 	imply MEDIATEK_GE_SOC_PHY
+	imply AIROHA_GE_SOC_PHY
 	help
 	  This enables support for the built-in Ethernet switch found
 	  in the MediaTek MT7988 SoC.
-- 
2.55.0

