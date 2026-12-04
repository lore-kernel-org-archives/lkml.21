Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796406028;
	b=N89eR5eSqlkpf/YTl0PsiLxHHB32CXbuWjMDhJPzyOY8FTzJFtPh01Ri/DX4tDFaPrsZ
	 f0IMni1m2Ftm6kiZVK43S0t+neYHdiML0gNv5SJ+Hp7d7tjJ4v0ly7iiNSDj8tdnJw2jL
	 q14dlI3UIAnSAns1+XVol7MOg6ge+CMiEeXtYc/MbtTSKkd+uW6wwxkZcQkB0SEjEQgoV
	 I53OhG+8itMQfCQYMCY3zhDxwoyLNusmKYTytu/YbG/jubhts78/G9GjL/kK1dWHl+38A
	 2GluwgRKqcqTFmK0ERws2A1dcpgXx1BaxybWel6iCVfVxTUtVKdED9KPmTkfyIBEEKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796406028;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ouvb2HldZWjaqchzVPJBohuGf03xEXampQ9L63/XXd8=;
	b=mWlKJnCh8+zFYFUoSfC/nAOyYZsEjkvDkwTUu1YZF1TvhJxkUFMJ1pvsXz/UlzUqHSAq
	 ER3F+jb9LWEDcpbJ6JEH2g/krqRNhnjPlREK/OL8JT/qc8dze+JOjHOVeMwf3o/haaXdj
	 UmJbUYgvJIxdb9BLCR5XxljbHQIGDg0pMy4yBaTZ1Ohu4SkSvmISkiy+0cqnertxGsCLl
	 M4kU3vwnLMT5FhUfimhrMxnlZ9ajwiruoYCtMUPAfjIH2wcgqyzUUJt3TicZaKmP/df3Z
	 V7IgHH+b/BXRF2/tN/o4Q9b+nN4BcJ2O6k7LvyZMadsSdQT6+CR/h4OWevFpMDYvL3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=furiosa.ai;
	spf=none smtp.mailfrom=furiosa.ai;
	dkim=pass header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=SgbYsdAA;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B058606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 17:40:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B058606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=furiosa.ai
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=furiosa.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=SgbYsdAA
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8ca6a12efd9so721933b3a.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 09:40:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=furiosa.ai; s=google; t=1796406027; x=1797010827; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ouvb2HldZWjaqchzVPJBohuGf03xEXampQ9L63/XXd8=;
        b=SgbYsdAAQpvJ2bkQ39bICOuyCyd5i/PkcR2qZVdWO1uwfR3ZiuTFeOm0Ljpur9vJYW
         zx+a09yAXv2jlU6NkAHGgvVCjTn/NvQ8GKyFWLnzSpnIrr3H2a3KzK4WIPC9lqGnGKYB
         k7mqnGWZFU3fB2K3Z3ydvg588lh2rQUB1/5mw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796406027; x=1797010827;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ouvb2HldZWjaqchzVPJBohuGf03xEXampQ9L63/XXd8=;
        b=TLfjTkN9VQyT6GkLRGZtW0sRvyzmMVVfniOhszjakY9WFDJKuPDDkdKA3hsPQqSdoG
         PefOBKL9Lil6DyGEHAlNPf8aaotCjFgF1tA5eVVmcNQUYTr9/plVFw0A4dCAFKtoGbd+
         lja9hzLWXLUTXQgR2pr3IQv3NomgBT0n6tbJEoeNQndvj/Zus4qj5M9q0ZiaUI64vAv9
         rZW8p/S1OmZHyPpRWrEFStgtrXhsaxjqvsBkiKfw9bPrOt+lmIkcdsutZ+064T+WGtlH
         stfJpTWydZOhPkzge4puDyR2n1PLrkX9Pw1hDE8nzMND6DPSh/likGKPfpbSZ+Ll80VT
         45Xw==
X-Forwarded-Encrypted: i=1; AL+hErEXCMTCSO1oqGujXd8SQk8XWahMKuaDTE0VRMzPXNbSkplaYo3oRauybCyFODnM3QNEwKSnDShadrQIwjg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8/H/yjAL9iX3YamhuwY6fg8+ePX0QYJEtNC86//vvX2xeHv6Ir
	8xbRhsmLvFtj2QApY765CVq8+3NyMNNHxgQ4LcL26beilfaz0M8BehY0qvDI4Seh/JM=
