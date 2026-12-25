Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798227477;
	b=JOxlGU5TfXuy4DSumfAmNZGCsGJxYuOa42LCa/AUtrNEFJoTlDpaIFXmKLtLRDtrmQQh
	 P3ZmT2XKH2nnzFRjXl72y1ghkMCd9QD/ExeIw2dsdKPuUeDh9vc0y+naL/sI9Q+uDk4j5
	 ftQV6T2l63L03tNOKN0p8S+QN998x8vWWEDsp9DUNIxWajMLkvQfytpZbFuJAN+B7oeBD
	 duMDkmVWRc//tK7k9f8jD1v2v0YVPNyUsu/G49qPURMS3qwXpcu744Z1JHha87O6wBmrg
	 /3MLkW5JriYlym+SUhROphFCTVY5QtgnAhXLN+B+cDwReDXceIum3pt3gpjyVibUsEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798227477;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=E+GGnAYzfXh2Au9Vo2tIsNWjGzqR+0icZN81fQymbno=;
	b=4vr47k9h1gBX1iz7Sz3fBL2LNdsGu/GC5nX5LVQeTWlPPyXbTs9oQ6u+DwP+JKBP/q9x
	 wsogPpqIZNQwVMANm7sgOFmXa7lUBPUTl8nwSlskBTi4ksqh063ckA1r3KeRj+4OaZbZf
	 4BFcCHcIkQmrYO6K6ClBKcn1hZYGmgEFRKDkHtV4BDTf6hYJBlqVbF9+7LDOaNmtaGyOZ
	 Uyfflrgn0GL2Xbqvja3eKdDwWJWJZ+GXNrJdKPC+u0zx9QzaKMv8RPOIiTGArgSIwJzdv
	 G3hDNoyNIi+GDX5mQQXqAxUuZeKlgf+zyv7peGz1Z3amz3gosxLOpUJx6Z50z8ygMGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TVTZNuhe;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F008606A31F
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 19:37:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F008606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TVTZNuhe
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso29233605e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 11:37:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798227475; x=1798832275; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=E+GGnAYzfXh2Au9Vo2tIsNWjGzqR+0icZN81fQymbno=;
        b=TVTZNuhe4lWBxBKhcScy6UVBeRVmblGGPQ/CXAgEa2w2EqRTrmnjXuPt8VZsYOG7tJ
         iVXn6vNiI7cyHoXZhOYQ9Caj4lOh+8jfo4PwcJlQYH4W/B/6qTpKJNju2IX27l/S0r3T
         26dNrsp+Cge6nEI0931+ZSC8Yz45l73fAisQ5Slu7vbysyKkaciUvCa2Tz+FqgcOvT9p
         GsN+Skmru1CFqTEZGKYFMIBcSgHrfBuP9vAP19tPVmMBvXBP5HXLdqztsLjzSoWzorYh
         HcJ5ILsUquQkAHMWDQNZrqbPT+zolO7Y6aerOCw3GQOnObyCAqHJ0I6ccIz9hjQg85GL
         ARGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798227475; x=1798832275;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E+GGnAYzfXh2Au9Vo2tIsNWjGzqR+0icZN81fQymbno=;
        b=WYhjyBEYdQ+cNUYmvPleEMdlXbOkGf7CpwnOAS/zlUgO03ZVGre7v5x+kMrRM/HWvP
         6kzvfoZBIYV0RU05aNXL0vzpOZtl6OeSsY3ZDtzUg07SiL/QykvMnSOt50a5kFGdG0MO
         sNDqxqcXpqKRpRIGgbzIMDSktiPHc9Oi0JDjEP1oPfmWbXqoL847i/fLyi0wCKU/ewFv
         HW5baRyOpFQshV4Qpw5m+R3+sgQ07KKijL4OLHtuHvdp6Gna36aJ2OdJdzVSPsReh7d8
         AC5kCXB63oVMGYb14iKw/0gQx3ExiXUlKmpQYJSaTsgzIW6PbnON9MFaSqaefPq4OgAi
         wP/Q==
X-Forwarded-Encrypted: i=1; AL+hErGpYjIISGmNMg3fwPD3tvyzAWkge5t8ZQOI/BCP+vZnCg8yEWEEfXg+ym6v5Gm/YivyJd1IdHIBCz1XDSk=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4Si1T2P5qZwad9iUPbiftURLjYR+/ddOBfhYrnF7g4DdELWHo
	NBayS8UCNr5TS7bHi5CpE0FTuZl6NB8E/JoisL6DxPCxV8ejitnq9sNZ
