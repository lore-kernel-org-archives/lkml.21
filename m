Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797721042;
	b=QAk+9Xq8H7rM6h4DUKhWEjIfRrARZrbN6mRMbxDyEERN1Ck6W5sHqFmUjSPbizVyoylf
	 5dKK/+r1J9J6GoGmOHhbLM5M7qX2CtAiG8k+5QnXE78QgwDq7sLTT/n4jVZ2wVMOx2ihH
	 Fph7ztxa8Lm44lBdCzEgTg2mGHU6DsCqieDkRedBbKYyuk5bLWdyfrYQOGnzFODE7Wspw
	 HiBupEOa8KZ4n0N746JvRq9/L8aA24XLzYNku0bNBcJO/quunFZdDXPN2DMUoZ0Vson+r
	 tzDg1uiqLV0tJ7zhwILQ9U/0EAjDIqT2ZDf0sWnevCO6CZAgAFzX0tOu3G8nL96Ziww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797721042;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IhannBKQajXh5g0y7VcGzP1JfpkDv3kW6Q5s2Agpo2s=;
	b=yAeJV9jVjVqO65f6dgWT1vXOunOthX9jHM5OQbBky6QgtHIs/hz6kzb4d8tbW3cHiKHk
	 rGTWCaWGFkLIWGGhg905+NRfYj4NpCqCyhzkAiyF6bRzbQEISzVo3hOIvOTAG7746X+sz
	 5AKDC8jI6R+//1HrRU8sG/mFw6HqojhiCs6/lAXJh3gK9dSlAcXgePrO7gR3iN9Gt3mlz
	 tPvNwrvhNrhW3gmTi0O661NN8Y/afKHAMF6HKwooRdLYAXx1oscxNoRb1EnhoaUCLm858
	 eclHh9CB778l3eOE2SmHS7zqauMgVkI5Aj/lpuKRB6mxuqRDnwg9oTobLhTF54bDsaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QGdTSKjD;
	arc=none smtp.remote-ip=209.85.221.169
