Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756845;
	b=NADoe9FuUWxRcGfcb+uDUWko7nmTIUzuMJ+Z5vipsStUKaZGyabs33alXjNWNXDGqr+H
	 fD980RQWkAZ5F6LdEK1PQVABrUPPD4aYc49xfzna3A3/oGY9IktYzG+cuFVuCIc/cLkrZ
	 P6BIWhnOmbmSgdyxbamYWor9x46pGPg41gBUlFnWnbkRIR5Fg9JpuW/7waGX5gs8W/3/B
	 WydXNlre9wLb3JI6aOZRCOqOp/8Fji+gDZ3uOKOsXacG6EJeE58icXhbiMoUOVEQ9lzOp
	 epFsRzgiYNErLsHBcUjuGjZ99V6pBXcI8p3IzDBdkEsK5kQiKs3pNFw2IXC1WAmq73w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lwumhSqp1qYTL5iNdoK1KD1cKe7y14oH9sALCo+Tv+I=;
	b=xv8naDi+LYPcApwKFd+jApuHmdaqcSUDjMRnkoM/l7wsCz6GgpGS7bysb8xK20Tpd89t
	 mMlF/vyWIDYds9Le2buVZSKtcaREegealqghMKvjNxqq3pxP+bIYFvch1Xq0ufRvW7e+5
	 7RX/UF20qTX4/X5OW9NvKCLH/4/twwnZZFz4UMTxwxC9+8/fR0tai2f50fbT/4e829Lb1
	 +nvu34yyHMSOLy1kAqVJWDzL3PJjhn5kWvpKM+095Tjz/Juz1Rj3GgVLbN8SuhhpDvQrl
	 RE97uilQ/30oC1/dG0msHONsM8jyS6TBuYe7VS0b6LGG1Jzl+R3meAW4Gc6VSWk1eTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SutcX2ri;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FC0D60A3801
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 19:07:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FC0D60A3801
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SutcX2ri
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c5572edd73cso9095066b.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:07:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796756844; x=1797361644; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lwumhSqp1qYTL5iNdoK1KD1cKe7y14oH9sALCo+Tv+I=;
        b=SutcX2rik9/XlHIk0WSQtjpt1t6okgRFJeWrEx7EaK2hCSiEUc6C1ktj7gV18eKKmP
         5RDGRImUTYdc0/ouL4zhbyAQnFKe3YfBjtaBOdqHIkWTRCLv7sMlfD2YFmuc6HukOg4R
         UzH2RyVT0C4Ui9GmgLRyfXCmiCHVxJZbYKEL8nQNqwzS1oOOdL6ucpkltsOAmYu36rb6
         rQSIJEH2pKYlTIPcGATIjb7X1NaOBdFPpONNIwf32KEmxZES3ANI7HSBdwiq7dLx/m/O
         4l5SwfdyM8HkAdtyTqrm0yy2awoCmEtCYZWh0f6UpmtgekmopNWTDaboSEU8IZq4TRgD
         o6Rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796756844; x=1797361644;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lwumhSqp1qYTL5iNdoK1KD1cKe7y14oH9sALCo+Tv+I=;
        b=E8/zvC/JN27C9xuVHCjzOXUff9m8/3aMnIfXf+kkwHLAU1rn/Let8IQKA8liCImMO7
         pbHGmRAD5LWGUj54UHmQdCeZ5NS14X0bAWMoHl0WLemo8dtvxtKFpy5s15s/dCZL4Zq1
         sLk4keL+x9rm2Wr0YqEqF88FCH59ow7eC332N6b/bgSuVtDLbdCA7G1J5ZIp/qKjfv2B
         O4msIaICZQKUOhgLsOvteQXSOItyeqrO2AM4h0vJaLMFTzREwkLGyUXbtGHHOLzs02SA
         rwihYYsJehdwHharukOUdd6gtehWhbf7IlO6bbd5d45GvpXUAy2xPMnnPw+Z1zgd4xCS
         4ZEQ==
X-Gm-Message-State: APuU4Z/7aH666WRGbQsVtzg5Sp1aZN5qGfoG1adqucWntCdiUIRfsbdT
	gloRjL2OCVL5xMWzKglAmNnAhe2t6kx6yRFzzNxWXijfARIwiSGtn5dW
