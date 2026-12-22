Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797963419;
	b=TJfxyMOl9zXsJN5YRWOsE1zhH9Z1H3RSUq5zVLq3jgODpmnxnEgwZcC+RFW8MuIf41Z5
	 e1Zg1RWpxkjaYFcCIoKzgH7VOiVfq45qXJ6l5YgncuzelvuxhupC6nDMPQ8h7Cm6t3Vav
	 JJ8XNRurCEFc8f4YQq1RmsFjzPV/6AdMz2Ss7Vp5ivghB/+KqqUYykQQz5faj+tf0tZOm
	 HGC0tra2+kw35vfdy9lC5b/T1rBMwIxY3XgnQHMZrYUZsDVUmFVmXYMlj0u4Il4ZE2RV6
	 dWfbqwPMchicR1IlavUNIUtwTKf1i0mjWDEIcCVDE/C/TscH3iTsvQd6DGfzzBLdUww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797963419;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=x0dTkdF54JFlH+WUw7FQzBEmn5DlNqq5RbTVTfCICME=;
	b=jFGiCrjzXW7SK8BF89eGFhWShAXG1uUbTZZPlghwkbmE4IyLEI37GXot4XsvBQCgH6Cn
	 1vJcZpwaJEKXs12hFX01fbp6qocCR/p8nKvrmlx/vMThYoCVy0sfbRhSkkM3uUH/YCwv8
	 /2rPesgaW6unZsz6P6wFmUec54yyQowH+MBrNZ8JgJ8ljFPsiCBeXWiruhewb2JaXyulI
	 IPgxp6Zh+wcIuNnc8Rj+A4XqD5TWSCh+03ss/CtFTFxsKjweq9CGB9E3pD162YyfFVR2Y
	 cD42niHdAssxBM0YaUbIEgqVavH+QYDLI2gfjrMg4GwRCmv3xqk5E35zBK0fimNpvow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=inIgHgYi;
	arc=none smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03C28606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 18:16:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03C28606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=inIgHgYi
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-924997ab502so8367666d6.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:16:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797963418; x=1798568218; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=x0dTkdF54JFlH+WUw7FQzBEmn5DlNqq5RbTVTfCICME=;
        b=inIgHgYicyYH/Dbn0vx3UKMCZlfctVq7bMiSSfQ/PsF2teV3CacP7XDXq5PDFyBwBI
         Ckp7hjfbj1dDJKv8dtu7dD3kcrZ6BYZ/lQHm6Rqirr30+75DdVsfL9t0FhMIAWX1ne2h
         z1+S7Z0YChq611TUzmf6cUZaHP+z8FTFpxHui6mFWQfyNFcN/pNjwvPuv706Y/rDqjGk
         LBv1dNmoJqdy+3fBaT+mdD0PcCkTVhP2aw243WRhF2XAV6Pt+eaJ7sACqJQIxnI6N30q
         AgKPZ7oaS3Gggwtca+8OOTtoyQnGlm4fKbnOGCPYoLDLmVQ8dR/lOto5gYxOeTeFGsD4
         TCbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797963418; x=1798568218;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x0dTkdF54JFlH+WUw7FQzBEmn5DlNqq5RbTVTfCICME=;
        b=t2lGA0w28Xjge+0wbXEwp/ZRrkB4vBiDF21q8G3A5JMVOwTkuqv0PdouRBoHeWvlvr
         goocdL21BlY2iitz0mZG53QpZwPy7X0l+QpMLATOIuqndEvxnTaaVbyGRWVJpQVgIJk7
         nkFOi1Tq1K7xJ9+yt2jWsFKpbhROzEb1Sxw0KpzJRYh7PP5QqEdZPs02U9KArZbKZeTV
         wMQeuJx+hQqIAUlycci0ZT6qbKriPLfupT1g0dWYtTVjyHsfwkrCQV8KJPVUevN69c7C
         kSoxZYEGM8iZ7mSjw9ovBYwg7i5W+OwA1yUPdXpHlKcia3FU/kjlruqkyG8TfVhKhRQ6
         kydQ==
X-Forwarded-Encrypted: i=1; AL+hErGsrFlbFHOSsX9cKNNL/P92oug/5PGaIi/cn5A8A03ig9z9xJ7bGrd8DPekitgfv1fsNUgYFrBUQHVVplA=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0HWPykJkLcFBFBkSMXDhKeFIqfitG26dIL3xkhUKoWMBMre72
	8ssJITKzWhiyloLI1QpXplHJgrgkYS96ecYQDZO/ObNBCvtLzAv5uAxj