Received: from mail-vk1-f169.google.com (mail-vk1-f169.google.com [209.85.221.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ACB9606A334
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 22:57:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4ACB9606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QGdTSKjD
Received: by mail-vk1-f169.google.com with SMTP id 71dfb90a1353d-5f1ccf9eb00so497365e0c.2
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 14:57:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797721041; x=1798325841; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IhannBKQajXh5g0y7VcGzP1JfpkDv3kW6Q5s2Agpo2s=;
        b=QGdTSKjDbi6iZpErStiyKMEA//pt5EEm/bi4TyF3sLnbqfrUov+bz6ykqxdXaINlZ4
         l4fyWsWd8yxeqibM64I4ZCOrtzFB7ALlPW00NjbpsnnuhBrCvLy1zVK6fdW+7AUuF90f
         Kd35voKu1EbwViDYM6nYhATiftUyeZGAqINad+3ROC0M1aTe88PlyzQrRznLJ3zHfjld
         v2PvpoRBlpr1OZ+XUxOha+XtaHKlC93v8lBjXAkMkAAWgn5eAQT/EhFTmyrUU8X0slek
         hB6y3BJ0IOYWN2hjKd4wSqWE7+7z3ZkBAUaCCO+zkDFrR99kyThjx3leyWVyNt7x2xTe
         P0cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797721041; x=1798325841;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IhannBKQajXh5g0y7VcGzP1JfpkDv3kW6Q5s2Agpo2s=;
        b=XYpvu7bDLsiNYSRCNQnCxKeOCu8wmYYSHGOre827kZ0NSEgpQoeeqriMZA3LDWfx33
         sDBOGKbEpAIDGizg4Hgcjt98PG/EI6sH9PuC1I31RBtqD1nBRvdnItgYBS+eDhRcSJ7O
         g4FoGtrQdY68gKVgw0OkvMXJELdQShzdkCqAcfSPeFeVdR5ZQ1oD9IZuMqVH2J+jcsBD
         OLMoDWOmXwQMlw10vEC1WwG3iONGIXbb9mHGrRYx+PGlogoS0WE2liN0PhJFTY5SLxHg
         smq0Q5n4UdGdmXhgO8YwRytJfOnujyg639Ux5Tg/wJIx/MbTRJ+gGPUSyf4eso0fjbyy
         MPpw==
X-Forwarded-Encrypted: i=1; AL+hErG6deQ2fQZRQxIDefVO4GHsTZt7CImoqIZpXQgyYidHtJKJj+qTZKD1wotNdp4sA6NZ8nh+qNj0+qWC/BM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGmxwVl+/+pxnvyExNccgDlBYun9F1AySV5jaW8gnw16bOMKPV
	SdTPytAWwgR3mCIX/vhoii828ArvfrFfOz7CS1WM9NFwwmFuP2eTJ+jJ
X-Gm-Gg: AZFdTZdr5kjamPcAQpSss5shxauWTvgkmOV4iXYdmH4NQehXwHqyc+mTO34oEqNQDaD
	BmNY+zQLVa5I9k/xF4s7YWxS+WueYWnsAHYanMJxUALCDvUsAk8Bmw070ogzE+VTu7fqllKYrnw
	pcoc2Dj1fzLWbz6/5wYILQqlV9jMyxLIUGHMT/LLJLcRtHaHIRnj56GMeUlhq3ExSOXSf30fmns
	DFlPh+ocw0CGS1enb4c4bRDxPA3mof65rVnj/6WuAF+NngFN8onH8H7ouf0GLN0pVRgjozgIZ2N
	6aUAXf6Fd8Cus0DvCGEA5I+g6JugcIRsecUwX7yLZbuw0LZiT5JXnECI0UdmoIqp6uymGoz8yus
	dYpdt4ML3ATCd9/5780Kc9QNGtAkT2KEfSKT0l6nvU4IG5xvKzJMvTWWHgf7TZ1KHtdzZDk0r55
	5DvIqRkLIilw4PtAFEk75KCdRu7XnLX2Q8nMAmVhFpMkfFhDx0sx/p/p8JaAzPNR4slU3DHqQFN
	POfT+qiXyvlsiw2eDp4ePCvL+c2Q4pIz1lFyJag26Atj9bgGt6F4YoKrZIykzH4cn8+gRptydwf
	l80QUySzOYz5vkHZBt2Ys74lYtflUQ1ryKM2Za6q5q+VE4jkVMsFYxxW3dtUnvWDE2+CBmXPDqm
	3r0fWoPv6T4V57FTFnOi2okXqZMfH4xpboKKJEmx4XP37hJUKr6UFQaTGaG/AfIjwM0XIjx/5zP
	ll/yJilvVcLyADJDFJpc00/dU=
X-Received: by 2002:a05:6122:e189:b0:5f0:cb3:8a20 with SMTP id 71dfb90a1353d-5f1d89c91c5mr836243e0c.19.1797721041202;
        Sat, 19 Dec 2026 14:57:21 -0800 (PST)
Received: from instance-20261219-201330.us-east1-c.c.kerneles-bugger.internal (12.7.24.34.bc.googleusercontent.com. [34.24.7.12])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d8f50fe5sm654191e0c.2.2026.12.19.14.57.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:57:20 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Adaptec OEM Raid Solutions <aacraid@microsemi.com>,
	"James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH] scsi: ips: unmap ioremap_ptr on allocation failure in ips_init_phase1()
Date: Sat, 19 Dec 2026 22:57:16 +0000
Message-ID: <20261219225716.31528-1-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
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

In ips_init_phase1(), if mem_addr is non-zero, ioremap_ptr is mapped via
ioremap(). If the subsequent kzalloc_obj(ips_ha_t) allocation fails, the
function returns -1 without calling iounmap(ioremap_ptr), leaking the I/O
mapping.

Unmap ioremap_ptr before returning on allocation failure.

Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
 drivers/scsi/ips.c | 2 ++
 1 file changed, 2 insertions(+), 0 deletions(-)

diff --git a/drivers/scsi/ips.c b/drivers/scsi/ips.c
--- a/drivers/scsi/ips.c
+++ b/drivers/scsi/ips.c
@@ -6879,6 +6879,8 @@
 	if (ha == NULL) {
 		IPS_PRINTK(KERN_WARNING, pci_dev,
 			   "Unable to allocate temporary ha struct\n");
+		if (ioremap_ptr)
+			iounmap(ioremap_ptr);
 		return -1;
 	}
 
-- 
2.43.0
