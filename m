Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798524757;
	b=AYHmsM1N3eLLcFEQE7V9P0R59APJOR4VdDHS5JbPcMhxBRm81rkebK/eSbRzHb1wJo6o
	 pclde6J7YQLlySxMMBkND/iE54ZooJjQaEWTTpIyP5IhILdF0UOuvCMFmMQVZyHqGJlc2
	 kiyghBi85wuKI5EPTDt22pPLQiW2DsGY8MGe7W4WS4XM9KPvm6Dj0BQv3HOdQ/uA2vh0O
	 DTcBg9PO8RWp0iv+K0tJOMGq/FBwYBW/w3opbk1GGhNlNZCksx3GRoY67VF0kwOUHahKF
	 DWrTo5tlHG77uq993U2rYVEmIPx3eRietiMZkq2dUkYNj6mJWylpjsyX9MyysSIZkyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798524757;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=L9B6SjLXi9ejWtjwf/Jfz3ih64VuP2YMqmGqGQBq6Yw=;
	b=uIaKyN+2RBgxbeqGkG7cfSdCITFkLRc9w6csW21qMSCKHq/gvH9boW/lvpGzSOu+Q5hD
	 K9xe34A3gVLYbmsut5QxJNEhQNBaEOylfr9mYuN9GVMhM6W68wLgXWgNEgNsLYgrAI6F5
	 j2hqrd9FQtxi3V2xcZ6LY4LsdYxA2lAjhsR2vdu1FUVy6PW4UQjnQOodKrmROwzs5A0WE
	 +0LYpVYUEoZGR6s0Xb4RFtKRL6XMdRSwlUEF8d/z3mCKmmhZLtIKW4tC9Ds2V1Vp1bfmC
	 wQniZnJt2lYxm2YDC/70IG6+f0iwDRyoXPSbdqhAC21PcWyl2twQJGBkvHZUdxWpvvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ohKUQlrg;
	arc=none smtp.remote-ip=209.85.160.52
