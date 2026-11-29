Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795975680;
	b=WukFpHe9W0k2RYgHV5xK71RagkP4RL2retc87/w+0hmHEF5o18XEY1ccUyDJpy1l1NDr
	 sT4AHkoEd1+GJh17vn39kApmWKay5dCyHkGVTkDi057mtcUnYgo/ubcnbh0uuRGRDKW2Q
	 /oTWAxyguK1QgIIKIz12mrn4UP7GjThTs9S1xZbyGfN8hmq0OnmQ+gZ+SToDDXqCZwAmt
	 EQP1RpeA+EjVqyapNOoVVVuH5xhs/MkHlj+Myk6U01BRYmqcuHFijDjFvKoayQaGiTrbQ
	 gJik/EStcXF6oH0Ozd/mi+M2w5BrkGQCC0KB+o4QZ5rS2nzhXQu90J00RqaB54pC3RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795975680;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+rUQlrJM6V1zh1SgadBAYvYIUz0WD+g8jepXHHq1/VM=;
	b=yOXPm7MQUda97YfMufc05gA3l05BrOAFqHnSUcqLU+OXtd5gJLQ9QERenKoF8meMymm5
	 Sbsq84K/5RHwbo55PeznUp9E+3m3aZVnxNpyQwGGKD74F1jBWl5DV8gdyg+tgUG3l6/JG
	 EAyKBpmP4tT0c4L5Aa6XkUc07T00T3FjK3sgAO+k1sTbR11zc0ZBXKtnf3ChiK2cYXZR8
	 YypWh2ghBlVVNmvOkWZRLCffYH2i6oP2ukfKw8wwg1j7svJWsC+7xDvFVG2Are/Jm218P
	 O+oPD2rN35c8ak8QCCrNsEKdPhJmGSTHpcGcUT/9OgGF/YDfOElU8/PjlRS/h9qZK9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zCxABgbW;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DE93606A6B9
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 18:08:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DE93606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zCxABgbW
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c4322d310e7so650444666b.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 10:08:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795975679; x=1796580479; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+rUQlrJM6V1zh1SgadBAYvYIUz0WD+g8jepXHHq1/VM=;
        b=zCxABgbWf3DAb9t94YXyadnpG4O5hpacZIN1Py5k2hUesGMiZ4uLIxhYYimex/8Dvp
         cYbclwWbfCUqi+QFbJfUnW/d2l+4IM/0hQNQS2+mwVNE6sIj1MXjF8WwJmQEigciUtsm
         TZ/Po9SCiGbqOrVxl2kHm1YCOCy/JzbwJGiUKnicKY3ljJSVoLgeReFzmMPlU0VMhagL
         +XY4xfUvAzUhps9iG8tX0O1F6HR6zPJK2BYxZYb8WVzaM9xaR41sAHFnLMlP1WfyWZpa
         QOSoogPlDDtULknNV/z97gDOaXPYCzg5ukuRzeCNi+qq/CowLNq/ctsFbdv9Iongy809
         bTjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795975679; x=1796580479;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+rUQlrJM6V1zh1SgadBAYvYIUz0WD+g8jepXHHq1/VM=;
        b=T9nmJa/hfom4b9eOOqfVm4fTCur5SpWeZiNLclib4aub0SI9hPH5hH9XHnP5WvYIij
         7vi8EhdHtYCbZDza4sE/Jq0np0CKHSmz09B4GTl+LrOITV9Lf3RvyPNQOkNl/6Kxl7j9
         ANRGgYNgrNAQ1uO8Lh4NtMN85PRzuLO5bZxNWwW1O/7QROEM+9cyNvJ46Jt0L1O9fKYd
         Mdl3s4dM8mqnrF9ebhNC5YvDKkHAVpbHgkKk63SmRW6gf7MKFju3CF0S8iQv7bXAWLHQ
         wsobTolN57Q4K+AOmVKNDX3oOQJHB44fl6PGYk8nT/1ZBf1mMQlWVrYt+doHVmGcdu66
         7kFA==
X-Gm-Message-State: APuU4Z9T0R5Lsya6PuGh2jYtf+kJ8KTGbB++pgNS3BNGON/Sn6BEIc78
	CoODWmfSVzjm2en/+cs+4el3Ig3w30XdfjuzEYI/mREziipJfFrV2UNTvEfCDQ==
X-Gm-Gg: AZFdTZdRI3ns1LQjx2+nWPkJoy6qdD47qkhKX6pe1A0uAVsy1u+fh21+uRtwgcGofAj
	4f4Oj0qgQPudtXciSx7uUMf/ZDSoMAqtydk7ziX+4v0C7iMzuigIBrdncz67SeuAgNqHkUI+emk
	+2a8qCNgJ0lG3eK48Ue9+b3+sj4yRLh3+H6tBvmcAD3J3inVfyRjJ1wZJkuCTrTyTi/bsJkC+y+
	aaGHHN4I83gYfQGJfD811/cq0/GarDyWx6ADnQv/M6QaFN74VpPUJauv91PZzjyvY7o1TMFlGqM
	lziQaW7sxfuH+R8Tvs67iWcQHVriMRAYhvrNyqkJEKAPxDdCrMG+Eo540YAiB40/FlVhprBzr96
	07wii+Ts9pr+zDdk5zCBFUD59dkiq+9qmAEmtMmg7ztWYpo7FdZmL75QnuG3GEro6yExzo2aFLY
	6TnSx4RQJw5dKadFIoP570ukgFDdIwpdREw3fx6VvGp2OVjb1GFFqqeKtRzFAUBwjI26+C2Hhi1
	m29Xk9bR3BTQcY/uUMi4J8K9TQmdojYXYM5IlTKve/ICd53RNSUORK7ksjlMGzAdqphGN0QajgU
	OblSIpkG8bwLXLp5ZKznez0QqMtkhwPjzSGGhIySgCkEwBFDPG8oiHExxhbVRf9KpxpxyN0w6oj
	I0i3nQEiryQ==
