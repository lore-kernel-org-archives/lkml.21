Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575016;
	b=o652zv270AmoKU1VYfIEBZjKZYqMU3fPBDPx6fWrSr83b/VumXqK9F8vcoIHAKLoR74r
	 MLTkP3j0HifIS4pG3k+lk3rDReZKrSEav6+e4aRvpnF39RUvBBCIsj9zevLeJFVKlf+M2
	 WruAERv/B2NvjmHIP20vw4SUQQmbHcin4Jn6ZUsxmjk0+lT8/lOhTq1jds7U9xz4eOmdv
	 IdA0nNXoy+v8mVQre1OzRDE+VIOH88zqzrv7cFs3hV4cxouSi9F4/TCvftqL65Vo5aaCI
	 lzVFyFCjneU/yEIXYXQv56N/b0f9iOtVNL5/pU6MY0Ufrn+1jjymipIfLSWGs5MRauQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575016;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xEFjLzM+Ii5Xl8ddStSTdOSajl7InP4BqRFLI8Lkgm8=;
	b=XE6fHEsD6hltbyiyjmGd0BFY3Zt5Ku5vq+s+/dsnQoD4EH+jXf5G7FnO4A06PqcL2tU8
	 xenSbE4DRK9uLLpNNHLir/WX3J8BgcaSVudqp9ZtWTFRLnhaT8OiCZpAVcX9Dok6SVaML
	 38gu/20oJyLwM5Q9PTbIYfHJ6b4hcuu2M2Ov08LTIld3BAKBVUfYlAIYg4Gm1AKYbN3+q
	 OfyQmR/cnF5k2C54HZGSKlHhu2o2IEB2KcX7LHatKUY7lCfeT5H1FH7iPbax/96wTDRhq
	 RFNhKTweZT43uLdL19oxwOudxpeFLJRqgVR2nFT5nlffu/txu6hmyiFHrQ9hAskDumA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SkK3Rfqg;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8AAC606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 16:36:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8AAC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SkK3Rfqg
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so18065865e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 08:36:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796575014; x=1797179814; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xEFjLzM+Ii5Xl8ddStSTdOSajl7InP4BqRFLI8Lkgm8=;
        b=SkK3RfqgHa7lIVWlyCQ0UzpPtoi0TwaRLVeLDJzJgATa1rJvyyQM8Jo3Rmh8AdZcGh
         GQyVltdQWRC286zrtXe2ONWmZcgzxDWI4n2ampX0Sf7Ahmpg0K98YE4ltZI8b83AjCN3
         LiNkSi3Dj1xpWRX+0OMi15h57W9E9IS53OJE1Hl3iItfNipIRPbpVcpc59p6NFVfvcwi
         9cxPeGtiOU0otKf2c5ar478BuSlkNMlMPFMEKARHZnG95dsHli72z3BVZnE5/PBQ4dk0
         s1MBSRWFb8O5tQPO9VAMTIsfd6RY6/yNuqbMPzDoYs5UT1PHIOa/I/KO9Z4om4UHWy7a
         i/6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575014; x=1797179814;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xEFjLzM+Ii5Xl8ddStSTdOSajl7InP4BqRFLI8Lkgm8=;
        b=G57E/+CEgxLAtNKNGqHGJ5+ZBvAPyrL/3tSUcsqTeo9FS4VriMPK6LF9kYagwpvLY3
         wsQbJ3Y4A7DKphSrSszQtn0gD9Q/eQrzfZ7v5I03qnFxT9WLCp/JhKxGWhMZ8VzKo4mD
         mzaeu4YRmBiEJP+J2tGtJtzoZmQqD1avSBcyWk5NHmWKI6MjNF+4ZAH/gJAEvww6vrqn
         UIpTaw8jvblcy4FkUyt9zSNU2b/4LrP5o9n/JH3DMmS6/Edtld8bYpseRrZmqxcdrXGb
         AxpRJQ6NfjoRr2jfr9pf8o2DGT7zWdGulbd0OJm9d1W5rNs/Up3z/n/ZG8thWue2HjBO
         xRIQ==
