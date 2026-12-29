Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798519783;
	b=OssILF+uuwZgRphJVxxbfkrlPng2p0ol85mPGDOQtAFHLXiufQrod7Ivlauxcupl9BNw
	 ot6Bg62rDyrEQ59/bmOW3bYJvT7hve0s8cH/qmAavQOdO8gXz4pJxDan+2P2uxrscS8Co
	 qbBX33vObmAFOa1Worw5/trPdT29tqxUrHP6X7s9K6ThbnGjPJPhngJ2KgYEgXeMWNqWZ
	 RPUfZMNkoo8CQY7p78qEkwZikZERZQ5WzwPrQriOCNE+tbo+dJBUgtS8eh/qBdxJCdoqT
	 ImnoawVpDNc4tP5eFDRIETkPNz1tb2aF9G/XEkYV+HhQ9JjJT8nmvuB6LgBrr9YBZlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798519783;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=X1VtCWaLsKi+J4/0GgaUG/UoVvt3481MGx+IUv+X8Rs=;
	b=Nv0FsAZ6KzZBu4KQKA5E0vBm2YvsuCqufoPqYgrTPtbDmTEeq1kfb2iHGGNgYDaVaAuZ
	 6Tp/YRmLho4yTM/QpOrfNkn6oS428h7sjjI5ktrr1iSuopyIXHLbVBZ91+IiyiKJv9q2g
	 cPR2kMtzOr9wdwiVnhvXktCBmyL4Z8rzxLW1ZOTFBa4kjeTLcPXsKjhcFWPqJq5Kda2Bv
	 zK/pPxsbYhcRl2M6faHUTEs5kc27peSXmXtHQTzaY38XH4njcStMYzV4cUct1E1IV1Pd1
	 e22lUWeBSGQ19kePLVecW79alPqQ0ejyjndRMSr5IdOB2CNw8C0KdYjWSvOnWXXU3tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NZHrlSD9;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C4AB606A682
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 04:49:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C4AB606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NZHrlSD9
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f7a4fad4a4so30398065ad.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 20:49:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798519782; x=1799124582; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=X1VtCWaLsKi+J4/0GgaUG/UoVvt3481MGx+IUv+X8Rs=;
        b=NZHrlSD92V1q6xOb7Z/SSrc0EPlAOB5no3Sl0XkqTxEKDmMarp2+oh0TDFspNhm1KO
         5ZJG6lslocXEZcUr75tWw7UJP9rgNJlmjMz/Bk5HWsEQBNotITz4KPi653FDV/wlC3mp
         giRthQDDFQEyDRqogS0EZ8CXh1ewV8/AWfXBb0irOxYAvQyMhdSwmNxx4nMNFuEfQd9z
         QFATNaGzuU4Udjysib0tsXdZQfm5nDISdWFS7U9CI3/K9neQ9fXx8cGPKugGM3B9NSPK
         rJLN628bGQKED9Luad56crR1mVwfKPD20NCPAWddwWU0H9Rg+LS2TbNcG315c2ONe+y3
         fEYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798519782; x=1799124582;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X1VtCWaLsKi+J4/0GgaUG/UoVvt3481MGx+IUv+X8Rs=;
        b=FuD/GLBw55Tw/Odho1TY7sI+N/+KEL9OTjCamlowymqM+vyBeBkI/6Bcwcy1iAGUpV
         xxOyOOrR99CY+mm7+Ux4Hs75KnN6oh1hu3yDOoXWu/9z6b7OyI+b6gucZ0Mp8+TbOeH+
         CNI/ijMPsE9EfcKzodOXiGbrBoziTXtmct4xIZCjVzP/oDYCqW0QDKY1sHTdObH4GcGA
         m9FQtdBcJ59rrmd08xabxGXu2NF64MohjeKgw7MCl2wd9qGaIPzgQI+X9ldyxVFBuF33
         uPSUHN2/tXHEwuYsQc3zXdBqBhga+qXGMxnzSaahEA4caqdG+z8yUBvddsoDaaA9Lbuh
         AeDg==
X-Forwarded-Encrypted: i=1; AL+hErH9D8PLz9AgjOl7htVIURbabyUcah4PpFz6OlVjR6qhkm3zi01PokV42CxiISy1TQztLR/R17P2PfyUVQ4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHuHDHgpb92LsORykjVh+JaaBSVRSVfHLvOSkcOnlm6UqQ9tj9w
	X4o2zVik5iEShXVRXYmrJux2XEQJWETHP0OVxJB2KIR9LkVz1wZYtyBSBY6b40ZlaZo=
