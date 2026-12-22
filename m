Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797958329;
	b=RMEmPy33NeWJ3wQU1k+FnS7Mm4Rq9XMkhKHdx5U62/LJzPkCLS8fZqzd1EfDwJ3gm9np
	 /zKCiYTQzdErNEaniGfqvy6V0kT8UxukFbkU7MUcOKA9/TVh/XSIvZFCFUgGBN0F3UDX+
	 tNrCkl2qjbcVRbRpNX0kYfDBO3ONLyke48UC3mIyPSWnJDCFr/rUq+uV/Is1ioa8GHjPI
	 QUe8Q+pU83ydpTyBz+VtKkOESjcBcXbiU1qNRnHjBkIbymHB7gItwSBlJa+vt3cmlHqa2
	 lNR7OlQN7n0AkOC3bPt/DZbe9W2fLMaOlY/K8qnS6uLaKezyK/h17Q+30gbHtJ6C4HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797958329;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UpiYj2d9kj6HoyRq0ppOTgRW5YC5FQmzxDrYJ9WDcO0=;
	b=0Kiaur9GjTnp4NJaKDUbBURqXbI0X+NojEsknWQbUBfhmGD2SP6b8s/7z6YRVRD27+nf
	 Q+0DBxqJ/I8fLPzIfCTRao6FBPso1v4FBuwK+nBuNGfV4nJ7Dyai6b+g1RDZL8gWjlZnr
	 uy111JB1amc63SRZd9T/DV06zm/6NuXo/JFuHS+B9Ozv26KO1M2g2R8tMtqJhdrLZGt8y
	 hz+cq2N6AHX5NSkvsozyO3dCUpF+nchBm0Ht5CyTfocLBqTi61gaCVlIzagrMeYcN6uR+
	 yE9Wvrk6RxIGd3K2kBs1cCE8md1g8fW2QhzZU45iP6RIVWtS0DTn9iMeneoJhOnT2UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yo5tVmAN;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF6F0606A338
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:52:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF6F0606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yo5tVmAN
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce1d97764b4so726280a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:52:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797958328; x=1798563128; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UpiYj2d9kj6HoyRq0ppOTgRW5YC5FQmzxDrYJ9WDcO0=;
        b=Yo5tVmANn/R4rjAgU++ZWfni2T8Y6o3e5l8ujEEUUSOvhkksfNDrSWf8rEVb/rXAVV
         PIw7Om6kS3THBBmk1It/cwUZG9PwD8lDSJ/+IL3mFjtrjEsV+4+bw2GIB8V+kIuRTWf6
         qdsFeqN7oTTzT3i3Ds3SwDDRiMpY8cu6bJtVbAUI1DyuScSg5tNNiQlo6wpQv7cFNGJS
         l/VOneGUhcY2Rox3LcVzkhS/NWQ8p33uh1iFUrKG5EPLkfM3RYBtP/GH2c8URZEBgOUp
         UHElNJ/eFOsYsgSsiDrffTDKFMtc1VHF3XiQO5+ldRYj1C8I4CBDcjuJEA3PQian2ksS
         KBSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797958328; x=1798563128;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UpiYj2d9kj6HoyRq0ppOTgRW5YC5FQmzxDrYJ9WDcO0=;
        b=GVtAD9+asGqGf+mz8vEpVI9Mrm6Ww31VGWuZMy47O0xhitGc/gM29oMJH5D1+USv63
         W2IKhhfeZNQStF77crJmlTirWC4k5ZAGJQ/CBZUzHHwRu4LmZwPlJcRkfWyCh6Uq7mj+
         8XCalKs6UwzwhbCbXc/Sm18EUv/hKp17jdW8Uy0ec9tTfCJ29byAnnsZ7pef9ma1GKhy
         0vFFovhTRms3faJBfK0Tr2zZt+AjyVeovzP+xyIbpmvPVZdoSJmGmPZd8sGKZxzbd4+i
         lGG18VcxPzn4BW+lRQ/PidyV7oD39MavYUtW5wPzzf82EF6e8+rU4kXh2FH9NOlym4g4
         C1zQ==
X-Forwarded-Encrypted: i=1; AL+hErFiOQVPySOMIXnUuiAoFOozr7cm1VHRBUjVE3NUb9EqGOKaRbh72aJEvDNAK0l1AsfZsvm7r6ishRgMofE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQp263pgA5kUMnqfP8nsqOEtKmuQ9HzJafjjtzzONm1+SI9VL5
	1fcGjjz0c7uN1aATJUliF/kaYmjrF/Z3ovi3rEqPidwgU6otiNi1BelX
X-Gm-Gg: AZFdTZfvfaDKyEb8QF5cOa0fPHTzp4vvUupNAkU49FAYyyHnudambaJj+o3+4JMnJjI
	8h51+5/EI1mZWEPd2feWiPM7qJrUtt7FUyzVYQh8qGRsAS1foQm7cqZnemPYXBkfExPWava9mVe
	MiYEhSEuo56LhnLKkUTXIYf9NylSy+QFHPQgpyJaYKv+wCZsRuEtEIN6i7kK+XtDKZRIfv839hf
	pKc5FAKGKe/No/yezujKWQfMUG6OgSLkH7rbalz0PHBbnks77Hx40UmKdqCSqJLhjy+jVob8Wno
	5OJQSy2PoWXc8cao5Hh0wCCGkA637iDxl2ihsc3nEpfp+KzRAzQvEAMCXs4xKFLjkXZptys/Osg
	dFGs/HwAusxNlgIj3tBXHJJkuoPRfD1AEy7CT8U02Skq4ulx04sz6gGPSFHcNnbe7YWqWUFuIJt
	v69HI1ohAG+wA2Llcfibjr2Jdi5FC57JnXBAYOqVx38JSX0otDPTt9vTTyVnMyXAlPXyEHSnLiY
	lPedKdPua81IMpCl599CwXasg5zOeYxgFMiaBL6YAGTkUu37AMq8kAKF1bYB6d20PesNsPzBtXE
	WiyILcOwK7UR+mh+fDbFM4EgbHZhcs36rQneo6Wz4mfmv/6frSfqZ+sXdRj3Y+xfVmh5BGnMjOr
	JAYgkJ018o2CellOT
