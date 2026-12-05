Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796464517;
	b=MYJHArwXTXeE6CSTwlbNiavXxbr1gTDvQ69CmU4787rKdEM6bVA44cZ9xIgkVzPGbJts
	 e6OWaJw5bZuB3mCj6LMRZ6sPypsQ4vOa/XsEPh8GM5Hmgp5dJL0xZDaU9meSgecM+pCRh
	 cLFhh32Rd269Wx+JGPi/pELVtJlbO6+VQUqEM09KcFUzFcdSr8dZiPsNe+NnetSR6sEsT
	 arRppx89Jwh7AoNG+z3VYOogtrCmWxOQNAdJCfPGHgoWXB9F800OQLeDKfZCpjVyS/8Vb
	 v/JgDK9cfxyhIR0ZarHMGTmcE2NZN4kgpDxVUCV+P2LiUoF6vEYJKtMfDS3HibwF4Dw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464517;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xbF+4UtWCgVXfxfKYQdAPX1tqYxmxpoR+wdo9gqJfQU=;
	b=vdvehrlSSndnlXQ+/KPp4LzK5i5ZrPASWuqSVXYfXB+ZMMrqvLTr4CPiRE2uzoKB1klb
	 XWC7vsgueTJ64bmopsIk3dGIw40E5bZ7rswj1NGDQpISxEcJYH9sBzyCpy0spW7F1kTwA
	 fr5Rw2hkzGLDzKM/+FPKCXuweFbBU4TjWW2VpMFGdIA0UJOLdJbTXqjRnC5O9UDevMtAY
	 eKfjZ9lJw+nFFbC0EpJK5NSdR9oC3n9AfbI7Q72kBjHCs3lCVmfMlOhCZxPy4VpnDFxcy
	 Dbg8UFA2NqWDptrueEP5H6YKmPPhw73SXhBS3WcudFU8/0JFybMnV7ARRzVN/8Nupzg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oRVdWJ2p;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8A4F606A322;
	Sat,  5 Dec 2026 09:55:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oRVdWJ2p
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796464517;
	b=u42rfe8DKNiAhn3enFJUVmwCrRNqEqOuDDNyXF5nNn/3K4W9OziZXyZwGcv79KHHNnlx
	 RebLxvvGSYYhUM4574FSYmtmm/iHP23kodsBp6fTSXh1q2dDCZqn6zvG7H/J3MMU88Ynw
	 B9vhNTmUvXbhwb4y2I/YhmguSYwa2QTaNEM2FzRc/Z1akiyGx52TX14nMNF3FB0c9nFLT
	 L/1N9kOqoq4W5iq9GAATybDKWepNXWXoJ2vm2bQf5oGadznuiVRvz1idpPhO6oG5wsy8n
	 GpE+pG2741XLfGUZl926Su9NwLe/Now6ITwjH2Hr1jilXU2hD3ypyEXql1xZX/kUMrA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796464517;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xbF+4UtWCgVXfxfKYQdAPX1tqYxmxpoR+wdo9gqJfQU=;
	b=zpfwTaz7K89XHb1EYTyaq41K7duqLSWwo1m4T5MS8b9UlkKqjC+LDLo0hLUI8kX2mirE
	 UxZwmQT37ztgYwUnjgIGq/5F8LPo2SOBTVahflzkCJatENofUowY3dCf2w0Bftr5Zq/Qn
	 UAYZovvWJqDwXVButS2cCV+Txoq0ECjahp409Chn4za8QhH2ljI4eo55xdVLa1yLhTJU7
	 5w/tU4dFT56UKFe6M6mWd33s3vcYMPExfecVRjne82khyLnTsN9kLJIlO8QARj8cSlQYm
	 t7COk42I9NYFAeCwvlb/5mhHNQq7/drEAWkOtw5UqqPgu7g+b59SsrGxyZeDNF49eQA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CD5C41F00A07;
	Sat,  5 Dec 2026 09:55:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796464517;
	bh=xbF+4UtWCgVXfxfKYQdAPX1tqYxmxpoR+wdo9gqJfQU=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=oRVdWJ2pbsNWP1ykfe73yVNVcO4bx8BGqDRg1I9pGF2gG30qCeL23IW9xSs+9pVWf
	 qXg2FVSKdRKMoTFKWYVv0ifD16m5NKOR5XaR+pa7K+C50mFvW/8gGeYstPtseLZmQv
	 W2lqJpkU0HKAR/ucrEXb2S2lOf1mmABFz2JSUEEyUea4pdHDnjLvq4ED3mhWZddnnu
	 PyYmNz7/LHaxt87+wscMQStX1chXMVstPOZ23DLkgXxxqGBSE60kjm2TgubRS1v3XV
	 29OxVu0vYT3BX+adDeqbRPHcs3INbV4C0iAnsGTsFthpBUhKK8mBA19OTOOfzXbF1n
	 +Cpat5n+8aiRg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 319F850288;
	Sat,  5 Dec 2026 09:55:16 +0000 (UTC)
