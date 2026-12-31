Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798750550;
	b=y2QD2RsPVDq9vvGOcy8Ufst6s+qTAphwfD2u4F5GXzwXn27Ak74eBIg/HetDcjvHUeh0
	 zzUS6TRvbTMUSJ43qeBBwF/TAWSuRmpvLIdZQ4tWM/GO2nyFXWvIS5jfa8CJVULFpraZn
	 s6IakxqQBmvmtQPyKTK7qEB23NYG1jTMaKVzoAfCfiMiXNtKBUY6s5u/SN1hTYimt8Z6s
	 i844ysBiia1DR37y5Ln8m3pdWl1mX6QxMv0EQSouzkktzjnd6Jr7xHX4+2TwokSgSCuxg
	 bYrHOEAuw6wQ91POhcb5CPG3w0c8g6UGuXNVo5v02aEVXa8nZD5m6dFGAX4TEtMOSsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798750550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Er6Szo9Ps8+cMH8l8eXhDml+5jiqCRT7PQQ7lGARLu8=;
	b=l0u5jdSfEnnc+BVbk/gcvlLsHPbxqfHIlzbZ4cqZzky5QNFmZxB0JX3bL0KM599SMCZ1
	 4o9hPuhb75bAkLAyFluHs2bzHibncX/otr8uSBlJ6oZRs/NhUeMVqfEuUh/At3/JMLjmk
	 9X6rozqCi2aKB/YCYB1Um8kuJ0om+OFW4yBueo1rUJ+vs5fHdKuNWvpV1x2O/D98CZ19s
	 FXOdNdAqOsFuq/CVtfXn30dAhMe5qdIFBYYn0Mlju1F8x+ZftAaO7LaW9wZE1OEoSPo+g
	 G1TWuXrTv1yW47sCf/9M1zeKnHqEDhFW06Kwm5wOij87Tgxy4V9vXJdF6ZSxWor5KXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bg0PQbOA;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F04A3606A68D
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 20:55:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F04A3606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bg0PQbOA
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-386bd881d39so14038159eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 12:55:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798750549; x=1799355349; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Er6Szo9Ps8+cMH8l8eXhDml+5jiqCRT7PQQ7lGARLu8=;
        b=Bg0PQbOAk0eIMPLvW2infNGfXzJ/EZ9yeQVNhB6sPyQz2IMkY7jDvbY85tnp+g4yn/
         AmmYnbIv/YWpDYvIyf0pP2RhXFfhbMlG3DpTKAknvoCYfh3q5f8ohTWukBvChSAlBQUZ
         W4wkyf0FXrD9nKA6GTsMqDscOvXQouertLueVgxvPET2pGzbA/axZ+2XgaI7tdXoffPh
         nMtsLF53uuh8EEwTryz/vfoM0a3J4kL5Ac2clyGnUZQXtS/6j8lCuvUVnmnmnfaHsqh2
         e2ajumRioX3y0gCb2ETsElYw1BgV1JOyvEzYfVCW/pelnJ6m801wfAg94ISJJTt7vjP5
         AjUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798750549; x=1799355349;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Er6Szo9Ps8+cMH8l8eXhDml+5jiqCRT7PQQ7lGARLu8=;
        b=Hjfcc0mWPnuC5u+8v5xCLp/ubntB2utcACFYil7uKlwFdicA0938UZMKYp/mxelxF8
         Fayxas9IdgIdbpm1Vxg2qRsf8fUN/ZbHhglHr4fs4P3p9JQDC7WJZt4djVh5dQZkf0z4
         E/NYSbjcHi4PqFHgssrlENglPQPFzjFFuFa0gX33vIsXa+fjFDAtKom5vs+Rze1aDzHn
         d8gCVD7DiCiqdbV3RDpPz8SgPidVYaMFC5z4Y8ObEUYVCPtB79OShZwpNWF+pVfIlejI
         cHdSpiuZeVusaYpHzn6qiCBIaZoS/qnQtRswrRL2fwPYaZ0ISmM+1bmJweAcdrUhQHbw
         cAkA==
X-Forwarded-Encrypted: i=1; AL+hErGJ7mGA6D8xb/jhAtGXemcshcCAyquvwIra9V58SoGq5N7/AAx6dkqC4Hk63nwJmCp0xFKMiuRL6DPXdB8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHTgjwCccveGT26UakFJ2ohfJ6qH5UGxQZW2XbRU1ns/34vhLfC
	Ypzu98KqQ/DYVBHmxT2HUC42QurVgreKJTiyhn2uv4HYQqx6AYsjUnxVgxws2g==
