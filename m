Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798243200;
	b=Cvt16X8G4l3tWBu7e3+ObMmnmmNa0q7rUkT8e2RR6lqQOxMbvixQrH/M4iH8ePiIsoht
	 p8XIUUM0cmjWgXJ36YJJhQbPgAuazxL6PbCOKtwlMfKWiKbLCqiSMDRTODOFiWJRSKOWq
	 beedQKP19Xw6gZHFKQDpblRedgkgoXV1OpR0vcCC9EO+c6lmMDNk5IlMFpPoIdqqZH6yP
	 renuZ3nf/+4hgALyXTCfQSJJMK3AaIayaaQje+HTFKb8szwIAFhoISrsbtYUuU6SbLX6B
	 b5+iQmFoRQDxz43+qTmGPK+xW0fHMHirI7oUj+N4vHq/OpI6RdCAuLLWFMv8g9tMGYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798243200;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1NWkBswwtCcpJvX1De3++xnr/a7RGlxVwKNFiocCTSI=;
	b=0GukJjYm7LV7JuvlZMnPkfns9hTAM1rsjbnblzO+UzE8rjDPMuC3RBmo1poGxY8zMgYF
	 4C5lHJRWOgr16MlUtrio+A4Qjwu634XJwzGC/QHQJZLn3lJqIBFuaD24QNeb6MqAP4tH0
	 WUL8y2AICbW7aUzZsyCQbZ6e+0CKA/0ORhEceAGQAXQ4C5CfhF2o7wWhR2ay0R75jtqYw
	 DWwtLbm9hoqvq56slKm8fauZeWx69nFcYPU4v6akhcoonXrngTFJW/C7ALkgaNFsPC8aG
	 EjCuw46/b09im/muRedlrvOt9Lipr2mErXjXskpsPte+GjvVUZQbloM6WdKsq09wHlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OjpVZWei;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35603606A31F
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 23:59:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35603606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OjpVZWei
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdd71a0288so20258975e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 15:59:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798243198; x=1798847998; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1NWkBswwtCcpJvX1De3++xnr/a7RGlxVwKNFiocCTSI=;
        b=OjpVZWeiCm4guMaWprd1SkfPdtIcu6aoEk+JI9ZCTq+GFSPK27N3ZTS5cBJVtDo9+V
         csdxfG6aoiae1EFogjc+jvvvB2MX4ZRTRSAgQr0BXOvun6nEXtrfNf0OSYa2Xb/TCfg+
         rORyWhnOdrA9muPIohCkU0nAvj00FX0HI1ybkIxTFmYhAexEG05xsnS0oQb8zYWwyuJj
         chu0jAhmpbGBy3KnzIgKRTMs59nf60FtOzDUrerd9lM0Et9blLGi4nKqA2NUfAeSI1Xi
         YggFkxZDIodGI3tqJp0ZTqQUI0q1rAK6U656XGd9Wu4eokWlqKie/TTdsDhRMXj2K1t5
         WySA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798243198; x=1798847998;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1NWkBswwtCcpJvX1De3++xnr/a7RGlxVwKNFiocCTSI=;
        b=m3tDujYFSbpaXSCXNayeXycUFcNQwbt+v95UbDBgKkCEgEWVfL56zaMgQ2mwuDKQrm
         TlJxLT0A+JI9L4kdPYvm/VmvDuU2/FksjjmPFzBbMS30nvI4t05f1nFyzkHvojI3bImx
         qp8TPfKHwX6PhShHdJ4Q1KSB3UVfb3dAxsTUYsNqJj9+5lLIxOG8Fm0IfcJS/mNb5OZ6
         Vw9W5t4q2iyQM+P4DYuZtEhEvivauAglNFLKj6IMGfQWkeCzuinWBU8Wta8s7GPIFdPh
         sRxU0n6PNM1EFPNXdjSpNUk8uEtARGbu42ftVIVv01Bdi+Mddv9GP+WtTE2YpNZwE9FL
         soIQ==
X-Forwarded-Encrypted: i=1; AL+hErGzTtm1WT0wpZJSwE85IskOyqu4KX7bkNnCEMXGBnCATaomDDCaZAd99O5zvhD3uyZb4y1MrjvZJRCLVXY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJzNELloxnzyt7xHCcKucXNHGsTMEATH5GQOPB8/fOvp+mKlq7
	ZICNOibgPApewQJR4ZShmac6DPA/5q4JK3D48XCI5401Etuem295/98=
