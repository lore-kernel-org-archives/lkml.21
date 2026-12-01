Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796124996;
	b=oMib/B/EABZeKchXy7CANGPAADqnN3I+3WB0AP36FoIyJQSKsBbBI7x8Y0m66dzBiTAM
	 Pa5UVBh61y+rSFpPsr7DKmPRbMwEJZ+/9JKHx+SzUQ2619+KiZKnY+7oDCJFL1Y3kLDDN
	 w5KbiLfOECDYih08ib2V24MtlPOKY9yP/d7cXdzErxrX3rxWcUGYd44+/QW/9LkD5XzYV
	 ddkC/N2wvwxDZb+vYwGTperEKl4HeeorJggBWp92T2pBlZeiDL9K9shwC6Z12Wd8SNc7H
	 BF7lDrGmFZgXD/POjpr0LlGFU1aeC4obyOafcXF1vk/jejLjDXeiwgBMmI8PBfMDNrA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124996;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bDE6I2wKpU+lsOuxehWZNiCItNBweksWlwIz80g02EE=;
	b=lnqBMEsPNrOpKdNtCgYxb6P1eQF18FK5gZ5iDKjNk0PeW9C9wrBGcmlUJVkAhetE/KBW
	 TDk/V6yCdN264t2D/IG9lD6BG/BzFAJ1Hn193Hu40N33ppREvVqIrP5fV8/6YBApY/neF
	 UcIbRFizZfA7m5Yr85XLpWs+GfLgiog91dQmznbLZnyRvjHuM6h/kMuhV42P1M/wWcHyb
	 EDptaIAZh/5jYw2W4zSb5BWn2TYLEaHNpp6tOLxoTimYago0582Cyo2YHEFpU27CEZ8C8
	 VmAjM9Sfagbmz89/FQ7vz3FWWVY7IT6VWv9JVWkNow7tcLifGg3APnUq8lX8BnhbkEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SmC1KUNK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B0A5606A31A;
	Tue,  1 Dec 2026 11:36:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SmC1KUNK
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796124996;
	b=FU3nJByGpjHcCmvQyJDTd+5k2nA8yvrHRLMcZQbSkmQdkCw8baLgubKlQyJ4vlxSaq35
	 ggkMv2RB7lWNRZRN6m5X8jbIApK5wb8WkvLsP6Jk8Wy9ntSMrbpS0C4DDrSsmFHagVa+y
	 Tq5tEC0C4jnGuXcsJUBcN6oMFaGLRv9GW+PxSJ40+y9eF3hOccx+4zrfeYki1LLmIqyGh
	 drw5ePnp4WD7OEDtI0hMNSHlKa+GEke4yT1Oi7K7x0eICxcODd7JGwno/ugIS/ZjAR/TR
	 M/Nt77W5Pq9Ip83mtPauTOZUk5GBmgkEUE8Q2R5lbeXGyLUKXgrD85tQACHd/4zPThQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796124996;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bDE6I2wKpU+lsOuxehWZNiCItNBweksWlwIz80g02EE=;
	b=YOcSHTvK5/YJzBm8/AjtVo625sEL1HWdNtECqJU6M6lei3mU3Dq/hXfkzWVtaluxAmIQ
	 KTYUfGswkuRvkdlgK1V+0w/sKRzL063L0QDrypXclTWfTAz2SRSlDRvo8FPejC6GyKnhC
	 Gj6rpuoYdC0ajCC0QX91OLzxpyrbYfur6Aw3Uc6AWUOzEqwKOHbEODuSUULADMefqYFCe
	 BnQuGJmRCZfyo1Bi8EX+kMRUkiPB7XeVrs3zhrwW4j7dSt5pZChIXvQlenHzZOpvyYBYH
	 ecxoTQcX5zRm1JQ0SA1QRRJ+rVVFBxSgWez5fpFWgzjwds4/zsqtyoXsG7wJaT8jT8Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8CD331F000C1;
	Tue,  1 Dec 2026 11:36:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796124996;
	bh=bDE6I2wKpU+lsOuxehWZNiCItNBweksWlwIz80g02EE=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=SmC1KUNK3Jop/sQ4DfJeT9ikHZiH1RnpJ/3dv0rt6fFIgM/0rkyNp2Bd0fuWyswfW
	 yTqAcN5dKLzRTTVWQ1fZtu11jwyDeqAJCaICdr75Kod6NlU+10Q/OSi7c155oGFBYp
	 Pnp5cQUVlXgD09vsjqIfbhEzqSn8CNJlm00C9nwtdnD5/8v7nnl7gPrMIDS8Wf0QII
	 fRSH+IDreCseqY0y5bl5RZ5PBaeSw1K+FwWtcMZYKxMbKdF7V2FhswWvWVUc8KncRl
	 wocFEPJDI9oKHYtKenJUmVJ6hz8u/fp2p+LrISz2LYbFZpK5bDjQ46X8pIKmKXsI6j
	 eim6/dDK3t9gg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D97614ED52;
	Tue,  1 Dec 2026 11:36:34 +0000 (UTC)
