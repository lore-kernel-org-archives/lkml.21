Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848224;
	b=CT8kCrKK5b8guYQWdaY3JejfvTSIN3ap0AbSCxpWWKJgyzKZLh0SHkN3BxQjOfe92Nei
	 LCyqqCCGew/hn19PxoRZw1Jmk1c6FioWQGWm68ptzfNP9sNvJy5oDeARP0kE2Q5hCuab6
	 DEsJ4cXIvF6YIdxRsZY+P+vMRbyObMGyRA+W+ug5dhxzULnuWLPSfwmf9vdE2sKO9ZvqW
	 N4CEAsG0p0/l7y+EwhFxQsp1hMJYgXrf9Gn5siYhjIt6wXJ2ngiGjvorWmn9z5Nz6/ncR
	 mi5xnsJ6A/1+CB/5abxp49J9NJWPhWgCrUCaqb/3j1b9Qj3ZspDLfAaZWrQaSa5CPnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848224;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=i8Tbvw2SPRQ/cjWBNd0Q9mbSTtwmfRCuM2KIaQYm9yA=;
	b=jJKgBjzXgRmoLs2STSwt8gTS8MVgyLYWdugiaUgTXeRGQQfkr3PHLPaSQ/mHPuJNhNY7
	 eovplm1OE8dtc3WvEO0rhDGBK7oFzkUTMDsR6xioaSIHs9TXl//pbMKh4MmsmsapM1wOy
	 80MPGiCDtJncq0oTnpHYBz3CKDYwz7p3f2hdgOHwLvvRo8twkaF0NoIZxf3qxXuE7P74o
	 uvUbkYCsUHOhlbOF2kA8GO8Xzzowxmqch2qSxy+et1NH/DnWusxzUHACWX82wRShkfuOM
	 ONW/dr+kz2VmA9rAN2RS7Uvqu3ysObB2xxQFSv+T5OFBfveFmPV9V6cYFqhC/IiVYqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rHO6onsj;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83B6D606A33B
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 10:17:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83B6D606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rHO6onsj
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8ef47d9a135so296499b3a.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 02:17:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797848224; x=1798453024; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=i8Tbvw2SPRQ/cjWBNd0Q9mbSTtwmfRCuM2KIaQYm9yA=;
        b=rHO6onsjq+SfVD/YpcttGZ0jfQdvi3kK4ZRxPGSakpWMw2ke1elYfU5ljZZKy78LaU
         g4S3yVT87wImbRk+lZWweBATiqG6zfMKdrkGdpYOV1svTC0nJ+IRwTAnUSRFA2EOSZBG
         pRK0OhRT2ynIXVRp3pPgat77pGF225eV3ufq7+lyw7CEDTBbOxkRNp+30LstpLKMs7PA
         Z/uRcoql8a5//DZpoSrUps4Js5ESnTKyhqRfXg3CZwD8vOVFXdIAJ8Gij/t6bgSfbMfD
         LKiq8+e++pV8EUajo6D3TD4ctkmrzhjYJCIARFB+d4ONrO/u/C4P4D9jfghAIumbfw6h
         xq5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848224; x=1798453024;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i8Tbvw2SPRQ/cjWBNd0Q9mbSTtwmfRCuM2KIaQYm9yA=;
        b=ZD9I/039yAdqmdOZk4QhRj0LDOxijKCrUi4+ujXbNyxzwnVf5gz6rqHPnk+VVbB9n2
         T1FCd4xUvTpIdtq4A+oT6CvD+SXMi298zSEmsCEZQ+UfQPPB1FHxJTRYcB0tCcwt3jsu
         AuJmEANBd8T8BmVUmNjE0pj+hSAJDxWqrHzmVqqwmxx40klqOtSKeJuEu9y8PQlgjwGl
         6j41A5pDWKdwd0agKnN1N7dQz692gelD5T2DWuxaOKUJVHur31wCjYmfDJK6aVHvXseD
         f9jeStqiQd8LwAKxuoEr2SldSCfLtdoqEsqLhKeoNbS0EMjCGxqb+M3DPSbdzugCdlgx
         u5DA==
X-Forwarded-Encrypted: i=1; AL+hErEnWJto6/g15pUA1qLbr6AyihJPPrxaiI/jRciLcz676Qa3FfEYn1Oe6ot/teSPebiH6UWpj5AoXNgsibQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3AS9luTr7CmxXdP3C0rQjR7d92oN3IkA0+9PRY18msfiddEWf
	CDvss/XETE5gL7t8UE7jvRRfXYhy98AExCa5PABDtvpX5sFqd0JYVJ+I
X-Gm-Gg: AZFdTZehpjKmxUDOJZfnbCjWV8du1Dxz5f9+3uPNkblHLHYasiNSEVJcRwl/HR5Gr0D
	IrC8t999HpgUYHFPrfbf+m4guo0YHMpXzuP2MhO2GftgeuXm1wiR41M2XWXuuaZobmqWqz49PvK
	DxZmMi8RDu7n24sQOCiCk/1ejK4pyJHUZlKKEAkWgzRdbPrWy13APlTFblLwLSPFk8mguej+9Vn
	//68kU775dNO21eb0VxPKeD5gUnF1ijAkyA/vX6WlwiDHh8Kspfd2AhjkXncTX5LEDpyI7h2Y0A
	wQHqSKL6KbwPZuftkW85kr8fZsH26BUXTpZprhSWYd6UFfz2AwlzCKkF3V4eVXD4Xpb0toDA2b/
	J/8AOCf0Pf/1Fr1RdQP4lMTER8v045nvNMqbYJHyLaZdXFvIaBnlLytAhO48s3F0PO8QeV6dB1X
	vm0DUfpvn75gFiBzcLObpq5Bo3LiEO0uZrghVXGOlxZq4yA+mqVx5EAj7UbRUSstWm6waVheZP/
	G40i8M9zGyGsDYmgOf0fBfg+UO1TXTWdJBUENTOk4D/3HmryTd4gp2FGW/EDbCXQK5Brr2NwYaH
	5/3XPWK4xkts5Zfcp3vDGkFuvkqbE7dlbgmruuaABWpWMg==
X-Received: by 2002:a05:6a00:c28e:10b0:8f2:23ec:3cc9 with SMTP id d2e1a72fcca58-8f245eeba8fmr6248662b3a.1.1797848223699;
        Mon, 21 Dec 2026 02:17:03 -0800 (PST)
Received: from [127.0.0.1] ([204.152.208.132])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628adf7sm5228090b3a.42.2026.12.21.02.17.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:17:03 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Qiang Yu <yuq825@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org, lima@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: [PATCH v5 2/2] drm/lima: fix integer overflow in error task dump
Date: Mon, 21 Dec 2026 18:16:37 +0800
Message-ID: <20261221101637.2175315-3-wirsbf@gmail.com>
In-Reply-To: <20261221101637.2175315-1-wirsbf@gmail.com>
References: <20261221101637.2175315-1-wirsbf@gmail.com>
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
Reviewed-by: Qiang Yu <yuq825@gmail.com>
---
v4 -> v5:
- Pick up Reviewed-by from Qiang Yu; no code changes.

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
