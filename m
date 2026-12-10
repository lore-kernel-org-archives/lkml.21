Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796897179;
	b=RhYncYm4ZvqAKRcp8lYONsKyfVGKJMil3e0HIewHjPIjo4ckktaObaZkJroedRU25jiy
	 0O87u5uvYVKYxGvQdsF5vui4tIgVmxrd20+46y834CpYaKHKZyBHP/EJwGWXjrdAzNSUf
	 Q/52glfBalULXy7ezhXS3YKQ5gKXDjV+NfqQFqYnoYIVjsdIhFcNytvdIacEwxJOOB1AA
	 tDFDKMWn5LCPOfXVJ0dt23H7XjDOppFwVtFi/4giGaTUCp92ErXJ/9yC9jpV3nbbDWAr+
	 7/v4ZglskfUXqhIpMN6bO+1quYwOgKLuIyV8p71VtiFY/G6oYxOeXbmDYpVl53ZnT4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897179;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=c6ilpW/5mh3xjn2JCh4EQUcJwZIAn7lcweRIkpexmVk=;
	b=dMqNaRyIDh5oFcD3DuzmqmZDCOACS6UDj/76J1ZgKhvt/IDjDlwc/uQ5vX0A7ZqZw16x
	 n3PrZbZe0OoXG7/L1XYqOUL89CxBn7xq0ojkC5oez9b1VdmTXfiOZ2i9UK8GFF5MGQ3TJ
	 B7OyaJQXt0OJDDTmoVrNV6padil6r5qn0EmZFTwvyxMq0xtRT7+WBnWcDadTicZcdIIiP
	 +IrM5Ng8K5Tm+V/g2Xx7Nrn8yAdrMYOjenYUHUxyc3NaOmZbbsUmfqkXhUIbJ/SjtMdNz
	 wj+PAadDMby2HCk4UY9r8gAoD7dBvZ4w1EDGmOfvUFDblToU5TpKPRANb5lwgyQljLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JUibCOdD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54EB0606A6B4
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:06:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JUibCOdD
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796897179;
	b=03y5DxWLkNA8aL8MCRqq15k0HRuhstZ/A391veaNiIDzAvgaHULlt/sEK5ujYVDD0Ruo
	 HXDzYveHyOIuLKFGrjx705tMNEo3OgyADcek2AkdGlIgCA2e5ocgRq32NE/F95lwBZ8Yh
	 On13PKKhe7Wc1zfd9c2PLsJWmK49yBt/xIpkZJOX1au5MZ4vZCvWH9QdLHAkcJRv16Nfb
	 nGXKGJ4TE0Ac/7nx7H+nGDJJFivsbH4OjzYEbQ++lLX89h6lYNDk92zvED1e7m+2J3SIK
	 KebokHt6h9VddAkBCKMvZ4Meb8U4xSDnR+eg004QvvJi2F+ws8ptcfvzkHw+O9PYmwQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796897179;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=c6ilpW/5mh3xjn2JCh4EQUcJwZIAn7lcweRIkpexmVk=;
	b=a6COsWjOQO8TCMX50dFB4EHohaXNGNGEa2U1cK8/EFuqepjZmsYvbtpR3XZwezNFtrM1
	 a0aC8/zIQm5bJu+AVfNLEEzlEcU2leP7WiaSw3kSB5DII3je61e0rCghQTd5jdF7YO9Gr
	 BpA5tg6ZUrhdKbUn42Fi9NNz6hwEfLFi8Nw1t/ooh6A2PqhgyhuhkxE2fsiAAoKySYnFk
	 t1UmOW66FWO3H0kcpINO01oDqHLsk1lCMDcoNk+uahdbfXXzzYi69dlWXahMmpzWU3k0q
	 QU/xC2fhW+tb0Xjqyd7uL2GwxxlaE3ZQudT8BjmQ87+bNLeGmrjK/njvUvSjVTgP7Cw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1D6CA1F00A04;
	Thu, 10 Dec 2026 10:06:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796897179;
	bh=c6ilpW/5mh3xjn2JCh4EQUcJwZIAn7lcweRIkpexmVk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=JUibCOdDy6VQmsJcKx9dF2XXKQZMlHEZPH03o6cB+PAwaIm8jDSOS0UaEHR1Ypz8h
	 lydq7fKkbuCm9XH2kKnZxDp3ybS/IW9wBIpm1ULJUbYbU2Z932pIBaBpgZ9duwpwSt
	 RbPZ0LmeiG/v8+oeLQvu+4IuEDSCBzgGFEoZhEL7i2Z2zFG2+r0f2WNOCQOa6a1Ifp
	 7/FtRQiwzspQY9JiIVBHYre90s9tMGDRWb/h/s1LrpgRvt9xbgSnR/VDMNYWMcW39/
	 ZTmVUyk4p4EK0xL5fv/xiJdct7C4ubKvwv3LXWngXSwp76uhspTYxgMtKgANyaf/fs
	 bX9tsSlpHkntg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A168551F16;
	Thu, 10 Dec 2026 10:06:16 +0000 (UTC)
