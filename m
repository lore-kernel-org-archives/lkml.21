Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797895290;
	b=kdEw4RR5FRFdu858vOPk1W7Y1osHb5K1c4dqC4zwSYJzHiHZ3jPy/AcedAmgdhNyUumj
	 Xm+ycPHKerw88f0d09IbzP9f61Qh+JTjF/a/WoBuc0yuJlsRyV2rGZDCJlg7Z5bnSGBbV
	 VMAem2xILN65orNfH8qssjkGaaueNQp4EgbIHk3Z7GmEoMtwgU6PjNcpr5rLRbstYfqKJ
	 FBWmnzM/OTgLg/3ujdpyCcRgKKKcg8AW9EenTYY4HJSPTGIG75S4nzRXRoqA9rt7ci4lw
	 wHufgAtJ4SdRSDNtSfJHoGkC+Xj7j5mpMblRK9iyvFtqfB31qI0ABsGz+kd7CzxZ4uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797895290;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=U4ynU2vLJToRZmRkBklDAnqsdD9pQDhS0zDu9uSg1OA=;
	b=SakqR+EU02nkClvi6/cFU0fEOw15YJpa4hldzKmWFKSVeGn43vkLukEqhtvMZ+jmfImk
	 qwWIhS34R/NvfdAk0r8v6yZdy6oNr9dJiuMCXTbIuw4tuYOxAasKtADYg4P/sq7jsD38A
	 9ywQudYb9qDA1LeWvIqOSnjwCk1g9XndjeBsigEHazIZMsgWRhCq1SG77c403QNfIecky
	 Zku8T2C/djycezFy38k/A8Ek9lRNEwZmlk7stAJ5u4Cdq5z4QX20ZleIW3l1lLga1A5hK
	 4wwDcI9ZyjSHl9RZ5+ioz2xOeXfKNI0kAnmhXR8NugddO7A8C4b34MKVGlTwDkITUoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tle.id.au;
	spf=none smtp.mailfrom=tle.id.au;
	dkim=pass header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=QQDdPRco;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DBE6606A33C
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 23:21:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DBE6606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tle.id.au
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=tle.id.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=QQDdPRco
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f715bcb8fcso1666625ad.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 15:21:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tle.id.au; s=google; t=1797895289; x=1798500089; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=U4ynU2vLJToRZmRkBklDAnqsdD9pQDhS0zDu9uSg1OA=;
        b=QQDdPRcoN5xjfk0p2PFNI6huNDelVplW/P7zZW99TNrkFFq9O2W8ie2r33rQqgIZYA
         1x6IiMwMAJodN56aXL3k5j8iUHGCaT1lgq1Zx/T2RmfcuvLkvM7WY5nheQnf4e4wk1D9
         xe6DeyySqaK4gj2qrhqvqCmy0HmdzkLOKxyX16a5tRBWFwbCbTAL0mkBJfbdNkaOczNI
         IDAdc20hUIYsF4Lhmz/P4AJOKVuj0dYDtkn7D//fLH2ZgG5q7uEOiM9gbK99toFUmOG9
         4lHvwtpLN0B3tNb2+/fZzB6wl5ZTWwHko9hFyJddAFE1YcKPmA8NCOUnvb456jcxU5Zu
         JCHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797895289; x=1798500089;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U4ynU2vLJToRZmRkBklDAnqsdD9pQDhS0zDu9uSg1OA=;
        b=n98LB8i9RG4ULmP3SJ+Ol/7b9WNyK3MjFaCmaS0sfZXmA/s2X0kPA1+Iic4ERqjYYc
         e9xu/KSFRY9VXbhnhtQhPIcupyZGCNrx6MJVtmpL1Jp/oxfCYIU2tU+ZGk8fFXNHFx7x
         iliU5GUDK2WzHfNs7N6gqLScOuMDGLDvSFecVFOzUS8SzuJtlbJ84phTppjx5gZdV4aQ
         RkuBUR+t7KyKR86DkxlDO4om3MzxlJ/tR4SsxiZ/8Ds0eJdDqy+7b+1YlnCwjGqUt/Rh
         W+ptdkgfJgZHJZncBx9lfikfboriG/Yf8Gp7La0ztm/8+0SrgssFBwocv3BCCOj6DCON
         99pw==
X-Forwarded-Encrypted: i=1; AL+hErHOCazqn21El0n07b6Y08lWPlkjWkQGlYZdRLzbVwHphz0LYjHKW4zWVvAypyJkdw+n5IK8Y2Qfw9SM288=@vger.kernel.org
X-Gm-Message-State: AB4q+uHXLCrb7DS+RzrduAht07t+EfHk03vPtmA6iHG+YVeIxBwfysvI
	6z84ildI0sJCyWywhZKy+Yf7BZY0ueQMt8JuWO2lMkp58imuRw0jX3tW6Y5m3IyKNrQ=
