Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796889488;
	b=OiiLE+Z6/SkhDTULw9pLQ/aJ4ygO+BYL7COWGSWwEZmY4xzQTTu/BPnGHOtvL5F8Jglb
	 msLDw4M1+uke6mMoxpxbYth56hS1iHi0ViROhj7newy6N54zVRAlIX8JXKlcNA5LDSH3e
	 G6xZOwJ9vq2LWjyz2SxzRkrho6Eztlvo6+rMMA2pKube6rbOPp1Dn9rmDzNP5Aa2LdGfi
	 d1xPi51zKijKXmOUykapNphoRT+J2TE83iUjRiS7ek02FZU3wnrnTT1noNhkd+L2BEip3
	 pOKz6DnNykIxlzsRExIQ+GRSXiDUCK8sKcEM02hAg1EGFzfHZfKR2S41ZZm3jugFJGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796889488;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=DLV+IZtUzzCZLfLXpt8kG6sHCBqQfYH6rL8yel9DOdc=;
	b=fPQrX3yaPMQnlMDF9SMUSuvAuqXeeiDaHFq0TzBpAYFwnl0jPB14g4wp/5o/DFRYrkUM
	 4ZX253HzhQUn4NeDScS4J9c9FmrBuTktWPo9Yuuj1M1IXzNc+ay4wcEmBIPe6dnrWrIvS
	 hPS2WtycuI/yaPfZ+I4b2VsC/mNfIfadM1/k4jsjKsu/nHt9XCmRdDVW/UIUcJuOG3sn2
	 xGMuc4fImdY+2rVR2nM6lH6SqU5S69J1X3FSP4Ryx6kN3Ns36We2LBU+ahKDDbD51D5kP
	 mJ9Zkp4zdXQ8uRN5rDW7i4GdagisxmSjYFxCml7nIG+ZvdESLTiwEr4cjZuQL3ysRPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=w8DDdD9O;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A423606A32D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:58:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A423606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=w8DDdD9O
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 316274E41940;
	Thu, 10 Dec 2026 07:58:04 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 04752604ED;
	Thu, 10 Dec 2026 07:58:04 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 0C91E11ED04E5;
	Thu, 10 Dec 2026 08:57:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796889482; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=DLV+IZtUzzCZLfLXpt8kG6sHCBqQfYH6rL8yel9DOdc=;
	b=w8DDdD9OWW2YHqDCDywYw/Bvid9o3XbSbWky8KAKcykcjPa62tSDGa3C6jlWZPD0KBBvCo
	0/JSR+PniIKcXrufjyvcJgrXAfp1rtTovI7ZOL2esQ1u9OiRB0DMCUKWOQpVI0Lh2idWAl
	NaVcx0XV5IzXJQ332oP7R6Q2uwZV9s47+cUizcGB8mLpw8WX9TB8QxGCxWKRiqJETW6Tcx
	oeUbTvD3eW+cd9N8hASeJ2jfjwgTo3/M4axhbBZZKBRDPZecJ73GlAn8UB/C89ao1rwUeN
	SixoE8hB00dEzWJbT8pj7LfqLxsm25nzUGHs5xvfFRcv+yK3Zscc+51RKb6Zow==
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
Date: Thu, 10 Dec 2026 08:57:53 +0100
Subject: [PATCH v2] drm/probe-helper: reschedule output poll immediately if
 a delayed event is pending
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-drm-output-poll-10s-fix-v2-1-3c8864e05431@bootlin.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WNQQ6CMBBFr0K6dkynIBBX3sOwoDDIGGRIW4iGc
 HcLHsDl+/n/v1V5ckxeXZNVOVrYs4wRzClRTV+PDwJuIyujTY5GZ9C6F8gcpjnAJMMAqD10/Ab
 KSk2dTdNUFyquJ0cxPp7v1Y/9bJ/UhP1ub/Tsg7jPoV5w7/23LAgIWd7VusT8goW9WZEw8Hhu5
 KWqbdu+qBqC1NIAAAA=
X-Change-ID: 20261204-drm-output-poll-10s-fix-e480efb33307
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Daniel Stone <daniels@collabora.com>, 
 Marius Vlad <marius.vlad@collabora.com>, 
 Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
Cc: Hui Pu <Hui.Pu@gehealthcare.com>, Ian Ray <ian.ray@gehealthcare.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 zhou liang <liang.zhou@gehealthcare.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

Before commit 9499d3bc41a2 ("drm: Send per-connector hotplug events"),
output_poll_execute() used to always send connector hotplug events when
mode_config.delayed_event == true (which was good), without taking
mode_config.mutex (which was bad).

Since that commit, it always takes mode_config.mutex before checking
mode_config.delayed_event (which is good, because delayed event needs to be
read-and-updated) but at the cost of having to reschedule when the lock
cannot be taken.

So now a delayed event could be missed for up to DRM_OUTPUT_POLL_PERIOD,
i.e. 10 seconds. This happens frequently (10~20% of the cases in my tests)
when writing the 'status' sysfs attribute, as in:

  echo on  >/sys/class/drm/card*/status
  #or
  echo off >/sys/class/drm/card*/status

