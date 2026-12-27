Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798394630;
	b=ZA+HqujRJzqiVjkSdSaBq5HI80YWK7cPfeC9iOOnqQ13euYjNvDpaIkejWUAxD8nf1YN
	 RFadnxktq4XzJVSakfAgVIzCjTgG3EQiV0CmtjgpKI+I8QbK+BiDjtD8lpd/TKOhukW81
	 zFgcx86Jv2BcwNBk9eMg2o0quaTcViXF0h0Wa1QTNGQYV/OuZyMpKzL1wmcbvBozTcKY0
	 BFbjVCcFy2IfNZkSRHt248CC62wUF1SphOaJkf05uZgf4EW/3U+cBGnr6XK9jvdY02FCD
	 7ZLTDB0d9/qo4m5oJNYMFs2Ku1MR75RWdaeIB8PCZrxFrcD7OU1+n72BCXeXY4/tH+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798394630;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wK1DUmcoHI3C0RVYmihmcLkV5KRrKHe5ebF9lZk44Do=;
	b=FB0dgvSjG6iFGA6DASBRu7aWYSvxrLFeT9ADS3bjDg8i/EjewI+DpxthwniM0RCCWWIV
	 McoEu7fNmAvqrvLTtMJksIhr54uTGQTkGYCHb2Nmhpzo5r/AHCqkRmyOXtdGxQ1jE/NdP
	 y4dHrgwTvqFfYdmKKlWW99zZbfQ7ZU1lbm0FQuicrV76J9q+BfwFo2PnN+2Zk5P1ZcjrG
	 0VEY1HjImPjqR5trUUHyo7cACbLt4Fod5Zg/MCBfB+53umSm+Cex4H1nVshpGgvVa+Q2o
	 unT2FNAAmroSZxgNMKtSAgbBOV7Rqo+92dFn0qv5e1LDImLJS2/AKvnOncKq/UwzNNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NcyTecJK;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB2E0606A324
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 18:03:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB2E0606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NcyTecJK
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so32527355e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 10:03:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798394628; x=1798999428; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wK1DUmcoHI3C0RVYmihmcLkV5KRrKHe5ebF9lZk44Do=;
        b=NcyTecJK9T077nw6hC8NoY33Zl72IQuKVn4Ccm+dIdGGtMOFzX3CyBrVosjrARHiK7
         FTBWWH10IERHoUAElydYuMdo9taeQgU0wRShkVe1karqnSlWobX0JErL/smjZSGUDpu5
         wodWlCx+EFnkd3AiXIk83j7U4k9erPVfSUGmbSMOON0U3i1ILQytq/TjzNh6RwWRQ/6N
         00KqHEEy0/6tChmSoROz9r6C+2dy61TE3PthzK28QCcNDvnerGFeOOJiuapwOA60zU9T
         QX+vtw3tbGW/NLzdhvy6K2VuONFp7+gu5ynmmzEJbtxzlh2DobV/dZZp3HumVKG++4O/
         V6Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798394628; x=1798999428;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wK1DUmcoHI3C0RVYmihmcLkV5KRrKHe5ebF9lZk44Do=;
        b=tAL3PxIO4F10ld6DoihiJrDhh3QWNLDsVwVjkxJ2ewzKPluK66VaVwRUVvnVbfPIel
         OHOuxEC1ABnTui/aQSdmR2yNsoMGlG4goCywnmWL5K4PhbTF8R2UMJ9hJ+dOLQSFEryt
         RKlNlIeflVXkbpZcX3zs99Ks8xe8zEHiJSmIg+ogyXa2p1vvnAzFe1JxrVbkdgrrD6Xx
         wiDvZa+ujM7BavdUQCCZ9cqaej6UvWuCoUh2b4Ra4hjqmg8dehGDvTVBfhR97Iokg9R8
         w2jxmmXwwNSvR7Lxv9oiEMYqLhuFS7F3gwQpvK13s7BPZXCYIYv9HXFJ/C7E2OcLUFPV
         BXNg==
X-Gm-Message-State: AB4q+uHZUGH/UDKzeR8V9h9uxfnYCiHYH5jnIimOkDtenTuIjonZz5MR
	Z+bh1KczZne82sYnuZYN4UbWQrioGBYv5PBBKEH7oRsYWtVptlK5Nm+O
X-Gm-Gg: AZFdTZfj/DKKYBLFNM8TOqmBrH2zVonFRBhfNI2kEmHjJeQceOpqxbVM9U8qanIRg4J
	8SdZ1tydl479VXPHhLc+A1ZTsmtmkxOyvJbPtw8YpK3obijZ4MqFYXsGivkGOGqq3aDDAttL/hm
	2z39McvRE54JIoU/TxVuQT+L9qcm6uKJ3n6B+WL2YgFQ0JjWGbNtQdHpmxvNoC1Kpzm4lr1fukd
	c8bhXGN+CL/kjj3wq9cSHdRrOzddl4Dgo4D7JhfSPwTYSw0B4WB/YTVttV3anQU4GZdW8vYwo6x
	SsEO9G8rZztJlAZIQ6wc6yLpclyOckwIplG9xJSt6u4BRl9B+ieJexgBBGxANq4qMR+tvJz45VR
	/1DWfpV2PdfWn5xjuX5lLujCQOYET5VngxrQsbWNBsGTaQo4XSuMSy38z+QxA/ns3nriXKSmxkG
	D+K9bvBpR3UBlVXSqqXWbS0B/mI6yCCUmiGS+JFHc5uPDcmhoh4Wen3DPfLe0CLAAt7vxw7X1K8
	aZsqeIPTsGRH8Szd1T/5Mi5FphGBUxcgXXAyMbHWHLlfGha6QcEVV86I0JRK6qhwj7IQyDXP3xB
	5CGVDo49+xKiMX8yU0TZWCA3U3F3esHrd9RPPpNN0M4TVjw8
X-Received: by 2002:a05:600c:1d01:b0:4bd:8156:d080 with SMTP id 5b1f17b1804b1-4bdcf8ba139mr287882805e9.7.1798394627992;
        Sun, 27 Dec 2026 10:03:47 -0800 (PST)
Received: from fedora ([2a0e:424:1894:0:1f95:4ca9:4558:4644])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcebd9c2csm353897325e9.2.2026.12.27.10.03.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:03:47 -0800 (PST)
From: Alessio Maroni <alessiomaroni0@gmail.com>
To: yury.norov@gmail.com,
	akpm@linux-foundation.org,
	david@kernel.org,
	mst@redhat.com,
	jasowang@redhat.com,
	eperezma@redhat.com
Cc: linux-kernel@vger.kernel.org,
	virtualization@lists.linux.dev,
	Alessio Maroni <alessiomaroni0@gmail.com>
Subject: [PATCH v6 2/2] virtio-mem: use bitmap_empty_from() and bitmap_full_from()
Date: Sun, 27 Dec 2026 19:03:44 +0100
Message-ID: <20261227180344.65232-3-alessiomaroni0@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261227180344.65232-1-alessiomaroni0@gmail.com>
References: <20261227180344.65232-1-alessiomaroni0@gmail.com>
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
2.98.0

