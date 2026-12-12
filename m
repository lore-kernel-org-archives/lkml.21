Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797090506;
	b=CcV9C+mOnocogdZA6p8QlkIISU2liKPwacfhiu/Rsxok3YNJZIdlCT4yQsqpemzuQazb
	 YD1hMfZh0+9mg7+rFq4WuWpvi8ZE0RCu1h2ra9w8g5xAWNNNr9mhM1DhjeaEtukcAeokG
	 U77HvSAg7R7rFdDMRY8jGW3Nwz3UTvDzyGJYWSa7V4Iry9ZcZKem/OdJlvjzxlfGOFYGc
	 URD0Dm7j658skfgQMU4Z2zZbuV0jPEGRgAt+y0a4MfqlDQB2Rxdw5RwX4L63RgGt/Vmoy
	 Kxo4lL+GrZSzX4oJiF2/RdecIPawSDAVaGTooAQiI/jY5way4QaW2wQ7oxLafXxfcbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797090506;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xy9XCmVTuzInCuk1G2joAG84LPBWqb8ZaqT6139rfrc=;
	b=fWfNG69ciib1Ki21jzudSgMdK9GRnkoaie/qFLW9/Fhx6cMH/tyh5Ec5BJ+HkkeQIanN
	 mWGWNGBeLhfIYi0Pl1k3wQBdjylWAdDdW+FLfoekHJn0okGyyRt6lQgzK8zyLN/ZNZx/K
	 z4DMTFj25jKnstIAZpQmuErdf/3gtk/zvKkn5dPSi6ZgybunTy8gyxiUMt2vWxF3KLqi1
	 ZfsWFtN1k+wzP4FrIg0805GNKQZyxk36y40JmosW75w8FMgimZ7WF29mIIio4sFKz9Cjc
	 t9Fxz+pHH/zzBJQalqK9uLlQ63zUauHEMJGLQbXdC1JwePqO+6/mj9XWrtplmxX7d1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=txi1hnGj;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1DDF606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 15:48:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1DDF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=txi1hnGj
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f49818eafcso5561855ad.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 07:48:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797090505; x=1797695305; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xy9XCmVTuzInCuk1G2joAG84LPBWqb8ZaqT6139rfrc=;
        b=txi1hnGjlPZ5gSyYRDp/8RfbY/N1TZ522w9qz8j7OI3BrD7c4wLLN/OBxOxE9lkAt7
         /BdNAF6o70PteNr8oRH36HBEKL5h7u2qb+yqFWHaq2bE8H4bny9cJA4EWmbilYZl+tUN
         DYJxzAz4q5CXpvVvBUKaCKSSnHMpcavHUuiUK6Qg/FMaFvx3JUAHCBmegxwgbPhDNMmD
         dyDKGVcPU6vESAaASm1BJWobMJ9fYtVYtFeq/aG+2KgpkLsM3D3/uwil7vo6SMqfiJMh
         rLvkaC+t5/bGC9CiAyK2RPPVytvgQ4h063ksNhy9ZMtzu0qBqpZOqs62KRaMPWGUYisq
         oeog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797090505; x=1797695305;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xy9XCmVTuzInCuk1G2joAG84LPBWqb8ZaqT6139rfrc=;
        b=Y8BXLCUimzJwPkuJLJFuvnvpu0dobGEQBj4P9ti5tdH8GPdIsUxRAqZTbg89jYCvJS
         J4I8XB20sbE3aIbkQ6q9QgF27btvFeTBDu4ghOPBbJXHjwTjvqQPvAet/Jktv+kTj26P
         979NmT8aEH/ki83HLtbrXRKEHAxO+vbSB2h8B1kx362pxEmF5TKttjI0Tpx3ROR3mSfw
         f762AuwX5wbkywPhoyBLMVns8G03ncCH3yHwBRS/z19PPir2yk/3uKd9X+GMzVMBQA6+
         3PI3glZsZLfYZlddEpj9N3Kxwj+A0YmZbc4cvU9qGSr06s8ggAFbfp7RcSgRnG0Ux+S7
         OaEA==
X-Forwarded-Encrypted: i=1; AL+hErHPuSEUIFd4aqWvNbsqlNis+DJ+tQ8THgbnrSoZBLoIqsVPWcGIcVNwzJmR1bZu47+APSps929nrhnMaXE=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0foQ/Ft9vdoui5ImkNJXZCUzFwR2bkbvvgFWigg1pfpKZOC4D
	MLBclOHVuX60a7+fOEjDiakp6sfmm2BSULrwh7DYF1KZCInl9ixs9+wK
