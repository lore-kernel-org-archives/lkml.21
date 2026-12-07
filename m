Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652360;
	b=mNDhRPWwKpTHN4gy5Vd+GRqlSD8Xre+vfSa7DY4CVqncqXB3I7Rzldtqo+eeOvhT5hnt
	 0SHV5aYIT8oAlL7uytAfbwHpryTvgwgdXgLxColTFev0yE1AiZypasje+AW2FyQR45ilI
	 75ZCuqCRl/9ylRRV20sNSmo0M9z1fg4f1GHQg6ylVj01ZEk9nQJ4txWF+DBEYL1L1jMwf
	 IqyKoPFpFAOI4XUSZzXcsDqPKwOIW8/6PLukhw17YIRS/8FGoyQl56jGySgG0mraySz0W
	 5hKArzAOy8bGGipUJEFZEb3ygurSLYZRkkoA8YnIg+SLsM8dATR3FkiX/D8oOs+G9cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652360;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=dz5pSeYGQ46njWbXWDDJ7jiw+QWYQM71llL6MT09d1k=;
	b=t+gFMc7uWEO4qDj/LVb/qZo2HYIuMDQrZ7mqy1Z/1YBLe5+LYNsUrPGoXhxUw12Yo2ji
	 rdt8HPDbHJ7287DwTBacaeQ6CHe5quKr4tqpKIaaX14CO5XCkVnlQuiJ9p9b+h9NN3/8H
	 UYcOXQAFzCMe9LCyrF8gdzR2rc3jE6bgVD6TI/Ms6BGZttxvA75aYnx0oY+WRqQNwcj4j
	 pznLfv7zWPG3EbJPGcB/E7vcDfV5J5v+yA/kMeNgmK2r8qfpAcAYlGhHSYkeo2oiTnKX5
	 u3okxagdpbeiE7qjesV7KgWX/Lbeckm6M5UYS2rzhQxmnHljp4Aj3vEZiFn9cYCsBag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=bpBf1FEp;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BE8B606A33D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 14:05:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BE8B606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=bpBf1FEp
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce15b24ec2fso210389a12.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 06:05:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796652359; x=1797257159; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dz5pSeYGQ46njWbXWDDJ7jiw+QWYQM71llL6MT09d1k=;
        b=bpBf1FEpS48AMnh0HrObYza2DuysLi4BxYbSJ34WIL+PoB6eKwIPeJyHiwNvYD1t0w
         ly0/lSpSs9Vqu8yTJ7aCY2xPgFiZ2fbaEiwCo2CqwYZcRDv7fwc9oaIjgNUuCUOCWona
         tXOdwU2dEwZFpUE+TMGKDuB++w6AmPO4AZCYI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796652359; x=1797257159;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dz5pSeYGQ46njWbXWDDJ7jiw+QWYQM71llL6MT09d1k=;
        b=kevb3VtD0lMc7pdFj/U5YqWn1QqBGvYRKgNY0/qnO75kzPh6jy6iY713f07tO7atbh
         84L5ch/Zj5G3JRBgWPsoV9qIpbrXtg11Yx0xLzPBh5iUPHTUIWKxprQpYwBX5JUjAmza
         depNWMbCvnbXjRwpGBShxZc1WiTSaWX33aEV94WPgTJkPuFyEavRO0aFwsIg/6v5XfoC
         lEddpoLss/x4UP3LLi0ebQu4uiQ3aRGycxbdo/r9iQ9ngvMFmZFg0FXjHrssAyM0ObZm
         OOTA6YO63+mGsVLYCh8q79aeeHbVm8yCO9ZilENs7YnU3/DOa8FI3I8dOadjbvAcWdCz
         GBOQ==
X-Gm-Message-State: AB4q+uEHVjBcL6nd7EMRIHMrGYlBtXk3bz/Ccw2qHygSYe8F+I3HAR1x
	Bs+TVqcIoG+5Osz7NBQJb5XslGReUCrueVll+pf87SnNGbUjB6Fr5AgIZrbA0SY2U6r6+xEwqGA
	t0KNbugkZ9Q==