X-Forwarded-Encrypted: i=1; AL+hErESvns9PeaQn2YjlEkvJy8s+2oQtkhEMpEBr3iZX3jSPQkb1/KswRUxH1XMLtIe/SHRQnu4/kGAcRkkj6c=@vger.kernel.org
X-Gm-Message-State: APuU4Z9IZAJFbsQQk/4428YvNZ9vRFS+LbS470E9cTwE5SdOqDOx6yfd
	d64c361P99qjO2X60ADGh28UGwidJtmn83EDMA8DJzinHQYWOCc6l5a9
X-Gm-Gg: AZFdTZewGbUrvD1soFddPXg06bgTez82BHH3DB23vlij/uQisDwxY3c5dPtbKXf3RY+
	BqI1mbxsIU9OifRU9fBzfEpN+gf5EV62IgKYc6/JsKDLj7USxvXMqdiBIc3tqXxb3W9dSsLKrph
	B3dqIhBRCwjj9O5ZZPat7nciU0M0yv2bVzVHRuglR9PN67CFh4WcZY9KInKabRO230gqzww6ilN
	puNJKX6oBsGpE61ium0OCh6Cnmv+PpJg1QcF/oCIeC9t1Vs+lX2T0x50YL4+EU9VfRiwuPD27+I
	TcB0cg5LgNaCndFFDaQDi+F/QifKoQYTL7vHgZ2H7+tAkl8e9qlV0i1KC0R2EQcHj4Sz6BVD+v3
	N+c7FwZIteNjVnaJ3Fvtrj0Bo0vLNQvFuvXUbLrfz4uguopjpABh7ECUtSzPm8QCE5G7/wa8qnX
	ZNPbNNcpgdIbCaoE/K5SiPYjwQ4NKI6H/2U7b/7avIRMOnDseBCMO/lioGhoL7Uqe+RDbUkyQnf
	bITg1AQJOchJF0pPW/axWYkVs84QJX8AIvlwCqUwiei1SdkLKgKPZKdCVhIqRD/5ROkVcXfxzTJ
	08kRSsbFqe4sIosCLtWFKgq02Mo=
X-Received: by 2002:a05:600c:1d15:b0:4bb:7581:2bb9 with SMTP id 5b1f17b1804b1-4bbeb8dd644mr171282985e9.22.1796575014051;
        Sun, 06 Dec 2026 08:36:54 -0800 (PST)
Received: from fedora ([2a0e:424:154a:0:edd7:fad2:eec4:4c5b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe06edeb7sm543103115e9.11.2026.12.06.08.36.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:36:53 -0800 (PST)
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
Subject: [PATCH v2 0/2] bitmap: add bitmap_all_set()/bitmap_all_clear() and use in virtio-mem
Date: Sun,  6 Dec 2026 17:36:39 +0100
Message-ID: <20261206163641.430682-1-alessiomaroni0@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Add bitmap_all_set() and bitmap_all_clear() helpers to <linux/bitmap.h>,
with selftests in lib/test_bitmap.c, and refactor virtio-mem subblock
state checks to use them.

Changes in v2:
- Add both helpers to the bitmap overview table.
- Extend selftests to cover constant-argument and boundary cases.
- Remove a duplicate test_zero_nbits() invocation.

Testing:
- make W=1 lib/test_bitmap.o
- make W=1 drivers/virtio/virtio_mem.o
- make W=1 bzImage
- Booted QEMU with CONFIG_TEST_BITMAP=y: all 454556 bitmap tests passed,
  including the new helper tests.
- Booted QEMU with a virtio-mem device: device initialization succeeded.
  Actual runtime memory plugging was not verified.

Alessio Maroni (2):
  bitmap: add bitmap_all_set() and bitmap_all_clear()
  virtio-mem: use bitmap_all_set() and bitmap_all_clear()

 drivers/virtio/virtio_mem.c | 11 ++-------
 include/linux/bitmap.h      | 49 +++++++++++++++++++++++++++++++++++++
 lib/test_bitmap.c           | 42 +++++++++++++++++++++++++++++++
 3 files changed, 93 insertions(+), 9 deletions(-)

-- 
2.56.1

