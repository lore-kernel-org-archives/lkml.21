Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797787683;
	b=w+DbGNHPoqxPasFX35rO43iKUZsqOTMv3nCQezlw5wuV5XzsmqMdsTVAkix1/qdVYCnD
	 zDseo90yX5fjY3BUG3o1YiJN+AEgfPGjXWQjmMCEzsVxM70M8aolyQPBHS+wm/1yD0dN8
	 MgRD7d4BkiKxE2GdfQ8sI4f192scbbbFAPu54QtTrC/cuABFSGz6gecImIOcDNdmFNAi9
	 obJ7jdCRNp5IuDYtrnkU01fBoc/Vvu3GDNUmftIFGpSNhZnTXTuwZKSLkjYDvCP2M8yrg
	 rGyVXN2NpagO6d0zY2c4cTSWrw4Qiw+QFqusCtOriZDt925/DNRhpeQxBvoZEZemJUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797787683;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HvsPHq5WyEbkHegRGgrfIB4LyrhbU437E6fD5W0oinA=;
	b=eCpZzLsZ5zne64RUdvCLTNQ0tPMM8Ru8tk4uojHZMUsyqNWu/fUpryivJih7216neO/b
	 g0TyN3I01sWc3hBfbx6fDrl97sX05RxM7DwdBdRnMCIV1JqYnyhJQg9Oe/MKULriQel23
	 j5YgQ3XAaC56a4ukKIWhqDs2HAdrTuhKhK8IYFb6o5xBCg6q6J5ATLPcQCCPb9+TbOEAf
	 RN5lLb68Peno/5ac46XPje2NkHEUf1RNI7nJND41Tyou4Z9YFHg7hNIVfexkL0H5D/pGp
	 UhF1261iWAe25jzUOQDQQu73OPFUEBjgR6f+27+JgUjJWDBqJVM3z5xYW+Vyw5KqqEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HUXE5Wui;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FEAA606A332
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 17:28:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FEAA606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HUXE5Wui
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-94c71ef500aso268063485a.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 09:28:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797787682; x=1798392482; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HvsPHq5WyEbkHegRGgrfIB4LyrhbU437E6fD5W0oinA=;
        b=HUXE5Wuiiocwmpuv/VRNHKQ750bdCWugydwtQ6goVWqcTs8aKgyBohZm4a6Cd7btbv
         5pUqIA87C0JFiRGJP8GYZswtmu42VJg+K/B1rdI5maGYtbZCRjyq+xPzpAUjGMODEBUD
         KDN2VwOfAzz1jabKwWE+aSQFIX5rAiWFusYS3S9+LXXg5ZN+DjEkGHX3ZMZtqf31yvVx
         qE7hWop/PHYkvubJ6W7mG6Ln44O5XgQfazeeUZky6xrW02BPW8WtvL6DrZLnMYXkg6Gz
         dNVwueVlATtcJWflUma+Ht1pVJTlTPLFmDVWDgx+k3K/UMgX33Bj9M0/c9Z3rNjcFSiB
         Un8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797787682; x=1798392482;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HvsPHq5WyEbkHegRGgrfIB4LyrhbU437E6fD5W0oinA=;
        b=h6Vmdi4+N1S9HpT9Kjil805ptoNahlDGXxgdkGGZ6TiwFDMEkVZaiMJiOOBneXLcew
         HfJwfIKoPTJdLknlGRGnk5cBxZyeGi2yszVKWG4nDhPHarvktQEXO3ZRX9bnvzmj/Z14
         OPZIlHgdwHx/+rugkpstc10X4RMhs+oSqTPaSIPBSfqzI+Pjgy+UxIrD2P4bz9RHMgSX
         nFyx/pRMb/CbF9eAUkUjU44lLiQG2qJFAW4bPTegW7XgVn6Wfpy4LscVFRb6UZWY1xww
         H+fOuhaEHWiRrgrDkecXG0S4fi0tIT0WbQAY71/CSfmFCkbpxBny+YhImQqdD2xWaeDB
         k6CQ==
X-Forwarded-Encrypted: i=1; AL+hErG3IKKn3W/2G4h9/vtdd2jMJcGnkSkZv0qBsmRkp72cyqULScd4XtOO0Wjy7fyQzqCDg3uyJveGYSoMjn8=@vger.kernel.org
X-Gm-Message-State: AB4q+uETvkEObgtb3Z5SznYc9/QEwKnEZXXYTY79C7Ztu3dIAV0wIBKu
	Q6J2Cq1QNHiBAvwuMNNi213NGnGC/FE7xXSkDsL5HVrLZ7dgKsm5iOmh
