Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796001356;
	b=ifAyx++UcoLaL8t/ZugEsKHsbaeJ/a44Mqn6WRcjvJ4Zx9d6HRlOIauPlKis1aIXtU4V
	 PgYoqJZtLh6lMLa27Lb05d/OnwHNdFiGFFqSviq2Mjn7MYsya9vp/1dd8yun15gxXEGaf
	 Wh0vedOmEaHe64pgl2rvSrPn6909DxUi7GQDI++C3lpEXD64HKFZBl6ygEY0fQMp32QNG
	 mMgH8UKv5Q1jADGSnx6QbaC03d4DQ9QsmUK0/XhSpCnUZKb/cp2BdFI8/NRCkFE5q1Ot0
	 uhW4mIOiF7T/5qO81h0ju/bJqAn5CmtpmkWFbgbH6HOdOoMy9kosEReJYlrsgi9Mc3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796001356;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Content-Language:To:Cc:From:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=eCDq34UWRq5yMG/YJ5RLxXvm6+OyxV4iKhh7PosdyLg=;
	b=okWuQIBoUMOxk4MrMMRBuvWmlxcSnN45EfdtRc/mRW/UTojNbBKJc+YhD+OrpltFg4kq
	 ltZ4PNjIH0arRYiaiBE5IWTjHTmLlay+TPDMR8dWTlnjOiiRPW8s58MTEQ/ExpaKtDz0b
	 xmN3L5q25/1/I/98q7F+jkEcDnVnIWQ8YsUmGF+hyr7i3OrwRKrI8J1bJ1K+oyfjkOk2E
	 OSet18SXiID4dZMd20BvwLAkd59eOrcxKg5U0ta0RynpDlR6+//MdsDmT8kE18sk7UFon
	 GOjDx772LwO805sywmkvo+dnroFpvEX0Ypc8jZbbepHI73+MLnB3fDu9fF6E1wLUSsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KojKV+TO;
	arc=none smtp.remote-ip=74.125.225.64
Received: from mail-wr2-f0.google.com (mail-wr2-f0.google.com [74.125.225.64])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0247A606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 01:15:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0247A606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KojKV+TO
Received: by mail-wr2-f0.google.com with SMTP id ffacd0b85a97d-4a435d8cdaaso2183804f8f.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 17:15:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796001354; x=1796606154; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=eCDq34UWRq5yMG/YJ5RLxXvm6+OyxV4iKhh7PosdyLg=;
        b=KojKV+TO1ouN0+f9pbzoGv4vQ+yLyGdUiZ+8lTjcYVk0abNR2YkNsWbMHz6V4rhJ1c
         kSRY1bbcEutvD1IjlAbB2N58nsosDDYM5f8t0XadcMUHyRics8jZYkuayA7CXrXXYs+1
         O2xGtPHx1+uMehRCzcdyULABW7k33xDhJRs3GG3fgfvJIvxyfCVGHHBjar6RzX9PUtCV
         zqiOCwbMrGLuGNdmpkIb2lu3ln3wvMKQC62zYanb2IDAsdgSAH7Dbq8+1F5BndUzUiIa
         qRumIwMhLYpSK/fmRtKlahUnvrAfzkmmozmg7ZZniBzErl4d9mufd7JxfRPtA6QhDa/h
         tLVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796001354; x=1796606154;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eCDq34UWRq5yMG/YJ5RLxXvm6+OyxV4iKhh7PosdyLg=;
        b=KJFtBHLS9z2zkCI/wipeaLS8/kA/xgTO7HJakfV/U5LUHcrReKxpbpaRXPnGDrDkm6
         MqUBpZy1z++SbHy1b+AfVKGwfL6UJR33z/jX20/SJxmo+3LzcpPdVIURxolcrF+hNLb0
         17zYfWOaCB4Ez+9DuSYy09kp+4nx8rNeFFbbe1nCsOpWvR4ZCPNzxFyRZ3e1WPKW1ppK
         xLCZCuJZC7G0dnaS8iATOMD6aVDWlOBT40k62m4UEv+p2lhAYew0L0IPg7o5t8Wx89al
         mvJ8j1JhHFsULBqDkCHx35+Vo2xgbWWQ0DpVKFiIn751BqJc/x1kavXTlSE4b/oz+tms
         I7cA==