X-Gm-Gg: AZFdTZeFrPoE3UOfINUpGkYKIS97/tnZATkta2uWwejAIW0ROhDhvfjPrjvKd8h0i2i
	CL0m4UrJ4ndl4sZULERxygyMMxkeGgjAmwKQgOSJEtvQoMmAuSbBNZywL0Vj5UzcW6Kil3LV8lw
	IzVuiPgMMugXXc2Jwpc6b7k0MYKrptWYrCOLS80WFjIE7pb95Et04q2iS4i33BhXPSH079Lat8n
	pbmuDqw9iKbPzaxhhtKcqNeNLP+ppOwG137MXKOCk9vu+w+EfiRhAEIm2c1JRS0IrlUuCcPIBnt
	7F3t5q+Kd/LF+WOZjotWSoHDQNFw90/G26Cunbcx/c0ARnVxDESxORSUXUMNf2Cogg91lGrRL1i
	/DvR5KY1pH0OQ359lOntdn/ZmeaAfWPUMOXpK7Uq6XyzYSsbAPIbxnWxmiHx4RdWiKOsxPbm7ZJ
	DJNX5KDvPp7uiyINU3mDLLunaSB5O29HFvVvX+o2A5F1n7Es6yFWV8G42MYEniXk7SAKYQMh4lf
	PvNkia++4ElBhA9Q2GmgC3pQ6Ecx2zcxfMPeWLLTc0VWXlGNnMjG4IqTT739JBG+Tng3rTlb3qh
	CtgrFwupU9y8glj9f8li2nofl/tVfxdWtbXk1kJvYZ0YS/QfhoH+4wgzYEQxR6ImM4wMgWudAA=
	=
X-Received: by 2002:a17:902:fc8f:b0:2f7:13f7:52ae with SMTP id d9443c01a7336-2f7659985eemr123419595ad.14.1798519781859;
        Mon, 28 Dec 2026 20:49:41 -0800 (PST)
Received: from dell (p79656a1e.kngwnt01.ap.so-net.ne.jp. [121.101.106.30])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm198340405ad.19.2026.12.28.20.49.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:49:41 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Hugues Fruchet <hugues.fruchet@foss.st.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] media: sti: delta: unregister video device before releasing m2m_dev
Date: Tue, 29 Dec 2026 12:49:34 +0800
Message-ID: <20261229044934.2618673-1-0xbeac@gmail.com>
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

delta_unregister_device() calls v4l2_m2m_release(delta->m2m_dev) before
video_unregister_device(delta->vdev). Because the video device node
remains registered in between, a concurrent open() can enter delta_open()
and store the freed m2m_dev via v4l2_m2m_ctx_init(), causing a
use-after-free when subsequent m2m operations (such as
v4l2_m2m_ctx_release() on close) access m2m_dev:

  BUG: KASAN: slab-use-after-free in do_raw_spin_lock
  v4l2_m2m_cancel_job
  v4l2_m2m_ctx_release
  delta_release

Unregister the video device before releasing delta->m2m_dev to block new
open() calls from racing with v4l2_m2m_release().

Note that this minimal fix does not cover file descriptors that were
already open prior to remove/unbind and closed afterwards; handling that
case requires converting the devm-allocated delta_dev and its resources
to a reference-counted V4L2 device release lifetime.

Fixes: f386509e4959 ("[media] st-delta: STiH4xx multi-format video decoder v4l2 driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Notes:
  Compile-tested with `make W=1 drivers/media/platform/st/sti/delta/delta-v4l2.o`
  (0 warnings). Reproduced the slab-use-after-free in an x86_64 KASAN QEMU
  guest using an out-of-tree test module, and verified 10/10 iterations
  reject post-release opens cleanly with this patch applied. Not tested on
  physical STi hardware.

 drivers/media/platform/st/sti/delta/delta-v4l2.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/st/sti/delta/delta-v4l2.c b/drivers/media/platform/st/sti/delta/delta-v4l2.c
index f1aeed6fb..bff21ad8e 100644
--- a/drivers/media/platform/st/sti/delta/delta-v4l2.c
+++ b/drivers/media/platform/st/sti/delta/delta-v4l2.c
@@ -1799,10 +1799,10 @@ static void delta_unregister_device(struct delta_dev *delta)
 	if (!delta)
 		return;
 
+	video_unregister_device(delta->vdev);
+
 	if (delta->m2m_dev)
 		v4l2_m2m_release(delta->m2m_dev);
-
-	video_unregister_device(delta->vdev);
 }
 
 static int delta_probe(struct platform_device *pdev)

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0

