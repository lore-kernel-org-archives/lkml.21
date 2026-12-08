Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756834;
	b=1KHb71uf1Y54sQAHUI5rJ+Q+j/fjnx3vsUJyR40Awch4KWV1xemJyTrP+8Cj5eRppwP7
	 q91TvdcYYctf5iu5h3xkwttFWw2p62AsBD18KetabsoK6To92t3rWt28UwOziOjeOedDL
	 GN38yZcTmpj/L9r+Fv10IzRR0W/sZ3QgrDDk0AA2Rc+gtjh64oPcxWkKAQR/YnJ/FFYkx
	 sRQU32o0TuXtRlqWSR88RTW8XeOCNj4CTVgHYOyVBvbtxKjnD+PN7th2Td6OnM3Y5CEdV
	 lCgwyvH11NSgGDZQivq43fTASkF2hIK+5YRQnIfNN6ycM26YTXJSy3XrUFjWEBrIgcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=f/HOt5e/K2+JUqZL/yvHjm3Mj3awp5vr0sICnmHbLxA=;
	b=T4m+kdV6QZwJNjUrE6PHwNLQU5suTzsNzAy0TxKNYqrGyMT1sBOaBe3OgCKF0wP0CHY7
	 N+WgNwBw+dfdpmVPK+gtM9S6fUOjhzcZJ4L/S4Q1eh64+syrrXkaBPIctQsFi3D3lQdnK
	 9DCmriII6BMApFqMvyK3jn+A4k/Ccl6N2WXLbFEf/Kz8piFB+PRjAnUarEwyy2vnmF15R
	 lfhlW3rqipno+L6BTtWeNeZL7yo54+1jl7QALYzNXr+KFHhTG/LqHqSKyq/IXy/m9jGLG
	 sz1wZt07xg4ESS5Yc7foxYLxK62ZwHn5EC0U9cmQz464RnVRcokUl/+mK7hS0ONh5LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="H6/92t+v";
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57042606A6B8
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 19:07:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57042606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H6/92t+v
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b8786bb305so160624a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:07:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796756833; x=1797361633; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f/HOt5e/K2+JUqZL/yvHjm3Mj3awp5vr0sICnmHbLxA=;
        b=H6/92t+vSikoaOYGSQ1uIf/WdqGKkTGTwJQl/1jvOF6rvvxogQ8CNl++XFaYcBuZMS
         GRsr+d0QQZ79MosxaoF+tIitn8servEypBakv7MwxXKCkv+SLmFemEj07miIn7vysIN/
         739Rz1alKPGPU6CZjnIpJU3uw1NGFLUI6eeMusVfaeAPapN7k1oVEwJiFevuOK2CXBSL
         9+ZCe8JYlOmnEIXQpFO/oWx/Sk19b7aQ+gAvnUUmRUpHW3fsanyPzqehIZkryrWaipZT
         lVpfLL/sw9x+Tt6obYRVjQUXITAFy7IbSDsG8JkNsrjStiz8kTWkuzQ3/Xrh0sBsER5A
         X56g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796756833; x=1797361633;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=f/HOt5e/K2+JUqZL/yvHjm3Mj3awp5vr0sICnmHbLxA=;
        b=cgi3nvGhIFEzzqv04Tzzd/T/SWOjwXEipzl9A8wHawdWVW8t44RmUNVoC/CWUuRjq2
         kN89qgU6dhBZmWih6SdzTMqnaaSYw0AgszPdOYSSCKDdbMer4tzF5hftrhSmibB87Ua9
         9Nul+pnTQylBbfzWbDTyTDDtwT/1vtp25MEaFkhenGG1GiiFCUmHjdu0OckJktdGELQR
         NQYEwGgFxtRlw61jTT6+dqeXXzh/ZRSYpHLufEJr222CgQ2qcp2l56f7RcTDEzrCTKJZ
         xQpMfocyDYUR4DtN/DTrRmBxusf93nE3B+cp9vjr2b34MBUQ/3QLNvNPX869VFiGQzSH
         9kIA==