From: Joshua Horne via B4 Relay <devnull+hornejd.etsu.edu@kernel.org>
Date: Thu, 10 Dec 2026 05:05:26 -0500
Subject: [PATCH v4 1/3] drm/amd/pm: show the smu8 overdrive sclk table
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261210-smu8-overdrive-v4-1-24f71f1ad13a@etsu.edu>
References: <20261210-smu8-overdrive-v4-0-24f71f1ad13a@etsu.edu>
In-Reply-To: <20261210-smu8-overdrive-v4-0-24f71f1ad13a@etsu.edu>
To: Alex Deucher <alexander.deucher@amd.com>, 
 Kenneth Feng <kenneth.feng@amd.com>
Cc: =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 =?utf-8?q?Timur_Krist=C3=B3f?= <timur.kristof@gmail.com>, 
 Lijo Lazar <lijo.lazar@amd.com>, amd-gfx@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Joshua Horne <hornejd@etsu.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796897175; l=6187;
 i=hornejd@etsu.edu; s=20261109; h=from:subject:message-id;
 bh=SsyTgyXY4qPVbmFmjCIZjmDd/tVts1rUm8m2ck1YIng=;
 b=WzBS+3cgcvXlv9V28LivMPTI+9ujfXsE/4x5Kxf8zRxcRMKpU74Hvgo57M60bBtAznmzaU8xf
 Vyw45cNl8yECNgEcA9MvdxExBKxFnkagjWm4QPxFK24Xrt5nnWDTZEP
X-Developer-Key: i=hornejd@etsu.edu; a=ed25519;
 pk=HNOtiwerBbrJhfhzLHLxj3GDsUH9udRXflqnaI8sQmQ=
X-Endpoint-Received: by B4 Relay for hornejd@etsu.edu/20261109 with
 auth_id=1469
X-Original-From: Joshua Horne <hornejd@etsu.edu>
Reply-To: hornejd@etsu.edu
Content-Transfer-Encoding: 7bit

From: Joshua Horne <hornejd@etsu.edu>

Carrizo and Stoney upload up to eight graphics DPM levels to the SMU,
each with an engine clock and two voltages from the VBIOS dependency
tables: GfxVid for the graphics (VDDGFX) rail, and GnbVid.

Prepare overdrive support for them in the pp_od_clk_voltage format of
smu7: keep the VBIOS levels and the user's edits in struct
phm_odn_clock_levels as smu7 does, and print the edits as OD_SCLK and
the allowed ranges as OD_RANGE. Only the levels that the SMU enables
(PPSMC_MSG_GetMaxSclkLevel) are used, as the VBIOS table can list
more levels than the SMU enables.

The engine clock may range from the lowest level up to the overdrive
limit of the VBIOS. Without a limit, the highest enabled level is used,
so only underclocking is possible, as smu7 and vega10 do since
commit 46defdd6fff7 ("drm/amd/pp: Allow underclocking when od table is
empty in vbios"). The voltage is limited to the range the VBIOS uses
for these levels and kept in mV as on smu7 and vega10, converted from
the VID with convert_to_vddc().

The levels are read after the first upload of the clock table to the
SMU, where the existing code first asks for the enabled levels, and
only once, so that a resume keeps the user's settings as on smu7 and
vega10.

Signed-off-by: Joshua Horne <hornejd@etsu.edu>
---
 .../gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c    | 71 +++++++++++++++++++++-
 .../gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.h    |  7 +++
 2 files changed, 77 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c b/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c
index 5a3f697a37a2..15a820b1e6b7 100644
--- a/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c
+++ b/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c
@@ -862,6 +862,51 @@ static int smu8_set_power_state_tasks(struct pp_hwmgr *hwmgr, const void *input)
 }
 
 
