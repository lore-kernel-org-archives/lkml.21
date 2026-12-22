Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797922665;
	b=oE+l2B9iIFsnU9ThuS21ihgzhwE9OVZ8/rTwONS1r0l02Wf4FnmiqUpBir0fgp4Df2Be
	 UbeJxYWvdFDNl9w106KXGl2ToWSd9MB04vYQ1rv34pyWrZZd1wx0J0N/7Wxm84g1lHQHj
	 CRl1lmLzm7vRTCKSovPgU0qP2yAgJ/DeaDG9255XVy79V6GKLHC/+F67Ft7EFyyQfcIWl
	 eoC3pLK7ZoAfujM4/jnMGT6rawJz8hZb+yRe/wuvGvkNZqfD5Zgyh/FZQh+OmaVXrPDjG
	 ZA3zE0KIAe4SYnGMz9HhxmzsPOLTvPfgMqhGxCcN3n0O9siJh/r6FaB03I970P1b0Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797922665;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OotUAnZpXDgPF8d3a8rslcAoVWpuTlYZrm1/UCH1zBU=;
	b=LbbREk1kIrIhkezad5GYYSf/to3uDGR5sVz1b6fJy0Q8wzXal7mrWayDpuWDAY7mhhSc
	 24BC0Ofp7uLqB7zgKt7cYaFkSdvPZAiivDVnjgi3O/wKbbMfEyTwuXphV9noJQsHwch6q
	 gYymqq9UUZavb98Ri6aeuXfu55GJbFRyDgqA0f8bm/RN+1LFHLvoRyONly8/NhaokpUQm
	 m9baEUzF5o8Dgup+anPWqK3HpPcuARaerokAjfPbNnqg9ATjY2FNs+27MTlyl5D0LB8tC
	 YsVouClS6fxrMzN8IJiW1T8qNA3aVWPl2W7VhwQsXWpDFo0bY2E1LGBJH6+g4dFPzlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE286606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:57:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE286606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: fa3418a2fdd411f19a56ed5b684f684d-20261222
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:7efdca60-e33c-416b-926e-3ee1acb967ac,IP:0,U
	RL:0,TC:0,Content:0,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:25
X-CID-META: VersionHash:7db8b62,CLOUDID:246d4d0dbf39dbc225c859700a5c3baf,BulkI
	D:nil,BulkQuantity:0,SF:102|850|865|898,TC:nil,Content:0|15|50|99,EDM:5,IP
	:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,
	LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: fa3418a2fdd411f19a56ed5b684f684d-20261222
X-User: yanglinlin@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <yanglinlin@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1942485870; Tue, 22 Dec 2026 14:57:39 +0800
From: Linlin Yang <yanglinlin@kylinos.cn>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Simona Vetter <simona@ffwll.ch>,
	David Airlie <airlied@gmail.com>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Jerry Han <hanxu5@huaqin.corp-partner.google.com>,
	Douglas Anderson <dianders@chromium.org>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Linlin Yang <yanglinlin@kylinos.cn>
Subject: [PATCH 0/4] drm/panel: Use mipi_dsi_*_multi() in four panel drivers
Date: Tue, 22 Dec 2026 14:57:17 +0800
Message-Id: <20261222065721.401338-1-yanglinlin@kylinos.cn>
X-Mailer: git-send-email 2.25.1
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

This series converts four panel drivers to the MIPI DSI multi-context
helpers, as suggested in Documentation/gpu/todo.rst.

The deprecated calls converted per driver:

  innolux-p079zca      4 (set_display_off, enter/exit_sleep_mode,
                          set_display_on)
  boe-himax8279d      7 (write_buffer init table, set_display_off,
                          enter/exit_sleep_mode, set_display_on)
  khadas-ts050        10 (dcs_write init commands, exit_sleep_mode,
                          set_tear_on, set_display_on)
  samsung-s6e63j0x03   9 (write_buffer wrapper, set_display_off,
                          enter/exit_sleep_mode, set_column_address,
                          set_page_address, set_display_brightness,
                          set_tear_on, set_display_on)

Each patch preserves the command sequences and transaction
boundaries of the original code. The error handling follows the
accum_err model: the first failed command stops subsequent
transfers and its error is propagated through the existing cleanup
paths, instead of checking each return value separately. Where the
original code attempted a second command after the first one
failed, accum_err is cleared between the commands to preserve that
behavior.

The innolux-p079zca unprepare() path now always completes its
power-off sequence instead of returning early when ENTER_SLEEP_MODE
fails; the per-patch commit messages describe this in detail.

The _multi helpers log command failures, so the per-call dev_err()
messages are dropped.

None of the four panels has been tested on hardware.

Build tested with W=1 on arm64; checkpatch reports no errors or
warnings for all patches.

Linlin Yang (4):
  drm/panel: innolux-p079zca: Use mipi_dsi_*_multi() functions
  drm/panel: boe-himax8279d: Use mipi_dsi_*_multi() functions
  drm/panel: khadas-ts050: Use mipi_dsi_*_multi() functions
  drm/panel: samsung-s6e63j0x03: Use mipi_dsi_*_multi() functions

 drivers/gpu/drm/panel/panel-boe-himax8279d.c  |  80 +++----
 drivers/gpu/drm/panel/panel-innolux-p079zca.c |  36 ++--
 drivers/gpu/drm/panel/panel-khadas-ts050.c    |  65 +++---
 .../gpu/drm/panel/panel-samsung-s6e63j0x03.c  | 198 +++++++-----------
 4 files changed, 144 insertions(+), 235 deletions(-)


base-commit: c912c0c963de8cfd561de2f7711a06eb3a623f6c
-- 
2.25.1

