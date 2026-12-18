Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587648;
	b=wxB6K5e+cscpbDJdsfc1x9A5nEhXZB1j9A1hnlLCglXdxb9FwekpF182eJJcqx/m0X+u
	 x1ERb5asvUHDC2Bkg5HqNPf093gs474WqFX9ERpZG+QlRQyd+VvuYTxXQwsmIg6nc0fbG
	 EFjKXAHvMTJGn4dEovZ3/mHL4lHlL1XVxdKv4jzvv3j/IbV0rup8pGcR4Jx5xJcIzX8U1
	 mIuhW1IQ+zU68wntJ3J8Bo0PZ+Wku6WIG38hoD/L6XWa6IHjWjH4PzzwtN/JD6idUBcE+
	 V1ZY4PP+Gxlh55O1gUQ9AZfY6IaRV1BzANEZMMbeE0PEHzquiYD4ER+N7cUBCxvzUSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587648;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cXgOfRGmwx9ZQTEVIg5tTg7VIP5MvGnzdcDWt8u89xA=;
	b=du2CGumULU3mTeO7W8kz8dEdn19LCmJIOcQstJfrrsgyoyUmpBfFsUo+ODDT1WmbJxkX
	 /8fejX8sl3VOOGpckfNEgdAgLDYXDFcyt7qKOIZm2/KpR36B93xNQoRjZZ48omWzVI/ml
	 4YR+OY+fg4C9jm0wKv7QTyCyxeiLIAF9DvQpNTTTe2juq+cccEnXhMEUeV7G/nKjGAdKp
	 L+0yLS8z01t8i/o11CuQRnJmTJKYaF7jj9PNlgPf0EU61WWcpeSZEbtyR4GmZecMQi34z
	 bxKPXf+/ELcREzOgW1sGSiOgQdgS7Z9NhI103ra8yJpqJqnwEdpuojNwR2ioLmc52KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=LlLIa57K;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0745A606A332
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:54:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0745A606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=LlLIa57K
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce3ef8368d2so349471a12.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 01:54:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797587647; x=1798192447; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cXgOfRGmwx9ZQTEVIg5tTg7VIP5MvGnzdcDWt8u89xA=;
        b=LlLIa57KjxjtgTLDuvreacrpOBkVhIbIEJZYnKE2MExJGlcnnE4/eakFDBr/opDAk7
         hVQaqInyr1vyE5KmEV85i1nmftuqSReZC9DT2TtWQEDAG5zgvikaPnOZxrthL3q5jqyz
         MGRm7PwHRv1XVeRlXFmmGFoqCHb4Pjz0MGpv24ixMQrNVLzr7GB5i+j2rysi3q51HJfh
         +2Vs2eNPHQgNfSsndLjpDhPURlR79ogyz4NGOILY+XrwHmUpLNbG+3F5N3CQHUNgkcbi
         TI+o4sPuIhVc35x/KIIq66GE2WU7jDwEWjtXmaxGBUA6iTKFWzfCQLaBsBSyR1nJ9usJ
         /5Wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587647; x=1798192447;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cXgOfRGmwx9ZQTEVIg5tTg7VIP5MvGnzdcDWt8u89xA=;
        b=gRXvkMymSCBE68sGijxCLAi/Vj/WCb4am21Q0BI6r5q6k0HdoA7rnHFJ5ihlMtkv28
         z4558zA7cj5EhhjvTcoWi04RQ//v+GEwmtjwW8uJ1l5+py2SC/6/urjqSaohbwlK3zCi
         IMveLNRwtGSphSJAGzLhFi0dUSO3t+MDECk5wKcXgss+8DsZGrFN/bRCF6nlOjf48RES
         vIWwlN/qgSD3D+Nx+QaxxbQtzded3rsk3s+p+P751M/364DF1XqUdMVky1f90CNp1z8Y
         tsVvfzuIJfdHTH51Tfic8QsEyMj7AmkymufzQA1kabJFAWQKItyfcYfTfRqcMH8l/Okw
         WQ6Q==