From: Birk Skyum via B4 Relay <devnull+birk.skyum.pm.me@kernel.org>
Date: Tue, 01 Dec 2026 12:36:34 +0100
Subject: [PATCH] soc: qcom: aoss: Fix the prevent_aoss_sleep message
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
Message-Id: <20261201-qcom-aoss-prevent-sleep-v1-1-aaf987147148@pm.me>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWM0Q6CMBAEf4Xcs5e0jULjrxgfsKx6BFvk0JgQ/
 t1THie7MwspJoHSsVpowltUSjbwu4rSvc03sHTGFFyofXCen6k8uC2qPNofeWYdgJEb10Qc3B5
 djGS2rVf5/Mun88b6uvRI8y9H6/oF/aN3gXsAAAA=
X-Change-ID: 20261201-qcom-aoss-prevent-sleep-7078e504ed88
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Birk Skyum <birk.skyum@pm.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796124994; l=1829;
 i=birk.skyum@pm.me; s=20261201; h=from:subject:message-id;
 bh=EEu4QjG3gSnJi+t2cka1Uz6yTwjpIMDD2HaA5ORJUK8=;
 b=3cbr8aJ3+RRNZ1dEERYQX9exXpnLuCrjhq1ETuT2bGfTdqdKnIX7CY6hTQMcmLZINyfB0/2VV
 r+VQRK/px6cB1TuvVtxtE9ZzQPA2A7wk4o0X+pZVwo6p9DelvrSmlGF
X-Developer-Key: i=birk.skyum@pm.me; a=ed25519;
 pk=larBsKApouuUWo4r/sm8B5rrJR9lnlpxuR0Cc29nYu8=
X-Endpoint-Received: by B4 Relay for birk.skyum@pm.me/20261201 with
 auth_id=1710
X-Original-From: Birk Skyum <birk.skyum@pm.me>
Reply-To: birk.skyum@pm.me
Content-Transfer-Encoding: 7bit

From: Birk Skyum <birk.skyum@pm.me>

The AOP keeps the AOSS out of sleep on {class: aoss_slp, res: sleep,
val: disable}. The prevent_aoss_sleep debugfs entry sends "res: sleep:
%s" without the val key, and maps Y, which asks to prevent sleep, to
"enable".

On a Samsung Galaxy Book4 Edge 14 (X1E-80-100), writing either Y or N
to the entry left the AOSD residency at 97 to 98 % of a suspend, while
the message above kept it at 0. Send that message, with "disable" for
Y and "enable" for N.

Fixes: d51d984c5525 ("soc: qcom: aoss: Add debugfs interface for sending messages")
Link: https://github.com/omacom/omarchy/discussions/15860#discussioncomment-19640176
Signed-off-by: Birk Skyum <birk.skyum@pm.me>
---
Compiled drivers/soc/qcom/qcom_aoss.o cleanly with W=1 and tested on a
Samsung Galaxy Book4 Edge 14 (X1E-80-100).
---
 drivers/soc/qcom/qcom_aoss.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/soc/qcom/qcom_aoss.c b/drivers/soc/qcom/qcom_aoss.c
index a6b673cd7..5ca8af4fc 100644
--- a/drivers/soc/qcom/qcom_aoss.c
+++ b/drivers/soc/qcom/qcom_aoss.c
@@ -498,7 +498,7 @@ struct qmp_debugfs_entry {
 
 static const struct qmp_debugfs_entry qmp_debugfs_entries[QMP_DEBUGFS_FILES] = {
 	{ "ddr_frequency_mhz", "{class: ddr, res: fixed, val: %u}", false },
-	{ "prevent_aoss_sleep", "{class: aoss_slp, res: sleep: %s}", true, "enable", "disable" },
+	{ "prevent_aoss_sleep", "{class: aoss_slp, res: sleep, val: %s}", true, "disable", "enable" },
 	{ "prevent_cx_collapse", "{class: cx_mol, res: cx, val: %s}", true, "mol", "off" },
 	{ "prevent_ddr_collapse", "{class: ddr_mol, res: ddr, val: %s}", true, "mol", "off" },
 };

---
base-commit: ef922b721a5e99348fc1f5801fdeb427ee14ee9f
change-id: 20261201-qcom-aoss-prevent-sleep-7078e504ed88

Best regards,
--  
Birk Skyum <birk.skyum@pm.me>


