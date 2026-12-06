Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796525667;
	b=QtemRWHsGwJJmp8n2g33SMulkhbJMjL6BYVxCkQxQ0f2zQjO7z6M3O/ppJSkudEZeYPQ
	 0joxQbdS2I506JU8Kzlg+KlnRrIFrVvDfIEVSVSiWWfkMUSmtj6RV3MDqLcVT6eZ+dSK+
	 aQZnqOjo9+pCNFJojUA3PMfj8LXTLxolIlqt9yXtvVOWzB5gQ7cD0evxVMPqYhfHUVsq8
	 +YQP29xC1TtJr3ft61KsmXvCEgM4qN4Q1+mdnz7sdVbcU21sbg8FNoX10IIawxb+BN+Bg
	 QaWwDx2XPjbMHnCKi8d/EINU3EtpdyOALYZUqS39oUMwE9z320rGIoMj3f1ChLRzfVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796525667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9hpd3lY8Bgm4z6+UgiBAPUW3Ywj606Z24unPU+cax98=;
	b=dPFL+4cYZWyFTOdtvF7QdZRFFy4/yfqKhcEiMIusEbXXQWM4PD96++kF0x1xJUj+Jqdk
	 QL3eLTJxG/WI/XWEKULF6BTGNDvr84AACQ0miVsuPIveMthqbPKtE1Sd2VRLIiRqaWr2Z
	 5RTARmyd2xIEfhEuw6qi81u45sIwq08sSnHNy/kISR3sX86Nb298JRFwQCTUVj98bSvbH
	 c+G+yHqxb7b8XTiYa2fHQWXhZTArKJYPY50hNLVSPl9XIk84mwEKgJl5DVTO24QfV003M
	 LvmlVKQyv65TTkBGDP/zdG2ePjQE/PQVgnMUNPhOkDrSZe4xMjLjbR/PvhjtOhyvwfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=furiosa.ai;
	spf=none smtp.mailfrom=furiosa.ai;
	dkim=pass header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=DxZFYQib;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C14EE606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 02:54:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C14EE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=furiosa.ai
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=furiosa.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=DxZFYQib
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f03f3631b2so14351475ad.2
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 18:54:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=furiosa.ai; s=google; t=1796525666; x=1797130466; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9hpd3lY8Bgm4z6+UgiBAPUW3Ywj606Z24unPU+cax98=;
        b=DxZFYQibvdkNgYsDaO1n1cNPOmLCfePVxGJzkiXtGsKbTL+LmWDInb8Zw0zry5jIjE
         SV3jlwRSqeX9P8ri+0/AjnpjIVt/7vGrD/cRN4nuT9lm3XwEoL9xNGOBCeyTJNn2xcwm
         vSXj5mzkO+1cs9ho2ZTRturS6vr9cdyeC2AKc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796525666; x=1797130466;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9hpd3lY8Bgm4z6+UgiBAPUW3Ywj606Z24unPU+cax98=;
        b=zehFFBweMGUhkM2gpovvouiRdpa7+cwSvOjwDoogYBDpD06ogUOzmGz6AWdm8fvHPm
         KAOQsZ0x8RQj82dHjM5E9XlHbwqiTJk0fIuKOw07uTTgna5Rr4qcJ8KTSksc2rJ+iR4F
         Fe1odHnN7ZJDLwCrnu/L3J3O4glluZWcQ7xfe+HvD4DAaefD2H66GUjPktRoovfW9cFw
         MwKmJaiX1Gf8Q0lBA4a22GBOQd6jLA1Grim/QYO6ioPpb5s9VbAuqo4NWglDG1hJO9UE
         nt2jcbLUeaiVISf/H/vivHJ8lGlnYTOnUoH5zly5UZOQ8aDwiBNhC6YErLmMEMZqaXbX
         ok3w==
X-Forwarded-Encrypted: i=1; AL+hErGwMDfIbD6FJ2rhwtJe4lE9Spdi1qndXni/RiQLAiYF10M9vIC/URCiLQPqkVHR0wzp6+5xyKsya+mdZ0I=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFsJI8arbNol45Aa+bhjGPcWXRDXmjmu4Imc0UlBJpfeirc3Ic
	cRZDkIIDmxsrVCSYPKqiREzW0jpkcFgrM/dvZfwQeM9+seEF0xWpVMQUx9HD0a9G/HY=
