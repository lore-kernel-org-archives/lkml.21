Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797958325;
	b=rzHgZ5r5MqnZ+/pgCJitTw27AN0O7+KDBBP0Ldh6tMM7pgbSJ0tECK3VHQuljWO9OuEG
	 KtmSGpgyoIqxNZr61Dr8BN2CjEvQsx3vfcweDlNg2kVuOFZ/eN1Ucs8TOIIgfvYhF+rwY
	 JwdhRIfOvB1+3MTJ0yUxwqvfsU/vOsLsiTh9pYLHJXzPlp7ihvrv/1TXvuGj/aHJiNE0l
	 eViVVrNxJheKdw0gRDDhCfG2tswyNW+w0GkMaV/AvY2PVg8QYr97YuY/mv+onqiBFUxoa
	 msA6EOpS/J7oO1v33WoNa3/ko/DDREw/+gDYwV4zaCW0xuq1CVXxFT0hEYJN3tmKBPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797958325;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bLAve0XMOS7EkbpiZ5AoM2J52G5tQyFo44rZ0zrKeic=;
	b=Ogy6FnxCEjp+P1UImGtY9265692bElq1vuPIpGaVitOfhutjK2aBGdKw5StZ9R1aCYbb
	 PS6/bzwr+GhVPXGAS/a5CTZ4AA7Z8UzAffOtbGFS73glZGDlMgcNHISbdYNx7HsRBF/Tn
	 uyXmPA3QxAFeIVB5W/dho3UyiL+9LGt0TuPlA8dIYm1hNDk8DIceiAtRHvi2AtXiD+ATL
	 qGfSibFA3WeL5zy2FPiCXU15v9bo5OewQZv2x4QRWk+ewYs9WYdQZLzPYoyz8gWo84SGN
	 ZBCeVQI8WWSSra6stjXwYBbKMLkwzfmxNptCPxjUcw/LdLjOaX7ZVWAns6tVzDtMSVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YsksP7NP;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7987B606A334
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:52:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7987B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YsksP7NP
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cc4aa18f9afso442427a12.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:52:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797958324; x=1798563124; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bLAve0XMOS7EkbpiZ5AoM2J52G5tQyFo44rZ0zrKeic=;
        b=YsksP7NPN4Un5wuui7fPLgahRhZm2z/xmSwNumpkppqzzq+2S/Ubt/PgVf7b2m192k
         oqwP7cacyVgAVg6osYIE+sEc3hWpto93UtKpJdxcFwTOWthEvHq40LddkKR+0kwbtBsz
         7kpNpX4wk4P+lwhLyfItjIw7CdPSap4LdrzFT+VuexCIJMCfU7cRkB7+/bx+9isjzscZ
         XTtCvtvgyVF9O1kaDaz5lCc8meWFcFaiEHA0DNlTeBF8vSRd6C95gySnkaigptThurZH
         6sAcG/jC2sJxeVNaclF4Kg9u42PzDZTawAYq+qBTO6w+4yHfMvZdC9jOw/i4C01G4Eo1
         EmLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797958324; x=1798563124;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bLAve0XMOS7EkbpiZ5AoM2J52G5tQyFo44rZ0zrKeic=;
        b=h89o2VxwUtQB2ON2WiEiifYOcDn/qOtifItWY1Hg+eCPqzKNeGzJFkogX7cT6zf2iq
         CUUUeKu+kF0vBvb71RxDl59c7L0w2lV7gwroX9knkEvOnAFsoRz6MuAwB0u7QwrFeqT0
         w0jcA5iWcIZf+NvQVadRHNmPp2FhFVB/UirL9efTbP3O8sEAjEMPYDwDE1uphCZiu6JY
         IVKFDwd4xXSvN9VaJPQBgygMWzNNMqiXKjtAwxv63FjcHOli3OZZVTLbnEqZnvVhjrof
         RUC/ApNRVYSSW8oiXrWcOOCCoOPbiJhTILe68xt50vGqp9rZQ+nw5gOy5RyVp4NYIxzl
         dCXA==