X-Received: by 2002:a17:907:6091:b0:c3e:f39b:2286 with SMTP id a640c23a62f3a-c513a25e36bmr2530463966b.0.1795975678872;
        Sun, 29 Nov 2026 10:07:58 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8ce16sm1061518266b.37.2026.11.29.10.07.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 10:07:57 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Sowjanya Komatineni <skomatineni@nvidia.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Svyatoslav Ryhel <clamor95@gmail.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Mikko Perttunen <mperttunen@nvidia.com>
Cc: linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-staging@lists.linux.dev
Subject: [PATCH v2 11/15] media: tegra-video: video: Resolve video device via media graph on notifications
Date: Sun, 29 Nov 2026 20:07:18 +0200
Message-ID: <20261129180722.142186-12-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129180722.142186-1-clamor95@gmail.com>
References: <20261129180722.142186-1-clamor95@gmail.com>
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

Walk downstream from the notifying subdevice along source pad links via
find_pipeline_video_device() to locate the associated video_device and
channel instead of relying on v4l2_get_subdev_hostdata(sd), and filter
notifications to V4L2_EVENT_SOURCE_CHANGE before forwarding events and
marking streaming vb2 queues in error.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../media/platform/nvidia/tegra-video/video.c | 74 +++++++++++++++----
 1 file changed, 59 insertions(+), 15 deletions(-)

diff --git a/drivers/media/platform/nvidia/tegra-video/video.c b/drivers/media/platform/nvidia/tegra-video/video.c
index 2e84385708bac..9b8f57415778f 100644
--- a/drivers/media/platform/nvidia/tegra-video/video.c
+++ b/drivers/media/platform/nvidia/tegra-video/video.c
@@ -7,38 +7,82 @@
 #include <linux/module.h>
 #include <linux/platform_device.h>
 
+#include <media/media-entity.h>
+#include <media/v4l2-dev.h>
 #include <media/v4l2-event.h>
+#include <media/v4l2-subdev.h>
 
 #include "video.h"
 
-static void tegra_v4l2_dev_release(struct v4l2_device *v4l2_dev)
+/* Walk from the caller to the video device via active links */
+static struct video_device *find_pipeline_video_device(struct v4l2_subdev *sd)
 {
-	struct tegra_video_device *vid;
+	struct media_entity *entity = &sd->entity;
+	struct video_device *vdev = NULL;
 
-	vid = container_of(v4l2_dev, struct tegra_video_device, v4l2_dev);
+	while (entity) {
+		struct media_pad *src_pad = NULL;
+		struct media_pad *remote_pad;
+		unsigned int i;
 
-	/* cleanup channels here as all video device nodes are released */
-	tegra_channels_cleanup(vid->vi);
+		if (is_media_entity_v4l2_video_device(entity)) {
+			vdev = media_entity_to_video_device(entity);
+			break;
+		}
 
-	v4l2_device_unregister(v4l2_dev);
-	media_device_unregister(&vid->media_dev);
-	media_device_cleanup(&vid->media_dev);
-	kfree(vid);
+		for (i = 0; i < entity->num_pads; i++) {
+			if (entity->pads[i].flags & MEDIA_PAD_FL_SOURCE) {
+				src_pad = &entity->pads[i];
+				break;
+			}
+		}
+
+		if (!src_pad)
+			break;
+
+		remote_pad = media_pad_remote_pad_first(src_pad);
+		if (!remote_pad)
+			break;
+
+		entity = remote_pad->entity;
+	}
+
+	return vdev;
 }
 
 static void tegra_v4l2_dev_notify(struct v4l2_subdev *sd,
 				  unsigned int notification, void *arg)
 {
-	struct tegra_vi_channel *chan;
 	const struct v4l2_event *ev = arg;
+	struct video_device *video;
 
-	if (notification != V4L2_DEVICE_NOTIFY_EVENT)
+	if (notification != V4L2_DEVICE_NOTIFY_EVENT ||
+	    ev->type != V4L2_EVENT_SOURCE_CHANGE)
 		return;
 
-	chan = v4l2_get_subdev_hostdata(sd);
-	v4l2_event_queue(&chan->video, arg);
-	if (ev->type == V4L2_EVENT_SOURCE_CHANGE && vb2_is_streaming(&chan->queue))
-		vb2_queue_error(&chan->queue);
+	video = find_pipeline_video_device(sd);
+	if (video) {
+		struct tegra_vi_channel *chan = video_get_drvdata(video);
+
+		v4l2_event_queue(video, ev);
+		if (vb2_is_streaming(&chan->queue))
+			vb2_queue_error(&chan->queue);
+	}
+}
+
+static void tegra_v4l2_dev_release(struct v4l2_device *v4l2_dev)
+{
+	struct tegra_video_device *vid;
+
+	vid = container_of(v4l2_dev, struct tegra_video_device, v4l2_dev);
+
+	/* cleanup channels here as all video device nodes are released */
+	tegra_channels_cleanup(vid->vi);
+
+	v4l2_device_unregister(v4l2_dev);
+	media_device_unregister(&vid->media_dev);
+	media_device_cleanup(&vid->media_dev);
+	kfree(vid);
 }
 
 static int host1x_video_probe(struct host1x_device *dev)
-- 
2.53.0

