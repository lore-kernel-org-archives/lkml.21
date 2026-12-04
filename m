Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796375813;
	b=DnBf/DcWfP1JFO8T6iW2OskEy6fn1C3Vpd2UxjY5pLCABzgFC5cqVWZy60HDW7swgA7a
	 hiJGvAObDLwlrQompUUQPp+K/tXX2Lazs6px9Zxu/HicE2tnw1jJVeZM8ti/YhNrByK30
	 4P57D6SjnURh/2EYl4eRxE7KZWmTlP6AsJuBZ+ok+3W6+nsdpQd9TnVGXtK+gl4q5+6zu
	 Q2hI/qpCiujaXJwi+PuwQCO9bi2xpLMGQNESJBIDoASQn2YiysnGCkGGaVzypu7vfBOe1
	 XRynfhlW8ojC6x0UQSnyFfa3Ij86us1QIW5JBijeC9UxhbsIM6lASpZvXE5MEArOX2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796375813;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HXqB+piwjkEJ19ntlj5UslOO4MopgECCkMO54YeMotQ=;
	b=YHQJ7kro9bbPj3h0Fk5IZ1b7NKcQq9m5twg+t/5F/0IFv6w1TSAs+WqvPrxXK6PB+ZSi
	 ArE7e7M/OOo7p7qf04bjGTcCzUT90u2SwgBqGVkN5l44ACNIQQR50rdMeuMRkX2kvuo+k
	 qrG+OzZWn1H/1ZS5YgwuTnd/K3OEdpq3Jit0hlWPv7zKd1kVC0g/16+Dqm1JUEMZib1JT
	 3HaJcvNJFACiF+Qv3zh4RpfPGZqFhH8+z8IEk6xyRRYwHdbJPzvHzZ/82mlJ9FVQa8Cq8
	 MfFJxohUJXefjk7PDCtQwyBjlCbRjDINk2N4ufXUS7SZDm+tVn886LI7qWyOO8d1Y9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p8yuknG0;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 291E7606A334
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 09:16:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 291E7606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p8yuknG0
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b520f1604fso396483a91.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 01:16:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796375812; x=1796980612; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HXqB+piwjkEJ19ntlj5UslOO4MopgECCkMO54YeMotQ=;
        b=p8yuknG0RF3YsM5roZbowuxX8gozoexnovBqhUmmhwqjdi+FYIPIrM1j9clqN128sr
         KAk+ctqDKCtF+DZqhAYGvy4pgw1Pb8EgcPQxUWp7l2uJH276U5r/gPW9R9ToVVL6lu5G
         Ph2Algnp/I0K1VnA3om0wemlTvj0abmupZy1yenixqtVTXZrZc99dWZAT0MaAr98uKA+
         0acXnpd07qa2zkA8XO0wPgcn9g+hIEz+BbzY96W7UwPb+Aa/egPW48UP+V4U1L8hblv9
         n6oEA/In2HqiIqv5N1dyz8/r8OKEYegLiHwHnVSiJSDKcHGeThYSB1tAbpeYAYjWHYsn
         QKZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796375812; x=1796980612;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HXqB+piwjkEJ19ntlj5UslOO4MopgECCkMO54YeMotQ=;
        b=MKudz9yI4EbNaMz+IlaKOYbySKfL2kIj8ELchs526Ahdw8GIe/AIFfw98NwL6HPrMb
         OBh2jTbfGb9B/fK4OyiM+Pt1psFALRwHtoYzlL7VTVRXZgROE+89oe13TX1td/tTygwX
         0bFB/ncP8vgyOAWn7gQ2PSeElNpB64XDFfZoZFjvVBNU/bmxpf8OppnU4wGDMosw+KbZ
         tB33jxUamWP54iGC5MpNhFFKpGc1i0rqH9wWbBVo/bf/cjFCT+EUvyelk7Ahdjr0Mx2z
         Q9ZpEbhvqThnYqWHsGTl7WUDm0HAFgsmXwE/bN8uv1GV7zGQnqX8FSdZ2tVbXYRkN8Ho
         CuQA==
X-Forwarded-Encrypted: i=1; AL+hErFna/b1QbBkyPJ7v1wEQ/04Dr3ZyeiyKkADWyet0Y7LFI32Gj8gb4uYBm95VxNXSPTkafhPfbfivJuS7m8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8OEGdnPvTg+LrC1wzgXjNaBlQxUwq+H44RtH0CWXH1oQrby6kF
	0ucB7LBX6Or2+yqR9jU5ZrDQTZqRoml3p+2KYxP7Nmw7MwagPXmMPJMn