X-Forwarded-Encrypted: i=1; AL+hErGmor80+1KMuWHh3uNlCB8N0LhDKBm+6ayDseRMW/4L/9WjOuHgMt/4apeLa28JgH0L+OdhfKjZ3JN4iqY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+xveVQud3mrWlEzJH5WA+vwh0KO0ttpCFDkO8q2F8ZaJrBAfCX
	pycEfLYlk2vnPPlhRID9/qfyhs6dX2ZvNy1ny584K+RE4IMw7G9S9H9LLdPBnkjisMQ=
X-Gm-Gg: AZFdTZdl44QwnQeiGEhHDdIDgcZJHl6USwwc7gSI5Rob2nHWNb6Zj1GSYcpoNbIvVNh
	wcmFa9pbHGrfafLu7XylLyKjVGRjvZuRzviP5S3KPLIW3opk2l2sdnkuop/9D4vfTB0kMg6xjBY
	yWQDm9nWsi3yQ7KP6kHMDTStCevJKWmPcU/V3SqWBXEpvtuihP94V2wLd7glxHfS5mm13OV+Gb/
	9j7AY+4bXWWS8muLxANmvEhXgKMSx95KnCS6H9/zfWNGL25zOgoTR918TH9d5JJ+2u/qzKNwg68
	G9qnbQsyBmAwzYV4gCT6J7jUybGEpkOHNZASQQLLa0pqNuIhGnyz/vpK7w3XvUEKxTkFfsAfaa3
	vMH7RyVwxrUfxTgEQDgeewNw2TbVWE4DjWmy6BglrjzXx8tH4AzEx5Fxosu4cQ7Wfwd4jNL/Qj9
	BfJ9z4hkG5J0sfyvXbIjrjaRVD1DrgO62X3NytfhFJpo7KJFpy7F9nq+5crhUMwsoAtRne7AWOu
	Hkfjmrmy5WIOOgvz2VWqmkZ4sdCLN5e6W9UWT7GT4FPzZ1rbgwWwRjxKjuQgF5SIeDh7G69BsDO
	ZKw6Pi4eL8qqmylc/TOPVj5+AAeio6m/IM4I4g==
X-Received: by 2002:a05:600c:a317:b0:4bb:a5f1:fb56 with SMTP id 5b1f17b1804b1-4bba5f20897mr270841655e9.26.1796001354104;
        Sun, 29 Nov 2026 17:15:54 -0800 (PST)
Received: from [192.168.1.11] ([31.94.68.154])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbb97e5356sm222819555e9.4.2026.11.29.17.15.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 17:15:52 -0800 (PST)
Message-ID: <e6531502-2a60-48bb-b15c-a442b083fa62@gmail.com>
Date: Mon, 30 Nov 2026 01:15:51 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
Cc: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Rodrigo Siqueira <siqueira@igalia.com>,
 Mario Limonciello <mario.limonciello@amd.com>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Richard Lane <richardlanedev@gmail.com>
From: Richard Lane <richardlanedev@gmail.com>
Subject: [PATCH v5 2/3] drm/amd/display: unlock secondary tile on Apple 4K/5K
 iMac panels
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Apple 21.5" 4K (iMac18,2, iMac19,2) and 27" 5K (iMac15,1, iMac17,1,
iMac18,3, Polaris-based iMac19,1) Retina iMacs expose their internal
panel as a 2x1 tiled display over an eDP root link and a secondary DP
link. At boot, the panel TCON operates in single-pipe mode and holds the
secondary DP link's HPD line low until unlocked via DPCD registers.

Enable native tiled detection and link training for DCE < 12 Apple 4K/5K
Retina iMac panels:
- Latch the root eDP link via DPCD 0x4F1 prior to reading its EDID in
  dm_helpers_read_local_edid() on Apple hardware (DCE < 12) so the
  TCON exposes its full DisplayID tile properties even when Apple and
  OpenCore Legacy Patcher (OCLP) EFI folders are absent.
- Point the secondary DP dc_link to the root eDP dc_link
  (apple_imac_peer) during EDID quirk matching on DCE < 12 iMac15,1
  (AE01/02), iMac17,1 (AE05/06), iMac18,3 (AE11/12), iMac18,2/19,2
  (AE19/1A), and Polaris-based iMac19,1 (AE25/26). Match both single
  and tiled IDs while checking connector_signal == SIGNAL_TYPE_EDP so
  only the root link sets the peer. DCE >= 12 support for Vega-based
  iMac19,1/19,2, iMacPro1,1, and iMac20,x is documented as TODO.