X-Forwarded-Encrypted: i=1; AL+hErEXuAxqTPXOYtMMdFVioCoqWel0Qk5u+uHCVFQJOqimdoL1Y4NsFUIXPB7zHDEoLKpKF2WadOKrujpKV/8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvSgfIYNBlI5oyL+1OWrMOXCj9vJtaQVJj1ZZooBmGkZzT1YC/
	Abco92ANa0JAINOV24eJVMRqd0eCRycG4jGPI6wzF11pQim53S2ehb/V1DlYC2b46Us=
X-Gm-Gg: AZFdTZeniwUyvbLP2JHxtY4crILWTM27nq7UFJo3hkNcRSg9VG60/m5i2D28W8VoF89
	1ONjKulK58bIRIposSAe7q9IZAYckh3p/8ZKZizq5dmdB3Nm0+P9eiu/9jHmTPN9REqyh7I0sZG
	V24sdiPg7eFd8U+4PV4zfiHsjD0QF0McEZ8BKcaMFiRcZjYC/Cir4SeqXvfi5pUTFT9QGGBflw1
	rSVeZFu8uJK7xcx7CUs+7OdqfChO09gX3oOHYfv2XiDSBIwjTMHx5Zk85U0GfvuqPhU0Wwig5TA
	62xZCpbFqZygZTKyvPmN1LyIwSyHCYqBCOhF15q+ngNfZf/OhYkjbUYJj2V5tTkQOetVllCPwAn
	2fwxuFVdmpdeR5WzBaXuLaR0WD1HdXrjVMv+UsFFseTHQrzHds8CmZR7yKmH12jmNNaWVqd14Iq
	LJaa+obiO+5HbkJZwaGgcF5MCkvMBPp1reG838YkhSEQeS6zmn811g24cclASFzg6mZcQQj2Fad
	1bD+xo39p3T36ivipNFjpOSO/2S87rao44rZBFS2Ip1mMHn456awfHHnH2iBdh7ZyjmATSIyuFe
	L5MKLdJkinLqF/lE7ycqhylZYuWMxJkZ1lFVEZsMV/fGwqnHuJnuDwGTK85jHoiXN2XQpl7ep/Q
	UpFqihkZLE0gri4LyJQ99/D4h7cNQFDmQqi0=
X-Received: by 2002:a17:903:4b47:b0:2e3:643:279b with SMTP id d9443c01a7336-2f548cc4ce4mr34075855ad.31.1797587647243;
        Fri, 18 Dec 2026 01:54:07 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f55970114asm27768795ad.74.2026.12.18.01.54.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:54:06 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Pratyush Yadav <pratyush@kernel.org>,
	Michael Walle <mwalle@kernel.org>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: Takahiro Kuwano <takahiro.kuwano@infineon.com>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH] mtd: spi-nor: release read lock and yield between read chunks
Date: Fri, 18 Dec 2026 09:54:06 +0000
Message-ID: <20261218095406.4156626-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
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

When a controller splits a large read into smaller chunks (for example via
spi_controller_mem_ops.adjust_op_size() on a slow SPI-NOR bus),
spi_nor_read() currently holds spi_nor_prep_and_lock_rd() across the entire
while (len) loop. Concurrent flash callers waiting on nor->lock or
nor->rww.wait stay blocked until the whole read completes, and on
non-preemptible polling controllers no scheduling point occurs outside the
flash lock.

Move spi_nor_prep_and_lock_rd() and spi_nor_unlock_and_unprep_rd() inside
the while (len) loop and call cond_resched() outside the lock whenever more
chunks remain. Releasing the lock unconditionally between chunks avoids
depending on need_resched(), which waiting flash callers do not set and
which IRQ-exit preemption or sleeping SPI transfers clear before the loop
continues. For single-chunk reads (ret == len), the loop runs once with no
extra lock/unlock or cond_resched() call.

