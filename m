Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798561356;
	b=f9hIlLu74/BU2sRT7UbS5TYvGTP9WK//qAOV3d3Al5gggDMBrv/xIIS4BEManq6ma/pE
	 htbUGBzn3OePR+mYjdorDZHk0088aE3MHjWKeBXya6TXfrG9FhRs4ytaYS0OewCJelEQ5
	 WdkrFm39FLHf2uww+xprD4jp0/KbnQst7erxvY7ZIgEq5WBGIeUR5HIDvVGzDU4vfNSen
	 d8hyaa6RRkS/PEeH4gsVm55TdSJT6grlbkuVaEZCT8W2+u4Er22c1jNB7oWhPby946AtV
	 bxBUiuNCNXrAwfZCUtuxLNYFL8Jdzo4Ke3D+famJByDTOcV78CY4qka+J4zMdgU5eOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561356;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=7i8fwV46hPRgfeTFp7eK+o9kiaZOGgm9Xlmx7KKee5s=;
	b=0XeWxheE2KueimffyyjTFxlM0C3/S2INlQePFUxQB+PcgT4eCzW/gI3wXKobgDmE9KLv
	 TZtEYkQa//O0bVE8Db+VJUDb8XvbNc3TZXvpwZNJ+IOGSVInqm6aOWiT56fiFqJtJ+oIg
	 Xo7NAmrnfxE2nVoXWnNLBcL8WGVf8UFfVVOyTxwNf4lt8rir5n+uXlEV6i+b4cP3JJ1b4
	 q3v3QTPJGDvJzlLStOrKXHUc/Hf6s16XvOcNmT++q+xKlhM+3WH0LRX6vwWUn1dt7l2ZI
	 qlZHaY0+qKQEy7xYx8qe3LMye6Yu0F1OU3OAkMIjooLKfg/K5Rcjivp57iJpHINLKdQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aNgr8V5w;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 097CE606A505;
	Tue, 29 Dec 2026 16:22:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aNgr8V5w
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798561355;
	b=u7ew8cc504CwA8M0VaLoei6CRiDf3KWviq1yZ0v/Fv9+h/njSevawc0Ind/z2VwdG/x9
	 fA1rcNLGBai94RJo7eyLgj/vwh6YbqotlWcpmFXesNZcAebB7C5Dwjo+WCXNsPbFlfE/S
	 Ia//fvybzPDI6qCWyZF5qWfQFlcIxo+HqQBQYue9i4S3zSNXq936bOZnEF9r0veBW+SlY
	 yTSaqhGGTrveEiaycT4sN0dOs39BajP2XgAnE3NPLc2fnLnrZrq+F/Q/HBrcHozlMjTjN
	 lidmncSroV4LPkG7K7yKmLP8VXZv+KKwaK/kawHvG64jGb9dWxvqEWADrmHrc5eUCqA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798561355;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=7i8fwV46hPRgfeTFp7eK+o9kiaZOGgm9Xlmx7KKee5s=;
	b=LWxF9HoaJTwCJMAiz7ecYSRjS/BC4wd8D+VcvhVcCkNYTcWG1YltkeNQg8dM0WWJZAyC
	 aCgdIdAiWqjdtytZjsVxD0Ug3XySYBcFSOr3LkL28RAiRFMz6FBgkPHbYTkbh0XRj4Qxb
	 ZRlBK9IVNXoFJ5iH8FETqwuLrsUZ5wn9cvTEtO2i9ElK+rRCaC2vLl7aBvvrczqUTaG2X
	 0eRqagkDPv5f4q4si0yntcv5YzzFwljrUQ5Qol7qtkeYAr30iMPeTZycpxsSqu+8cdKAG
	 6GWViN47M7kWtbyQA++UioEHGKx2QO7DvHpxzn41KZBr5t5q/qt3hMg2toAgeKjjFPg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 148A51F000DC;
	Tue, 29 Dec 2026 16:22:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798561355;
	bh=7i8fwV46hPRgfeTFp7eK+o9kiaZOGgm9Xlmx7KKee5s=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=aNgr8V5wt/j1YAhWd5RLer2czJqysy+xZW1KKlCfa1JZiuVgUcOQrXgwPCOlffAs9
	 g2BRPy2J4072LIiq0Jlf6YNoEKG5dAswQwGRXOZRCEIFHWtDEPFFxlNGS0ajasd480
	 EU2XNSbm9SUebuETeCI0X8xBL2oOaYbv3UAcs2soHRHgmPPLVR/HnzseU1BLDt+4+2
	 k8eZz/5cAzZ7YG0w8Gd4xav8JYzDtRhmOZ0MvL2BBnsp0MhkDm3kEQ/TZE5gAbUiIC
	 nfBmo1kFVCxQHNX/z+pcRiDrj2u/DQITp+5RqblinBS5G5Jd2gGALBhNjugWy3hktj
	 3nvcLKfgOj+Ew==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 77CE95873D;
	Tue, 29 Dec 2026 16:22:34 +0000 (UTC)
