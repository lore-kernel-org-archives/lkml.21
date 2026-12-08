Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=116.50.58.190
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796748475;
	b=SV5hjoB/QrtJp7Zpdq4ccmkUOwFa9oB0OjZc/jxdvhvs5QoK15MljsE/EpHrzXQOpH9j
	 Ypt62X7up1ELrpdyD2j4xdbTZvbOF+UoSFuppfVfkd9Hz+i4WdZoSVCrXJVr9H/TWEKST
	 DyRdjlVPNifUDaeuu7sE5sPWzV+WcrEznlmUhlS8JtK9deWHEYKI1Ub1ZuZeaILZz2Psd
	 qZmH6cYK8dmpscQ5CnZiATnzzsiWO4aQSkurhWRB7sx+MmUQqVJFf2gNWZp5bT36q2mOA
	 HoeyNwzCZ7rxg588LEfO+skruDdLyxy+Msb3ReNa8KXtRJe22iX9VBWTeI7qp9bOlnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748475;
	h=DMARC-Filter:Received:Received:Received:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-MailControlDKIMCheck:
	 X-Forcepoint-DLP-Email:X-MailControl-OutInfo:X-Scanned-By:
	 X-Mailcontrol-Refers-To:DKIM-Signature;
	bh=LpPB1S9l81dvDWwVeG8m58m8x1lJaj88ZPc3OKwsoFQ=;
	b=AdNiA5CSqICoTI2If2taHVVxRHxci63+BZ6wtmczufzmtdgAQba6YplUnFqcL9Thkar3
	 9FgFXoasIKSmoe8eETBSL8js4NRMMu5y6993NXILZBpRElzesVTtNlKh9HES+haGrdGy/
	 U8sChqARUlsi8FncMAqopINqaVq0UaQN9LZiaT6btwB+3Ene7A4aaGvdseMoSgSYsAz5z
	 PZvhgIsoQ6SGVbJS7nhUXFJvfG7ZyYBG2Hqv6U9+cpIZFac5hsAUwEW5O9K3kPP4Oz8TD
	 +Py11s4EsIFK8m3TXtzLg9PjJrPhvKd7W9wyPwNR4rZ2uPbd9bF5ffOkg+IxGMKDrGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linecorp.com;
	spf=pass smtp.mailfrom=lycorp.co.jp;
	dkim=pass header.d=linecorp.com header.i=@linecorp.com header.a=rsa-sha256 header.s=google header.b=kqrWsU72;
	dkim=pass header.d=lycorp.co.jp header.i=@lycorp.co.jp header.a=rsa-sha256 header.s=fpkey82084-1 header.b=Q5B5T1BQ;
	arc=none smtp.remote-ip=116.50.58.190
Received: from cluster-m.mailcontrol.com (cluster-m.mailcontrol.com [116.50.58.190])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E9C4606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 16:47:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E9C4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linecorp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lycorp.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linecorp.com header.i=@linecorp.com header.a=rsa-sha256 header.s=google header.b=kqrWsU72;
	dkim=pass (2048-bit key, unprotected) header.d=lycorp.co.jp header.i=@lycorp.co.jp header.a=rsa-sha256 header.s=fpkey82084-1 header.b=Q5B5T1BQ
Received: (from mailcontrol@localhost)
	by rly16m.srv.mailcontrol.com (MailControl) with ESMTP id 6B8GlgPH1462876
	for linux-kernel@vger.kernel.org; Tue, 8 Dec 2026 16:47:42 GMT
Received: from rly16m.srv.mailcontrol.com (localhost [127.0.0.1])
	by localhost (envelope-sender kenta.akagi@lycorp.co.jp) (MIMEDefang) with ESMTP id 6B8GlYdS1462816
	(TLS bits=256 verify=OK)
	for linux-kernel@vger.kernel.org; Tue, 08 Dec 2026 16:47:42 +0000 (UTC)