Received: from mail-oa1-f52.google.com (mail-oa1-f52.google.com [209.85.160.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 714FC606A69E
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 06:12:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 714FC606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ohKUQlrg
Received: by mail-oa1-f52.google.com with SMTP id 586e51a60fabf-48e9476e26aso2106264fac.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 22:12:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798524756; x=1799129556; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L9B6SjLXi9ejWtjwf/Jfz3ih64VuP2YMqmGqGQBq6Yw=;
        b=ohKUQlrgGY7d95U+rWegrb6oVygTExDDJBzvtim+/xOySp3JlzZmmT2cULx97qGohP
         gVaXANv57rDGS2F0J7Y1vRpl/tYkrEHy58iyZKqUKShX1J4jWNks9afnjORtjghdJxYv
         +Hqgn6OlUIr9DaG6xGpVeTiXTUXXBg+gxP5PimImY+2QlfATbKiFxYRszc9tkk8vxd3e
         glIn0apJ54poABbNpnsSb6vqPbpNTMPvFmplneCQXMHnWMdRLXrIKqIVkhbhGnef5tzm
         IYiZZ8SYmqAzjc1iocTiKiGdGRyfNU59Pb0eBjGp5LL8SzFU2w1GV54ji97/Q0ewUC54
         DfQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798524756; x=1799129556;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=L9B6SjLXi9ejWtjwf/Jfz3ih64VuP2YMqmGqGQBq6Yw=;
        b=gskpFYz6upSpxUBKMY7bjaFDOYJ4cGkZJI4FIO885f4AAUcSWm4ATItKKDX5RJqjeB
         3Q8jBBRXkSbwEurx5/tfyIOrIxqZ2waj2MX//GjQAbqZMX+vGM0wfL52TfhADRM5BywE
         +P9Uvw0Gvw6KgU0zjuFAnRqM0PB5G5KWT6i6d0BK1iKHaJSQF3aScEhEbeqE5nLzcOJQ
         eeJqZr7BDcbkeuM4F+F+gDZzkWJtA9JAvcYLBaRWW23fjXN546vbvP9itKmXxLSjpjxp
         sZrSJxCFbvRvoLMRT8pk/Q5w4tbIAdoKhddb7dVt+fTJ1H+I+wdOm3WPZyv1//hozs/M
         5/CQ==
X-Forwarded-Encrypted: i=1; AL+hErG3MvLN4vEmyUvzgbFIXq11X/GVU2i02JFB1FqtxzaqvF4O1ORmxKhVh6hwLwmNIjEfcnbBYfoKhUFShmY=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/v2tVPO8RtHc31vIDRqe2l0l/nam8YooEJvZTzJET57LOv19l
	MMQcUnmQaubszVipw/SLhJB606wi+WPDSPO5LLcElC5DsXxf1WCyQqEeW2EA9w==
X-Gm-Gg: AZFdTZc96CjYVUHC7nCDpw97ojNp7RkC8N7YIk78JiHV72o4ZI6yALhfdUNqdGyqyLU
	P2s6FhGFinKE3X6yrSXPZSWrYwPvKT0jPrJiP3XqBD5yfXUSLjNuPvPeh2VEDEj/n0iLth8iXoA
	56YhB2vsX1eUAekn25tukg4xtt+h+Ej1O6fdx9IATEopaGeSaQW9yTMLhyvmJvKQiQ/ohxmHsUl
	CBUM8gQMjvHsJ0Ql9YF1aFAyH00K9Sq+qo68/BHoIMRTyvyopVibO3yDAeNgXrpG7wXN1s13PXB
	UEfT353Ct5mXwHJSKPhnEt6RNYAJpKc4Ph/Yw5ItngwpZ6Nv0Kpj+1osnC8SQ0S4WrMfJbJPA4j
	Rp5cZOzXfA7mG+tDIDwLABoTxVq1UwNu1qe2dhJ8C+k3s91rwFA8IZUXWaMZGkawP5FlwKxbBhV
	eh20v8h0xi+3Nj8qmRA8YtrlHTq+2hQGnGIiqbQpe3NUAIvadFbeapLNHTjz5zUtn+L0jNwgNli
	9+ellBqjhHk649nzcbmXsvvmWBS2Hq+C4PZklk9zShvenAl//+gSbxIVlTIXVUB3sUJFve0X485
	Vq0A2DtVF5DzhTzE6N8q2C9MPXFoiycDjxKaliC2yicR7tv9U5EVnQsEe6bh4W2IUuvealqTYan
	fAYdi8jsMt57SFD0NENZ6YxqZkFpssD/wK8ptepijS7MIUEFfqduxSkpOW91qUM225TQrXeAo0a
	2gbdWSDHP1EHOu
X-Received: by 2002:a05:6808:c12d:b0:576:1161:dece with SMTP id 5614622812f47-5899e4ba0d3mr17433746b6e.42.1798524756048;
        Mon, 28 Dec 2026 22:12:36 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58565cad355sm20861218b6e.5.2026.12.28.22.12.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 22:12:35 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Harry Wentland <harry.wentland@amd.com>,
	Leo Li <sunpeng.li@amd.com>,
	Kenneth Feng <kenneth.feng@amd.com>
Cc: David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rodrigo Siqueira <siqueira@igalia.com>,
	Hawking Zhang <Hawking.Zhang@amd.com>,
	Le Ma <le.ma@amd.com>,
	Tim Huang <tim.huang@amd.com>,
	"Jesse.zhang@amd.com" <Jesse.zhang@amd.com>,
	Lijo Lazar <lijo.lazar@amd.com>,
	Mangesh Gadre <Mangesh.Gadre@amd.com>,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 4/4] drm/amd/display: Remove the s3_debug file when unbinding
Date: Tue, 29 Dec 2026 06:11:50 +0000
Message-ID: <20261229061219.3917775-10-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229061219.3917775-6-oss.patchbox@gmail.com>
References: <20261229061219.3917775-6-oss.patchbox@gmail.com>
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

With CONFIG_DEBUG_KERNEL_DC, dm_early_init() creates the s3_debug file,
but nothing removes it. It stays after a failed probe and after the
driver is unbound, and a write to it then uses driver data that is gone.

Create it as a device-managed attribute group.

Fixes: 4562236b3bc0 ("drm/amd/dc: Add dc display driver (v2)")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c    | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
index 67bbf95a8c7a..61bd96c7e30c 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
@@ -2779,7 +2779,16 @@ static ssize_t s3_debug_store(struct device *device,
 	return ret == 0 ? count : 0;
 }
 
-DEVICE_ATTR_WO(s3_debug);
+static DEVICE_ATTR_WO(s3_debug);
+
+static struct attribute *s3_debug_attrs[] = {
+	&dev_attr_s3_debug.attr,
+	NULL
+};
+
+static const struct attribute_group s3_debug_group = {
+	.attrs = s3_debug_attrs,
+};
 
 #endif
 
@@ -2925,9 +2934,8 @@ STATIC_IFN_KUNIT int dm_early_init(struct amdgpu_ip_block *ip_block)
 	 * amdgpu_device_init()
 	 */
 #if defined(CONFIG_DEBUG_KERNEL_DC)
-	device_create_file(
-		adev_to_drm(adev)->dev,
-		&dev_attr_s3_debug);
+	if (devm_device_add_group(adev_to_drm(adev)->dev, &s3_debug_group))
+		drm_warn(adev_to_drm(adev), "failed to create the s3_debug file\n");
 #endif
 	adev->dc_enabled = true;
 
-- 
2.56.1

