Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796318193;
	b=UGC6Ivz1wfWEJkT8/lFRsVWPM6uyrfOb0yTBmGuFMYjNGLSWHUATvdpP9eaeZc9P8t0y
	 iS88eRCvIdn2G1Hcb5iOJyyvxv8J55nSs//Lpy3yqGmY78jZNUKEkKzRMEBSppUjwDOAp
	 917OZtvvzGZKAQluNFyzRpg9pQ/j9OgUXPEQcKlP/fleJzSi1rK7qobjjXXC6mpOSWtnU
	 MrpFXJvv0MtoBbAHKSVEY8cGACUgyqNavcL1qNarquzxQYPUch8HKOh+KO1WnJ1OOPR0z
	 r1A0rdkLXpQoJLs/o9sfnf7UeKyoWMcRCmsc6f2P/9nu9kp17eMtF+SZZ2inSYZKNqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318193;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=4vQdzmGlgA5hbN5vbGAblfqOXD2NLcajL9R/J4oZpFc=;
	b=LKnpOaL2VsY4acKJJJHzdCJOFKzsn6ha0yY/ED/e5ndwwCZe50S/PqdClqkOhCXZK6gN
	 xgNXBt6AseCASj7G7Dc39DFZi7w2n3ADIvn5uuzvCicofB60WdeJfW1qFNgGTpjy7aKAD
	 jdOmVBmC5e24V1Wv95iDui7M+r9/Tshp7F7Wtlj9PI/BMaDtkJcY6uWLVsnrTpRlNVi9Z
	 XKCjj2NuptMABWnxLBp5jRpM/HwAldfdQqpBho3wTBvr8EF/ieTG1+6BF84UDrdQ2IMOG
	 94wGFxdmad6wVs0o3zzkbhHSIqibuoh8WffI0Y1OoPvF1Mby+h8Wdtr19ZGfCI90hKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XNVHrZi1;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78FEA606A683
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 17:16:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78FEA606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XNVHrZi1
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386ad819860so14564260eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 09:16:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796318190; x=1796922990; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4vQdzmGlgA5hbN5vbGAblfqOXD2NLcajL9R/J4oZpFc=;
        b=XNVHrZi1Uq1Ved8F3p0pPFJ4hiPK0+dc+CmrUMnfDYs4fC8PMb67wlC2lsnkcCmHgZ
         xsZP5yjVF7O71wjgm8OdDLzCUTGvQNVO2P6BAJWHLcwuVd1GadNelADRMpwaqVkHOVpA
         iJ2CLKlOVwaD1feAKLCOyFJ8t9fMA8lqLb0gJcEP2SthL/lXhxQ7/el1FofIw5LM6XTS
         iekMxgKMqgh13Bkicmg3OtQluvBAcUHDzcfEJPsX9YxaGrDjjc88jtEIUGRgAe3bdR9m
         TUlHEkoYOk8osdoUskwWL1GTqSPBdNZusCSF5grSZ6tNY0f8iak1gSviApDpXTHa10si
         cbcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796318190; x=1796922990;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4vQdzmGlgA5hbN5vbGAblfqOXD2NLcajL9R/J4oZpFc=;
        b=egHAXocC/I35Kk5k8Juyz0EQ3hAwHTa5qJ7q7SW7in5165hqLCX2u5oMelceJ3BGnT
         Wc+AJ5/FDSOXhIhDV+jgU4oHLdxgMdwqTF+Qf9tfAq5jZYjPrDR16XLNwlJ5r4W5nfmo
         3pNSpVnx3It5qhcLgJIpUHko1Y5rL7O9rwSQwK0275HfWNEb8DSxcpNhQvc+Qhvz21L2
         pGVc1d2YlerrSIJS0x1pCRRI6fZEPt17fg3lXSSY23bZwaFJ6BEvSzGKKu/PRF6oa3xB
         R1Csx6QJWh49G7pZzORl6pv5cfp6eTWeUhzrJEb+LP6piTCvFkaepc0dlKYro6ZrVHJ7
         wk5A==
X-Forwarded-Encrypted: i=1; AL+hErF/Ue3Wpvx+TJrgY+gexLal1j8lz6K6bA4Ph9WlpiinMBHgalVKzu5CzIzgP37JppVEuvEgLVHquRRNToY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ZO4iRFkORn1vYsBBVChzCnvQvEJg5/pVk+n8WhEBrxvzFDeYp
	RABNzc8DMbxHMulBNq179Q1BWnhGOFOhrG8h4XurERjq3oIjiun9yMzBq7W/I1yKHj7Ut5Klauo
	0bqSXRVOrug==
X-Received: from dyba22.prod.google.com ([2002:a05:693c:63d6:b0:385:6092:b1e0])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:ce11:b0:384:fe97:8ccc
 with SMTP id 5a478bee46e88-3856fb58443mr47689428eec.29.1796318190213; Thu, 03
 Dec 2026 09:16:30 -0800 (PST)
Date: Thu,  3 Dec 2026 09:15:42 -0800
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
Message-ID: <20261203171549.438355-1-irogers@google.com>
Subject: [PATCH 0/5] media: Set missing .owner = THIS_MODULE in V4L2 and D-PHY ops
From: Ian Rogers <irogers@google.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>, Hans Verkuil <hverkuil@kernel.org>, 
	Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: Nathan Chancellor <nathan@kernel.org>, linux-media@vger.kernel.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Five modular media drivers omit .owner = THIS_MODULE in their const
struct v4l2_file_operations or struct phy_ops definitions, leaving the
module owner NULL for chrdev_open() or phy_get() reference counting.

Split per driver to simplify review and stable backporting.

Tooling note: Found using Clang's require_explicit_initialization
attribute; an AI coding assistant helped audit call sites, verify Fixes
commits, and draft the changelogs. All affected files were build-tested
as modules (-DMODULE) with LLVM=1.

Ian Rogers (5):
  media: amlogic: c3-isp: Set .owner = THIS_MODULE in
    v4l2_file_operations
  media: rockchip: rkcif: Set .owner = THIS_MODULE in
    v4l2_file_operations
  media: rkisp1: Set .owner = THIS_MODULE in v4l2_file_operations
  staging: media: ipu3: Set .owner = THIS_MODULE in v4l2_file_operations
  media: sunxi: a83t-mipi-csi2: Set .owner = THIS_MODULE in phy_ops

 drivers/media/platform/amlogic/c3/isp/c3-isp-capture.c         | 1 +
 drivers/media/platform/amlogic/c3/isp/c3-isp-params.c          | 1 +
 drivers/media/platform/amlogic/c3/isp/c3-isp-stats.c           | 1 +
 drivers/media/platform/rockchip/rkcif/rkcif-stream.c           | 1 +
 drivers/media/platform/rockchip/rkisp1/rkisp1-capture.c        | 1 +
 drivers/media/platform/rockchip/rkisp1/rkisp1-params.c         | 3 ++-
 drivers/media/platform/rockchip/rkisp1/rkisp1-stats.c          | 3 ++-
 .../platform/sunxi/sun8i-a83t-mipi-csi2/sun8i_a83t_dphy.c      | 1 +
 drivers/staging/media/ipu3/ipu3-v4l2.c                         | 1 +
 9 files changed, 11 insertions(+), 2 deletions(-)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.56.1.839.g22a8290db9-goog

