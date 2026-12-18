Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617427;
	b=n6Hp3ZdYgBAtogs9XGrqlQe6GXKWz0K2YB9J6dHGsW3H/7i0rS5LSnBVqk+jGC9u2OsE
	 No1v9XvX5at7Yd/ngIsi/DJSjoeoq7fDEaDLVzYb3OSa6VyXeCtymlAp+u9/UhP64S/z7
	 NE5KfRa8XBetn88K2JNA8hE5Eg+GWqS7Jdw3RvIoGgNDiJeoNUxIPLeEeccBMY6VPDTFS
	 ipIB2RC9qwWfX7WU11jlJwczeAr0VPcUkYi+iTGXl52hlVZ6E8baxL8aO0cOsHcsyFuEm
	 9I+Etu/75vss0gvUD+s8mz3KhvpbrOiMJYNU8tT8HgOiaqXOSVK3a+Jt6xUnm4vn81A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617427;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jzrBBojmxcV8uTvhKMI8CXDyUJLe9t+cWiN154CrGxk=;
	b=Ci+oG1U/arrH44aM+ycKywyBsBkAn+EACdCjZq4apuo6i5Q2Sybn4MgbxtL4RXePnGIF
	 /pnEIshAirSEiStzVtyFPY7R9jVyW9Rbiz0wuraUmmEh77+GsXvMOrSvS+w3B4u39s7oz
	 b3zT2m/0RfqyIbmy+mtePWPcxwcNp6lp4kxDeJpvtvdR4ia+JqxLFNy1x7Gz9lPBn/bHf
	 rvV9iPZU5Qf0p7UhEXmoQUDJg4lkq5VN2e/j0+yo9l2GxnkcsGiQoeFY+giiXUjFgQedZ
	 msj9bKlFuGib0bgdpNI74M/w/LyDoPOda6N1WmBe7eOvAx3pndHQpHphWtMNhG+Dvrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IzQ2cLk8;
	arc=none smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72133606A681
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 18:10:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72133606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IzQ2cLk8
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-92134c4592dso21257806d6.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:10:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797617426; x=1798222226; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jzrBBojmxcV8uTvhKMI8CXDyUJLe9t+cWiN154CrGxk=;
        b=IzQ2cLk8rhwuSNy9aimMxEKpF+2VTIqfz3s5zNvjrcRzJCSrCJrroA5yJeEjlEQGtB
         ET2DvSz4VIBFmSu0iqfUEKtfyNLF7JbeI7hyYLgCT3jRCo0fdVPoOKmEeSq3dHz5a19S
         Au8WHudBN0mtAwhS9EwnrbVZPjVYHYDneh0yOOCNH94rR7Laf1OUGKi8LTCpdE3Narqt
         FVUW9+2CZEdEfPgraDYDUFao0pFFU/gVnZSkkVyd1I+RdRNPgwHg6dbqFtkpsBKGS/lR
         wBQx53VZQ5qwq9tokHkgkbutbW2iJ1FxG/GJAVlaAcmJUTksKpVsJBu8BuMjMEyWzp2U
         KRTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617426; x=1798222226;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jzrBBojmxcV8uTvhKMI8CXDyUJLe9t+cWiN154CrGxk=;
        b=E8VwlSW+eq34Zwxx8l60leP8uegDUzheW0LzdSRA4w+7g3S5rXPCJP1H/FTL/0hFIF
         XdIGdeF8/Qt5qu2UMoiOOc3OfvcMNpU18tsTUQfQmntrMtk2Guj9QobCUBh+7V6pbuwi
         fzhLlNrdQAfGzJFlVp2K8lTWUqgX6omx24BbA1pnoRE+/9BuNpafISTWK9Il4nhO3RKk
         Q3XwTibjEU73OtV2AJmcueRP1SgnwrYAoePrm8OszKtPCyiDHkZDfji/CWIArFNSsFF0
         TZcFwz+3SRLAZPrWiaQuHtos7RLWK+fdAinnOwuBa3p/uMu8D6zvkXQ7DGSigWTMZSih
         CoOg==
X-Forwarded-Encrypted: i=1; AL+hErEb6xtVFwhomRAGwntBsvTwFB6A9reg2vbg/z+TtbxpzU7v44z0rVPSxkktrvJNhZIFtySfpCfQuISMMjA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFR8G5okn++jaDLXAx8FtFtsQkGrdnTxey5+vZHF27+7fvMoDPW
	VRi68ssWR6ydXwvBjagCLrN57idxK6uJ3yEbNqkLOq7/J1lvsA6U1zki
