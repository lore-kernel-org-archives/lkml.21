Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797184590;
	b=uw0YUlnaBVjSIP8LiSGQdzGL72Qjo9etk4IeC+UwcTb3MC4HdNIcWoxUO9/HGwQzirDw
	 zC8NVbW8b/jPL1TVSee2RpJnFwaV+c+QsgfgvOH5NOn0LLHxU9woD7iw+jMBln96ePcT3
	 116wSxSYuJ3yh7zzU/scsE+CutyM5dRhIPVah7N50dKEciMkSxL7juwD0ZIVayzo5ObdS
	 vW+oNew8xvImOYS5qMCGUWsK10XnaNuc/GgXLxOmaOBz2cA9+ejnDeaoF1SzOFoWqp96Q
	 Fon+d7ev/OxqtOGvNWdEwT55svohg8L0+2hjO8V24yQUIHAZiQYhIXlzzJhjbNvh1sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797184590;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yFck8QbUEVM0p/euOAKIfFoA4y2ELa15tDZ2WjXrYzQ=;
	b=5JZ50bo6B8AXdMovqSjXIDouJ5MCMTKj7LLjeXhcltgx1WRgreRScaJUbJHSv5Tw2hNk
	 I2Rf8b+WSOQRn5iDPTYCuBCgz6jYhriTDC1vJHgylLVZ7aoonTtSIoVDJMfJAlGFPePXB
	 8JQTEc26rzi29raARPDCYszazivKfvNWwy28AVLcNB8WppSGDrPPQq5IqF1VhGLcdKwph
	 3Uov8spvlkDdzIZobyTeaEt91IFJZe38msfVKphb6IBi/zf65L7t2rYqPrseWH5UNCBhj
	 RdH4Sw2mydc1NZAevFhn8r1GOBB2Gy+1QdoweVa5A4e7wVRntadFLAoKfohxC3IM3kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wichering.eu;
	spf=pass smtp.mailfrom=wichering.eu;
	dkim=pass header.d=wichering.eu header.i=@wichering.eu header.a=rsa-sha256 header.s=fm3 header.b=cGXvzblE;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=DVIRtz8Q;
	arc=none smtp.remote-ip=202.12.124.151
