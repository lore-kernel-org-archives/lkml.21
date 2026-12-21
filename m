Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797828263;
	b=SRVGxV2cgDiIUKDYWrOFVrvjoKCnaXEDkU6rkx/cKPAADUdfoCpudjWfzbkRMyYQjaEb
	 jXx34HYJT7EBLXPM5nbOky8fwc+Dgz8HlBCtQFCWMs3iq9kmAjC/+0VJzE2c5deDd0seV
	 1hz65F5rasgskOCGimaDU2Wvk6Vlvc9PmnDKXTV2rjdENIPZ/+jtRnJHK3Qxw/OGTmJCN
	 gkKAWL4qJr1dE7znMhnEdzEWADBAi3LXWUroAr9PE2F4QbCCX6uXjevN0Y8SaONDfnLQ5
	 9SQvBLNDEI0Km/6k6wGx8CiIKaGK+E7oyhYGPgeR6P3tuTQMr1ahvspBLOLUSZhSi3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797828263;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=UfruJxHWCapJXuMoak88oUDVq3Rr6/sgIFZAPKcRQ4E=;
	b=hlqJOeldgwW0xYQ+bO/pxa12G32d0o1UAEOJmh/g8s2FNUs/TCn8laBsLl6LpS+iu+Y7
	 lwEMLsg6K3qIOZYdUk3pgjC2YSSup2SWhNRWuFEOvrmXjFjSwNdFFZB4+G/3CD1/95hWC
	 Zlju0GHqSi/wR5NfCxtN715TRFwKnhSJfYQIskyrp/ur2P0v+X9ebOWbIzzbN9+pPTt/7
	 AuiU12ExoHHlZkTzQpSgAAIJ7NaTpH5W5pzIIr1yGFSpY4xkHarbbLuAT43ePXk3LVvPW
	 NiStQtp49kKaqpDu6OpalYTy3LKclXDRQiVTES34LxGxG2uhp02CimRQFxVZtCnQoEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KDsLriZ+;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9CD9606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 04:44:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9CD9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KDsLriZ+
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-33c10faf6easo374212eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 20:44:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797828262; x=1798433062; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UfruJxHWCapJXuMoak88oUDVq3Rr6/sgIFZAPKcRQ4E=;
        b=KDsLriZ+Us6YWvhrBEBih/yaTuwtfcVtYOYiV0Cc/9iA2KS4ikx4jfLcqgda//2Mh7
         bFotmAuVVINlyDghx2SGmKVZhHrmcX5Joma1cafwLAVfxbS+rqJOR1Wn5QG4TonpPhh3
         TmzObjU/2dsvYJjYgA9DJ3LDLBTtvKAVYUfIEVgthXhzc6yJcmYhCpBte8+GAcflfy1c
         HNmqRULo88TIMgKV8fGEAsluG7qPiIkk4lTK6LAWSCUe14VeWM2fZMa+yUsqHCmT1MW0
         Ixec3i+PUUxbGINBI959vWk0ujHMWCd3gJPHv8Fs1Qe4ONbQ87G8Te30vIAeZaeh3+Bd
         Lc2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797828262; x=1798433062;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UfruJxHWCapJXuMoak88oUDVq3Rr6/sgIFZAPKcRQ4E=;
        b=YPT0eiqNOOeMqEpZFqwDg0o19fRE8+AuEtXkA9P8mQ40lJ1rv9St0yIBavHfJAN4Y7
         4Yp/JGt1yX41gKL9oFYbkbGnabMSDH/iKBIf1L1u0vdSUVakh9+tLN3Q4QtnGU8PxOyf
         x2ftkr5vb1qcTNNnxMb3LLXvxLZs0RYjbx9i51Kyrt064NxhFxbP99kNYxF3fO14GKwY
         XKa2L1Z9L0wHN5QOpdgaIcko2aFmtBwCfoDEo5F1bidd0Q6lLda2Vm14rc5uSOkgBh39
         twoQj49bzSghdEDzNHpuGfcVRVD2v+S1KU6I43CWIiok/Ieh3DDx2Xa8IbYRc+aX1wuu
         GapQ==
X-Forwarded-Encrypted: i=1; AL+hErHCYQFImHTVs5Kj7Lx3ciwBpwsLh69BIoXRfi87pUj49dU9EKiV3rcD2MouT4Nx9BizLL/1gW6vQME+Y70=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2zObxqCN3k1tvuFigVuIBLkZj2bPi7eZpwemlJmMkDmKg/els
	Fxp3y4qQB6T1ygBvPHAj2C8jjyAXAzyofQcgFT5vPDyHzUvODZHeDmF+
