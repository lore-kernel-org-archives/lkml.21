Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796604723;
	b=TnlOVD9sPtqZmCY7mtK5OV9eGx3egVV/3Klhok4EPnfSQ7jWmAhFgVQOFSfm+4IXL+vR
	 iuNGpTkN00PCsO6+Gws5VYRfcCzmQCxijTCO7chpGZzg95+fxBqMK7oG4LxwVAyb9Wyxt
	 gUbUvxXUTs7S4qDGKesmNcHes6Cz1j/mTInbp+AZR+uTE0FrKJWUFsekqugGPuVkBCR30
	 LimsoazBEvnaLl8A53m0vfv/PvOXwnFo4pjQWJJd2BRFZ8tTR1gyUrQTm6v1fv7cJw6BY
	 BIosog+LHzkw6Z7cCSdHMCApKhDQQ+RffmJktdgYT3Q4R0ldKvoMHeAGyF6fIl8nsXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796604723;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TPSvnesoQMtG08L/NWYI6uoOW4kViah+3VpgHEQhq5E=;
	b=BHe9FzwKonaXEkp1N20AcOjK+pcVIoHJNyFpWSKyLFIuYpLpdhwq7+tLGde3KQZwwdIt
	 IWJoNzzd/ixCCKL6ZcysRXBC7MQWMBdbJ2286T91MQaDz3ncDJ28a4wTjwPYfzGWRarbY
	 cL8NjAyMXG9DpPfe/Fm5CDVtbgHe3MA8tHIIK/oM87rVAYAgDV4e9yh7HHr+gyB1olKDq
	 SmHsPMUJoGAXsIXSZ+aVd64TvuiArUGArI/+3YoOc0778g+SP8rWAUSjWO5hnZUq7b/ZR
	 +mvYFk9SfXFoAV0R0hfVILQAWw1agdlvaRBI44r4viD9GKc0+4kaUwwaCn0qk5jUeJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="DSa9/J47";
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27FF1606A322
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 00:52:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27FF1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DSa9/J47
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5d5df1f13so3339626c88.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 16:52:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796604722; x=1797209522; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TPSvnesoQMtG08L/NWYI6uoOW4kViah+3VpgHEQhq5E=;
        b=DSa9/J47JNUxwu/yphmVXAj+IX7T712BSWGhA5+rZ17+AX1vWzX57jv04af8gr2GJo
         J01cxw5X+qybEvCtlRfE8TobS1iv5p9MNnPsGCM+eDiShpx5hqA0c2IZbQt3urxT1Tuy
         aCZy0LZr2yiYS+TOhW7BNBZWVNAR2+aifsWW/th/UEEPH6po5OCARhlEoQEjPC1zNXx3
         7n5+rgwrO93zN9T5vOZ0tEiPXVB4QQAClio29f7cWPMQxxorNMTYVO1TuLGceEZAlAk0
         g2GovHJMiar9+10cw835kEFp7Pw0forknaxD/72gNjN+QOqoYRUVTdGwQOQwz1x6RBgG
         7hFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796604722; x=1797209522;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TPSvnesoQMtG08L/NWYI6uoOW4kViah+3VpgHEQhq5E=;
        b=yPeRd19NQBYrFu7ORO1mhFnf7r8ETC5notDRqxoGM2RP+YY1Xa7Pm8tRoBpXj2tQ9p
         sbWO5PYHeAycFSs3GmRp6KnpJTavyUX/WBC1s52N/8iHgk+q2IxazOclAuZMXAR0Yk6n
         qe2+9l+GlT8BicseyoxS+YSY3RZ6M+zVZg6qqNNC5lzc15Pk3LSqFpP7mPypY66ZxYiT
         9SsPO/yiPrQv73aBDXS2SIg1TsQkKZvpGEMdEk3uLDkPrHp/GH1X/y2MjPo92wx1cosg
         7nrk/QBg3e1ddfAv9iGMagP+30XtvbYNdhynNpe/JBPaLedwLIPrwwIt+NAImrc9DqQp
         BzQg==
X-Forwarded-Encrypted: i=1; AL+hErFVgWJTbcJkFzsmCXK4pDxGN3X50tg05+2+ik62+tVol1O6R/UhRC1IBLdTFrpy+FRSPd9lDNlqLyOt83s=@vger.kernel.org
X-Gm-Message-State: APuU4Z8GWgvnLifMEpzFNqml0j3ED/z77lnBzXVcG4I3UnAgGjIiecXc
	/x57S/gmSxA/f3/1baABiO2uNcbYttUZikBDpMQgZis0d3WCGO4KPV+P
