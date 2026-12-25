Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798215983;
	b=Ak3H8feTHvg1qHY7/jOkhVZjdszUcCFq8J1rNJDw6uLXAXt/b+jRkbPsmXI2EEK4X0AS
	 w/tyZ18TgU0AXJUnsO5idtimmqLM/8lSL4Hj+Jx07pwL0Fi3vdlK5UyEsxTr0ihLMdv7O
	 8WB/W2o+GePIQb07kD2KFBO+3CkvA5tzc7HG4Vskbnc12yJbLsQDPjAT/N6FeWD/A+Hl7
	 nzaRZXfHPJV65pK680I57QdCZvZigHs0tGn5UPCQWZYq3VyfU2UTDKnMCnRUjOUUcVsEp
	 Z/YjAVdEzb8Wp/HEe5jrZjdnk9FrAxczj4qhufIejMX/K4o5gVkOjp3ntzEoaLXHT9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798215983;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dwYMkhhuW75T9BsITUWJAkyKvR2mwS2k3C7K80EAJaQ=;
	b=kArlHKBmq1NzIcKZXK0r7xMdWK2CVBC8T9iHdvtxdjHBkfWRJUV2rYmt71Fw04CtHVL5
	 8zO3sH+g21hAH/XaYXDEefDwBBVMlc3H1Z3Tvc2Pgi2s/znyp9cu1LKwhcWa7JCgAYc5v
	 6ULfrj9+wcmtcYwmcyEgPBG09WiTQIpSdjoseD/8ys2RDre7kSO00HTnvaFJ8YhUT39Uf
	 GyC2i4y34cAW0HenANS11sDOuz9OAtWrA/0DgYlra3yjyrZyLqVJHORaOqQItoecJWphv
	 JRAxxy713DuSmArzCi+zojnrLXfoz40DuCFikkTcoxJu5hmjaP+ZXODEBrE+WHxHp2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cWjdgc14;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF128606A31F
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 16:26:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF128606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cWjdgc14
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38d387cb0a3so109444eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 08:26:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798215982; x=1798820782; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dwYMkhhuW75T9BsITUWJAkyKvR2mwS2k3C7K80EAJaQ=;
        b=cWjdgc14xC1hsV2nQ/5TZ5poRuHzslSa4iBnQj2pHmi4otYW40KxLVNFH4os4Uv5w5
         oHqnlTMbxhozAzXsqpr7BLHy3sgO2ePPFnLo1BQY30bH1UzCLanGxgDgIa9yWyhlf9Vz
         /i8q9cx25qNT1ScXIhv766dHbish0gZzTfgcIoOnAbKD0qvySCq4bVVIFxpXqEaE60va
         h5X4qWfsKKpqQeqVbtAF6uqSEi2zeDdHi9H02ckIjKuXbI6PnURlTXsgWiYAdB50RZ3v
         f3wH6aY/7xk0CF9z7WU33DEf1aiSzE6DVAtk+wM6cmMARxbOg+6mJoZ6omdcmIyiki3I
         oYkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798215982; x=1798820782;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dwYMkhhuW75T9BsITUWJAkyKvR2mwS2k3C7K80EAJaQ=;
        b=yYubyDG0Nzxl9/ZHi7Pdb9Hj0DpD9fA60LCSrF/EW2cP5zupQ1oamNo8AxCXiZ4AxN
         eBh6ITc5QZd5W3IEauEGy7KOYF7dglA21S/uISvuwULkr73EJpXORNeNErJYeoDzex/m
         Fmw8yC1fHydbd4FjdC43tHBFkxzOJ1rAzKwDVPaURXxoToAZS64ELrC07j7ykDA+//QB
         9zBiEFTg/1HsdVNlSGpP7+HBJmNT5MHQu4bq8jcqKcC/CVJEymkQdJc7Nj7DavYhaU22
         L81vW2ZqUFE1ajRUXNE0KGh8PoRdEJnBSDepEXa5e0p45StDlTuyKthqlYvfTQaDecFq
         lQ3Q==
X-Forwarded-Encrypted: i=1; AL+hErGk5ukqH5tJ0OrfUsWFVm+NUJNz6xrMt9CaGDqti3DV5oujODtZQ/X9pZIXQFcElQ4T31DNXazRSY50yrM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFSuISXDWC2QbWApWxP7AIoygueSCEyy3okuZ/88PaLsMEtqUX+
	UsAssds750LQHY34iWoNhNk0KJmFEPnlO8erU8auA9/u9y+Ayk9KlRL+
X-Gm-Gg: AZFdTZdgh+UqMcZT9pJfBuiCd2fO3mW3hiwv/RVJ++JQ9iod+5Gzvd2QN+pRP/HNhZW
	KzUbHA3/zEJ6YaQhgwxS0o725dcxPBnDd37ltr2SsyCMtu+ToIwHeriS+/DpjRSG9E1DfcR/eo4
	MgpToKrAB+PwJ7L+9mBxsJvcQEyhRMERFIjNoVceSXsIMbz5B7x1hHfaD+nVNDbIFwJaDRaQK2O
	tIvYaU/DIQq3i752GpgS7xdutB87bWgsXBaZRbwR3FRoRIwNwTZqdFLGSMDNwGFGjh7M34Lauj2
	r1+OUyXun8buzJupIhVNBhYuFeqAfPjG7WRD+NfPp0DTVT8CRqZo1D9JdJe/8t0cCp0WC57eIF1
	+AdJ9kA3y3AIPhfBM9K5bcd7cXx2dCZ82oOZymHQ6qnhm6p/F/nf2qVNbZWr7M+RJHm1b4h8uHR
	TUQk9WpZGBUF6Jx1Xrbb7GuS6BvVvgKfHS2jQ1E9DnTsZV66YAAOq2cXUjl/92zCO4Byjgr99We
	F/vsgcdj8aowqjM//BxSz/9KnlEooqK+d3fNI5gFmkQu1yHrfpbgcISyDX5xMOZzEar96NOOZH7
	ZIYqNvFukntslrQ+hgAfP2gez5OzYFv6Uaur3zV65cPWwEPDm0F2hSfIC9sH29xRQehTGkqJzEc
	j4Uu30ylXUrdEUqLLKdsV6SVnjzhyLE33NCLSJy7McW0zV9UASA==
