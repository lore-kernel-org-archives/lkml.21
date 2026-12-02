Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796249343;
	b=AS4XpPJclN4Q1ZDSljNc5ESLlnm33V6mLNzGxMPtrhMZfINrMnlfEJRgZ8Z4MwUCNbx1
	 4Y1g3DXl6Qu3G5ZbSQy93MjHNLBCzYfEhCDitc9fnkKnod6YMLJeMeg4KzCcfkATW9b6i
	 DDQkgovN/AUiLATGXF+cJTlJuyWPV7TiuYajyOg61/SSBBLKwVt+8iuUmGHbFsD9To73a
	 oGhIX2NlRCPwd5KCkny4e9DqnwEDznYvbgldceJR2gF/xSGUNURosrIUkciOXRN+deS/y
	 gCg1Aj9r0DQcLEbjDomzvlMEkxD+iiZ7XEAASyINMy53xLO0iElUwsHEut4dFTSlizw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796249343;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bJXqcOy14U1kKLB6YZUVJyaOt0NjPjfwbJv2Hd7NCqg=;
	b=m/Q1sodxwTjt4C5ygIU3fPsQALzrM7msRDXWqIGQJtw6GubVPxufpf87PijpOLZSA9zS
	 N6uAiR/aW2jO61tliPWj7Qgs5zH6ucKud6wMxmSJl3+S6/sTa1ZZa7jVaBUqQu2kmckmF
	 lUI3HA8ZgG3KPwSIjmLxNYzvDbLiSHhwtTXhEDi6GXXlyziqDWUFnrsrPa4eRjWQjkl4P
	 0Nu3H0YZkNoe5mBAKNiev9KetEnasw4fHzLKRL4Gs7AJ0GQQEb/U4oODfg35+RZuQAOxT
	 S9pRJTEkmPHGV6lyJIaQwetL3Du0AnG81ocnzOw7+Oa/edMajopS3WFDd4icKiX07iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i7SBo7vH;
	arc=none smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94C5B606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 22:09:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94C5B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i7SBo7vH
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b51871c5c4so2589227b3.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 14:09:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796249341; x=1796854141; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bJXqcOy14U1kKLB6YZUVJyaOt0NjPjfwbJv2Hd7NCqg=;
        b=i7SBo7vHknxiMyJRTAR66XDAS7FgVvP1K/+grP7rUCgBipbiZGjS9CDGeZBsIJTPTR
         6l7FerK7fFf/6UXdgOIqYdIKuMt7PSc8MrRkQOFEOSPrMrPU7uzudGGkN9rDwQsUKtxp
         1xADHhCr+AdytC4IVE4MOTXLPQSdgjaeFGfM8+XiehjCKjBZ5eAmgq/r2r2CKQ4C8vIu
         sKeQp2hFplawCbenB/1XNwDpNM93J/M7ptXdLsNDOMC7qb4BRsGyfKKhslS7cNeU76m9
         GOJNFWUlYc6yfSzoHevf5kzAcVSsSxH2JJqLxBG9kdzh9awGZlFzqQ9kv0BXBWGNCFS5
         90Uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796249341; x=1796854141;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bJXqcOy14U1kKLB6YZUVJyaOt0NjPjfwbJv2Hd7NCqg=;
        b=o6RtcUB0yogpyE58NuEKseb9zYy43X682QJk3QVckxW4plN//EYX971fyUwqAx39bP
         DI4ROS30F8eMLmwjuyhZwdQ/1M/rBBizZh6JTEBnXAUrd3K3/gFVGYHrRgjhIg5VAsf+
         +xX8PGiWD+/993lpiKzvG8YKDw6shEevoeuCCFmN45xdByZKC0SGCo0VrGx5VNl2L9OJ
         0sDVpkjhtFQ2OLi08zPtGOXWqss49QD8I0DxOdxtD5aM/SPo6GSv+QkWHSd6Xd7KHog1
         fEUKweSOuPvauSAr4D0H375NQoMLeBX0bMiQLVux3H7uqZXFi0Atl9+41iKZU8AyIKt4
         bmUA==
X-Forwarded-Encrypted: i=1; AL+hErGwOs9Emq7FAgTrLH967oGqMgYg2lmaD1JYkJ+xjh7ozQJCxdp4WREPxmoPRsAVEYjP5KDGjkNh2eSeCAs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9t+5Sp7MBi7pK5ueuxpIA5eFynYHu0AqaLoNAV6ooadTHBwj5h
	HZGKhW2PZpz2EiFspJx0nJN81jsKKdzOZO77nPqZJPB+1CN4bF2SkP7+
