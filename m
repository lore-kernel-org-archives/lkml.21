Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044062;
	b=ZEqDAMzLq6md7BV/7Mu/C1Hd+k+wQzdjmZ6llxWs0g7uTX1q2QtBTivGNVawT2lPtcVB
	 Meh+vBSS2NOzOgXhgtWvhaV7AT+PS+qE4MAWnsBCkjlg2DeFpTe+wCajvdhBFXdhIE8Q7
	 r9WuJIIXlQsIEXERThQXIyY6PhLuu7TL/EQ7D/iWjuFGz3XtKAhMZlQvJS6DKzH59HtXk
	 ZRnNLo/DyOwPgv8x1yB8VmHpAXv1spcD9+QqhnsvQiB3JtZk7mLTxwvg6XNrKi5ih0/st
	 TbvG6stetKDsNT4LThgUTqzUUqgo38IHmzg72ukWo8v8+WBqLA0E8pFksepi72gV0FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044062;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=LchMFe3gul/SurJHhvqNXJQJ/8ur20cxGHjKvhe72OY=;
	b=v5L8i43oLU0/WgFsvwU4vl9kUrB8svT+CuFwMf0XS4VYYzKpzt01IT8zfgAJ3MI76jO1
	 iSUT/KZTtsfio8scUdn3pM28F+Z/fAdNCsRwg70qt9CRhOJDwLatyWl0YqJEHCVg+hPrj
	 JpGqKRTO3HNSfgji9A1TasbY1VSXe7GHlDLp/Xxd+dzX+XeCeZMzPJQiuD8ByLW3yDcap
	 GriQE0q/ovX0d+xiDdwXVM2nTxbJegDygpZgZf/hNFBY8oKa2Grrm8O2lSwuydf85fmqU
	 CC3JoA8yuPr8KUjqoLpWOU3IvgonyKN7oNZPqoiFszrjB6bKpa9n4htGWl6S7+2/pRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="AK01aU/v";
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D381606A32A
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:07:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D381606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=AK01aU/v
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Lc
	hMFe3gul/SurJHhvqNXJQJ/8ur20cxGHjKvhe72OY=; b=AK01aU/v/0oyfMDUUJ
	19jpiTqw3oa5ax1cEiy26aZJpNTCHKWrot+emu/D8wYw11vHoS8IJ1MfdncAic8R
	7nmDnNGw7GHy4a2bVKSEwr1s9KKwxD2Lc/oG3ifaKl1RxhES0FVE27AWIMBrgopT
	MOSIIhujVuv9RbsM0+mZT/B/M=
Received: from localhost.localdomain (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgCnV0+7dA1rnKGxJA--.47884S2;
	Mon, 30 Nov 2026 21:06:04 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: yannick.fertre@foss.st.com
Cc: raphael.gallais-pou@foss.st.com,
	philippe.cornu@foss.st.com,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch,
	mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com,
	dri-devel@lists.freedesktop.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] drm/stm: select REGMAP_MMIO
Date: Mon, 30 Nov 2026 21:06:01 +0800
Message-ID: <20261130130601.79220-1-hppiscas@163.com>
X-Mailer: git-send-email 2.50.1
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
X-CM-TRANSID:PigvCgCnV0+7dA1rnKGxJA--.47884S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrKw4kCF4fXF4Dur4kAF1kZrb_yoWkCFc_GF
	40qr17XanI9FyDGF17ZF4fZrySvan8uF17Jw4Uta4fX342vFn2q3sIkFykXr47Ga1UJF90
	qw4SvFW2yry7tjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sRR3xhUUUUUU==
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7R1qM2sNdL16ogAA3e

ltdc.c initializes an MMIO regmap using devm_regmap_init_mmio(), but
DRM_STM does not select REGMAP_MMIO. The driver can therefore be
enabled without the required register-transport implementation and
fail to build.

Select REGMAP_MMIO so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 734c26450aef ("drm/stm: ltdc: switch to regmap")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/gpu/drm/stm/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/stm/Kconfig b/drivers/gpu/drm/stm/Kconfig
index 1e3205a..5e08949 100644
--- a/drivers/gpu/drm/stm/Kconfig
+++ b/drivers/gpu/drm/stm/Kconfig
@@ -10,6 +10,7 @@ config DRM_STM
 	select DRM_PANEL_BRIDGE
 	select VIDEOMODE_HELPERS
 	select FB_PROVIDE_GET_FB_UNMAPPED_AREA if FB
+	select REGMAP_MMIO
 
 	help
 	  Enable support for the on-chip display controller on

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

