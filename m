Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664228;
	b=rB+z9u4PGVCJU/KAtt6lAVm8bhZaR4IozwahgZtJjACI9aV/eR3dgJTREjSQj5F7IhPO
	 fjTUL53MU/DptsLbOsumzz8XogZ79ql0OJOrcRS96FaW9pMvB/ozibIynT2CHbxoV8fvk
	 N+6PK160vWSHt/vVyoJgABQyPFvx3ed2QRwZW4TQzgiHRkHTzaK+iy0yh7+3Mmy0CCeia
	 L4T6MnHmirDOC5llAkfqa9q33/McJeKnTnSOm9PKoMjWBpWGlYB+LR9U/Aw0J7YM4O4Ro
	 xYtHPMbljQJiKXhxTHO4u0mabbq5TyXMbaR8jDpCn/zsMCD/upcAA/v9A5slGd5nFgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664228;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uSB4MWCbD7aV8wO2mbtlSM4Dsfo4ab/nzwcF/xsJSww=;
	b=tmWEciJEgy5B9eZymWLaQlHV+4CeiLnzu1QMVQgYBJ0tJzjWERf5Pz+uJoZ7CKjEJUvi
	 EfBd61mcWUikinJcSNr9JO5LVj5vDIB7nGb5rk1AJFeAWD7eV3HrpLuF4ccQDPnC1G011
	 6HFnOiGdhSYrsSnWFcg3D+1kbi12bunKkaam2lBlj5w5FHg19nYm85sDJJ2kB4n1dVIbt
	 kIDKcWGUfy4b4m+vieC214wx6JgzmaANXJaZmxNAeW3xnF9Rfd0ib8vCWAQ77y54PgFkt
	 yZ8Wn6FytvLH/pHuSBHi9c2uU+N3NJh0nP+HsSqoL36K0Pa2k5+IJgHJ3VOUXLQ0jwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m55ZPbvN;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2473606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 17:23:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2473606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m55ZPbvN
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4aa5833c263so2687064f8f.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 09:23:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796664226; x=1797269026; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uSB4MWCbD7aV8wO2mbtlSM4Dsfo4ab/nzwcF/xsJSww=;
        b=m55ZPbvNh4dcezKQbkHt1kNaf0NLNjk+c4rsOZh/7255BlwGxIQQ2S2/SbT8aPcYpL
         6ZQs+I+vKfgsU7GvgWxEU0QyNnbvpRFIzm5uvshYUz8WpgnSdj2LuomVQ0dJ8nnhowC4
         U1vEQJm7Jsh7vA4Ujekk5KWsMBAj+r7Qk8Hq48I3LYkyDfF4HnoYSmS8wosYiDKD10od
         TIEkVPOO5mt6l/Wimv+WfdBoaKMjZP0rHJ6BcCAXA8zeA+33ziz2yAzDsgQt1LHHtwSR
         FRhFkR89um8UiCfoK/3u/TPYmETwK4J0ybRlXpuW9uY77z+UCe7tWiR6PiIbFrvqJTAY
         Zbfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796664226; x=1797269026;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uSB4MWCbD7aV8wO2mbtlSM4Dsfo4ab/nzwcF/xsJSww=;
        b=R0qYnPzAkJfHzSThU4NLdEnPi9MZfODX/rxM6iOoOxHei9SpCGfHvwBmlhmqMaL6aO
         cQJLJoD20O5UZNTr9ymlapHmZXZIiFhJoGOBMGDLwt9NUaSjzbD0wc+mki4edynHM4aY
         vZpXw5oCYqDWYZQuqGOb3GsEd0pljL0L0lnEbG542qdTavQMsMKmR7sHVpl1lewkFs4x
         yskeYHa1yt2jz0xWDDAlLMIFlP4wBY7NjvehieFhBglDUsH8tcI9t2N4G76KpOx7Uej0
         XVVvb3N9EBNBmeualdBqzOeEDYaCxpjRCXb+UjMOoKkcUVe028lGl8LylCoCf/nNwcDA
         AANQ==