X-Gm-Gg: AZFdTZcPhf0WoAZf4muV7MNMDhwclMitK+pl78eiOK3pGBD0a+O2BxPQqpiJQDzxmHI
	GS8WpnLFU7u4rtc1/rvNn3tAUAWPWVLQyjU8KBvTorhGDuJMfzn/VsADHivZ2aVEsFcZVcpNXqj
	2uh5MyJ1i1OCGtDDGQA3u4s0XHufro/6Px6Mk1/u1nPAPiBXhiEPkFwN7UyJRAsazs7waLZXOeK
	peRzOYaGS4dbbO4l7OzKx9s0Dc5Umh3mgpp4PJk1p1SDC7HSkUiIvaHmjbqHD7pjg3+luVqkunN
	66UZJyGiZlNGPx4QayNkjPOeS0jXSmPgDWci0WlOhTBp7uZNAohIH92ePsZAeJdy2jVmP8yajLm
	ZmnnWpyXYK0cVlCKIffYT8DMBuZ4l56Ftr2hlz9dG18LK6LjdESyrsq1l3a3CAOApKxbbBBgUEQ
	2TSo5bfQxQcTjCOCjv5z+/TB/zqLjEXYl9drPhZ83dPVjodB9ftasVP4H0Msgbacmpox0dDKmHc
	LGjLjnvpF2xCd1aokg57h6sO09Jm1SO/8HFZkIfS9uzN6w6+Ue1ospgA3cdMVMStQxn7EikXdEz
	66ZCeb3Q4Le70ooHA7fpshaM5Rk3kvn1SUO07wJC9A1hhjDaXuBDZ5f5Ny6GYIOd84fPXai6kVg
	eU8oDZTn5GDQSu8NPkNS7/MhC7VyiR58yWXQPEdrR7BqvVGg=
X-Received: by 2002:a05:690c:c4f9:b0:8b1:533a:e19 with SMTP id 00721157ae682-8b5f636af91mr874687b3.35.1796249341409;
        Wed, 02 Dec 2026 14:09:01 -0800 (PST)
Received: from DESKTOP-CCCBR7P.localdomain (99-107-70-189.lightspeed.miamfl.sbcglobal.net. [99.107.70.189])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b520c5b6f7sm164826497b3.9.2026.12.02.14.09.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 14:09:01 -0800 (PST)
From: Liam Georgiou <epikman20@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>,
	linux-media@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Liam Georgiou <epikman20@gmail.com>
Subject: [PATCH] media: atomisp: Removed unused custom V4L2 control IDs
Date: Wed,  2 Dec 2026 17:08:48 -0500
Message-ID: <20261202220848.76736-1-epikman20@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Removed IDs:

  V4L2_CID_ENABLE_VFPP
  V4L2_CID_ATOMISP_CONTINUOUS_MODE
  V4L2_CID_START_ZSL_CAPTURE
  V4L2_CID_EXPOSURE_ZONE_NUM
  V4L2_CID_ATOMISP_SELECT_ISP_VERSION

This works towards the "Remove/disable custom v412-ctrls" TODO Items
"
* Remove/disable custom v4l2-ctrls
"

Nothing was using the IDs so I removed them.
So they are currently missing
if it is perferred I can come back and re-add
them and just comment them out.

Signed-off-by: Liam Georgiou <epikman20@gmail.com>

Date:      Wed Dec 2 16:47:12 2026 -0500
---
 drivers/staging/media/atomisp/include/linux/atomisp.h | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/drivers/staging/media/atomisp/include/linux/atomisp.h b/drivers/staging/media/atomisp/include/linux/atomisp.h
index 7d7f57c2d..18a0c9684 100644
--- a/drivers/staging/media/atomisp/include/linux/atomisp.h
+++ b/drivers/staging/media/atomisp/include/linux/atomisp.h
@@ -855,8 +855,6 @@ enum atomisp_burst_capture_options {
 #define ATOMISP_RUN_MODE_MIN			1
 #define ATOMISP_RUN_MODE_MAX			3
 
-#define V4L2_CID_ENABLE_VFPP			(V4L2_CID_CAMERA_LASTP1 + 21)
-#define V4L2_CID_ATOMISP_CONTINUOUS_MODE	(V4L2_CID_CAMERA_LASTP1 + 22)
 #define V4L2_CID_ATOMISP_CONTINUOUS_RAW_BUFFER_SIZE \
 						(V4L2_CID_CAMERA_LASTP1 + 23)
 #define V4L2_CID_ATOMISP_CONTINUOUS_VIEWFINDER \
@@ -867,16 +865,12 @@ enum atomisp_burst_capture_options {
 #define ATOMISP_VFPP_DISABLE_SCALER		1
 #define ATOMISP_VFPP_DISABLE_LOWLAT		2
 
-#define V4L2_CID_START_ZSL_CAPTURE	(V4L2_CID_CAMERA_LASTP1 + 28)
 /* Lock and unlock raw buffer */
 #define V4L2_CID_ENABLE_RAW_BUFFER_LOCK (V4L2_CID_CAMERA_LASTP1 + 29)
 
-#define V4L2_CID_EXPOSURE_ZONE_NUM	(V4L2_CID_CAMERA_LASTP1 + 31)
 /* Disable digital zoom */
 #define V4L2_CID_DISABLE_DZ		(V4L2_CID_CAMERA_LASTP1 + 32)
 
-#define V4L2_CID_ATOMISP_SELECT_ISP_VERSION	(V4L2_CID_CAMERA_LASTP1 + 38)
-
 #define V4L2_BUF_FLAG_BUFFER_INVALID       0x0400
 #define V4L2_BUF_FLAG_BUFFER_VALID         0x0800
 
-- 
2.53.0