X-Gm-Gg: AZFdTZeuCHZYId1SDRWI6s2paaQUA/eiG4vdfj9+gLbBpBBW2OT1KaNuM6UCDs/Wi/r
	0A11Xm35/Vbb5Fn+ulNWoIlX+UQBxRbaPQPEFGt/IZ1vEr6KbAStAsojPxpg24i9+90Aa3Ryumx
	Bhr+w5i/RtSfdGg8sMVAlCYKoRKGu3L38pjt1EMn2vIGVxpFWMCWFmsXb7gWRPaB0CvR08ZuTyt
	bDlZySKruiV8o0AEvE218LjJvKQXvLxelLkdDeijzC6wJN79eHm+KHPhcLCYH+1SoWt46MYoy3N
	1tJkGVNB9WWtHjdvutlDIUiVNjs6gH6U4Awd9q50ORV7vFTBo9YSguzZBdNig4TCOv/N+EKhkEo
	ef9WIqHJijA/Q5Ayt4cHdXWu0wg8oVooOCZjXGdJ0mtE9gh2N1fM4bJEdkx8MUi+D9xbClGod9N
	BzC9OFg5gmIibWHjIv+0YLW0/WV6HVO021wOT16GYgiVeVEsUL1XM/xJfs5OnxrfU6Ic1VBXyDw
	g577XZ4CvEUBSnKf1jgaauoRHAKaNB2z4OVrWZUelxlgYpJbiMBcoMU6G0SWmt/O6y4O929cWOS
	JKiGa1G1CCo6dxMsJcxQyarve8x3X4WYd8piNTwcC7KIKdGoLQ==
X-Received: by 2002:a05:600c:c16e:b0:4bb:5345:606b with SMTP id 5b1f17b1804b1-4bdcf8e49f4mr206268505e9.31.1798227475628;
        Fri, 25 Dec 2026 11:37:55 -0800 (PST)
Received: from TPE16G3.. ([37.142.146.205])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f74adsm507428275e9.14.2026.12.25.11.37.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 11:37:55 -0800 (PST)
From: Vladislav Perepelichnyi <9884070144v@gmail.com>
To: Stafford Horne <shorne@gmail.com>
Cc: Jonas Bonn <jonas@southpole.se>,
	Stefan Kristiansson <stefan.kristiansson@saunalahti.fi>,
	linux-openrisc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Vladislav Perepelichnyi <9884070144v@gmail.com>
Subject: [PATCH] openrisc: Add pgprot_noncached()
Date: Fri, 25 Dec 2026 21:37:11 +0200
Message-ID: <20261225193711.278470-1-9884070144v@gmail.com>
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

Currently, when a user-space process maps physical MMIO memory into
its virtual address space (for example, via mmap() on /dev/mem),
the device page ends up being cached because OpenRISC does not define
pgprot_noncached() in asm/pgtable.h and falls back to the no-op in
include/linux/pgtable.h. This bug was reproduced on a Sipeed Tang
Mega 138K Pro FPGA board using LiteX and a mor1kx processor, with
the issue confirmed through timing measurements.

Define pgprot_noncached() in arch/openrisc/include/asm/pgtable.h to
set _PAGE_CI (disable caching) and clear _PAGE_WBC (write-back cache)
and _PAGE_WOM (weakly ordered memory). The fix was verified on the
same board and confirmed to work correctly.

Fixes: 61e85e367535 ("OpenRISC: Memory management")
Signed-off-by: Vladislav Perepelichnyi <9884070144v@gmail.com>
---
 arch/openrisc/include/asm/pgtable.h | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/arch/openrisc/include/asm/pgtable.h b/arch/openrisc/include/asm/pgtable.h
index 7fceed641610..e862310c3e57 100644
--- a/arch/openrisc/include/asm/pgtable.h
+++ b/arch/openrisc/include/asm/pgtable.h
@@ -335,6 +335,17 @@ static inline unsigned long pmd_page_vaddr(pmd_t pmd)
 #define pte_pfn(x)		((unsigned long)(((x).pte)) >> PAGE_SHIFT)
 #define pfn_pte(pfn, prot)  __pte((((pfn) << PAGE_SHIFT)) | pgprot_val(prot))
 
+static inline pgprot_t pgprot_noncached(pgprot_t _prot)
+{
+	unsigned long prot = pgprot_val(_prot);
+
+	prot = (prot & ~(_PAGE_WBC | _PAGE_WOM)) | _PAGE_CI;
+
+	return __pgprot(prot);
+}
+
+#define pgprot_noncached pgprot_noncached
+
 extern pgd_t swapper_pg_dir[PTRS_PER_PGD]; /* defined in head.S */
 
 struct vm_area_struct;

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.43.0

