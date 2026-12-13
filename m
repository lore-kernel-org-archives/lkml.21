Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797181103;
	b=Yzo+XQH8lHpW8cHLnxaeDhVZZon1K0/M+G82q8lpKGpDK050oaAOomlTvvC8oA9H6dpz
	 4HhqH/9W0ktEGzFKr4oUxYpOsmcXaSfODNRwLbTZf6ph8uGNNvBZpszbrqyVJftexfWW3
	 VziA4QEz2iJQb6LS4pzy5TK4JA4oSJrzuNpfFWZBVKeWszlMVdb3mv954tEghpFNGxNwy
	 66kdyZt6lJ4OubIf03/ymOkzGW3eh/BBJkCDWS3Rpx86MuOsFqF3a0b2FREim4QFzCEcd
	 AqeAQrGAm+6mI1CNaFNckduo4jweBoebJN8yIznLaD8YsxkaJExSGuGx2Vc+f4LQPdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797181103;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aGCaC4CfoCRVut+B9R6u2/GiC5jR6hLXsfKWovWfKhQ=;
	b=4FoQNz+Icw3J7ve2Z5p3xz87if2nMggjxWOf81/KSBix1TMMJiPJVrg8BGP5iXV82cW3
	 GScCEySiHTBEqG7ihF79bV+Mqj9F+N0qG2IgLSroEl5LBI8bnS8noZp4ozs32ptiLFjYv
	 E52njCge9gOA4kaGxCMI9xdK55dVUl47gKS2c64pnIUJRZxK/zoJP5NhnT7irE4uAT4rJ
	 GPJDmhfmnOih/bOBIJhgeyF0cZ3mb4NEQUeAgTjI21udoJyI4G5Q9RIjnenevZuMQHgeT
	 o31t8FXtxPl1WQ5fsVZ2Xu+V53ac7EWIIRPWTyCbg6kkUT4NR47FlYL4yb0pjt13ujg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cFuYqp8j;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8700F606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 16:58:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8700F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cFuYqp8j
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so5369485e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 08:58:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797181102; x=1797785902; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aGCaC4CfoCRVut+B9R6u2/GiC5jR6hLXsfKWovWfKhQ=;
        b=cFuYqp8jVTBGcjRgdul8JpitFOKmPP/PloPo0fTGz1wW0gVoV3orzn5fgU5eZHcm2o
         zDJ6S2KnmLKvwq1E/K+lpluX04URspi+7t71+LVLzUrFRKWbOX+oZ9J3AkT9U/qb6ptg
         svYSBbAvI4STqNV62yrKTDDhsKYZ1SenaU8TXybBlcgx9AAKg1k+/eyuRRV/JVdH/mq3
         B3VA+IFzqS8ts2FIGJpm8LmMr5Cd2VbBjtyXqgKd+Ng73uLZzD8T/ERun88yFKMF4k7P
         wYl/w1NFHMdNVwcIuhhRApUjiVBDcpLkMPCotJJlheWQPCSOuDuFzpkWovtA7vkyFtV0
         GLvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797181102; x=1797785902;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aGCaC4CfoCRVut+B9R6u2/GiC5jR6hLXsfKWovWfKhQ=;
        b=1BwzsEyct0dswwaAW+6iB16A/D+NZl6e/Uf04trFg6cWkBPoD2tYwSmkPxYBnEvAue
         T5hhnQMt5rI/Rq4CHI3esioBSdmHZg3Zu0rFbqoh2qZPEHKT+kvTeyXJOee8UigkYXew
         pcBe54rH3I8kHqrIhgj3rUza2qKQW7RYMsHEcRMFCRvMJIvaf9aQbFc1TfDovW1ARRna
         YdpLBnumYy2ByyHZfIgDOxRZ1188Vh+PaAVdYzUv5ftHMvsXSk7zw4CncGZLPDg6a5C0
         J2jbg4cb/r1E4S8MOHhOepkc6W+Pd9SCJpkOYrfSVuCpJthAsTvnOv45KIJCJ2M/m9U1
         z+bg==
