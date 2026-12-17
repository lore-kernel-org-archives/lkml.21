Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536328;
	b=PO/xzOUqn+PnXqoD28jjOOzjryTjOhGMk5KrNlN5QL80/RUsvUAAC/FGHwCpW/C24agK
	 YUvwrFbX/Eb+Zi53fIqA9K/Wsr7EB0n7XH9/vJjC8DIc1jwqrthk0u32PdFaxTPtqvh5K
	 0kPn6Z3lFyrGs50CEO23pHuny6xr6ZZLZ8xfgulygvItohI4y24RZbMzL8ywRtgE5Idgb
	 okqOJ8Ld3rjyZ1kCy4y8xZqViITLzx0FgKh2SYG0Ye3+KqC70m5OFZCkhu9NZLEF4Non8
	 hmYh55RMGrF12Se2536vE9P7Zs9mjrdBsQqYOPFzl1CN0FBck6pj8Um8Ajfz5Y3BzEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536328;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Qr0OuEP8+l5MuIUl2oyZBeBogcXtMz8W4HCe8Blh6ew=;
	b=rXXDFnuYTkuAXzB8HNVSJXpuuMNgnjtdf+DPc1ZcaCawIHE+uDYTerhuJFIORCFzcnoQ
	 MP+IDcV0eqlZ76PDmLT7gxoADvb6LdUVpPXXz/PZWpJnGcmX98uO7GqSF/hlgycUBUrKA
	 Weyue+tloRGiuSMzgQ5xMHQrXEHITO6iLyj3FCLf7t1SkpoprscgAbbj5s1LTOmAFl8RF
	 C7PYikt6yv5NQ+vjFUuXsfeDB3heQXUsrZ74Ag0BP7QiCQt7XGU+tu3ooG1FY8seuvsD3
	 kaMgX/ZJUCfyYKWssd0sm10R/kedMyld4vkzC5LE5oNp/Edbl3PvO2nuUbYgyreg/8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XRsgTyq2;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 714E2606A682
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:38:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 714E2606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XRsgTyq2
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c526cd606f0so183711166b.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:38:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797536326; x=1798141126; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Qr0OuEP8+l5MuIUl2oyZBeBogcXtMz8W4HCe8Blh6ew=;
        b=XRsgTyq2kNR9uS/vshtPeYb/U/702S2gLdFEApKKBbjdunaXwGclq+e2MRJ9zgoru6
         tlGeobqLE+U7mpBC21QPTsEwiFTRRlOJwdZef2TvmOUrKvoYYPPH1UcKlj6UbE8nEmS1
         Cs3ihdQixTVnJsmbVz2OnlyzkJ4h0QYvzbh79BLBBoly7DXUaUTDIVqvOcPLOuPyRSKH
         Mku1y4nEMYZqfD3Xesx6h9n89l9KUSZ4m+ZJa58uLpeK+tD03EGON6SDQiHmXQZWuOaq
         h4Fs0tj/3SgG/FqApahjituwqCkZdBXHSeUuyJteYe4BrG743qmHy5ZDnjRVtiIXR0fd
         2Hzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797536326; x=1798141126;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qr0OuEP8+l5MuIUl2oyZBeBogcXtMz8W4HCe8Blh6ew=;
        b=uZFHRFfLVrEixZ2GIcMuA4kKp15UVCufOITP39L4wCU4KL21jpQlmxkrAZM4ozmVz6
         mKLAbP/3y3I23f26pQXVyW9+WFh/SSaWXI/yI6Y7gB2vnHnvXJY3YVyA8CEXhM6ISFLj
         a39wRDSicaDWHduBD3QyxckcpUYzNvi3xWqPYagw2m0Q3ga0PosrpMWyExMekw2eeNsI
         5fFHaj9J9cF1OEoZqd6W7zcRZp//prxknGY06dP8vQ+G1SKL68CZUvcDUoRaL0QvnaDk
         LVybpDb4EwkQRUFI834J71WvuwetxP/NLGLvozjZvmMsprdoyXWHeU6eCMm1wOJYdAgz
         Sziw==
X-Forwarded-Encrypted: i=1; AL+hErGfDTuvlTfeEaEBBVA14x4FS77WxZzGmDMyc+8YHHreqh6fk8a2tHTTy7cWSin1mPFQssGzjF5ivHcCkVU=@vger.kernel.org
X-Gm-Message-State: AB4q+uE5Xb6HAX7ikUYlV1g+PNBA4Z4mDQNGC6cEWg1FyN6M5atZ6PS/
	opGnmLI5P1tY8In/093k51T9Ingw5uS9dYRf3KQDWBcNdAoQ6VodpaJF
