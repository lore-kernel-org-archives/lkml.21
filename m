Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798524755;
	b=XM+I1ZtU4ruhl9GpJHvWYOSwVjaS12eDcZXuNQSr5VTuo458v70WrIMrJwpfcHc5B9XQ
	 F+mIu6Egpp6H0wXN/MRduyckp4wYNqzWchei40kwoqVLW8XH58SZmezyzPdiUaidI9k7i
	 gh1MgEPjCl4eFqmYdOhd3d0i3zAHn2KNi3GAjzu9q6cG532jk3nlAVnWPi1S1JphMMJ0i
	 XmkQbH6swloUrtkZrEZvxf3xlA24NXT4JZNiIUXPB1xxqhccqz7FmS/SM0WJ/vpLVRC9+
	 hs61JsAYphswXBXp5PQmlf6t9R84B4Qu8KB8a77vn8tuzxrEuDaaCpDX0DTmPteivaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798524755;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zo8BQ1LnXNA7gr/a8NkGQmQAhLKcnN6qtJk+HFTVf9E=;
	b=BJr+IRXkPtbjUh7BjXX1wtfS0Fl1hQ13P8rJykZp+7eUPYxTq5ZIWayj9rwWig8i5OCo
	 i+SYgGU1XaOgwFRikeOlZd1ty0W8QMHoPBlHexvmnysqDamM4hcxmsk+eFMVle3JfpLyB
	 Uq7kKO4iHapiUC6PtJvDtvgwTVG9uuEuuH7IX+YFNcgeVHmxYX8CJItWLimILEhFK7Xve
	 fiyYMDkCYwNdexrB9gb1ppkYgYIr9wa5WYTnvGYiaJbC6JpiuBn8docvxBCFepZ6r/943
	 zsqQ0whf+Nb0mvKK3PrK6wpV7PScLooEueySWTGKvtNi+69Nj+tgVkm9lydoPJiMXEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ciFZGHGv;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6CDC606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 06:12:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6CDC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ciFZGHGv
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-866154e7ca4so2229121a34.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 22:12:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798524753; x=1799129553; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zo8BQ1LnXNA7gr/a8NkGQmQAhLKcnN6qtJk+HFTVf9E=;
        b=ciFZGHGvb9NhaSfx4vpcdLSm6pv+DDSkpOav7W+ND/YKhnfJ8DxsyLsaaKS/NKR8FU
         ylycYH00GG7BuB4EcaE1AyZsIrIqbwl/at9jz9e6K5yeJQcVF0iDGkPIFfNP88F4TSPr
         yH1Y8b1HwsVK+4J+tO/dss+Nqv2FBFLRk2FMmYscmWdf1q/Vkpo6pnsH3FzDQHX+FiJ0
         1Gq35vZ3hyHxxIm7sRlEfOVzAX7oE1vPh2RYe4t7Sc1AivMXlIsVYgfiKgDzYklYiAB3
         eAjYFRZG9VgJDz/YU3Y6jGpF/Qb9zaMdYUahloYaEDtarsz0N6PHg9+LkWa3MAf4q/FM
         oHeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798524753; x=1799129553;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zo8BQ1LnXNA7gr/a8NkGQmQAhLKcnN6qtJk+HFTVf9E=;
        b=XkzmK9/W0VGmpt7jm71/7ji8W+u0XO5h2EtR/KQ+j6jDu9i7gkiTQuMe0ML4wq5Qtw
         CCZJCZOW1/7YjDeVI6KIp0C+pstDTNk/QmFLjXqOwZ5EYy8MZeb8pVcCNA4yljTiLQ2C
         Zh71GZRHMsjNkY50zvcQgYb08Pcm/V+mdubTlOrpKaFvDaOglhHBKVi3Tdt2wPbj5ryV
         2tqpnG/k/m2XHck8KOj0akqMBS6paHalMfBHwq9XTTjApl+KGvWY8b6LS/CpbcjzTraz
         /bDQjzREAGBt67HPfEgro8+ADwpy+hVOEIl9VcFjw28tslTcSrkB9/4FTJ4gt2IqVaFf
         tuDQ==
X-Forwarded-Encrypted: i=1; AL+hErHsedZ/f9Z3IfXIEw+IWIGRfUeAVOSWJX17ImiqvCxz4AUJEMGYpSADuJCun3UCd4gfVWNu7gcg6O6vItM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGR0Fx0leFb4PZzWh9AO2GGW7LwzglzHJTTtRkUMLY0w+cEfcSK
	SSZY7j4qmMMyCCSO0f+WOozo22hsfB9mIUk8L7l6jvordJFKpnI1QV9Oy2yffA==
