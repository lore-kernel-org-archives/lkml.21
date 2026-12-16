Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797384871;
	b=m7nhLvBMgOZXTTckUcQVgqSROCfvwwMwSnyAwmFwVb6BrmJ68OjlLessi2SLf+3Q4uqV
	 ECDMIuOlEzcslnVJ3sb7eRhFUt9G400AQ8GB8ipBkCX4U73Q8RVfxmtY2BhXkHFp3Nu9U
	 OqT3NgWZbvaPlnWwsdEWQf3Rrouekhd1Gpdq9xLMisiL0s55K6681zeJDecjU4CZPlkfV
	 LaRVYRx1N/HL+U1E7X+0wxHRmNBQkycX3gGpBPiWjdA8vA/VNsFtiLy9ZjZFmdnnRWQSo
	 hrC20orEqldMs8sS+duRSiUzWGte58hmbpLV+CTR9SS7VeAB2Ekqg6dZdsmdPfWP2Dw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797384871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=cWXVAIPeB9bk1m0iwzFvyaS5dlHZ+SOVUT7CLyCwHao=;
	b=domyn9Wbckhi1QrDpPoTNn2HtCf988ZiYy2Hmpd/aoZfTmbnwEuqPDSMiCnUo6sHJuBj
	 pxJGBLbGqJStGub/lSWd0+boHTaru2FC42uxZeRDWWFuNL1+GywsDpFYxB8S2y/HZf2FX
	 wxAU61TZzMRCmXRJ1gfE6g2ePWjoP81FJxgD3r0RfSQPYkGyY4NFDoPRLlsCcKi/G+O+F
	 7RMSgaS7mNuToTfdvNfBW1+N3BVSkr9OKuHtlBIbgSX0aU+YQk3kwRJsXLutxMTiKwq01
	 TzPXc4ywqm9cEbBR+LTZOosQXie00GKfFAyNLj1iaCrGsucNgVG2KajsYZt+kGONlDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dAiXy21F;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1092E606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:34:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1092E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dAiXy21F
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-94cb337e59fso131596785a.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 17:34:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797384870; cv=none;
        d=google.com; s=arc-20260327;
        b=IMvVCEPWuQX3nS+2NQgoG1Y3sFznCC4tPzDOJ4HRSpyJgvd6UjVoshcnKStyzgk36O
         asCzk3AlywKtDCv7EZAKafZ8h7TSerVVgKyEZMs/N1HlAktzNQ9M0oy5maSytaXd0PyC
         X6bubuzUm5SZ2ML6PHtRm6uQ7w5liVVcEFAl4yjBcktP5euMwYISY0LICt972Nv3FIxG
         GJwcVLBZdPDBoo08RFCZizrgFUjUtc9tTZhUNT8+GKWn+/BEiCe6gViWRUuIDBR8amuy
         0l7VHHDPEnjHsEdZyl0rXlnxU+5muvhMYRKf412bS1X74P9GiSEjnqTLAooguwVkgcJO
         kOyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=cWXVAIPeB9bk1m0iwzFvyaS5dlHZ+SOVUT7CLyCwHao=;
        fh=Z5Gp/pyl23L+P87rSu/TGEItx3CFbVHooGNZpZRO8Zg=;
        b=HaKiv2aayZ26ZVwlk1oWkBx30Z9/Mkng1UK/CQs3gplO3HszvOeGcKO7J4Nhm3ihAG
         TTGg4vlwoXe+4y2dkCoB5wEtj8hu4uuMqqLV0bSrSleodsRxUXy+z/ljJWccXw9HwYut
         zo5tLajQiFm0K8uHk1p6uwg939ipEIytxb/J57t4WhDanoRuxZGOEk/IHVoCiuIIwfmG
         3sASL4i+ppDXHOFO5qc+gZesaPjYOJs6qQtNjLUKab88/AchZ0XRpwzw86gCXmXk9ffh
         ObvkBD4LoUAAZcq0mlVpBcmEdDzjBTFd8Lt84TRWkjchSV3fmVXlilmt7RRsDsJxF/sM
         i0yw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797384870; x=1797989670; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cWXVAIPeB9bk1m0iwzFvyaS5dlHZ+SOVUT7CLyCwHao=;
        b=dAiXy21FYXTYMXfqjIJP7X0y+sybgwWcz+vGpG/ectY4EnEoMGbq1f1tbo88R651dg
         1Ns/gSGKW2oYtHKVYPcSxj+pQefhNhseV+z9IAFtHvat6WkQ46n2toOGHlUwQorBbylT
         bVn+QiTTiGoOkxR5U1y0nNokno60rb8rWCt68h72jQsiD5drzV5QpXMTmZs81/AXg0Zl
         6iOQcCFwtP4SQzelx5AYnhBmeVRU/ehTzsf1BlInczbktHJzxaVZejpnioH2oGVGT+A9
         9CwF3oZVOE1avfWfmuHSNxhLTyQvSTnSHEjK4CJ1BpmNSRIGETbHHzPypPk5JOZoBicu
         mg5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797384870; x=1797989670;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cWXVAIPeB9bk1m0iwzFvyaS5dlHZ+SOVUT7CLyCwHao=;
        b=WX7TXfnRpojEDvaK/OVZ5rjyWKtAos8RfFqWCWLEY8EsCP6e6VKSug4ZEPJiU4LIsA
         dbosLVuRGaZ99gLeZU9ps8+I/NDcP8mFDZMaX/KLN87xLuk4ENpiLtBhBm9ueGIUBQ28
         dOT5VCqTrCPcmPyInkGjrsmChcGyYmwhErQGOsKCXCMFUE5NBwmNCMo5LRh/jN1NfTyl
         ekMWxfjMG2g1UISzTRgHr7LaNbUo49asIIO43j7AFOtrhd69+1ZwtYv4v+1qOL8BP7IZ
         nJBOi6XC2YrHCCMcJo2PfhJERWxWGxZX4IrBsfXIDc3vWBI1dtUsEKjN6VDyvFBEm/kF
         RfTQ==
