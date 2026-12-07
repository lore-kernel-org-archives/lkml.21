Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796610089;
	b=EvA36oSvhYaNswkUkRGryVlNuShXGVgi6v65p2Gm1PSkrD8HQCjvlzXgteh6a7Bh0FFL
	 JmX2NimtH/z4gcfYuT5V0H2X8qGJ3vLYMFgR1tDI/TWIBZukCTc2Drloj/8WnouB0H2YV
	 OnWLYL+NU+pok4tgHWfNleEfTChTElPCv/7cN0ZM0w6xLSEENtg/cR+BQhBFKSiGP4j1Q
	 w2leCwtYz3gAAGki9cp52CozRAefQVY6Jg4sZO6PrY+vEEDQeJRSfsZcK0QegMJZem9PY
	 2KkJrPqnJnxG4Tgys2JBkb0HdNzcjDWabgk3UsBVleq+DTseA465ja3tLTWCJTAqT7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796610089;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=DnBbpN3wCqzh7l/vZQeP/bHv9hWRyfbULltuzwoVKBk=;
	b=T4H6ybRq62RYjqO7YaL1RNhkTHBLvDqpQfysmvZ13+jP6aNHQOqjhKmhv59fihA/Xz5e
	 U8MoMvHRcP+EgbwUXH0C7d7ERwBror4brhDaCwf44zIYe/NufSqsKqdSqP3apzGjjvPnC
	 inu9dZEVrewmeXkaP7UeozCEs1wHDnI8oDEXkLq4jpQex/u0qU+4re+u/yvSQgkMUQR4/
	 h7qmV/lCw3eQcgYPU+m/cHXz5MGK8BOuEK4COORm6Pb+bWMHxKK/koeR2Bf1OJS9TP5R/
	 7tg2CXwVZXG1c+9AYK5VusRkI25RV3tfxDuTiwRSXFCg7aGZVQpQFBd8vTH7NQ7qLqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=NpqjcP1X;
	arc=none smtp.remote-ip=74.125.224.129
Received: from mail-yx2-f1.google.com (mail-yx2-f1.google.com [74.125.224.129])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3651A606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 02:21:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3651A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=NpqjcP1X
Received: by mail-yx2-f1.google.com with SMTP id 00721157ae682-8b70fa0f163so1555947b3.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 18:21:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796610087; x=1797214887; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DnBbpN3wCqzh7l/vZQeP/bHv9hWRyfbULltuzwoVKBk=;
        b=NpqjcP1XaeltZWaqd3Fnjxh+ysi/yR2548tA3fhMRF6mH10/eotQixTaDWclucMyZU
         AAKF6wl/JL2wgxriyUZburoVfMbU8CCRnSdkbqOF6p9yeIbfTeC2sAq4RnWxpILRDQzu
         8WB9KlTRM9ZFpLZ2heM4s3In4hbN2EnN2KMds=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796610087; x=1797214887;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DnBbpN3wCqzh7l/vZQeP/bHv9hWRyfbULltuzwoVKBk=;
        b=msTjVdWTaTIxVXudpWczVDrVvIjiJ2o/sZSof3uzrkXO5GVI86opnHLHk3G33jPw2A
         naYK8ZByFu3hhl55s+FC7Dv1hRBufLY/3olKxtZ+RHEuYsBanuPc4DVz425buJ74pEzw
         OG11HKzznYAjgLFvrGzJefZ+EvrmOxfWDioU3llkp38dJKwRI71Z0k6FJ3CFdEcxuPoZ
         4/Du00MT+lwMlhrSXnM7ly/kUPHlpLcT+eXvM7jFWYJ1Fgbg3yh13czcog4EMCDD4hWt
         irszofE5HFK2quFML+gwcPpG28bsc8RfVofIHjwzfzCSelnYdJUu2uJQ0cPAFJhAw7ks
         r8bQ==
X-Forwarded-Encrypted: i=1; AL+hErEXG1dcef618FrZF3VGPhuvOA1l+9FqNUuYaGyk8vqnRmpyYMvJwZ+Mt6Ke5H0iGq/M26+x4QIKoDbz13o=@vger.kernel.org
X-Gm-Message-State: AB4q+uELk4Mxtk2oKhPu1jHvB+MRU/oaHPmgk3BXHSEMhsvqQSpMOVlG
	EEMOO7XanBExLqvJ9VntoVzu9l7Yk3ozWb57s5i7/A7fTddTobfQYrMSD4EST+1ax04=
