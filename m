Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434295;
	b=jVlXfDIlX1gxU4s+WhHXGc8xVDKBT4ddffuPsHcEBsFYMZLTziMpFchhhP1hXD7hGnGy
	 /lRIkw9YtQbrnZRCWmX6qXTWwITn8ohtNjuKst+9TYiAhbUIg0zZmZMmsAF2+mKTEcfzV
	 PTRJ2dC/5z0XIfvgsvBEkkndi4auzRSske0gw7LnG6w3aRY7tn6Jbe2shkuoJLH1Jk9eA
	 EgQxfAHCs/+frwaJBvbHykxZeYXJX1XI+5PNYtu6Iqya+NDbUg/vH/OvQWD0jpaelPSEK
	 2XORptsiPSIjCfO8xbHxKISvd9poTaOCgi3ixmeV22vhTJ7raDjUALtuOa8xrIWE27g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434295;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Yz6RLlSFfOAUA7E+R0OrmseWh78E2kb+o9oWpkk7nso=;
	b=FV/8anLPChti/tPlkLcYNa31QSUajJNtfISFNs1unjWyHP+1/80cTq3O0ODifRwkEWrr
	 NCp24GgpBcoHlrLk07CNW8mCEGbrIfBfKMr8IhRZYRqdSu1GaR/3cSsgHmdNCZIp9Gvn/
	 DyL96V2tmKLQHluCCkFcnJMgFZrJ5nzzVU6lmtbwzglBH5lwB2oGGHg3ufJPC5dIRFm/B
	 SWltnkH+aDTARdtpb1KA/kuTHZOL5I071QDRK3qPm1v1RTjKG5AW+d7qrykO0eVRdly5g
	 WcmLPWKSKwkdKoVbIJY1h73/wj2t92uPJvYleAM4id2KEQ3wwM6wSfQKc1bMY4OoDcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z8lALF3U;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F25C4606A327
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:18:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F25C4606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z8lALF3U
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-cdac6d19ddaso1006456a12.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:18:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797434294; x=1798039094; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yz6RLlSFfOAUA7E+R0OrmseWh78E2kb+o9oWpkk7nso=;
        b=Z8lALF3UluOYdV28TgZuyzxsd04p9kcKXJBHjyaHFycG1YUSSLYEeahqqX+vEeRvmg
         1fGHwCWw8kmRx+t4Gy+OPi6vJBFWybs1nIb6glAIlkz/zhC6Bs9a9QnKlUv9PGI5KbPM
         DqWQsp4uLkJ67J2MizwumYthzoieUEAaCL2nl2UAD7azVs3cANHuMCZ6+n0C8SPt3+FY
         qzi+aUCzlPD/fGO5Ws/OJiwyM0GZqY4/KTaj5uthESWH8KaKV9oSUrkU53u8SgoUzJKh
         ZHhZ21EI0Ev7zOVGuN8HJvjv1KChxyeZ0PNrwM1Y+7rv+SaHtD57aH40l/FmmfbBhyps
         xp9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797434294; x=1798039094;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Yz6RLlSFfOAUA7E+R0OrmseWh78E2kb+o9oWpkk7nso=;
        b=eT2uGTRDaZMYh2Mo/uoe/KQf+1qPDz3H+Di0DQiXG9Bo+0GMmp+m/1auPwSw8tv9zS
         70JVBVCv5JcsIZJE0Qz7RcS1HnZjkR7gXHFLakGMyqAaLTH09ZOycS169c0Y2vAyLvaj
         4oj41b8c6Rtc4f55GlSjiFsPcSXmchWgugbfVYZ0wrzfB22qEwkDwl3ciRnhJpZY90JB
         Tf55nFuC6plpsNLDOO7EgfKoGTA/B12SNaMX4wM72exFbrTBiTs10XEMjs9NPyHHxVym
         GxC4+ge23tkY4aC4YHF/eQTjVm7NshlB2X7ueWeJEZV7BqDWRxLdji9ipjmnfFYrsM78
         4B9w==
X-Forwarded-Encrypted: i=1; AL+hErFdzNroRKz04oUEmk4JJoiPmcV6R1EsXJhINg+psE5p6MhfygN/FLL3lOwt9Z/XzkbAATDjYyUhmLuNJGo=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4DMgs0QiIX4pMNRpx44O5OVBC8HIjbX30mZ0W97y62FrtsAg3
	2s2b3xfEQiCM+2vL19R0cO9Dld1YVQDdT5UcaCxLETIcELlyz+ykSNb+