X-Gm-Gg: AZFdTZdNNXUoclzetUqx6ZGgZaUd05Lpf5toGPDOAx6zsKNBi0hxL3xiABRhs7IySG7
	esUrMmwOKG9aB7lPqP6nSqsbBT7oCgkwhfAO2AzaVYu6RlzEZIqusmohG+k+2seUu3ckp9gHodr
	3jOa3NgFAo5ylyBx8bqsYN5qNgvVfbDOeos4x3WtSYJMP/zvS+2xh3RI/TWcdqPVBDyUsZlhmAC
	4Zhzxax8yvRDcdULz2M3F9Tip6nZrC1zI3tbI4YeVD+W7D90OueUkpBS/UwCmFe+Kic5cddLsNI
	gLD6e7YpabJCqtHTRqbg2sfVRFOjRrjC3qPI9OOoWPeliJHc4xtxHiIQYZnWWZaF4SAlmV9YXRX
	bRCtz4ChQ6DSHYLJdoaOj9XHQCmOQgt0S8hLqkbpTLM+wlqDPkLMSa6bkVQeoTSj9dZbGqJFGdK
	OR+LdYLoclLFTZd4XlRfYgKjZOM2sxGNa2zJ4xCwM4C6vhgXhOQqzFf2nA0t1jP81aQ0bwMa1gl
	8jS1lJ+MbHbQF4tz0Jjxi56voIIo7uw6UKleA2ojND2w4OmDocIozJDVr2DljM6vSB5CdJdpW8Z
	9edAxag5qjEygTV0Cgo2qbqZODyylNikbTd56/QClRFRnX2vAEeQFHhicxeSHnI/l49adqo64Uu
	RpwP3UqXCvt+wj/94Hw==
X-Received: by 2002:a05:6000:200c:b0:4ef:ecf4:f6d4 with SMTP id ffacd0b85a97d-4effe8b98camr26267873f8f.7.1798243198478;
        Fri, 25 Dec 2026 15:59:58 -0800 (PST)
Received: from gm-5411 ([193.207.99.255])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efd74898d5sm38203548f8f.25.2026.12.25.15.59.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 15:59:57 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: 26rote@gmail.com
Cc: Laurent.pinchart@ideasonboard.com,
	airlied@gmail.com,
	andrzej.hajda@intel.com,
	dri-devel@lists.freedesktop.org,
	jernej.skrabec@gmail.com,
	jonas@kwiboo.se,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	luca.ceresoli@bootlin.com,
	lumag@kernel.org,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	neil.armstrong@linaro.org,
	rfoss@kernel.org,
	simona@ffwll.ch,
	tzimmermann@suse.de,
	yongxing.mou@oss.qualcomm.com
Subject: Re: [PATCH] drm/bridge: aux-hpd-bridge: replay last HPD status on hpd_enable
Date: Sat, 26 Dec 2026 00:59:53 +0100
Message-ID: <20261225235953.24982-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261129232930.353-1-26rote@gmail.com>
References: <20261129232930.353-1-26rote@gmail.com>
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

Hi Yongxing, Joonhoe,

We ran into the same issue on a QCS6490 board when cold-booting with a
USB-C DisplayPort monitor already plugged in.

One thing we noticed while testing a fix locally is that caching
last_status in struct drm_aux_hpd_bridge_data still leaves a window
where the initial event can be lost. Because drm_aux_hpd_bridge_data is
only allocated in drm_aux_hpd_bridge_probe(), if pmic_glink_altmode
fires drm_aux_hpd_bridge_notify() before the aux_hpd_bridge driver
probes, auxiliary_get_drvdata(adev) is still NULL and the notification
is dropped on the early return.

Putting the cached status and lock in a small wrapper around struct
auxiliary_device (allocated in devm_drm_dp_hpd_bridge_alloc()) avoids
that and also gives a single mutex to serialize notify against the
replay work and hpd_disable.

Yongxing, are you still planning to send a v2? If you don't have time at
the moment, I'd be happy to send a v2 with your Co-developed-by.

Thanks,
Gianfranco
