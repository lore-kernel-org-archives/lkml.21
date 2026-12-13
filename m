Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797181107;
	b=Qwex2KrB3h0mpOTtCzu4ejTciBDsw6PcS/xCf2F9ZxX9l8as77i+AD4mvs96uLgfiGrV
	 JcPSKBHIRlKtV0BYf03RVIhi+7uHhyTPAuMF6OxWavNeapwjhaBUcwOk6AC8WlKZ2sD6q
	 AETiNbsXK8dj17mFnLrVPJ5dPbp8jSiVE5aVLqA9Z/p0VvO/5hrP4iooe8oKE1PRtBdZe
	 T2iuLJe2s8LyJ7DganT/oja7EWhCF6WikJ8Qo5h2ZrHBYX5Y+6u88LSCXVEeBp3f9hnkL
	 b39IQue2c67vXHH9ninGcLaMgC5UCWnKvSpQYduzX+5nT9raSlK4vqINk57VYgHiVNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797181107;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QYGX4dPvmmpPyMInkbjad8qlXK/aSPyYSY32kI4byhI=;
	b=yeVbiEuPlKmf9agflV5BhiQLHVLD+/mcDRTzpi1QIsV0R8WOm4vJgTS5qAs+QA/ekqCg
	 QZQKzBq6wjV/bZkiTx3yqlC0cv7xdckx2AUClvuqIBlPhV+7+NFUZKQSDkULA1tahxHMh
	 NEcSx0lXKYATrFz+PB2ZhXEFRB21o48K08nz2QRTkPiRyX1ko2i1nk8vygpRSXWTlWSda
	 nuD57g+wdMtkfbpxYNfW9g1TNUqEaNogYXKV9d8OAjlaIA0L8t3cPaaIU8vxiqEPbhnSL
	 6cngPe5DVMZaBxGCRT9Nk1OGVJuhjqU4QnVkDJyHKbZVCQzu9gJkU6B1/pdvdHMAU2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Eva2ekDu;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB3A9606A680
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 16:58:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB3A9606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Eva2ekDu
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so5369755e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 08:58:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797181105; x=1797785905; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QYGX4dPvmmpPyMInkbjad8qlXK/aSPyYSY32kI4byhI=;
        b=Eva2ekDuSDdOpTvlTy3y25azqO6WXbhjKKSGMjv5G1gIYxICs7MX+ypt7y4IyYQlwB
         dM1SrM5GND19FSgvDI7NdAAN3/tvEb2M92CE4/KbikzhcMWuzxUSa0gEdRlhKsZj0DZ9
         BQFeackPLv7Agerhi688lE6zQmsGE4osTRAizDFKYPvvHQEmoljwuFCzsIZynXfRFH2I
         OITJNTVcmXG4WLQPh8Cr9k2vzMQpejcX9TWCzJPKKKVy8ve6fmWuT/upKcTrtSXZ8K1a
         hnH7XmR48UPWkh08IYazBjzxG1wVxznGBmMrNpWHkskp6ZIB82RHvuElrVu/0ojGWBgd
         VOcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797181105; x=1797785905;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QYGX4dPvmmpPyMInkbjad8qlXK/aSPyYSY32kI4byhI=;
        b=Vdt/j8+iZjZ6fwtZeXSESR5GwNjzi4vmKmyJ37kofi/2l2/vKwNYJ1colUTvAJXrjS
         /4DMW24hOdSoPRVCY2QP/q/CoUOwA9Wdrf69UVkNff/R4Pa1Yho1qogkQ53FyfrgY76D
         xbutNMDj1FSbpLPRwtCOQZAK6CHAuzsStNERCOSn8fzzowG4qamQAeDMYdWE6c5Q7TEu
         Ych4oJbu01JsP6CMJ7rP0yv/5wW2OjbsrMhh04hK2bpMwQcdhktKAZmGN5O8Gj1hWXqv
         nZ1FUerPIoF2VB96hnlyOCtb4R4DzLDRyYG12rSVZb4y9kZSjHxSKY51hDf4XWvz4OrE
         y1ng==
X-Forwarded-Encrypted: i=1; AL+hErHjzW/azKRW/o1dTWB/6GcugdNl5LT+1ws25UI+SarQj9pOx/ogP3QnsWOFdKlLZOQiwmGe+mPMmkmhgCc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8vVIFmLqyg0/V9B5YK/WLrSOaylAKm7ous8HrghI2IW//RClZZ
	CWid69W2hlaf/PQ52jrEmnnbY6WIofnrsjats+5K8A7qZXu93CLjzJmh
X-Gm-Gg: AZFdTZdwZbI5jqsYUAhbssY5fWm9eczPn4Zo9RwthFapl5SvEdUx2IQWl8zNgY6SNqd
	JFcJp4cXM+SCGbc3OPEDi7vt3Wew25ZHKqG+MvSqc1YWOq64HoJgBGOL8nMGduBjebV97gvPnEv
	EyOoFL6B/Fepp+XQiVR02aMRxLVdkfLGM+6zi6pWvSsTwcY78eHDzY14kWpr2fnrJSBVw6Q2i1E
	rAfutnRLBNhdTTooYJmbmW0oXYs49uneQweQ5krPPZbSb2n4XSQBoXWxuh9ICU9NaAeyhrTsLIk
	w3yIwwJiHGhfq3IVTmaS4EP88z3g5V3G4D5iJ5H6w2JGgnngJ1TSxsDslLk/tyjPLPpTlWgHL0P
	E9ew16ZeVcMZM+kyBmgP71Gz6ZQl2uZhZT9aY5TJVeaw8q3h2QeR4+xyaO/mNBQP71xj6J3kMYh
	IFk8XZpOtekz+uGD6sIcB61yd4tXQoKrdS1krt2hIndtevTlby32RaB/0ds9trvldbJqJkrH4yI
	QK9p8z4sEiO0AAyKPdvDP6VxIJw5Tbj9kkzW5lEe/pyxYBhU4m7NcNr6NPN+ohmLRLDokJk+ulr
	BKs/g39y6qgr8hw7ZIaP391LIj4=
X-Received: by 2002:a05:600c:4e90:b0:4bc:1ec2:10a5 with SMTP id 5b1f17b1804b1-4bc368c536cmr65670895e9.27.1797181105213;
        Sun, 13 Dec 2026 08:58:25 -0800 (PST)
Received: from fedora ([2a0e:424:1894:0:1f95:4ca9:4558:4644])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28aebf83sm192797585e9.4.2026.12.13.08.58.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 08:58:24 -0800 (PST)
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
Subject: [PATCH v4 2/2] virtio-mem: use bitmap_empty_from() and bitmap_full_from()
Date: Sun, 13 Dec 2026 17:58:18 +0100
Message-ID: <20261213165818.8642-3-alessiomaroni0@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213165818.8642-1-alessiomaroni0@gmail.com>
References: <20261213165818.8642-1-alessiomaroni0@gmail.com>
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

