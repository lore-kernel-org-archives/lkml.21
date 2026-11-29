Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795975674;
	b=t9dJsY84RJGfa6cv+8Q3swRV++r/wXZo23WZiv8Vko46avEJr/dNYHPCUOywKVP8l+TY
	 psehi2WIj6vUhGVkPqredmnEXskbR8UWOG5YRiuZcqXtJVuFxMkP/b/w62u10HnfCnptq
	 7/6mIi0kPIPT7BnIUoO+JyUhkvG3qu7s5cEauo4x+2DkCoPycYJSPxMCCNtn6RvW3QP6o
	 cyNS3EcLTIa6/lCyvk8CSDxL4Mb5DVZRasZ97mJEjiyw8jABD8Qk7/gnUqe2AVFIfWlUd
	 YBo07Vq2lJ9U6oml97MrkK1YRyM7FWanolZNY3q1T/SgG5XQVO9gszNHJ/s9i0vmIAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795975674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Zr7xz6iUgSl/w2Q3mCurhOC2Mr2ORzXVeB0Fe67FUvU=;
	b=RmIJHjGbZWHUkvRMjf+7qzZ+mqnS0Nx240J+jArxTatOVUEwLr3llDZq89UxSIOv42CU
	 Jp2dPRGbZ9aCvfegBn7ElGDTXYfTn7T22wtb+M9f8/gex47oRpCdR/BIjD2ApJL+hYLuW
	 N5wxCX+v559GSZ8Jt+vwHuZdqVbcgTsQQFb0f50I7WCp6EJAJ/c1XyYMx/ZyTz2sca/9D
	 uENlPh8fE2MbdAlpHxNs55TJoV79Y0S1Be9in9b77Cr1Zle/1klbUBFKRsmY6fPtA/AQM
	 qnvFBqK+2cMqqGlTT9VJDvr9wewul43k+ZEPYSHFOKauPjrzZki9d8mUbKil5eeuZeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GB7X7LYV;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B4C8606A32D
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 18:07:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B4C8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GB7X7LYV
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c4cac7a7d3cso1427032366b.3
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 10:07:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795975672; x=1796580472; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zr7xz6iUgSl/w2Q3mCurhOC2Mr2ORzXVeB0Fe67FUvU=;
        b=GB7X7LYVf5jfcligf1iO2AGpmOn9Wy+8Yf8mQX+TnwI+t4c/c/0+JzKveUWifJTgmA
         2ozxdKuLNWqboifROvZy9VcQFeck6tMmK/1Axtzxve4bQSyE3xssaV6m6DICa5oMVEoP
         t+p31snw5DSDgVnsxSbPzBsoMlnVghrvOB1Xc4pqcackj1GyWDkSVHPKvtvU564MGclZ
         NgmP317QWwXXoACUyXRhN9y52j4gqswblLUIodayUSLFvpGmaAejO7iOOzfCVya5d0y/
         zXSP8Jm4mOktXuVMBlFbVbvubsuPkSt0lBV6rQimi0yLmIg2oU37yBPzmlOyRnRnmCag
         XgUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795975672; x=1796580472;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zr7xz6iUgSl/w2Q3mCurhOC2Mr2ORzXVeB0Fe67FUvU=;
        b=C74vbwughkh67dt/i/r73M6BbHSGY1AvkM4cYCMWpxDOY5rjrlbeWntrvQmfh2xtir
         IN0E0506RcXFo6Gdm4bDQQH7e+C9RMTUbvodq0HFhSms7cSZHbLx3hRQOZNBWjMsQwm8
         R26vkzZW2kdMztz0/hTOOaN683dueNl2KGNDmGwDyLMzKF8JmJpJduVHAgDIXAeP7qx5
         SEEq5dyfW8KnHG9XzlIjrP0hODHvaHHdiA9qXhjnwcGdUq5BBn3c1RrDLPhcsHt7Ulxq
         v1J+DTzTGSb89foXOpB9xrAruSZPSBlBAH3N6Qzq4htzcniwWgnVd7P6QFSqhV7b4evE
         ItxA==
X-Gm-Message-State: APuU4Z9BcnBXTn6XM2oO1rOjHC2pCFxTlcGm/jHiX4fwWNUQ2+RNdMk2
	kzT7ULP1xDF8LOrhtNGBhpv7QiuGfO57Q6AYZ7m9nFZ4XpZC8OTT0Rvi