This is because:

  CPU0                                   CPU1

  status_store() in drm_sysfs.c:
   * takes mode_config.mutex
   * calls connector->funcs->fill_modes()
   .   -> drm_helper_probe_single_connector_modes()
   .      -> dev->mode_config.delayed_event = true
   .      -> mod_delayed_work() // with zero delay
   .                    `-> wakes -----> output_poll_execute()
   .                                     -> tries taking mode_config.mutex
   * releases mode_config.mutex

The CPU1 code sometimes runs before mode_config.mutex is released by CPU0,
and in that case output_poll_execute() reschedules 10 seconds later. When
this happens, a display or panel will react exactly 10 seconds later.

Avoid the 10 seconds delay by rescheduling almost immediately when a
delayed event is known to be present, so it will be picked up very soon.

As an unlocked read is added, use READ_ONCE() around it and add
READ_ONCE/WRITE_ONCE() elsewhere.

Fixes: 9499d3bc41a2 ("drm: Send per-connector hotplug events")
Co-developed-by: zhou liang <liang.zhou@gehealthcare.com>
Signed-off-by: zhou liang <liang.zhou@gehealthcare.com>
Signed-off-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
---
Changes in v2:
- add READ_ONCE/WRITE_ONCE() (sashiko)
- use mod_delayed_work() to avoid up to 1 second delay from
  reschedule_output_poll_work()
- use #define instead of hard-coded msecs_to_jiffies(10)
- Link to v1: https://patch.msgid.link/20261204-drm-output-poll-10s-fix-v1-1-46fa0816517b@bootlin.com
---
Changes in v2:
- add READ_ONCE/WRITE_ONCE() (sashiko)
- use mod_delayed_work() to avoid up to 1 second delay from
  reschedule_output_poll_work()
- use #define instead of hard-coded msecs_to_jiffies(10)
---
 drivers/gpu/drm/drm_probe_helper.c | 21 +++++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/drm_probe_helper.c b/drivers/gpu/drm/drm_probe_helper.c
index 856b40fdaac4..40b5b5a848ba 100644
--- a/drivers/gpu/drm/drm_probe_helper.c
+++ b/drivers/gpu/drm/drm_probe_helper.c
@@ -264,11 +264,12 @@ static bool drm_kms_helper_enable_hpd(struct drm_device *dev)
 }
 
 #define DRM_OUTPUT_POLL_PERIOD (10*HZ)
+#define DRM_OUTPUT_POLL_PERIOD_QUICK msecs_to_jiffies(10)
 static void reschedule_output_poll_work(struct drm_device *dev)
 {
 	unsigned long delay = DRM_OUTPUT_POLL_PERIOD;
 
-	if (dev->mode_config.delayed_event)
+	if (READ_ONCE(dev->mode_config.delayed_event))
 		/*
 		 * FIXME:
 		 *
@@ -309,7 +310,7 @@ void drm_kms_helper_poll_enable(struct drm_device *dev)
 		return;
 
 	if (drm_kms_helper_enable_hpd(dev) ||
-	    dev->mode_config.delayed_event)
+	    READ_ONCE(dev->mode_config.delayed_event))
 		reschedule_output_poll_work(dev);
 
 	dev->mode_config.poll_running = true;
@@ -637,7 +638,7 @@ int drm_helper_probe_single_connector_modes(struct drm_connector *connector,
 		 * locks. Fire up the poll struct instead, it will
 		 * disable itself again.
 		 */
-		dev->mode_config.delayed_event = true;
+		WRITE_ONCE(dev->mode_config.delayed_event, true);
 		if (dev->mode_config.poll_enabled)
 			mod_delayed_work(system_percpu_wq,
 					 &dev->mode_config.output_poll_work,
@@ -787,7 +788,7 @@ static void output_poll_execute(struct work_struct *work)
 
 		scoped_guard(mutex, &dev->mode_config.mutex) {
 			changed = dev->mode_config.delayed_event;
-			dev->mode_config.delayed_event = false;
+			WRITE_ONCE(dev->mode_config.delayed_event, false);
 		}
 
 		if (changed)
@@ -797,7 +798,15 @@ static void output_poll_execute(struct work_struct *work)
 	}
 
 	if (!mutex_trylock(&dev->mode_config.mutex)) {
-		schedule_delayed_work(delayed_work, DRM_OUTPUT_POLL_PERIOD);
+		/*
+		 * Cannot get the lock: reschedule after the default
+		 * interval, or "very soon" if a delayed event is pending
+		 */
+		if (READ_ONCE(dev->mode_config.delayed_event))
+			mod_delayed_work(system_percpu_wq, delayed_work,
+					 DRM_OUTPUT_POLL_PERIOD_QUICK);
+		else
+			schedule_delayed_work(delayed_work, DRM_OUTPUT_POLL_PERIOD);
 		return;
 	}
 
@@ -862,7 +871,7 @@ static void output_poll_execute(struct work_struct *work)
 
 	/* Pick up any changes detected by the probe functions. */
 	if (dev->mode_config.delayed_event) {
-		dev->mode_config.delayed_event = false;
+		WRITE_ONCE(dev->mode_config.delayed_event, false);
 		changed = true;
 		drm_sysfs_hotplug_event(dev);
 	}

---
base-commit: c157bf895df548f74ff90cc1ae63067ee5acac68
change-id: 20261204-drm-output-poll-10s-fix-e480efb33307

Best regards,
--  
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

