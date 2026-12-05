Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796496486;
	b=QBQfjBo/Pwt2OMBNwB/MBNbYveSSTo2TRRp4vcBvwpxcyTN+skB9Th7wm7HzuuDavxv1
	 IH6fijzU0KfAMINifSeQ19dw4+Sb69O2QSutuqIE86ZLLcb05lW/2CbwKBD7pqFAc/54E
	 mvuUB8ZAnUnQ2SZBAN3dk/ZSOI6Dt7yzKVzaX9jeBqj6EZPOjvz1LMf6AwzJSq22B33Pp
	 bZVB3IWgtgtFk0Jb3Hm3cUyXtUYHaXJ8VmkvKnpcOACjaK6TWVP+qe2ZewnDKQFj0Mc2M
	 mO22fMwSBzZewqiqzB6fzZ75vuYbt09aNwPDBUrmc/9/ki3XML/DtCk+4egPq1w6QPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796496486;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=M3QGHf7RXvJEknyLZ2gzODyYQi0Y7DpP5BHMgXgS9G8=;
	b=JVqvW832hEINRjVJMQ9fSB6dBK0lqbYVdjWlnbUDpBRiMXlKrIm30gkIQu6ERP2DvTwZ
	 sD5Cv+k1p8EZgwrrGQNsZ8+HjgcKPxE+yYqS4GnFLnIWzHrVNj5rkNJ0x0ryxzsMaVM7M
	 Yfwf435CYp3Pc6qX7IC9ka30gF7q9rjcdSj6gSmECBxnouwKHK1wBZ8+w3YyuqbSOMLhK
	 m8s+NU4CgzJYEN/2+y6526HEUfy29mpYtwo84fgPR1PdItyKjkOA8xJ4fHSGPyIZQjJZc
	 xVK4M3GWdRsKItcKcUS+CqF8w4eeai8rhjoQF0r905DUlWEsIr/ilgeB3ktFjwGRvZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FdyKxhDs;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6079606A33D
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 18:48:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6079606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FdyKxhDs
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5d5f12565so1586499c88.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 10:48:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796496485; x=1797101285; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M3QGHf7RXvJEknyLZ2gzODyYQi0Y7DpP5BHMgXgS9G8=;
        b=FdyKxhDseGwhZx/bgVQlqQhWNPlDb2vy57lJQ/mi3mYrurW7ne/SNGAUwS/1T8s4uW
         gMXHYvTTkPREzaKE+glQ00HuQTWewrCLN3iJ5SnNjiCqjl5QW0EoouHYOFLpPNcGQRMo
         rpbjmjyUhldTMnuKy2FQfUE9xND8M0rWlWcJalYsjWXhkTQC6fw0lQpu9eVJZR7ZEiSC
         2sQKNleEMKPMLOkKcYYhKFl8riqBM+4DqaDD3GtMjgkEp4SwzmcarXGu8l3qlS6bX2tW
         XgUdyyqg+032tj10eg/kTFM0BVEBv7ZnNWEhgVQKZi1AR6I5Mute0+//5lKidDBHwILy
         0mOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796496485; x=1797101285;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=M3QGHf7RXvJEknyLZ2gzODyYQi0Y7DpP5BHMgXgS9G8=;
        b=A3IFPfqbF7ZuryMe6qKdWoi+XlmywZJHi4k0puhqI0fQikQuWpJ/VxPguxuil/oM/e
         JOARHAKnBMAXiIeFHntvyZctO5Ko04cdhD5IivxPmUp1GDttsFBCdAaYoRIz5ySYjBMg
         PbFccMH/5bscij/dJmTliwcWXaU/9+MPpp8Y6lkCKXlLOWqZPrcCapKnfqv/KTteL8Cl
         afNMRfFBLU7i8K80bLzpfk6SXMW+JOX2mNAldPJoBmCMZr0cAWa8QIj7ECA0VrV5OpsZ
         BqXVMnUTJpKUeX0C5ivK7PyMdYkEEwxj9Lg8WeJFrOoYoLJCIfGJbBMPIdGj887JhBB2
         bPnw==
X-Forwarded-Encrypted: i=1; AL+hErETjC9bAD+l5Z3J9JV6WVr/72JqkKMhFCmZDwGbMMKHHHw4KVVIds8dDYJ5Z59m2kXRnw/TwkE6eCCSSFY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/BlJiPNfAtPmsOAyXll/kkImt/ENRt4HZohdDCYGwTNySE6Lib
	h/c+laHXk4LMB/mhgxTIOq5M+BCH13fIUC0AbVcEqmIiyu0UtZ6EDbI1
