Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=89.221.237.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797427769;
	b=U34DOxG/J2BCuI3A3VAa5gazJ9snBHbeXgZsifWNwejY8iBUzl0bpWkYjS/bXtb/r/VQ
	 psPGjaVMhPnvZfD1NVXgDWqx01dxFWcPWKzY4+7FelpFfBEJPMjDRidnvTb5BdAW59vT2
	 g2ZTVxSJvZjv0a/Nz+HgtyTArzMZaloS8pS6wr3pBuzmykYTnZqB/7osCUsdxR8101ZKG
	 GibhB+QqvBiveub4V7AjlKDVwpO/0uD4lbfpKdLqiU0iCk6XMEYAFEEu5PJ+YEP8o5fgm
	 SHr9UvGApygJIonz5/bu/lGJm/K/w0dphQ5Ij1SxpWnZ9lyhlhhfWTIk2KLLVH5viDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427769;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailru-Src:X-7564579A:X-77F55803:
	 X-7FA49CB5:X-C1DE0DAB:X-C8649E89:X-D57D3AED:X-Mailru-Sender:X-Mras;
	bh=ioP80adZp2ssQo48AMVYtMmz2O/mqqY8TYvnzI+JTfo=;
	b=uyL/p+1FbO8jFAqB8jVuzosHEqRs5zBLajKorhL52dy+EajF06NKWtg7hYU1S7UxPzAe
	 zAUsBnMEd/2dAKf1RLjpud0PMUqFmsudHub6CCu56Zz2tyCdWl4J980baCc/+Vh0088ie
	 VVEJ9FrEBg2ZN5B918qyqUwApz31d7gRuK+HEV8t6v4vo0YXIULCxENil+adbA9gGgEbG
	 EaMGegirh/c0GLIEppASB9tnYrJ/suGKkf7GbBJWOgmDuXfCvKze6YDXyaGHjT7PQkvC2
	 oRFxfLRhiNk7vM0aibHpuTXT7cBiMoTeD6GEZFS9Evcxj8w1FaLiHYdwJjWS4Bb0dxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ru;
	spf=pass smtp.mailfrom=mail.ru;
	dkim=pass header.d=mail.ru header.i=@mail.ru header.a=rsa-sha256 header.s=mail4 header.b=QIipRaMz;
	arc=none smtp.remote-ip=89.221.237.153