X-Gm-Gg: AZFdTZcG9v9LTvRz0Voh+9+aRIIHh+vxQ1Q81490j/sa/UYdDvJ4M4qiOEabaZa5FcK
	FE0HEkc/YBXc3p3gpO2m7TqIwGC/KjmgCBp/3DixmzaGMyNkmtLpCjcEgDK0uZJ/2H50dwHG668
	0rWlqDjngi2MYJ6V41xDjEtOO8n5bzoL3gYKtk2eaPkB3Jg9Ug9XCiCOP8DkP2PAcB4l8I7grNN
	R7/ffr6cSGN5pZQKJ5/b/kDbztIvKc61Bine/OelmQfpv6alzIYhzDyM4+2OZZ5vYbLdA/kZUqB
	Tq6XnM5vSNn7T37LiuCRDgUB2KnexISOwxFUI1rKW2PXFBMaYpVrpzR07zpoWpf9ot7Dn+qX/KP
	/8cuZcv4C9OMCXHcK/o09LKgr8P0iybAyOyt7/QgwaOPF9+y3TiMstPqAf1bmn8Xs2iaX4Qm5oS
	NBftdHgBohLmQOiuWaYptAKxizLzqozyLkueESIgeJ9N3HDG5zS+xy9xLJGvb1KvPfvcF4LoMeC
	RzALA0E7vCe0QFE/jqk6ytyCpqmcnO/AH0XNUiNCWKH1zzdlv/xUY2gTwaagR/OCbrZTlGns4vO
	pQxkCdBlSBBUJ9hi3NOYt3uDodJlMqsWPidoBZDXFdN4vAh188IQWLrPP+oeInItxoPFI2AeGmz
	iTZ+TpW3JGQ==
X-Received: by 2002:a17:906:38c4:b0:c49:a571:c4f9 with SMTP id a640c23a62f3a-c513a88af1fmr1764980766b.13.1795975672443;
        Sun, 29 Nov 2026 10:07:52 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8ce16sm1061518266b.37.2026.11.29.10.07.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 10:07:51 -0800 (PST)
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
Subject: [PATCH v2 08/15] media: tegra-video: vi: Report stepwise frame sizes instead of querying subdev
Date: Sun, 29 Nov 2026 20:07:15 +0200
Message-ID: <20261129180722.142186-9-clamor95@gmail.com>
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

Update tegra_channel_enum_framesizes() to return frame sizes supported by
VI instead of forwarding enum_frame_size to the remote source subdevice.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../media/platform/nvidia/tegra-video/vi.c    | 22 +++++--------------
 1 file changed, 6 insertions(+), 16 deletions(-)

diff --git a/drivers/media/platform/nvidia/tegra-video/vi.c b/drivers/media/platform/nvidia/tegra-video/vi.c
index 15f05ca19c752..b41158760f007 100644
--- a/drivers/media/platform/nvidia/tegra-video/vi.c
+++ b/drivers/media/platform/nvidia/tegra-video/vi.c
@@ -319,29 +319,19 @@ static int tegra_channel_querycap(struct file *file, void *fh,
 static int tegra_channel_enum_framesizes(struct file *file, void *fh,
 					 struct v4l2_frmsizeenum *sizes)
 {
-	int ret;
 	struct tegra_vi_channel *chan = video_drvdata(file);
-	struct v4l2_subdev *subdev;
 	const struct tegra_video_format *fmtinfo;
-	struct v4l2_subdev_frame_size_enum fse = {
-		.index = sizes->index,
-		.which = V4L2_SUBDEV_FORMAT_ACTIVE,
-	};
+	struct tegra_vi *vi = chan->vi;
+
+	if (sizes->index != 0)
+		return -EINVAL;
 
 	fmtinfo = tegra_get_format_by_fourcc(chan, sizes->pixel_format);
 	if (!fmtinfo)
 		return -EINVAL;
 
-	fse.code = fmtinfo->code;
-
-	subdev = tegra_channel_get_remote_source_subdev(chan);
-	ret = v4l2_subdev_call(subdev, pad, enum_frame_size, NULL, &fse);
-	if (ret)
-		return ret;
-
-	sizes->type = V4L2_FRMSIZE_TYPE_DISCRETE;
-	sizes->discrete.width = fse.max_width;
-	sizes->discrete.height = fse.max_height;
+	sizes->type = V4L2_FRMSIZE_TYPE_STEPWISE;
+	memcpy(&sizes->stepwise, vi->soc->framesize, sizeof(sizes->stepwise));
 
 	return 0;
 }
-- 
2.53.0

