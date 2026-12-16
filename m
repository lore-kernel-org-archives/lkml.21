Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797450868;
	b=P+cz4W9DQw7vYvfGQfTZMjg6EOEVL0PsFMy6ErbpVP+p10miKDech1QBJJk11tq2BZEy
	 H6dwbu4MM3964IaF2Jwi/1XLowP7eWl6fQGFO/9z2MBVKDodBtc+jO+U3mh8fpYDaS6AZ
	 zmSDTaut/gex8PbQV9qoJJ+GDco9yHio6ePWRdard3CoTr1vym0adEEEPaRMdspWccKrW
	 4H8qA/k/rOkDyxc9ecw5tc0zCey5VFBQz3t/DQmtSZ6geoqSXmS/9mHC265yW9RL+HMPC
	 s5FdFbbLJz+nbxMAF9egbB4y9djd1XkcIpccJAj2bcVDIKiGTM+vb29VFjVicw9CCGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797450868;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sf4P2B0vdYKCCXFZyHfNZfM+nu6LxZBcVEEbqHd6kWY=;
	b=V7UvQwDpTJMBXH9NbaVk5OgO1UQUnRAE/jzWjRI2gTkvOjI32M6B0IfQXfzSTa/AQ2ep
	 CesAPJD6WPVS5wMYbjy6FmCLf+WwvhMu9tAi57a96xFVQzrCtuoLOs6gmBWIqZqtF+hRm
	 OOnhf+xI9tO2plrwvgZNbkaiiTJmzz2g5TZ7yt77JSCaB7KalZhxHUIq7/KgzoOzG49/E
	 d8lSz4C+ULJ8BRKH7EoXfYu/6SzqteE7VRm5Qvghiwy7/IcbZG3g5rT5SQT6rIDdts6E1
	 3OZrNmh6oJvKtKMwOfMbzPcgwiHNesFgipS2rbyoQo1UYc6Gig5ex0BYnpi9IhncRzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NksVw4Uj;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8732E606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:54:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8732E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NksVw4Uj
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b5e1644e2fso1309812a91.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:54:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797450868; x=1798055668; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sf4P2B0vdYKCCXFZyHfNZfM+nu6LxZBcVEEbqHd6kWY=;
        b=NksVw4UjT1Sz42T1wTBxTkBWresfT+fjAwp8BNUYKJMT4y1Xu9CtjL+x8ellOsLD7O
         zwchZIDF2GXXI1hKgj2djPRKlJaeE/39Jn9ITKjfFMo4tJil2wkpHqMIlAT2p/eTYRz2
         n7g6wEfm36tv2Q6UqUmlLGF+u7UGoEdi+G9lmmrLxTRwo7l2JFYXSPdWayaLxM56Hpzq
         CX80O3bq/Pwbm5LfDU/ia1zyymUNtD46fTZalPyEitpU0i8FS5XNDEuBTfvQGvQGjfSq
         Y/szcITTR9yfijjlkYyeo7t0r9x+jMsdN3al5C3JLXbqYFBsWl/xPZyx0LwfgSIqnJPY
         NJlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797450868; x=1798055668;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sf4P2B0vdYKCCXFZyHfNZfM+nu6LxZBcVEEbqHd6kWY=;
        b=RGkr/0YYTgSrBUX7mqndUef9qVxOW1BA/rdWA+q3/yYIe7u1fqlIAH5bZH22Hz0g0t
         Z/NQSt5t5CwqN3N+bO4RH12H1lxbuVoju86gJE3taxz0oWzFRp7ktoVKgUsFHGtFHVqC
         tzibX2GC9JiWEuV+oJ1T/csJIGHFG3uCk+wpCWwHL6n9ruyJrw1iRbcYnpYWzu5bv876
         pzGoVad+9hZSRmQnHSyZiSHSIsSdgfK8wmh0DirD5jpUiHEd9IjtkRyiozMyEen02xS+
         059dMfIQt3zOMsiPFiojSrtnVq8a+Smuk2yXQgqnzWU7ejVehWQ1Opx8E8OB9PA+nfPr
         YY/Q==
X-Forwarded-Encrypted: i=1; AL+hErEycTNdIckkoOo+Nb/WuEzsY98kjMXDItXcwS1wXB+0J1zBQ20LhGemP62PAmP4V5s8ZJHMB8hW5shakKE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZz+PflCbF+6X0nc75645talBB9o3E3qardlbfNTUN02148zFW
	JetjVphUeDBHmerJ8/0KoCeE/2ZjKmb2G12GNycvKmk4Cf0dCKWopCQci5nv4VsixIE=
X-Gm-Gg: AZFdTZdOny0TQnoVCoK8ylpzepqXFu8wuiZbsgq6dk7JtpmYIpqVNK6DVmNk39yxTFj
	CIMC1anlXdnyU/kLIOM9GZoP8uEMX8sNFSPFWK2BXk7YLVSGMXW3x0DI2IOk7Xtq5R6C0KpYbe6
	W9MiLrEo17xqPSii70exBNMq/5fwK0s+qu/05XW4m+t+nP64n2oPS3g8I+5st/a+tXPXZpgkl8n
	BdfCWO4hKYunXxsTP7pGQ3jdvSLtPKcKBK/+KgYGcRvYspWAWHQHKgrXRcocwGIq7/PvUHEVm3d
	ajOFGO2LZwDMmM/8RXtjZkWSj/MXznvMM0VH8wP/gVn32zSdBGU13gveaVC6s1SbsgWZOyPPzoL
	KAmlTGuMYH4B2g0JEpgm1ArUAq7yq/TSSZQVStMalKWm1NHZy9NzAFLIjraGlaz0wZTudzY3YMe
	u1nO0/QBoUXUX7yFUOd+kI6ytdujgTdS0n3hPLaUvXoO6GthUmqg0uPG6kTuveqWpfpDylAccbS
	/kKYqmRl/icUtiDq8ZYG5nwfWTmPcQxxNqGeEodHOQRqNMAVZhxaQzefHdqJYmTJQh+BnvzT3xn
	4y8UPRmA2OggCrmOk7LbXTKa3ps/GfmB23VsccXoo230+h5PxNZ3wUX7JHwLvhL8vzurrtBhj2G
	z50fJU+UoUEKxtE1EKtzm10R9smVFvLVj/FXfvS4MRTH9zZJ7JBL/Q6KoLftxtZPXmSfa5jYMUj
	LQiLawnyp2wDhHIg==
X-Received: by 2002:a17:90b:2645:b0:3b3:b92a:aff9 with SMTP id 98e67ed59e1d1-3b94ca418c3mr2921655a91.56.1797450867770;
        Wed, 16 Dec 2026 11:54:27 -0800 (PST)
Received: from archlinux.localdomain ([223.188.117.216])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a563b0sm54106225ad.29.2026.12.16.11.54.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 11:54:27 -0800 (PST)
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
Subject: [PATCH v2] media: atomisp: Remove unused version header
Date: Thu, 17 Dec 2026 01:24:05 +0530
Message-ID: <20261216195414.7382-1-anandajiths2006@gmail.com>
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

Remove the unused version.h header and its include from hive_types.h.

Reviewed-by: Andy Shevchenko <andy@kernel.org>
Signed-off-by: AnandajithS <anandajiths2006@gmail.com>
---
Changes in v2:
- Add the missing period to the commit message.

v1: https://lore.kernel.org/r/20261216132522.10586-1-anandajiths2006@gmail.com/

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

