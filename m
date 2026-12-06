Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796592763;
	b=nJo5CpcTEB1p0HpTqa8KUkay358RkGWGFF3NDk/feGaen4rGU/wcZH0+pfpi0FBBtfSR
	 bx6c+Jc+mYmyYWj/NixneOySHssPFVbe28cGrGt6gvXSu+dqb8uLVgz/H+czD2NoKA3Hx
	 0yPySJEI7iOMxRTYfY9lYRG1K7iAEUJgNSYPbslDIIxvl54ODb8t0Hk229K3GlIWrrAzB
	 uEFlY9yb2bj/Zw/NnSpMH9oxfWEPLoOSgOpH/sSdg7tV4/A0UC+f3lGJ6ToHKI90NkcA8
	 W3ZJ/EAPMure4cjj/f9rABAl4ptOFhLL7AYEpltjrlLxQNwlIbOitHirSQ3oqcByfUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796592763;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=q2LcB36JqnNq6LDnH7a4LKOgMFq6+Q1yW+ffJce5yIk=;
	b=elZG0VgejKdYT3gn212KJf2Fz0Hv+0ajgHynWPHOUeWzaX59PIESoUtGilvgxOCyvw0A
	 aow6c8eJZv0fzuRxtyUxrTSe99J0u6uBQ6xPLvlG2AevtElBf0alyFDPbUNSKI+dF1j/S
	 eE++Wd35oBWlHy3GjEWDeItk/cKEgabbdiunhQ19eLse6pdYrXmkcaaS+CxXwwjXpMD57
	 iYDElmsfZrVNf382NHdu/Bn/G6vKS5d4WKReE9VlwW+G75H8BTeBR1zviTR/LlmBvSK+b
	 SoxbyQzXwClkqltfJLL7DKM5EZVtg23KAUkUoweQagtt/Ll+MTrwbyEiefXGJtqbkdA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bXPc6prB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84693606A334
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 21:32:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bXPc6prB
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796592763;
	b=fk6w5EwpRGXSdT0Opp273LCv/Zvaju8HqvoMeX9p2Xnv5ytSkpnNx9sJ6n9JsRMa60Vg
	 cVJY52RMGpA5nik//lxXGFwPYWa6thqmjRffRH3kjHvb+yvrPjkS/vQAbW6PgbMSvMZEL
	 YIbBPC5IBaczackNJzayRZSdxQLnraPYMin7ZBlsObIbct99XHhpdpQhQ0Ax//f4Gi4Cq
	 92mk7mNCIwRJ+7Lr6qDW16Uu+gYVIpSqXOD2EBmj/yEPbO1J5O8iosCRaf8qUpSTi0qHD
	 qFlee8jQPw/sRKLlMq3ndkLiaTLIqTED27v33SoZq0Fdfh3Ahc1vxwLSavXZA4GFkaA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796592763;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=q2LcB36JqnNq6LDnH7a4LKOgMFq6+Q1yW+ffJce5yIk=;
	b=kjiFhlEzZ7/wkiHSEe5eOJDogW381k+saK7hmycw5mQsqQ4MXcIIQ7mhbQK74DNZNxei
	 skcA9XHcqbdsYTEEtXl1V8KpQGzefHQ68v6gVHww35XssVed2ckACUI4kPo8Dsk8oXxTr
	 YkmTgUYW5oxC0ZOh1tc//0oPEAWsaZ51v3tVqXiVU3x3YPDwLSlwFRRRz1oGDloOVsV6n
	 2DkD8om6esC/NHgbd+LBOxp1ye58hF/yAtBAJ0MnTyE7naUCK27Z48m59XbVsSJNY65za
	 g7jbnFgqwV6V9U2mc6YbS3aE6dHeRFBwIMhTxbCr2q763n+91FuFXh4o3ncOJvWZs2Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A86321F0092B;
	Sun,  6 Dec 2026 21:32:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796592763;
	bh=q2LcB36JqnNq6LDnH7a4LKOgMFq6+Q1yW+ffJce5yIk=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=bXPc6prBu8/Ued47b/Yjp8Q7U8w4/h1UZyUNkj0rddIXB9TQI5X4nEtA57+mww+d5
	 6pio5LTL9A4MrxQrTp7MHY35mxgB6gRxVrsT6SxNKzVmz8ygvcLAcQN69kKM6LoKxY
	 +ylvDg+sH0i+zIWKRkaNA12rdnFqcpsYISOdd8q89Yhj7kT/ZfIZ4WlU2pVN1sxAGt
	 JhCNMvyEFodRurqCs/OTQhsPs/ZSWPd1dHUDxqERYR49eni7eQRLzG5wFb9uPqwxLV
	 CZijsvdusAiSqn1b0izjZ8Pq66y03JVNsGGPhSDXIeVh0Myu6QbYSWNK/7fbkFarhX
	 +ucvxZtaajDxw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 36C2A5095F;
	Sun,  6 Dec 2026 21:32:42 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Sun, 06 Dec 2026 21:32:41 +0000
