Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795975665;
	b=dKpkoZBdZdIVp1XBu0vtUyYHjJiG6PjFeKoUPf2+ufWTiyHYFQiIzaoRsRROAP/cwRaj
	 55g2hO4OXIog3Dk7uLwkH8zHqrPNNCbYGx+Y3le/G/HE0SGrqMf84Y1kh5ESIeZ/pYx6Y
	 EYF5Z1De3w3scAXlUsgQ7xnyxNOwUJ0OL9w6edJiro/9V+QZwf2GZKZtGFrjQ/UL/dWdq
	 5zZeXnfAafRA2MZ6Vr0cDbDG56aKdWkKLmlLtkEsNSMul3a4InNcwoeTqfsSijs4/tH0k
	 0oT2qnP6gqJrqz9qdlVsddJujALLs3iWnwF1f9vZ7enRvXrkY1Z49jlJySbsd3wfVEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795975665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XXRJcpTU9QjIzfFe4B7wSxdmLX/xKKkJafzMNhCePhM=;
	b=QZKjh48+Gt1qbgWRv8jVdUOjLLIEI7oEdBD1GeEo0/VaLJKbJgvOG5ieYNXOla5BVkW6
	 UklnzV028bHc6//kLI0Qbpzq4UVdJpFPbF4jb6Mrtw9NaRu3xBC08ryQKwyLBs+AxROzp
	 6lw5qh2XGbl5Esjp+jCFjFRpl2bx7QWt0NG7dxvigmqjtKBA2jd2tkbUPYCdIFyLSh82i
	 xe6Wm3LpSGeBVNsPyw5kh8OQ++iAhNqjIgDXAIyWT1f3zAt7sgfLpbOo+nmeLhfT+cmUG
	 6oXeBr1F66Jg3oJCOD7mPTbVbGNNUOtb/4NVlXIq+9QPr9WJFnApFCTpHD8AYEH1KZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fu8IRn9r;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 207BE606A334
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 18:07:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 207BE606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fu8IRn9r
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c516a1623d0so1163478466b.2
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 10:07:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795975663; x=1796580463; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XXRJcpTU9QjIzfFe4B7wSxdmLX/xKKkJafzMNhCePhM=;
        b=fu8IRn9r2reaDjGM2VHfVoDbWJxqeudysYQ0tdZm6N/tMRldHkW3xkTpxiVA3K1qMH
         t5rijFednyhxv+VsupI9g2cRH4aFFZdk+pI246xmhkJ2fesZ+81NkNCLF1tCVsbTViyo
         in+Ow9vWEh5Evo2bsQAvS2B+PKWgDhsSg33bSf1o0Xn1Wm6sVKcGOZ4719YhXjGHP3tv
         /zJMgmTECHVsKzYyl2gLMlT8xjNSi3CX9XPO732buxg3YZWtVkPANG4IM2NZQDAdxDWm
         Cw02z59jvlJyVk5IL6kLM4QohgZ8XEbT3/hsNbye3g74w6AdewWL1za6TGffJdzuUScc
         P5EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795975663; x=1796580463;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XXRJcpTU9QjIzfFe4B7wSxdmLX/xKKkJafzMNhCePhM=;
        b=cgUmgf+HtiwdUYhAuUcPk//OAvk2R0Td/a7df89v/5HtWNzfoSA6EceuPbpQyjywSq
         zmAHTkoHfblsYqN35Ypwy3P43QE837D5WMlYho816fo9YgMkkqcWcTO1dwtaQ0wM5TdZ
         RbOF2j3UN7EG7guRF4g3SI5uRa6jNoqQTYGjr7ANvqkii/P+M/RDEoX8YWqhT6bfVK6F
         4KadLZbJmYM4ghzXaN7YhmtpSIZeXQ2q7NOddacMu8pcM7GmDWudpEG2VUr8OC0g3BLY
         pL9HtJL3GYc4rBPUxTG/i4OGZCNhZozO360kfjSo4khyKjPoeJBsnTU3psmVS+qi67SA
         +fjA==
X-Gm-Message-State: APuU4Z+Yfk4gE96a1ihnrB8rvUz2hT0YLCYBdRT5NurRdfQa04eQY6pi
	7OdRYwJ1RkJ2blzanEixOr8HaCUll4SK4uUm9+ge7u6u4Gdqxy24Hnk8
