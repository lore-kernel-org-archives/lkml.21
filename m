Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.19.12.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796716455;
	b=PtWmWCv4FU+fLnTvf8hRApkBHlG7GQLvyYP2a6hLrtMGguvPnGeAufkPcO0mXEyhua0e
	 Z7zBJ78NlnTChNdT6Q8KuOTqlK1HYF+hcAzczv8LdgseWlyRCOdk8m5g4ERPwrKjZm9f1
	 0Tn0lum0P0Tsz1MBZEWK0ugIz+U3fuSTeLa3aJD9Kh/KutoReV9X2ySQOd8PqhUnsQa9h
	 y4Vj1oerRouPyQqJnummlIZy0lc4Q2khqUV4pdOPv7SOKFYSWrpwaS26nrGMovHt42p6a
	 ns80y2oh5eQI6vlNAaqfEHhPkg+bqf7OmptX3bXaT1G4TH7ZWSSFzXreBLl4VCEJwTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796716455;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-Get-Message-Sender-Via:X-Authenticated-Sender:X-Source:
	 X-Source-Args:X-Source-Dir;
	bh=hkJGFBJHoDbxvkYHZ+UkRZURoLf7RTHjT4OFBns+y78=;
	b=MZdGNmkvicgYDmHI2wsGWx0ivLnDNLqnqP6yPEDf/Ou63LHUI3zXKR/kjFUGD+gR0Sbr
	 vBLXAK2glxY6HJxqXjo97NxJDISKwDlgaQI+uSBSMd1c37smZNwJeu2KRBbHBtdEp5Z+j
	 gDsQXQW5PNZc6AJZTvCqPXH8Ca2NsIjcxLTLwl374BjloxdxzrArOYpgaw3dTIxKgycmP
	 Eeu2VrlvGC+HHGCl16Iq5bSioajxJ28iB+LcJMEMH//+N0Oq99i6OTrXgp/oG+1RrNYJT
	 CYjZ61Z1pQsU2s5AnxnhHN1Z4mGcGOtbWx3FDVZUakCm3gEsvflglbPWPFZpSuBQShw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=norik.com;
	spf=pass smtp.mailfrom=norik.com;
	dkim=pass header.d=norik.com header.i=@norik.com header.a=rsa-sha256 header.s=default header.b=HKr7PA2K;
	arc=none smtp.remote-ip=46.19.12.180
Received: from cp2.siel.si (cp2.siel.si [46.19.12.180])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EADF606A32D;
	Tue,  8 Dec 2026 07:54:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EADF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=norik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=norik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=norik.com header.i=@norik.com header.a=rsa-sha256 header.s=default header.b=HKr7PA2K
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=norik.com;
	s=default; h=Content-Transfer-Encoding:MIME-Version:Message-Id:Date:Subject:
	Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=hkJGFBJHoDbxvkYHZ+UkRZURoLf7RTHjT4OFBns+y78=; b=HKr7PA2KibThkNJ7SBycAzsQ8m
	cdq+1sttp/6MlDlM22UPIy5Fo9FeRKFzXQKEo8lO1wpFMuVoy0kW5W+QTmXRH4qWkHQQm03casNsC
	OLA+Oft6xg9HjrwhEgIu4zlW7KFMtgztIs0XSd4UyXjnrOoRaXxJtpfPMYmHDo1P6Pzd285aVCfI6
	gu964XvdHDdMlzhyDAe5S6Vu1041SAthBuHUdKAuZDy51IQYDZWEM9DFexman1/ZpijpPeDtXEQ9j
	Cv+nYaDH/WZGkISW0naNs8CmIgP64s3+yd0g7bXchn5BtQGVbPz6ObUZH8H4CLqRLkOyyH3pgdqQc
	LiC2zZ2g==;
Received: from 89-212-21-243.static.t-2.net ([89.212.21.243]:37664 helo=and-HP-Z4..)
	by cp2.siel.si with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <andrej.picej@norik.com>)
	id 1xaq1X-0000000GtRY-1HQK;
	Tue, 08 Dec 2026 08:54:05 +0100
From: Andrej Picej <andrej.picej@norik.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Jessica Zhang <jesszhan0024@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	kernel@pengutronix.de,
	Fabio Estevam <festevam@gmail.com>,
	Nathan Morrisson <nmorrisson@phytec.com>,
	Yannic Moog <y.moog@phytec.de>,
	Yashwanth Varakala <y.varakala@phytec.de>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	upstream@lists.phytec.de,
	Andrej Picej <andrej.picej@norik.com>
Subject: [PATCH 0/3] drm/panel: simple: Use datasheet timings for POWERTIP PH128800T006-ZHC01
Date: Tue,  8 Dec 2026 08:53:38 +0100
Message-Id: <20261208075341.1718159-1-andrej.picej@norik.com>
X-Mailer: git-send-email 2.34.1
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
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - cp2.siel.si
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - norik.com
X-Get-Message-Sender-Via: cp2.siel.si: authenticated_id: andrej.picej@norik.com
X-Authenticated-Sender: cp2.siel.si: andrej.picej@norik.com
X-Source: 
X-Source-Args: 
X-Source-Dir: 

The panel-simple mode of the POWERTIP PH128800T006-ZHC01 (66.5 MHz,
1368x824 total) is below the minimum values of the panel datasheet.
Patch 1 switches it to the datasheet timings (72.4 MHz typical).

The i.MX8MP overlays pin VIDEO_PLL1 to 7 times the old pixel clock, so
patch 2 sets it to 7 x 72.4 MHz. Patch 3 fixes display glitches of this
panel on the phyBOARD-Polis, the same way as for the ETML1010G3DRA.

Patches 2 and 3 depend on patch 1.

Tested on phyBOARD-Polis i.MX8MM, phyBOARD-Pollux i.MX8MP (both
overlays) and phyBOARD-Izar AM68. The Libra RDK FPSC i.MX8MP overlay
is not tested; it gets the same VIDEO_PLL1 rate as its ETML1010G3DRA
overlay already uses.

Andrej Picej (3):
  drm/panel: simple: Use datasheet timings for POWERTIP
    PH128800T006-ZHC01
  arm64: dts: imx8mp: phytec: Set VIDEO_PLL1 for PH128800T006 panel
  arm64: dts: imx8mm-phyboard-polis-peb-av-10-ph128800t006: Fix display
    glitches

 ...phyboard-polis-peb-av-10-ph128800t006.dtso | 38 +++++++++++++++++++
 ...ibra-rdk-fpsc-lvds-ph128800t006-zhc01.dtso |  8 ++--
 ...hyboard-pollux-peb-av-10-ph128800t006.dtso |  8 ++--
 .../imx8mp-phyboard-pollux-ph128800t006.dtso  |  6 +--
 drivers/gpu/drm/panel/panel-simple.c          | 27 ++++++-------
 5 files changed, 63 insertions(+), 24 deletions(-)


base-commit: ee632742ae09863a6c0f2d6b12c3d20fd93fa255
-- 
2.34.1