- Latch the secondary tile via DPCD 0x4F1  on the root eDP link when
  probing the secondary link, allowing the secondary link to read its
  EDID and populate DRM's DisplayID tile properties (has_tile,
  tile_group, and tile_is_single_monitor).
- Write the 3-byte Boot Camp source table (0x04, 0x1d, 0x03) to DPCD
  0x310 in dpcd_set_source_specific_data() to unlock the secondary tile.
- Unlatch both tiles (0x4F1) and clear DP_SOURCE_TABLE_REVISION (0x310)
  and DP_EDP_CONFIGURATION_SET (0x10A) in amdgpu_dm_apple_imac_unlatch()
  during dm_suspend() so the TCON returns to single-pipe mode for the
  EFI boot screen across reboots.

Signed-off-by: Richard Lane <richardlanedev@gmail.com>
---
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c | 19 ++++++++++
 .../amd/display/amdgpu_dm/amdgpu_dm_helpers.c | 35 +++++++++++++++++++
 drivers/gpu/drm/amd/display/dc/dc.h           |  1 +
 .../drm/amd/display/dc/link/link_detection.c  |  5 +++
 .../dc/link/protocols/link_dp_capability.c    |  4 +++
 5 files changed, 64 insertions(+)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
index 3d2201285888..6275a585593c 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
@@ -1610,6 +1610,23 @@ STATIC_IFN_KUNIT void dm_destroy_cached_state(struct amdgpu_device *adev)
 }
 EXPORT_IF_KUNIT(dm_destroy_cached_state);
 
