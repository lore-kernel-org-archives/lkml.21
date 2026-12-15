Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363168;
	b=gLHwBcJ4uKRS2VJXDBIJ/SHdpAoLivxXzYg0vKa3557K8tvA8L0d/tQAoKa0cdf1T3Tx
	 fUVq1WFBlhj55/bB0BlH2eIF3QqAjWmzvkbrsLrv+3CERZTrFdz5YIzC0T9fxg7SidZlN
	 NGPagHR5/rdvAOfLtmCUlKpU11vwbwKV+1dIMCPfOolWhPUYv8pOvK5I/bergRql3hNHS
	 pPxRBEAmlDwmPI+uu/jduCMXKwduBWPrP27jWzUfJud+S+jIh85ybyTT9N1xPftNFFLaG
	 SF4oaPQmpXNXDl6QYXtgcufhIIYmDpusFYPRmKiO5hsSfCZy8qEnrLhl/Vc2LHhSL6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363168;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=55iC76Nfp6chw6BXog5Wuy+/h/Mtc0ezkjPIHtwm/vc=;
	b=QSk41qL5OeZO/J0zN63CzxW3ERPC5E/bV8UCj5+OfiDlzPChAQ95i32NXMH2yHrtK6tG
	 JFZQlP0p/nc+UrEgC2vCJpYpxxmdIyj6REPi7zOWK9FtQ+K+S/5B+HjS+u5dQ7sZj67yL
	 UuQjpr6btjaiS40B77sAJKFSIqMeOcBNkk+uO009kYX9aEwvw3t9IZ+md+fS7keIzG/gC
	 UoA3MNdH6O9Ao3wXaAnwlcqAIgrofQJCgt7tmwQNc2LiYboHAePtHIkCQ41qmCAPD9XME
	 WipFL/w908/KLib7S5lPnl9B/C5UkFH+S81t4f8UHASsBQIl0yoH4/U2EWg5vEZc50Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UYRnzXkE;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CE4B606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:32:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CE4B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UYRnzXkE
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a358881793so737130f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:32:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797363166; x=1797967966; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=55iC76Nfp6chw6BXog5Wuy+/h/Mtc0ezkjPIHtwm/vc=;
        b=UYRnzXkEnQ66sIiwba172TLxwn5DHjt7inoCiWCmQvjSmnSaWa0oGTKJw8g4t1tVhY
         rgNtejmew3ORFOB61xZo9SlhjXf/K7FwOvORGyt8g9KcbKpiSQ1hRUETmLnn9aLRXC9N
         45+Cqhc1EGT7tWUVluVQAXcnEiNPjLvkFMOAYhdkOAa/7VcREdmZMZ182UIqT7hauZ34
         MGFjEX8EvkgmegNKtKB7290AfQUPh5g+UVBkS7/RtK/w/5f3wc0TMyxZkPQj/NHc60CL
         6hf0xOcnz6p2GX5DAdUKnFLzX5sj+r6bCsCDnLnlagFGILhDkkgCLCZljBvHztvMp0ji
         UOYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363166; x=1797967966;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=55iC76Nfp6chw6BXog5Wuy+/h/Mtc0ezkjPIHtwm/vc=;
        b=ukDJvAfPkUYuRp2uhz1779LMz5oWxH6stqJn1pa8brsbaEFT+Nt1VFO84CrDu3Y/Pe
         sE5XzFLlceBIeXyxObmKsCItEKBwmA3cKQpRIVJuLNrDo5fNXB0xc7N6h8WlHcCvU1s4
         CZQspHJneZem8Xo3fFznZUVAcn3aYaKJcLunlJW1iI2lvaGLItGH8S1kmK4xwZPY+pUD
         FmjfDduwCMWsivmDgyn8NsRTuOKuCCYuEf3CSQr1OhSwkylVi7+Wrvr8sr4U1RQD3VaS
         Es5g4MyvClAWG6dAdre+m2Bn+M+L3BH/Uy1Rn66vWMXuJlaUrGWtl6z28mjzaDXgVYPK
         673A==
X-Gm-Message-State: AB4q+uEnBqCMY/XN3uxDXzyAKC2vWXJ+8Ol1ePAN0XmmlmyEyXsITxXv
	ZeT7jHhpgbiFIwXW5ogSjkTMWnxnzHvgAJtKIhHVetOxM5kYdksbjbd1pvBImP/DIN0=
