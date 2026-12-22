Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797924083;
	b=2Vr9XUhJS5zSUMEVC1lzligTsrvCwq91oK+FyNFNS+hZb0AF5HscMHDbHyGlieAF99Ko
	 sykX9S63BIOWp+7qSOeJ+pNb8d5TVxXlbvbjdrLZalPIgW7LBcEKRL0reIXVT2RaX0eg0
	 QtBUUyIe3nQWn2n0okj96NhUNudcnL4+0+HwaTCYjs1Qrwg7zCML8Emrn0RHnYY0enOTC
	 tawl/8tEYFwLjgrqkpiPNJT3v7i4sWAjLV146H8NhXzBoJaO0jzI7McKJXct4zW95z1Pg
	 tcWQ0lV1mG2oepKobEd4qXq7wqQtgKYtCIoxcc/DjAVOVsnWJthDJ5lytpEFw3j2QlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797924083;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WoqGzOhIkLwHjkyH8ZDBhzk0Idsw0uoRDkS5Bmqk+/U=;
	b=pUMXPXLqswGulexzBe+aGpSGiyM66kiY7MUwxNM6xnD95GdzcLYcDp6PCyvNthgw5i++
	 qV1X8rcWYW/m2f9EJdYkngwC/z8oJrUNW4uDq/h+HZ+1005562uNknNZYlqruvmMnPf1g
	 h+nMcdpcFteYQM6goCZZSt/SP8VSmljW+/meWUHBV2kswm5xwUncuq5XZA6pO5avontqe
	 ViIvdr1GKpFuYpNy+t3bspyyP1ICAgMIy9ixSRucFJMMbj0+XXiuzDqNdt/g7ZT3AxaBg
	 ixg2NMVhSKCpMZwP6RKoYe8SLq0Rf0eXGvQ755SCMGDuwrX16hSYCTgyxww/sKk7Fbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E8C2606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 07:21:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E8C2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 45d20014fdd811f19a56ed5b684f684d-20261222
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:3034b34f-6354-4fca-b186-8fb54e556f15,IP:0,U
	RL:0,TC:0,Content:0,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:25
X-CID-META: VersionHash:7db8b62,CLOUDID:3ab6824a31fb44d6c9780605c1951345,BulkI
	D:nil,BulkQuantity:0,SF:102|850|865|898,TC:nil,Content:0|15|50|99,EDM:5,IP
	:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,
	LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 45d20014fdd811f19a56ed5b684f684d-20261222
X-User: yanglinlin@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <yanglinlin@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1591328364; Tue, 22 Dec 2026 15:21:15 +0800
From: Linlin Yang <yanglinlin@kylinos.cn>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Simona Vetter <simona@ffwll.ch>,
	David Airlie <airlied@gmail.com>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Douglas Anderson <dianders@chromium.org>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Linlin Yang <yanglinlin@kylinos.cn>
Subject: [PATCH v2 0/4] drm/panel: Use mipi_dsi_*_multi() in four panel drivers
Date: Tue, 22 Dec 2026 15:21:03 +0800
Message-Id: <20261222072107.436570-1-yanglinlin@kylinos.cn>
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

Changes in v2:
- 4/4: Drop the s6e63j0x03_dcs_write_seq() wrapper, the
  s6e63j0x03_dcs_write_seq_static() macro and the
  s6e63j0x03_enable_lv2_command() helper in favour of
  mipi_dsi_dcs_write_buffer_multi(), mipi_dsi_dcs_write_seq_multi()
  and samsung_dsi_test_key_on_lvl2() from panel-samsung-dsi.h, as
  suggested in review feedback on v1. No other patches changed.

Linlin Yang (4):
  drm/panel: innolux-p079zca: Use mipi_dsi_*_multi() functions
  drm/panel: boe-himax8279d: Use mipi_dsi_*_multi() functions
  drm/panel: khadas-ts050: Use mipi_dsi_*_multi() functions
  drm/panel: samsung-s6e63j0x03: Use mipi_dsi_*_multi() functions

 drivers/gpu/drm/panel/panel-boe-himax8279d.c  |  80 +++----
 drivers/gpu/drm/panel/panel-innolux-p079zca.c |  36 ++--
 drivers/gpu/drm/panel/panel-khadas-ts050.c    |  65 +++---
 .../gpu/drm/panel/panel-samsung-s6e63j0x03.c  | 200 ++++++------------
 4 files changed, 137 insertions(+), 244 deletions(-)


base-commit: c912c0c963de8cfd561de2f7711a06eb3a623f6c
-- 
2.25.1

