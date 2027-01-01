Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798817206;
	b=bRTK6O5EG5EzZdumrFDO0Cv1kg8RsObYA9+skCJgfqdlGCFUfBv8MmY+hZcvZyyMFIsR
	 YpFdPJLpXr9xvgIU05h0cDjn7m13F0LVQnUBCZyzXfXouxlKUPUUTTrSKJYJ+u7YZsHrF
	 aQTU9ymJKzuSR64WVXS0Pcg7zRHDYsUeTW/KhSPd/aQeIdGN4elKYJv6pTIqajuvFAWI2
	 ELoqA98oZOEH2fKcowowsYIWDPbSSund5MRTBoCYsTerYqFofex6AME0eXELwbu3kd01s
	 DoajyylvLny9FkyeP6Z94jl5+fEOBZH3i27k1uwAYeIy0NA1GzHAbJJMLZAlDzXJOAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798817206;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XGiYjsRP+LNlCzCwFlBus1YturzqHS/ri92ul6bZ9HU=;
	b=KxVSnsf10V4mEfZqxPqH8bTRWo2ZuGk0I+lF3Gz2ryLfsW2KTOMH8mdfJ/J3/Pa9Ndvy
	 mgunbNZxe5m64o8my8zd6SFASXrCQ/9j9k8suRPMS5Bd0eFeX1/4iBoBbkk4Ui8nvrWrG
	 5Lm7/BMJicnqnZ3XuL9Zq2SIpvCP8+7WMQE2u50q/+bLX8OKvbPmqlL3QheHwmYEQUdfn
	 XaikPjMAhUaWwd5CiSUwERLcN4CeOo5TRHdMSvPHSNXiYhIBNOrUK7oOXE3uxMtpW1vyd
	 CiDF7Uaxm6zcP83c1Bms1li/d2pxGlFP66x8e5hl8MifYu7urNlaFiZrx0+b4LXBsig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tScAB4fO;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5217A606A683
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 15:26:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5217A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tScAB4fO
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38abd922fc3so14142148eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 07:26:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798817205; x=1799422005; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XGiYjsRP+LNlCzCwFlBus1YturzqHS/ri92ul6bZ9HU=;
        b=tScAB4fOOSBfI80x4twjcuBa8DP29jO+gi+kr1gSdHq/Ica/J2e4QnfuS5zS4Yr3fg
         Fx/MekspAAj893il9MoeoRaX+26/fc9pgw+iRTy56Q6zy+MwPWVvBDgqSy/TGG9tRBYQ
         66HwH/2lIEtCYvkGWixmLNhLG727zF4A6CLcC6aORt07aKJXVB29+dP7t7s86IJk7SoK
         8G9d1w4hbUZv+vRzzi9CE3f/TKdbxKKWhFS3z2TpbcUxivheEF8Z5XchQjgKjTlOeoRh
         1CdxPzNWhjsafTB36vjrOsiPzbZm25L4B/H6xI7itYpc6w8jWlkFbnhVdYXHAwk/jCqY
         YZkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798817205; x=1799422005;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XGiYjsRP+LNlCzCwFlBus1YturzqHS/ri92ul6bZ9HU=;
        b=RZ1HjVqpI3aAZbafW44o/+kuA42SPkrrW6PwzzhPHBP0+KqYjs2OJFkS8KT4Q3eWIP
         UgbxTMy7AAh5t2lMDEMP7CmDQ9Sbhfdcyprp7GmNHDvb4mldBNyFrAU+3xmO8q5MFbsA
         JRrrZ+tTZMz6aJ9KpLFbTRmPak9hyrfHQ/m4pv0elIVJAvLRltPxNkx7Gx/71rIUFqTI
         RMHgwJQ44MstTbVrGRhCvW7KfIndAAOQnBYkBhzYnyUYxnPAKvwMNsXrlls5+AGGx3LU
         JCeGn9yv2vwy9npbPGx1GOlGLF4TB7MHzvtCrZbfOjvcs/pLJa3HGdnvVlkvhGxgX1Oz
         LWnw==
X-Forwarded-Encrypted: i=1; AL+hErH0FEf4l4WwCDl6tAmLHnzfHxLJa0e0JksZRFUaN9kYEroCZeJEYl0XDAcmMY6vjMkmEugSJ5P34bu0mqs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHx1ObJEew/8WQezLQh3O71aNKUlYvFbrmEEXmXvEIGgOb5uI52
	y0ut/Dbbi1qGYolOTbGMiuWxr4pWc7tVyMFNwvHhPWYwUPKeRgOjPq2X