X-Gm-Gg: AZFdTZd3eaJ3mdFZNZoNHsAT/425qm+xz3JCVmgL6qULlWKMuh4/q1ScB5IbBPKX92u
	9/KR/zO9rQTgZ1IqaPThuFelAVzzoe5T5d7jVCE3jr/VQKsL/o4iLDQEaxfrl/kb2f85JKxL3aw
	p5qrjPD97m3qdqHD9qZ7EZYJfTmCNtCiRJkHXKE47zPjkzfRyeQK8r0oMo0b/XlDbTL3U78pOsA
	79UYu36jUD/g/+7x0kHj2VU4B021yPcLoJOerHPdPAkLVBKi4gPCTsheL13SzM1H2zv7laLxhFT
	RDuwxhynNnbwAjk55EUYGIwSPfaPozCHyOdYC4eB3zTma0BxSLPmpULRKy1/77pQT8Z7AMygNMp
	sHFc9NTrpPRL+o9KZOO3yFXjXccRH+OU4HHoxEltHy6vni0OMmvuNxf18BRJ0Ikm4LobPCKYQ5O
	GTTfYj8Yt4xQPDDsyDf892VcjkO6wSRp0lmqzNnuXbZRmEDhPykjBrOA/1+5ZUGArrh07YaCykx
	YVA4LAzJa9v5ZVPi8BuAlsIee6HeYghM5zHPzxVEyk0vM2/P9jfNPjAk75Cf13eC68+z1IZGAIi
	SnElJ6eyYuEHVXd43ee+VEKRmQxEwmJMOM0h1gG4BMZU84vQIA4fejkf3oaAa2wqaORMODtUxKq
	mkrXHdYN55PvOHbn1g2IbjK7yXRHmpXAk1NVjiaL7Q9bWxo5hNS5oJUwNilD1SqKdscWb2YUKBW
	YKJuEAfeIO2DDG02Izt6KQLUaAxpoixAiVQIQ5XSGkueOSZAGahA9iSPKRWBd//QIYyOT43DDJU
	c+9hTUfjzQZpigf5jcHnDA=
X-Received: by 2002:a05:690c:b9c:b0:8b3:5314:54ff with SMTP id 00721157ae682-8b660d480camr34975087b3.62.1796610087177;
        Sun, 06 Dec 2026 18:21:27 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660d769a3sm41191587b3.24.2026.12.06.18.21.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 18:21:25 -0800 (PST)
Date: Sun, 06 Dec 2026 18:21:22 -0800
Message-ID: <cover.1796609223.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v4 0/4] scsi: sd: Fix WRITE SAME(10) data corruption
To: "Martin K. Petersen" <mkp@kernel.org>,
    "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>
Cc: Christoph Hellwig <hch@lst.de>,
    linux-scsi@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com,
    sashiko-bot@kernel.org,
    Bart Van Assche <bvanassche@acm.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

With scsi_debug and 512-byte logical blocks, a 1 MiB discard at 2 TiB
succeeds, but it's the first MiB of the disk that gets discarded. This
happens because the starting LBA wraps to zero, because it doesn't fit
in WRITE SAME(10).

Write zeroes can also run out of bits for the block count. With 512-byte
blocks and a 0x20000-block WRITE SAME limit, a 64 MiB hole punch sends a
count of zero and leaves the whole range as it was. scsi_debug doesn't
unmap anything when the count is zero, but in SBC it is intended to imply
that every block from the LBA to the end of the disk should be unmapped
unless the device sets WSNZ.

Let's only use the WRITE SAME(10) modes when a 32-bit LBA can address
the whole disk, and keep the queue limits and the modes in step so that
requests fit in the count. A request that still doesn't fit is failed
instead of being truncated.

v4:

- Fold the discard patch into the write zeroes one, and retitle it
  (Christoph)
- Shorten the commit messages (Christoph)
- Move the limits lock change in max_write_same_blocks_store() to
  patch 2, which adds the check that needs it
- Move the comment in sd_can_use_ws10() next to the gendisk capacity
  check, and drop the comments about the limits lock in the two stores
  (Christoph)

v3:

- Update the unmap write zeroes limit in zeroing_mode_store(), and
  check and change the mode there under the limits lock with the queue
  frozen (Bart)
- Change max_write_same_blocks with the queue frozen as well (Bart)
- Set a grown capacity under the limits lock, so that a revalidate
  running at the same time can't leave the disk bigger than its modes
  can address (Sashiko, Bart)
- Fail requests that don't fit in WRITE SAME(10) in
  sd_setup_write_same10_cmnd(), for the ones that the modes and the
  limits can't stop (Bart)
- Drop the patch that disabled discard when the granularity is above
  the discard limit. That belongs in the block layer, and the new check
  stops the truncation in the meantime (Bart)
- Check the gendisk capacity as well in sd_can_use_ws10(), since
  sdkp->capacity is zero while a removable disk has no medium (Bart)
- Use U32_MAX in sd_can_use_ws10(), and fix the comment about the
  capacity in provisioning_mode_store() (Bart)

v2:

- Don't select or accept the WRITE SAME(10) modes when a 32-bit LBA
  can't address the whole disk, instead of checking each request
  (Christoph)
- Clear max_hw_wzeroes_unmap_sectors when the zeroing mode doesn't
  unmap, since the zeroing mode can now change on a resize
- Change the modes with the queue frozen, so that queued requests are
  not sent in a mode they were not sized for
- Disable discard when the granularity is above the discard limit,
  since the block layer doesn't split discards in that case

v3: https://lore.kernel.org/r/cover.1795967558.git.chris@chrisdown.name
v2: https://lore.kernel.org/r/cover.1795842371.git.chris@chrisdown.name
v1: https://lore.kernel.org/r/cover.1794069087.git.chris@chrisdown.name

Chris Down (4):
  scsi: sd: Fix stale max_hw_wzeroes_unmap_sectors after a mode change
  scsi: sd: Don't use WRITE SAME(10) on devices requiring 64-bit
    addressing
  scsi: sd: Fix WRITE SAME(10) count truncation and defer capacity
    growth
  scsi: sd: Fix truncation of WRITE SAME(10) requests that don't fit

 drivers/scsi/sd.c | 126 +++++++++++++++++++++++++++++++++++++++-------
 1 file changed, 108 insertions(+), 18 deletions(-)


base-commit: efd68f17acca65f581b9f2fa9ba50c8643ab544d
-- 
2.56.1

