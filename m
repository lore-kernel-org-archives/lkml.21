Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=89.221.237.244
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797368509;
	b=m6Vgo1odGf28jE9Q5Av0uRP4j5vJwuQG6JzVL7IQWrT/37vt4/4cFSlBEoCsxbcAoOdz
	 nYAVSJSvqiEJDw73br4oXseQkD+HxHRsRDEhW46neoHma3Y8J6zDU14fSpNuDatfyDDBe
	 JdW+86QZ+reggr/BYhNgtKrGkYQVxBQVsUeg4sf8zpGt3oDL26m1ajGMpXRmVYIwCNzHu
	 CkDuEAnByA/X+CyVjt9/m0YCX1vK1E9DDjN9EYut14DPelmxWKo++rYVxxyTwel29PJRp
	 wWynQUn2AIsSZQMAl2tLAplbECtvG/KVAwVjmlEDCkUxOXWfB+QcTJGm17YYvY0xVWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797368509;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailru-Src:X-7564579A:X-77F55803:
	 X-7FA49CB5:X-87b9d050:X-C1DE0DAB:X-C8649E89:X-D57D3AED:
	 X-Mailru-Sender:X-Mras;
	bh=WwkApMzO1rbeDsDgD5W3DFodTp4h8nc3LscWPCo0Yak=;
	b=wQg23pWKmwwxg09lUAjTf1mVZ5orpLC6gbxRaMKVAlyv68qPzbBF68o5YhnD1ljQCg4I
	 gYgoYaNb6bsZJxw81M9a2W9Foxc5AUr7++J0TZhtYuQS9+lnxCEHGaCkZa/ir6b9xX91H
	 UEcCXdcIMxoaxV2gBpN959SRwxQ9yCbPYmRUaCWicBBZKDf3urFBlAhSiTpvWh2ECMEyX
	 9f37ST9w2gMabtln/EkQ04jCidMW4TtzGs5/UUnM8e8NryIOE8W59Q4FjfFBwFhUvjxCG
	 Mn0f/BPBKBrwKT9crWjlMCVJQXMduOHjpaASHGGi2oX3kXgVFl0FUdlxZKdVNLcKFAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ru;
	spf=pass smtp.mailfrom=mail.ru;
	dkim=pass header.d=mail.ru header.i=@mail.ru header.a=rsa-sha256 header.s=mail4 header.b=IX7vp6Ys;
	arc=none smtp.remote-ip=89.221.237.244
Received: from send149.i.mail.ru (send149.i.mail.ru [89.221.237.244])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32452606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:01:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32452606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mail.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mail.ru header.i=@mail.ru header.a=rsa-sha256 header.s=mail4 header.b=IX7vp6Ys
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mail.ru;
	s=mail4; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:From:Sender:Reply-To:To:Cc:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
	List-Help:List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive:
	X-Cloud-Ids:Disposition-Notification-To;
	bh=WwkApMzO1rbeDsDgD5W3DFodTp4h8nc3LscWPCo0Yak=; t=1797368507; x=1797458507; 
	b=IX7vp6YsJ7LKDUQ/ALbGbEhNcjZ+1UCPQUnGBHjnKd7PkvZ53gnv+WpPOkS30vcO7zZmevFurUD
	rJIEm6W6kwN7S5dgc3r610MRG0avyU6d0MX5/RIoHA5OpbDEXg3fjcUb4CywOjpinSrbwDhiC/pqu
	tSvoRZrY3+sbNN+kpNTnN4ZvnKO7IK6PZu37xflZcD2xCDk8ARvopbcj1ChJLpSSc0mi3veRqosxU
	mc7EcXy731qoPy6xOwxSo3H6hKpBm/+CAAwszbFmhMc+y29f5hKEce01SCa6/PjCzv8Rnrf5gk/Ba
	UTWJJnN9hPNGLz+7aO3SQeOsfcZAIMnacy8g==;
