Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796318871;
	b=KWEVPG8XweVon29fhDL6qzqgbwnkToz+mH4SZhOATl5Jk9MzSsCvAH6+2IVB1yw/yiPE
	 K+U96uLIRK+t+foJyk9vtFodbiUFaMjF6CjgHjS64upnwVkQvJWTYbDRtduVmYSXjj5Tw
	 bF+r5AVcTgOAuJS4v0Gw4D5rJwiq6M+X8/FzhDWoB31WNPIX34wVma1PGfU2GfZ9uFPkP
	 8xM8+wzL8I7I7o4Py96hebm8tnaRZaWAa8WFdwHcZbgJpm/hs7Pqush2mUwXwjGB/oPKf
	 cxCIAOLnXF1VQ7kJ+BNPB6nBWoB29uEu54kXDuyBstJCsm1sS2d1qNOi/mkGVwqQ8tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=+89Bk60zP0XeIDSmSEQYvlx6Yvo/s6Y/vMpJdRZ6n3s=;
	b=m5U+Mh1FeVbYqJygMys2zz5gDDer0xq10FNtdJz8fYqsJ+zOw6Zfgod5ueefqm/Q2aiv
	 p7Rc+Vel/HZF4JF0Shk2hHcgS6DQSsUX/27D4QmpH4ueBYZjRGYg1zFsulvtwW45TQzJ/
	 Z1OwmHR27BgFz4dZw7BUtw36wwvhkW8pHmnNYanM/x8+Mjkq3kxVjstqo2f4h1CEPRrqX
	 4pCeonQDNg3y2G3GyXzZwTrGjDl4Mvfn/zlvxTOXI1vcMwKQEPl6tKEr2SyaA/yfRNFwB
	 iQbqEVVic060KdQE9ynQJs6XRBal6oYSWRsvHqbq5NavtvtPoBxB7WYJem2ZnZScrpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NtV7crni;
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48288606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 17:27:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48288606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NtV7crni
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5bbedcdafso10842574c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 09:27:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796318870; x=1796923670; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+89Bk60zP0XeIDSmSEQYvlx6Yvo/s6Y/vMpJdRZ6n3s=;
        b=NtV7crniHkLblPbu1WBeptFt97yIOr3O0a1bhSIEPSEGm0x6EQbdjEyc7027a1lGiZ
         RW1Cf+jfjOZv1SOdxdjYXixxP4fjiFMZH170S2/jWB2aOcTyMHcymw1jLmY4+Cd80CQ8
         ecRaAqHxN3MqwiSdi0YeJgLrm5pGrrbrL21HP01WMQ+PFSlZ0EztFAUQS4Kpg9zgtBEN
         pCz8M99AkH8SZ5KTTYzUv2HQ2TWudEzkVjzV2Gs/XuY6hYYkj0BmBxQWBHUlsPA2hQI2
         VXo6TldyqtCUBmvwpCBFJyI412pSKyhJGEM7Qe3D7u1hy1inv3Y5BzH4R1RfGL6sr2J7
         7Zdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796318870; x=1796923670;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+89Bk60zP0XeIDSmSEQYvlx6Yvo/s6Y/vMpJdRZ6n3s=;
        b=ieTvuFgVyQlw/kJ/xAwaDx2KZwLqUjp/a+IsiieREHdrnbzzGLD3AgoWfrJWQxUj1u
         3GTmpBZLK84ikq0JheMQ2Jn0egPkQHyFzIOm4Af8jfGRLBXmqrm8vT7+hjxpgPgzehzr
         kKoPCWaCeTnTiM3B2ZIzyJkqpu+KHVT/Ga0zgt6l8nogVMby0PIarHvwfqCeYDyZudAa
         sNTP9Nu5MA6RFygZhRRXaIdq9661UoCC5PpVf34dCUFdRqDfmb1oq9nPJx0rMs0sMZXh
         wi4/wwKeJHHB/vqHhawiQhn+AA2YAPvlXbz0yVToe1Fd1dGp9RRWHQEOjxHDKBunCRlx
         MsXA==
X-Forwarded-Encrypted: i=1; AL+hErEFBcSJV+zKLQcybOIVwvEbU1s/8nVT/o7f7Oe968OGAyGA7E9qmR65h2PQ1moVgez2n9TcF5uQpUBVVw4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/dE5em3POdlpQUn/696EZVI81tOZvdqO84xXWT5pMavqwbJVm4
	dnosdkc1RCPg9ahuOA5Hx2QMH3gI9Kw+9qNnVGKpCSZpW0SS8oQQvi1PDokNRxmuA2Qy7XvvRZ1
	uVmrVTNyCYw==
X-Received: from dlfz4-n1.prod.google.com ([2002:a05:701a:8444:10b0:1b5:d4a9:9c68])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:2207:b0:166:b307:5855
 with SMTP id a92af1059eb24-1b556688160mr63001218c88.0.1796318870034; Thu, 03
 Dec 2026 09:27:50 -0800 (PST)
Date: Thu,  3 Dec 2026 09:27:39 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261203172742.470932-1-irogers@google.com>
Subject: [PATCH v2 0/3] drm/nouveau: Three fixes from Clang warning audit
From: Ian Rogers <irogers@google.com>
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Lyude Paul <lyude.paul@maintainer.cc>, dri-devel@lists.freedesktop.org, 
	nouveau@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
	llvm@lists.linux.dev, Elkin Cruz <elkin@google.com>, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Three fixes in drm/nouveau found while auditing Clang warnings
(-Wswitch-enum and -Wconditional-uninitialized) on an x86_64
allyesconfig build:

1. Map NVIF_CONN_TV to DCB_CONNECTOR_TV_0 in nouveau_connector_create().
2. Clean up nv_connector and return ERR_PTR(-EINVAL) instead of NULL on
   the default branch in nouveau_connector_create().
3. Initialize primary_crc in crcca7d_set_src() for GB20x RG CRC capture.

Changes in v2:
- Split v1 patch 1/2 into two patches (NVIF_CONN_TV mapping and default
  error-path cleanup) and aligned the NVIF_CONN_TV case with the
  surrounding switch formatting (Lyude Paul).
- Carried Reviewed-by from Lyude Paul on patch 3/3 (unchanged from v1
  patch 2/2).

v1: https://lore.kernel.org/r/cover.1795106937.git.irogers@google.com

Ian Rogers (3):
  drm/nouveau: Handle NVIF_CONN_TV in nouveau_connector_create()
  drm/nouveau: Fix error cleanup in nouveau_connector_create() default
    case
  drm/nouveau/kms: Initialize primary_crc for RG CRC capture on GB20x

 drivers/gpu/drm/nouveau/dispnv50/crcca7d.c  | 1 +
 drivers/gpu/drm/nouveau/nouveau_connector.c | 5 ++++-
 2 files changed, 5 insertions(+), 1 deletion(-)

-- 
2.56.1.911.g883d8bcb20-goog