X-Gm-Gg: AZFdTZcTNjd2ni+EY/hN9pmRxTCE8vBJAOqLcNXQLf017MPQIeTiafx4QMk4tGGsHRv
	vEFetwiB3ujBc1xYeh7ZAvTsBRs+DTEl0WoFNEoDxyTAc2yNzcIzJ8jtLHC6gWYC3Wm959Od2YY
	3Ap6SEDsbOXGckGd+MYMG1A5uCY0Ev8QxM3zC1xzrndslyLMNt2HUC3eXURJTJfkw5ppLrF7V08
	8INWSks6UFDSyDsVAUNECvcBikPRxcoTLdj1g+K7FHoyW9tFb4cv19Empp9APD9WxZoF1aMHVmn
	i9RNl7uOyONCqpQJu1XG8tCgUuhSUBkTZ5N+fO6OJfYQWrWLhNf+ejW6FOWdowxDVFjFm7KUv0E
	t2Qnwat6tAiArhChzcMJfpaGDRq58xCRSpQJ6PUdLi+FNqhiFzRawKvkQ5p0CV2WtIqLlB5GsWA
	soy8ps85JTAHsnqAHdkLQ0LI9/DpwnA14q5CF6S/RtU1t9tCk9vx3qBSp2UR/Ajz/0g54tU/3er
	h3MyzXpNuimXXJepFDChFmuC2LkSpFgTAodtpsC8lS7UPvERytGcihrtUL3itvG2ZFnx6By4PL1
	JyN/5NmA1HK4cVED4F0ZcFCS+nGZGz2CxvhW2MFSzXt+MM0rf6g2MFbgYsui3Om+h0nzFt271Ll
	3gnj6WsXnsLV1r/M8ofdJjqOHFflKqPpAwTHDIokQ3L6/xr3t3HIxn5TAvr0EGrc21pWzVHs2+N
	XkeVg76jPJyURG
X-Received: by 2002:a05:6808:4705:b0:57d:108f:2461 with SMTP id 5614622812f47-5899ddc554bmr19790744b6e.30.1798524753331;
        Mon, 28 Dec 2026 22:12:33 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58565cad355sm20861218b6e.5.2026.12.28.22.12.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 22:12:32 -0800 (PST)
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
Subject: [PATCH 2/4] drm/amdgpu: Fix the cleanup of the XGMI sysfs files on errors
Date: Tue, 29 Dec 2026 06:11:48 +0000
Message-ID: <20261229061219.3917775-8-oss.patchbox@gmail.com>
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

amdgpu_xgmi_sysfs_add_dev_info() does not remove xgmi_device_id when
creating xgmi_physical_id fails. When the last link fails, it removes a
link with the PCI name of the device instead of "xgmi_hive_info". The
probe ignores the error and nothing cleans up, so these entries stay even
after the driver is unbound.

Remove the right entries.

Fixes: b1fa8c89556e ("drm/amdgpu: Add sysfs entries  for xgmi hive v2.")
Fixes: cd956e753128 ("drm/amdgpu:Expose physical id of device in XGMI hive")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_xgmi.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_xgmi.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_xgmi.c
index 45e31b3daf06..a8cec5a22fb6 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_xgmi.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_xgmi.c
@@ -540,6 +540,7 @@ static int amdgpu_xgmi_sysfs_add_dev_info(struct amdgpu_device *adev,
 	ret = device_create_file(adev->dev, &dev_attr_xgmi_physical_id);
 	if (ret) {
 		dev_err(adev->dev, "XGMI: Failed to create device file xgmi_physical_id\n");
+		device_remove_file(adev->dev, &dev_attr_xgmi_device_id);
 		return ret;
 	}
 
@@ -587,7 +588,8 @@ static int amdgpu_xgmi_sysfs_add_dev_info(struct amdgpu_device *adev,
 
 
 remove_link:
-	sysfs_remove_link(&adev->dev->kobj, adev_to_drm(adev)->unique);
+	if (hive->kobj.parent != &adev->dev->kobj)
+		sysfs_remove_link(&adev->dev->kobj, "xgmi_hive_info");
 
 remove_file:
 	device_remove_file(adev->dev, &dev_attr_xgmi_device_id);
-- 
2.56.1