X-Gm-Gg: AZFdTZf+LX1zRlszLZ74wGHpCJboKrzW7+rfNCX/EeLh+WiuodITGBOD81+0kyVrZg3
	ZcCUx6qcgBnHTFHU+EwoRj0LaAE7fz5u9/2k3KA9+wp1P1AMLCCNTEslq4FEZKGdd7eq8hGhZtD
	orOhK4PkbWd5yiA4Uf+WgRVKQ8CQLM2JZ8BdlhfD3/xraEVS9ESngpYdiwZSP67St1/tlEOJUvN
	Mqgun3LGFeIHZLLINYZg/QkbMCkv73QAL4eXMkJIjoT7EJnPS1O85Vh2f34oV7sGQhWYMC8GCj6
	23EWAz6jSi294S0qsGHKb6k1c20PcLTtDKtFMZECkSUdWEax5lquQx0dyPuVkkfCexUdvC0gwDy
	sp0FjLrJGAEZhwtesaiKznwScAeP6wviiLRwTtDPj+biBml2oaecxlKIb70fx9eqMcra3s7oPqM
	u159gNVyMGnAi+4pN3/qoDCBJaAP4ujjembgdWNNzbBtwS4vqVFK8SrpvQ8YpCYgmEU1SLPj6OJ
	1vE855vcbLVH2ix4nDaHog1V2xCYwZNRPwpXiDvdBdM9M0FpFGtT/Ot1Ob2kUVg/00nADDhitZj
	PxcqlOTuEwuPgfcBDnH14h8/W8KBBA==
X-Received: by 2002:a05:7300:d0c:b0:381:1eb7:938e with SMTP id 5a478bee46e88-38b181e7711mr46328976eec.4.1798750549129;
        Thu, 31 Dec 2026 12:55:49 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm86673377eec.11.2026.12.31.12.55.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:55:47 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Jijie Shao <shaojijie@huawei.com>,
	Simon Horman <horms@kernel.org>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	David Yang <mmyangfl@gmail.com>,
	Herbert Valerio Riedel <hvr@gnu.org>,
	Danny Kukawka <danny.kukawka@bisect.de>,
	Mugunthan V N <mugunthanvnm@ti.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	linux-mips@vger.kernel.org (open list:MIPS),
	linux-kernel@vger.kernel.org (open list),
	Manuel Lauss <manuel.lauss@gmail.com>
Subject: [PATCH net v9 09/15] MIPS: configs: mtx1: build in the Au1000 MAC and SMSC PHY drivers
Date: Thu, 31 Dec 2026 12:55:13 -0800
Message-ID: <20261231205519.1376908-10-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261231205519.1376908-1-f.fainelli@gmail.com>
References: <20261231205519.1376908-1-f.fainelli@gmail.com>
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

MTX-1 has an Au1500 MAC connected to a LAN83C183. The defconfig
omits the MAC and builds the SMSC PHY driver as a module. If the
built-in MAC probes before modules are available, phylib can attach
the generic PHY driver. Loading smsc.ko later does not replace it.

Build both drivers into the kernel so the LAN83C183 driver added by
the following patch can handle power-down recovery on reopen. Enabling
the MAC also selects built-in PHYLIB. Without that, Kconfig limits
SMSC_PHY to a module in this configuration.

Sashiko AI review pointed out the defconfig mismatch. Generating
mtx1_defconfig confirmed that setting SMSC_PHY=y alone still produced
SMSC_PHY=m. OpenAI Codex assisted with the change and testing.

Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
---
 arch/mips/configs/mtx1_defconfig | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/mips/configs/mtx1_defconfig b/arch/mips/configs/mtx1_defconfig
index 095176c3dbee..e3db9a0dea77 100644
--- a/arch/mips/configs/mtx1_defconfig
+++ b/arch/mips/configs/mtx1_defconfig
@@ -223,6 +223,7 @@ CONFIG_TYPHOON=m
 CONFIG_ADAPTEC_STARFIRE=m
 CONFIG_AMD8111_ETH=m
 CONFIG_PCNET32=m
+CONFIG_MIPS_AU1X00_ENET=y
 CONFIG_B44=m
 CONFIG_BNX2=m
 CONFIG_TIGON3=m
@@ -270,7 +271,7 @@ CONFIG_DAVICOM_PHY=m
 CONFIG_LXT_PHY=m
 CONFIG_MARVELL_PHY=m
 CONFIG_QSEMI_PHY=m
-CONFIG_SMSC_PHY=m
+CONFIG_SMSC_PHY=y
 CONFIG_VITESSE_PHY=m
 CONFIG_PPP=m
 CONFIG_PPP_BSDCOMP=m
-- 
2.53.0

