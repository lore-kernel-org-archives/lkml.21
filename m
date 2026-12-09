Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823229;
	b=xyNFe4bFoDaOlUNKIXioipCvdPmvRzgN5/B7+oRd8yiC8zCDlwJ2Bju2TMOwZ9es9Olx
	 evb7rh+IKuNGPixxqIndMwUWe2K+ZYlZRFRkmjijYxvw8SAVGch+yn56guomf/pkpNVr2
	 0SQpzgVchTP3hEEDDjpomGH3HqZ+N34b6tVux2AgLlnT4t45/Jcv+tUYKSpMhfF8mDV//
	 FN+N8HLlLFMCn8Z63ezziwXD97vkqb6yATWocT57F0rjC7jObxYH8Klsa2lXpF8qnxcdW
	 Ff83N1hibwLIj/u3UKogrJ4Cgrp1+49JLnKp8Sln3uBt5gOb83yjj69J+FniwJVO83A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823229;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=zMAksL6hBuuDYEqBiK2iE+tBBMr+IX3s5SBQ8TzNsK8=;
	b=L61vXGmgZ59KxiHk8b2ECTFzupQwGCwgpSRswlEcU7afFf1l7oL5d4goMUBjepeJQnNx
	 E3Embk7gd+uLGeCYIfK+ILjwTqz+9JUiQXdEIRNO9ANzd/owVLYAGJWJdtmJ2MFdoo61j
	 0H28pQMapQvhpokcONk9nIVatATnbd7RU0gt7X4rOifRYyXPqiIHzEj99BskENavr9UeD
	 VjlyGJ8elWBdlDwFmIvkjQ0FtPgjDf738ldj20pIgigQZxtOKk3CWn7Hrbuygu57BzeSS
	 oybpcKWPm5l+35mf5eRPLqytQCxvmOCMVoaRfKI0Qh8JcLIxrvEW4p6zzYAv9tX1Ccg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ftKFDWIe;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A15E4606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 13:33:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A15E4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ftKFDWIe
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 4F58FC08CA2;
	Wed,  9 Dec 2026 13:34:00 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 0AF0E601DE;
	Wed,  9 Dec 2026 13:33:46 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id A0D3711ED1769;
	Wed, 09 Dec 2026 14:33:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796823224; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=zMAksL6hBuuDYEqBiK2iE+tBBMr+IX3s5SBQ8TzNsK8=;
	b=ftKFDWIeq4gIA2I8V3vcu6tFbuqwGDy6fMRLIJxp2P8X2TbR2rGrtFvtR/fN17pWfbX5Xv
	EPysQkx9sXupf+M/nlUjVG7r6Gxog49+gl/tW5bLrqg6VoTMkOKvA1TIfsHvfkfBGdlyJK
	jIZNzlGkaCgHk8n7EuI1791VLuBMh9vrRTGqurtRlAWfqJoNNjA5gT/zzUbXEZ6lFKifBs
	Nfoqw/XDAiJsv2Sgp9Tb2TFK1iboh5fcsFQH6pjfmUgoqjsJ8DDTOGyLgoCURx+NOUNlcJ
	q78Xlz78jFzivlpuvh2ABy87dQVCi6xfB2qjfU0Wo4gH25sAVhtCXqofJNCaFA==
From: Louis Chauvet <louis.chauvet@bootlin.com>
To: Haneen Mohammed <hamohammed.sa@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Melissa Wen <melissa.srw@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, 
 =?utf-8?q?Ma=C3=ADra_Canal?= <mairacanal@riseup.net>, 
 Harry Wentland <harry.wentland@amd.com>, 
 Pekka Paalanen <pekka.paalanen@collabora.com>, 
 Arthur Grillo <arthurgrillo@riseup.net>, 
 Helen Koike <helen.fornazier@gmail.com>, 
 Vignesh Raman <vignesh.raman@collabora.com>, 
 Oarora Etimis <oaroraetimis@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261209-lut-v2-0-38e1ed2ce47c@gmail.com>
References: <20261209-lut-v2-0-38e1ed2ce47c@gmail.com>
Subject: Re: [PATCH RESEND v2 0/4] drm/vkms: speed up composition with a
 precomputed gamma LUT
Message-Id: <179682321948.2766287.18021510903082906935.b4-ty@b4>
Date: Wed, 09 Dec 2026 14:33:39 +0100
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
X-Mailer: b4 0.17-dev
X-Last-TLS-Session-Version: TLSv1.3


On Wed, 09 Dec 2026 08:28:33 +0100, Oarora Etimis wrote:
> Four patches: a fix so that a frame uses the gamma LUT of the state
> it is built from, a precomputed table instead of per-pixel
> interpolation, a KUnit test for the table, and the CI xfails that can
> go with it.
> 
> apply_lut() interpolates every channel of every pixel: 2.36M per frame
> at 1024x768. kms_plane@pixel-format takes 160.1-167.8 s and
> pixel-format-source-clamping 78.9-83.8 s; both are Timeout in
> vkms-none-fails.txt.
> 
> [...]

Applied, thanks!

[1/4] drm/vkms: use the gamma LUT of the state being composed
      commit: f62d7c184f4796efcc47c1d8e52753f562f7049a
[2/4] drm/vkms: precompute the gamma LUT for every channel value
      commit: 9c01914eee08dfb6cb17cd2d94dc6916b9f7cfb2
[3/4] drm/vkms: add a KUnit test for the precomputed LUT table
      commit: 88f6f3539067dba1eef044f84da52af848d9951a
[4/4] drm/ci: drop the kms_plane pixel-format xfails for vkms
      commit: d2764084563d4523cf4d21ba1655656baba67e73

Best regards,
-- 
Louis Chauvet <louis.chauvet@bootlin.com>