X-Gm-Gg: AZFdTZdmooGrAsEk7P4I9uB4IITA02oOUknmKOBrL+eJWDnnyd26D27UhlVSZur5ML+
	f6P6LFAW40CyMWU3rgVkT8V2Yyeo22iBwcG0QKH5og0YdJB31PiP/IY4RHXMwBtdW28OebNgbnF
	mDPayNxWE+HHXRzU+hlTBwPpVAnbdnKPKtcrp3L4SmIqEt5Cih4hXBrLlzVvLOayGIBSF2VCsa+
	P2WLbc0w/DK5RcRjobkdKCwfPZRzJo0OJmU0gzuxZZOxuhhnQds+GTJhZGUdAic56K8b+vWWawe
	bykefutNTyQRL94J6wswdU1dOcwiVOV59L73xQcdvyYwj1H58ah4whJJbhP6cK8G/oHzt9095As
	x9mfGShyWpdg414/XuXI0QQu7t9IOJ4L+IO1bABsStib7ZxUuTCU+zV1f0zfHwOgx2hRTTfjdaL
	8q4J815DTOllxzriOhhF5rAY6QtvsgSZIhMUYLOraEZBRI30/dNqFhT2E3xbuQmhcaOQJNBPnXC
	nxToS+W7pRTGUBRNH/RzD8f2oRgTAXFiCMDujZ/SEU6ylwhWErJRuxDpTyu5b6amCVOIy8Jt2VJ
	ePSXSkKB2LGpEX0EsqGx3N+Q5MJSQ9Fhl3pTTET8tcbHctCpLHGQ9IuZpeyndLczio/fluTKtRG
	1NTprLKfvv2Q/gIbYJp81p8lnq3o48UNI0EA5tQFYCaFIcyQEq9jtDRtN/vEIDTNt
X-Received: by 2002:a17:90b:55c8:b0:3b0:92b2:2e74 with SMTP id 98e67ed59e1d1-3b5e064d8b5mr8849027a91.62.1796652358886;
        Mon, 07 Dec 2026 06:05:58 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc36965sm17215070a91.8.2026.12.07.06.05.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:05:58 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	linux-nfs@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH] pnfs/blocklayout: reject a negative SCSI designator length
Date: Mon,  7 Dec 2026 19:35:53 +0530
Message-Id: <20261207140553.2585663-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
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

nfs4_block_decode_volume() stores the designator length of a SCSI volume
from a GETDEVICEINFO reply in the int b->scsi.designator_len and checks
it against the 256-byte designator array only after xdr_inline_decode().
0xfffffffd to 0xffffffff are negative there: converted to size_t they
make xdr_inline_decode() round up to zero words and return the current
position, "designator_len > 256" is false, and memcpy() is called with
that negative length.  A server that offers the SCSI layout type and
returns such a length makes the first read of a file give:

  BUG: KASAN: out-of-bounds in bl_alloc_deviceid_node+0x50e/0xd90
  Read of size 18446744073709551613 at addr ffff888042b18014 by task poc/9486
   nfs4_block_decode_volume (fs/nfs/blocklayout/dev.c:224)
   bl_alloc_deviceid_node (fs/nfs/blocklayout/dev.c:616)
   nfs4_find_get_deviceid (fs/nfs/pnfs_dev.c:217)
   bl_alloc_lseg (fs/nfs/blocklayout/blocklayout.c:698)
   pnfs_layout_process (fs/nfs/pnfs.c:2632)
   nfs4_proc_layoutget (fs/nfs/nfs4proc.c:9834)

With CONFIG_FORTIFY_SOURCE the memcpy() also warns of a field-spanning
write of that size.

Check the length, negative values included, against the size of the
array before decoding the designator.

This was found with syzkaller driven by an AI agent; the fix and this
changelog were drafted with Claude Code and reviewed and tested by us.

Fixes: d9186c039765 ("nfs/blocklayout: add SCSI layout support")
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Tested with KASAN on d70570cf8003 (dev.c identical in mainline
c3500c5ef648 and next-20261204) with a local NFSv4.1 server offering the
SCSI layout: lengths 0xfffffffd..0xffffffff hit this in 15 of 15 runs
before, none of 22 after; the volume is now rejected with -EIO, and the
client returns the layout and reads the file through the MDS, as it does
for a valid length naming no local disk.  Reproducer available on request.

 fs/nfs/blocklayout/dev.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/fs/nfs/blocklayout/dev.c b/fs/nfs/blocklayout/dev.c
index 00462e6affb1..2a3bf2bbca7d 100644
--- a/fs/nfs/blocklayout/dev.c
+++ b/fs/nfs/blocklayout/dev.c
@@ -216,11 +216,12 @@ nfs4_block_decode_volume(struct xdr_stream *xdr, struct pnfs_block_volume *b)
 		b->scsi.code_set = be32_to_cpup(p++);
 		b->scsi.designator_type = be32_to_cpup(p++);
 		b->scsi.designator_len = be32_to_cpup(p++);
+		if (b->scsi.designator_len < 0 ||
+		    b->scsi.designator_len > sizeof(b->scsi.designator))
+			return -EIO;
 		p = xdr_inline_decode(xdr, b->scsi.designator_len);
 		if (!p)
 			return -EIO;
-		if (b->scsi.designator_len > 256)
-			return -EIO;
 		memcpy(&b->scsi.designator, p, b->scsi.designator_len);
 		p = xdr_inline_decode(xdr, 8);
 		if (!p)
-- 
2.34.1

