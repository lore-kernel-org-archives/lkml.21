Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797822503;
	b=m9ib2k3UtQezQc1ieioYkiEj52JJJ4z7XiwrXKzh+dmnfRnBfwnOpN5qQgpEJ2NAGdwj
	 M5IrZ+wm3HNvqZlu9gLdxyAQf3LKvS4YVeny9uN0mBScXB2tEUF6KQ2x8UhWrlzA+pbz9
	 2sXX4AeRX3FP4hTfPY2vWY7rd6EoejYXw1c/gBxYthnLEICtPAjoCLga7heQY8SeLfL6W
	 zsfkVuPAfBQrsNqGjRhtO6EkX19lcXojlqYe+SNDG0OYpOfdMrfr1FUxB5CN3Wwnig+Ck
	 7NqEw2UnUFF6H39frENRc7H4BJk0p2LNoKtXB6VhOZKWpWrlcqsztxwqUAT76aaYbeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797822503;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vFz67jvGhJLMh49BC1tIWU/dO0WbOpDqjnugsbKK8mE=;
	b=vzOTCqpbqAr0Fk4u6n7KXS+1sY5j2h1S2zfoQl/579CQc0wTHCuAy1VwqcWR6MOrLmMu
	 xaVc7ttJsuNYV9aodesZ92r3bMZ4oFY2TTXPmaCVap4yB2lFXKKVbzkjWxN5jyKcE/wqW
	 GM0rD/qnb5WcHQ11BG4WChG3uxLQosWqmfE1QA3Ii0yHzanX+tV5e0Aza/duTvdk7srcX
	 MdqWU0JlteDUveCBPej8xr8Axdszc2SHrS3Dgctr2TjAfBExrGoHwJJQ2RLJhXZmuDDGc
	 m6c5CylhLghafjdVAocqeiwogI6pWQ4KBTokD8zvKtlpeirRKxHjXLRRIYt/c/Aa88w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s++uiGhR;
	arc=none smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4BB5606A6A6
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 03:08:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4BB5606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s++uiGhR
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b7ec222ea4so33240797b3.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 19:08:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797822502; x=1798427302; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vFz67jvGhJLMh49BC1tIWU/dO0WbOpDqjnugsbKK8mE=;
        b=s++uiGhRhUHOXVY/+IffNA6N9DMj83ywpO0n4x/AEIdtYpKgDEdi9G13Ifzlq0nzVk
         SRkQNEd3S4QojdV9uzgBjyJBl75tYrwJGPnWy+tBfKFaQM83s8U3e9dt9Eju1wg0PInP
         za4eApTcBTa1Xtq47F+F+9ftSc5EXMhQj3Am93P4vQnUhSpsCj9Fe/BFx70QCCTWxoLr
         gcYaXKxtRVuo2QxTzubdGPDyMnGsr62Rzkn8XrtWDZR091LHtVlS/m900nHXBQ7SKMhY
         0BaZSjB+aKCw+whkMLcDUVd3YKnmL3BlzL7KFgsmMieq8b7ArwQ1Am4WTM9f7UHeZItr
         K3KQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797822502; x=1798427302;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vFz67jvGhJLMh49BC1tIWU/dO0WbOpDqjnugsbKK8mE=;
        b=2TyluvlPuVGNYRVlPNO9ZZTbG0nh7AgDUu/R45DG6hhEeIV7YWE52Ng28lEYX6dgbC
         Rkf0+Gb11CyyJkaHhnBVkC4HdF78mAmRA45LirIlHFB/0KktBumv84b1/UF/pRNuSFne
         5dZl2lmi+UJUhAi1G4uHUcC4AHdgiZ9BpmqWyIwIOoR81w0i4kYqIuNZ+uhtAaD3d56f
         jHnrwPGI1C1QcnbYmevxEuZn99K3J0qb9jzfVgyRN554/B++SYQjz/kzhzVe7BdlhhcM
         s0EHhVTH0VNKEQvUvc1XpKbeSXbXJzG8k8FdwxVYnpYyZu5aKU0Na/vpcJrHmsqXEczI
         o6WA==
X-Forwarded-Encrypted: i=1; AL+hErFkaLu/VglLhmfpu4BlOW774fPVFLjkKzck47/YU048NycIyoXSHLyzlJNj+dblR30MvzTbwZBg8s6PAp0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGv0W+Mr996bJrjBFvnuaXU28Sp5kGdE319H1Tznn+VTnomrxem
	RRsp5IcLXSdoFgzIII+sbJ8O/GG7F+RhAQtbGMK692jSywvWpLVqzYjM
