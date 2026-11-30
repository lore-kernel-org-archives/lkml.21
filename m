Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796042303;
	b=iLsSslPJbKMm2qkkVE2TKfhdQ4ya91KDCAHBGUqfO06qVe8NAxMKh4ubRla7ycTlll2l
	 iEQ8Y13ZCkMES7dD1OL+SNpfVYRiYQbV7/xudmj9phk4H3l6MZTJzc7v5MtjRDez8Fof9
	 eX90euLrvSQ4hjuGxNA+9N5Ao1GGtyT91hIlQ9dES1V9OtGb4OgKOsYLbkT/wOLdni6Rb
	 BoWUQhJgWFp6hX90wYstfMM7+NKQgulBV4bxAzYZtupEpfSKs82Vt+a+6TPlKrHBi9j51
	 MpX2zpsOywasMh55VpHsxsEauThc5ymn0UTji1Bcbk1Y7tUyWjCd4FolnYUh2NwwV6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796042303;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=6uTUl1kPctWCcpeWnwm9up25qvO4y/2gtQ5gfiQZtlo=;
	b=jsMS+N+PBPwMkFOTSo2Vf4sCIWmi/ssLkDVYXda1cAkdIXIPANYaPIWzgfVpVpnP1hwg
	 rLRCu8eGB3/nmrFNVaV1VAVnKCTfRW5HALShef7o+xs2KXtaunN2+8qmJQqpDh+0Lt8b7
	 Z9WfI2xILjQmkiyT6is2U3meVkmA34GugZpctEA9BJ2Mvagr3tnk0rz+LJ/2uGf8NjN8W
	 ff0vGr2eGeVjVpd6XCV8uOp1klLdZvrtf5TXBv/IiD3SpLRrcHTGfAAtYbRgxaD4go2Wh
	 z7YBwlqV66CGQb1//AF+sBOinjBaVFjx2HLs3qDMjBHO2vQjxbO8t+wKjFwgFriBujg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ZaxDs7PQ;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27213606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:38:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27213606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ZaxDs7PQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=6u
	TUl1kPctWCcpeWnwm9up25qvO4y/2gtQ5gfiQZtlo=; b=ZaxDs7PQEnlu09CePD
	quXjduRvc8DDuvVSwqxfP8lEZ5OZNjC4yVPd479ayoipuIdofTKrmYAkMgUoSyvb
	Hm19QO75d5mYoHC+G5yyI6z8MFb587/PD4A79+LKyqOUA7DMtF29xhlFbtAxZRhk
	116oM4IFSL49GX5IBojkgO8yI=
Received: from localhost.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgCHXJj0bQ1r1achJA--.10708S2;
	Mon, 30 Nov 2026 20:37:09 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: neil.armstrong@linaro.org
Cc: jesszhan0024@gmail.com,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] drm/panel: chipone-icna35xx: select the DSC helper
Date: Mon, 30 Nov 2026 20:37:07 +0800
Message-ID: <20261130123707.73098-1-hppiscas@163.com>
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
X-CM-TRANSID:QCgvCgCHXJj0bQ1r1achJA--.10708S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7tFyUCFyxGrWfKFW5Aw15CFg_yoW8Gr1kpa
	93GFy2yFy8JFWxtay7u3WfWFWfCws3tFWIqFs8Gwnruay5ZFWjy39Ykay3tFy5Arn7AFy2
	q3Z5G3ZrXa48ArUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRJCzLUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7RW2f2sNbfVYJwAA3w

The ICNA35XX panel initialization sequences call
drm_dsc_pps_payload_pack(), but DRM_PANEL_CHIPONE_ICNA35XX selects
only DRM_DISPLAY_HELPER, not its DSC component. The panel fails to
link if no other driver enables the DSC helper.

Select DRM_DISPLAY_DSC_HELPER in addition to the existing display
helper.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: f747473a838e ("drm/panel: Add panel driver for Chipone ICNA35XX based panels")
Link: https://www.mail-archive.com/dri-devel@lists.freedesktop.org/msg611517.html
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/gpu/drm/panel/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/panel/Kconfig b/drivers/gpu/drm/panel/Kconfig
index 7a520b4..4be87f2 100644
--- a/drivers/gpu/drm/panel/Kconfig
+++ b/drivers/gpu/drm/panel/Kconfig
@@ -122,6 +122,7 @@ config DRM_PANEL_CHIPONE_ICNA35XX
 	depends on DRM_MIPI_DSI
 	depends on BACKLIGHT_CLASS_DEVICE
 	select DRM_DISPLAY_HELPER
+	select DRM_DISPLAY_DSC_HELPER
 	help
 	  Say Y here if you want to enable support for the panels built
 	  around the Chipone ICNA3512 and ICNA3520 display controllers,

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

