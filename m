Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796588094;
	b=467bMaleZ4pKMGEB+0pr/wdNaJMy4O8DqXGl45l/l6krfBj5KDr7cvJjZXU4OzIAz2y+
	 vRWGkVbAj+yeRooOH/1enIlMrjpdLJ+I7B7R+OjYPXXCxpne1Oylt5V61pGEslTyX16aq
	 1nh/2DICQzcnZOhrbRbcGgmbuBrWx3xo4ghrlmZbF2cwQkotB5Sh7Aalfaouc/ABVqbwh
	 RspAN/89YNeOa3JWc0lbLEL64wbWrsGA+4gGbV9LS3f8HNXo4xqFHRRV/ey528hhaMcC7
	 Hf9ri/+s+60EO3lpUdKp+USM0sP3jwqtdK1idBjMhoBhAHsRx9K0dPnmVXc0WcHVJ3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796588094;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=CEvarbWG9Y+DMvhxVA1yKfMa8eiBpcy1SSNbe6/w/18=;
	b=ZnuisgbiQ4E798B3dIrM5mQslbjdPPsIxARjdzuTNLyk3fJe3ne7ga9oi4ueWB3uRSVD
	 H8jwBt3PQV7zvIlE3hSQnT7LiKkI2EQseJRvsf+4SpzesjtuUBrELjt9KDtIMSjgk34L9
	 FRcAOXRE4iH+vHg8iAZPQucBNHA968ou3A/rMPhtx+YFMZ2tH2YSnbjF/Tn0VNdV/bh3l
	 oRf3yMsAJV1j5ycOC7/x23E0e31hNfx/3LhADP7EcT83Ih90nkXeF+SD5Y1UYjoVmahpH
	 wZAIvwfQALQS/d+rc/GL1aBloPqLOEDwvZF8ZUd7syDtt7bu7yBl0LXa++brvKHnfCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rA6dPP1i;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1B7D606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 20:14:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1B7D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rA6dPP1i
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-385c497bf94so778402eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 12:14:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796588093; x=1797192893; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CEvarbWG9Y+DMvhxVA1yKfMa8eiBpcy1SSNbe6/w/18=;
        b=rA6dPP1iYBxU4hXV3vn7GgH9ECRlWsxO3QsD5G1ieDd6st391RDjZknxd0IPg72GkO
         XbeG7gmHl4GACH8KO1ME3FY7hHReJ90M9lEiGw4g93KO02/8Vcp8o4jwotYKnE/AEn8u
         gG5B4rJt+168DFVtpPoLpCXC8SHtX9ECSXhUE4O0D6C4V/GWYIgJcmsJFL+nVfMA4ttK
         tqR4N2r5fJ1Iitn3utvar62UxgryMs7xgUmrRvT/JIGh9Mh9YVCzjomYY+zbnEVPzoOm
         iThBcU6K0/BQFF5VzAzPHN6FXv4IcUkNf8cQ3E6kWFmqO0SwqyB2LuOHzpneQ69Bjufh
         bYqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796588093; x=1797192893;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CEvarbWG9Y+DMvhxVA1yKfMa8eiBpcy1SSNbe6/w/18=;
        b=D10wXR83T8T1KDoY8FOFralrvciXGHHDLob7uHj50zjfBAKQwdVHQjgq9UEGWtsSOZ
         /kVd0yHpWuW4azex34EfCOdTPDHpyCeRTNRBrB/nfmHBk1Nd761Wr7Eb/zbTdsNLVbA3
         QyNE2CLo16VeRK94I6mKUoyTGrZitXX2fv8hk9z9zui+mftl3ZQt45px/VBrNxky7I5A
         XKSGS/hVJ8XCG6SXFpm4v2k4wiKmGlZ5J0zm3s/dXNpAvC+owbiV+TgXeKF5BLjuN7cc
         YBWxXuqoe3ggRdPKsjDZmzk1tBT+TsPifq01CO5qjaiouCHWGh/6y+7c51V6q87Imiuv
         6uuA==
X-Forwarded-Encrypted: i=1; AL+hErGF/F+GiXB3jXz+o7RC8urPzGqK4TfICPicRk7MEHVOtjxJFFjY12gZ21GGzrsxgkPSm0EPhK6TGFid7VI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFL9RSL7BbKzLg/b7hZcoz944co80VjsxRiuQtxgY/ufqoN13N
	PuwXN40R25NioM9KrCUSAnR9l6KGJsSeOfFPt6qjp2p/EpiskBMQ3io4
