Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797204101;
	b=MvK4CeslAwLOIC6dIhoFddL+DB15EtuJqOssc3DQ0da+jZyq8UeMQDyAv8Md/zp0WEUe
	 WfSBV8TvmknxwBp9QBmR8X3JS4qcqNKwXONWu6Qpd+4auOV2ITJngZmhZrDBV5Rr01UrQ
	 TuOXpQvFO84TBh9SxxD47YW1FEVWEFJvuxoUjWeBBWiTZqj6asdIrx/6MyZoQxQYdCLqc
	 NtPhQWs957/hpoH89oQLSVANQ1kbsvOEyqJ7aqFDMPf/ohbkbMM9EEJWe9Jovd9s4OEAu
	 liXjw2vON9/hIvddToXtcfDf8pCwNCUFMOXZRvPHxSX104JXo/mpPSOm7n6EIoO2Dag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797204101;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=W/Mwivggm4qipgPW/byPcMgU1GeKVixScuO3VAY5OfY=;
	b=VyXdqB+NndbcxX10/rMV/moi/7ZvkcRuwY3Z12QnYYrOBl3Nrxrs0ldrfhpnh8XFZ01U
	 Cipxn0DisjpDnlmPxJEJ46EhXuC3iNXWHnLh8PfdT0Uwiof7eklS4rmszCxPZWLvYAlKU
	 MyEcG1ag+jg3kJAkfMAeWthSMT3f/mT4oTv2xCGEItKZFJ32tF/EdDpYpMNCdmzT+oWew
	 wled2wiEe6BMrnmVGCiNRgAol50+hXGAeHs0ApQPpsuVmvN99DV6TX45Be0uGFiXpNfmm
	 NO2DyYLNGFavfKX6Fe3Buevvb0VYb1WMUylX3tid4ZogJZRYG3pxeCMNDSalC73RcSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=pBi+jNAu;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 611D5606A327;
	Sun, 13 Dec 2026 23:21:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 611D5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=pBi+jNAu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=W/
	Mwivggm4qipgPW/byPcMgU1GeKVixScuO3VAY5OfY=; b=pBi+jNAuEivdIYOXKa
	aND0+YA1DjnL/bpt9RbNgqUGhxvPss6qmr5CDDxY5CPu6Qr/z1jWPo6exhuMpY1P
	bScK9RkmFBg27BXhRYK7zc1eADvkEONPCgl7O2KtXnhyv+/Mi4RrcBxUXc1c54kk
	D9pC5zCghY6DdTJf/rfFed8oo=
Received: from localhost (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgCXDkJMKB9rSfcvLw--.49229S2;
	Mon, 14 Dec 2026 07:20:45 +0800 (CST)
From: Yong Zhang <zy349931@163.com>
To: robin.clark@oss.qualcomm.com,
	lumag@kernel.org,
	andersson@kernel.org,
	konradybcio@kernel.org
Cc: dmitry.baryshkov@oss.qualcomm.com,
	abhinav.kumar@linux.dev,
	jesszhan0024@gmail.com,
	sean@poorly.run,
	marijn.suijten@somainline.org,
	airlied@gmail.com,
	simona@ffwll.ch,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yong Zhang <zy349931@163.com>
Subject: [PATCH v5 0/2] drm/msm/dsi: reparent the DISPCC link clocks at runtime
Date: Mon, 14 Dec 2026 07:20:41 +0800
Message-ID: <20261213232043.9933-1-zy349931@163.com>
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
X-CM-TRANSID:PigvCgCXDkJMKB9rSfcvLw--.49229S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7KFWxCw1rtw4DJF48XFW7XFb_yoW8WF4Upr
	W3ZFyayrs2kryaqw17Wr4vkwn5Z3WrJFWrCF1kJa4kA3Z8Xa48tF15J3Z2gFyDJF93Xw4Y
	vFs3Xw1kGF4vvrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zij-e5UUUUU=
X-CM-SenderInfo: t21tkmqztrqiywtou0bp/xtbC6Q2-xGsfKE0RJAAA37

This series makes the DISPCC byte and pixel RCGs reparent to the DSI PHY
PLLs at runtime instead of through assigned-clock-parents, which are
applied at probe time while the PLLs are not running.

Patch 1 moves the reparenting into the DSI driver, after the PHY has been
enabled.  The link clocks are not enabled yet at that point, so the
driver prepares the PLLs around the mux update and the rate changes and
drops the reference afterwards; the link clock enable takes its own
reference.  Patch 2 drops assigned-clock-parents from the DTS and passes
the PLL and RCG clocks to the DSI hosts; a bonded slave takes the master
PHY PLL clocks.

The clocks are fetched optionally, so platforms that still assign the
parents in DT are not affected.  The new DT requires a kernel with the
runtime reparenting; the DTB and the kernel are shipped together.

The dsi-controller binding update that allows the additional clocks was
posted separately.

Tested on the Xiaomi Pad 6S Pro (sm8550): the display and its clock tree
work, and no RCG update or PLL lock failure is logged.

Yong Zhang (2):
  drm/msm/dsi: reparent the DISPCC link clocks at runtime
  arm64: dts: qcom: reparent the DSI link clocks at runtime

 arch/arm64/boot/dts/qcom/sar2130p.dtsi        |  32 +++--
 arch/arm64/boot/dts/qcom/sm8550.dtsi          |  32 +++--
 .../boot/dts/qcom/sm8650-ayaneo-pocket-s2.dts |  15 +-
 arch/arm64/boot/dts/qcom/sm8650.dtsi          |  32 +++--
 drivers/gpu/drm/msm/dsi/dsi.h                 |   1 -
 drivers/gpu/drm/msm/dsi/dsi_cfg.c             |   2 +-
 drivers/gpu/drm/msm/dsi/dsi_host.c            | 134 ++++++++++++------
 7 files changed, 163 insertions(+), 85 deletions(-)

-- 
2.56.1