Received: from fout-b8-smtp.messagingengine.com (fout-b8-smtp.messagingengine.com [202.12.124.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43CC9606A336
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 17:56:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43CC9606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wichering.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wichering.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wichering.eu header.i=@wichering.eu header.a=rsa-sha256 header.s=fm3 header.b=cGXvzblE;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=DVIRtz8Q
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.stl.internal (Postfix) with ESMTP id 2E14C1D00233
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 12:56:29 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Sun, 13 Dec 2026 12:56:29 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=wichering.eu; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm3; t=1797184587; x=1797270987; bh=yFck8QbUEVM0p/euOAKIf
	FoA4y2ELa15tDZ2WjXrYzQ=; b=cGXvzblE0FOa+zAZ5eHXEDXnn/Brz+EiJsx6q
	bC6UjpDd+j+8gWWUkL4fS7JIoeyigIkWa646rCPqmVX+gTPoFngZmf8B+ywG1xI6
	anvOtO8E7lX9qqIxnnrtLmgtYX2bfCR6/kHU6J2FM+mGYlQb0cYhgIi6XqkmMGRm
	Qbmgww7IEl8PUNSY9mmH1myMHEuJA8UxaC5TGk0hONZwsAavRoUt9FNGqZ2T2dX5
	GvCv4h3mFFyMi2bMhwng4iTC2ySVS5rPSIZ0iO5OACqXOLJyDw6NKyLayMshjDxp
	x1GJgEDzfcVgL19tue8qj5AsPJumFFiLKNR+5oM4MMj8gpKVA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797184587; x=1797270987; bh=yFck8QbUEVM0p/euOAKIfFoA4y2ELa15tDZ
	2WjXrYzQ=; b=DVIRtz8QEmwLcGA1nfFJmJAAL5UNR+K2/Z4x93ozPbqZ/sOr9/U
	UeyBpnGsr1G4qcDaSi0m3hi6aJM2g4Va0Wqcd/M5xJrVKSnY8oId7CzPtzbFsQaZ
	M5p921yH/TW+jwkONsplsRIx5puQE9X60LspbQbuHzELI7D/tFW+k91crgL/jdAT
	543K0T7RW2eTLhPD+wcdLQmhd0vLx3I29/N/yNOPAuxuGZ8QwF4bHNYHkfMv+SEW
	xpDEGhvP98xva5SAHtbwAoMSEQfMvZy+id53/HTSbghaDcYkiRs0mL/2ygrBZGO2
	efWehlNdFsd353aoFInhLGqg3080cwmf7Yw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=wichering.eu a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797184587; d=wichering.eu;
	mf=PGNvcm5lbGl1c0B3aWNoZXJpbmcuZXU+;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:reih8jpKt50jIc1gYID0yhs7ibR9535agZHavBM7aoPcQpe
	QLJRPFlIVXUTZT1kiYXgvvL0yKoklLy6XUalbtkXlhLxEh9K0WlL98ppqXnVayqz
	cRkI2kE5bUK0diBY5oEfxzBbO/LZpDyT5Hh3piuenwhj9B47WqqwLPHZRyV3jn+3
	TslYga1rOfEVlhWTJoQxper0dzHxHmIMx7tR5qHOBnlifS+3DOR1MZdv9n6a0jh/
	SSE5wbf4YBYsp3LXNjB9Ckb2Haecls6h4QwLp+EG/NIrttY93rhVxUX9+PO83HXz
	/B52PHX3qiE3PqM6XR1b6J8GnCJLThSyaZAIhiw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:TmGdDNU0IB9orvoH8Fjo+I9260/PLpYGfJnjSgNWT8Y=:T1P0AtvAcQ9eJr+c8SKbDLtSEv9qUrfrzptw28BFGbY=;
X-ME-Sender: <xms:Stwea-3crU5Ke15P-v-FY3DCoIr9Qx47vzmd6V1f0-C7YU_rlG_wsw>
    <xme:Stwea7cTNWyorBMtZBsPgz4mHsZWuINsGFaDbtIJGiom22uGyn5Am_XJJ7xPYT1Tp
    HH284fHH9ne5ost7TRw2gMX-Vj4NMApRC8zLIaxl6iC9_EfBU0N4XY>
X-ME-Received: <xmr:Stwea9Buyk0UtBMALF5vw5O3wLK0O9d3W0ydMhmuFrCkrpdWpL8USpzSHU3jnAbCfI7lvAkxT594xCdMuQwQAriW>
X-ME-Proxy-Cause: dmFkZTEWIyXmrP7Fuu57IYhJYRhZmJi5+DeX0xQQ3aeUNfwsxNlVdvSHOh5jPcFdLfC++E
    R0Zfly2c0nYt0iYYvPBiVivBMDnxNruLsS4lBimaWPBiTDzBqboigbLdheTHILCueXBvVB
    2SWFJ2WiVkSVXnrUyakHWNp+HsyQMrG/mLUhKu3f5ZlGrz91P75/ZSMGYb8nvbbs3Se7Tx
    PaBg+Eu99O54eemFmPUsP4Q854eFTCjVR/1Ue6BPKPyA0WN3CK8lkRXW6VgnMS/A3knbvz
    AqXTopymS0Ew3DO9K8KnKtiRFRWfCNUE/0ecXCYen6Tb+1fVvHEDvkobtkE6XJcbQr7iWW
    weO68YQ59mjClI6cq7juVzoqiQSg7lA/uGznmKDc4wx1V096gPtmCesJ8jYEbSL3r58loi
    blIkA9YdJY6HZgLUbRgc+Q/JAO4BZ1s8T232fN2bhdoCCXCvtutMAIKAFXdyomD5uUCMDG
    mSRDumDmZwnxbW22pkgxSi2X3nlmYvstvZuXf220D0WhzDKrhj8VzMm/6xDHAIzh9I7SNp
    xWnUHJgssoeUMKklk5H2NB42Zgqu3Wnc4huGfVAxGjejHfynrMxCe92kmpPESBiVBUSPw2
    Ej42MBnlO6HWHpPrYHWM/8/q0FwGCgrXAdDVNbGxBhZN1pG+fVCqhUKKVZXg
X-ME-Proxy: <xmx:Stwea68y56GomqGup_imlJWdF63wRvCT-cJti5no9QjDRMAhcNGZHg>
    <xmx:Stwea5rTeLaTIE1JScZLJMtIQBvIcSD5_buufAAcSO6lVPEeCGe9uw>
    <xmx:Stwea8HnMBFgdZ7V6RDFOeijLwtZY18fCWEg2Sa3K-8LKSigKqOYhQ>
    <xmx:Stwea1-D2aaHuzgLJaLaLA5UTeVWDr8K7vk78TB11L_w2FZFPHNBLg>
    <xmx:S9wea_ReyyEUNIehRAgDApEAjStHd7IdjPwn1lrr8xbNuzdupiqWp4WA>
Feedback-ID: ib5f648d1:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 13 Dec 2026 12:56:23 -0500 (EST)
From: Cornelius Wichering <cornelius@wichering.eu>
To: netdev@vger.kernel.org
Cc: me@ziyao.cc,
	g.nespolino@gmail.com,
	maxime.chevallier@bootlin.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] net: stmmac: dwmac-motorcomm: reset the controller on resume
Date: Sun, 13 Dec 2026 18:56:22 +0100
Message-ID: <20261213175622.307949-1-cornelius@wichering.eu>
X-Mailer: git-send-email 2.53.0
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

On a TUXEDO InfinityBook Pro AMD Gen10 with a YT6801, the controller
sometimes comes back from s2idle with a link (1Gbps/Full) but receives
nothing, so DHCP fails. About 95 to 115 seconds after such a resume, one
CPU gets stuck in stmmac_mac_interrupt() (NMI backtraces in
dwmac4_irq_status(), dwmac4_irq_mtl_status() and timestamp_interrupt()),
followed by RCU stalls and soft lockups until the machine is hard reset.

The dead RX path was reported before, and only a system reset of the
controller was found to recover it (see the report linked below).
motorcomm_probe() performs that reset, but motorcomm_resume() does not:
it only deasserts the PHY reset and calls motorcomm_init(). Unloading
the driver before suspend and loading it again after resume avoids the
problem, because that goes through probe.

Reset the controller in motorcomm_resume() as well. The stmmac core
reprograms the MAC and DMA afterwards. Move the delay needed by the
eFuse controller into motorcomm_reset() so both callers get it.

The failure reproduces with a loop of

  rtcwake -m no -s 60 && systemctl suspend

that checks whether the interface gets a DHCP lease after each resume.
On v7.3.6 this failed in 2 of 15 cycles without this change, and in
0 of 30 cycles with it.

Why the dead RX path ends in an interrupt storm on the MAC vector is
not understood. It has not been seen with this change.

Fixes: 02ff155ea281 ("net: stmmac: Add glue driver for Motorcomm YT6801 ethernet controller")
Reported-by: Giuseppe Nespolino <g.nespolino@gmail.com>
Closes: https://lore.kernel.org/netdev/CAKx9m6PywVwkirvkAtz144c-yg71c2+OcNYOTM4Bjtd8dF2PaA@mail.gmail.com/
Assisted-by: Claude:claude-fable-5-2
Signed-off-by: Cornelius Wichering <cornelius@wichering.eu>
---
 .../ethernet/stmicro/stmmac/dwmac-motorcomm.c | 23 +++++++++++--------
 1 file changed, 13 insertions(+), 10 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-motorcomm.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-motorcomm.c
index 42f0b11a7..6621c0ccb 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-motorcomm.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-motorcomm.c
@@ -167,6 +167,13 @@ static void motorcomm_reset(struct dwmac_motorcomm_priv *priv)
 	reg |= SYS_RESET_RESET;
 	writel(reg, priv->base + SYS_RESET);
 
+	/*
+	 * After system reset, the eFuse controller needs time to load
+	 * its internal data. Without this delay, eFuse reads return
+	 * all zeros, causing MAC address detection to fail.
+	 */
+	usleep_range(2000, 5000);
+
 	motorcomm_deassert_mdio_phy_reset(priv);
 }
 