X-Forwarded-Encrypted: i=1; AL+hErHyZh/C6vsATJCtQjisZPNyrFl2B6yJIAxo7E1Z13X9G6boXVQctXwwqAh1ons2a/z/kquL9D4n6pZV/9o=@vger.kernel.org
X-Gm-Message-State: AB4q+uFsOklivMTBGMRF2YH5mu9U/NUGgvN67f8pbPue3e+cq9jeT7Bu
	U1Mw6M4238i/KrscRKNNnN/06OOC8w1i7gm0aykCEazfdIOYOHevVIst
X-Gm-Gg: AZFdTZeuz2vghUVecBZF6caxKUsaOuMEH2ZypzRCiVdD53mOYiaiPiA7zefVotHAah+
	5RjFitNA9pDyGnNXiId9gpGXeBIfW2SRXOGLerhF9ZHntdKJzK5wCaYNV65I26yewtipQl7w3p8
	wVoWLswTL44tlo6HjhqacYaQ7jDfvG0TXQ0Kq/rCLbrvqSOu6930MGTwDx4ZrFieyZLhOv/O0LE
	/jR6/F3XH9CeVHRXBxTAVaY8cSTD5Lcwu1sNrl73nisS8YUd4RfjUcjMSUWk7WdVeOdPoqWJB8O
	+bLoSJDjnXscikXIB3fkJtwMgfvwaO9NN3fYap79bDWVxbJbVefayfJIbXE2tFDN2qznF/6bLn+
	hQ3o24byK6zr/MtEuTYl20jZ7GmkV7WDmRVsAskDNa2oBmlUwCdwwerB5zFynALeF9EN68OlVeN
	T/8WH30c2kXqJVe7Wu45pDKhdkEe0nOOShMgKMJT6Loqd+9AGZat5enF261g1kt0RAp+2Js7yaj
	/Uue/OSxh9Zu/q0GlBTorXqNifxjoGJmrIFK8YJ3yU9Cz2e0amfhYSh5CiEFC53RXDMmHIfiHmw
	IwMCN37d0T6kteAD6/o6+lSPEl8NdyI4p+ZpvwQ0RliYvCbUjhZGR9RHhIOq+BvRN5uGFgDXs8X
	wXGyVkxGLRTp5u9/v
X-Received: by 2002:a05:6a20:2588:b0:41d:4e19:4575 with SMTP id adf61e73a8af0-430ddc0c863mr2660174637.38.1797958323655;
        Tue, 22 Dec 2026 08:52:03 -0800 (PST)
Received: from localhost ([2401:4900:1c2a:7122:b8eb:5770:4481:42a7])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce43c716caasm3720861a12.16.2026.12.22.08.51.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:52:03 -0800 (PST)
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
Subject: [PATCH 1/4] platform/x86: hp-bioscfg: Fix deadlock on module unload
Date: Tue, 22 Dec 2026 22:20:37 +0530
Message-ID: <20261222165040.276740-2-punnaysharma805@gmail.com>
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

release_attributes_data() holds bioscfg_drv.mutex while it removes the
sysfs files. The removal waits for running writes to finish, but a write
to current_value needs the same mutex. So both wait for each other and
rmmod hangs.

Do not take the mutex there. The files are removed before the data that
current_value uses is freed, so the mutex is not needed.

Fixes: a34fc329b189 ("platform/x86: hp-bioscfg: bioscfg")
Cc: stable@vger.kernel.org
Signed-off-by: Punnay Sharma <punnaysharma805@gmail.com>
---
 drivers/platform/x86/hp/hp-bioscfg/bioscfg.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c b/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c
index b945e14683b0..2e0d8f180903 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c
+++ b/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c
@@ -614,8 +614,6 @@ static void destroy_attribute_objs(struct kset *kset)
  */
 static void release_attributes_data(void)
 {
-	mutex_lock(&bioscfg_drv.mutex);
-
 	hp_exit_string_attributes();
 	hp_exit_integer_attributes();
 	hp_exit_enumeration_attributes();
@@ -635,7 +633,6 @@ static void release_attributes_data(void)
 		kset_unregister(bioscfg_drv.main_dir_kset);
 		bioscfg_drv.main_dir_kset = NULL;
 	}
-	mutex_unlock(&bioscfg_drv.mutex);
 }
 
 /**
-- 
2.56.1