X-Gm-Gg: AZFdTZdTqVSW83EalqK6Gne1Qht5r6OFfgOEUaZCgNZ02IIg7q81SH3sQxNV7kA8qHv
	h/wC0l8K2GC93xavVrQ8ApKqSy9zUiywKD2/yuS4jElUOfsPMqI71QfmaYI3uJjDxu8x+4QYteR
	ItQplFoXAXOJw9H6ti6njuxZWMCp+/6BbrZY4Z84Ud45hCBctnP351kDRx+gKjA2PAM3lN+fMwh
	u/I5AvOtc8vx+ibC/a4lrF2YcZK2ZDnousYkbI5VeANX3T6QustiqTV28HI42sn5/+aJ8Ebr8hF
	+lu7Nc4UiIgX4UQw0uUohSB9G0oJzahMOORPhSQ8pALTrKCoaxs5JyKSMQC1jP3Z2U8tUrrjK8C
	v/r25IqPJbAxzWG8uhIV/SRn0cqNHAxo0VLG+P1RwNk8BfgFEBMTtYbfhLwgZi0LfJdf5G0Bu/3
	ss/5yYcJh4S0kiTOriycOY/3qkvhIleckdt2zbqtN+4aFyGLVXbG66HlCqD9FCNN9ODKrqxi6Dn
	x40PUKcgnFZ8YYxXq57thF6s/xlK8ZSRAMjQD4xOB+9PuhcMviv/MTeN8w6afmhBZc7L//f8E6+
	cK6HZ+FKNr4xoil86Q4RU74l5mwIwdDbCEyvLQumnRLpidgv2X+7EDHV/xJZarmq/g==
X-Received: by 2002:a05:6000:27c5:20b0:4e5:5137:a642 with SMTP id ffacd0b85a97d-4ea5bb7e173mr444594f8f.12.1797363166344;
        Tue, 15 Dec 2026 11:32:46 -0800 (PST)
Received: from alienfox ([87.201.31.233])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5d4cdsm424652f8f.31.2026.12.15.11.32.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:32:46 -0800 (PST)
From: Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: dri-devel@lists.freedesktop.org,
	Lyude Paul <lyude@redhat.com>,
	Danilo Krummrich <dakr@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Mary Guillemard <mary@mary.zone>,
	nouveau@lists.freedesktop.org,
	Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>
Subject: [PATCH v2 0/3] drm/nouveau: BAR2 sparse VMM and Hopper+ UFLUSH fixes
Date: Tue, 15 Dec 2026 23:32:24 +0400
Message-ID: <20261215193227.60877-1-mohamedahmedegypt2001@gmail.com>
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

This series addresses some BAR2 issues exposed on GSP-RM GPUs,
including follow-up fallout from making the BAR2 io_mapping
write-combining:

1. Sparsify BAR2 VMM PTEs on GM200+ MMUs and keep unmapped BAR2 PTEs
   sparse rather than invalid. Now that BAR2 is WC instead of UC-, CPU
   prefetching during FBSR suspend can cross page boundaries into
   unmapped BAR2 pages and trigger GPU-wide MMU faults.

2. Implement XAL_EP UFLUSH for Hopper+ as legacy NV_PFLUSH does not exist
   anymore. This is important as r535_bar_flush() falls back to the
   hardware flush path while BAR2 is disabled during resume.

3. Issue mb() before the WC bar->flushBAR2 read in r535_bar_flush().
   Callers only issue wmb(), which does not prevent a subsequent WC load
   to a different address from issuing ahead of prior WC BAR2 writes.

Changes in v2:
- Patch 1: Use 12-char commit SHA for 4ffab70118f8 and set
  vmm->bootstrapped before nvkm_vmm_boot_ptes() so a 32-bit atomic iomap
  rollback cannot write invalid PTEs.
- Patch 2: Split out check_completed_token() using <nvhw/drf.h> and drop
  bar->lock in gh100_bar_flush() since each thread gets its own hardware
  token.
- Patch 3: New patch ordering WC BAR2 writes ahead of the flush read in
  r535_bar_flush().

v1: https://lore.kernel.org/all/20261214222318.17420-1-mohamedahmedegypt2001@gmail.com/

Mohamed Ahmed (3):
  drm/nouveau/mmu: sparsify bootstrapped BAR2 VMM
  drm/nouveau/bar: implement XAL_EP UFLUSH for Hopper and Blackwell
  drm/nouveau/bar: order BAR2 WC writes before the GSP-RM flush read

 .../include/nvhw/ref/gh100/pri_nv_xal_ep.h    |  9 +++
 .../gpu/drm/nouveau/include/nvkm/subdev/bar.h |  2 +
 .../gpu/drm/nouveau/nvkm/engine/device/base.c | 16 ++---
 .../gpu/drm/nouveau/nvkm/subdev/bar/Kbuild    |  1 +
 .../gpu/drm/nouveau/nvkm/subdev/bar/gh100.c   | 64 +++++++++++++++++++
 .../gpu/drm/nouveau/nvkm/subdev/bar/priv.h    |  1 +
 .../drm/nouveau/nvkm/subdev/gsp/rm/r535/bar.c | 12 +++-
 drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmm.c | 16 ++++-
 8 files changed, 108 insertions(+), 13 deletions(-)
 create mode 100644 drivers/gpu/drm/nouveau/nvkm/subdev/bar/gh100.c

-- 
2.56.1