+static void amdgpu_dm_apple_imac_unlatch(struct dc *dc)
+{
+	const u8 zeros[3] = { 0 };
+
+	for (int i = 0; i < dc->link_count; i++) {
+		struct dc_link *link = dc->links[i];
+
+		if (link->apple_imac_peer) {
+			core_link_write_dpcd(link, DP_SOURCE_TABLE_REVISION, zeros, 3);
+			core_link_write_dpcd(link, DP_EDP_CONFIGURATION_SET, zeros, 1);
+			core_link_write_dpcd(link, 0x4F1, zeros, 1);
+			core_link_write_dpcd(link->apple_imac_peer, 0x4F1, zeros, 1);
+			break;
+		}
+	}
+}
+
 static int dm_suspend(struct amdgpu_ip_block *ip_block)
 {
 	struct amdgpu_device *adev = ip_block->adev;
@@ -1677,6 +1694,8 @@ static int dm_suspend(struct amdgpu_ip_block *ip_block)
 
 	amdgpu_dm_hpd_rx_irq_work_suspend(dm);
 
+	amdgpu_dm_apple_imac_unlatch(dm->dc);
+
 	dc_set_power_state(dm->dc, DC_ACPI_CM_POWER_STATE_D3);
 
 	if (dm->dc->caps.ips_support && adev->in_s0ix)
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
index 6192c0f6086d..0863628c9d67 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
@@ -29,6 +29,7 @@
 #include <linux/string.h>
 #include <linux/acpi.h>
 #include <linux/i2c.h>
+#include <linux/dmi.h>
 
 #include <drm/drm_atomic.h>
 #include <drm/drm_probe_helper.h>
@@ -173,6 +174,31 @@ STATIC_IFN_KUNIT void apply_edid_quirks(struct dc_link *link, struct edid *edid,
 		drm_dbg_driver(dev, "Force FreeSync min to 60 Hz on panel id %X\n", panel_id);
 		edid_caps->panel_patch.force_freesync_min_hz = 60;
 		break;
+	/*
+	 * Workaround for Apple 21.5" 4K and 27" 5K iMac 2x1 tiled panels
+	 * (eDP root + secondary DP). Point secondary->apple_imac_peer to root
+	 * so detection/suspend can latch/unlatch the TCON via DPCD; match both
+	 * single/tiled IDs and gate on eDP so only root sets the peer.
+	 * IDs (Single/Tiled): iMac15,1 (AE01/02), iMac17,1 (AE05/06),
+	 * iMac18,3 (AE11/12), iMac18,2/19,2 (AE19/1A), iMac19,1 (AE25/26);
+	 * TODO (DCE >= 12): iMac19,1/19,2 Vega, iMacPro1,1 (AE1D/1E),
+	 * iMac20,x (AE31/32, AE35/36).
+	 */
+	case drm_edid_encode_panel_id('A', 'P', 'P', 0xAE01):
+	case drm_edid_encode_panel_id('A', 'P', 'P', 0xAE02):
+	case drm_edid_encode_panel_id('A', 'P', 'P', 0xAE05):
+	case drm_edid_encode_panel_id('A', 'P', 'P', 0xAE06):
+	case drm_edid_encode_panel_id('A', 'P', 'P', 0xAE11):
+	case drm_edid_encode_panel_id('A', 'P', 'P', 0xAE12):
+	case drm_edid_encode_panel_id('A', 'P', 'P', 0xAE19):
+	case drm_edid_encode_panel_id('A', 'P', 'P', 0xAE1A):
+	case drm_edid_encode_panel_id('A', 'P', 'P', 0xAE25):
+	case drm_edid_encode_panel_id('A', 'P', 'P', 0xAE26):
+		if (link->connector_signal == SIGNAL_TYPE_EDP &&
+		    link->ctx->dce_version < DCE_VERSION_12_0 &&
+		    (link->link_index ^ 1) < link->dc->link_count)
+			link->dc->links[link->link_index ^ 1]->apple_imac_peer = link;
+		break;
 	default:
 		return;
 	}
@@ -1299,6 +1325,15 @@ enum dc_edid_status dm_helpers_read_local_edid(
 	if (link->dc->hwss.prepare_ddc)
 		link->dc->hwss.prepare_ddc(link);
 
+	if (link->connector_signal == SIGNAL_TYPE_EDP &&
+	    link->ctx->dce_version < DCE_VERSION_12_0 &&
+	    dmi_match(DMI_SYS_VENDOR, "Apple Inc.")) {
+		const char *product = dmi_get_system_info(DMI_PRODUCT_NAME);
+
+		if (product && str_has_prefix(product, "iMac"))
+			dm_helpers_dp_write_dpcd(ctx, link, 0x4F1, &(const uint8_t){1}, 1);
+	}
+
 	dm_helpers_wait_for_edid_ready(link, ddc);
 
 	/* some dongles read edid incorrectly the first time,
diff --git a/drivers/gpu/drm/amd/display/dc/dc.h b/drivers/gpu/drm/amd/display/dc/dc.h
index 8471dcfe24fd..bd3857267331 100644
--- a/drivers/gpu/drm/amd/display/dc/dc.h
+++ b/drivers/gpu/drm/amd/display/dc/dc.h
@@ -2018,6 +2018,7 @@ struct dc_scratch_space {
 	bool skip_implict_edp_power_control;
 	bool forced_psr_active;
 	enum backlight_control_type backlight_control_type;
+	struct dc_link *apple_imac_peer;
 };
 
 struct dc {
diff --git a/drivers/gpu/drm/amd/display/dc/link/link_detection.c b/drivers/gpu/drm/amd/display/dc/link/link_detection.c
index 5b257f003f13..e89664b97419 100644
--- a/drivers/gpu/drm/amd/display/dc/link/link_detection.c
+++ b/drivers/gpu/drm/amd/display/dc/link/link_detection.c
@@ -1651,6 +1651,11 @@ bool link_detect_connection_type(struct dc_link *link, enum dc_connection_type *
 		}
 	}
 
+	if (*type == dc_connection_none && link->apple_imac_peer) {
+		core_link_write_dpcd(link->apple_imac_peer, 0x4F1, &(const uint8_t){1}, 1);
+		*type = dc_connection_single;
+	}
+
 	return true;
 }
 
diff --git a/drivers/gpu/drm/amd/display/dc/link/protocols/link_dp_capability.c b/drivers/gpu/drm/amd/display/dc/link/protocols/link_dp_capability.c
index c487c5b87dfd..74954702c5a9 100644
--- a/drivers/gpu/drm/amd/display/dc/link/protocols/link_dp_capability.c
+++ b/drivers/gpu/drm/amd/display/dc/link/protocols/link_dp_capability.c
@@ -1496,6 +1496,10 @@ void dpcd_set_source_specific_data(struct dc_link *link)
 				link->dc->vendor_signature.data.raw,
 				sizeof(link->dc->vendor_signature.data.raw));
 	}
+
+	if (link->apple_imac_peer)
+		core_link_write_dpcd(link, DP_SOURCE_TABLE_REVISION,
+				     (const uint8_t[]){0x04, 0x1d, 0x03}, 3);
 }
 
 void dpcd_write_cable_id_to_dprx(struct dc_link *link)
-- 
2.55.0
