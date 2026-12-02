Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796220095;
	b=TMxKizuPPIP74d381Ox6qABl51iOcZ6I8GZi2xQMYYVrT65FhEhL6HcZtPvTXQr0GNwA
	 Vtkzd6nKzuxWa14lfSu0Hh8hZU3rdbafss0fCVxlp93UhH1lD5tItY41PGjoboOQVUYjV
	 ojWZsOqJS65l8J5HHPQ8NkTTux7LpsplSIJ9O/e2vX7jKIbxkEgHO5UBs/R9S1V3aeL5/
	 dDddLDeSuTxYPCB1rOlUJh5LsFqj5KxSkNukur2j+rKYt9ONiBmVWIq1+dyU8ihge+run
	 4EqwA5UBknGfY8DWS4MF5bKRuEGJY9Ljml61FmlnODkbhDt1/iLmAblavcxvzLFocww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796220095;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Y6zCeSEMBUvMyzOUn9jnYCYZ9uj3hkoB+M7dJtQzLAE=;
	b=jKtVXJr9sLflw7DFTNSLuCIOs+LXiTVx96TKBKcKLLutoyXJHjsG41GbaUGB4JbsFGJT
	 uHv8rLb4U9DJuIBtzhtkCuWNBEu9zpYEV8x+wRmXGXrJLC8j1IQT0mrpfk2zwCSxkCBVa
	 jmA+Q5iyV4IMa+xCUaMI47F3vp5PzYKiAEfvlvwrkvC/7iJ1IxN/fx2+tc6uruIzqCbER
	 8qdS8csz7cNHs2Vav0EehQg4XpD8xhbHLaA71Hjrj1+WVlWiSSrLq8HfLrG6jofGu8BjJ
	 H+UojGQbwVZEHU3kJ0RDFbwk9GblE8bIh2ENY+YhoKkvVA70iUAmAvZRK1LlEX5h7wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JhApBGEz;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 158FE606A327
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 14:01:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 158FE606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JhApBGEz
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb702a7548so119962645e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 06:01:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796220093; x=1796824893; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y6zCeSEMBUvMyzOUn9jnYCYZ9uj3hkoB+M7dJtQzLAE=;
        b=JhApBGEzn6H5thz6kxNvirCUMeFQwzR2ZICWnlV5SE1JZEebbk2tFhLDXZ4XxIOe86
         wnNqKFY0JMdrWXxVnINij7MoQPxZhJFQcqq/mlgYrqAUduswDjsm0m2p/0Ie/XkA1WkD
         4W2DLLl6FfvymiJLellu4XADeYxue9ZgcWrNqvwEQpB8kg539twXoZNaqL4gTJ/z7en7
         pHeBV2a6LxR4CAnYZFhcYua6MgUFyuEzO/awd2OXfj4axyFZ1eVzxX5ULm7e3Jirimj9
         br4oeJBOF3RQu5xmLvuZ/ZzY2m7/9pa90kVUIu61txPwg9ZwAsswzMRpKBbpZMAzbh9S
         uLPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796220093; x=1796824893;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y6zCeSEMBUvMyzOUn9jnYCYZ9uj3hkoB+M7dJtQzLAE=;
        b=H5inP0ug85ndKUlsDp5CWNuoXujtyJY2avzOmMQGVNtKo0iyKbUKZOzBAK1X5xeOhX
         oEbhK8wkhqrK3rdNCnuKitBca44/7KiL0DmRahHcIPYJfZzT/KTA6HQRfpTe7cM33I+P
         +b3AY76BP9aiAO9cy+UchC7Q2hYdfCEMFeuMpYzX9P0rdAa0eo+cA/87Pa0v8KumtZXh
         It3bHHBRF27bogOTA6GZFZMM0KqfoCEfyMOIl/RFDDy/qbitsE/qm43qwYeWtTNr3ksd
         PlrobcJp2SrNeUewiIIbW6MKxBjr/01n7ZLfY95LksD9D5YmS9BYZuhpLWA3YK2SPozR
         RLnA==
X-Forwarded-Encrypted: i=1; AL+hErFiL/p102LS+iXnvyrXeOnjDC26WstrJZITbEy805IGVYfnEww/U5q1bcbziyhTnSNAbeJDa5p+zro+Aac=@vger.kernel.org
X-Gm-Message-State: APuU4Z/+UN774vtSwiPzHCtesAhgPiodbMPOBykhwV/2zqhh6K4ZbHjn
	2pE2B24c0HK3WYqHbqQrfeqjX770fsVYJT0VP4DyDoz8YrjnV6cLbUPv