X-Gm-Gg: AZFdTZeZdNuWz/q5SmNnmotYJoCG2HXbCIyxeWq5/MAMuqsGOiyDolj4cTF6ZOy5ww5
	MsP9LLi4eXPG+qjtFrDldQ7oH90AUB6lobdzSfhIrGongClJmJpeYt3E4rTh/Mzrd5q5s406Rha
	/xyD4o5+bW5BYLlQViA+OEMNqQha72XbI5GiAIbReFvfxmSormlJ0b685vtCRoTBh0kCypRZ8yG
	1sfm3nbGHlHHYDo10mObhKukalItpA9T2olzyoZ8/TUWDf8iyRAN2kj8SDt1BmOJtv6NxY5b011
	BNPLPmvDrBjUmf0WCIJCahXPNiBQymdRlHYbYLohdbIIPCScQwF3OcbmFcYmgp+tm14cxMwc3LP
	j1J/ViNm5ZyfMSDdyA4lwiMot91utfZMDcTQMOZCLDgJbo2XvujvaOTDoD9DUH3DG2icajVONX0
	QkwRFlfDp+QPtv9P2r/vSu80VXgtza2EVfh1A0Ap+bXOeHAyKe/z4yJPaaSENNgmag1oenloez5
	IBQARhcDr+8DtGAQfTFSzBznxDvzV9Y4Sh3kSw5VurmltjuGRyrKZyBliDQXFoz1ms3K5MnkVJN
	j50xka/v+jWYBrvCuIng0q5XEFSilD2yh0LUAifd6V6l+zLeGqXY0SYjQj/xVzGmzJBX1PE3R9G
	Ip/GVQdHWBQ==
X-Received: by 2002:a17:907:60cc:b0:c4d:28ba:f221 with SMTP id a640c23a62f3a-c55965d256cmr34405866b.42.1796756843614;
        Tue, 08 Dec 2026 11:07:23 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9a4edsm3514266b.87.2026.12.08.11.07.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:07:23 -0800 (PST)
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
Subject: [PATCH v3 11/16] media: tegra-video: vi: Implement link_validate for video entity
Date: Tue,  8 Dec 2026 21:06:40 +0200
Message-ID: <20261208190645.69219-12-clamor95@gmail.com>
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

Add tegra_channel_link_validate() and attach it via
tegra_channel_media_ops to chan->video.entity.ops to verify that the
remote subdevice pad's active format (dimensions and media bus code)
matches the channel's configured format during media pipeline validation.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../media/platform/nvidia/tegra-video/vi.c    | 41 +++++++++++++++++++
 1 file changed, 41 insertions(+)

diff --git a/drivers/media/platform/nvidia/tegra-video/vi.c b/drivers/media/platform/nvidia/tegra-video/vi.c
index f9bc328ff79ac..b8be1d1c4c47d 100644
--- a/drivers/media/platform/nvidia/tegra-video/vi.c
+++ b/drivers/media/platform/nvidia/tegra-video/vi.c
@@ -500,6 +500,46 @@ static int tegra_channel_s_input(struct file *file, void *priv,
 	return 0;
 }
 
+static int tegra_channel_link_validate(struct media_link *link)
+{
+	struct video_device *video =
+		media_entity_to_video_device(link->sink->entity);
+	struct v4l2_subdev *subdev =
+		media_entity_to_v4l2_subdev(link->source->entity);
+	struct tegra_vi_channel *chan = video_get_drvdata(video);
+	struct v4l2_subdev_format fmt = {
+		.which = V4L2_SUBDEV_FORMAT_ACTIVE,
+		.pad = link->source->index,
+	};
+	int ret;
+
+	if (!chan->fmtinfo)
+		return -EPIPE;
+
+	ret = v4l2_subdev_call(subdev, pad, get_fmt, NULL, &fmt);
+	if (ret)
+		return ret;
+
+	if (fmt.format.height != chan->format.height ||
+	    fmt.format.width != chan->format.width ||
+	    fmt.format.code != chan->fmtinfo->code) {
+		dev_dbg(chan->vi->dev,
+			"link '%s':%u -> '%s':%u not valid: 0x%04x/%ux%u != 0x%04x/%ux%u\n",
+			link->source->entity->name, link->source->index,
+			link->sink->entity->name, link->sink->index,
+			fmt.format.code, fmt.format.width, fmt.format.height,
+			chan->fmtinfo->code, chan->format.width,
+			chan->format.height);
+		return -EPIPE;
+	}
+
+	return 0;
+}
+
+static const struct media_entity_operations tegra_channel_media_ops = {
+	.link_validate = tegra_channel_link_validate,
+};
+
 static const struct v4l2_ioctl_ops tegra_channel_ioctl_ops = {
 	.vidioc_querycap		= tegra_channel_querycap,
 	.vidioc_enum_framesizes		= tegra_channel_enum_framesizes,
@@ -780,6 +820,7 @@ static int tegra_channel_init(struct tegra_vi_channel *chan)
 		 dev_name(vi->dev), "output", chan->portnos[0]);
 	chan->video.vfl_type = VFL_TYPE_VIDEO;
 	chan->video.vfl_dir = VFL_DIR_RX;
+	chan->video.entity.ops = &tegra_channel_media_ops;
 	chan->video.ioctl_ops = &tegra_channel_ioctl_ops;
 	chan->video.ctrl_handler = &chan->ctrl_handler;
 	chan->video.lock = &chan->video_lock;
-- 
2.53.0