From: Jens Glathe via B4 Relay <devnull+jens.glathe.oldschoolsolutions.biz@kernel.org>
Date: Sat, 05 Dec 2026 10:55:11 +0100
Subject: [PATCH] drm/msm/dp: write the Qualcomm source OUI before eDP link
 bring-up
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
Message-Id: <20261205-dp_send_qcom_oui-v1-1-b0b2332dd226@oldschoolsolutions.biz>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MQQqAIBBA0avErBPUSrCrRIjkWLNISymC8O5Jy
 7f4/4WMiTDD2LyQ8KZMMVSItoFls2FFRq4aJJdKSD4wd5iMwZlzibuJFzEttNJ9h9bbDmp2JPT
 0/MtpLuUD9sJ0YGIAAAA=
X-Change-ID: 20261205-dp_send_qcom_oui-9196943eafa3
To: Rob Clark <robin.clark@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Jens Glathe <jens.glathe@oldschoolsolutions.biz>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796464515; l=3411;
 i=jens.glathe@oldschoolsolutions.biz; s=20240919;
 h=from:subject:message-id;
 bh=ldgAOAJU18c33NXUX7G2+gAESDu8iAT0ykapQdZml80=;
 b=DshDMpRG792Tg0oj13iNZEED4bN7sGMwCSyGnhOF3D9HE3Di/S1JBjHJFJN8+hxcJR2b6R2HO
 aVyrq0J8nwWAf6LbmeukC3Buz+CJgaYR/79KouLXzdbjkrNpjEls9GJ
X-Developer-Key: i=jens.glathe@oldschoolsolutions.biz; a=ed25519;
 pk=JcRJqJc/y8LsxOlPakALD3juGfOKmFBWtO+GfELMJVg=
X-Endpoint-Received: by B4 Relay for
 jens.glathe@oldschoolsolutions.biz/20240919 with auth_id=216
X-Original-From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
Reply-To: jens.glathe@oldschoolsolutions.biz
Content-Transfer-Encoding: 7bit

From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>

Some eDP panels, e.g. the Samsung ATNA40CT01 OLED on the Lenovo IdeaPad
Slim 5x, only accept DPCD backlight writes once the source has identified
itself through DP_SOURCE_OUI. The UEFI GOP writes the Qualcomm OUI
(8c:fd:f0) on a cold boot, but the panel forgets it when its supply rail
is switched off, e.g. across s2idle. The panel then ignores the backlight
brightness writes and stays stuck at maximum brightness after resume.

Write the OUI for eDP sinks from msm_dp_display_prepare_link(), right
after the PHY is up and AUX is usable and before link training, which is
also where the panel has already been prepared by the panel bridge's
pre_enable and the backlight is not enabled yet. Like i915 does for the
Intel OUI, read DP_SOURCE_OUI first and only write it if the read failed
or the value differs, to avoid clearing any sink state by accident.

Use drm_dp_dpcd_write_data() to check the transfer size as well as the
return code.

Root cause found by Stewings, who diffed the panel's DPCD between a cold
boot and a resume from s2idle [1].

[1]: https://github.com/jglathe/linux_ms_dev_kit/issues/102

Assisted-by: Grok Bot
Signed-off-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index 29032fb61443e..d4bf60e7cec2e 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -628,6 +628,32 @@ static int msm_dp_display_set_mode(struct msm_dp *msm_dp_display,
 	return 0;
 }
 
+/**
+ * msm_dp_display_write_source_oui() - tell an eDP sink who the source is
+ * @dp: main display data structure
+ *
+ * Some eDP panels only honour their vendor specific DPCD backlight controls
+ * once the source has identified itself via DP_SOURCE_OUI, and forget the OUI
+ * whenever the panel is power cycled. Write it before the link is brought up,
+ * like i915 does, but leave it alone if the sink already has the value we
+ * want, so that no sink state is cleared by accident.
+ */
+static void msm_dp_display_write_source_oui(struct msm_dp_display_private *dp)
+{
+	/* Not const: drm_dp_dpcd_write_data() takes a non-const buffer */
+	u8 qcom_oui[] = { 0x8c, 0xfd, 0xf0 };
+	u8 buf[sizeof(qcom_oui)] = {};
+
+	if (drm_dp_dpcd_read_data(dp->aux, DP_SOURCE_OUI, buf, sizeof(buf)) < 0)
+		drm_dbg_dp(dp->drm_dev, "failed to read the source OUI\n");
+
+	if (!memcmp(buf, qcom_oui, sizeof(qcom_oui)))
+		return;
+
+	if (drm_dp_dpcd_write_data(dp->aux, DP_SOURCE_OUI, qcom_oui, sizeof(qcom_oui)) < 0)
+		drm_dbg_dp(dp->drm_dev, "failed to write the source OUI\n");
+}
+
 static int msm_dp_display_prepare_link(struct msm_dp_display_private *dp)
 {
 	struct msm_dp *msm_dp_display = &dp->msm_dp_display;
@@ -653,6 +679,9 @@ static int msm_dp_display_prepare_link(struct msm_dp_display_private *dp)
 		force_link_train = true;
 	}
 
+	if (msm_dp_display->is_edp)
+		msm_dp_display_write_source_oui(dp);
+
 	rc = msm_dp_ctrl_on_link(dp->ctrl, dp->panel);
 	if (rc) {
 		DRM_ERROR("Failed link training (rc=%d)\n", rc);

---
base-commit: dca2f1b25860f8caa0406f858e76a3a21671a012
change-id: 20261205-dp_send_qcom_oui-9196943eafa3

Best regards,
-- 
Jens Glathe <jens.glathe@oldschoolsolutions.biz>