X-Gm-Gg: AZFdTZfgFpqrSI3SPEpOVhXXm9CBqUnRXYvO0fcumvls0U+OGR2crXorVhHFZ7FR0o2
	/54LaDebJfCTKvpszYBMbYnZRcI3P7V98DA85zXgwwbChjFA59589NegF5NJs+3/+zMwRBOb65R
	rJAbDqEmaRhYay5J4Jb4Pifiy1S4jyqtW9SZEFyYUOYECW2InatkGxpqXwGqgOFOax3vehax5FZ
	NKP1I0h+TAROubJZYc+wMMgJYnUVrbzwO7Y/EWkfDnbPTmfdnMmrizGigmB/uOLi38rnwpw1/HT
	7glMShCNhCoOq36YF/qVfGKqtx2CbIuzCFj2TC7Ef/Iz+My+MIkoIZlE+9caXDlrnPs9mVMpnpq
	SAfXnzkJ3/82K1tOi+fHncuc+bgm5WaeAXQzPgTAPJJBnLNDzyPZlQ06o8XeFI6QeJwvD+Ew0ni
	gQZllv/NvXyuEjyLenoRu6ti+Gu/Cwe1xQOnrvefL076wdwS/1gPG/uBKz9IqLIeb/eLHS0pGMF
	meUede11UAyZZ2VTDFoAMt4gOnox1jRLiha+WwUXD6C0XolkJM4Bgl4HBSAJlNWLIwJJzsWUEar
	sMmtLSW/in+yXkJz/j3f09DmyhqjU0SN86vpbLfGhIp4ABSouFG0Iba1LG1R0ahe8Na8/PS2Pjj
	xYC749zp6xW0s
X-Received: by 2002:aa7:8895:0:b0:8dc:6d4f:3cea with SMTP id d2e1a72fcca58-8de2e4d5df5mr2352275b3a.44.1796406027572;
        Fri, 04 Dec 2026 09:40:27 -0800 (PST)
Received: from rock-5b-plus ([61.83.209.48])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de120fed01sm2074545b3a.19.2026.12.04.09.40.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:40:27 -0800 (PST)
From: Sidong Yang <sidong.yang@furiosa.ai>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Haoming Gao <Naixumogu@whut.edu.cn>,
	Hu Xinyao <huxinyao@kylinsec.com.cn>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/3] accel/rocket: Fix BO creation and prep_bo handling
Date: Sat,  5 Dec 2026 02:40:06 +0900
Message-ID: <20261204174009.274509-1-sidong.yang@furiosa.ai>
X-Mailer: git-send-email 2.53.0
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

This series fixes three bugs in drivers/accel/rocket/rocket_gem.c, based
on drm-misc-fixes:

1. Store iommu_map_sgtable() return values in ssize_t (avoiding int
   truncation and leaked IOMMU mappings on >= 2 GiB allocations), size
   the drm_mm node from gem_obj->size, and unmap short mappings on error.
2. Skip dma_sync_sgtable_for_cpu() in rocket_ioctl_prep_bo() when the
   fence wait fails.
3. Wait on DMA_RESV_USAGE_READ in rocket_ioctl_prep_bo() so PREP_BO also
   waits for in-flight jobs that published read fences on input BOs.

Tested on a ROCK 5B+ (RK3588).

Changes in v2:
- Dropped "Reject zero-sized BO creation". Its description was wrong
  (the ioctl already fails with -ENOSPC, nothing crashes) and Hu Xinyao's
  patch [1] covers it. On top of [1], 1/3 needs "git am -3".
- 1/3: rebased without that patch.
- 2/3: reworded the commit message, dropped Cc: stable.

v1: https://lore.kernel.org/r/20261128063844.1537615-1-sidong.yang@furiosa.ai
[1] https://lore.kernel.org/r/2287DB0FF71AB8B8+1796018957.205946-1-huxinyao@kylinsec.com.cn

Sidong Yang (3):
  accel/rocket: Fix iommu_map_sgtable() return handling in create_bo
  accel/rocket: Skip CPU cache sync when prep_bo wait fails
  accel/rocket: Wait for read fences in rocket_ioctl_prep_bo()

 drivers/accel/rocket/rocket_gem.c | 37 ++++++++++++++++++++-----------
 1 file changed, 24 insertions(+), 13 deletions(-)


base-commit: ae720e1e682846a3c23ba572d96a38f46709bef0
-- 
2.53.0