X-Gm-Gg: AZFdTZeJidPUceIDT3gPnab0Vk9Glpy4C1qCybANooMcZB4Sn6zOLOGFDKpp9BMj29Y
	JiTQPyBdHJROFpdMKldsrfYByjdR9acz2J5MKHGPkwHumdjwKaedOZ0kKymPmfZf0yqDdmXvsoc
	vnrsJ0RR2EWIMx3jVjpu+xpcaTUGl83d2VTr1qBbJkZcM8kZDSauJDropwRjS4nx5M5+CBz7bc3
	XqF2nYg2gnS8kquZTuPzR3v+ULOHKFnXfVfAQsW7PakfajIeFZ7ShhVi2j4r9QGGtGuVi5QsUzS
	QgOaiYAqmHSuKl2LNH55gq49FW0uOf6Gmbspgq5das2vcBxIgkSlzw9uF0YPc7di3kXndZzZhhD
	83pCBOseUIk8fhEnYVdVpwIDlvaspRpYoR2dvZ51L8Pd0N2as6Yj+s4xL0OhyEStoAUd+ni857m
	BJmfKMG5i5wfBb5CG8v06YSa+3ziOy2Py9cpJdmIKoO8uvWqnJIfZvcwP0NvDJqilBTiR9OF6ml
	Qglr5kVjqOJ0Q5TzCDhyHc/qYBErK3Ylr5+PvesV73znCyzbwUj6whXx0y2JSEZUendkSvkclIy
	4mP9aZR1v1bqo5ZAlEJKVAUjc530rvxhHmt6JVQX3qtpHLK0D4f53kH6nmvtxMf1KsB+DNBlyQL
	EyPPcOMEMFlSDrEBhk0xwZXyu3w==
X-Received: by 2002:a05:620a:294d:b0:94e:c429:1f15 with SMTP id af79cd13be357-951d9cb3e1cmr853955785a.2.1797787682252;
        Sun, 20 Dec 2026 09:28:02 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-952b4454d0fsm260890685a.22.2026.12.20.09.28.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:28:01 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Pavel Begunkov <asml.silence@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>,
	io-uring@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] io_uring: prevent mmap offset collisions for large zcrx and pbuf ids
Date: Sun, 20 Dec 2026 20:27:57 +0300
Message-ID: <20261220172759.35316-1-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218181023.118-1-ndokutovich@gmail.com>
References: <20261218181023.118-1-ndokutovich@gmail.com>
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

The two patches fix mmap offset collisions for large zcrx ifq IDs and
provided-buffer bgids.  Both ID fields start at bit 16 and overlap the
region-type bits in IORING_OFF_MMAP_MASK: mmap() of the zcrx offset
returned by the kernel fails with -EINVAL (and some larger IDs decode as
another region type), while for pbuf some bgids fail mmap() and others
alias a lower ring.

Both fixes keep the existing offset format and cap only the IDs that need
a kernel-provided mmap offset, rather than widening the encoding around
IORING_OFF_MMAP_MASK:

- zcrx: kernel-allocated refill regions, including imported kernel-backed
  regions, are capped at IORING_ZCRX_MMAP_MAX_ID (2047), the largest id
  whose offset fits the 11 bits below IORING_OFF_MMAP_MASK.  User-backed
  regions (IORING_MEM_REGION_TYPE_USER) are pinned user memory and never
  mmap through io_uring, so they keep the full 31-bit range.
- pbuf: IOU_PBUF_RING_MMAP registrations are rejected when bgid exceeds
  IORING_OFF_PBUF_MAX_BGID (2047).  User-backed pbuf rings do not use the
  kernel mmap offset and keep the 16-bit bgid range.

Changes in v2:
- Bound kernel-allocated zcrx IDs, imported kernel-backed zcrx regions and
  IOU_PBUF_RING_MMAP bgids to the legacy 11-bit range instead of widening
  the mmap offset encoding (following Jens Axboe's review).

Compatibility:
- Existing zcrx IDs 0..2047 keep their offsets; kernel-allocated
  registrations and kernel-backed imports fail cleanly once the next ID
  would collide.
- pbuf bgid 2048..32767 fail registration with -EINVAL instead of
  succeeding and failing later in mmap(); bgid 32768..34815 are rejected
  instead of aliasing a lower ring, and 34816..65535 now fail at
  registration with -EINVAL instead of later in mmap().
- User-backed zcrx and pbuf regions are unaffected.

The collisions were reproduced with raw io_uring probes on x86-64 before
the fix; both patches are checkpatch --strict clean and the modified
objects build for i386 and x86_64.

Nikolai Dokutovich (2):
  io_uring/zcrx: fix mmap offset collision for large ifq ids
  io_uring/kbuf: fix mmap offset collision for large pbuf bgids

 include/uapi/linux/io_uring.h |  3 ++-
 io_uring/kbuf.c               |  3 +++
 io_uring/memmap.c             |  5 +++++
 io_uring/memmap.h             |  8 ++++++++
 io_uring/zcrx.c               | 15 +++++++++++++--
 5 files changed, 31 insertions(+), 3 deletions(-)

base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0