Received: from localhost.localdomain (localhost.localdomain [127.0.0.1])
	by rly16m.srv.mailcontrol.com (MailControl) id 6B8GlYCj1462810
	for linux-kernel@vger.kernel.org; Tue, 8 Dec 2026 16:47:34 GMT
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by rly16m-eth0.srv.mailcontrol.com (envelope-sender kenta.akagi@lycorp.co.jp) (MIMEDefang) with ESMTP id 6B8GlPF41462676
	(TLS bits=256 verify=OK)
	for linux-kernel@vger.kernel.org; Tue, 08 Dec 2026 16:47:34 +0000 (UTC)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386a65fca25so7491935eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 08:47:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linecorp.com; s=google; t=1796748445; x=1797353245; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LpPB1S9l81dvDWwVeG8m58m8x1lJaj88ZPc3OKwsoFQ=;
        b=kqrWsU72ipau9qmgt6HhFFhpn/qbU/uHjb/qO3EYRq0FyDUNYsPd8bV7cUCykXBJ7r
         LSSQMxe85tGVNSQ1EXvaAsQDQyiRL18IzwJ9+/w/csWD11ayO5gp2UTRLYP7gokSwlTV
         0WBC+kfjod3D40yCBn9I6mGSmM90AoZ2lnf+s=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796748445; x=1797353245;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LpPB1S9l81dvDWwVeG8m58m8x1lJaj88ZPc3OKwsoFQ=;
        b=wMktN7Q/Amgy1gkW1b/aTC6MdhcfU4dFDwwUhLn2dt5+TC5L+z6adf6VfOLEyy6IFM
         99Yi9WdiCI96Ir7oErSG4sKVnGFgIebECCSal3klhi20/aGAR64xPdUVmXEkcjbsIH0M
         /DxVD84sbNJc08KGKdUP1ivcJj5h+lDg+YfJS8AjerhMbduzo/JwWg2fvbOnBIQ4H9c8
         5meh4tkzegAFIu40Scmv8tiGHh2UUlomw9RdyXCI/6ywnxD0rKPOJBZzM+CWAGLrfrf7
         8uVxLWv+KfhYYgwyB0dQAcrtpW/LBxAMQHfyaqfSHOdxRAC7M4NCcf6IkOjuXyjLgpuE
         wZVA==
X-Forwarded-Encrypted: i=1; AL+hErGwaEVnZfDQMNAUx0LoPo2s7kZrasI9pHj5NIEOtnD1sfSATjNmm8Zh5Xz4yev+o3S5Tf72NINs/A4/1+s=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Hg6Hx6lDQR+KNm6YXyaZ9z8foLmiwzFJvJsMPdoCjSYP1l7A+
	bW6H9I9pDkDxnxIDoApzfTA4H3eJaxRALcD0Nev/VWTHcP87nMEHyKX0EPVVRE8EzUfyrVX6Ld1
	FEgHpM2t8nndBjKJnHptz0kkZmNW1AQN2tbQaTXVKV9lxVf/HguAx/hwIshHRkLgjHhxDUCvVT1
	4UDVQOe9HrmRnCkTM1
X-Gm-Gg: AZFdTZed3MkxgyN4+kION7IAIm3WVZ3QH7jx3BsqgAdOKNSqkdrFBt9+cQmW+/ByA9J
	kGrZdLMgmdj/DmG1hCZX49luy6kvfmdrv9JN1t7UmNW2Z0Ezpbq5290oSb2VoaWLxkoEXlv/SYK
	FEr6xE/Xx833nE4Mo/LM+dYnVqcNbYHEHR+PMseV1kmPft8ReV9XtfL0AuxDR34qUs3ImAw3aK/
	zlN5Pgqc8VJOqXdMV0qs3dB0gCmzNzqZR0CCzN/G2KoNpTzfJ8j4KNbwWxOGea8gnYiCmZWKZ73
	PjbR2ZA7fv29+eAsUADfMIk23uziotY+GoGIS7kqcmAsS0VdqiOB0pQ1BSnOf36BKttS/xng8+R
	SY++zB8m/DQNGIn5bJmDSMjvn6XbRjOY8fEcKGvKcsmHX+qtiGtlAM+5dR92hj8s=
X-Received: by 2002:a05:701a:845a:20b0:189:d6bf:7eaa with SMTP id a92af1059eb24-1b5d70e16c8mr14562337c88.16.1796748444739;
        Tue, 08 Dec 2026 08:47:24 -0800 (PST)
X-Received: by 2002:a05:701a:845a:20b0:189:d6bf:7eaa with SMTP id a92af1059eb24-1b5d70e16c8mr14562299c88.16.1796748443878;
        Tue, 08 Dec 2026 08:47:23 -0800 (PST)
Received: from [127.0.0.1] ([103.2.246.231])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6487115sm43770170c88.15.2026.12.08.08.47.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:47:23 -0800 (PST)
From: Kenta Akagi <kenta.akagi@linecorp.com>
To: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
        Chaitanya Kulkarni <kch@nvidia.com>,
        Ibrahim Hashimov <security@auditcode.ai>,
        Keith Busch <kbusch@kernel.org>
Cc: linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
        gerencia@idkmanager.com, mlombard@arkamax.eu,
        Kenta Akagi <kenta.akagi@linecorp.com>, stable@vger.kernel.org