X-Gm-Gg: AZFdTZcbfTjeAFPWvovORMevu4P8rN8XkgGu0kjW3tqfl20r9hwUabxerlWadHGy2Mv
	doS705pBhl+Rk4M+ShlirlemR6ufuCnVVnhjr/jjE6PgO7oWbq9dpp0JVy3t1XDy8hHRMeek/cW
	krWEKP187e8hcc7TioxaBxcFQI+XpFYfNj/i8mK1irDa2uw/CP0jio2ijDYr0uAl3ATwVcN+XfX
	8JYtJmHz3di3clK4oWj8FlTFKe3Ujgx4Qy6ijGVVByv1PG4NJKP4DgMZt+Qvk1RtgoFJoZoI0SI
	JwhrIVYBzdaZ88CKj4HQJG/eJKurhtU8s4J7AwXcLpcTAKoMtPLYHJeAcwu2cLUUdr4lxTNtID4
	FgWXDUXAHJyHZXl8P9NQ0ANv368uQFJehcezMR8+XaBYV52EwaglRFYV0C8dPyp3AcORMrNRnkz
	f64F6jMfSSK72FQ8fygC8pjwo2mVnz+Nw1LJZRIKGqX6skkvNMEsBxQl7DfOSxYGSH6AZPeYacf
	IC80iB1lnHzWWuAle77ZfwghwLuJD6eEidxjzqn18+Zo+twzy0ei3kYtOEAngTG8nlM39zT9yRO
	mo/ilHv6jmNHxyQoQsufbPTCYp8F2KGzY3yHM0g8cNdvrvuzhYpeK6ka6GGTsslF
X-Received: by 2002:a05:600c:37ca:b0:4bb:ddef:1587 with SMTP id 5b1f17b1804b1-4bbddef15a2mr229335e9.6.1796220093123;
        Wed, 02 Dec 2026 06:01:33 -0800 (PST)
Received: from WIN-11-2.drag-and-code.local ([196.179.202.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbab390cf5sm678088995e9.7.2026.12.02.06.01.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 06:01:32 -0800 (PST)
From: Ahmed Abdelmoemen <ahmedabdelmoumen05@gmail.com>
To: tiwai@suse.com,
	perex@perex.cz
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ahmed Abdelmoemen <ahmedabdelmoumen05@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/3] ALSA: pcm: Check mmap_count before freeing buffer in error path
Date: Wed,  2 Dec 2026 14:01:16 +0000
Message-ID: <20261202140117.1164633-3-ahmedabdelmoumen05@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202140117.1164633-1-ahmedabdelmoumen05@gmail.com>
References: <20261202140117.1164633-1-ahmedabdelmoumen05@gmail.com>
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

The error cleanup in snd_pcm_hw_params() frees a managed buffer with
snd_pcm_lib_free_pages() without checking mmap_count. With
preallocate_dma=0 the pages are returned to the page allocator while a
VM_PFNMAP mapping may still reference them (no refcount), yielding a
use-after-free: userspace retains access to pages that can be
reallocated to security-sensitive objects such as struct cred.

The previous patch closes the primary route here (the is_oss_stream
bypass), but the free should not depend on an upstream guard remaining
in place. Guard it directly: if a mapping is still held, skip the free.
The buffer is freed on the normal teardown path (release -> do_hw_free)
once the mapping is gone and mmap_count has dropped to zero, so no leak
results.

Fixes: 0dba808eae26 ("ALSA: pcm: Introduce managed buffer allocation mode")
Cc: stable@vger.kernel.org
Signed-off-by: Ahmed Abdelmoemen <ahmedabdelmoumen05@gmail.com>
---
 sound/core/pcm_native.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/sound/core/pcm_native.c b/sound/core/pcm_native.c
index d77045aba..f8d9d145b 100644
--- a/sound/core/pcm_native.c
+++ b/sound/core/pcm_native.c
@@ -900,7 +900,8 @@ static int snd_pcm_hw_params(struct snd_pcm_substream *substream,
 		snd_pcm_set_state(substream, SNDRV_PCM_STATE_OPEN);
 		if (substream->ops->hw_free != NULL)
 			substream->ops->hw_free(substream);
-		if (substream->managed_buffer_alloc)
+		if (substream->managed_buffer_alloc &&
+		    !atomic_read(&substream->mmap_count))
 			snd_pcm_lib_free_pages(substream);
 	}
  unlock:
-- 
2.43.0

