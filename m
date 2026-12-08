Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756847;
	b=ClLtlCM57JBBxQomkd0qJKJehM2Pe9WssVQQKU+nFcUXo0zavliVzqa2f1OtRlxUGXYs
	 7PfdWxjiYgkPlnT1v9Ojt6uZSTQgdJSvTZkveyxpDzBITJ6Q8mqzvwUD5kUgOhAzvDJnf
	 jyP+R0FzaiGqn8nDzBI3QRhEx2ak7mYnQgZmXWGzc3kcYqIBgkJEtgw9IFmgTapS9X0nP
	 xyR3pAg6YbSSEw46cF1dxdXI8q7ed5dh5Uy7saaji+KMUZ5LeHMe30fuZwf6eNVa0x9cF
	 3iI3YkJKhshMNy5j1vNttGk0M9Cppoa3N2WhlgXylzelIXtETx4mY+L+LaKZ9oM9ZxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+rUQlrJM6V1zh1SgadBAYvYIUz0WD+g8jepXHHq1/VM=;
	b=Cupsu2xEgO8JBMVZYfn9JoWHTaLr428aaci/w5RTIoVSk0FCToshIlKQ041zlMthdqPz
	 zxgrCXZs1bDas+KE6o3wiIK7Y/v2k2QsQeGnvpeLsc0di+fl+hN4fNyXytz6a1ji8QzHV
	 AN+KP5cjltOo5XKpVOvhWJOJIyzMMz/u07hZaoSIvuUT6hZ4Q4Z7gSMr5xtZxjLf8ObP+
	 IGAF5bTSMlNulcovznAj8IoNgzlEfma2G3OG7qIKVGp93Q9JxT2I1RYAJgW2qRskx+MLX
	 UaIMugTXMpda4jhQ4AfigZCHARpuPskg7Szn00A6/EoY7VyPzG14OiStUh4AlaP/VfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rGXQ9tAn;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BFAE60A3815
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 19:07:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BFAE60A3815
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rGXQ9tAn
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6ae305e3bd9so209250a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:07:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796756845; x=1797361645; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+rUQlrJM6V1zh1SgadBAYvYIUz0WD+g8jepXHHq1/VM=;
        b=rGXQ9tAnWIOIGh1UIPEKff7XuEYFnCMQY5WrtiaF8Mff/H9yzd00x/VgBylzHViD8r
         1EJyUHESczvGj2sJBCEpxT9B3aM60+3Ba4p6RuM9naJ33MCN7dRaITAsUehnFkVlJXBW
         IDG8DvF8deS3Sbbz3yD/sl2evijTShnOJjz4Ljx5n57E3+eFoVy1TO9E8+1kstxB/bla
         SIDUloqCtsCUPLAcSSONulDRnEpcurLbfDG5ujdMRXOeBNmpIqpbDwNlTg/XuPYKLHTI
         stszaFxacW139VMGtJEu8a1soMUTatF548F9l3PsUx9Undk/wWjLmE4RKZruXIIu491Q
         8TFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796756845; x=1797361645;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+rUQlrJM6V1zh1SgadBAYvYIUz0WD+g8jepXHHq1/VM=;
        b=ph5/L016HNaXMyl+ijZ7nvbqk5Qb/fiXV+QPmGHV2eOsCJMKy2FeI8BZpNM3u7ASmk
         KqC8OQUuK+GztcX7KYXYdKtcx25XZw5UU3qKPcxLCmSp+b0hbkXPedQZJh6hX1VG8WfT
         3lPZVZsBM4hZQ2pmCGMQ5Fp6+hnzXiEbs+hEQuxB0O8YGFacm7Jdgc/6yt7uJjUAV243
         2PVssr3ZMi821HJOaFAQ+4ipM948a1pk1di3JGyPguyESzXT3N1VYGaRY4EWE8dGjITg
         0dXfSNnijkIIgOfGAQ/5TWkBgQcHDEpLSBtdTWs7jA7tqgQlntImldpe7DaEMsJ7E/e5
         W/jQ==
X-Gm-Message-State: AB4q+uFzQYe03zBocCVn5hew/dt67sWWgZ2rcsBSfhLbxKEnm9luGhln
	ezC1Td4YWrY7HjUYXKlCjXACFduNFLqNzVQ1cimvxaeXH18/V07LjkTO
X-Gm-Gg: AZFdTZefblf5A4v28MPrZq/N6lzGjJjFcoefbdNJDougVmiL/UP0wGByY8D+Jkp0Rny
	2XUXeAmLpSS0a6kKF6CGQiUVJQ1fEjOnXogjsYpLy/1Ytrzcq5CW4Rd6Tm7KDmMXwdhqKGAkL4a
	QWY5r/yXrtyEf3gK2AL2oZpwdgwltvWWuC4QsWlChPsrrNxlXOFfAKQKrUHnZ/Tp6KXdgPZQ57s
	x3O7QDqutfVsuqma+o9nSaiBKlshWMSHttqJtrr6jvGoexGVv3MSVX6qJlTxMw3/ZmadwO7Vruw
	exH5JG53ajD3ntZQB/n06XkUT8QrojrlYSonp84wLe78IczwmLm138lovv7ed/82PWiKy4zinGN
	EFajIu+GKMO/u1WiwoKtQyeK0Aew0ONEYsPANNjkHgpw03yU8jVnlCq/BJAMlUhqjqsPD29G9e1
	wyIzke/wSyTSOYUyMjKQxDa9rv7/VTrICV7F8YtD83bNof7Ippd3iAVM9Iye9+mhMAdzMd1+swf
	ahAr3artX2CN3pJ488jPC1LrljchYH/6BjcCJrMv8cEal2Xf2vX516miBvAS1mMZuaqfpt43H23
	I55ME9tFs74ft8FPsK8bxoh3vBOtJh+oMiZBuzsjZKaZ5cPze7yZXtHbo36I/hyCdDGMIq1TxA9
	BYbd8qOkDjQ==
X-Received: by 2002:a05:6402:1f45:b0:6bb:d63d:e313 with SMTP id 4fb4d7f45d1cf-6be65dd878fmr87962a12.13.1796756844953;
        Tue, 08 Dec 2026 11:07:24 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9a4edsm3514266b.87.2026.12.08.11.07.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:07:24 -0800 (PST)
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
Subject: [PATCH v3 12/16] media: tegra-video: video: Resolve video device via media graph on notifications
Date: Tue,  8 Dec 2026 21:06:41 +0200
Message-ID: <20261208190645.69219-13-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208190645.69219-1-clamor95@gmail.com>
References: <20261208190645.69219-1-clamor95@gmail.com>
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