X-Gm-Gg: AZFdTZdj1td9FOH2yORxUOFOoxn3doB+ZhIvjIxMMZ3RlOI6JC4wIogL5dBsmyMO2uE
	HXDGucHbMbRwheMeG8cuAPbp+bb0T8qxALB80OIApgf0Nk0XZyoNcGX9zTdPNx5jPGfZWbeI5zh
	OAz0ut3spWFGBUu9Kd136JjioxfaSHBeFKrS7WK8kiLGKOfLpllxd+b+0TPQYYL/9tmoi+D1W2s
	p9iGXyjw3hQObCgQGkXv03kH9z0f4Upa8OwHcOUt5SGgV7naVEH5/XqF53FhTvsVjr3y9jQBNfc
	Z73ZpBsgLykR8rzIfeunECD7WA+d3H5Jvmw5bzH4IITjnXwy0U/87DM+n4Be3Zm9ByL2E5d/y+p
	52s1mq9hGxjs+OPXC4fU0cctxN4V/iOeRKUFJqWW7tQAxQkohzZvWmTJ2bGxgDiJ5smI0CaPSK/
	KMju9RgcSENapxy4ftyReWvabV8+a3gBQDeAfIkh9MXsKgGFnz7H3VRaouBeXIh2rcuR/315WpY
	fYSQLer439VE83MV7x+se3QSJJbSfRdIPMiITC0tKBxIx4DT9zvgvhWamMc4NNuLFC2o/c/vW3L
	VIoaSR36j9CWd57wYK4+Yb89m7vbjeJ+QXL7NAKMoT2YEI3TZ0hwvG9CV4asvKJsA+CDciXj0ka
	dBWQ/aPOTF5BMAnmJ
X-Received: by 2002:a05:7300:238f:b0:386:b526:251e with SMTP id 5a478bee46e88-38b27845c59mr46345479eec.10.1798817205249;
        Fri, 01 Jan 2027 07:26:45 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm127173639eec.4.2027.01.01.07.26.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 07:26:44 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Robert Foss <rfoss@kernel.org>,
	Arun Iyengar <aiyengar1990@gmail.com>,
	Sidong Yang <sidong.yang@furiosa.ai>,
	Gyeyoung Baek <gye976@gmail.com>,
	Igor Paunovic <royalnet026@gmail.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/2] accel/rocket: Release the devres of a core before its slot goes away
Date: Fri,  1 Jan 2027 20:56:26 +0530
Message-ID: <20270101152618.a7f8f0c4ee84b9d2@lapis-mainline>
In-Reply-To: <20270101152618.1e69f08d28578c16@lapis-mainline>
References: <20270101152618.1e69f08d28578c16@lapis-mainline>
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

The resets, the clocks and the interrupt handler of a core are devres of
the core's own device and point into rdev->cores, which is devres of the
DRM device. When the last core is removed, or the only one fails to
probe, that array is freed before the driver core releases them:

  BUG: KASAN: slab-use-after-free in devm_reset_control_bulk_release+0xbc/0xf0
   devm_reset_control_bulk_release
   release_nodes
   devres_release_all
   device_unbind_cleanup
   really_probe

Open a devres group per core in rocket_probe() and release it in the
probe error path and in rocket_remove(), while the array is still there.
An early error return leaves the group open; the driver core releases it
together with everything else when probe fails.

Fixes: 349a91af66d6 ("accel/rocket: release the shared device's devres on teardown")
Cc: stable@vger.kernel.org
Signed-off-by: Utsav Balar <utsavbalar1231@gmail.com>
---
 drivers/accel/rocket/rocket_drv.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index 40d2966f767b..816248b62628 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -185,6 +185,14 @@ static int rocket_probe(struct platform_device *pdev)
 
 	guard(mutex)(&rocket_cores_lock);
 
+	/*
+	 * The resets, clocks and interrupt of a core are devres of its own
+	 * device and point into rdev->cores: group them, to release them while
+	 * that array is still there.
+	 */
+	if (!devres_open_group(&pdev->dev, pdev, GFP_KERNEL))
+		return -ENOMEM;
+
 	if (rdev == NULL) {
 		/* First core probing, initialize DRM device. */
 		rdev_group = devres_open_group(&drm_dev->dev, NULL, GFP_KERNEL);
@@ -213,8 +221,10 @@ static int rocket_probe(struct platform_device *pdev)
 	rdev->num_cores++;
 
 	ret = rocket_core_init(&rdev->cores[core]);
+	devres_close_group(&pdev->dev, pdev);
 	if (ret) {
 		rdev->num_cores--;
+		devres_release_group(&pdev->dev, pdev);
 
 		if (rdev->num_cores == 0) {
 			rocket_device_fini(rdev);
@@ -241,6 +251,7 @@ static void rocket_remove(struct platform_device *pdev)
 
 	rocket_core_fini(&rdev->cores[core]);
 	rdev->num_cores--;
+	devres_release_group(dev, pdev);
 
 	if (rdev->num_cores == 0) {
 		/* Last core removed, deinitialize DRM device. */
-- 
2.98.0