X-Gm-Gg: AZFdTZfER2/tqTKQqK1SsebGnU7nDYLv9BMbb/EISCuPfWtgUfM0GOZJ6odHOhVvS45
	9LkxxuGLWdQPuvzj4FezhB/+wH/KQe5m1TA1J1d+NVxZpGoP0bpwH9YvgeGfv0Gtnsq9PPn4ORU
	TjfJhsDfFcDLvcgVIaV9d/hIBNJuQNxeK9kjRX9v2hbK5Qv+LKYron8qU/s/xs4OBMDNFS10ueo
	47IYcTasLrO5xEE4QTCrR5DWuIckRMFHqWzc8Oh/kmZWXz4P93hcZWF9Qb4cu+iH0jZo3u21GX5
	AOe1lG5gC3u8CeHGEztU7Hk0ti5IriSKJAkqfIW0MDZZ81TCWniL8yqsJ5ip8aYBfX6gCGhKDqX
	RPsLT6C7oZhG4vJiX3+YKcE8HfUHTNcZ2c+MQ4QV8Jt6qzf+lYXnKNz+1K15iurSGlAS3u1smfb
	AzvGfmZUxuFRUMIa19TjndJ0fHyauBushz8MfT/OIcWCNFblgcRxRcDTq8nJGfdMT39ghIIqqfY
	Vscnk2WRAii5mctglw8CqjIqQ/mvNIYNGDVFYp5fIsHl8XreNV41aIiD1/iKJQ9j7YLidOva1Q2
	xBDgVX9YhX3giuVHimW0MZTwf986Yqh8PjB1FsI3f8TQsQPu7+hgZcJpOGGBOdxCHvU=
X-Received: by 2002:a05:693c:8802:20b0:38a:b758:a26f with SMTP id 5a478bee46e88-38ab758a4cfmr3507445eec.2.1797828261591;
        Sun, 20 Dec 2026 20:44:21 -0800 (PST)
Received: from [127.0.0.1] ([204.152.208.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36687fsm20825277eec.20.2026.12.20.20.44.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 20:44:21 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Qiang Yu <yuq825@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org,
 lima@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH v4 2/2] drm/lima: fix integer overflow in error task dump
Date: Mon, 21 Dec 2026 12:44:06 +0800
Message-ID: <20261221044404.1858030-3-wirsbf@gmail.com>
In-Reply-To: <20261221044404.1858030-1-wirsbf@gmail.com>
References: <20261221044404.1858030-1-wirsbf@gmail.com>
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
Content-Transfer-Encoding: 8bit

lima_sched_build_error_task_list() sums the size of all task BOs plus
the dump chunk headers in a u32. The BOs are bounded by the 4G GPU VM,
but the chunk headers can still push the sum past U32_MAX, so
kvmalloc() returns an undersized buffer that the following memcpy()
calls overflow.

Compute the sizes in u64 and let the allocation fail for anything
above INT_MAX, the kvmalloc() limit. The bound is still needed because
kvmalloc() takes a size_t, which would silently truncate a u64 on
32-bit ARM, and on 64-bit platforms kvmalloc() warns for sizes above
INT_MAX.

Fixes: b78edd46f6a9 ("drm/lima: save task info dump when task fail")
Cc: stable@vger.kernel.org
Suggested-by: Qiang Yu <yuq825@gmail.com>
Signed-off-by: Li Sheng <wirsbf@gmail.com>
---
v3 -> v4:
- Use u64 for task_size and mem_size too and drop the dev->dump.size
  check (Qiang Yu).
- Keep a single INT_MAX bound at the kvmalloc() call: a u64 would be
  truncated to the 32-bit size_t on arm32, and on arm64 kvmalloc()
  warns for sizes above INT_MAX.

 drivers/gpu/drm/lima/lima_sched.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/lima/lima_sched.c b/drivers/gpu/drm/lima/lima_sched.c
index 2457286f1..4dac72f85 100644
--- a/drivers/gpu/drm/lima/lima_sched.c
+++ b/drivers/gpu/drm/lima/lima_sched.c
@@ -282,7 +282,7 @@ static void lima_sched_build_error_task_list(struct lima_sched_task *task)
 	struct lima_dump_chunk *chunk;
 	struct lima_dump_chunk_pid *pid_chunk;
 	struct lima_dump_chunk_buffer *buffer_chunk;
-	u32 size, task_size, mem_size;
+	u64 size, task_size, mem_size;
 	int i;
 	struct iosys_map map;
 	int ret;
@@ -311,9 +311,9 @@ static void lima_sched_build_error_task_list(struct lima_sched_task *task)
 
 	task_size = size + sizeof(struct lima_dump_task);
 	mem_size = task_size + sizeof(*et);
-	et = kvmalloc(mem_size, GFP_KERNEL);
+	et = mem_size <= INT_MAX ? kvmalloc(mem_size, GFP_KERNEL) : NULL;
 	if (!et) {
-		dev_err(dev->dev, "fail to alloc task dump buffer of size %x\n",
+		dev_err(dev->dev, "fail to alloc task dump buffer of size %llx\n",
 			mem_size);
 		goto out;
 	}
-- 
2.56.1
