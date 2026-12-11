Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984194;
	b=JVDjoolsPCFyxfECetWLivjqicwrTSaqR2Z1nEImrv5M34UCtDfAFirT8BWh0QOJi/cH
	 GmoQ0NsxHJYKkcR+TcAFdvnONcuiEJppPjfGajjcdrHiwIJPj6jSfVBTxeicCg+G6I4+V
	 0AHaVaOBwi7vd+/I6HI8Z896LpCRdSejc4Zc6LzmHCB3R7K7BcI34uHQFPl4rip0+TJE+
	 zvmcLIi2kRkCGSnUfXxi49bMSLAoMwTqvSA9HRp+Pf54WESHloGT9A8U2YY7WQ2bqfO6y
	 wKACObajIEF7at0v7JyP0a0YEqEANolAaswn5m8Vc4yIFwFIcsPl8f7BkArrnpVS1QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984194;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=90AVnZXi4C1BtXxy/SjNPpOMI7IEbVDNQHYgCAAXoCs=;
	b=VpUHeaj/NjKUjd6JgyFNqiqDDta/mgOPsvwKOYNTCojMGQOTeHFQjjrzgMvk97vFH1aJ
	 e8nGK5L3cUEp6n1T+fNBYDZ/rkPHvYD6bKEDHA5BlYkMQUz5AHkRJRQAl6mI6He8Fb1gQ
	 g2KLMA0ua9ICOLd7CVe0seT+4V5XA6i9EH+deGfF4ECQaB2t5zzlk150h/FWr7DIy8poH
	 vROLz8j8prKA3OwPIXYEH68GQYD9n6jRgKsLIyQI/uInYDvwKjJcIZDoeOJHLSsm2LaUL
	 ohIWlCYU64Onn+0QdtAH9aK9NM/8001BsV2PoST4MVBjDt004PgO9nc0aNVaOisj5NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=aTDuW5dX;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFD38606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:16:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFD38606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=aTDuW5dX
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc1c1fd5bfso6418305e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:16:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796984192; x=1797588992; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=90AVnZXi4C1BtXxy/SjNPpOMI7IEbVDNQHYgCAAXoCs=;
        b=aTDuW5dX/DI95QyuRbx7he96tqUcwbJY983Xs8tNrVi9dy9HU3M3sm2THQTNhpKJMC
         F5ONDRGZ9BXA7rHZtuqt3xc7MOz98s12aAm9pIsd/QUvPVZGmY9DRaHsS4ti9RSvrJJ9
         MapIUFHOGgXm1rIDEWuIPdgF5aDHO2yEq/thU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796984192; x=1797588992;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=90AVnZXi4C1BtXxy/SjNPpOMI7IEbVDNQHYgCAAXoCs=;
        b=ULR1wy8uCXo7vErvJhJtAYAjUd57Il0JdSXGdw3KYV4lRkujodgRAFQNNdybkyZIn8
         r6Hx1SVI0O14e68QJaqo5z080fuHcO8LQnNbSece/DVkBu2TFykeU4feYnQR3SQLdjbV
         v0ja2rZMkz80BE1j0IPyE0WILdpUVBFAru7ctp48LVjD6coLsYTCF7RAKr1i7xXaM5uQ
         ibKkw8gdahFqpFcDveoqzOr3ZMxB+sLudbRvIDPx4bbUFb2nI5O6CHLa6zwh6h5KbLgt
         i697ce7vCoO0UWx/cCLTzJos3WmW919JENTqu81p2XTu2d3Yg4Guk48c3wkO/hjrpoUW
         r6LQ==
X-Forwarded-Encrypted: i=1; AL+hErFpwjtuRmaaHAqsmiFErCEL2WbBz/nwUAvvLjCNerLgMkNh/NjmAMjBrhCPtT8T/mvWOsGoWw4+hPaQ2is=@vger.kernel.org
X-Gm-Message-State: APuU4Z8GyfNEN2I9MtqIcC5bxKOu/pMuPtdcQ2QSzPQiUTMhGyD7e+zx
	YzJ+n7dXpKFyC/8x/oaAjfG931J3hQcrE+wFDupgvldczSAGErokt8zFr3AXessllkA=