X-Gm-Gg: AZFdTZcWRuEvfVDfyjIlHrs/WECftUnkxjnL4oEyRVo+6fQSVq16MoBRH7biZJ6tqzV
	Xb4Qzr6DWh+cSHTEoRA8NRAMWXLWAPH7ibJqxzl8ww4AcJ0JXrxyKcEK5wdqy0PBkeC8FIG6yTP
	Vw7AsVDYchAvZt4UW4DwXw+dKJHnW1xhy8M2RgRuTAak0DW4ScvuyzTyt7LlEyDjIOIoa451ZS5
	Atp0zPY5+CX6yi+PIhdj0fNsSl1NBLIp1q9+eUzQirzPZn8xBGSJKB+UNrJt42w65QZCGI43Fpi
	5Vs+RDipQhWJ5QbA/8QyvEyUuiiyGC7enfAweYLVm5uC8YxFLS7c2NBfZJq5Xf0dO6KQvaUT6+1
	LcjcrrZ5b/zfRAGMGbUNk8Irdt8YrcZOZDBRwG7ZDAbe9pEw1VQo5L0KhzS7flgrFtOlGtO1P50
	mEU0SZ9ck3DP4KqNKKaRwkDXM3EEnzdahSm0OKdkAk3KaW1L+UtuEuk6Tvc5W53DHW9Shr6T/0y
	WG8SrF4oK1Ib0afCamtSbWvRMj65K5ZBclpO8upGuanxR6kJeppuiQ/rISmMBiRrDR6NMTGvrMf
	xOcyrbUtAs8ThZNuc1o49gRnjg2M+1WYofEFwYajXLON3tL5L1JVQ+dkos9Cot3IsXUKn4H8D9V
	ALMU5zbSOGLfU+SgwDCjQDQlKT+MGp2Fq41L11GSg9sC86bKT10I=
X-Received: by 2002:a17:907:2d91:b0:c55:8652:d13b with SMTP id a640c23a62f3a-c56a3525c02mr209872466b.16.1797536325655;
        Thu, 17 Dec 2026 11:38:45 -0800 (PST)
Received: from desktop.home ([46.205.206.71])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cae2f2sm205512066b.9.2026.12.17.11.38.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:38:45 -0800 (PST)
From: =?UTF-8?q?Andrzej=20Pi=C4=85tyszek?= <andrzej.piatyszek@gmail.com>
To: amd-gfx@lists.freedesktop.org
Cc: Harry Wentland <harry.wentland@amd.com>,
	Leo Li <sunpeng.li@amd.com>,
	Rodrigo Siqueira <siqueira@igalia.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Ilya Bakoulin <Ilya.Bakoulin@amd.com>,
	Ivan Lipski <ivan.lipski@amd.com>,
	Alex Hung <alex.hung@amd.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Andrzej=20Pi=C4=85tyszek?= <andrzej.piatyszek@gmail.com>
Subject: [PATCH v2 2/2] drm/amd/display: Check the FRL link again while a Samsung TV wakes up
Date: Thu, 17 Dec 2026 20:38:42 +0100
Message-ID: <20261217193842.1626986-3-andrzej.piatyszek@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217193842.1626986-1-andrzej.piatyszek@gmail.com>
References: <20261217193842.1626986-1-andrzej.piatyszek@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After waking up, a Samsung QE65Q80T (2020) raises HPD but can stay
silent in FRL link training for several seconds. Link verification
lowers the rate after each timeout, so the link ends up at 8 or 6 Gbps
per lane, where 4K 120 Hz needs DSC, or at TMDS, until the next hotplug.

Add a frl_wake_timeout_ms panel patch, 15 s for this TV, and
amdgpu_dm_wait_for_frl_sink(), a helper that runs after dc_link_detect()
on hotplug and at boot. While the link stays below the FRL rate that the
sink advertises, the helper sleeps for 1 s with dc_lock released and
runs dc_link_detect() again. It stops at that rate, when the sink goes
away, when a suspend or a GPU reset starts, or after the timeout. At
boot it waits 3 s at most, because the boot splash waits for the DRM
device. Userspace hears about the sink only after the last check, so it
sets the mode once.

The helper doesn't wait while the sink leaves SCDC silent, as the TV
does in standby: the TV raises HPD again when it wakes up.

KUnit tests cover the panel patch and the helper.

Fixes: cbb8e2044b9e ("drm/amd/display: Add DC link support for FRL")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Andrzej Piątyszek <andrzej.piatyszek@gmail.com>
---
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c | 135 +++++++
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h |   5 +
 .../amd/display/amdgpu_dm/amdgpu_dm_helpers.c |  11 +
 .../drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c |   1 +
 .../amdgpu_dm/tests/amdgpu_dm_helpers_test.c  |  21 ++
 .../display/amdgpu_dm/tests/amdgpu_dm_test.c  | 328 ++++++++++++++++++
 drivers/gpu/drm/amd/display/dc/dc_types.h     |   1 +
 7 files changed, 502 insertions(+)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
index 83eb5a7a1..157cfaaac 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
@@ -89,6 +89,7 @@
 #include <drm/drm_privacy_screen_consumer.h>
 #include <drm/display/drm_dp_mst_helper.h>
 #include <drm/display/drm_hdmi_helper.h>
+#include <drm/display/drm_scdc_helper.h>
 #include <drm/drm_atomic.h>
 #include <drm/drm_atomic_uapi.h>
 #include <drm/drm_atomic_helper.h>
