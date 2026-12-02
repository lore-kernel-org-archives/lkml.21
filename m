Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796248528;
	b=aJj1HuuN0NNvE98YH64OrdUoQo3OjkEcmPxIPdY+5PIg73KpozI9E/F6rZBLl0KPacu8
	 xTc5lufT3++kJy+1M9XGGhWXVgGS5PTo/23eSizoY4hkn9CyeHRiYOLy6RA3w9b9SmoQo
	 B/b03U9b4yGQvqsKbniRSRTEUDIHQSX5a/NKdXC98Ml/knuNHbuKNNWyfUrKisCRhnvSc
	 yjPPPmQbcj56KNtrnpLsnZHJXTUGtnYmnJyLMm3Jy6Z+lTRtJny9NQ+txTWvn3Z8jrm7D
	 kV6muTk4CWEZLCK0SO/wP+C5u/hJFb+s639pDKtgAkj0I2M2kgjYwq2fElFUkGyOvxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=APjwo0Hwuq+5Cba6lcTtydPRlUBQyJ96oyJAR8VebRQ=;
	b=nYAV4kRM82P/H1OFo1GRvEJDWQqvXuUU0+kV+DkzzZmdZI/4kdp8qUyEgBzqCsYCYE1J
	 ftc9SCrM0fODnj78BOtWQ3uTleVZWv2YZWaSTeXOQCzlldz4y9eg6kvICWrccFDuyokKZ
	 Cf/8m60PLXeygSCOWI3vB+o0wvQn35bk36E4GqJrT7YaA7ZgQ3F/i9DSOTwKfovXqUpYy
	 2gnL+Skhq7syRkHy0cOefv+gAwRMY7e85Vt06Vtgi32oBZYMR+LZmTXBmIYHvy+1kOOKw
	 zmTBBh7+UfmEy11dwt70U7hM0/3NOoDlqtVndbsyZwNZpbKsuN9CR9MHpl31SYm9MUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l8tir4WT;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A61CF606A337
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 21:55:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A61CF606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l8tir4WT
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb61185057so85907265e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 13:55:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796248526; x=1796853326; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=APjwo0Hwuq+5Cba6lcTtydPRlUBQyJ96oyJAR8VebRQ=;
        b=l8tir4WTzdCU3EOgVkGmyB+cSTmt+JW32lbp+fLTw6L7d5h5JCyZUzmz/2pThk4MVP
         bimcHGugwv+gLzpnpTs4Wj4IDk2I1yxN1J84VMFydbrNY4IJM5SRT1Wm940LQYM/6w3v
         Te2wGEX8dz/4Xj2jcWZ0YqXHkRFeGHZ2LFxbLWhaPvO6OtisHlyyyL1BehLF16ZB2iTu
         g7icLgAhXRQ5rQl4YWo/qcvWRgJfbruzaKCj5hXojNqOmOn1dLeRhXw+Uu14Vb6pFAcA
         pL4QkZj3l3Fy79VHRQ6apCfyMjdq1usBlC7T1r6p7WYkn5SEXsmBPsbsgLPphdA4JUB/
         YK8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796248526; x=1796853326;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=APjwo0Hwuq+5Cba6lcTtydPRlUBQyJ96oyJAR8VebRQ=;
        b=D95roS54Ln/wJGRjJJX8j6t79aBj1YzpML6oOx1O1Qp3/170u2jgETHb0F5sNW8gO2
         EaIKG3B2meC8nR+hZT8XFtKJRzUinAO9XkZx7lgQx6Rf8dN5I7zhOX9t6NW4Wx2ZfLe/
         YXhgeMt5SwFr7AwsUHX+e6N6GkOSPitshWRMS1DRh7UwwlCikvfbWK1QDw/YmSzWkDFa
         mF/D+c1NmPhM0VgLRy/9+WbRdAofnsNrnh6gjixfZHTq6+B3U5rnodmau0djH+N/OqZw
         BG7yK5xpRov4c7qTyUWJ5g/uMhKQusSBxX0o32pdblqJiNu5mKT2U0vd0iuj525I3eLb
         R2eQ==