Subject: [PATCH] alarmtimer: Define wakeup_ctl only with CONFIG_RTC_CLASS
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
Message-Id: <20261206-alarmtimer-unused-wakeup-ctl-v1-1-046e3a811a93@iav.lv>
X-B4-Tracking: v=1; b=H4sIAHjUFWsC/x3MQQ6CMBAF0KuQWTsJbZCAVzEuSvuFiVDJlKIJ4
 e42Lt/mHZSggkS36iDFLknescBcKvKTiyNYQjHZ2rbG1i272emyyQLlHHNC4I97Ia/st5mbrvM
 Ivbn2dqBSrIqnfP/9/XGeP7XS0ShuAAAA
To: John Stultz <jstultz@google.com>, Thomas Gleixner <tglx@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Miroslav Lichvar <mlichvar@redhat.com>
Cc: linux-kernel@vger.kernel.org, kernel test robot <lkp@intel.com>, 
 Igor Velkov <iav@iav.lv>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1609; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=Z92Zn1/Br2Ysf7hQaT1nK3Pp4BVv8m3FrGtRfQJP9YA=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNmiVyob9MRDrhzsbs92PWg9SevlrCcszSyfL/YVp38zf
 hjSqX+no5SFQYyLQVZMkWXCIY1bGUuu/vX3MH8AM4eVCWQIAxenAEykagkjw3+2nO9F96Yl7Xn6
 hvfO/s3Kitue5sxJYtzm79X+mGVPqg4jw1bGb6zHFT6Hru7KnMG8Wrp/bs6J3bwv/+TLOW7wCFl
 4gQkA
X-Developer-Key: i=iav@iav.lv; a=openpgp;
 fpr=90C228DA68A4D5FD4F4837E03297958BEA5F7903
X-Endpoint-Received: by B4 Relay for iav@iav.lv/default with auth_id=1060
X-Original-From: Igor Velkov <iav@iav.lv>
Reply-To: iav@iav.lv
Content-Transfer-Encoding: 7bit

From: Igor Velkov <iav@iav.lv>

Since commit c82831781ec2 ("alarmtimer: Replace the freezer delta with
per type expiry times") all users of wakeup_ctl are under
CONFIG_RTC_CLASS. A build with CONFIG_POSIX_TIMERS=y and
CONFIG_RTC_CLASS=n warns:

  kernel/time/alarmtimer.c:66:26: warning: 'wakeup_ctl' defined but not used [-Wunused-variable]

Define it only with CONFIG_RTC_CLASS.

Fixes: c82831781ec2 ("alarmtimer: Replace the freezer delta with per type expiry times")
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261206215200.6PPpY1Jg-lkp@intel.com/
Signed-off-by: Igor Velkov <iav@iav.lv>
---
 kernel/time/alarmtimer.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/kernel/time/alarmtimer.c b/kernel/time/alarmtimer.c
index 02cba70b36ec..281b24bc71e8 100644
--- a/kernel/time/alarmtimer.c
+++ b/kernel/time/alarmtimer.c
@@ -53,7 +53,7 @@ static struct alarm_base {
 	ktime_t			freezer_expires;
 } alarm_bases[ALARM_NUMTYPE];
 
-#if defined(CONFIG_POSIX_TIMERS) || defined(CONFIG_RTC_CLASS)
+#ifdef CONFIG_RTC_CLASS
 /**
  * struct rtc_wakeup - State for waking the system from suspend on alarms
  * @rtc:	RTC programmed on suspend, NULL if none
@@ -67,9 +67,6 @@ struct rtc_wakeup {
 };
 
 static struct rtc_wakeup wakeup_ctl;
-#endif
-
-#ifdef CONFIG_RTC_CLASS
 
 /**
  * alarmtimer_has_rtcdev - Check whether an RTC can wake the system for alarms

---
base-commit: cf991ba56293172546a929eac2ce2a40d80975b4
change-id: 20261206-alarmtimer-unused-wakeup-ctl-488ced91592b

Best regards,
-- 
Igor Velkov <iav@iav.lv>


