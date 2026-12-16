Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797446417;
	b=1DNvNKxyVcs5iMr6u9YQ6KhQkytxjYQcdpIT9wki24mILTLIAyep4rCwoa3U9OFyx+Ia
	 1SUcRpjxSHJqzNbM7AgRY3hKq2eX3cdBTjfLnAhbA54kLnK+Cak2phuchwXkUTGgjI9b3
	 5cS4WVRA2VnHoPBlWZ1+5fZPXqiRr3jZmPkJD+1vJibQcN/gLJ9eMNZAnsC7Y8kWLKTco
	 Z0cyBOi15aipNvqWELamFObjM8cPf45rYz7K+gy5t1Ixx/9kEaCeK5MwPQ0Yic8QZNlXo
	 dS+ubKPHfLwOEeuNTIEZAzDxRhLvT0jYbxVHGcirZJRdFy+0viUO5enOGgFJhO5j6dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797446417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cwmEZDFfu/aEEKLg43NIGld+1YcWWUff9kzpdTXhDTY=;
	b=HUPLGQVfWjTB3irl+2SksOCZGPYLOB90KFJ+ov2KQV0ceRm7bT2rE8PY7uUBLYPiHb/n
	 WuUL6rbYxt2sY6pn2CbtIG6Ag0oKflbN/fMiG49tTnyWpR8+5aXwu8XU2SNJ5Yj7NPZsz
	 GEC9DlTHqNfV3idg65shUfePfSzTs5IZU5wZmfS7SN+S9mqezlcn3QGJx865x75LOBxve
	 FVn3DjJI90eSboFUFwLYCuJ0eYsgqm0EWnZrcftbx/NQ+O72P17Tja3kCCCN+rfnQpMBv
	 Ddzl/5LDVDQ/JzLZzeFbpwvdWbnYXxpzlCHSGMr0RA/Zh2aXRrbeGI9ibXBFJR6PHCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e5izgbpI;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 800E9606A32F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 18:40:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 800E9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e5izgbpI
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-49412eb1474so1465234f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:40:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797446416; x=1798051216; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cwmEZDFfu/aEEKLg43NIGld+1YcWWUff9kzpdTXhDTY=;
        b=e5izgbpI1RQ0P8Ussk8SCeCxYMgAMMox3T4S7mv/0V/6w5q7DpPf36P8UYeKqI4YJg
         3d7v0prK3tjpX/gSpAktln4vcys/lP+rLp/WYmVEPZWAAfm036lJw3En2rycvUpDvazV
         WWvy9iP3W6czSPomgCYkGZkkr0vo/xsrdDPeVSwwp062JW+0tnT5ap8BVxWS7qoFwQLB
         yvdpO+ds9Kyz9Bl+bvesS5n6Bjwa3i7p5gu+T7lber3B8TDQb2vjKWKZO1pm3p0DlAXe
         tp+NeGzJNkXTW3REG7ZNJo1eoFZdvILFloOF3apDXs+5tMBt9tfX4d5QStcGMYOzbfX2
         Cf0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797446416; x=1798051216;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cwmEZDFfu/aEEKLg43NIGld+1YcWWUff9kzpdTXhDTY=;
        b=zLgPMQDhAahtyDtWzmWPmr8rWdW7XVOPEgT+ZI3y4QPt6yKgIJGn3Eahh4RWEjQCte
         OiQDnAwadst2EVjSQYf+x+0tI8wiLTZ4zeDn6bIrp6XMp6jEfNeRYaaHXYjMy0UiI1PI
         WoLZbZ4yC6GfEduY6w7ied3qgiLU5UJRByyGsFDhTdwMYAlAJ4+Tkjs4bkb09mEdR4mL
         ejL28vYrAX5yoD7KzQWZpuLCgAkChomu+jvjDZuvJyu95cMe5SXhbOMhjNRQY7qEIc/H
         rADWJG2mT4Cg/blwcAbE/qHKp6a9xU0bFORRhldV9XfjiRDs0QWVm90aWdHRJJm7fA3M
         wBCg==
X-Forwarded-Encrypted: i=1; AL+hErFBcHDlU+TCbbVKYjt+z+8kDq/aS6bCUg4fglnS8Ur2hFp9Uio9WpUjEi9UJJn5CDF2iUgl9VtyJuW1BCM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCrnXVG1xpx4bpDFq3gI/6w+akC23B39To1HuDK/1ExNr6R9b/
	18SgIAx9lVDQLHGZ5zi4h5q/OnkGKMogPNd3hiS7fJJuxZSI4vOVSa9v