@@ -195,10 +202,13 @@ static int motorcomm_resume(struct device *dev, void *bsp_priv)
 		return ret;
 
 	/*
-	 * When recovering from D3hot, EPHY_MDIO_PHY_RESET is automatically
-	 * asserted, and must be deasserted for normal operation.
+	 * The controller may come back from suspend with its OOB WOL logic
+	 * still armed, which blocks DMA interrupts: the link comes up but
+	 * nothing is received. Writing OOB_WOL_CTRL_DIS does not reliably
+	 * disarm it, only a system reset does. The reset also deasserts
+	 * EPHY_MDIO_PHY_RESET, which is asserted when recovering from D3hot.
 	 */
-	motorcomm_deassert_mdio_phy_reset(priv);
+	motorcomm_reset(priv);
 	motorcomm_init(priv);
 
 	return 0;
@@ -329,13 +339,6 @@ static int motorcomm_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 
 	motorcomm_reset(priv);
 
-	/*
-	 * After system reset, the eFuse controller needs time to load
-	 * its internal data. Without this delay, eFuse reads return
-	 * all zeros, causing MAC address detection to fail.
-	 */
-	usleep_range(2000, 5000);
-
 	ret = motorcomm_efuse_read_mac(&pdev->dev, priv, res.mac);
 	if (ret == -ENOENT) {
 		dev_warn(&pdev->dev, "eFuse contains no valid MAC address\n");
-- 
2.53.0