X-Gm-Gg: AZFdTZd7zegoSFarkDI7YIUgYUv6ooZOpG1qVhrHnTY28ovIMFlLZfYR2TQ4VOmSe44
	eoy1x5wAAbBEITqn0yN47M0sNCHOO7CrbUYCfk79TUi4O+g7NOjFmypw37Mn0gewI3iIk+S1rOc
	o7+/3N2cnoBZA2T/sLCOTPjK6ZX7WEUHZE9k7HhO8at3a46bdz6PxTlXea/RVFR8ajJ4U1L0vu2
	wQgkAJV1w0sOI74F+uMP/8q9+vcOupVLG4yKpfcnCnJJZM3tkopQ81AVhLbVTvZhz9tflQDScmS
	9Rc20sHgXLmZMOg2h+wLXTSrlbh1lXCyrsDMEqIN0DevqTdL6wKrR50TwwJp2XYm8SS13aksay6
	Zzu3mMrr1NHPMqwXdDWTvw/TtLzgqs/fqIETNRafaVrJRT+rxB7dyxRyxNJwYjcT3so7UslRYUN
	bUWI6ai8Ho9rDlG93/FFl5AznDqpwtu+n724oX2GcaLibt/9b4GMfOrEEqJhr2VSmYxlyW5xoyT
	9xpmkm1bsyIEdUklj9EwYXW3MgCl1qdmwtSdIrG+S+hWS4IS7VRQKik67Kr0b2x0ESl6hxyD9Hh
	GwY/IVNo7+3tt+QlbYB/auZa0Id/Km0gvf3znq/yWD1ETT/lZ13l0G6Y9wZKG2VQeO2Rbzn+exI
	jpuWS4TZc9U6EBaYE9nlF/5Wt/z3mJK09fFP2sQ0NQZLVk5jOiSj2AMxBRL5lzg==
X-Received: by 2002:a17:903:11c7:b0:2eb:1dd7:3aa4 with SMTP id d9443c01a7336-2f4a92b79b4mr10133425ad.34.1797090504689;
        Sat, 12 Dec 2026 07:48:24 -0800 (PST)
Received: from localhost.localdomain ([42.119.84.11])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b30788c3sm4994275ad.16.2026.12.12.07.48.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 07:48:22 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: linux-nvme@lists.infradead.org
Cc: hare@kernel.org,
	hch@lst.de,
	sagi@grimberg.me,
	kch@nvidia.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] nvmet-auth: fix use-after-free and out-of-bounds read across queues
Date: Sat, 12 Dec 2026 22:47:59 +0700
Message-ID: <20261212154801.1981-1-ihopenre@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.3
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

The DH-HMAC-CHAP keys and the negotiated hash live in struct nvmet_ctrl
and are shared by all queues, but each queue processes AUTH_Send and
AUTH_Receive on its own and sq->auth_lock is per queue.

1. AUTH_Negotiate on one queue frees ctrl->host_key in nvmet_setup_auth()
   while a Reply on another queue uses it (KASAN use-after-free read).
2. AUTH_Negotiate on any queue can change ctrl->shash_id. A queue that got
   its challenge for SHA-256 and replies with hl=64 after another queue
   negotiated SHA-512 makes nvmet_auth_host_hash() read 64 bytes from the
   32 byte sq->dhchap_c1 (KASAN slab-out-of-bounds read).

Changes in v2 (patch 2 only, patch 1 is unchanged):
- A hash change seen on Success2 now ends the transaction with Failure2.
  v1 set Failure1 and returned success, so the host considered the queue
  authenticated while the target kept waiting for a receive that never
  comes (Sashiko).
- nvmet_auth_receive_data_len() sizes the Success1 buffer with the hash
  of the transaction instead of ctrl->shash_id, so that the host gets the
  Failure1 instead of an "invalid field" error (Sashiko).
- Dropped Hannes' Reviewed-by from patch 2 because of these changes.
v1 (RESEND): https://lore.kernel.org/linux-nvme/20261205004816.2017-1-ihopenre@gmail.com/

Tested in QEMU with KASAN over nvmet-tcp on 007722b8211f. Both reports
are gone with the series. Both Sashiko cases were reproduced on v1 with
a host that authenticates with a valid response on the admin queue,
switches the hash from an I/O queue and then receives Success1 or sends
Success2. On v1 that gives "invalid field" and a stalled transaction; on
v2 the host gets Failure1 (hash unusable), and the controller is failed
right after Success2. The in-kernel nvme-tcp host still connects with
dhchap_secret, with and without dhchap_ctrl_secret, and reads and writes
the namespace; a wrong secret is still rejected. W=1 is clean.

Not tested: lockdep, DH groups other than NULL, TLS, RDMA, FC and loop.

Both patches were found and drafted with the help of an AI coding
assistant; this is stated in each commit message.

Lee Seong Hyeon (2):
  nvmet-auth: serialize the controller authentication state
  nvmet-auth: fail the transaction when the hash was changed

 drivers/nvme/target/auth.c             |  2 ++
 drivers/nvme/target/core.c             |  3 ++
 drivers/nvme/target/fabrics-cmd-auth.c | 41 ++++++++++++++++++++++++--
 drivers/nvme/target/nvmet.h            |  3 ++
 4 files changed, 47 insertions(+), 2 deletions(-)


base-commit: 007722b8211f7b34fdf21b1e6a9c32497633ea29
-- 
2.53.0