X-Gm-Gg: AZFdTZcUiQMKevHGg7Xcs9Ql5gZJFkAJXHqGN82XVHBIW2OSRprI7OTGc95WheHqMWC
	3G4OL9qP4EWnQY1Y5k20K18jlEUsU2IWJ991w1qwfTv8bm/DHekzj4ug1xYnjOskJ2rCgQ3dL/2
	9h4KtA1yZys7MwxkuM7WCd8jlaf4u+Opp/i5u6ojOqmlyDld93a1DKqA3fya1oMr3ua1je5jxZX
	SG5KTxluAWnBMwITXl4URYOr+Qx11mSiwPZYmrD1lYIKIibay9inuwvUsePTuCpXcjyp6OghAGw
	FkFW5+ZHrisFQRO79h/GvNx8Qvr+9v1seS9DiY8LokHhE+FlsKZdi8fa/orpX1qooq0Td0at8iR
	s5vmQ3yn7OmfFZGjF7IRHRERg0BQuxbJDris1luUVwK5F99slZ3onTPrmuX9VxoW3PXydHMUx+P
	AWasdZFHS86rFEvLLkUnzTfnKTjVVLMiC91kB+xd1c0yOuH4WyulELRP90cOuwhWVTASsE9zO51
	WpcJ2OJoGpcIpZAvxiLtH/JJTGUiIXk4OBLUPmW/VWlItezj8qg3VAqr4nNMno3cQ5qz4lDUiMJ
	xtCRI6O5AxarCwA6wu+iR9HzWbl87xQJG/DZ+xot3s3BNT/Ue+hAoQsuccJiVEuXimwyYxGpAvC
	QJMdOQeoeNkfrlQ==
X-Received: by 2002:a17:903:2284:b0:2dd:c053:82f1 with SMTP id d9443c01a7336-2f1ba13415dmr62046635ad.40.1796525666083;
        Sat, 05 Dec 2026 18:54:26 -0800 (PST)
Received: from rock-5b-plus ([61.83.209.48])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b79405d5sm31832785ad.47.2026.12.05.18.54.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 18:54:25 -0800 (PST)
From: Sidong Yang <sidong.yang@furiosa.ai>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] accel/rocket: Count a core only after it is initialized
Date: Sun,  6 Dec 2026 11:54:07 +0900
Message-ID: <20261206025407.560876-1-sidong.yang@furiosa.ai>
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

rocket_probe() increments rdev->num_cores before rocket_core_init() has
called drm_sched_init() for that core, and the DRM device is registered
when the first core probes. An open() during the probe of a later core
therefore passes an uninitialized scheduler to drm_sched_entity_init().
That is accepted today, but [1] is going to reject it with -EINVAL.

rocket_job_open() also reads num_cores separately for allocating the
scheduler list, for filling it and for passing it on, while a probe can
change it in between.

Count the core once rocket_core_init() has succeeded and read num_cores
once in rocket_job_open(). A file that is opened while cores are still
probing only gets the cores that are ready at that time.

Link: https://lore.kernel.org/r/20261203140128.6813-7-tvrtko.ursulin@igalia.com [1]
Signed-off-by: Sidong Yang <sidong.yang@furiosa.ai>
---
 drivers/accel/rocket/rocket_drv.c | 14 +++++++++-----
 drivers/accel/rocket/rocket_job.c | 10 ++++++----
 2 files changed, 15 insertions(+), 9 deletions(-)

diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index 5d7805c41dc3..9252bf51ba34 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -181,19 +181,23 @@ static int rocket_probe(struct platform_device *pdev)
 	rdev->cores[core].dev = &pdev->dev;
 	rdev->cores[core].index = core;
 
-	rdev->num_cores++;
-
 	ret = rocket_core_init(&rdev->cores[core]);
 	if (ret) {
-		rdev->num_cores--;
-
 		if (rdev->num_cores == 0) {
 			rocket_device_fini(rdev);
 			rdev = NULL;
 		}
+
+		return ret;
 	}
 
-	return ret;
+	/*
+	 * The DRM device is already registered: count the core only now that
+	 * it can run jobs.
+	 */
+	smp_store_release(&rdev->num_cores, core + 1);
+
+	return 0;
 }
 
 static int find_core_for_dev(struct device *dev);
diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 9dc3c1814ceb..c9aca3fcd2f0 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -533,21 +533,23 @@ void rocket_job_fini(struct rocket_core *core)
 int rocket_job_open(struct rocket_file_priv *rocket_priv)
 {
 	struct rocket_device *rdev = rocket_priv->rdev;
-	struct drm_gpu_scheduler **scheds = kmalloc_objs(*scheds,
-							 rdev->num_cores);
+	/* Cores can still be probing, list the ones that are ready. */
+	unsigned int num_cores = smp_load_acquire(&rdev->num_cores);
+	struct drm_gpu_scheduler **scheds;
 	unsigned int core;
 	int ret;
 
+	scheds = kmalloc_objs(*scheds, num_cores);
 	if (!scheds)
 		return -ENOMEM;
 
-	for (core = 0; core < rdev->num_cores; core++)
+	for (core = 0; core < num_cores; core++)
 		scheds[core] = &rdev->cores[core].sched;
 
 	ret = drm_sched_entity_init(&rocket_priv->sched_entity,
 				    DRM_SCHED_PRIORITY_NORMAL,
 				    scheds,
-				    rdev->num_cores, NULL);
+				    num_cores, NULL);
 	if (ret)
 		kfree(scheds);
 	else
-- 
2.53.0