X-Forwarded-Encrypted: i=1; AL+hErEVOGlhAgGFWIsILwtsmDqe/0MA+vJlOsxrYGrGTLYzTCb3IeTQIgQm10qw5hkLVijJzE6OODjneJXl+r8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFvxd/9HdgzbVHyeeVUFvQrKM5kGM0KtHGgTMo4h1Mr24hE6Lh9
	427JTxh8B4sGsIY1IzMVCpPwUtsstzCC3b6HuuwzV70TvjPqNI0kvbU8Sn4N9EIqim65TXImY4S
	/iX54Jt94YKPqDRuWCGTMkKL6kwuNCkk=
X-Gm-Gg: AZFdTZezvGyMCU1pzIb1ZQplmPhOBOCY1qUw85xGZiOpBBrZsy0rnkCcrJu8fN2ENa9
	MXl1cXRBK6KP5j6E9lajGEZa49L+hS5WleEJCd+i8s7b6VdWUUtfcMP6soDzhdxtnUfbV+wkJqt
	QEqISazP4r4k4UB/yNk1bQYq36A8KVaTO/g7E1dcvuE2xER9Cg3GE7EQTz5X4uFx8gofZetTbbc
	6prizN8jGo4TmgmYkmzV8eJmDnKCbi/0SBvakVkYVgue+gWMe4btb4U/AD4l8KrX3Wv3z6G6TuH
	h3TUCyMYZIdMcmMZTTR+Yv0/No8lpYCXkXu6XCWaroOp3tuSAizAaXLKPAgRV+nlNCEyXEkEK2L
	/X9MrXbQv6MZrge6tN+L92QNMkui+guvlA9mVKfTpVLXOJrHqMt06VRlIwuaJO9jSnVW0NDgAkM
	6g8bDwO3PkTd8I1ZHbGSQ3dYc=
X-Received: by 2002:a05:620a:28d0:b0:94a:9a16:e3e6 with SMTP id
 af79cd13be357-94d83b8a107mr76128785a.26.1797384869814; Tue, 15 Dec 2026
 17:34:29 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Dave Airlie <airlied@gmail.com>
Date: Wed, 16 Dec 2026 11:34:17 +1000
X-Gm-Features: Aa3M54qlW3ofAxzcKKv1QSDilzMs7Lg_b_X4AtBBRAzdaqv0sSRgrGtgI_acNR8
Message-ID: <CAPM=9tx04yjZnQTceRKEwH8O=MBWs_-j9--xYSphp5Z4xbMFCA@mail.gmail.com>
Subject: [git pull] drm nouveau urgent fixes
To: Linus Torvalds <torvalds@linux-foundation.org>, Sima Vetter <sima@ffwll.ch>
Cc: dri-devel <dri-devel@lists.freedesktop.org>, LKML <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

Hi Linus,

Out of cycle set of nouveau fixes, a regression introduced in 7.3 with
how we map the BAR2 space, has uncovered a few problems, these fixes
address those and I'm sending it sooner so we can get the fixes into
7.3 asap.

Regards,
Dave.

drm-fixes-2026-12-16:
drm nouveau urgent fixes for 7.4 final

nouveau:
- use sparse mapping for BAR2 VMM
- implement proper flush on hopper+
- add barrier to fix flush ordering
The following changes since commit 0c2bc7e77f8a46125d6da37a048612fe7dd4be24:

  Linux 7.4-rc7 (2026-12-13 14:02:06 -0800)

are available in the Git repository at:

  https://gitlab.freedesktop.org/drm/kernel.git tags/drm-fixes-2026-12-16

for you to fetch changes up to 41f000256e9545e9a06aa412cc62e796953ce694:

  drm/nouveau/bar: order BAR2 WC writes before the GSP-RM flush read
(2026-12-16 11:25:22 +1000)

----------------------------------------------------------------
drm nouveau urgent fixes for 7.4 final

nouveau:
- use sparse mapping for BAR2 VMM
- implement proper flush on hopper+
- add barrier to fix flush ordering

----------------------------------------------------------------
Mohamed Ahmed (3):
      drm/nouveau/mmu: sparsify bootstrapped BAR2 VMM
      drm/nouveau/bar: implement XAL_EP UFLUSH for Hopper and Blackwell
      drm/nouveau/bar: order BAR2 WC writes before the GSP-RM flush read

 .../nouveau/include/nvhw/ref/gh100/pri_nv_xal_ep.h |  9 +++
 drivers/gpu/drm/nouveau/include/nvkm/subdev/bar.h  |  2 +
 drivers/gpu/drm/nouveau/nvkm/engine/device/base.c  | 16 +++---
 drivers/gpu/drm/nouveau/nvkm/subdev/bar/Kbuild     |  1 +
 drivers/gpu/drm/nouveau/nvkm/subdev/bar/gh100.c    | 64 ++++++++++++++++++++++
 drivers/gpu/drm/nouveau/nvkm/subdev/bar/priv.h     |  1 +
 .../gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/bar.c  | 12 +++-
 drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmm.c      | 16 +++++-
 8 files changed, 108 insertions(+), 13 deletions(-)
 create mode 100644 drivers/gpu/drm/nouveau/nvkm/subdev/bar/gh100.c
