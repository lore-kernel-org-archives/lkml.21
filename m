Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.64.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349147;
	b=QtwHiby7cbaayR8zJsFbuxAwxApzZMzCYhLaP3XPf04HOVgQTVpDM1+S4UiN9HeQbrpC
	 SjTGxrUCHIK9LwXuW28HYTgNvnBhbvC/ePK6q+MCCNR1twD6NBG5Qd2gDSBTwvwT1nWGq
	 mbfFzJXs49Tm7PnzRL51/0Bj49UPdK39zKeJ/Q+cQHWPZ9XxaZKtYIbkZ1a/Yvk3N6E/u
	 xxHDWW1Ms0/+gBgpqY6o5wOzNR2tEzzchBur+rkYlZmQREmZTbObRceMYEhVfSAtaehAu
	 KhFR/fBNa7yX0DfZ75TYovbe1c3uvTSDnegQVVYoVjIJOX0yB9mj0DBqNWv3yxpwblg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349147;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:
	 X-Flowmailer-Platform:Feedback-ID;
	bh=n9SbmRiFrqK4awSCG96WR/h9Wk1i1YCInzHfz5RGD5w=;
	b=kKbb8aw0Vc6QoNGjmxNReXt0GGw6ZZ75G8FJ8u0w39YPVljt8SEBSLquTYZ+PzK6xYcJ
	 8UCaUXamR9VuZTkimwk7qzH0dju2e5aEtFVDql8Qw4ydhkwL2jkiqqS08x5v/V+9BFGou
	 OCJRM1TVDnWtQDPYLasL6mzdc29q7/3QFNjj+CXR3qohpdJj1PWPtt+B4CSMXLW3I5tZo
	 pExw3YJZ3TcChe8LUgOoO+6bioWT8AQxLZ7Stx8RiCt5Z76e33Yi6d8lsddw3YAA5N1z5
	 ulmotro56/0hQmL+nBF27A0SSTcxNVET8EXgY4p9VW547HBrlW7Q8oBMSQNLz/M0Cew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=alessandro.zini@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=Vfp6kXQP;
	arc=none smtp.remote-ip=185.136.64.225
Received: from mta-64-225.siemens.flowmailer.net (mta-64-225.siemens.flowmailer.net [185.136.64.225])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26E6A606A326
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:39:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26E6A606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=alessandro.zini@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=Vfp6kXQP
Received: by mta-64-225.siemens.flowmailer.net with ESMTPSA id 2026121515385430e8ad891b000207b6
        for <linux-kernel@vger.kernel.org>;
        Tue, 15 Dec 2026 16:38:55 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=alessandro.zini@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=n9SbmRiFrqK4awSCG96WR/h9Wk1i1YCInzHfz5RGD5w=;
 b=Vfp6kXQPlfU2Omoqx4rR/LzYI6X6kXZ3JMWZsQ1jO8zYUiDmfiDZShanZgcQNxgk31R4/s
 Nee5smgUN7hrvW091rdWrMIixwZX8Y1KUZBV+qUbFxi01/n5LZvHrrRJh660/qGlJKi91PXF
 QXEMgeZZfBfkxWmsfyQDizETb3kqLeeS0lDnHUFTy9amlpQpw+aHtN0OzMmpPWYUA3D0aQgM
 53Os+59buI9xK934CSV5G+bDf61n1IOR0BoqT60NduRCxhqPiVU+E6aNskHwdQpw0IaB3Ted
 t9G6pb9zFXcsxPaaGuc9DZ7iyjAFdRERohpjCBn6Ibis1qnnRs8hPhuA==;
From: Alessandro Zini <alessandro.zini@siemens.com>
To: neil.armstrong@linaro.org,
	jesszhan0024@gmail.com
Cc: maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	thierry.reding@gmail.com,
	sam@ravnborg.org,
	victor.liu@nxp.com,
	miquel.raynal@bootlin.com,
	maudspierings@gocontroll.com,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alessandro Zini <alessandro.zini@siemens.com>
Subject: [PATCH 0/2] drm/panel: simple: Add optional reset GPIO
Date: Tue, 15 Dec 2026 16:38:38 +0100
Message-ID: <20261215153840.352578-1-alessandro.zini@siemens.com>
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
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-1327013:519-21489:flowmailer

panel-simple ignores reset-gpios although its bindings accept it. One
in-tree board already describes it (GOcontroll Moduline Display, BOE
AV101HDT-A10); with this series its reset gets driven for the first
time. Two panels we are adding need it as well: the Goworld TFM19048B
[1] and the Techshine TS-P0700031A [2] have a global reset input on the
panel connector (active low), and our boards wire it to a GPIO.

Reset in panel-simple was tried in 2019 [3]. Sam asked which simple
panel needs a reset pin (that one turned out to be on a bridge); Maxime
suggested holding the panel in reset at probe and releasing it on
prepare, like enable-gpios. Patch 2 does that. v2 [4] got no reply.

None of these datasheets gives reset timing, so reset is held a fixed
10 ms after power-up, then released before delay.prepare. I can turn
that into a panel_desc field if preferred. With hardware state readout
[5], the reset GPIO would need the same treatment as the enable GPIO.

[1] https://lore.kernel.org/dri-devel/20261207150206.561354-1-alessandro.zini@siemens.com/
[2] https://lore.kernel.org/dri-devel/20261204151201.515408-1-alessandro.zini@siemens.com/
[3] https://lore.kernel.org/dri-devel/20191213181325.26228-1-miquel.raynal@bootlin.com/
[4] https://lore.kernel.org/dri-devel/20191224142134.22902-1-miquel.raynal@bootlin.com/
[5] https://lore.kernel.org/dri-devel/20261201092651.240295-3-maximpedraza@gmail.com/

Alessandro Zini (2):
  dt-bindings: display: simple: Mention the reset GPIO
  drm/panel: simple: Add optional reset GPIO

 .../bindings/display/panel/panel-simple-dsi.yaml |  2 +-
 .../panel/panel-simple-lvds-dual-ports.yaml      |  2 +-
 .../bindings/display/panel/panel-simple.yaml     |  2 +-
 drivers/gpu/drm/panel/panel-simple.c             | 16 ++++++++++++++++
 4 files changed, 19 insertions(+), 3 deletions(-)


base-commit: 0b5bb03d26a268f2606e3f574b277a1105136328
-- 
2.56.1

