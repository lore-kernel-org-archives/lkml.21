Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985632;
	b=2f92gjKaewSIgmH6/yovfM7IusTwjTJ2SFCmrgfJiUeqPalsJ54WJfvbqYvLxcfoEYqq
	 IonsLveBYFv5bYcA63qTj7BUPvWaYxe1R/5kraB/CM1YGx8fSEx2kBurEmWguEQytJZR5
	 RRiLrRlm4ihFHI6RYtjcAmJPr8ofWZcYfOzuivUP/CKMkIPIFNmlPFB4OhggD6QcICs/H
	 MOxIO+AtRDmrThGL7QCaQFPqnjO4V+WIvu9Uvm+5KOsCHKbCq5Cb08XWYM5s3rJXdM9dy
	 5HZBZi8/9wCFf6ckz1In+jrod0ZjLwBwV9zfsEmVLmXX1/4jupHmIVgkAu13DjhqNig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985632;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=I7cIYjSMt6drHVY/eNGt2cC7Uy8Yv6H1nqNE49umDwQ=;
	b=CDQT8SV+ZC0pEHizmxc2PD3A+kAXqMx5rTVEKKwYlxtu3BAPYspePw7/AGit4y7w5LE/
	 5pXEaRUBrMaOcHy1SqON4gnHNjWut67i0xvRearE6oE3POcvuO5QOWUX7HEiWX88a7JFP
	 /kwJPlPBUiOpOd4xlaGfbTqwCI7kZfr3PUO0kEA8doKJWlzDK6Y28eliOL9c+VgNL+kQN
	 TgAgxancTTYTjs1ducS9MJgTHP/mwq4i56in+efhDMtMPCXucfl5yWIEGTHNnGn77By7t
	 19SjGsI+fJO9UoifJXbgxcFdDos96PQudrWaAYYgTWy2abN7hGQuHNVZtatvefBadSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=RUU+S8lI;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13F9C606A33C
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 00:27:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13F9C606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=RUU+S8lI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=I7
	cIYjSMt6drHVY/eNGt2cC7Uy8Yv6H1nqNE49umDwQ=; b=RUU+S8lIxgXSyQnjL2
	TYMKwd9XqlrLZkfFd+tqbRm6t+s+ulvVUtK70iWuhqnL/hVPfBVLCnHFASgkntY0
	k7V7GSEZzW4D84GS4aACMPuZ/Px6KwaS2HzpSS2cwoJTE0n3lPhcsDcKbG6Vf2Me
	hJfLkKnw/fPM8E8HBEbOS+Ivo=
Received: from SYPC (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3H1gyFStriynuRg--.46555S2;
	Wed, 23 Dec 2026 08:26:27 +0800 (CST)
From: Yang Siyuan <hsyysy@163.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH] phy: sun4i-usb: use dev_err_probe for reset and vbus regulator
Date: Wed, 23 Dec 2026 08:26:18 +0800
Message-ID: <20261223002618.1899012-1-hsyysy@163.com>
X-Mailer: git-send-email 2.56.1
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
X-CM-TRANSID:_____wD3H1gyFStriynuRg--.46555S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7trW3XF4UWr48uw48uFy7Awb_yoW8Ar15pF
	4DKF12yF9ayrySqrW7J347Z3WrKw1DKF4xKr48Gwn3XF1DXFsrur43Ka1j9FZ0kr1kGFZ5
	JFZ3Xa4jkFZYqrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j0WlkUUUUU=
X-CM-SenderInfo: 5kv152r16rljoofrz/xtbC7hP2K2srFTNzhwAA3y

Suppress misleading "failed to get reset usb0_reset" and "Couldn't get
regulator usbN_vbus" error messages during deferred probe. The PHY
driver correctly defers and succeeds on retry, but the bare dev_err()
prints an error at KERN_ERR level even for EPROBE_DEFER.

Switch to dev_err_probe() which demotes EPROBE_DEFER to debug level
while preserving error messages for real failures.

AI assistance: the code change and commit message were drafted with
the help of an AI coding assistant (Claude), then reviewed and edited
by the submitter.  Compile-tested for arm64 (phy-sun4i-usb.o) with GCC.

Signed-off-by: Yang Siyuan <hsyysy@163.com>
---
diff --git a/drivers/phy/allwinner/phy-sun4i-usb.c b/drivers/phy/allwinner/phy-sun4i-usb.c
index f26eed0..dc69e6d 100644
--- a/drivers/phy/allwinner/phy-sun4i-usb.c
+++ b/drivers/phy/allwinner/phy-sun4i-usb.c
@@ -791,19 +791,16 @@ static int sun4i_usb_phy_probe(struct platform_device *pdev)
 		if (IS_ERR(phy->reset)) {
 			if (PTR_ERR(phy->reset) == -ENOENT)
 				break;
-			dev_err(dev, "failed to get reset %s\n", name);
-			return PTR_ERR(phy->reset);
+			return dev_err_probe(dev, PTR_ERR(phy->reset),
+					     "failed to get reset %s\n", name);
 		}
 
 		snprintf(name, sizeof(name), "usb%d_vbus", i);
 		phy->vbus = devm_regulator_get_optional(dev, name);
 		if (IS_ERR(phy->vbus)) {
-			if (PTR_ERR(phy->vbus) == -EPROBE_DEFER) {
-				dev_err(dev,
-					"Couldn't get regulator %s... Deferring probe\n",
-					name);
-				return -EPROBE_DEFER;
-			}
+			if (PTR_ERR(phy->vbus) == -EPROBE_DEFER)
+				return dev_err_probe(dev, -EPROBE_DEFER,
+					"Couldn't get regulator %s\n", name);
 
 			phy->vbus = NULL;
 		}

-- 
2.56.1