X-Gm-Gg: AZFdTZd8rqU5jrJTZjnCmULhXjQ11b6MgGYIrBpDm1k/hcJgaccXmJ9HcAjFC3Z1kHe
	ChKdrDuU8j3YKbZdiPC3LyDBPkFRDI84CjB8klprAatS2FkAo8flSNRxfsBP7H9h/PcZoKzVeE9
	f/DSA+BruTilmAOVvKbMWGW/GHcHITFO817OSSElv6KJOhFUisO3yG8/nRcgYshMK8PV3XpALG7
	0opel10z9Bn4321P9iWCpU+baTYHQ9VgyVQ2o3O6xrQIC72pZE9XUrqZ9qY0x5tF2PT23Tyqblb
	XcbqOFa+P6eVPZ5FdmMY0lJHSMD+THMOzaPuI3+K7sMdM3QnS0CNWzxPxsXU10s4sRKjV+n3s+W
	PH5SizqVk/KP6ueu5KX1DDhUDArU7rYBeby5pKvBz+C2fH4mGNjprb695bpsz17CFw51wcCuuH2
	DmRyqZGHYrPHaw/6bZ2TAb52HqUmyEfjFWMv0fm9xHCt0NK6C1HfnvidlS7T7vCQIiuuX8UmVLv
	iX+kPqtTjX7ND7KT9z58mK5fepUUJbn5WxguOMTrDKZbKNn9z1e4X9R66mwQwgh+aI/+agsj5N4
	tx5Y0IP4cz7IEu7j1bQT+9w6djgVdoWMJs1iCyX6KK6qsBrigYSA10rD1NRO5a157tlpN7GxCYZ
	0t4UN8eUTYmF//0TjczJ0hNHL/Qz5uWM=
X-Received: by 2002:a17:907:a892:b0:c51:5589:355f with SMTP id a640c23a62f3a-c515589b2e2mr2546388266b.5.1795975663411;
        Sun, 29 Nov 2026 10:07:43 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8ce16sm1061518266b.37.2026.11.29.10.07.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 10:07:42 -0800 (PST)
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
Subject: [PATCH v2 02/15] media: tegra-video: vi: Drop controls consolidation into VI device
Date: Sun, 29 Nov 2026 20:07:09 +0200
Message-ID: <20261129180722.142186-3-clamor95@gmail.com>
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

Like any video-centric video input pipeline, Tegra VI combines all
controls from linked devices into a /dev/video*. This behavior is no
longer desired, since it causes conflicts when controls are duplicated and
does not allow including controls from auxiliary devices such as a VCM or
flash LEDs. Remove consolidation of all devices in the pipe into the VI
device.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../media/platform/nvidia/tegra-video/vi.c    | 24 ++-----------------
 1 file changed, 2 insertions(+), 22 deletions(-)

diff --git a/drivers/media/platform/nvidia/tegra-video/vi.c b/drivers/media/platform/nvidia/tegra-video/vi.c
index fa6114f4b9c8b..71921931457be 100644
--- a/drivers/media/platform/nvidia/tegra-video/vi.c
+++ b/drivers/media/platform/nvidia/tegra-video/vi.c
@@ -960,9 +960,6 @@ static int tegra_channel_setup_ctrl_handler(struct tegra_vi_channel *chan)
 		return chan->ctrl_handler.error;
 	}
 #else
-	struct v4l2_subdev *subdev;
-	struct v4l2_ctrl *hflip, *vflip;
-
 	/* custom control */
 	v4l2_ctrl_new_custom(&chan->ctrl_handler, &syncpt_timeout_ctrl, NULL);
 	if (chan->ctrl_handler.error) {
@@ -973,27 +970,10 @@ static int tegra_channel_setup_ctrl_handler(struct tegra_vi_channel *chan)
 		return chan->ctrl_handler.error;
 	}
 
-	subdev = tegra_channel_get_remote_source_subdev(chan);
-	if (!subdev)
-		return -ENODEV;
-
-	ret = v4l2_ctrl_add_handler(&chan->ctrl_handler, subdev->ctrl_handler,
-				    NULL, true);
-	if (ret < 0) {
-		dev_err(chan->vi->dev,
-			"failed to add subdev %s ctrl handler: %d\n",
-			subdev->name, ret);
-		v4l2_ctrl_handler_free(&chan->ctrl_handler);
-		return ret;
-	}
-
-	hflip = v4l2_ctrl_find(subdev->ctrl_handler, V4L2_CID_HFLIP);
-	if (chan->vi->soc->has_h_v_flip && !hflip)
+	if (chan->vi->soc->has_h_v_flip) {
 		v4l2_ctrl_new_std(&chan->ctrl_handler, &vi_ctrl_ops, V4L2_CID_HFLIP, 0, 1, 1, 0);
-
-	vflip = v4l2_ctrl_find(subdev->ctrl_handler, V4L2_CID_VFLIP);
-	if (chan->vi->soc->has_h_v_flip && !vflip)
 		v4l2_ctrl_new_std(&chan->ctrl_handler, &vi_ctrl_ops, V4L2_CID_VFLIP, 0, 1, 1, 0);
+	}
 #endif
 
 	/* setup the controls */
-- 
2.53.0