X-Gm-Gg: AZFdTZfm35oUy3+JPi4w8dFkeGuL0gIPzH9TdH5jRZs99kdRHGuwZy4qWPI5F+Mv9jQ
	Ap9qK/rHhr31xlHSyFxP/Ms7CcvN8lDq/evtOVhsbWM0bkWoS9I1Vjzo6WBJn8+dqDPMjToFsjb
	KYsF/+nne87vQbxJbCcHtzrPcHQojD7ehfgK9+vXbwzLNiDZx1vLIe1G5EJdvEgLh1dd+ZOot2u
	3oN1122TRfhc8tWPxYFnyYKi7plh/hRfWxyCCRBOlLHOpWzp7aAueWz/RiTkxVproFvRuPLwtj3
	KE7vPmm5P8LE1LfBCtkvAURSc0U70GC2jano8IZ3aPPLAUuhQcsHhDDnGswj4cVt7uqoPJSrMOl
	4RQJEC6v70bSZw7SGvsdpO8NUd++NmOo/4TMQ5spUKgvTQbC86uWl35qlhBo4qgeie+mHGJixV3
	G6LAvm8DaUPfXeJMZsJZV/6a2NuYu+/x78i+aEF7PC7H95Vuhbu8J2WRG0+10KUUXbv5NwYI+5K
	JFOQV9AG7HwPe/4wViMthe/mJBr/P9fmLZdfch6QXabp7cJKul9GFO1nPE7M7D7nd/m8VRgySFF
	SebuiLU8qcPXWDBnwwNxVN2xbDsKy7ysr3AwDxArWbfX2TQ2PpdMFw==
X-Received: by 2002:a05:701b:270f:b0:1b5:c1f1:ddd5 with SMTP id a92af1059eb24-1b5d7105806mr5233396c88.12.1796496484405;
        Sat, 05 Dec 2026 10:48:04 -0800 (PST)
Received: from DESKTOP-7QP7L26 ([45.190.211.215])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6480265sm19300132c88.14.2026.12.05.10.48.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 10:48:04 -0800 (PST)
From: dev12124 <joaoanandalima@gmail.com>
To: ardb@kernel.org
Cc: linux-efi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Jo=C3=A3o=20Guilherme=20da=20Silva=20Freitas=20Lima?= <joaoanandalima@gmail.com>
Subject: [PATCH] efi: fix memory leak in efi_mem_reserve_iomem()
Date: Sat,  5 Dec 2026 15:47:40 -0300
Message-ID: <20261205184743.1195-1-joaoanandalima@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.3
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

From: João Guilherme da Silva Freitas Lima <joaoanandalima@gmail.com>

Hi efi subsystem,

I reading the code of efi.c and, is noted a small memory leak:

In this line:

	ret = parent ? request_resource(parent, res) : 0;

If ret == 0, is success. But, if not is 0 (ret != 0) ?	This patch added a verification 
to this case, removing res for evits a memory leak and return the ret.


Signed-off-by: João Guilherme da Silva Freitas Lima <joaoanandalima@gmail.com>

---
 drivers/firmware/efi/efi.c | 5 +++++
 1 file changed, 5 insertions(+), 0 deletion(-)

Thanks to read this patch!

Cheers, 
	João.

diff --git a/drivers/firmware/efi/efi.c b/drivers/firmware/efi/efi.c
index 355d4cb04..01dcc0bec 100644
--- a/drivers/firmware/efi/efi.c
+++ b/drivers/firmware/efi/efi.c
@@ -1101,7 +1101,7 @@ static int efi_mem_reserve_iomem(phys_addr_t addr, u64 size)
 	int ret;
 
 	res = kzalloc_obj(struct resource, GFP_ATOMIC);
	if (!res) 
 		return -ENOMEM;
 
 	res->name	= "reserved";
@@ -1113,6 +1113,11 @@ static int efi_mem_reserve_iomem(phys_addr_t addr, u64 size)
 	parent = request_resource_conflict(&iomem_resource, res);
 	ret = parent ? request_resource(parent, res) : 0;
 
+	if (ret) {
+		kfree(res);
+		return ret;
+	}
+
 	/*
 	 * Given that efi_mem_reserve_iomem() can be called at any
 	 * time, only call memblock_reserve() if the architecture
-- 