X-Gm-Gg: AZFdTZechn2MVLWlTQmCsFXHRdh7sM+evijYUxEtL0CHKTL9jB37WSPabbHXOfTmMeA
	PabE6+YujoU+LdiIFGNOgLoMTrTCgzr67MtFw/uTcSUW7OVLiL3GA2cX4x+cXUUdFSAPNCtipzg
	/0hICy/FFxzsDrNT0uoMfKlmkrE7DTr+qPawNCkICPfzK7WuPRrXxkvwUPHx2XHvR3/FMeI3IpT
	GCCEp2rY9ImGn2enWw5tZfVezI6hRwj+hiM0oKE7Ja3C1Vr77uFt1QTcoR+Ds/pFFciYD/WCtfN
	zsl2oWKYQeZo9RJWaDSkroHPOinXUkMYYHUeFF0rJKBMuBWkJq9mEkc5/MjUBoK9+IXkELrt4Ww
	s8avR1qlDIUWocYSoarGomczf05FqJWjPKnu76fnoIZFIO4mii/DKi/9gpjjhurn9d/EjNecz+Q
	gkSQZDIgKBj9m/cnzIA+2USUzhoztb8BDEQ2nSp9hAgOiV0RJ/Dwj4chfiMXvG4TUgfhvSQPb/m
	yZKiczRrDRZhR/6AmQa3BZacihy+k6TVK3uh/KAY28HKGD2q8pKcMTVXdqrMBFmi6yj+dgMJrxx
	Pjjn/w7iZ7QFN5SCHWEFY6+9uHdp6Z75dA==
X-Received: by 2002:a17:90b:37d0:b0:3ac:80dc:f419 with SMTP id 98e67ed59e1d1-3b5e06a234cmr1178475a91.25.1796375812069;
        Fri, 04 Dec 2026 01:16:52 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc54888sm2885970a91.11.2026.12.04.01.16.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 01:16:51 -0800 (PST)
From: Ping Li <leeonion.muyu@gmail.com>
To: miquel.raynal@bootlin.com,
	richard@nod.at,
	vigneshr@ti.com
Cc: tudor.ambarus@linaro.org,
	kyungmin.park@samsung.com,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Ping Li <leeonion.muyu@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 2/4] mtd: mtdchar: clamp bounce buffer size to the remaining transfer
Date: Fri,  4 Dec 2026 17:16:38 +0800
Message-Id: <20261204091640.444442-3-leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204091640.444442-1-leeonion.muyu@gmail.com>
References: <20261204091640.444442-1-leeonion.muyu@gmail.com>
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

mtdchar_read() and mtdchar_write() initialize the bounce buffer
size with the raw count from userspace, then clamp count to what
actually remains in the device.  The bounce buffer therefore gets
allocated with the unclamped size: a read() of a few MiB near the
end of a small device allocates a few MiB of bounce buffer to
carry only a few KiB, which wastes memory and vmalloc space and
may even fail with -ENOMEM for a trivially small transfer.

Set the bounce buffer size after count has been clamped.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Ping Li <leeonion.muyu@gmail.com>
---
 drivers/mtd/mtdchar.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/mtd/mtdchar.c b/drivers/mtd/mtdchar.c
index bf01e6ac72931..2b6e70864bfbb 100644
--- a/drivers/mtd/mtdchar.c
+++ b/drivers/mtd/mtdchar.c
@@ -133,7 +133,7 @@ static ssize_t mtdchar_read(struct file *file, char __user *buf, size_t count,
 	size_t total_retlen=0;
 	int ret=0;
 	int len;
-	size_t size = count;
+	size_t size;
 	char *kbuf;
 
 	pr_debug("MTD_read\n");
@@ -148,6 +148,7 @@ static ssize_t mtdchar_read(struct file *file, char __user *buf, size_t count,
 	if (!count)
 		return 0;
 
+	size = count;
 	kbuf = mtd_kmalloc_up_to(mtd, &size);
 	if (!kbuf)
 		return -ENOMEM;
@@ -219,7 +220,7 @@ static ssize_t mtdchar_write(struct file *file, const char __user *buf, size_t c
 {
 	struct mtd_file_info *mfi = file->private_data;
 	struct mtd_info *mtd = mfi->mtd;
-	size_t size = count;
+	size_t size;
 	char *kbuf;
 	size_t retlen;
 	size_t total_retlen=0;
@@ -237,6 +238,7 @@ static ssize_t mtdchar_write(struct file *file, const char __user *buf, size_t c
 	if (!count)
 		return 0;
 
+	size = count;
 	kbuf = mtd_kmalloc_up_to(mtd, &size);
 	if (!kbuf)
 		return -ENOMEM;
-- 
2.34.1