+static void smu8_init_od_settings(struct pp_hwmgr *hwmgr)
+{
+	struct smu8_hwmgr *data = hwmgr->backend;
+	struct phm_clock_voltage_dependency_table *vddc_table =
+				hwmgr->dyn_state.vddc_dependency_on_sclk;
+	struct phm_clock_voltage_dependency_table *vdd_gfx_table =
+				hwmgr->dyn_state.vdd_gfx_dependency_on_sclk;
+	struct phm_odn_clock_levels *od = &data->od_default_sclk;
+	struct amdgpu_device *adev = hwmgr->adev;
+	uint32_t i, mv;
+
+	/* on resume, keep the user's settings */
+	if (od->num_of_pl)
+		return;
+
+	if (!vddc_table || !vdd_gfx_table || !vddc_table->count ||
+	    vddc_table->count > ARRAY_SIZE(od->entries) ||
+	    vdd_gfx_table->count != vddc_table->count) {
+		dev_info(adev->dev,
+			 "OverDrive not supported by the sclk tables\n");
+		hwmgr->od_enabled = false;
+		return;
+	}
+
+	/* the VBIOS table can list more levels than the SMU enables */
+	od->num_of_pl = min(vddc_table->count, smu8_get_max_sclk_level(hwmgr));
+	data->od_min_vddc = U32_MAX;
+	data->od_max_vddc = 0;
+	for (i = 0; i < od->num_of_pl; i++) {
+		mv = convert_to_vddc((uint8_t)vdd_gfx_table->entries[i].v);
+		od->entries[i].clock = vddc_table->entries[i].clk;
+		od->entries[i].vddc = mv;
+		od->entries[i].enabled = true;
+		data->od_min_vddc = min(data->od_min_vddc, mv);
+		data->od_max_vddc = max(data->od_max_vddc, mv);
+	}
+
+	/* without an overdrive limit in the VBIOS, only allow underclocking */
+	if (!hwmgr->platform_descriptor.overdriveLimit.engineClock)
+		hwmgr->platform_descriptor.overdriveLimit.engineClock =
+			od->entries[od->num_of_pl - 1].clock;
+
+	data->od_edit_sclk = *od;
+}
+
 static int smu8_setup_asic_task(struct pp_hwmgr *hwmgr)
 {
 	int ret;
@@ -869,6 +914,8 @@ static int smu8_setup_asic_task(struct pp_hwmgr *hwmgr)
 	ret = smu8_upload_pptable_to_smu(hwmgr);
 	if (ret)
 		return ret;
+	if (hwmgr->od_enabled)
+		smu8_init_od_settings(hwmgr);
 	ret = smu8_init_sclk_limit(hwmgr);
 	if (ret)
 		return ret;
@@ -1518,7 +1565,8 @@ static int smu8_emit_clock_levels(struct pp_hwmgr *hwmgr,
 	struct smu8_hwmgr *data = hwmgr->backend;
 	struct phm_clock_voltage_dependency_table *sclk_table =
 			hwmgr->dyn_state.vddc_dependency_on_sclk;
-	uint32_t i, now;
+	const struct phm_odn_clock_levels *od = &data->od_edit_sclk;
+	uint32_t i, now, clk;
 	int size = *offset;
 
 	switch (type) {
@@ -1549,6 +1597,27 @@ static int smu8_emit_clock_levels(struct pp_hwmgr *hwmgr,
 				(SMU8_NUM_NBPMEMORYCLOCK - i == now) ? "*" :
 								       "");
 		break;
+	case OD_SCLK:
+		if (!hwmgr->od_enabled)
+			break;
+		size += sysfs_emit_at(buf, size, "%s:\n", "OD_SCLK");
+		for (i = 0; i < od->num_of_pl; i++)
+			size += sysfs_emit_at(buf, size, "%u: %10uMHz %10umV\n",
+					      i, od->entries[i].clock / 100,
+					      od->entries[i].vddc);
+		break;
+	case OD_RANGE:
+		if (!hwmgr->od_enabled)
+			break;
+		size += sysfs_emit_at(buf, size, "%s:\n", "OD_RANGE");
+		clk = data->od_default_sclk.entries[0].clock;
+		size += sysfs_emit_at(buf, size, "SCLK: %7uMHz", clk / 100);
+		clk = hwmgr->platform_descriptor.overdriveLimit.engineClock;
+		size += sysfs_emit_at(buf, size, " %10uMHz\n", clk / 100);
+		/* VDDC is the graphics (VDDGFX) rail of these APUs */
+		size += sysfs_emit_at(buf, size, "VDDC: %7umV %11umV\n",
+				      data->od_min_vddc, data->od_max_vddc);
+		break;
 	default:
 		break;
 	}
diff --git a/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.h b/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.h
index 05a06083e1b8..490fcc352a8f 100644
--- a/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.h
+++ b/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.h
@@ -25,6 +25,7 @@
 #define _SMU8_HWMGR_H_
 
 #include "cgs_common.h"
+#include "hardwaremanager.h"
 #include "ppatomctrl.h"
 
 #define SMU8_NUM_NBPSTATES               4
@@ -306,6 +307,12 @@ struct smu8_hwmgr {
 
 	uint32_t max_sclk_level;
 	uint32_t num_of_clk_entries;
+
+	/* overdrive: the VBIOS levels, the user's edits, the VDDGFX range */
+	struct phm_odn_clock_levels od_default_sclk;
+	struct phm_odn_clock_levels od_edit_sclk;
+	uint32_t od_min_vddc;		/* in mV */
+	uint32_t od_max_vddc;		/* in mV */
 };
 
 #endif /* _SMU8_HWMGR_H_ */

-- 
2.56.1