X-Gm-Gg: AZFdTZdFL3/5HvQUYKVHUqPwZ3ycHQyAz6zZILwPtxX18l+L4yFsTY03TcEh+GF6a/D
	3trROMp1pW+OPCaCc5EEX7L8CIqYIsplBoAd3VzygWmlL/gT6NJecYJXvcxLjPsJG/DCAjc5jOC
	xI4z2LrzsHQPLRTIszi6Y4M6LiLZlUbXv3olGAEWmjwG5ZNtdpYWGltzPiTZnVFXDcJ30yisB6b
	1MvL+dxNxyAJPWflgDudt7CSpvest+a8OKPfmJPw9Sb23GzQx9g1/YPdad/RqxO/0Q8vIY1lXKp
	BMZ2e/W0XlT+gkNvLnX8MPEvZ9msAQy5YRF1GRn46qwdhnBSpTk+7eM9T8V3T5m9qdtNGZxsbcK
	Wf9jvIM5sXpJ9+lCHlTv5EXgROUfzi7kXNPeLae/eTefjZQH7WevmYEeCF4d0o89Rz9Vzw9djpm
	0i2svNJJDpCmIjKcw7dZAwOYe7Yb9gRorVxoNwTMGK/LO4UKb0SW4NqhSNG/o6Kkcxf6nHerC0R
	6U5Ka86B+xnOQ4XNB4IS2MjdDfbiA9W1I7d+b/ai0NZBt2ceHz4dKDr313kZLLEqXWEmRfoRPMW
	0mWYj25K33FWbnFGdd3zVURbCOTj/ygzxq9rN8qQ2xDTOCTL
X-Received: by 2002:a05:6000:29cd:b0:492:20e0:f200 with SMTP id ffacd0b85a97d-4ea5bb7df47mr5386435f8f.14.1797446415974;
        Wed, 16 Dec 2026 10:40:15 -0800 (PST)
Received: from fedora ([2a0e:424:1894:0:1f95:4ca9:4558:4644])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327e5fsm8100461f8f.38.2026.12.16.10.40.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:40:15 -0800 (PST)
From: Alessio Maroni <alessiomaroni0@gmail.com>
To: yury.norov@gmail.com,
	akpm@linux-foundation.org,
	david@kernel.org,
	mst@redhat.com,
	jasowangio@gmail.com,
	eperezma@redhat.com
Cc: linux@rasmusvillemoes.dk,
	xuanzhuo@linux.alibaba.com,
	linux-kernel@vger.kernel.org,
	virtualization@lists.linux.dev,
	Alessio Maroni <alessiomaroni0@gmail.com>
Subject: [PATCH v5 2/2] virtio-mem: use bitmap_empty_from() and bitmap_full_from()
Date: Wed, 16 Dec 2026 19:40:08 +0100
Message-ID: <20261216184008.10246-3-alessiomaroni0@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216184008.10246-1-alessiomaroni0@gmail.com>
References: <20261216184008.10246-1-alessiomaroni0@gmail.com>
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

Replace the open-coded bit-search checks with
bitmap_full_from() and bitmap_empty_from().

Signed-off-by: Alessio Maroni <alessiomaroni0@gmail.com>
---
 drivers/virtio/virtio_mem.c | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/drivers/virtio/virtio_mem.c b/drivers/virtio/virtio_mem.c
index b28d2da7d5b6..47754e838bf7 100644
--- a/drivers/virtio/virtio_mem.c
+++ b/drivers/virtio/virtio_mem.c
@@ -547,12 +547,7 @@ static bool virtio_mem_sbm_test_sb_plugged(struct virtio_mem *vm,
 {
 	const int bit = virtio_mem_sbm_sb_state_bit_nr(vm, mb_id, sb_id);
 
-	if (count == 1)
-		return test_bit(bit, vm->sbm.sb_states);
-
-	/* TODO: Helper similar to bitmap_set() */
-	return find_next_zero_bit(vm->sbm.sb_states, bit + count, bit) >=
-	       bit + count;
+	return bitmap_full_from(vm->sbm.sb_states, bit, bit + count);
 }
 
 /*
@@ -564,9 +559,7 @@ static bool virtio_mem_sbm_test_sb_unplugged(struct virtio_mem *vm,
 {
 	const int bit = virtio_mem_sbm_sb_state_bit_nr(vm, mb_id, sb_id);
 
-	/* TODO: Helper similar to bitmap_set() */
-	return find_next_bit(vm->sbm.sb_states, bit + count, bit) >=
-	       bit + count;
+	return bitmap_empty_from(vm->sbm.sb_states, bit, bit + count);
 }
 
 /*
-- 
2.56.1