@@ -1944,6 +1945,139 @@ void amdgpu_dm_apply_delay_after_dpcd_poweroff(struct amdgpu_device *adev,
 }
 EXPORT_IF_KUNIT(amdgpu_dm_apply_delay_after_dpcd_poweroff);
 
+/* Pause between two link checks while a sink with frl_wake_timeout_ms is silent */
+#define AMDGPU_DM_FRL_WAKE_RECHECK_MS 1000
+
+/*
+ * Limit for the wait at boot. Until the boot detection is done, the GPU has
+ * no DRM device, so the boot splash and the display manager wait as well.
+ * Plymouth, for example, falls back to text mode after 8 s by default.
+ */
+#define AMDGPU_DM_FRL_WAKE_BOOT_MS 3000
+
+/*
+ * Whether another check could bring the link up to the FRL rate that its sink
+ * advertises. The caller holds dc_lock, because the other links can change
+ * their sinks, and because dc_link_detect() uses the same DDC bus under it.
+ */
+static bool dm_frl_should_wait(const struct dc_link *link)
+{
+	const struct amdgpu_dm_connector *aconnector = link->priv;
+	unsigned int i;
+	u8 version;
+
+	if (!link->local_sink ||
+	    !link->local_sink->edid_caps.panel_patch.frl_wake_timeout_ms ||
+	    link->frl_verified_link_cap.frl_link_rate >=
+	    link->frl_reported_link_cap.frl_link_rate)
+		return false;
+
+	/*
+	 * DC drives FRL on one HDMI link at a time. While another link has an
+	 * FRL sink, DC links this sink without FRL training, so waiting can't
+	 * help.
+	 */
+	for (i = 0; i < link->dc->link_count; i++) {
+		const struct dc_link *other = link->dc->links[i];
+
+		if (other && other != link && other->local_sink &&
+		    dc_is_hdmi_frl_signal(other->local_sink->sink_signal))
+			return false;
+	}
+
+	/*
+	 * A sink in standby can keep HPD high and its EDID readable, but leave
+	 * SCDC silent. DC then reads SCDC sink version 0 and links the sink
+	 * without FRL training as well. The sink can stay in standby for hours,
+	 * so don't wait for it.
+	 */
+	return drm_scdc_readb(&aconnector->i2c->base, SCDC_SINK_VERSION,
+			      &version) == 0 && version;
+}
+
+static bool dm_frl_wait_allowed(struct amdgpu_device *adev)
+{
+	/* A suspend and a GPU reset both wait for the hotplug work to finish */
+	return !adev->in_suspend && !amdgpu_in_reset(adev);
+}
+
+/*
+ * How long to wait for a sink with the frl_wake_timeout_ms panel patch. At
+ * boot, AMDGPU_DM_FRL_WAKE_BOOT_MS limits the wait.
+ */
+STATIC_IFN_KUNIT unsigned int dm_frl_wake_timeout_ms(const struct dc_sink *sink,
+						     enum dc_detect_reason reason)
+{
+	unsigned int timeout_ms = sink->edid_caps.panel_patch.frl_wake_timeout_ms;
+
+	if (reason == DETECT_REASON_BOOT)
+		return min(timeout_ms, AMDGPU_DM_FRL_WAKE_BOOT_MS);
+
+	return timeout_ms;
+}
+EXPORT_IF_KUNIT(dm_frl_wake_timeout_ms);
+
+/**
+ * amdgpu_dm_wait_for_frl_sink() - Check an FRL link again until a slow sink answers
+ * @adev: amdgpu device
+ * @link: link that dc_link_detect() has just checked
+ * @reason: reason for that check, passed again to each new check
+ * @detected: result of that check
+ *
+ * Some HDMI 2.1 sinks raise HPD seconds before they answer FRL link training.
+ * dc_link_detect() then settles for a lower FRL rate, or for TMDS, and the
+ * link keeps it until the next hotplug. For a sink with the
+ * frl_wake_timeout_ms panel patch, this function sleeps without dc_lock and
+ * runs dc_link_detect() again, until the link trains at the rate that the
+ * sink advertises or the time runs out. It doesn't wait while the sink leaves
+ * SCDC silent, as a sink in standby does. At boot it waits 3 s at most, see
+ * AMDGPU_DM_FRL_WAKE_BOOT_MS.
+ *
+ * The caller must not hold dc_lock. It should tell userspace about the sink
+ * only after this function returns, so that userspace sets the mode once.
+ *
+ * Return: the result of the last dc_link_detect() call.
+ */
+bool amdgpu_dm_wait_for_frl_sink(struct amdgpu_device *adev,
+				 struct dc_link *link,
+				 enum dc_detect_reason reason, bool detected)
+{
+	unsigned int timeout_ms = 0;
+	unsigned long timeout;
+	bool wait;
+
+	if (detected && link->local_sink)
+		timeout_ms = dm_frl_wake_timeout_ms(link->local_sink, reason);
+	if (!timeout_ms || !dm_frl_wait_allowed(adev))
+		return detected;
+
+	timeout = jiffies + msecs_to_jiffies(timeout_ms);
+
+	mutex_lock(&adev->dm.dc_lock);
+	wait = dm_frl_should_wait(link);
+	mutex_unlock(&adev->dm.dc_lock);
+
+	while (wait && time_before(jiffies, timeout)) {
+		msleep(AMDGPU_DM_FRL_WAKE_RECHECK_MS);
+		if (!dm_frl_wait_allowed(adev))
+			break;
+
+		mutex_lock(&adev->dm.dc_lock);
+		drm_dbg_driver(adev_to_drm(adev),
+			       "Link %d at FRL rate %d below sink rate %d, checking again\n",
+			       link->link_index,
+			       link->frl_verified_link_cap.frl_link_rate,
+			       link->frl_reported_link_cap.frl_link_rate);
+		dc_exit_ips_for_hw_access(adev->dm.dc);
+		detected = dc_link_detect(link, reason);
+		wait = detected && dm_frl_should_wait(link);
+		mutex_unlock(&adev->dm.dc_lock);
+	}
+
+	return detected;
+}
+EXPORT_IF_KUNIT(amdgpu_dm_wait_for_frl_sink);
+
 /**
  * amdgpu_dm_dump_links_and_sinks - Debug dump of all DC links and their sinks
  * @adev: amdgpu device pointer
@@ -2719,6 +2853,7 @@ static int amdgpu_dm_initialize_drm_device(struct amdgpu_device *adev)
 			dc_exit_ips_for_hw_access(dm->dc);
 			ret = dc_link_detect(link, DETECT_REASON_BOOT);
 			mutex_unlock(&dm->dc_lock);
+			ret = amdgpu_dm_wait_for_frl_sink(adev, link, DETECT_REASON_BOOT, ret);
 
 			if (ret) {
 				amdgpu_dm_update_connector_after_detect(aconnector);
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
index b17bc1bfc..5dbbb82ed 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
@@ -1251,6 +1251,9 @@ bool dm_should_disable_stutter(struct pci_dev *pdev);
 void amdgpu_dm_emulated_link_detect(struct dc_link *link);
 void amdgpu_dm_apply_delay_after_dpcd_poweroff(struct amdgpu_device *adev,
 											   struct dc_sink *sink);
+bool amdgpu_dm_wait_for_frl_sink(struct amdgpu_device *adev,
+				 struct dc_link *link,
+				 enum dc_detect_reason reason, bool detected);
 
 struct __drm_planes_state *amdgpu_dm_get_next_zpos(struct drm_atomic_commit *state,
 						   struct __drm_planes_state *prev);
@@ -1439,6 +1442,8 @@ int initialize_plane(struct amdgpu_display_manager *dm, struct amdgpu_mode_info
 int fill_dc_plane_attributes(struct amdgpu_device *adev, struct dc_plane_state *dc_plane_state,
 			     struct drm_plane_state *plane_state,
 			     struct drm_crtc_state *crtc_state);
+unsigned int dm_frl_wake_timeout_ms(const struct dc_sink *sink,
+				    enum dc_detect_reason reason);
 #endif
 
 #endif /* __AMDGPU_DM_H__ */
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
index 2bab812dd..84a1dbccb 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
@@ -205,6 +205,17 @@ STATIC_IFN_KUNIT void apply_edid_quirks(struct dc_link *link, struct edid *edid,
 		    (link->link_index ^ 1) < link->dc->link_count)
 			link->dc->links[link->link_index ^ 1]->apple_imac_peer = link;
 		break;