X-Received: by 2002:a05:6372:45b0:b0:400:d0ef:1d3a with SMTP id adf61e73a8af0-430dd41b7a7mr2916386637.32.1797958328049;
        Tue, 22 Dec 2026 08:52:08 -0800 (PST)
Received: from localhost ([2401:4900:1c2a:7122:b8eb:5770:4481:42a7])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce43c716caasm3720861a12.16.2026.12.22.08.52.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:52:07 -0800 (PST)
From: Punnay Sharma <punnaysharma805@gmail.com>
To: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com,
	endrigo.pinheiro@hp.com,
	filipe.rodrigues@hp.com
Cc: zhenwenliang@google.com,
	meatuni001@gmail.com,
	linux@weissschuh.net,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/4] platform/x86: hp-bioscfg: Fix races on auth token and password
Date: Tue, 22 Dec 2026 22:20:38 +0530
Message-ID: <20261222165040.276740-3-punnaysharma805@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222165040.276740-1-punnaysharma805@gmail.com>
References: <20261222165040.276740-1-punnaysharma805@gmail.com>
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

hp_set_attribute() uses the token or the password under bioscfg_drv.mutex,
but the code that changes them does not take it. So one write can free the
token while another one is still using it. The password can also get
longer after its length was read, and then it overflows the buffer.

Take the mutex there too. Module unload no longer holds it while it waits
for writes, so rmmod does not hang.

One rare hang is left. If creating a sysfs file fails during module load,
the driver waits for running writes with the mutex held. Writes to
current_value can already hang this way, and now password writes can too.

Fixes: 8646a3b5ee3a ("platform/x86: hp-bioscfg: passwdobj-attributes")
Fixes: b2715aa2e135 ("platform/x86: hp-bioscfg: spmobj-attributes")
Cc: stable@vger.kernel.org
Signed-off-by: Punnay Sharma <punnaysharma805@gmail.com>
---
 .../x86/hp/hp-bioscfg/passwdobj-attributes.c    |  6 ++++++
 .../x86/hp/hp-bioscfg/spmobj-attributes.c       | 17 ++++++-----------
 2 files changed, 12 insertions(+), 11 deletions(-)

diff --git a/drivers/platform/x86/hp/hp-bioscfg/passwdobj-attributes.c b/drivers/platform/x86/hp/hp-bioscfg/passwdobj-attributes.c
index 42fc1a8246cd..02c1f7bc9d5e 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/passwdobj-attributes.c
+++ b/drivers/platform/x86/hp/hp-bioscfg/passwdobj-attributes.c
@@ -6,6 +6,8 @@
  * Copyright (c) 2022 HP Development Company, L.P.
  */
 
+#include <linux/cleanup.h>
+#include <linux/mutex.h>
 #include "bioscfg.h"
 
 GET_INSTANCE_ID(password);
@@ -37,6 +39,8 @@ int hp_clear_all_credentials(void)
 	int count = bioscfg_drv.password_instances_count;
 	int instance;
 
+	guard(mutex)(&bioscfg_drv.mutex);
+
 	/* clear all passwords */
 	for (instance = 0; instance < count; instance++)
 		clear_passwords(instance);
@@ -108,6 +112,8 @@ static int store_password_instance(struct kobject *kobj, const char *buf,
 	if (ret)
 		return ret;
 
+	guard(mutex)(&bioscfg_drv.mutex);
+
 	if (is_current)
 		strscpy(bioscfg_drv.password_data[id].current_password, buf_cp);
 	else
diff --git a/drivers/platform/x86/hp/hp-bioscfg/spmobj-attributes.c b/drivers/platform/x86/hp/hp-bioscfg/spmobj-attributes.c
index 721185714ecb..80cca4eb3b4e 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/spmobj-attributes.c
+++ b/drivers/platform/x86/hp/hp-bioscfg/spmobj-attributes.c
@@ -7,6 +7,8 @@
  */
 
 #include <linux/array_size.h>
+#include <linux/cleanup.h>
+#include <linux/mutex.h>
 #include "bioscfg.h"
 
 static const char * const spm_state_types[] = {
@@ -306,27 +308,20 @@ static ssize_t auth_token_store(struct kobject *kobj,
 				struct kobj_attribute *attr,
 				const char *buf, size_t count)
 {
-	int ret = 0;
 	int length;
 
 	length = count;
 	if (buf[length - 1] == '\n')
 		length--;
 
+	guard(mutex)(&bioscfg_drv.mutex);
+
 	/* allocate space and copy current auth token */
 	bioscfg_drv.spm_data.auth_token = kstrndup(buf, length, GFP_KERNEL);
-	if (!bioscfg_drv.spm_data.auth_token) {
-		ret = -ENOMEM;
-		goto exit_token;
-	}
+	if (!bioscfg_drv.spm_data.auth_token)
+		return -ENOMEM;
 
 	return count;
-
-exit_token:
-	kfree(bioscfg_drv.spm_data.auth_token);
-	bioscfg_drv.spm_data.auth_token = NULL;
-
-	return ret;
 }
 
 static struct kobj_attribute password_spm_auth_token = __ATTR_WO(auth_token);
-- 
2.56.1

