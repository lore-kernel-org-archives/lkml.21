Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797992969;
	b=Oe4NuJE6yVqY29/AyJca3undo4pMzoUoKIEYyiLanTUlHYQ/wXUN2RZB56XeXFRuqlCB
	 5TNF5b1yhjJlz9Lwjhqu+K2yE62kew1OZg4YuYIsy0E1TKZ0JatslRTWvtHwGe6T03+hf
	 1/URbYxmSVE3BG7ar/sr9G3n/qcJV5XGToYrt69LC5ylnOd5HjvibOAVUM2JJSyG6uhsY
	 MiU8pUh71ZCh3nwMaZNh/Y5lnfLzh/xs4dQYYSWhBf9TrPt3UtY06tpnkyOUIwc14FdFw
	 62s4lcHtPmvtR1g2ba4rz4AHPvXpEFKiF/RNezL+DSECLHkb5Rhy2HDWplfHkbAv27A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797992969;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=AZL+Mlod/M3LCyVrLlkCFKP3IRdhS+RCLuzibCM8leY=;
	b=cJ3wRR0LptCWR6C4cyU1xYRacAXOC7QK090Y1/2A8WbyBBIHkpa4fG0CYEmgpO5O9/7T
	 B13EXaAS7bdGDbPF5TnVVghkuPyNZE8NL3jJcnRaTUDtL+rUkWc6kFn6gwJ1vRn7ly0Ku
	 88/CQ5Q5XVZpeSMFhC2pl8tRkU3+Ws8s8jz+HfrJN3fZ+fXYozjDFjmIF3yHLt2Z1Eh1b
	 Jk0u6yFYUw4LCaHB4jmNK4czuEc7m+t3o7+gJeqJZjtyYzDNPGQ1ORK3JB51OlPqunxG5
	 KDArUmodjFJchMy/sWnI5mHzeg2/z9ky/1P7E2zvgqmBmu4S5ElouNhBKyPOH2wzIng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LDk6nTuT;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5022E606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 02:29:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5022E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LDk6nTuT
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b775568b02so26079c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 18:29:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797992968; x=1798597768; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AZL+Mlod/M3LCyVrLlkCFKP3IRdhS+RCLuzibCM8leY=;
        b=LDk6nTuThXg0ZUiyf/q76cCbzTgK43s4bq7zhFRIQyLQOYw9mVV+hLjW26rCo2SsD9
         n/lUk6XonqH5n0M9twN35NdMgmS8HRyhHhQ8REaXgH76ngXGkh8jneQlgPeln7ClF4Ds
         KXchdyqLVWEmM/d1t0J7lLRB7vhNudn7YK9t5V7cVZ0Mu0GYCNYfAL3PNX6FIAfdYxUm
         GZLSn4VU3j2ucNeHIH4PXXsZquc42QfUfW/f6jlnvnVqqBwNsE6xrQudlnvrTaPfJnjA
         D8Yg6nnJW1OCql2MO4DAA0q0onqPsoAAM5zsPyjN5sePHyodhAuilcDs2nc+mAWG8Scp
         mpJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797992968; x=1798597768;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AZL+Mlod/M3LCyVrLlkCFKP3IRdhS+RCLuzibCM8leY=;
        b=lglzA3l0ubpKRdgVT04mAoufEXZmF0xHyPUcwikp6mLHEuypTAxtdMcVQGowA1efb7
         yMgmndNRsg+KedDUyHDX4buddkpf2KXexv3VZcbGYIuDD3G6A571CNWWn01x8MdOqQyQ
         g4KAyu0nmJQJXXhzWtT9SnwwX8sxfPI71h5veahMpGzvUn2ZbQ4/iF1ydFA1DkzfAmBS
         QBUqnKE1AwGaqZq2sio9LNN4/rlydW9L6yMG2bxtgAZB8s5mgY2RBZXMduFQS4/QRqo6
         46Zw8vab2Hk2fgnE4wopL1cn1nAYbiFuJv7gQyAkeASR0u2KD/OU8yAtXAbbxlizDSeG
         rIaQ==
X-Forwarded-Encrypted: i=1; AL+hErF2uZmvRrCFXWcv4gz6LFbjX11AgDe5v3PzR4uMQUd0LekAGzsNzO8Svdrlux5TCJFUVK8AlfZtFtElikw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEeMUDEWg6lAjc3984K1nOwHCVGZMCmT0L8mwm21XJ2k6siqkZ7
	Al3jLPTuTq+1WSUeYINSsIYiDFsUhvRrYr2skMJwh7hHe7IGh94yiqx4