X-Gm-Gg: AZFdTZeBs6MmtOkOZXxIVhimyuCAwTHeO+rvPKsc5sJWtfQ/KqnSXU6/WSaOk076wRt
	gQjN4Nt01RcHXeExuHHeebFxvUjpAXVpoAyP6fjg2xNSm1ciSJRc93wDKCtv3plFrR69JD/4oyq
	ou6gBok+akH73Af0M5vEyVku+CMvt5NRbR0JeTebE6dsP8FI+ArYevgPffiIIDUOxIkC16v77rP
	Q4B5+iQVIdKfog7BxXIBSpVHYGj4R3mTXBrWlE4hem0KIfV7bfYMRkaDzmXg/SIxOINW4ZsXpin
	QkAadx/g6XgTF+ZXimZojcZNLPBSmcjDNzC986LuRiwB8pIAGPdjGi8oB1LBT2yeFxnqgrr56Uz
	Y7OMSHgmHEr8VQIt0ivy3smawvKwPdCWKVSt2Gixr9q2szQPLQ7l1ToVb3fTtfM/synLosq7Afc
	r/AmT9Ey0LGbPCE5C3u8U1tKP3tij5mBRi4D8wJlbshd8Tqc3Gb2lnF05LKsKOelWYts0GeIqY+
	gFN8UgXzDLX4LEqFHpeKkSsZ/XXYLRPqmdcpni2V4c/vIrBjmYmZmxcDYmx2k6p9lI9BUdpcgz8
	5kFl1YD8jfslb5jrWx/NYml0JDzwbtwvPlTgdoHlyhnt3wxRv/hyrn1W6GTablEs3D9f2YGAi54
	U5gjX3/INuiak22okSknS6R/EzkY4GjtD9YetR4VYsNvk6bTcT8qEHdM=
X-Received: by 2002:a05:6a21:6116:b0:424:2b5a:92ba with SMTP id adf61e73a8af0-4285b5f4685mr2952690637.8.1797434294087;
        Wed, 16 Dec 2026 07:18:14 -0800 (PST)
Received: from ubuntu ([110.9.142.4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3e6d66eabsm1609663a12.15.2026.12.16.07.18.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:18:13 -0800 (PST)
From: Sang-Heon Jeon <ekffu200098@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	David Airlie <airlied@gmail.com>,
	Felix Kuehling <Felix.Kuehling@amd.com>,
	Simona Vetter <simona@ffwll.ch>
Cc: amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] drm/amdgpu/mes: remove unused queue_id_lock
Date: Thu, 17 Dec 2026 00:17:58 +0900
Message-ID: <20261216151801.418652-3-ekffu200098@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216151801.418652-1-ekffu200098@gmail.com>
References: <20261216151801.418652-1-ekffu200098@gmail.com>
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

Since commit f7e06786512e ("drm/amdgpu/mes: Remove idr leftovers v2"),
queue_id_lock is initialized but never used.

So remove it.

No functional change.

Signed-off-by: Sang-Heon Jeon <ekffu200098@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c | 1 -
 drivers/gpu/drm/amd/amdgpu/amdgpu_mes.h | 2 --
 2 files changed, 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c
index f9379029d9a1..6b84c1f70d31 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c
@@ -144,7 +144,6 @@ int amdgpu_mes_init(struct amdgpu_device *adev)
 
 	adev->mes.adev = adev;
 
-	spin_lock_init(&adev->mes.queue_id_lock);
 	mutex_init(&adev->mes.mutex_hidden);
 	mutex_init(&adev->mes.dbgext_lock);
 	mutex_init(&adev->mes.dbgext_drain_lock);
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.h
index d87315f6a153..328c979513c4 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.h
@@ -79,8 +79,6 @@ struct amdgpu_mes {
 
 	struct mutex                    mutex_hidden;
 
-	spinlock_t                      queue_id_lock;
-
 	uint32_t			sched_version;
 	uint32_t			kiq_version;
 	uint32_t			fw_version[AMDGPU_MAX_MES_PIPES];
-- 
2.53.0