X-Gm-Gg: AZFdTZdAf3F15mf/t7GxP4kaeSoMenr9aReQXxvIoXkYXBt2ty25Edq+KeoT1yuMB6M
	hP20Q8d6qUzkZdPb/gjABLRFK26aA5mnrHi+cBhD9ibABX6VgkveLRFZZvyvC1wDPguTV5zwDPO
	BvaVxsaKk8NmX2Lvzs2VkFeO/SC/X08eDMKj6O/eiNeSt2lsZ99GpGYo1Ho0/rjcRyYFpGMQK14
	N3ciKH4S+sT6bkfjxqKFZx5HwYCK5VC5EqkB8BkH2Uqw64lavTSj575ErM7S+BDA/5napvmcdZz
	IzYaeyNVRo70L+uVCnQPjZyXTMqkGqX+JKwsmUXJ9XGLe6grRPgV7TOsRybt7P5wNhxDDW9q5l8
	m+RrwAdQ+DRUoAR74F3GNpLcBFLMIAcOF1S3XiIq+nzr6PNlBCWcK/kGQDRdT9z7BVYvgw7nLxr
	n+o9RXpbZVYSanB6lfxnmy7yuZuywRx8Rhcr50vGy37dwYJPQnMJDwCBh6KDtJkgvGFnHOOcC9G
	IggtJpcbUpMgx1JSkVLnHNi/XCQoOCCHtkFF6D3wSK4yvBnyisUeq0mNSyBLOGAwt/4in8nMNNS
	uuKjShzsWO72dQE8wyX1QnpxD522XqvGFDCJ7SKKsxKoct7TlGSXB4sLIiHBZ/jUx7RsGu8qEpa
	0TKpfEguEPyHLqgfTKgtc5bcElsCtewmzNAqAz03WKKNbuWAoEwE=
X-Received: by 2002:a05:600c:3f18:b0:4bc:23ab:9b84 with SMTP id 5b1f17b1804b1-4bc27b7486dmr33876785e9.16.1796984192029;
        Fri, 11 Dec 2026 02:16:32 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.amarulasolutions.com ([2.196.40.111])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a79d7fdsm28907785e9.10.2026.12.11.02.16.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:16:31 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>
Cc: simon.holesch@bshg.com,
	michael@amarulasolutions.com,
	linux-amarula@amarulasolutions.com,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Conor Dooley <conor+dt@kernel.org>,
	David Airlie <airlied@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Shawn Guo <shawnguo@kernel.org>,
	Simona Vetter <simona@ffwll.ch>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] drm/panel: synaptics-r63353: Fix the reset polarity
Date: Fri, 11 Dec 2026 11:16:13 +0100
Message-ID: <20261211101618.1473593-1-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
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

The reset line of the Synaptics R63353 panel is active low, as in the
example of the binding, but the driver drives it with inverted values
and the only board using it declares the line as active high.

Fix both. The two patches depend on each other, since the panel stays
in reset when only one of them is applied. The board is the only user
of the driver in mainline.

The issue was pointed out by Maxime Ripard while reviewing the hw
state readout RFC [1].

Tested on the BSH SMM S2 PRO board.

[1] https://lore.kernel.org/dri-devel/axly1SB9AOMERduQ@houat/


Dario Binacchi (2):
  drm/panel: synaptics-r63353: Fix the reset GPIO polarity
  arm64: dts: imx8mn-bsh-smm-s2/pro: Fix the panel reset polarity

 .../boot/dts/freescale/imx8mn-bsh-smm-s2-display.dtsi     | 2 +-
 drivers/gpu/drm/panel/panel-synaptics-r63353.c            | 8 ++++----
 2 files changed, 5 insertions(+), 5 deletions(-)

---
base-commit: b95aec41b479cc5e22b450e4fd516e6cb64ee9aa
branch: r63353-reset-polarity-misc

-- 
2.43.0