X-Gm-Gg: AZFdTZdSmwmMvqMEP6R4Ihnx3NTBJxQJ7T9/NmOB2Q7x4oly5p7O6Up3hKPthnRARZh
	BwzG8NvLr29/OxuKjtaEBBpqb5JVI/7NKVqf5AcUXS4H8Tzo3StwTXPl0tc5G/6vgktk8f21G2w
	/rGarmCGrDiQce1rAV+pXqmdilpYs2fEwjsKvW8adhmYsnLIT8HhqJqGZbjDAoJfqr1M/R5Hhd+
	dB+0l8HUaCWmQ/5CxeGweJbmOpnxK4W16ZOQ2qCcGoz+obU/jPJgGJpmcRRK5BD4b1SMAHlXyrz
	TKpErWYuve3F4czkA6YeIQ7L7bwgiWOowYyder0hWhUeX5M+WpZTDQurPtDjC1cB52gtSogpp5L
	njZBtxoUolJDW2aId+w5iplXkfI4ie57fVA+VnoFG9d/xUzm31r8L+VuU+44q41gl2H4H2TIF7A
	T+b7XANZ/eXROYu7qsWTLcGGURegg9MkNxgXJfYzxjWJ0fQoMrAAJv9rl9Ad3+/cQpUJXuGZYmX
	FWA4YCKlBBMdA+LebkV0utdUkIdkrBxftNdJtVoZfuc7ny0kjsckaPWzHn9uXOHtc/SZhbH9hYR
	bRRCU/uo/csclisHVJsOEf58CWkuayOIizs7immgYgyvkQ==
X-Received: by 2002:a05:701a:6991:10b0:1c4:52cd:f659 with SMTP id a92af1059eb24-1c9b8c27386mr4910427c88.1.1797992968221;
        Tue, 22 Dec 2026 18:29:28 -0800 (PST)
Received: from [127.0.0.1] ([204.152.208.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm41259513c88.8.2026.12.22.18.29.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 18:29:27 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Lizhi Hou <lizhi.hou@amd.com>, Min Ma <mamin506@gmail.com>
Cc: Oded Gabbay <ogabbay@kernel.org>, dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2] accel/amdxdna: Validate element_size in amdxdna_drm_get_bo_usage()
Date: Wed, 23 Dec 2026 10:29:19 +0800
Message-ID: <20261223022919.2928943-1-wirsbf@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

amdxdna_drm_get_bo_usage() copies min(args->element_size, sizeof(tmp))
bytes from userspace into an uninitialized stack variable tmp and then
reads tmp.pid. Because amdxdna_drm_get_array_ioctl() only rejects
args->element_size == 0, passing an element_size smaller than
sizeof(tmp.pid) leaves the remaining bytes of tmp.pid uninitialized.

Zero-initialize tmp and reject args->element_size < sizeof(tmp.pid)
with -EINVAL.

Signed-off-by: Li Sheng <wirsbf@gmail.com>
---
v1 -> v2:
- Drop Fixes and Cc: stable tags and drop the leak claim per Lizhi Hou's
  review.

v1: https://lore.kernel.org/dri-devel/20261212065048.366739-1-wirsbf@gmail.com/

Compile-tested drivers/accel/amdxdna/amdxdna_gem.o (x86_64 gcc, W=1);
not tested on AMD XDNA hardware.

 drivers/accel/amdxdna/amdxdna_gem.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/accel/amdxdna/amdxdna_gem.c b/drivers/accel/amdxdna/amdxdna_gem.c
index 3de8e1b55..112aabfe6 100644
--- a/drivers/accel/amdxdna/amdxdna_gem.c
+++ b/drivers/accel/amdxdna/amdxdna_gem.c
@@ -1603,11 +1603,11 @@ int amdxdna_drm_get_bo_usage(struct drm_device *dev, struct amdxdna_drm_get_arra
 	char __user *buf = u64_to_user_ptr(args->buffer);
 	struct amdxdna_dev *xdna = to_xdna_dev(dev);
 	struct amdxdna_client *tmp_client;
-	struct amdxdna_drm_bo_usage tmp;
+	struct amdxdna_drm_bo_usage tmp = {};
 
 	drm_WARN_ON(dev, !mutex_is_locked(&xdna->dev_lock));
 
-	if (args->num_element != 1)
+	if (args->num_element != 1 || args->element_size < sizeof(tmp.pid))
 		return -EINVAL;
 
 	if (copy_from_user(&tmp, buf, min_sz))

base-commit: a1759ac578acbc52d6ad1513bb5caee47387b114
-- 
2.56.1