X-Received: by 2002:a05:7300:d51a:b0:385:5ea7:73f with SMTP id 5a478bee46e88-38b278dc714mr19752875eec.7.1798215981731;
        Fri, 25 Dec 2026 08:26:21 -0800 (PST)
Received: from nixos ([2804:3868:f3db:cf00:1146:1047:8735:34f])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm25519090eec.28.2026.12.25.08.26.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 08:26:21 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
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
Subject: [PATCH v2 RESEND] phy: sun4i-usb: don't touch PHY0 from the detect work after phy_exit()
Date: Fri, 25 Dec 2026 13:26:06 -0300
Message-ID: <20261225162606.2759897-1-vinicius.eduardo.pedrosa@gmail.com>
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

sun4i_usb_phy0_id_vbus_det_scan() drops the PHY0 mutex before it
forces the session end, sets the PMU passby bits and re-routes PHY0,
and doesn't check phy0_init again. phy_exit() takes the same mutex and
can finish in that window: the work then writes PMU and OTG routing
registers of a PHY that was already shut down, and sets the passby bits
sun4i_usb_phy_exit() has just cleared.

Do those accesses under the mutex and only while phy0_init is still
set. The extcon notifications stay outside the lock as before. A
work that was already running when PHY0 is exited and initialised
again may still apply one sample taken before the exit, as it did
before. The run that init queues samples again and corrects it.

This race was found by code inspection while reviewing the PHY0
clock lifetime. It has not been reproduced on hardware. The change
was checked with an interleaving model and a W=1 build.

Fixes: 1aedf3a7a47b ("phy-sun4i-usb: Add support for boards with broken Vusb-detection")
Fixes: 3ecc25e12f0e ("phy: sun4i-usb: support automatically switch PHY0 route to MUSB/HCI")
Fixes: e6f32efb1b12 ("phy: sun4i-usb: Make sure to disable PHY0 passby for peripheral mode")
Signed-off-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
---
Resending as my mail client mangled the patch. Sorry for the noise.

v2: add the three Fixes tags. The diff is unchanged.
    v1: https://lore.kernel.org/r/20261208135332.2032644-1-vinicius.eduardo.pedrosa@gmail.com/

 drivers/phy/allwinner/phy-sun4i-usb.c | 34 +++++++++++++++++----------
 1 file changed, 21 insertions(+), 13 deletions(-)

diff --git a/drivers/phy/allwinner/phy-sun4i-usb.c b/drivers/phy/allwinner/phy-sun4i-usb.c
index e2fbf8ccf99e..097dcd3e9e75 100644
--- a/drivers/phy/allwinner/phy-sun4i-usb.c
+++ b/drivers/phy/allwinner/phy-sun4i-usb.c
@@ -633,21 +633,29 @@ static void sun4i_usb_phy0_id_vbus_det_scan(struct work_struct *work)
 	if (id_notify) {
 		extcon_set_state_sync(data->extcon, EXTCON_USB_HOST,
 					!id_det);
-		/* When leaving host mode force end the session here */
-		if (force_session_end && id_det == 1) {
-			mutex_lock(&phy0->mutex);
-			sun4i_usb_phy0_set_vbus_detect(phy0, 0);
-			msleep(1000);
-			sun4i_usb_phy0_set_vbus_detect(phy0, 1);
-			mutex_unlock(&phy0->mutex);
-		}
 
-		/* Enable PHY0 passby for host mode only. */
-		sun4i_usb_phy_passby(phy, !id_det);
+		/*
+		 * phy_exit() may have run since the unlock above, and it
+		 * holds the same mutex: only touch PHY0 while it is still
+		 * initialised.
+		 */
+		mutex_lock(&phy0->mutex);
+		if (data->phy0_init) {
+			/* When leaving host mode force end the session here */
+			if (force_session_end && id_det == 1) {
+				sun4i_usb_phy0_set_vbus_detect(phy0, 0);
+				msleep(1000);
+				sun4i_usb_phy0_set_vbus_detect(phy0, 1);
+			}
+
+			/* Enable PHY0 passby for host mode only. */
+			sun4i_usb_phy_passby(phy, !id_det);
 
-		/* Re-route PHY0 if necessary */
-		if (data->cfg->phy0_dual_route)
-			sun4i_usb_phy0_reroute(data, id_det);
+			/* Re-route PHY0 if necessary */
+			if (data->cfg->phy0_dual_route)
+				sun4i_usb_phy0_reroute(data, id_det);
+		}
+		mutex_unlock(&phy0->mutex);
 	}
 
 	if (vbus_notify)

base-commit: 6bdfbe223ed4735073c299a6645ebd3faac3f51f
-- 
2.43.0

