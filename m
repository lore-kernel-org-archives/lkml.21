Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796909051;
	b=X186j60Mk9w7ZS0rorN/dQJLcxvaHGhgKxgaakaanbgohXZerGEVlw6bG6aaOa1dOhEV
	 Xzg43moiLuiF7mTgRCSx8Khe6y9vJbquWIbuv6T3NruqYGEsCAST7Hbg2C+4ERkaffno4
	 tYEfN3NAmIabzcr8ZwG3HW2/hKYJUGDGmgkdIPpRouE1LPwhHYpXIov4E+AKq87IjVxsz
	 oD2ZQSC7KuQHGP7Z1XL2jVnpLV6MZjSFIi8v5JzqbJ0LyCwP8kmYx3w3rdZPUw14xSkQW
	 OKE0a3EwKDzzJ4Dg5CmegdDDruwA9BoKIS/In2UxWCWgaJr245sDk/1VvftM3RiIXYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796909051;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=iIGCznXhTjwwAbtISLd9zxt6KkpRGg6tsCKG2gaFg90=;
	b=FZewHlasxekphTGvpHurEaQ1Wu0TspXV925e3d/vjwiWUdnjsE9S/pGyB8XsxGGP5MTD
	 UZTM2lCGuutvrdz3b8MQbt3ubZeVyd8+sWtpBcpI6uGiCYWCR8430UtVn/MVDXUW24mTb
	 iHShiy440lGB5w16KxXFQIxOjxcU4/3ueSaNIgTaQFT5Uxnng0RG3o0GkHjlrMeXB+iXK
	 zPRA05ajCInLbvHYAcglbVtlm2V5Ucfwf2Aah7moAuaaKOM+wojySASv8yo9kwBu9XF9j
	 ohAvPagjwzHpODcVfgww3/s9jgnDMjz5sTtgauxR6jA985LxQez7DK2MbhnnudocF5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=p5asnNVU;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACE49606A327
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:24:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACE49606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=p5asnNVU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=iI
	GCznXhTjwwAbtISLd9zxt6KkpRGg6tsCKG2gaFg90=; b=p5asnNVUXAb7L1Wmab
	3MJiZzoXZcGnjvPf+tA1BLdLzYIiJAbQlGkuPg0mxVsg62MdIrInPoCIba2k1zU1
	WYVBEdPUi2ayC38FtIdlk8ddDHeQvpNMzK1kDnqctnsmMrqB5dInxgpNt4Z/w5NQ
	VPHZdwU/MrnHXTa3u88QxT4KM=
Received: from SYPC (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgD3X7SwpxprKiQALA--.6948S2;
	Thu, 10 Dec 2026 21:22:56 +0800 (CST)
From: Yang Siyuan <hsyysy@163.com>
To: Chen-Yu Tsai <wens@kernel.org>
Cc: Jernej Skrabec <jernej.skrabec@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Simona Vetter <simona@ffwll.ch>,
	Samuel Holland <samuel@sholland.org>,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH RESEND v2 0/2] drm/sun4i: report coverage blending for alpha-capable planes
Date: Thu, 10 Dec 2026 21:22:14 +0800
Message-ID: <20261210132216.1032735-1-hsyysy@163.com>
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
X-CM-TRANSID:QCgvCgD3X7SwpxprKiQALA--.6948S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7KrW8ZFy3Zw1rAw15ZFWUJwb_yoW8Jw18pF
	WrG3Z8G34kGr4av3WfJa47XFy3ua1fGFWrWrnxJ3Z3Aw1DAFy5Gryjk3Wa9FWDJr4Ikw47
	tws8ur9IkFyDC3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j0GQDUUUUU=
X-CM-SenderInfo: 5kv152r16rljoofrz/xtbC7hF3q2sap7FssQAA3Z

Linux 7.3 added validate_blend_mode_for_alpha_formats(), which warns once
per plane that exposes a pixel format with an alpha channel but has no
blend mode property.  Neither the DE2+ mixer planes nor the DE1 backend
planes create one.

Both engines blend a layer with its own alpha channel and do not
premultiply, which is the DRM "coverage" equation, so advertise exactly
DRM_MODE_BLEND_COVERAGE and leave the register programming unchanged.

Changes in v2:
- Drop the Fixes: tag.  860e748bddcc only added the generic check; it did
  not change this driver.
- Drop the code comments; they only restated the commit message.
- Handle the DE1 backend planes too, in a separate patch, since they
  expose alpha formats as well and still warned on A10/A20/A31/A33.
- Link to v1: https://lore.kernel.org/dri-devel/20261117091932.12063-1-hsyysy@163.com/

Yang Siyuan (2):
  drm/sun4i: mixer: report coverage blending for alpha-capable planes
  drm/sun4i: backend: report coverage blending for alpha-capable planes

 drivers/gpu/drm/sun4i/sun4i_layer.c    | 7 +++++++
 drivers/gpu/drm/sun4i/sun8i_ui_layer.c | 7 +++++++
 drivers/gpu/drm/sun4i/sun8i_vi_layer.c | 9 +++++++++
 3 files changed, 23 insertions(+)

base-commit: 091b06388b117fefdcb63336ac09956a4914b961
-- 
2.56.1