X-Gm-Gg: AZFdTZehi+3ILgaJ5+V3nOkOFDiIG79ryvuOIZ2gBdH/bcEwSKqZ//ZA7g0gSX6s0+5
	jpavVAYjHbXXAWO0wFPBsLtYL/l+vKDuZMVdgzxSjFkMs65VOlWZD2dc1F79X1hyc6nOytXPi1x
	AC8q+iJfqn9RYFhvolp1HCSjidxQpgm2ijfRJxlUU9RthFB3X3FdxTSd15iSrGhu7j6depdMVDt
	xuX6ftGfZvg9B4c8sN/ppypnnULYLZwNR5erKMrtoeR51hyIa/xkEYwWGZ0P5tL8JzfEZYBQqV9
	BG9jKIOk6eIboDrL9OSKDnPMrxnZ8i3dfJOb2+FUywCHTnmpfQYLSwwYWy11ETTefZZbwu6JwE/
	HutjDGHMCPaH3hJf+J/dns5E1efcF7fe4nQ6diFlsl7e1rSqU91UbCAMckC10dtQnFLYJWDFnGo
	1UJ1xo8ibJEDgjtFm418e+22hHesqdrdigwceytZ2I6jD6prQ+jA3PIfYZrPjJSlfpeQW4eXbIC
	SLGP0WPDO0qFBX0FEW78u7YPaWy339bsIt832WARPZAQOh1iUE0YBtWILRCwdxk5n7UYFWeLULy
	RsgwY/d8/NvSNIxNSRGUfrburNhcmmOFejGKWPVxVD+l6EkAhLovw8nS86UoFdfilw==
X-Received: by 2002:a05:7022:150a:b0:1b0:430d:d81c with SMTP id a92af1059eb24-1b5d7139cc3mr11277340c88.25.1796604721961;
        Sun, 06 Dec 2026 16:52:01 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d642e254sm30595600c88.4.2026.12.06.16.52.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 16:52:01 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: Pavel Begunkov <asml.silence@gmail.com>,
	io-uring@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] io_uring/zcrx: check the DMA address alignment of large rx buffers
Date: Mon,  7 Dec 2026 00:51:57 +0000
Message-ID: <20261207005157.2228682-1-hang.zhengyang1010@gmail.com>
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

With rx_buf_len set, io_area_max_shift() checks that every DMA segment
of the area is a multiple of the buffer size, but not that it starts
aligned to it. io_populate_area_dma() cuts niovs from the segment
start, so they all inherit the misalignment. For example, without an
IOMMU, a 1MB user area that starts 64K into a 2MB huge page is a single
segment. It is accepted with an rx_buf_len of 128K, and its niovs are
only 64K aligned. A dma-buf can have the same layout.

Page pool pages of the rx page order are always aligned to their size.
mlx5 relies on that: it maps rx pages with MTT entries of the rx page
size, a mode it uses only for naturally aligned mappings. devmem
rejects such sg entries when binding a dma-buf with a large rx page
size.

Check the segment address too, so a misaligned area fails registration
with -ERANGE, as a misaligned segment length does.

Found, fixed and tested by Claude Code, I handled the review process.

Fixes: 795663b4d160 ("io_uring/zcrx: implement large rx buffer support")
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
---
Tested in a QEMU VM without a vIOMMU, with an emulated e1000e. The NIC
has no memory provider support, so an area that passes the area checks
fails later, with -EOPNOTSUPP, when the queue is opened. 1MB areas,
both user memory in a 2MB huge page and a udmabuf made from a hugetlb
memfd:

  area offset  rx_buf_len  before        after
  0            128K        -EOPNOTSUPP   -EOPNOTSUPP
  64K          128K        -EOPNOTSUPP   -ERANGE
  4K           128K        -EOPNOTSUPP   -ERANGE
  64K          64K         -EOPNOTSUPP   -EOPNOTSUPP

I don't have mlx5 hardware to show what the NIC does with a misaligned
page.

 io_uring/zcrx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/io_uring/zcrx.c b/io_uring/zcrx.c
index 9ee53a458dbf..48007b88f794 100644
--- a/io_uring/zcrx.c
+++ b/io_uring/zcrx.c
@@ -92,7 +92,7 @@ static int io_area_max_shift(struct io_zcrx_mem *mem)
 	unsigned i;
 
 	for_each_sgtable_dma_sg(sgt, sg, i)
-		shift = min(shift, __ffs(sg_dma_len(sg)));
+		shift = min(shift, __ffs(sg_dma_len(sg) | sg_dma_address(sg)));
 	return shift;
 }
 

base-commit: fc66b07da5f49aed1740b2007bf69e8774e17a1b
-- 
2.53.0

