Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797427567;
	b=PD/XCD/oeJbtx1Lbsapf33gEWeEr/NdUdZFZhuE5vcSMXXR6xFhXJGtaYx6/Y3DswLQ1
	 eIURvg2PLckV0UOEeHhFwZPUjF0eYjAuiNzhNPAOU3WMWG5uJR/oCJZtx/4YrPABo2LJ0
	 RZnKGESyYtyfxBEr7anoKSSH3gHtqCIoDEAyRu9U0MTX7OgyYnoJ6yZxdxSlNUcjdozXP
	 q1Wh4/SHgPT4CFjkxRZ6zLFnopzQsor5EeaUhFcnDhrGG2tMkSurJZJh1iJ+DKa1P5VXe
	 530yW3IgrfdO/YnHx7N/TVfFuoGO8SauXD0Ym6RR2Z95vBy2/Lfu7MT6OVePdOAaM2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427567;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uc7b5OPh+97UFm6Q11r0yfKhXshES+lab0zEs0HwNhI=;
	b=HOSUcbRVegvrdxpjb3htGMUbxoghm7kFWTTd97rv0PBPHYjYVBbNzNL3WHzTbVThW4ip
	 2gDa22LJEdGy4RJ8wfPZ2lYzz3WK7TpvpbmgjiwzY0vTHJ9ctUkG3HP/xHhgv5FFav1df
	 3L/zax4hndUSxurOERlVane8K7LDRKEOZZt7be15mX7aNppFujCOGOdO+WEpk7+GJwijZ
	 nccQRkOVIFDRphevlKWXWiTZ4mdqlK0Sk7fEvpCKOwZJtJ5qeDvpVS9mYvi2n7uJw+lNL
	 W+d8QyQLnWMGZrLYLRj4WCwgcAcGkf5n+fK6Vp6u/JhpPNR68SU9GCOq9Ipa1M8ruLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wQZADTRN;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13849606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:26:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13849606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wQZADTRN
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8b2f59de176so1281551b3a.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:26:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797427566; x=1798032366; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uc7b5OPh+97UFm6Q11r0yfKhXshES+lab0zEs0HwNhI=;
        b=wQZADTRNzAQbWkk9UvWotoM7MyG5iFZqBYdlr+SjsGY2GIuS9MDigNWwGjMH0wSWtE
         QqRXQl+uJpZIfE8EDum5hns2VVxiG9R3oCqhHUasjat9z6PRJQglQoL55drUmUW8qiKd
         O3hFgccbzGVfFNjks/7oVlJUhb3YPeEDx+5EKECwTlo0swwioVJKtK5TDagGFYr9U6aT
         sxKnaZiS89zT0r2WVAwO5AUQjXmuzIiWwXPyDZPEZo9DfGH//qdY+D6ZGeGFg6rM9imT
         cEsIml4/xnEQa6a6/V8bvGeuR1jrthupPqJ6AWVmikuNXcaq9laTQciJ/jY4ag3RI3bZ
         BGVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797427566; x=1798032366;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uc7b5OPh+97UFm6Q11r0yfKhXshES+lab0zEs0HwNhI=;
        b=kgNd8szgP4fm3gUDoJ+3JF/w3ClmVoMxmZ+TJJQRwXOb6LA/+KTwp5egZGowhKvnQn
         /TeAr/pTncCa0oxgOKBBBgoHSbdev8X+sNx8ox508Y/XJk/5PYQdSN6ip86SHtySkLLI
         doLz/rVS3P3bsyKJ2Y7veWogdlvzRV4WBVQB0magR8FivpIL4Qh6Ohzd/vmPTxqB7/+V
         G1V48GdC3dvCptBTzwEYlRKEcszDFM6VWYiCZnnkF+/mB2pLzAn20Ki12CRnI+/+Ukk/
         Yj6gkyx2fUSO88dfRvHPV0HLHZsq8pdD67rrib8J6xLDUchw58LMT/cqsz1mtpgjfB0k
         EvOg==
X-Forwarded-Encrypted: i=1; AL+hErFHHdDd8+LzpL4dN+bUjjwXsz/8cK9bD29NEJ/OMHpmieKvFKXvxTUZBkJN97xySYGBB+TQgit3h2kbvek=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6ZPLjLmhqPCv72kRlglDlMzj2ScFZccrJjJjCkd6SgwSZshXa
	SYrLZEOpT9tgXq5BIsmXbpnvO9XWoUc7weTuyx4JIeYkf3TgeKJmF+BS