+	/*
+	 * Workaround for the Samsung QE65Q80T (2020), which can raise HPD
+	 * seconds before it answers HDMI FRL link training after waking up.
+	 * It reports 0x7003 with FreeSync on and 0x7004 with FreeSync off.
+	 */
+	case drm_edid_encode_panel_id('S', 'A', 'M', 0x7003):
+	case drm_edid_encode_panel_id('S', 'A', 'M', 0x7004):
+		drm_dbg_driver(dev, "Wait up to 15s for FRL link training on panel id %X\n",
+			       panel_id);
+		edid_caps->panel_patch.frl_wake_timeout_ms = 15000;
+		break;
 	default:
 		return;
 	}
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
index 58470dd5a..f12f3d064 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
@@ -1454,6 +1454,7 @@ STATIC_IFN_KUNIT void handle_hpd_irq_helper(struct amdgpu_dm_connector *aconnect
 		ret = dc_link_detect(aconnector->dc_link, reason);
 		if (!amdgpu_in_reset(adev))
 			mutex_unlock(&adev->dm.dc_lock);
+		ret = amdgpu_dm_wait_for_frl_sink(adev, aconnector->dc_link, reason, ret);
 		if (ret) {
 			/* w/a delay for certain panels */
 			amdgpu_dm_apply_delay_after_dpcd_poweroff(adev, aconnector->dc_sink);
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_helpers_test.c b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_helpers_test.c
index d45397b5b..9e848c826 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_helpers_test.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_helpers_test.c
@@ -255,6 +255,26 @@ static void dm_test_apply_edid_quirks_unknown_noop(struct kunit *test)
 	KUNIT_EXPECT_FALSE(test, edid_caps.panel_patch.remove_sink_ext_caps);
 	KUNIT_EXPECT_FALSE(test, edid_caps.panel_patch.disable_colorimetry);
 	KUNIT_EXPECT_FALSE(test, link->wa_flags.skip_phy_ssc_reduction);
+	KUNIT_EXPECT_EQ(test, edid_caps.panel_patch.frl_wake_timeout_ms, 0U);
+}
+
+/**
+ * dm_test_apply_edid_quirks_frl_wake_timeout - Test Samsung QE65Q80T FRL wake quirk
+ * @test: The KUnit test context
+ */
+static void dm_test_apply_edid_quirks_frl_wake_timeout(struct kunit *test)
+{
+	u32 freesync_on_id = drm_edid_encode_panel_id('S', 'A', 'M', 0x7003);
+	u32 freesync_off_id = drm_edid_encode_panel_id('S', 'A', 'M', 0x7004);
+	struct dc_edid_caps freesync_on = {0};
+	struct dc_edid_caps freesync_off = {0};
+	struct dc_link *link = dm_test_quirk_link(test);
+
+	apply_edid_quirks(link, dm_test_edid_with_panel_id(test, freesync_on_id), &freesync_on);
+	apply_edid_quirks(link, dm_test_edid_with_panel_id(test, freesync_off_id), &freesync_off);
+
+	KUNIT_EXPECT_EQ(test, freesync_on.panel_patch.frl_wake_timeout_ms, 15000U);
+	KUNIT_EXPECT_EQ(test, freesync_off.panel_patch.frl_wake_timeout_ms, 15000U);
 }
 
 /**
@@ -4904,6 +4924,7 @@ static struct kunit_case amdgpu_dm_helpers_test_cases[] = {
 	KUNIT_CASE(dm_test_apply_edid_quirks_unknown_noop),
 	KUNIT_CASE(dm_test_apply_edid_quirks_disable_second_tile),
 	KUNIT_CASE(dm_test_apply_edid_quirks_force_freesync_min_60),
+	KUNIT_CASE(dm_test_apply_edid_quirks_frl_wake_timeout),
 	/* dm_helpers_parse_edid_caps */
 	KUNIT_CASE(dm_test_parse_edid_caps_null_edid),
 	KUNIT_CASE(dm_test_parse_edid_caps_null_caps),
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_test.c b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_test.c
index 28ea2f8fb..d6e37095a 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_test.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_test.c
@@ -6,6 +6,7 @@
  */
 
 #include <kunit/test.h>
+#include <linux/i2c.h>
 #include <linux/pci.h>
 #include <drm/drm_atomic.h>
 #include <drm/drm_blend.h>
@@ -31,6 +32,7 @@
 #include "amd_shared.h"
 #include "amdgpu.h"
 #include "amdgpu_mode.h"
+#include "amdgpu_reset.h"
 #include "atom.h"
 #include "amdgpu_dm.h"
 #include "amdgpu_dm_audio.h"
@@ -1264,6 +1266,319 @@ static void dm_test_apply_delay_nonzero_wait(struct kunit *test)
 	amdgpu_dm_apply_delay_after_dpcd_poweroff(adev, sink);
 }
 