X-Forwarded-Encrypted: i=1; AL+hErHFNLb8IurnoN9blL1mbXEflchDamIzLzLP/LdR+39XFA+F4Y8iHNTn2OPTh/d8Coju5RjFEhhn8aBVGBk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/zdmXa5Z2BFMxEwvUVanS+qhFD7Ak0VD8CxAVY1aZilqpJ4gTf
	TEpAapUspU6XeH2DyB3kIktOK4pfuJRXwNAzaYZ217+4CxE9mjxx+ytY
X-Gm-Gg: AZFdTZdu7DYY6tCM1i0Q6ZjXa3Qeyif9Vm5VZLeSScV7uznGJJqmKxxn2AMoxHy2/sD
	giK+MUPjCblPz1Eh/d+XwqxVhcieyHOJvTDJ3yJYWG9RwanHmWk2EUldtDO4RZWymLBw7RNlDLY
	6fRzj5rLtoYCZlE+vXMiEamBXeHdBwk42f4hVlF6kUxkJDVQWUkzMmDhKPEyYwbT0hb7GdQOEj7
	LzVvoiGH5tr4Gfm9wQiY/Oy+l9b/tHucCGm4m465KmELcQ6yqAcCc7xysl2fy+fqEr4xKjFxc66
	SLh2hWuxh56bwcRKywVZoHNck+vpZJ3VZYuf6bRfpZ6OW5fCtfVlg90xOk+Ic1BedomSkFyxU3J
	5a46Gh/yZhFLcaxRYwF/J7lot2d3KQEBFv8fwfMJs2irkL8Ae/sQrQutpbZX64lHzyWHZUimmis
	Vfd8nkhMaUF1XIECVUmDOIY8KJEApFRd2NcnkTJhoPoNAYHmq0oTvorwLpctMvNRe28gnX7+6md
	1ocAJgQftYhdwI22PqHgS2FAwK46YKF6SAlgZN0uFwstjxV3UzlbyG9hZzuQGA+j/Gtupv/lree
	rjS3Ah7PuFE1KVxCUwGwFCmR88AWCuuUzqlTdk7cQOFyoOfnLxQXqEFGcw/0n9FPROlHfx71NsV
	LR/lygVD8e5VRqiyqXw==
X-Received: by 2002:a05:600d:82c5:b0:4a3:5aee:2c25 with SMTP id 5b1f17b1804b1-4bb88822642mr945250385e9.31.1796248525841;
        Wed, 02 Dec 2026 13:55:25 -0800 (PST)
Received: from nixos-office (195-23-151-163.net.novis.pt. [195.23.151.163])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbdff53b41sm20948445e9.0.2026.12.02.13.55.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:55:25 -0800 (PST)
Sender: Julian Braha <julian.braha@gmail.com>
From: Julian Braha <julianbraha@gmail.com>
To: hca@linux.ibm.com,
	gor@linux.ibm.com,
	agordeev@linux.ibm.com
Cc: borntraeger@linux.ibm.com,
	svens@linux.ibm.com,
	linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Julian Braha <julianbraha@gmail.com>
Subject: [PATCH] s390/boot: cleanup dead machine_kexec_reloc.c
Date: Wed,  2 Dec 2026 21:55:23 +0000
Message-ID: <20261202215523.2183975-1-julianbraha@gmail.com>
X-Mailer: git-send-email 2.56.0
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

Commit 00cda11d3b2e ("s390: Compile kernel with -fPIC and link with
-no-pie") removed the only Makefile rule to build
arch/s390/boot/machine_kexec_reloc.o but missed the
arch/s390/boot/machine_kexec_reloc.c file.

Let's remove this dead code.

Signed-off-by: Julian Braha <julianbraha@gmail.com>
---
 arch/s390/boot/machine_kexec_reloc.c | 2 --
 1 file changed, 2 deletions(-)
 delete mode 100644 arch/s390/boot/machine_kexec_reloc.c

diff --git a/arch/s390/boot/machine_kexec_reloc.c b/arch/s390/boot/machine_kexec_reloc.c
deleted file mode 100644
index b7a5d0f72097..000000000000
--- a/arch/s390/boot/machine_kexec_reloc.c
+++ /dev/null
@@ -1,2 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0
-#include "../kernel/machine_kexec_reloc.c"
-- 
2.56.0