X-Forwarded-Encrypted: i=1; AL+hErFSR93c6FxdMjTkWVExdC7fNnV78ZO6qBR+qo0FxHSCZLsEhtzCsaYTkUFKpIeoiA/E2YhvX6g9+LVp8ns=@vger.kernel.org
X-Gm-Message-State: APuU4Z/XaI7IduCzOrE7eul/+Lr3hdJvFDQOCgYmyukNYtvUu55g9j7D
	Vkrq9klc7/unbV0dl3Kz7tTyHbuRhrZAtH40V/+A+T9pbfUbRKjq/yuh
X-Gm-Gg: AZFdTZc4PXB5fbjycOz0Dk3ZZAy5xQ9CFnplgIFRnodSxh+VrnRqEKV8F33zlK67KmT
	Sb2WGmwg9L1Jl6dXTKyLI2S3h5/F/ASL7vDeB5ogPbfBGNYv9lvoNmv7QNJKmYGGXJ82MihmWyb
	UcXKo+TRelZ8/GMVH50HH6nXPRGSsM1prsrWjtf/Ypq50kh37kQyB15DmOXWsSBW31OytnESQ9G
	ypBQEM78e/zfqsxYwU7uS45eScowdmYdrWLD+dn4suSqoc788lfuHkLLy/57aSW+ytPeiDOffsp
	tcnIFuP/LW83TccFrTX6RYzEYb5FMd36FUZETdocYjgoYQQnoAZ+tpn8Wpey75MjtIcAWXFhp3B
	j3BGZnG1TCGvJX/cTEsSESU5e47deoZLg/iU/+kbYdr0Qc3xBsCiWdHdAklTNnsMB4pPyzLfJjR
	Q0cQRotlUoR/sZOcobxX59B7ohWZ37oe7nJR3cReoVFxULsjFvEzfp49aVmc5CF0ADDAvmfqAoa
	WiNAp03skAgGVk+4dSU620W+sQTC72+m2iA4pNVV1Edtq9pn/SeKcs6SrJPXux1rwikGuJE17co
	65WquhPCPlT3s7kKZ6GhLvEoxvs=
X-Received: by 2002:a05:600c:3488:b0:4bc:3509:a3b8 with SMTP id 5b1f17b1804b1-4bc368bb5e0mr64529765e9.22.1797181101769;
        Sun, 13 Dec 2026 08:58:21 -0800 (PST)
Received: from fedora ([2a0e:424:1894:0:1f95:4ca9:4558:4644])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28aebf83sm192797585e9.4.2026.12.13.08.58.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 08:58:21 -0800 (PST)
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
Subject: [PATCH v4 0/2] bitmap: add bitmap_empty_from() and bitmap_full_from()
Date: Sun, 13 Dec 2026 17:58:16 +0100
Message-ID: <20261213165818.8642-1-alessiomaroni0@gmail.com>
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

Add bitmap_empty_from() and bitmap_full_from() helpers to <linux/bitmap.h>
to check whether all bits in a specified range are clear or set.

Add selftests for the new helpers in lib/test_bitmap.c and use them in
virtio-mem to simplify subblock state checks.

Changes since v2:
- Rename the helpers to bitmap_empty_from() and bitmap_full_from(),
  following the naming feedback from Yury Norov.
- Use an explicit [start, end) range.
- Extend test coverage with boundary cases and an independent per-bit oracle.
- Update virtio-mem to use the new helpers.

Testing:
- make W=1 lib/test_bitmap.o
- make W=1 drivers/virtio/virtio_mem.o
- QEMU with CONFIG_TEST_BITMAP=y: all 457889 tests passed.

Alessio Maroni (2):
  bitmap: add bitmap_empty_from() and bitmap_full_from()
  virtio-mem: use bitmap_empty_from() and bitmap_full_from()

 drivers/virtio/virtio_mem.c | 11 +----
 include/linux/bitmap.h      | 51 ++++++++++++++++++++
 lib/test_bitmap.c           | 92 +++++++++++++++++++++++++++++++++++++
 3 files changed, 145 insertions(+), 9 deletions(-)

-- 
2.56.1