For RWW flashes, scoping each iteration to the remaining (from, len) range
also narrows the locked bank set as chunks complete and pairs every
spi_nor_prep_and_lock_rd() with its matching unlock.

Signed-off-by: William A. Kennington III <william@wkennington.com>
---
Notes:
- Target tree: mtd/linux.git spi-nor/next (base-commit below; sending as
  RFC for early review ahead of the v7.5 merge window).
- Runtime testing: compile-tested only on spi-nor/next; not yet runtime-
  tested on mainline v7.4-rc7 or on RWW-capable flash. A non-RWW
  equivalent (using spi_nor_unlock_and_unprep() /
  spi_nor_lock_and_prep()) was runtime-tested on a downstream Linux 5.15
  SPI-NOR system.
- Build testing: compiled drivers/mtd/spi-nor/core.o on spi-nor/next
  with ARCH=i386 W=1 KCFLAGS="-Werror" COMPILE_TEST=y CONFIG_MTD_SPI_NOR=y
  under both CONFIG_PM=y and CONFIG_PM=n (0 warnings). Not compiled for
  ARCH=arm, ARCH=arm64, or ARCH=x86_64.
- Tool-assisted preparation: Gemini assisted in porting the downstream
  change, rebasing onto spi-nor/next, drafting the commit message, and
  running checkpatch.pl and the compile checks.

 drivers/mtd/spi-nor/core.c | 27 +++++++++++++--------------
 1 file changed, 13 insertions(+), 14 deletions(-)

diff --git a/drivers/mtd/spi-nor/core.c b/drivers/mtd/spi-nor/core.c
index 91e140f4721a..05aad7176d13 100644
--- a/drivers/mtd/spi-nor/core.c
+++ b/drivers/mtd/spi-nor/core.c
@@ -19,6 +19,7 @@
 #include <linux/mutex.h>
 #include <linux/of.h>
 #include <linux/regulator/consumer.h>
+#include <linux/sched.h>
 #include <linux/sched/task_stack.h>
 #include <linux/sizes.h>
 #include <linux/slab.h>
@@ -2008,44 +2009,42 @@ static int spi_nor_read(struct mtd_info *mtd, loff_t from, size_t len,
 			size_t *retlen, u_char *buf)
 {
 	struct spi_nor *nor = mtd_to_spi_nor(mtd);
-	loff_t from_lock = from;
-	size_t len_lock = len;
 	ssize_t ret;
 
 	dev_dbg(nor->dev, "from 0x%08x, len %zd\n", (u32)from, len);
 
-	ret = spi_nor_prep_and_lock_rd(nor, from_lock, len_lock);
-	if (ret)
-		return ret;
-
 	while (len) {
 		loff_t addr = from;
 
+		ret = spi_nor_prep_and_lock_rd(nor, from, len);
+		if (ret)
+			return ret;
+
 		if (nor->read_proto == SNOR_PROTO_8_8_8_DTR)
 			ret = spi_nor_octal_dtr_read(nor, addr, len, buf);
 		else
 			ret = spi_nor_read_data(nor, addr, len, buf);
 
+		spi_nor_unlock_and_unprep_rd(nor, from, len);
+
 		if (ret == 0) {
 			/* We shouldn't see 0-length reads */
-			ret = -EIO;
-			goto read_err;
+			return -EIO;
 		}
 		if (ret < 0)
-			goto read_err;
+			return ret;
 
 		WARN_ON(ret > len);
 		*retlen += ret;
 		buf += ret;
 		from += ret;
 		len -= ret;
-	}
-	ret = 0;
 
-read_err:
-	spi_nor_unlock_and_unprep_rd(nor, from_lock, len_lock);
+		if (len)
+			cond_resched();
+	}
 
-	return ret;
+	return 0;
 }
 
 /*

base-commit: ded8be76c0fa9ec26ffa03e8da27c0f60f0c8c1a
-- 
2.98.0.rc1.299.g237ac43ce3-goog