X-Gm-Gg: AZFdTZeDRioF/wWssdPv4pXPYhAo29sTpnUosgpTXBOFo330h3wZZXLAVh2Vj2c2Rlc
	uG7PZ791jSN9UTNR/HrD9eN1mjN3RQqNQc35la5D3vEjP7qeIOFC5p104FUgGX3KTtp/9qSHHDr
	F/Nhd56K7gDPOKD1YT7SsSjVrYhsZvF9WwJEG7DT7kIRsS1F2a0Hl4fTorUK0lzybVtTTjPrdHq
	mXtOeWUz1fFnZEjgFKK0nB8ej6mY2/yPT4nk9noDWD62Gc4zvr8h5yUzRUdCO1E1s6d5g4lK6BW
	+fkSC+S1tKg+B3bsWqD3xJD36+A/yvpNodvQ5mc56IMIz/XfynBRKitSuKFZh/ErGKMsCZtJKnk
	TyoVWV4Lj0OCN8wNXSIR/Ftj1UFufvjQsS4SdZO2uqreYAW5S38hyEYughggPjDSCIX1Jnhk1v1
	rlFgnKBKmd1UGm1Ic569b2q0aOXQVgSZRBRjbFUSCaMchIcrvvgLji/mooFdNAqwizGqA6rA+cs
	5nlLg3h6TYjWhB8GKbRoI0eb7Y0bUTJn5b+HTKOHUZ5Io9LNXinv5MG+fR4etffWucE2zzKGXWS
	X/mhvSf2HrekkbCZhm3OPOgHUyR8t6ceunhTug9b2RUluiqoawg6RuHKyFRHi9nKbYrgqm08wLN
	8iBm0zI8gPYSNllFKmFbXJCANeO0=
X-Received: by 2002:a05:690c:398:b0:8b9:4ad:6359 with SMTP id 00721157ae682-8b904ad6bcfmr2219557b3.63.1797822501729;
        Sun, 20 Dec 2026 19:08:21 -0800 (PST)
Received: from mm-saas.. ([162.142.111.32])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2e86f19sm28530817b3.19.2026.12.20.19.08.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 19:08:21 -0800 (PST)
From: James Widner <jameswidner2@gmail.com>
To: Longfang Liu <liulongfang@huawei.com>,
	Alex Williamson <alex@shazbot.org>
Cc: Jason Gunthorpe <jgg@ziepe.ca>,
	Yishai Hadas <yishaih@nvidia.com>,
	Shameer Kolothum <skolothumtho@nvidia.com>,
	Kevin Tian <kevin.tian@intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Giovanni Cabiddu <giovanni.cabiddu@intel.com>
Subject: [PATCH 0/2] hisi_acc_vfio_pci: Two fixes in the resume write path
Date: Mon, 21 Dec 2026 03:08:18 +0000
Message-ID: <20261221030820.2624632-1-jameswidner2@gmail.com>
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

hisi_acc_vf_resume_write() in the HiSilicon accelerator VFIO driver has
two separate problems.

Patch 1 makes the compatibility check gate the restore. Today a rejected
write stays in the stream and is loaded when the device leaves RESUMING,
and after one successful check every later resuming session of the same
open device skips the check.

Patch 2 takes migf->lock before the write position is checked, as was
done for the QAT driver. Today two writes to the same migration file at
the same time can both pass the bounds check, and the second then
writes past the end of vf_data. samples/vfio-mdev/mtty.c has the same
order of check and lock and is not changed here.

The two patches do not depend on each other and apply in either order.
Both are based on vfio next f920bde87fe6.

Testing performed:

  - kernels built from vfio next without the series, with patch 1 and
    with both, in x86_64 QEMU/KVM guests with KASAN and lockdep;
  - the driver file of each tree in a test module with a mock VF;
  - patch 1: a rejected stream is loaded without it, -EINVAL with it;
  - patch 2: two writers forced to overlap; a KASAN out-of-bounds write
    without it, -ENOMEM for the second write with it;
  - x86_64 and arm64 W=1 builds, strict checkpatch.

Not run on HiSilicon hardware, a real VF or arm64. The test code and
the logs are available on request.

These findings were researched and validated with substantial
assistance from LLM-based tools, including Codex Daybreak, DeepSeek 4.1
Heretic, Claude Mythos 5.2 and Claude Opus 5.5. I have reviewed the
series and take responsibility for it.

James Widner (2):
  hisi_acc_vfio_pci: Only restore migration data that passed the match
    check
  hisi_acc_vfio_pci: Fix f_pos race in hisi_acc_vf_resume_write()

 .../vfio/pci/hisilicon/hisi_acc_vfio_pci.c    | 53 ++++++++++++-------
 .../vfio/pci/hisilicon/hisi_acc_vfio_pci.h    |  3 +-
 2 files changed, 37 insertions(+), 19 deletions(-)


base-commit: f920bde87fe6c62b993e72e9a1eeb4cff7cf4268
-- 
2.43.0