X-Gm-Gg: AZFdTZe4U9SqHhZh4wE5bgezbPUTc8rHOEJL6+Kv4ddqeJCJz5t/TcYiOIbvYnG8CmA
	IeHiFULlxwuN+MPQ42h4AnFS5fosHKXIzcQJZiYgV+bSI6QUHDPGqJoB14BvCorZD2TkOMdVh1P
	oFsNgiLekwT3QWEpY80WvVhVA8fORs//kwtkWDmDxwDPz4O8eM3dcZSOtsNgq1EsIKo7tmb7mSR
	zIyHmFSWQ6kgtUvABRDJh6KyeZL6TzW2i50HDDxJq2VE+LM0izM7mUKAi6r4W+SjxzXvmwNWCl2
	8OEGDX7bVCSLx8eS82+tTcd60rdkBtFkzgwQPHcRJjIjbABc5YjW7MW2TIfVv2uwWwpUoaMm9BB
	LHTvTRRM+n5avJLoblexDEDyFGIyX4lNegaAVhHVErDlS9QkF8y4+1z1t3hc7tGrxYDfx+ozbRs
	Hjm5w/oad2dhhcKLmsTqiGy0sfNzwAC13NGgv5FPRqSXjf3dRGeEz6Wv2CfkpgL4YHBZ4mToLw2
	h7woP0/in5DUWzKgpeVkX1B2xyRI/vetoDlYKR0VamOpPO/orxPT2f7hbTxcRfgm+rug2y/NgWP
	T/DwJKFGDOVsIDpuDhAh5hj1udO4egGGXNH49V0p6Ad7TGbMkCEeRsnML4kcGTL3EtaQpk1lm37
	oNbb6ltcwTIGmJ21p/lk126vkZf0=
X-Received: by 2002:a05:6214:8414:b0:926:4f50:184c with SMTP id 6a1803df08f44-9264f501898mr5567156d6.25.1797963417927;
        Tue, 22 Dec 2026 10:16:57 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246eb40b69sm86725296d6.0.2026.12.22.10.16.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 10:16:57 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Pavel Begunkov <asml.silence@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>,
	io-uring@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/2] io_uring: prevent mmap offset collisions for large zcrx and pbuf ids
Date: Tue, 22 Dec 2026 21:16:53 +0300
Message-ID: <20261222181655.5280-1-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Both fixes keep the existing offset format and cap the IDs instead of
widening the encoding around IORING_OFF_MMAP_MASK:

- zcrx: every zcrx id is capped at IORING_ZCRX_MMAP_MAX_ID (2047), the
  largest id in the contiguous range whose offset fits the 11 bits below
  IORING_OFF_MMAP_MASK.
- pbuf: IOU_PBUF_RING_MMAP registrations are rejected when bgid exceeds
  IORING_OFF_PBUF_MAX_BGID (2047).  User-backed pbuf rings do not use the
  kernel mmap offset and keep the 16-bit bgid range.

Changes in v3:
- Simplify the zcrx cap: apply IORING_ZCRX_MMAP_MAX_ID unconditionally to
  all zcrx allocations and drop io_region_is_user_provided() (Pavel
  Begunkov).
- pbuf patch unchanged.

Changes in v2:
- Bound kernel-allocated zcrx IDs, imported kernel-backed zcrx regions and
  IOU_PBUF_RING_MMAP bgids to the legacy 11-bit range instead of widening
  the mmap offset encoding (following Jens Axboe's review).

Compatibility:
- Existing zcrx IDs 0..2047 keep their offsets; all zcrx registrations and
  imports fail cleanly once the next ID would exceed 2047.
- pbuf bgid 2048..32767 fail registration with -EINVAL instead of
  succeeding and failing later in mmap(); bgid 32768..34815 are rejected
  instead of potentially aliasing a lower ring (when that lower ring
  exists), and 34816..65535 now fail at registration with -EINVAL instead
  of later in mmap().
- User-backed pbuf rings are unaffected; user-backed zcrx regions are now
  also limited to 2047.

Link: https://lore.kernel.org/all/20261218181023.118-1-ndokutovich@gmail.com/
Link: https://lore.kernel.org/all/20261220172759.35316-1-ndokutovich@gmail.com/

The collisions were reproduced with raw io_uring probes on x86-64 before
the fix.

Nikolai Dokutovich (2):
  io_uring/zcrx: fix mmap offset collision for large ifq ids
  io_uring/kbuf: fix mmap offset collision for large pbuf bgids

 include/uapi/linux/io_uring.h | 3 ++-
 io_uring/kbuf.c               | 3 +++
 io_uring/memmap.h             | 7 +++++++
 io_uring/zcrx.c               | 6 ++++--
 4 files changed, 16 insertions(+), 3 deletions(-)


base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0

