Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797085312;
	b=Kj5ebcq45ZGyMJFeiznYWtINgqOObwFlfi5Zo6zK3RL8TThXy9/qCkvF+dc8aErfL5Ol
	 +D3yvxTCYtJ9tIf9n4I3Foa40mCpO/x53WavZpGoKf3CMviQmJLd7OXSjHZoPvALIhGll
	 loSeOuDiihPTpxKB4zmZOk7Iqm/XvcmA6E+UP15gP8KNZEQCxyeJO9s6fKxNaHO9F4ctR
	 Np6cqH3hH6o8ac0RdIssAv/L4zmXrVIduZKU4K3WLPqa1ldIIvzma6vUcI5BVseMsYZpl
	 Mm+MCBBxObvQOi73NEAdaDRqOvfYx43gVFCSqcQnVU2Jq3zZXNIwMwWt/hCiKyPwEPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797085312;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QGb2TITVP7QJ/QKbujk4O+dbSaGU7yjtJHsX2b5Bz24=;
	b=e2v+dhBKDYwiz/ufmlOzGlgVTWTMOsmWNwK5WGmvZzjMdphY71e9CrTtVPFfmkKoWl4M
	 WwuxYyS9t7/ZOd90O97PCz8fjX1YZx7w+BRaEMW77B2jLUPma/38m0D6fo13Xj6urpIc3
	 ElNd3gR+Z0JT3KLWGojfsj6gZfgVuEZ/wZOORK1I7LD1W+eZReApYLG2XR04P8+vVfWLq
	 yiyejsXs0E2kQuQikd+hSGkThAwt+Vt/EMN6CC0HDROw6ZwJIZKWfCSDlW4HbPLyFjaS3
	 6bX/jLt1aO4mZQkWPng/43zrd2IPi7M47jl+BiOTp7jdkAttH5Nq143gRg7eX6GBf5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=lMxynsn8;
	arc=none smtp.remote-ip=209.85.167.172
