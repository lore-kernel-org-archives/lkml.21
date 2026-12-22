Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797971154;
	b=XgSGoCt3okn68XhqrC4TUOthCDd3R5UmZQ05nOVwNF50zkTZJuEp/EFWA5KRUe0I0hle
	 /jlCLV1HFbBXBIuSKisjDDdn1MvUzwgNtqLh2A0fPG1asqtiuDaiyZJtJyti1lTl7SJfL
	 U0+dzvzR6xiXsICD+m1Pe3NjheoCsoFc0AbWoh+LIowhomB5KfYzpaDALUok9F+5uVxMh
	 2LobIsKRAT7bC+/xJEW2M7tDkcK3itnE2cGzBDwxeSzigA/acOyXO0MYQ8Kg5VI6Ka8B5
	 lcrttdpfTvpW2GH00kG/H4k7cJ0VW3nh1AGC997jg8ZFvDFoIxpFFw9jGy/hTkj/BAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797971154;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kO6Dp5vrMznwZ46rxwvzV7DM9WmBUVW2M7xkYJuRDS0=;
	b=wsHIsyIo5dXD0xCmoxGczzNNX0Em+xWd2feDS1wABIVMAfbXViC2pvT/cnCIilxG3yu3
	 pepMao6/JgRl9cOED2Tkswa912NyxCpouMDl8avPL+tNLZpfP/1iuIrthiLoKY+06GyQ0
	 flBbO+zgN9R3SWje4WSicMyPoHT17fyrG0Vwz7hlMGH1b10utI+sXorYpnnLwtysd2koi
	 rA8i1xBgnA1sRQ2oXPTx5NJUs2ic93W5bmg3Jaub1SKJeV62Mukoi45GurNlpDVCbbXTi
	 JBftTy2SBzQ4cYTEU4cO+EvavWHHXbz+7+kAhzQ1//fbavcI1yQqLP+BUAsKbgFYOJA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aHZmkNmI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FA01606A31A;
	Tue, 22 Dec 2026 20:25:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aHZmkNmI
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797971154;
	b=bCRhgpq3PvR3JKJTZi79qSzyrLIvTq/xzG2cK/VelIgWtqOR2VxmYD9GX+aujq+loBs3
	 hYDaJaPnwBlfYYC0xRgs/+Hed8dgzArkBL5PbZNI19St4xgyeizBzVcGJpe4FoDi7XWjV
	 aaZNW6MOyTAJseWUbhAiTyO8GvDq+d1PddouLikOBvSpUK7QE2tDAjset8D3idWiTTV9G
	 ne7ZYBHPJaLjhyFg5oSATGfzAWkeFkxUpMcNnm3h8u85+971Tfd8RMtEKqvcnlp3LMK0K
	 ePj754AS0h48DrvI75nJE7gMZbQDOAvmRTGhR0mGqmOnuej61qKG23kgxA61pI2MGbg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797971154;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kO6Dp5vrMznwZ46rxwvzV7DM9WmBUVW2M7xkYJuRDS0=;
	b=ceIxEx9t5PqVvbfoVKRSLqUapghVEL9rPIIuW0CIR9nqz2hHC60uBI4IHbD+f7ywkQyc
	 +CdDkN0Zbb4NeJgkLl6E7erG4+bsyYpzu9XJV+shzVpQxDWqFRFKvIUzPIbJcetG0W4ZP
	 75Su+8ikiEX6BxYfm4lK62TyUlO46Sv5Dg3j1WDQEyNbFerUM9POGTJiw3a5RciWiVHnQ
	 StfSxmVjgXfI4bgj3iQWv4OL4+BsfAOAP2/LJvmo5vzflpJZrIMZHhN2lkVTiRJmuItsz
	 Yy3z+5nKOZfmUo426EgAzJsfbEA6mnaplmLVXKDEGmAbfo6FTnGrp4wMaeBmHIo+mdA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5DE2D1F000D9;
	Tue, 22 Dec 2026 20:25:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797971153;
	bh=kO6Dp5vrMznwZ46rxwvzV7DM9WmBUVW2M7xkYJuRDS0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=aHZmkNmIbG6THZOSD2XAkE3lNr6KVfj8CTpslqWOAJqH2Fc+lM3uaUNqGJdX56XcL
	 HMoIv15SPcVDX7WJpRtNjq6IGdTK1D/qwsrbxbqfUYvrCDkDnjGQFdQjYGOkHcKurj
	 bsxdhI/jwpLUc+nuj5zbZizBdhP4hrI3n8eTm6H88GfDDjA+5gTg+qWh9lO9l3Nawi
	 rIMVpi1JhC/vBzR7JYwhqM5rBTGWo67SYTSqhNUySk7La4SRX5GVE4hw+wgkRHJ8HT
	 vbpieWEinaQgdmW6PKqC2yF+7Y9/R3jMtnh2JGpTZn4odAOkjSY/deFNdGJhLawjt/
	 MYbPJY6Zvs+FA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B00E756A94;
	Tue, 22 Dec 2026 20:25:52 +0000 (UTC)
