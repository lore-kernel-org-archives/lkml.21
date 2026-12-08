Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756833;
	b=S0h6l7POkg61OXOoMs7nwfevlcmy8FDgE886GKywCF3+O/1qr4gA+z6rqVUWhROtfa/w
	 tApafCvaHl5ksJwONwp23Ext8pmrht492xVuHyyT7iyapnP24lZgp7oH2cu9o/XuRYKht
	 aqu3VAZGgN5VDIBnlsdEliCcWhA+5YMMQk+TnBIjSk0Zn9F8xZJZIlrM7KvAD2+OIWaJD
	 FbVVBHF1DvKyjqkYeyqWnaF407odyffFAM5aGBsQqe7XztlfRSx9Hzr9lCnVehNSuROS1
	 V6gSHqsgk0fnrbEtTb9jhYljOcD19tuXRcUt0fTIVtRMy6+briJqJyuduxBZkJOQ2Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XXRJcpTU9QjIzfFe4B7wSxdmLX/xKKkJafzMNhCePhM=;
	b=BCpON76D5IDGugiJKI5klDT/nWrsI1UAwccY1W7e2bjsfFsye6o0Woayj3KWAIbhnAey
	 ymgpFQYxYpA5Z1c1c940Q6APdiC7TDp103ao4/DS4+rMkYeMHHseq/GnbqHguckQ3eLgA
	 XCbgaDGAAcqNmG4QJpuuB4NIuPJivsiSUO5OQiAiD5CwpH6kHbLQLiFVSFtjGgO9DNGjq
	 p/Sp9CWNxQ4GXvchURge1n9qNLrxrtoX6mEkBN172oQSNtnBS8neCYaMTJSg+gUzVpuMS
	 RL5mnJ9aSTMCtVP/1lHwH0vEYOaGdLrfIhYJMZ9pa9nJQoBDL1tin6VhD8zZSu6vyhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZzUMxIJN;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DDD7606A338
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 19:07:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DDD7606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZzUMxIJN
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c52640e8b95so11205966b.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:07:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796756831; x=1797361631; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XXRJcpTU9QjIzfFe4B7wSxdmLX/xKKkJafzMNhCePhM=;
        b=ZzUMxIJN/WdW99rWn1tErmmQ60qyZsHA5TaIFjK3hivY/+LinObVOg0nXMNbX+8Gmk
         gGXXHS/XFFMm5gqFzCD0o6RmP18wq4gMxbE/+Z5hm8A30+aK/sOHiCkBKnKnVzywCTXd
         2a8PCRn7vrmdpedGLlPTMd16x+xQbfnIYuHcXiUgjTmvMFg1s8ipvsJZv8EJ7doHqOtS
         R8Z68cOOd5qG2EydapHGkzpG5fLJ9hC6Ayg9hyOpltZaQDF6To16Df6fA6rUhTrB6Vz4
         cIm10dT61LAzEr91n6gaF1f5RzOnQVZ1Cxe5AwhYxKmVMd4PqG8cxD8ncufdvA0USDTq
         icfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796756831; x=1797361631;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XXRJcpTU9QjIzfFe4B7wSxdmLX/xKKkJafzMNhCePhM=;
        b=RcB5VVlolQtcva8Y2YCx1TS8J9ex2NJbsgsc24KZs6bGPTrzv5g9/Spd69FaH0cRsa
         MdBu6a5AXfeCCqmRB07xjIjUgYMAPwOpFldvMOXdZElNg2sMICOn/tb37pvBRX2njcfH
         Htir5npdlAJ/ZNoJzlgqkxi16sFgl4Q753w5B3apWiFJV5hdriYRPneq2a4PNpC7AU31
         y52o6nDV5o7WsjiJGFk3vhpx3EZ8MKxQDgf5nlPR3leNy0FlY9ZTA4h5UtqKOtdVTPFB
         vrFnnf/1vY6g1vTOcE4d7XvwVkGh1t/KCZCPTeqfR7ZBtN5eGpUrQ557V3B6yEzD/tlf
         wz/Q==
X-Gm-Message-State: APuU4Z9NcdBZMXWCXEuQe8xRQlsXJrqK98X4mxDCKb93ADhpeuilBlTm
	FAyxkm2+HKZj3z9NrufA3JOsyumG8kju584GyiNt6ewy00p8uIAHrPsf
X-Gm-Gg: AZFdTZfyT/A3Dl7DjVCjsM85RCxIxG/uwY6IJZ8zcjyAkSxN+HOgGQj/q6aqH9KMO7k
	hFiYZdSGiZJ6tFWW/wgZ3x7oDylFctI/HaCMqYHgwE1kWdwmalXHqMnwL2ZkDhfoaUaAb1O8Qlx
	7h3BZJkawemU7cXciCoyxRk3SxGYbEBa3Lohyo0cQEOVWPqwpUDn6hFZTsORgD1HsnSgmjB+lb2
	WzuDCu33vjpqp3/v0XPAjy1EFHxW88u7yWfnyVAf3sH8nssyU2MAg160Gt6TF833uCWKIEbupL7
	KDirydqEyWVMF8YEGiXBIRVQeAhpCSvI6qGGxHcn7FcxSkdZIJbPETXDa2vgCT4OmeTsXdPn6ac
	5JnC38B7TR0BdkGj+4zCCU4k1sL10za9IvnzqV2sKfDTp+ViwfddDcsFxI4b0xUvGZqu9Ni0fF8
	VTAsFBuYOlySpLW7HxaI7VzQxjcF6F1np6vA7bvyjOnawzedBRLhPROmbTHp0E8ZATQe+CgQMQi
	uXWXGLFI9mrR0DmlCT9BVrMw2DZfd4uGdQz5uPmeCmhPL8YVbepc2cCzd+SCdtC9FsedDyw75uj
	kMW2aTVcXs6VviBk2JzE1xftVM3CAPq46d+Monec8HbdxO7aawyN9jIl27Djw9d3MgxdGyzttN0
	B3R0o80qngzzx/u6LTzpodWv35nfBoKI=
X-Received: by 2002:a17:907:1b22:b0:c52:701c:eab3 with SMTP id a640c23a62f3a-c55962b1852mr45142066b.43.1796756831424;
        Tue, 08 Dec 2026 11:07:11 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9a4edsm3514266b.87.2026.12.08.11.07.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:07:10 -0800 (PST)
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
Subject: [PATCH v3 02/16] media: tegra-video: vi: Drop controls consolidation into VI device
Date: Tue,  8 Dec 2026 21:06:31 +0200
Message-ID: <20261208190645.69219-3-clamor95@gmail.com>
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