X-Gm-Message-State: APuU4Z9CNicrq3L2sHnm3iorFhyWjywNCBk5WRiBHn9w+KwmoAwoPIfJ
	n8iv1m+7NDrWCBpz9e52yytTkmrRrCSa6bx5RBX6TeXaWuITA72Pkeaz
X-Gm-Gg: AZFdTZdYsxsnz7s8wFo/I4dT0DEQzNwqrzyFlsQnW0Am5sf259lHyYV2GVB3IGrcT63
	bW+E01Ocp0m9prl+DT5qnsYmWqII8LBdOvmnGhWd1rbrR8l/+gEU4bj43pfHKu5nsDcO/yhLUEN
	6Z6Q3/zLt/6eg9Rnbdup394ItsXh6i7bhDdcRTPMD2y1VytI7om7on/PPwZJNxLzCRKCU6DOtG3
	jXlpachQyuKvU2yMVN8q3mWPUZ2prxNWINTL6udYUUmVY/uc6mDhLKtXwBtgKDV1Y9X2CC0BnSv
	H2FYh5xSWcLmi4KDKzInNjczmLRCpv/VKjH5Kss/P7PdtGbw+5MAQ+aYX/5quX9QXj905fhGyvk
	iRiZo7B7cRRyAsCaEbxTIxzYrJgmF8IDezIRWRFwMWY9dkwhjqqvuEkBUvqpiiE4H59kB4NxD1U
	gXpgSQi+IXx08tg2fVvFZMQFUowUAP0u8acKRVF98rLqC58YhLBIx3emhX6N0B7dcz1uv6JjIj1
	9u3eHY5EhLT0n6aytP7ORQC1e9SzkJ46FycMslROS3qzLyFiYqC+nOmtaIVxIH//oLAqu1CS/OC
	YndbW+jeztQ+CxuB/7EpqAzeM1Nser9L7NghgH7nGLaN87XNSASVAh3A95rH9fVYzM+t+il+QKI
	flrYVjT2LvQ==
X-Received: by 2002:a17:907:2d2c:b0:c46:6a50:40c2 with SMTP id a640c23a62f3a-c55966c9a29mr33727566b.39.1796756832725;
        Tue, 08 Dec 2026 11:07:12 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9a4edsm3514266b.87.2026.12.08.11.07.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:07:12 -0800 (PST)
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
Subject: [PATCH v3 03/16] media: tegra-video: vi: Expose all sub-devices in the pipeline
Date: Tue,  8 Dec 2026 21:06:32 +0200
Message-ID: <20261208190645.69219-4-clamor95@gmail.com>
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

Add support for exposing /dev/v4l-subdev* nodes for the CSI and VIP bridge
sub-devices to userspace by setting V4L2_SUBDEV_FL_HAS_DEVNODE flag. Call
v4l2_device_register_subdev_nodes() in the async complete notifier
callback to expose all devices in the pipeline, including auxiliary ones.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/media/platform/nvidia/tegra-video/Kconfig |  1 +
 drivers/media/platform/nvidia/tegra-video/csi.c   |  1 +
 drivers/media/platform/nvidia/tegra-video/vi.c    | 14 ++++++++++++++
 drivers/media/platform/nvidia/tegra-video/vip.c   |  1 +
 4 files changed, 17 insertions(+)

diff --git a/drivers/media/platform/nvidia/tegra-video/Kconfig b/drivers/media/platform/nvidia/tegra-video/Kconfig
index c53441822fdf2..d6cfbbb3870e1 100644
--- a/drivers/media/platform/nvidia/tegra-video/Kconfig
+++ b/drivers/media/platform/nvidia/tegra-video/Kconfig
@@ -5,6 +5,7 @@ config VIDEO_TEGRA
 	depends on VIDEO_DEV
 	select MEDIA_CONTROLLER
 	select VIDEOBUF2_DMA_CONTIG
