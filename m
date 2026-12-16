Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797404313;
	b=th3dRiqUGGv2hITnWupy6MXqt1ehP6e+XEQfXxvIbfzLyylXNgCuuKLpQJgGJdyIlaAL
	 gMZ0F7QrdOM2oWdpkWVvASG51wB9E/UNSm7pHnmDIommW2wltwJz/VfMaandPW1U+52Xh
	 hPG+x91pHHl/b8lapWtV7+cLSED3oNWNaxYkrftF0cBIgRH1BGWlH8ozmvKsnwjZvJT7f
	 9lCbgcDPr42JVxQSTk9O3R5Ecsig9AGhA5s6IHxA8tAWygIks1WYgUyDIBahLE1C0VCZN
	 SUT4eLb+LEfnIHtSCNRibhf4qPmcudlv6lHdrBfUWllZL5v68ATQgCz1uwJpLI/d2JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797404313;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kjaGJ56GeHv95dC+DtYzUIw6odyh3qui1pEt4uJ/oos=;
	b=2YoBs2YoGJ8jKxutCuJAtNJ+cuNveaIZpCkw8F4efm/jAKEhZ/6XiR4c7tXQSVdvP59b
	 N7oLQc4Qqx2sdAopQCjPVVz1h+Y2ACDbgBSAFJorzNcv63QaiuAuhKefqBAoC94P7CRGz
	 6xwmXD6oLtcfIip+4sAnDDX5GBPQ3FlTd0UcJnoaI9M5GkGN/I2OxfiWOqw9tDdsYemK5
	 JJdSyBG8A7M8h1tR6ajuM+n7k+hfZvCKMLtDTUK/siQnmjf7dtJcE7Pw7q4VJLTGR+/vZ
	 mu8YcCWY6svR9BgSYYfE4r+RK5LHUVFdf/oPqEKWcylV4mwV5pdasZtBpJ8Hd+bXkvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vTWGiaEv;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A501606A68E
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 06:58:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A501606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vTWGiaEv
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-49d05d51553so11274095e9.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:58:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797404312; x=1798009112; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kjaGJ56GeHv95dC+DtYzUIw6odyh3qui1pEt4uJ/oos=;
        b=vTWGiaEvxyU2YE00S8HVaERw12Cwbix4ZnvwBKKGOyDmK1wssZWIAqolHYftV+KtGZ
         AY9gENRtyQhRf9DSVoOxVvYK9DxE7FXNHUU14xODsZYnZnboGOsOevuGap08acPNSlFe
         vY51bRBOMtXdPcLe0noGpW0gQOtwVniY6Tlbgq8/CD2t2uPeF/14ha5pE5UhQqpDNsU/
         aYhf36ICQign+wrRc6+ECJ4oxUEXVN6qO/5xKU3lkYwFIAUE9WF5qdgzw3Ymszbkcs6A
         RyIAUzO/ebZzR3GPTGJh13MFvauogvwWYbEM2B7jiE90DcA4kxHUI7BmYvIc2FaZhJYc
         vZ1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797404312; x=1798009112;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=kjaGJ56GeHv95dC+DtYzUIw6odyh3qui1pEt4uJ/oos=;
        b=tx/IVaN6KVFczBN6URR4Y4+9JaP30b8QLynHLsgVTWC89K/1nfMbrqd8FyiH9nIefg
         WeqsO1qbhn0/7AZfGWz4OVikvTmGW5eHAgtM2P/4p3YETTIU1jRM+f2vqZ0kttSGROei
         ksnAeVLvW527HJ6rF7II1EMGkSatP1nZymsMX6EXzPiW0nuHhsDHJysW3My1BMtiHX8e
         iQ90BT/QM+LhPZx0dh2Cgtei+590244/5hEQ+Rmxl4GGSGmv1mEECSjD4Z4Ps5j0JAx0
         N5e+Wb73rNYYJ9aAoJqrmTGM/IdXdcZm7go/guIBESluX61+njHFlXLr7/dN3r9OlMNL
         9riQ==
X-Forwarded-Encrypted: i=1; AL+hErGLB3k0SGUiFECnjWvqBDcORPBls9oo2nVPXXX1FO7ldWxVZVzBoiq5R9cVXvYMpyXNVWTQLxQO8tHlOE4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHAsi7yP+4iNCTd4IcPV1S6/mkO+8ImYMpQljlYZG5aZ0o2GbpM
	4LJhtOvVYsZdn2WQxlQqL6C0wn7OiMSpUoSrrwhBqc31ssresdnQuvC5
X-Gm-Gg: AZFdTZdeX/ca3863ZQVJ/YpMsdd7bGiYUunf+y+YmtvCXfdKDp4Hz0uraEK26EC4BqW
	rMjywFUqX7f1Diu499GaXvryGhr/r/G8kMu9yqVuKk0Mz3QxI6tAi2P2qnpsitU81hZ/zU7jtYz
	rBbCbAf8any4/KXoBAVkE1ycCxu8Gl9jw+FLTwAj2B7GO7opEUwEYg4UWzvt16jYspOrlZv12YR
	4uMevaAAwY+3bKUHmzZyTJtA1i0flo2Ka9QPr1rmgUBxfkwav1SyKedSFNcwyVwJvKfvsuYju86
	/i6IPYDpqFMAu6m9b5CdGzAodE7C0CY+XytTClmyNwE9p9KbAokdjpQv2MpTewaeldx2pT8g5Oi
	oEfkTW4blSj2V6dqlRNuB2uxqD7pC4tknDMeDBfId55M2J7ClshpFiDLqkL1ZEs+0Op8VxLmIp+
	AEp26v9yznSJaAFsQ0zlAZcRaKBgFVTeL4OYKiQeXSvj82hR0XeHGzJXJZak/fdgMyytPDBgIGQ
	HB+8GQ7u6It2bXXml0Q2PqoJ8OMx28HmfNcfc2s9wW6VQwSsiEg1wxCuEdjfwC3XVpwN0RjtOKd
	fHH5vVA2VR87GSqVakdXP5VzT/HSPI2Vyac3IHSIsIUhbWC9mxwU3+I6Jg2rr0r5oXb50fiVO6L
	UZH8QbSFQq+S5MQFRUwrv7BUreiHjWpQ9u94Kms4jqE+OYtrc3w+vOes=
X-Received: by 2002:a05:600c:3b87:b0:4bd:9564:39bd with SMTP id 5b1f17b1804b1-4bd95643f03mr7696085e9.29.1797404311988;
        Tue, 15 Dec 2026 22:58:31 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm177643475e9.15.2026.12.15.22.58.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:58:31 -0800 (PST)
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
	Joris Vaisvila <joey@tinyisr.com>,
	Ahmed Naseef <naseefkm@gmail.com>,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH net-next v8 5/7] net: dsa: mt7530: mmio: Impl AIROHA_GE_SOC_PHY for Airoha SoC
Date: Wed, 16 Dec 2026 07:58:09 +0100
Message-ID: <20261216065812.1788737-6-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261216065812.1788737-1-ansuelsmth@gmail.com>
References: <20261216065812.1788737-1-ansuelsmth@gmail.com>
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