X-Gm-Gg: AZFdTZexiFHmXLv0CQB+MAnigtbBVRTIq6WJAx8V7biwIbkpY45YUSCo90yP7Qqg189
	7HW6HgQ/1ORTMZmuCdIE1b/3SGE9wkQlm5m9qCQ9p7URJiypKzKAQv145XqMiyxA/vSYBOSCKJM
	NoEnJ/9ERmZDLTTD0H7aXYh8pWF5lvJIcN/6YphYUzhvEY3pUhL2C+LtsP474PqK/xoJdNRvl/8
	Zn5MiyJ8VAYiiNoyyWmtczxoHw6Ahh8Af+UFgNgCoNXdNulW2rK4PvZij2qm0MXXqs1OeTY4s/0
	cHb7te1ptiM7DNEGJ6uEjDg2um9MWYyhmQl1t2yRwAEPMhZciBbjvD9SHZM2OBek0Z5E3dT2MG1
	878dEDIDbOvURFt2/Ctab8dTR8Fk6MJcBTCUGrj/U+6JkSoUNr5xcgXedySLLdLQTIx3V1vVRTa
	j+RZnD0CyxFB91hhn6q9rYoEE4RxgJErxQ4kFNvWUV/PCZ2hmgXneQmprWSyJaQ73VOR+F//Dri
	Ur4wwqUnUeRgqRmFzi4yMvgw8BheHYAW5o1y/KQOZXSsgY1HroaQ/PznfR1GCJxHKcannqXSyQH
	qh10TJIk4KqZrhu6gJw8vN1a9JP841eZN2ETq9IuMEwLtsiR+1Pz+Eii1TCJ/j6V1ZVD0hj82uf
	vRVHmehlCmolratmfp2GNF3c=
X-Received: by 2002:a05:693c:2e85:b0:381:a037:b060 with SMTP id 5a478bee46e88-38752169154mr8554498eec.9.1796588093025;
        Sun, 06 Dec 2026 12:14:53 -0800 (PST)
Received: from localhost.localdomain ([177.37.182.162])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752204591sm39666964eec.21.2026.12.06.12.14.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 12:14:52 -0800 (PST)
From: =?UTF-8?q?Paulo=20Jos=C3=A9=20Rolim=20Braga=20Filho?= <paulojjj@gmail.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	netdev@vger.kernel.org
Cc: Russell King <linux@armlinux.org.uk>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-sunxi@lists.linux.dev
Subject: [PATCH net] net: stmmac: service DMA channel status from the MAC IRQ in multi-MSI mode
Date: Sun,  6 Dec 2026 17:14:47 -0300
Message-ID: <20261206201447.29596-1-paulojjj@gmail.com>
X-Mailer: git-send-email 2.54.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In multi-MSI mode (DMA_BUS_MODE INTM mode 1) the normal RX/TX completion
events are signalled on the per-channel interrupts, but abnormal DMA
channel events can be signalled on the common MAC interrupt. This was
measured here for RBU; the other abnormal events (RPS, FBE, ...) are
expected to use the same line. stmmac_mac_interrupt() only handles the
common MAC events: it neither reads nor clears the DMA channel status, and
it always returns IRQ_HANDLED. Once such an event is raised, the
level-triggered MAC interrupt therefore stays asserted and the CPU taking
it is stuck in an endless interrupt storm.

Commit 1b9707e6f1a9 ("net: stmmac: enable RPS and RBU interrupts") made
this easy to hit, as RBU is raised whenever the RX ring runs dry. On the
Allwinner A733 (GMAC210, Radxa Cubie A7A) a bidirectional iperf3 test hangs
the board within about a minute: right before the hang the eth0:mac count
jumps from 0 to over 118000 in about 1.4 s while the channel 0 status
reads 0x44c5 (AIS and RBU set).

Service the DMA channel status from the MAC interrupt handler too, as the
shared interrupt handler does. With this change the same test runs for
600 s at 912/673 Mbit/s; eth0:mac fires 718 times, matching the
rx_buf_unav_irq counter, about one per second.

Fixes: 1b9707e6f1a9 ("net: stmmac: enable RPS and RBU interrupts")
Signed-off-by: Paulo José Rolim Braga Filho <paulojjj@gmail.com>
Assisted-by: Claude:claude-opus-5-5 [Claude Code]
---
Tested only on the Allwinner A733 (dwmac-sun55i, GMAC210). The change
also affects the other users of STMMAC_FLAG_MULTI_MSI_EN (dwmac-intel,
dwmac-s32, dwmac-loongson, dwmac-motorcomm); testing on that hardware
would be welcome.

 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 9ded31150..cda02730f 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -6466,6 +6466,13 @@ static irqreturn_t stmmac_mac_interrupt(int irq, void *dev_id)
 	/* To handle Common interrupts */
 	stmmac_common_interrupt(priv);
 
+	/* With per-channel interrupts, abnormal DMA channel events such as
+	 * RBU can still be signalled on this line: service the DMA channel
+	 * status like the shared interrupt handler does, otherwise the level
+	 * interrupt is never cleared.
+	 */
+	stmmac_dma_interrupt(priv);
+
 	return IRQ_HANDLED;
 }
 
-- 
2.54.1