+	select VIDEO_V4L2_SUBDEV_API
 	select V4L2_FWNODE
 	help
 	  Choose this option if you have an NVIDIA Tegra SoC.
diff --git a/drivers/media/platform/nvidia/tegra-video/csi.c b/drivers/media/platform/nvidia/tegra-video/csi.c
index 44bd53dbbf7fd..add526de536f9 100644
--- a/drivers/media/platform/nvidia/tegra-video/csi.c
+++ b/drivers/media/platform/nvidia/tegra-video/csi.c
@@ -680,6 +680,7 @@ static int tegra_csi_channel_init(struct tegra_csi_channel *chan)
 	v4l2_set_subdevdata(subdev, chan);
 	subdev->fwnode = of_fwnode_handle(chan->of_node);
 	subdev->entity.function = MEDIA_ENT_F_VID_IF_BRIDGE;
+	subdev->flags |= V4L2_SUBDEV_FL_HAS_DEVNODE;
 
 	/* initialize media entity pads */
 	ret = media_entity_pads_init(&subdev->entity, chan->numpads,
diff --git a/drivers/media/platform/nvidia/tegra-video/vi.c b/drivers/media/platform/nvidia/tegra-video/vi.c
index 71921931457be..1df4700ab35d6 100644
--- a/drivers/media/platform/nvidia/tegra-video/vi.c
+++ b/drivers/media/platform/nvidia/tegra-video/vi.c
@@ -1392,6 +1392,12 @@ int tegra_v4l2_nodes_setup_tpg(struct tegra_video_device *vid)
 		csi_chan = list_next_entry(csi_chan, list);
 	}
 
+	ret = v4l2_device_register_subdev_nodes(&vid->v4l2_dev);
+	if (ret) {
+		dev_err(vi->dev, "failed to register subdev nodes\n");
+		goto cleanup;
+	}
+
 	return 0;
 
 cleanup:
@@ -1548,12 +1554,14 @@ static int tegra_vi_graph_notify_complete(struct v4l2_async_notifier *notifier)
 	struct tegra_vi_graph_entity *entity;
 	struct v4l2_async_connection *asd;
 	struct v4l2_subdev *subdev;
+	struct tegra_video_device *vid;
 	struct tegra_vi_channel *chan;
 	struct tegra_vi *vi;
 	int ret;
 
 	chan = container_of(notifier, struct tegra_vi_channel, notifier);
 	vi = chan->vi;
+	vid = dev_get_drvdata(vi->client.host);
 
 	dev_dbg(vi->dev, "notify complete, all subdevs registered\n");
 
@@ -1610,6 +1618,12 @@ static int tegra_vi_graph_notify_complete(struct v4l2_async_notifier *notifier)
 	subdev = tegra_channel_get_remote_source_subdev(chan);
 	v4l2_set_subdev_hostdata(subdev, chan);
 
+	ret = v4l2_device_register_subdev_nodes(&vid->v4l2_dev);
+	if (ret) {
+		dev_err(vi->dev, "failed to register subdev nodes\n");
+		goto unregister_video;
+	}
+
 	return 0;
 
 unregister_video:
diff --git a/drivers/media/platform/nvidia/tegra-video/vip.c b/drivers/media/platform/nvidia/tegra-video/vip.c
index b73ba0eab5573..040776775aacc 100644
--- a/drivers/media/platform/nvidia/tegra-video/vip.c
+++ b/drivers/media/platform/nvidia/tegra-video/vip.c
@@ -165,6 +165,7 @@ static int tegra_vip_channel_init(struct tegra_vip *vip)
 	v4l2_set_subdevdata(subdev, &vip->chan);
 	subdev->fwnode = of_fwnode_handle(vip->chan.of_node);
 	subdev->entity.function = MEDIA_ENT_F_VID_IF_BRIDGE;
+	subdev->flags |= V4L2_SUBDEV_FL_HAS_DEVNODE;
 
 	err = media_entity_pads_init(&subdev->entity, TEGRA_VIP_PADS_NUM, vip->chan.pads);
 	if (err)
-- 
2.53.0