X-Gm-Gg: AZFdTZfgy8q+8w0sqlTqaWRfSzgANFcnopYsg9xtt6qbC5bx5u1lXKEpzQrHWrTWmQF
	wkRt+cp7H/vW0woGZUwNpfrKTj07ZXltvMgDAFiA/QF9lCii1A6yTF/Y98CdSIE5bgLZVxD4tec
	rRGEodr1mehqXF01NgZJRFay575g17Zjlemn42yqYnfKnD/Hl7bFO/ZYvkjbLSisO1eQs74l3kY
	yduCB1GSgcl97YP0FqTcbYlfM+H2UF7z7qDgecGs6i4FrndT+FTGBMA1LVMxcbR4qMMph+TD+9t
	R1tUxA+jnYOiBrFYHapBbbn5YR5Zx2p4HIoPV8QmgB8OlRQmvMcEQ4+N0f9K0DDfTitJAYp3DB1
	5frRxE05GwyiJwL16egfyFckQTy34rpWp2AV0Uk9Sbkgnf3pDMxtsFlK5cX1f5r1/mpxxRlQcLc
	j+FkMZSBCTu4P/1ciHvXyw1JxI4Z4wbCt0fwwVOI6L/p9ew1ArNyPR4ErRx7/s1lACSvU0QyxvW
	UR08AwbC0lM/oBEb1wR5Eah8WoM0S3O+s83wS88Q8ZdTQNF5C4jtwwY+uiy3i8Sdg37qVHEEjnd
	RzTagF1YMQHw1IFY3X5gaHVM4J8XjQKuZkEzMLB61IWxEUolk7WSrs+ElkhUqgEgySWwQA1Q1Td
	ABjomhYGOAi8khCo7739/73YyRMmPnxNYZlfcUm0G27dpRq+AO9zi/3mBfWL4HTzy68aIHVuTkx
	0Z3ehhV6a4Ik/P8ZrDha5Xl0eJ8h7w
X-Received: by 2002:a05:6a00:2e04:b0:8e4:311f:4f3e with SMTP id d2e1a72fcca58-8f0a45af29amr2079973b3a.52.1797427566076;
        Wed, 16 Dec 2026 05:26:06 -0800 (PST)
Received: from archlinux.am.students.amrita.edu ([202.164.151.178])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a2b0f34sm5407089b3a.41.2026.12.16.05.26.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:26:05 -0800 (PST)
From: AnandajithS <anandajiths2006@gmail.com>
To: hansg@kernel.org,
	mchehab@kernel.org,
	sakari.ailus@linux.intel.com,
	andy@kernel.org,
	gregkh@linuxfoundation.org
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-staging@lists.linux.dev,
	AnandajithS <anandajiths2006@gmail.com>
Subject: [PATCH] media: atomisp: Remove unused version header
Date: Wed, 16 Dec 2026 18:55:14 +0530
Message-ID: <20261216132522.10586-1-anandajiths2006@gmail.com>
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

Remove the unused version.h header and its include from hive_types.h

Signed-off-by: AnandajithS <anandajiths2006@gmail.com>
---
 drivers/staging/media/atomisp/pci/hive_types.h |  2 --
 drivers/staging/media/atomisp/pci/version.h    | 12 ------------
 2 files changed, 14 deletions(-)
 delete mode 100644 drivers/staging/media/atomisp/pci/version.h

diff --git a/drivers/staging/media/atomisp/pci/hive_types.h b/drivers/staging/media/atomisp/pci/hive_types.h
index c5c5ce3f2228..471b09bf391f 100644
--- a/drivers/staging/media/atomisp/pci/hive_types.h
+++ b/drivers/staging/media/atomisp/pci/hive_types.h
@@ -7,8 +7,6 @@
 #ifndef _HRT_HIVE_TYPES_H
 #define _HRT_HIVE_TYPES_H
 
-#include "version.h"
-
 /* boolean data type */
 typedef unsigned int hive_bool;
 #define hive_false 0
diff --git a/drivers/staging/media/atomisp/pci/version.h b/drivers/staging/media/atomisp/pci/version.h
deleted file mode 100644
index 90688034c491..000000000000
--- a/drivers/staging/media/atomisp/pci/version.h
+++ /dev/null
@@ -1,12 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 */
-/*
- * Support for Intel Camera Imaging ISP subsystem.
- * Copyright (c) 2015, Intel Corporation.
- */
-
-#ifndef HRT_VERSION_H
-#define HRT_VERSION_H
-#define HRT_VERSION_MAJOR 1
-#define HRT_VERSION_MINOR 4
-#define HRT_VERSION 1_4
-#endif

base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
-- 
2.56.1