X-Gm-Gg: AZFdTZeKwRJhic3V5MuJhISXCbgqbx+FdzNw7PT0/jqKxarx/bG79axgIPNllTlhLS7
	rKh6UqoK2dljRHpQtzhhfiyNxG38DoKeoLONFjo/lIVZkvY5uQKr+/QX1UOSei3xoIOJ9tjs6LE
	geLnAwsGerXZiyqfMmXkan5EW2qmHHekbBjyVCEQM4m3wU0raDp8GNd0O6r3BPRahuz0isHhd4A
	aKzN6ewYyNN+yqwke3WpJn7JM6w62vaJpkMeC5JHnBlie6n5cFMrLsi0Xl9fyFwr5gDzwrIG8nj
	oagEmA6YMVZshC7Vc4V2+a0OYpFE00MRvT08C9htjVT8kXp912W8ieC0BOqo7YnK4kujtL52LYH
	CV6MxaWieR8LdUiLaiJnff9YO6DT4iAD90tZ5A+Xd4mT050enRpCijvxJf/r+GhMvowoiqrAd/J
	tXxPdVi2cDh7xpEuxq17fvcc7M0KdXrtVY4VOquMn1T1/KbRf7xFIw98LgGsS5yPIMusSAcJEnS
	91L7Bq+bS7ozRyqOb42CjMqccYLVnirHwfLVxNH//cXL7jPum5kG0zeeP0THl73nEjg9+J6lq+P
	6GaEA4/8KYFksbnSP4wx2cee0GwuG98RVbcgLwT4FhjOvm4yoZiqWdIrfM76930X6J61lKXV9Zh
	Xt2vlrYT+sl8Z4ehj6/I/jho+/Tq1P5se0/x4XTp+ylcdIZ+B7Sx7K2IKJnIzYTxbJ8Vetcgg51
	sK2Z9pclQ1gXDypPaK/tgZDCMtzZyAGH7xH2fa
X-Received: by 2002:a17:902:e804:b0:2f5:a16a:1862 with SMTP id d9443c01a7336-2f77232820emr689385ad.40.1797895288711;
        Mon, 21 Dec 2026 15:21:28 -0800 (PST)
Received: from MacBookPro.lan (2403-4800-34cf-9200-e096-8d40-4dd5-751d.sta.dodo.net.au. [2403:4800:34cf:9200:e096:8d40:4dd5:751d])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a4ff7f6sm54448395ad.32.2026.12.21.15.21.23
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 15:21:28 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>
Cc: linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Segher Boessenkool <segher@kernel.crashing.org>,
	Julian Vetter <julian@outer-limits.org>,
	Madalin Bucur <madalin.bucur@nxp.com>,
	Sean Anderson <sean.anderson@linux.dev>,
	Andrew Donnellan <andrew+kernel@donnellan.id.au>,
	=?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
Subject: [PATCH 2/2] powerpc/io: Do not order every read in _memcpy_fromio()
Date: Tue, 22 Dec 2026 10:21:05 +1100
Message-ID: <20261221232105.3275-3-8@tle.id.au>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261221232105.3275-1-8@tle.id.au>
References: <20261221232105.3275-1-8@tle.id.au>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_memcpy_fromio() executes an eieio after every access, which orders each
read against the next one. _memcpy_toio() and _memset_io() have never
done that for their writes, and the generic implementation in
lib/iomem_copy.c has no barriers at all. The function copies a block of
device memory; nothing depends on the order in which the words of that
block are read. It is not used for reading a FIFO at a single address,
which is what _insb() and friends are for, and those keep their eieio.

The mb() before and after the block stays, so the copy as a whole is
still ordered against the accesses around it.

How much the barrier costs depends on when the copy runs. Reading the
first 32 MiB of BAR 0 of a Radeon RX 6600 with memcpy_fromio() on a
POWER9 (Blackbird):

                                 during amdgpu probe   desktop running
  before this series                   12.22 s             58 s
  word accesses only                    6.11 s               -
  this patch only                      12.01 s             10.2 s
  both                                  6.01 s              5.1 s

The probe column is the call in psp_v11_0_memory_training(), measured
with the function graph tracer. The other column is a test module that
maps the BAR and calls memcpy_fromio() once the system is up; the result
is the same for ioremap() and ioremap_wc(). There, a read followed by
eieio takes 7 to 15 microseconds depending on the kernel build, against
1.2 without. I do not know why the barrier is that much more expensive
at that point than during probe. It is not ASPM: switching L0s and L1
off on the link does not change it.

This was proposed before, without measurements:
https://lore.kernel.org/linuxppc-dev/20250128135711.1625747-1-julian@outer-limits.org/

Signed-off-by: Trung Lê <8@tle.id.au>
---
 arch/powerpc/kernel/io.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/arch/powerpc/kernel/io.c b/arch/powerpc/kernel/io.c
index 03b194e6421f..ca20eb605302 100644
--- a/arch/powerpc/kernel/io.c
+++ b/arch/powerpc/kernel/io.c
@@ -169,7 +169,6 @@ void _memcpy_fromio(void *dest, const volatile void __iomem *src,
 	mb();
 	while (n && !IO_CHECK_ALIGN(vsrc, IO_WORD)) {
 		*((u8 *)dest) = *((volatile u8 *)vsrc);
-		eieio();
 		vsrc++;
 		dest++;
 		n--;
@@ -177,14 +176,12 @@ void _memcpy_fromio(void *dest, const volatile void __iomem *src,
 	while (n >= IO_WORD) {
 		put_unaligned(*((volatile unsigned long *)vsrc),
 			      (unsigned long *)dest);
-		eieio();
 		vsrc += IO_WORD;
 		dest += IO_WORD;
 		n -= IO_WORD;
 	}
 	while(n) {
 		*((u8 *)dest) = *((volatile u8 *)vsrc);
-		eieio();
 		vsrc++;
 		dest++;
 		n--;
-- 
2.56.1