Subject: [PATCH v3 1/2] nvmet-tcp: fix stale comment on NVMET_TCP_MAXH2CDATA
Date: Wed,  9 Dec 2026 01:47:12 +0900
Message-ID: <20261208164713.9536-1-kenta.akagi@linecorp.com>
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
X-MailControlDKIMCheck: cGFzcyBsaW5lY29ycC5jb20gW3Bhc3Nd
X-Forcepoint-DLP-Email: DLP-Accept
X-MailControl-OutInfo: MTc5Njc0ODQ2MjpGUEtleTEucHJpdjptN2zaHICWt1ctjHjS+Pz58TcY/doFcxGAxhrKMCHusDXaFGDp7iEEwbvmqhVeqge9obS5wNLTiJi9vLB1huLT4U5kIjzwEJwQaTq2J1g2uORQEyaEsD0IYU9aXGfBn33TBXq2QPUk1Fpi8PiTR+xGc2NVFNRR+QyOni2fDm71k6uBGXK61OKhJazdUaMgwolKHSeMnHddBN32Iw65UVOpPKPOrkqDJtgtzRxqciwfIe435KWjH3eTJMIu+2ucVNY9fzel3XPXqPfTtlejZ73Q2iKMYZzTn/n8CAgcwM+XlIoeQVKLGq50LpNK7VcUbBDWZ6Eh4RB9OIQ2Mh6/CiyA
X-Scanned-By: MailControl 20261030100711 (www.mailcontrol.com) on 74.125.82.197
X-Mailcontrol-Refers-To: 6B8GlYdS1462816
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lycorp.co.jp; h=from:to:cc:subject:date:message-id:mime-version:content-transfer-encoding; s=fpkey82084-1; bh=LpPB1S9l81dvDWwVeG8m58m8x1lJaj88ZPc3OKwsoFQ=; b=Q5B5T1BQElHgpv4MShTF0GXVbdgmvvwURtXfZwja2IIfPFkwA+yUCdB8kv5kiAn75zfi/3tmQ9CMFR0lvVXzrw85w1KyAGAfBif33oBcicy2Xc2I8aEUM8wbxttwSEy3KyH/cFcmHhAB4vNAhRU9W0UCVU0d0pGUVt3BDciCwLUHPacrA+dSGpm1ZyIDT+d9BS+e/OPYiNJY4nhGdLZNlxOdnfeGglEc15h0dFkW0yMn/dvj0U5XeM2lkP/cYpMW94bcax1Zl/RzFR7wtAb3PM6344f8jjWDgrcIL37ejPKmPLfquCXM5EjldVh1D86oXcSH6oqlX5RhRPHLFbVkmQ==

The constant is 0x400000, 4 MiB, but the comment next to it said 16M.
Use SZ_4M instead of a value and a comment that can drift out of sync
with each other.

The limit is unchanged at 4 MiB.

Cc: stable@vger.kernel.org
Link: http://patch.msgid.link/179013720383.9364.11263428288753603011@idkmanager.com
Suggested-by: Alfonso Kuen <gerencia@idkmanager.com>
Signed-off-by: Kenta Akagi <kenta.akagi@linecorp.com>
Reviewed-by: Alfonso Kuen <gerencia@idkmanager.com>
---
v2: https://lore.kernel.org/linux-nvme/20261207102116.70518-1-kenta.akagi@linecorp.com/
Changes from v2:
- keep the "arbitrary limit" part

v1: https://lore.kernel.org/linux-nvme/CAHAfc0cDXFSNcm-ekhMLjw6VfCV+3P_MfmxEFSXGvByjdMyrvQ@mail.gmail.com/
Changes from v1:
- Use SZ_4M based on review comments.
  - This is mostly a resend of Alfonso's work, except the include placement has
    been adjusted so it can be backported cleanly to v6.12 and earlier.
- Cc'ing stable for context on the subsequent commit.
---
 drivers/nvme/target/tcp.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/nvme/target/tcp.c b/drivers/nvme/target/tcp.c
index 8a2e0e056131..3a6ac459c583 100644
--- a/drivers/nvme/target/tcp.c
+++ b/drivers/nvme/target/tcp.c
@@ -5,6 +5,7 @@
  */
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
 #include <linux/module.h>
+#include <linux/sizes.h>
 #include <linux/init.h>
 #include <linux/jiffies.h>
 #include <linux/slab.h>
@@ -24,7 +25,7 @@
 #include "nvmet.h"
 
 #define NVMET_TCP_DEF_INLINE_DATA_SIZE	(4 * PAGE_SIZE)
-#define NVMET_TCP_MAXH2CDATA		0x400000 /* 16M arbitrary limit */
+#define NVMET_TCP_MAXH2CDATA		SZ_4M /* arbitrary limit */
 #define NVMET_TCP_BACKLOG 128
 
 static int param_store_val(const char *str, int *val, int min, int max)
-- 
2.56.1