Received: from send58.i.mail.ru (send58.i.mail.ru [89.221.237.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B745606A32C
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:29:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B745606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mail.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mail.ru header.i=@mail.ru header.a=rsa-sha256 header.s=mail4 header.b=QIipRaMz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mail.ru;
	s=mail4; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:From:Sender:Reply-To:To:Cc:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
	List-Help:List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive:
	X-Cloud-Ids:Disposition-Notification-To;
	bh=ioP80adZp2ssQo48AMVYtMmz2O/mqqY8TYvnzI+JTfo=; t=1797427768; x=1797517768; 
	b=QIipRaMzYlQ739ysd87u5LrQ8YufNXP7mTdoWPK66lBpJ1Xq0iwf3foIPGCfubz6MrG4wMzchbF
	2MeFu7x2B3PPbWvCFrepzA0cU4/xgOPh1IbyWDzrDzQVlPfZUo4eKrZlvHnuZvRQtqK1Xyt1tOuct
	Oqlj4gdnuInQeIp+nZU2Mowu4OOmzg+EAtIvlNUPVlCvyrqCAojTpw+5WwkK9HzN6ee2yralxsMRC
	2uNFh70xyJ204ew4dXmd0aDqrBa8AijioWamYv7uB4pENVLxYXM0mUR4ul5v+5OtuCu8eMaDWK5pF
	MCGahVIQj3WoE2KJe9a2XNVxo2iez0zRGvcQ==;
Received: by exim-smtp-bb7b48ccf-bhj42 with esmtpa (envelope-from <s.mavlenkov@mail.ru>)
	id 1xdp4J-000000007ax-0aMn; Wed, 16 Dec 2026 16:29:19 +0300
From: bitey <s.mavlenkov@mail.ru>
To: intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Jani Nikula <jani.nikula@linux.intel.com>,
	Rodrigo Vivi <rodrigo.vivi@intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
	Tvrtko Ursulin <tursulin@ursulin.net>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Patrik Jakobsson <pjakobsson@suse.de>,
	bitey <s.mavlenkov@mail.ru>
Subject: [PATCH v7 2/2] drm/i915/display: Add quirk for unreliable link status on CH7511
Date: Wed, 16 Dec 2026 16:28:57 +0300
Message-ID: <20261216132857.10189-3-s.mavlenkov@mail.ru>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216132857.10189-1-s.mavlenkov@mail.ru>
References: <20261215210122.12329-1-s.mavlenkov@mail.ru>
 <20261216132857.10189-1-s.mavlenkov@mail.ru>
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
Authentication-Results: exim-smtp-bb7b48ccf-bhj42; auth=pass smtp.auth=s.mavlenkov@mail.ru smtp.mailfrom=s.mavlenkov@mail.ru
X-Mailru-Src: smtp
X-7564579A: 646B95376F6C166E
X-77F55803: 4F1203BC0FB41BD9235A4BBBA87F04099EE742010E9F3824B53863A882582F5F182A05F538085040DD7066AFC150E9BF3DE06ABAFEAF67059B14334F8A2C379E053AF25F80988F92C54459E63A6ECED5
X-7FA49CB5: FF5795518A3D127A4AD6D5ED66289B5278DA827A17800CE78736B27BC39BD580EA1F7E6F0F101C67BD4B6F7A4D31EC0BCC500DACC3FED6E28638F802B75D45FF8AA50765F7900637AC83A81C8FD4AD23D82A6BABE6F325AC2E85FA5F3EDFCBAA7353EFBB55337566E348064C9C6942FC14721A26F94ADBD8EF57F7AAB7118D6343087B29B3F3D53B8EEF46B7454FC60B9742502CCDD46D0D2FFDA4F57982C5F4F6B57BC7E64490611E7FA7ABCAF51C92176DF2183F8FC7C0EF2A066DDA19BA868941B15DA834481F9449624AB7ADAF372E808ACE2090B5E14AD6D5ED66289B5259CC434672EE63711DD303D21008E298D5E8D9A59859A8B6B372FE9A2E580EFC725E5C173C3A84C360781E301B93023135872C767BF85DA2F004C90652538430E4A6367B16DE6309
X-C1DE0DAB: 0D63561A33F958A5C8F76BCC094910A95002B1117B3ED6965073D4283ED2722A54BB1175C6E7DD94C21EFC0AA0C58C2ABFBD89AD4F5B216C1E618B5D5F965AFDBA2F0AEB80054583B2D1C9E48B6DC60AE2A7E19323554B122E763F503762DF5077CE9183022092A84EAF44D9B582CE87C8A4C02DF684249C2E763F503762DF50F2237FE565727C05
X-C8649E89: 1C3962B70DF3F0AD73CAD6646DEDE191716CD42B3DD1D34C77DD89D51EBB774225B6776AC983F447FC0B9F89525902EE6F57B2FD27647F25E66C117BDB76D65951D72FC93A92821036E0D1EDBD27E7C17C811B5D682F3A6CE1E71E4CC24B535C99E4891C1A872518B8341EE9D5BE9A0AD9B863CF45896C605A008DE6DC61116F33D224BD58467DF052EE4E5D9E54FDA4F44A2BDFCEC9DBD838705C4085B645248947CB5EE6AA4F0FCFECA0A3B40025F483DB18EBE73F7D69
X-D57D3AED: 3ZO7eAau8CL7WIMRKs4sN3D3tLDjz0dLbV79QFUyzQ2Ujvy7cMT6pYYqY16iZVKkSc3dCLJ7zSJH7+u4VD18S7Vl4ZUrpaVfd2+vE6kuoey4m4VkSEu53w8ahmwBjZKM/YPHZyZHvz5uv+WouB9+ObcCpyrx6l7KImUglyhkEat/+ysWwi0gdhEs0JGjl6ggRWTy1haxBpVdbIX1nthFXOcIETfglQORZ0zpDET4Zrk3igikrdHlWIuxt1fBp6zPOphDQ8QPJMA=
X-Mailru-Sender: 689FA8AB762F73937C9FA53A4753B3139FFA5C3387BC6E82713FC042F0304CAF88B04C55F82883C3F3CDC8BC78C4DE7BDA68109F586B92E9CCFD498835386E8A2DDEA15287B001569AA14EBBF425EE34BC7555A253F5B2000D4ABDE8C577C2ED
X-Mras: Ok

When disabling pattern training after successful link training the
CH7511 bridge incorrectly clears the DPCD link status bits: not only
INTERLANE_ALIGN_DONE, but also the per-lane CR_DONE, CHANNEL_EQ_DONE
and SYMBOL_LOCKED bits. This is interpreted as a link failure when
rechecking the link status and triggers an endless loop of retraining
sequences.

Add a quirk to skip the link status check for sinks with unreliable
link status reporting. The quirk is matched on the Chrontel IEEE OUI
(F0:02:2B) and the device ID "CH7511" on any platform.

Tested on Ivy Bridge (HD Graphics 2500, device 0152) with a CH7511
DP-to-HDMI adapter on v7.3, v7.4-rc2 and v7.4-rc7.

Fixes: 3b3be899fc81 ("drm/i915/dp: Recheck link state after modeset")
Closes: https://gitlab.freedesktop.org/drm/i915/kernel/-/work_items/15744
Closes: https://gitlab.freedesktop.org/drm/i915/kernel/-/work_items/15994
Co-developed-by: Patrik Jakobsson <pjakobsson@suse.de>
Signed-off-by: Patrik Jakobsson <pjakobsson@suse.de>
Signed-off-by: bitey <s.mavlenkov@mail.ru>
---
 .../drm/i915/display/intel_dp_link_training.c   | 12 ++++++++++++
 drivers/gpu/drm/i915/display/intel_quirks.c     | 17 +++++++++++++++++
 drivers/gpu/drm/i915/display/intel_quirks.h     |  1 +
 3 files changed, 30 insertions(+)

diff --git a/drivers/gpu/drm/i915/display/intel_dp_link_training.c b/drivers/gpu/drm/i915/display/intel_dp_link_training.c
index 1efc78b..a88f2e8 100644
--- a/drivers/gpu/drm/i915/display/intel_dp_link_training.c
+++ b/drivers/gpu/drm/i915/display/intel_dp_link_training.c
@@ -43,6 +43,7 @@
 #include "intel_hotplug.h"
 #include "intel_modeset_lock.h"
 #include "intel_panel.h"
+#include "intel_quirks.h"
 #include "intel_psr.h"
 
 /**
@@ -2529,6 +2530,17 @@ intel_dp_needs_link_retrain(struct intel_dp *intel_dp)
 	if (link_recovery_autoretrain_pending(link_training))
 		return true;
 
+	/*
+	 * The Chrontel CH7511 DP-to-LVDS bridge does not maintain the DPCD
+	 * link status fields after the training pattern is disabled: the
+	 * interlane alignment and per-lane status bits all read back as zero
+	 * even though the link is up. Skip the link status check for such
+	 * sinks, otherwise the bogus status triggers an endless retrain
+	 * loop.
+	 */
+	if (intel_has_dpcd_quirk(intel_dp, QUIRK_DP_LINK_STATUS_UNRELIABLE))
+		return false;
+
 	/* Retrain if link not ok */
 	return !intel_dp_link_ok(intel_dp, link_status) &&
 		!intel_psr_link_ok(intel_dp);
diff --git a/drivers/gpu/drm/i915/display/intel_quirks.c b/drivers/gpu/drm/i915/display/intel_quirks.c
index e619b4a..ee03aa6 100644
--- a/drivers/gpu/drm/i915/display/intel_quirks.c
+++ b/drivers/gpu/drm/i915/display/intel_quirks.c
@@ -108,6 +108,14 @@ static void quirk_enable_dpcd_backlight(struct intel_dp *intel_dp, unsigned long
 	drm_info(display->drm, "Applying Enable DPCD Backlight quirk\n");
 }
 
+static void quirk_dp_link_status_unreliable(struct intel_dp *intel_dp, unsigned long *mask)
+{
+	struct intel_display *display = to_intel_display(intel_dp);
+
+	intel_set_dpcd_quirk(mask, QUIRK_DP_LINK_STATUS_UNRELIABLE);
+	drm_info_once(display->drm, "Applying DP link status unreliable quirk (Chrontel CH7511)\n");
+}
+
 /*
  * VBT on some machines defaults the eDP pipe joiner to disabled even though
  * the panel requires it to achieve its native mode, so allow it regardless.
@@ -327,6 +335,15 @@ static const struct intel_dpcd_quirk intel_dpcd_quirks[] = {
 		.sink_oui = SINK_OUI(0x38, 0xec, 0x11),
 		.hook = quirk_enable_dpcd_backlight,
 	},
+	/* Chrontel CH7511 DP-to-LVDS bridge */
+	{
+		.device = DEVICE_ID_ANY,
+		.subsystem_vendor = PCI_ANY_ID,
+		.subsystem_device = PCI_ANY_ID,
+		.sink_oui = SINK_OUI(0x2b, 0x02, 0xf0),
+		.sink_device_id = SINK_DEVICE_ID('C', 'H', '7', '5', '1', '1'),
+		.hook = quirk_dp_link_status_unreliable,
+	},
 };
 
 void intel_init_quirks(struct intel_display *display)
diff --git a/drivers/gpu/drm/i915/display/intel_quirks.h b/drivers/gpu/drm/i915/display/intel_quirks.h
index c64d0fc..8569e19 100644
--- a/drivers/gpu/drm/i915/display/intel_quirks.h
+++ b/drivers/gpu/drm/i915/display/intel_quirks.h
@@ -25,6 +25,7 @@ enum intel_quirk_id {
 	QUIRK_DISABLE_PSR2,
 	QUIRK_ENABLE_DPCD_BACKLIGHT,
 	QUIRK_ALLOW_EDP_JOINER,
+	QUIRK_DP_LINK_STATUS_UNRELIABLE,
 };
 
 void intel_init_quirks(struct intel_display *display);
-- 
2.56.1