X-Gm-Gg: AZFdTZdf5Hv56Fp0wZniaeexeXAQ4OsVWagpLSSD/BLN2focQ73GyZRh1WLeMhKQ2sT
	4soRsVXl6Ec2S6w2fekcW0Cv5lVKNbjzBpZu6r0eK3jHeV4TaBL908DEjUpJKdHnCJO9VBvga36
	Uiv4JlkE1gF2+BoczSK6unn5O9GO33B/Xxqd2Z+pIGkphEuelhqSIal4FZSyLiqK4V4kyX9Umbi
	w+H/uwBYzn/U+0ysuM/sf2nmNRUNhZRUYjb2YxZ35KyL9h3G/BRZ9d6kPFZRg0NBoDeeWWY2kjU
	2z8zFy0ESH/Fx+J0colFEzRyFIrmC4r63rwtgmBM2pWvuHj8iUIXMeeWUc8T3mHlE0q3EO16Cip
	fNF5OWBGwpqKXUkmp2n1k58u1gjAfwN3JvpJKJonv5rmyiTIZ4qmh5L7tnvKSFuWGrrDIDomayS
	ui9zQ2JxL6qCCZKhVV9D+Xy5vDVM2lZkT9NoridHGyXUaOD3l/SzM6HCNxR+nnfgw9Kui2opnks
	ZbGOJDltRzUK5nV7CkiN8jCSTQKOma/C79HubloERnDuZnc7x1BESnT2Ql9cERAON3L8lP/5ZOA
	jw6+psHYYGVJFTYTWtBjkVRhD4LOtx+XPIxflAA61wmxqdivQbTXgEvhEeesGT1pRkBe6QVDz+2
	iKvAHMIOJstErI1efcmrZ4+humm4=
X-Received: by 2002:a05:6214:5683:b0:924:5b4e:7124 with SMTP id 6a1803df08f44-9245b4e74cbmr85512356d6.39.1797617426289;
        Fri, 18 Dec 2026 10:10:26 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357fd3c9sm74762716d6.22.2026.12.18.10.10.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:10:25 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Pavel Begunkov <asml.silence@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>,
	io-uring@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] io_uring: fix mmap offset collisions for large zcrx and pbuf ids
Date: Fri, 18 Dec 2026 21:10:21 +0300
Message-ID: <20261218181023.118-1-ndokutovich@gmail.com>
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

The two patches fix mmap offset encoding and decoding for large zcrx ifq
IDs and provided-buffer bgids.  Both ID fields start at bit 16 and
overlap the region-type bits in IORING_OFF_MMAP_MASK: mmap() of the zcrx
offset returned by the kernel fails with -EINVAL (and some larger IDs
decode as another region type), while for pbuf some bgids fail mmap()
and others alias a lower ring.

Patch 1 preserves the existing zcrx offsets for IDs 0..2047 and moves
the upper bits above bit 31, leaving bit 31 free for PBUF_RING.  For
kernel-allocated refill regions on native 32-bit kernels, IDs are capped
to the legacy range because the mmap_offset handoff is unsigned long on
32-bit; compat rings on 64-bit kernels are capped at 0x7fffff, the
largest ID whose encoded byte offset fits a 32-bit page offset in
mmap2(); user regions and imports keep the full ID range.  Patch 2
depends on patch 1 and decodes PBUF_RING directly from bit 31 plus 15
bgid bits, rejecting IOU_PBUF_RING_MMAP bgids that cannot be represented.

Compatibility:
- zcrx IDs 0..2047 keep their existing mmap offsets.
- pbuf bgids 2048..32767 now map instead of failing or aliasing a lower
  ring; IOU_PBUF_RING_MMAP registrations with bgid > 32767 now fail with
  -EINVAL instead of aliasing, while userspace-backed rings are not
  restricted.
- On native 32-bit kernels, kernel-allocated zcrx refill-region IDs stop
  at 2047; on compat rings on 64-bit kernels they stop at 0x7fffff.
  Registration beyond those limits fails cleanly instead of handing out
  a truncated offset.  User regions and imports keep the full ID range.

Tested on x86-64 under KASAN on the final series build with raw io_uring
probes; native 32-bit and compat ID caps were not runtime-tested and
follow from the unsigned long mmap_offset handoff and the 32-bit mmap2
page-offset bound:
- zcrx IDs 2048/2049 failed mmap() before the fix and map at
  0x130000000/0x130010000 after it.
- pbuf bgid 2048/32767 failed mmap() and bgid 32768 aliased bgid 0
  before the fix; after it 2048/32767 map and bgid 32768 registration is
  rejected.

The series applies cleanly on the stated base and checkpatch --strict is
clean on both patches.

Nikolai Dokutovich (2):
  io_uring/zcrx: fix mmap offset collision for large ifq ids
  io_uring/kbuf: fix mmap offset decoding for large pbuf bgids

 include/uapi/linux/io_uring.h |  3 ++-
 io_uring/kbuf.c               |  3 +++
 io_uring/memmap.c             | 31 +++++++++++++++++++++++++------
 io_uring/memmap.h             | 10 ++++++++++
 io_uring/zcrx.c               | 22 ++++++++++++++++++++--
 5 files changed, 60 insertions(+), 9 deletions(-)


base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
--
2.43.0