From: Jens Glathe via B4 Relay <devnull+jens.glathe.oldschoolsolutions.biz@kernel.org>
Date: Tue, 22 Dec 2026 21:25:45 +0100
Subject: [PATCH v2] drm/msm/dp: write the Qualcomm source OUI before eDP
 link bring-up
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
Message-Id: <20261222-dp_send_qcom_oui-v2-1-9ee0346f01f0@oldschoolsolutions.biz>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32OUQ6CQAxEr0L67Rq2qyT45T0MIcAWaYIUt0BUw
 t1dOYCfb5J5MysoBSaFS7JCoIWVZYiAhwSarhruZNhHBkwxs5iejR9LpcGXz0Yepcxscptn+cl
 R1VYOYm0M1PJrV96KyB3rJOG9Lyz2l/6RLdZYU6c1OofeI2ZX6b02nUiv0s9TfKfHmj9QbNv2B
 XtXzBa9AAAA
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797971152; l=3263;
 i=jens.glathe@oldschoolsolutions.biz; s=20240919;
 h=from:subject:message-id;
 bh=NJk5pvmq8Ya6QCKuPhcpM5/hMiCx9tfEXLTKyKhLc4E=;
 b=qRJQrE+VAjO4SjqGFGHs0kGC/eJFJfySEL2FkF6yHV3JQF79bZYZXS70PBAj4yOQ4+b0HHcsT
 6W6pOz4Q4ipCtXxmQ+UkGKLj4fBWR2NhO88rmEiRye/TVTOngOOWfmt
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

Signed-off-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
---
Changes in v2:
- rebased onto next-20261221
- removed the Assisted-by: Grok Bot
- cut the reasoning comment for msm_dp_display_write_source_oui()
- Link to v1: https://lore.kernel.org/r/20261205-dp_send_qcom_oui-v1-1-b0b2332dd226@oldschoolsolutions.biz
---
 drivers/gpu/drm/msm/dp/dp_display.c | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index 3493cffb989a3..e61c5fa1d50f9 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -645,6 +645,26 @@ static int msm_dp_display_set_mode(struct msm_dp *msm_dp_display,
 	return 0;
 }
 
+/**
+ * msm_dp_display_write_source_oui() - tell an eDP sink who the source is
+ * @dp: main display data structure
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
 int msm_dp_display_prepare_link(struct msm_dp *msm_dp_display)
 {
 	struct msm_dp_display_private *dp;
@@ -672,6 +692,9 @@ int msm_dp_display_prepare_link(struct msm_dp *msm_dp_display)
 		msm_dp_display_host_phy_init(dp);
 		force_link_train = true;
 
+		if (msm_dp_display->is_edp)
+			msm_dp_display_write_source_oui(dp);
+
 		rc = msm_dp_ctrl_on_link(dp->ctrl, dp->panel);
 		if (rc) {
 			DRM_ERROR("Failed link training (rc=%d)\n", rc);

---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261205-dp_send_qcom_oui-9196943eafa3

Best regards,
-- 
Jens Glathe <jens.glathe@oldschoolsolutions.biz>