+/* Tests for amdgpu_dm_wait_for_frl_sink() */
+
+/* A device that is neither suspending nor resetting */
+static struct amdgpu_device *dm_test_frl_wake_adev(struct kunit *test)
+{
+	struct amdgpu_device *adev = dm_kunit_alloc_adev(test);
+
+	adev->reset_domain = kunit_kzalloc(test, sizeof(*adev->reset_domain), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, adev->reset_domain);
+	mutex_init(&adev->dm.dc_lock);
+
+	return adev;
+}
+
+/*
+ * A link on @dc whose sink has the FRL wake panel patch and trained below the
+ * rate it advertises. Without an early return, the function would sleep and
+ * call dc_link_detect() on this fake link.
+ */
+static struct dc_link *dm_test_frl_wake_link(struct kunit *test, struct dc *dc)
+{
+	struct dc_link *link = dm_kunit_alloc_link(test);
+	struct dc_sink *sink;
+
+	sink = kunit_kzalloc(test, sizeof(*sink), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, sink);
+
+	sink->edid_caps.panel_patch.frl_wake_timeout_ms = 15000;
+	sink->sink_signal = SIGNAL_TYPE_HDMI_TYPE_A;
+	link->local_sink = sink;
+	link->frl_reported_link_cap.frl_link_rate = HDMI_FRL_LINK_RATE_10GBPS;
+	link->frl_verified_link_cap.frl_link_rate = HDMI_FRL_LINK_RATE_6GBPS;
+	link->dc = dc;
+	dc->links[dc->link_count++] = link;
+
+	return link;
+}
+
+/**
+ * dm_test_wait_for_frl_sink_not_detected - Test a failed check returns at once
+ * @test: The KUnit test context
+ */
+static void dm_test_wait_for_frl_sink_not_detected(struct kunit *test)
+{
+	struct dc *dc = dm_kunit_alloc_dc_with_ctx(test);
+	struct dc_link *link = dm_test_frl_wake_link(test, dc);
+
+	KUNIT_EXPECT_FALSE(test, amdgpu_dm_wait_for_frl_sink(NULL, link, DETECT_REASON_HPD, false));
+}
+
+/**
+ * dm_test_wait_for_frl_sink_no_sink - Test a link without a sink returns at once
+ * @test: The KUnit test context
+ */
+static void dm_test_wait_for_frl_sink_no_sink(struct kunit *test)
+{
+	struct dc *dc = dm_kunit_alloc_dc_with_ctx(test);
+	struct dc_link *link = dm_test_frl_wake_link(test, dc);
+
+	link->local_sink = NULL;
+	KUNIT_EXPECT_TRUE(test, amdgpu_dm_wait_for_frl_sink(NULL, link, DETECT_REASON_HPD, true));
+}
+
+/**
+ * dm_test_wait_for_frl_sink_no_patch - Test a sink without the panel patch returns at once
+ * @test: The KUnit test context
+ */
+static void dm_test_wait_for_frl_sink_no_patch(struct kunit *test)
+{
+	struct dc *dc = dm_kunit_alloc_dc_with_ctx(test);
+	struct dc_link *link = dm_test_frl_wake_link(test, dc);
+
+	link->local_sink->edid_caps.panel_patch.frl_wake_timeout_ms = 0;
+	KUNIT_EXPECT_TRUE(test, amdgpu_dm_wait_for_frl_sink(NULL, link, DETECT_REASON_HPD, true));
+}
+
+/**
+ * dm_test_wait_for_frl_sink_at_sink_rate - Test a link at the sink's rate returns at once
+ * @test: The KUnit test context
+ */
+static void dm_test_wait_for_frl_sink_at_sink_rate(struct kunit *test)
+{
+	struct amdgpu_device *adev = dm_test_frl_wake_adev(test);
+	struct dc *dc = dm_kunit_alloc_dc_with_ctx(test);
+	struct dc_link *link = dm_test_frl_wake_link(test, dc);
+
+	link->frl_verified_link_cap.frl_link_rate = HDMI_FRL_LINK_RATE_10GBPS;
+	KUNIT_EXPECT_TRUE(test, amdgpu_dm_wait_for_frl_sink(adev, link, DETECT_REASON_HPD, true));
+}
+
+/**
+ * dm_test_wait_for_frl_sink_other_frl_link - Test FRL on another link ends the wait
+ * @test: The KUnit test context
+ */
+static void dm_test_wait_for_frl_sink_other_frl_link(struct kunit *test)
+{
+	struct amdgpu_device *adev = dm_test_frl_wake_adev(test);
+	struct dc *dc = dm_kunit_alloc_dc_with_ctx(test);
+	struct dc_link *link = dm_test_frl_wake_link(test, dc);
+	struct dc_link *other = dm_kunit_alloc_link(test);
+	struct dc_sink *other_sink;
+
+	other_sink = kunit_kzalloc(test, sizeof(*other_sink), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, other_sink);
+
+	other_sink->sink_signal = SIGNAL_TYPE_HDMI_FRL;
+	other->local_sink = other_sink;
+	dc->links[dc->link_count++] = other;
+
+	KUNIT_EXPECT_TRUE(test, amdgpu_dm_wait_for_frl_sink(adev, link, DETECT_REASON_HPD, true));
+}
+
+/**
+ * dm_test_wait_for_frl_sink_suspend - Test a suspend in progress ends the wait
+ * @test: The KUnit test context
+ */
+static void dm_test_wait_for_frl_sink_suspend(struct kunit *test)
+{
+	struct amdgpu_device *adev = dm_test_frl_wake_adev(test);
+	struct dc *dc = dm_kunit_alloc_dc_with_ctx(test);
+	struct dc_link *link = dm_test_frl_wake_link(test, dc);
+
+	adev->in_suspend = true;
+	KUNIT_EXPECT_TRUE(test, amdgpu_dm_wait_for_frl_sink(adev, link, DETECT_REASON_HPD, true));
+}
+
+/**
+ * dm_test_wait_for_frl_sink_gpu_reset - Test a GPU reset in progress ends the wait
+ * @test: The KUnit test context
+ */
+static void dm_test_wait_for_frl_sink_gpu_reset(struct kunit *test)
+{
+	struct amdgpu_device *adev = dm_test_frl_wake_adev(test);
+	struct dc *dc = dm_kunit_alloc_dc_with_ctx(test);
+	struct dc_link *link = dm_test_frl_wake_link(test, dc);
+
+	atomic_set(&adev->reset_domain->in_gpu_reset, 1);
+	KUNIT_EXPECT_TRUE(test, amdgpu_dm_wait_for_frl_sink(adev, link, DETECT_REASON_HPD, true));
+}
+
+/* Tests for dm_frl_wake_timeout_ms() */
+
+/**
+ * dm_test_frl_wake_timeout_ms_hotplug - Test a hotplug check gets the panel patch's full time
+ * @test: The KUnit test context
+ */
+static void dm_test_frl_wake_timeout_ms_hotplug(struct kunit *test)
+{
+	struct dc_sink *sink;
+
+	sink = kunit_kzalloc(test, sizeof(*sink), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, sink);
+
+	sink->edid_caps.panel_patch.frl_wake_timeout_ms = 15000;
+	KUNIT_EXPECT_EQ(test, dm_frl_wake_timeout_ms(sink, DETECT_REASON_HPD), 15000U);
+}
+
+/**
+ * dm_test_frl_wake_timeout_ms_boot - Test the boot check waits 3 s at most
+ * @test: The KUnit test context
+ */
+static void dm_test_frl_wake_timeout_ms_boot(struct kunit *test)
+{
+	struct dc_sink *sink;
+
+	sink = kunit_kzalloc(test, sizeof(*sink), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, sink);
+
+	sink->edid_caps.panel_patch.frl_wake_timeout_ms = 15000;
+	KUNIT_EXPECT_EQ(test, dm_frl_wake_timeout_ms(sink, DETECT_REASON_BOOT), 3000U);
+
+	sink->edid_caps.panel_patch.frl_wake_timeout_ms = 1000;
+	KUNIT_EXPECT_EQ(test, dm_frl_wake_timeout_ms(sink, DETECT_REASON_BOOT), 1000U);
+}
+
+/* A fake DDC bus that answers SCDC reads and counts them */
+struct dm_test_frl_ddc {
+	struct amdgpu_i2c_adapter i2c;
+	/* SCDC sink version that a read returns, or the error of a NAK */
+	int version;
+	unsigned int reads;
+	/* If set, a read starts a suspend of this device */
+	struct amdgpu_device *suspend_adev;
+};
+
+static int dm_test_frl_ddc_xfer(struct i2c_adapter *adap, struct i2c_msg *msgs,
+				int num)
+{
+	struct dm_test_frl_ddc *ddc = container_of(adap, struct dm_test_frl_ddc, i2c.base);
+
+	ddc->reads++;
+	if (ddc->suspend_adev)
+		ddc->suspend_adev->in_suspend = true;
+	if (ddc->version < 0)
+		return ddc->version;
+
+	/* drm_scdc_readb() writes the offset, then reads one byte */
+	msgs[num - 1].buf[0] = ddc->version;
+	return num;
+}
+
+static u32 dm_test_frl_ddc_func(struct i2c_adapter *adap)
+{
+	return I2C_FUNC_I2C;
+}
+
+static const struct i2c_algorithm dm_test_frl_ddc_algo = {
+	.master_xfer = dm_test_frl_ddc_xfer,
+	.functionality = dm_test_frl_ddc_func,
+};
+
+static void dm_test_frl_ddc_remove(void *adap)
+{
+	i2c_del_adapter(adap);
+}
+
+/*
+ * Give @link a connector whose DDC bus answers SCDC reads with @version, or
+ * fails them with @version if it is negative.
+ */
+static struct dm_test_frl_ddc *dm_test_frl_wake_ddc(struct kunit *test,
+						    struct amdgpu_device *adev,
+						    struct dc_link *link,
+						    int version)
+{
+	struct amdgpu_dm_connector *aconnector;
+	struct dm_test_frl_ddc *ddc;
+	int ret;
+
+	aconnector = kunit_kzalloc(test, sizeof(*aconnector), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, aconnector);
+
+	ddc = kunit_kzalloc(test, sizeof(*ddc), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, ddc);
+
+	ddc->version = version;
+	strscpy(ddc->i2c.base.name, "dm-test-frl-ddc", sizeof(ddc->i2c.base.name));
+	ddc->i2c.base.owner = THIS_MODULE;
+	ddc->i2c.base.algo = &dm_test_frl_ddc_algo;
+	ddc->i2c.base.dev.parent = adev_to_drm(adev)->dev;
+
+	ret = i2c_add_adapter(&ddc->i2c.base);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	ret = kunit_add_action_or_reset(test, dm_test_frl_ddc_remove, &ddc->i2c.base);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	aconnector->i2c = &ddc->i2c;
+	link->priv = aconnector;
+
+	return ddc;
+}
+
+/**
+ * dm_test_wait_for_frl_sink_scdc_silent - Test a sink with silent SCDC gets no wait
+ * @test: The KUnit test context
+ *
+ * A sink in standby can keep HPD high and its EDID readable, but leave SCDC
+ * reads unanswered.
+ */
+static void dm_test_wait_for_frl_sink_scdc_silent(struct kunit *test)
+{
+	struct amdgpu_device *adev = dm_test_frl_wake_adev(test);
+	struct dc *dc = dm_kunit_alloc_dc_with_ctx(test);
+	struct dc_link *link = dm_test_frl_wake_link(test, dc);
+	struct dm_test_frl_ddc *ddc = dm_test_frl_wake_ddc(test, adev, link, -ENXIO);
+	unsigned long start = jiffies;
+
+	KUNIT_EXPECT_TRUE(test, amdgpu_dm_wait_for_frl_sink(adev, link, DETECT_REASON_HPD, true));
+	KUNIT_EXPECT_EQ(test, ddc->reads, 1U);
+	KUNIT_EXPECT_LT(test, jiffies_to_msecs(jiffies - start), 1000U);
+}
+
+/**
+ * dm_test_wait_for_frl_sink_scdc_version_zero - Test SCDC sink version 0 gets no wait
+ * @test: The KUnit test context
+ *
+ * DC links a sink that reports SCDC sink version 0 without FRL training.
+ */
+static void dm_test_wait_for_frl_sink_scdc_version_zero(struct kunit *test)
+{
+	struct amdgpu_device *adev = dm_test_frl_wake_adev(test);
+	struct dc *dc = dm_kunit_alloc_dc_with_ctx(test);
+	struct dc_link *link = dm_test_frl_wake_link(test, dc);
+	struct dm_test_frl_ddc *ddc = dm_test_frl_wake_ddc(test, adev, link, 0);
+	unsigned long start = jiffies;
+
+	KUNIT_EXPECT_TRUE(test, amdgpu_dm_wait_for_frl_sink(adev, link, DETECT_REASON_HPD, true));
+	KUNIT_EXPECT_EQ(test, ddc->reads, 1U);
+	KUNIT_EXPECT_LT(test, jiffies_to_msecs(jiffies - start), 1000U);
+}
+
+/**
+ * dm_test_wait_for_frl_sink_scdc_answers - Test a sink that answers SCDC gets a wait
+ * @test: The KUnit test context
+ *
+ * The fake DDC bus answers SCDC sink version 1 and starts a suspend, so the
+ * function sleeps once and then stops before it checks the fake link again.
+ */
+static void dm_test_wait_for_frl_sink_scdc_answers(struct kunit *test)
+{
+	struct amdgpu_device *adev = dm_test_frl_wake_adev(test);
+	struct dc *dc = dm_kunit_alloc_dc_with_ctx(test);
+	struct dc_link *link = dm_test_frl_wake_link(test, dc);
+	struct dm_test_frl_ddc *ddc = dm_test_frl_wake_ddc(test, adev, link, 1);
+	unsigned long start = jiffies;
+
+	ddc->suspend_adev = adev;
+	KUNIT_EXPECT_TRUE(test, amdgpu_dm_wait_for_frl_sink(adev, link, DETECT_REASON_HPD, true));
+	KUNIT_EXPECT_EQ(test, ddc->reads, 1U);
+	KUNIT_EXPECT_GE(test, jiffies_to_msecs(jiffies - start), 1000U);
+}
+
 /*
  * Attach a DC stream to CRTC 0 of @adev so the scanout helpers walk the DC
  * resource context instead of bailing out early.
@@ -5528,6 +5843,19 @@ static struct kunit_case amdgpu_dm_tests[] = {
 	KUNIT_CASE(dm_test_apply_delay_null_sink),
 	KUNIT_CASE(dm_test_apply_delay_zero_wait),
 	KUNIT_CASE(dm_test_apply_delay_nonzero_wait),
+	/* amdgpu_dm_wait_for_frl_sink */
+	KUNIT_CASE(dm_test_wait_for_frl_sink_not_detected),
+	KUNIT_CASE(dm_test_wait_for_frl_sink_no_sink),
+	KUNIT_CASE(dm_test_wait_for_frl_sink_no_patch),
+	KUNIT_CASE(dm_test_wait_for_frl_sink_at_sink_rate),
+	KUNIT_CASE(dm_test_wait_for_frl_sink_other_frl_link),
+	KUNIT_CASE(dm_test_wait_for_frl_sink_suspend),
+	KUNIT_CASE(dm_test_wait_for_frl_sink_gpu_reset),
+	KUNIT_CASE(dm_test_frl_wake_timeout_ms_hotplug),
+	KUNIT_CASE(dm_test_frl_wake_timeout_ms_boot),
+	KUNIT_CASE(dm_test_wait_for_frl_sink_scdc_silent),
+	KUNIT_CASE(dm_test_wait_for_frl_sink_scdc_version_zero),
+	KUNIT_CASE(dm_test_wait_for_frl_sink_scdc_answers),
 	/* dm_vblank_get_counter / dm_crtc_get_scanoutpos with a stream */
 	KUNIT_CASE(dm_test_vblank_get_counter_unmapped_stream),
 	KUNIT_CASE(dm_test_crtc_get_scanoutpos_unmapped_stream),
diff --git a/drivers/gpu/drm/amd/display/dc/dc_types.h b/drivers/gpu/drm/amd/display/dc/dc_types.h
index 8975f9085..fd330c8e3 100644
--- a/drivers/gpu/drm/amd/display/dc/dc_types.h
+++ b/drivers/gpu/drm/amd/display/dc/dc_types.h
@@ -184,6 +184,7 @@ struct dc_panel_patch {
 	unsigned int vsdb_rcc_wa;
 	unsigned int delay_hdmi_link_training;
 	unsigned int skip_frl_pre_training;
+	unsigned int frl_wake_timeout_ms;
 	unsigned int skip_avmute;
 	unsigned int skip_audio_sab_check;
 	unsigned int mst_start_top_delay;
-- 
2.56.1