Received: by exim-smtp-canary-30-77778bf56f-4wqk2 with esmtpa (envelope-from <s.mavlenkov@mail.ru>)
	id 1xdZeV-00000000Tbg-25EO; Wed, 16 Dec 2026 00:01:39 +0300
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
Subject: [PATCH v6 2/2] drm/i915/display: Add quirk for unreliable link status on CH7511
Date: Wed, 16 Dec 2026 00:01:22 +0300
Message-ID: <20261215210122.12329-3-s.mavlenkov@mail.ru>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215210122.12329-1-s.mavlenkov@mail.ru>
References: <20261031182948.5605-1-s.mavlenkov@mail.ru>
 <20261215210122.12329-1-s.mavlenkov@mail.ru>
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
Authentication-Results: exim-smtp-canary-30-77778bf56f-4wqk2; auth=pass smtp.auth=s.mavlenkov@mail.ru smtp.mailfrom=s.mavlenkov@mail.ru
X-Mailru-Src: smtp
X-7564579A: B8F34718100C35BD
X-77F55803: 4F1203BC0FB41BD9E214178280D3F9D744FD280BC09A0DC9074993BF3562AA98182A05F5380850404C228DA9ACA6FE273A99281D38130B503DE06ABAFEAF6705211F03283553005791E553287458EDC607FBA777B4CE0DF9
X-7FA49CB5: FF5795518A3D127A4AD6D5ED66289B5278DA827A17800CE7E99F7FC786761FD8C2099A533E45F2D0395957E7521B51C2CFCAF695D4D8E9FCEA1F7E6F0F101C6759CC434672EE6371C2A783ECEC0211ADC4224003CC836476D5A39DEEDB180909611E41BBFE2FEB2BBBEF8871CF9111E02751F1480B21601A7A3AFD3141EE28E3C600414F51B5A2370C819B32DFABC24A725E5C173C3A84C317B107DEF921CE79117882F446042972877693876707352026055571C92BF10F2CC0D3CB04F14752D2E47CDBA5A96583BA9C0B312567BB231DD303D21008E29813377AFFFEAFD269A417C69337E82CC2E827F84554CEF50127C277FBC8AE2E8BA83251EDC214901ED5E8D9A59859A8B615F38A1EB2280F99089D37D7C0E48F6C5571747095F342E88FB05168BE4CE3AF
X-87b9d050: 1
X-C1DE0DAB: 0D63561A33F958A5AF0BD282DB2996715002B1117B3ED696E9EE01EC346CA84EE20DC3F561CE4150C21EFC0AA0C58C2ABFBD89AD4F5B216C1E618B5D5F965AFDF92C6DAC308276C86A186E92D2455F1313753DE987AAD7D72AE163D1C3AA1A87BF01DF27239040A731003CB1AAE6ED6E6235F7413FD0BFE86AB745FA4E566B44F09842853758E9E5C627013B076BABB6939BCEF9C803809F697742550EFD07B08FB05168BE4CE3AF
X-C8649E89: 1C3962B70DF3F0AD73CAD6646DEDE191716CD42B3DD1D34C77DD89D51EBB774225B6776AC983F447FC0B9F89525902EE6F57B2FD27647F25E66C117BDB76D6597FFA7569404FFBEC5393B7BF0269FB0FFB51A64710F01BE3E82C1E7F9CF8B47A3B81BB9A8871F162B8341EE9D5BE9A0A9BC11EA07A80F6D2E1095A6E63650F9D1408DE465E22595E52EE4E5D9E54FDA4F44A2BDFCEC9DBD838705C4085B645248947CB5EE6AA4F0FCFECA0A3B40025F483DB18EBE73F7D69
X-D57D3AED: 3ZO7eAau8CL7WIMRKs4sN3D3tLDjz0dLbV79QFUyzQ2Ujvy7cMT6pYYqY16iZVKkSc3dCLJ7zSJH7+u4VD18S7Vl4ZUrpaVfd2+vE6kuoey4m4VkSEu53w8ahmwBjZKM/YPHZyZHvz5uv+WouB9+ObcCpyrx6l7KImUglyhkEat/+ysWwi0gdhEs0JGjl6ggRWTy1haxBpVdbIX1nthFXOcIETfglQORZ0zpDET4Zrk3igikrdHlWAazXulLJI3HOphDQ8QPJMA=
X-Mailru-Sender: 689FA8AB762F73937C9FA53A4753B3138957225626EA611D81CAAEE7AB0CE160746CBD4F94BB4D88F3CDC8BC78C4DE7BDA68109F586B92E9CCFD498835386E8A2DDEA15287B001569AA14EBBF425EE34BC7555A253F5B2000D4ABDE8C577C2ED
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
DP-to-HDMI adapter on v7.3 and v7.4-rc2.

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
index 4c9ba38..2ad6451 100644
--- a/drivers/gpu/drm/i915/display/intel_quirks.c
+++ b/drivers/gpu/drm/i915/display/intel_quirks.c
@@ -108,6 +108,14 @@ static void quirk_enable_dpcd_backlight(struct intel_dp *intel_dp)
 	drm_info(display->drm, "Applying Enable DPCD Backlight quirk\n");
 }
 
+static void quirk_dp_link_status_unreliable(struct intel_dp *intel_dp)
+{
+	struct intel_display *display = to_intel_display(intel_dp);
+
+	intel_set_dpcd_quirk(intel_dp, QUIRK_DP_LINK_STATUS_UNRELIABLE);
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