Received: from mail-oi1-f172.google.com (mail-oi1-f172.google.com [209.85.167.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A0BE606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 14:21:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A0BE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=lMxynsn8
Received: by mail-oi1-f172.google.com with SMTP id 5614622812f47-4ed6d69bdfaso1202786b6e.3
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 06:21:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797085311; x=1797690111; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QGb2TITVP7QJ/QKbujk4O+dbSaGU7yjtJHsX2b5Bz24=;
        b=lMxynsn83dSr9yUPP5H9rUCo10rR31arsSD9b/LfxS4bRUyAnhXP2/TlrNaGt/emUX
         zb9PnysJTR1eNO6jgicBM+KgIrpJ1L6hb1qVUKIiZ0O+vfUllU3tuw7Y3Du9c+RZ39uY
         Ixym8eyVN36RtmFlScznc/p+yZTATKbAKT26pSzPISasnSk/8NsfjVa3dwKW69IQuybw
         NGMJNPK5BDLaAp+KdLKrEC4YtUdlXC66fEXoaHyI5bJNkKvMDxzh+0uwLS2n9Ukps0SH
         IhR9mjtbuzZ0SsBm9G51BdG5AWAZTIn1TagwuyhB+xbqiBy1kOrFMZsjDFzSTugNS6xN
         TRSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797085311; x=1797690111;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QGb2TITVP7QJ/QKbujk4O+dbSaGU7yjtJHsX2b5Bz24=;
        b=T+bwtKllsjMoU62EySQ4xFHmh8bQ8idmpUm3N/EsxJQU8MVIUeEm76KgL+7ovxBibw
         rMYe+KTDBKs22o8WUwuWJOfoxdeHEk0djdWgr5j5MuQFNZVE0IsZTIPJ80Rv7fRVBzhq
         Z+vZx1aMYpmEhguWha8PkEm8NAxCd1oZT/5BqergVSImZ4ELCBy9akyboW7tZPLGECZC
         kTD1ZFQcVZgUjYgPcWGUYQPm6XC/apmGVxc9DJIH1IY3NorLVqQ7IOMYBmP9AV5rtZc5
         R8hJCjgFmNYPeKmthsni+CZwZviitCZhFW2etZ6Tbz6zpsNjques22Sr0aouRA8+280x
         X4DA==
X-Forwarded-Encrypted: i=1; AL+hErEUAcA5MgdUSRFtzyPo/GEyxn44XHSJ7XMwqx3G7TXvn7krZvV2k49N2BPYIxcb6O9mVUqm/y3uXjOs8Nc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/h9CkHQcU/P0kPb+TDVvDq/tstwGHroatr5s1BRMTXHLsOixbu
	8r/mYCUHDBavRIlpq9OBxQLvOm1/gQ3kl0a0VRIU3FZn/r9qVW5lZ5vmxgPzrSeAUjo=
X-Gm-Gg: AZFdTZc/6U2mxvkKk19TB81SxeSDCLCTF+ILsHjVNRtTUO8yjiZBz7ZKkS8hw0wBIIO
	URZ55IFsn/+gUKGqzCSrX4kXjh9RFcMGeSXAJipz8xYc035dX+ZBJ0ZKQMv5y4gCyrq1kRViNSP
	6sdqO87rVkvzF//5cgbgJ75RnN7nkCpEJH6Uy26o+mfBwvP97SugpmzrPhBNx9tyttVBT9UcJC5
	tR1ayKD5oqgmgyMNnXd+d46cJrRHnSL3V7V2m53anvcKS6Wz4ZNg0iAWFjKabfidBAT9Y1Y1vhq
	UZG5WupaFyYiDFLV+0sdht5vsjRhVBMUsLgtkIb+NDuPRacWwYY4Km4uyoU87GqaWxUcStx4yU6
	sBA96Posn7WcAif+yO6Ifuj44ThgGeHVXvhc2iDndwYVUPi8kBtebmQhuLi77ojEwcaXtP7RIEW
	87+nc2r/Q6oyBYAXBMH9+GbEdV6adi7W9dvNQiIUALZWMarlFFjbtD/jLDz2ovJZDmA+BrSNAgp
	s8+0Wfq9KktN2I1hzI58d0l451MHm5KZkaRP6Fh6jaeNMeuGZjBj+V5bCjg0YDiIOEK9jacwlOG
	VI3L7aKOyXke/DNrsP6B2eFeGO4Yoa9MpQvV
X-Received: by 2002:a05:6808:bc5:b0:4b9:e88f:89dd with SMTP id 5614622812f47-57fedc7a62cmr1423874b6e.43.1797085311312;
        Sat, 12 Dec 2026 06:21:51 -0800 (PST)
Received: from zippy.localdomain ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fe71b0e78sm1357232b6e.11.2026.12.12.06.21.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 06:21:50 -0800 (PST)
From: Alex Elder <elder@riscstar.com>
To: tglx@kernel.org,
	radu@rendec.net
Cc: mohd.anwar@oss.qualcomm.com,
	lorenzo.bianconi@oss.qualcomm.com,
	danielt@kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] irqchip: include "irq.h" before "irqdesc.h"
Date: Sat, 12 Dec 2026 08:21:47 -0600
Message-ID: <20261212142148.687154-1-elder@riscstar.com>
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

My #includes are typically listed in sorted order, and as a
result, <linux/irqdesc.h> is included before <linux/irq.h>.

Unfortunately, <linux/irqdesc.h> does not itself include
<linux/irq.h>, even though it needs the definition of the
irq_common_data structure (and other things).  As a result,
any source file that needs <include/irqdesc.h> must include
<linux/irq.h> *first*, or errors similar to this arise on
(at least) the x86_64 build:

    In file included from drivers/irqchip/irq-tc9564-msigen.c:5:
    >> include/linux/irqdesc.h:82:25: error: field 'irq_common_data' has incomplete type

Move the line including <linux/irq.h> up to avoid this issue.

Fixes: 50116671ec439 ("irqchip: Introduce TC9564 SoC MSIGEN support")
Signed-off-by: Alex Elder <elder@riscstar.com>
---
 drivers/irqchip/irq-tc9564-msigen.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/irqchip/irq-tc9564-msigen.c b/drivers/irqchip/irq-tc9564-msigen.c
index 7b1fe5554d9a7..489e0dc9400e4 100644
--- a/drivers/irqchip/irq-tc9564-msigen.c
+++ b/drivers/irqchip/irq-tc9564-msigen.c
@@ -2,9 +2,9 @@
 
 #include <linux/clk.h>
 #include <linux/interrupt.h>
+#include <linux/irq.h>
 #include <linux/irqdesc.h>
 #include <linux/irqdomain.h>
-#include <linux/irq.h>
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/pci.h>
-- 
2.53.0