X-Forwarded-Encrypted: i=1; AL+hErGb1F4xmu1T4MCknzJ251smIK7lQ07U03yaMWB6T/LZAA0iKrmsZtFXritkWWDM849Llly8fbC6p4QR0OA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLsNcGT7MZaomv+1fs5vN0g/lqk/arImjDMA+0RBW1Y/1pcOLe
	dv8QCNENsBi9e9XG5UQ6igJG/GDLV6K58Ao0rqMwH/c17Yz32qhLYQ5f
X-Gm-Gg: AZFdTZcoSJNRxNn4c8nNI4D4Uzm1bDF02ut5p639K8T2GKERAytxx0tcesNl01vAA5g
	luRdqAgq3Tt0z5bUxz0VnnmNTaJ5YN21EWxO4Z3gGScLwj1aDE8c5GfjovtqE5RW4ZKJ0XbsApj
	lU0NSSKKzFODFqWFoUj16+3pWxngs+ho6+APjAmZIi1nvN9S9n+duhDgKBnj8slxbzt0LotxR+L
	2+H3xL6R7SdCB646ttvTdd9oLofl4jtkOuFHMuiVx8h6u+iHv4hNrF0RiAuHCVMZn96wCJyCI76
	53Sgze2AXZ0Wp28yKSXYdFw8Ln0YOl5aOEzngWAnp77G9FSYH0ic2mPM9G4rwKSJ7ajBR9HfmNe
	3EVyVaJ5K8StvUdnBGTsLlheJkr28zdDDGDlRViJqofdAR4Rs7zCGmJ7gVrJ2b03eE5Te94tRfR
	keFFPJt5mG2EqPNPGG9JqLhiy+clWO6jFhLKjJfNKUzSmCSx/brC76IkC01NfK4Ki5OJwTbMc/I
	OpOOaGdh2DpWTlidChBAlXDACptKTi+lpEA+dzXub/hIkeHlrMIH9354T/Yl+gEeSkt+OQb7xq+
	K837dFskH1gdODNSNn+6DdrijAUTnMnO278=
X-Received: by 2002:a05:6000:2484:b0:4dc:87ee:2aa8 with SMTP id ffacd0b85a97d-4dc87ee2b03mr3684562f8f.21.1796664226220;
        Mon, 07 Dec 2026 09:23:46 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e1a59a3sm25844985f8f.7.2026.12.07.09.23.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:23:45 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	Yao Yuan <yao.yuan@freescale.com>,
	Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH v3 0/4] i2c: imx: fixes for a DMA write that is not acknowledged
Date: Mon,  7 Dec 2026 18:23:40 +0100
Message-ID: <20261207172344.3616028-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

A DMA write to an address that does not answer leaves the interrupt
status behind, so that the next DMA read returns 0xff for every byte
without an error (patch 1). It also leaves its DMA buffer mapped, as
every terminated DMA transfer does (patches 2 and 3), and it blocks for
DMA_TIMEOUT before it fails with -ETIMEDOUT instead of -ENXIO (patch 4).

Tested as v2 on a Colibri VF50 (i2c0 with DMA, M41T0 RTC at 0x68), each
round a 20 byte write to an unused address and a 16 byte read of the
RTC. Without the series 124 of 200 writes timed out after up to 1.08 s
and 163 reads failed; with it every write of 500 failed with -ENXIO
within 10 ms and every read was right. v3 does not change the code.

Changes in v3:
- 2/3 split into a helper (2/4) and the unmap (3/4) (Frank)
- Reviewed-by from Frank on 1/4 and 4/4, rebased on v7.4-rc6

Changes in v2:
- 2/3: new, unmap the DMA buffer of a terminated transfer (Sashiko)
- 3/3: check the acknowledge of the last byte the DMA writes (Sashiko)

v2: https://lore.kernel.org/linux-i2c/20261119134225.265242-1-mehmet.fide@gmail.com/
v1: https://lore.kernel.org/linux-i2c/20261113073250.1037215-1-mehmet.fide@gmail.com/

Mehmet Fide (4):
  i2c: imx: do not carry the interrupt status over to the next transfer
  i2c: imx: wait for a DMA transfer in one helper
  i2c: imx: unmap the DMA buffer when a transfer is terminated
  i2c: imx: return -ENXIO at once when a DMA write is not acknowledged

 drivers/i2c/busses/i2c-imx.c | 52 +++++++++++++++++++++++-------------
 1 file changed, 34 insertions(+), 18 deletions(-)


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.56.0