From: Jialin Yang via B4 Relay <devnull+zeshimengxin71453.gmail.com@kernel.org>
To: Rob Clark <robin.clark@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Jialin Yang <zeshimengxin71453@gmail.com>
Subject: [PATCH 0/2] drm/msm/dpu: fix CTM S31.32 conversion and PCC
 transpose
Date: Wed, 30 Dec 2026 00:22:33 +0800
Message-Id: <20261229-dpu-ctm-pcc-fix-v1-0-87a29ea6a672@gmail.com>
X-Mailer: b4 0.16.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798561353; l=1057;
 i=zeshimengxin71453@gmail.com; s=20261218; h=from:subject:message-id;
 bh=QjS3JekafcuyWMtqpXoFzIq3nn4GQ0Wm+SomjGuI1v4=;
 b=3reHpxAUEeS3IBpxCyu5QFiVVtTqi2CQA7B9BVUhHb3WFAuzTJ2Zw2vDTfKn7cMhNdBP2giET
 dp1nyGNqxSkCS1ybB2lD2RjyMhBohy/3T4QsU7u9EjhgI04Sq/M2962
X-Developer-Key: i=zeshimengxin71453@gmail.com; a=ed25519;
 pk=xGA/zC6CKBm/ULj4hGbl9eLGeKlmdx5kfHaEtEOCjVI=
X-Endpoint-Received: by B4 Relay for zeshimengxin71453@gmail.com/20261218
 with auth_id=1923
X-Original-From: Jialin Yang <zeshimengxin71453@gmail.com>
Reply-To: zeshimengxin71453@gmail.com

This two-patch series fixes two independent bugs in DPU CRTC CTM-to-PCC
programming in _dpu_crtc_get_pcc_coeff():

1. CONVERT_S3_15() masked off BIT_ULL(63) without negating negative
   struct drm_color_ctm entries, turning negative off-diagonal color
   matrix coefficients positive. Replace it with a helper calling
   drm_color_ctm_s31_32_to_qm_n(val, 3, 15).

2. _dpu_crtc_get_pcc_coeff() populated struct dpu_hw_pcc_cfg transposed
   relative to dpu_setup_dspp_pcc() (which maps cfg->r.{r,g,b} to the
   red output row registers PCC_RED_{R,G,B}_OFF).

Both bugs were encountered on Xiaomi Mi Pad 5 Pro (SM8250) when applying
a 3x3 color matrix with negative off-diagonal coefficients, and hardware
testing with both fixes restored accurate output colors.

Jialin Yang (2):
  drm/msm/dpu: convert CTM S31.32 sign-magnitude to Q3.15
  drm/msm/dpu: fix transposed PCC matrix in _dpu_crtc_get_pcc_coeff()

 drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c | 29 ++++++++++++++++-------------
 1 file changed, 16 insertions(+), 13 deletions(-)


