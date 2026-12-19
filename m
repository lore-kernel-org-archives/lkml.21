Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797721038;
	b=AtdmEajclHsjHRVlDeuGlem3G2PRB9BfTgiwCnX+2QH0cuu9A3QeA7d2bbvxs1mnE1hx
	 43ZOzSxn+/fdXOOQB6N1xNJW3KIbLyr/lW+J+fz0bMx3qdMByE4m6VICE3j8BOke003ug
	 ArLargGzIpp1NUbBc/YVAfK/GwfkWypSVyfiNSvJ2BIHjhP5jX8LJCw3gzDRsXxJE/HR6
	 kWKUMAICC+3NKsOtyuaWiR6USd/DX4a8jH1ec6qZMlkrnaDgxejTuGEi10X9ICPvpz89G
	 SzL3//WEf5u9ttMUQc2rwK34BMVNHMJC5VqKt8AsOCORGEPuHx2KMeqo/CPkYpf64QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797721038;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6ngdhCguWbPhJPyafUXGg0zl1sJwGYf2FKpOoEM2rX8=;
	b=GfHh2C7eAL6yrcDcH5a1HqxoXF93O5qIosNQ8ykqYCy4ZirgodC8AqzeCgx+xSD5XHHV
	 XsAfWhG/kxq/WbGWn4RTWBRwMM6cYY7ZUElQ0V/O3vFDjzgXP2W1m5O7A39ONUVR6l9B4
	 R0dtiQcDSknNfh21iH7LjPAQ8ZjvE6PenFBwCe3NoBFXwNYM5/WsYWTXGJLM08xHEqtaa
	 fGEeUCo1zLtF+Ba/0ThiaZl/lrNcIvtsTSbloS1GVij2VSIxULblch+dCV/90ocMC3y7r
	 Tzoz04ZmxgEU4cAfwjv3eo/vHqOS4ll/siRiCf5AcBUPE+mq83wjZnlb1uzuC6crOwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WU9i6VjT;
	arc=none smtp.remote-ip=209.85.217.41
Received: from mail-vs1-f41.google.com (mail-vs1-f41.google.com [209.85.217.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAACB606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 22:57:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAACB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WU9i6VjT
Received: by mail-vs1-f41.google.com with SMTP id ada2fe7eead31-7db2037c561so1590078137.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 14:57:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797721037; x=1798325837; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6ngdhCguWbPhJPyafUXGg0zl1sJwGYf2FKpOoEM2rX8=;
        b=WU9i6VjTAYKq8vMpO6jBj8CHFB5dW+mVsYuzDFnrR1NNflnXv8h4IiiiK5tiKne/qe
         AHNd7bMSVccOpUj5rzzq4E3kqFdgiQkFsofqm8nwOgeI8+Gh2PPNWf/swrwhzoddKuNp
         Op81xvgU1L2gm7hLTQQubzJ1eu/mrzt8hIbsi253YiWADLEROl4zitEsnunWvZm78lqP
         lzOgUO7sJBOVdbtwAIFGQ0AjPWXT0n6FGHGb6DD8YZTIXwd6xMGdqQbJvgjl08HJ7gZS
         GAqw1EQC0BKdIBmlk5jJd06QYkp83cUAvib+79itZCZzsCm3hEkLVpt4Anl4cZ+Qw8xj
         jXWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797721037; x=1798325837;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6ngdhCguWbPhJPyafUXGg0zl1sJwGYf2FKpOoEM2rX8=;
        b=hYwU40H5GQq1mL3C7mWUrGuOw7Dqn/swLHDaZ20UrhlfGZ0iV2HfTreDGUVzwfg+uz
         IFYyKeCS7kLz1drjqXgnpVoTbgDcl+IqSiABl1glBysxDxQb9/qviMGAZLFYxd1Wjjrj
         zIxfgHG5XRrfTfjTy/bbBsVrppP9Cs8p3T/vbllbzceAKWiQnmPlCpXln+v1Xrdb4Uzq
         9B3bqAIpk4Iv0nzAYyxGcgSpJ5c2WmhWwW7CwFF84rFADNycdqiJ3pZZcMuXdg3Zx5dW
         nePli5G/IcrGuH5gZTjHF+zQSFu4vZOroMcRAYKt3e3INobbqwxeHSiY7q+i4gPQ5Efy
         kp+w==
X-Forwarded-Encrypted: i=1; AL+hErFfIRRCpG3i6BTLkB9gZZ/fo1uCppG+HPRC9VKUDAqegP8rsIPWiM2Ot/DsEZbvbeba5pmHj+QlGhHkPYw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFX76X7ZOzc2kAF6lNoKZ65iKrDqz9Z64w0z1hgDAqQPJhbfmR2
	PdTtcWoFWEWoaqngMxr0+OdRUSyTC8Lu/p75zXUX7fDJiLBdjM3LP/ki
X-Gm-Gg: AZFdTZe8iJJRwwUnFUpkk+C8lik4tncq+vLtOqIQMYLyFJMB+hwWhhNTf1AkI8s4PMP
	wgqPOPo8NI6cewIrFentnI5jCgec7NSNYQte7hG/lfthqiROMtZdhBLYbvnfXZE1EUkYFhOgx6+
	eO7gG6K/x+wS19BZjSN7qyJrdVjPQc+k5c4XqElUyzcBIG+nRp8/sKs0zHfH5lXVk5EasLwhbTN
	g1GC06azisHDwbaHLgoT7arZ9F75XgpCTBfsD5/l/yvlVgkUafkc8KprtpLhXB2h4O231zIlYCH
	HoQGKm7ssVdCrmLK7pt6oC1n6IqMvIhQH/JaVorsjlPbT5zPWSYS1jt+CLzZBEiAsU3xgwxZtpB
	hZj3iEYcyEUkYNXX3Av+/zQhIFgW7UkRkQ8XvuSPbVkigct8bfcsTDeUJagmRt5IEx6yNdzVpiT
	r06Kn89n3Ko7W1ACaw48RmfknexbUF0dD5T+oE8Q04K/R/XuvAeMrebeijR5KdjUGptos7o7Ca8
	bWr70AnwB9SSNZtH34UpixY0vEFJiTq1h+KoYEgUe/0KOZCsJ8KqgJWt4qn4MEqcbnYorIM/gKj
	KoImOTDao+Gf49ZIB+0bzI0vpYt4iGmGYulg67q00Ln+fmpQALkeFxkumoJPRiw8nMFnrAoNiNF
	4WHD8PyHY16x9ytjtyfacLtLtjEWW6uqLRgAkB1GhldxqVlUCaxXXcAOrKOaLGd8Wlu8eDahS65
	0yMQ==
X-Received: by 2002:a05:6102:580d:b0:7db:56a:eb07 with SMTP id ada2fe7eead31-7dd9094e56fmr843866137.36.1797721036719;
        Sat, 19 Dec 2026 14:57:16 -0800 (PST)
Received: from instance-20261219-201330.us-east1-c.c.kerneles-bugger.internal (12.7.24.34.bc.googleusercontent.com. [34.24.7.12])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dd908f8bd3sm844578137.9.2026.12.19.14.57.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:57:16 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Sathya Prakash <sathya.prakash@broadcom.com>,
	Sreekanth Reddy <sreekanth.reddy@broadcom.com>,
	Suganath Prabu Subramani <suganath-prabu.subramani@broadcom.com>,
	Ranjan Kumar <ranjan.kumar@broadcom.com>,
	"James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: MPT-FusionLinux.pdl@broadcom.com,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH] scsi: mpt3sas: handle non-EAGAIN errors in mpt3sas_base_attach()
Date: Sat, 19 Dec 2026 22:57:11 +0000
Message-ID: <20261219225711.31509-1-davemadmaxxx@gmail.com>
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

In mpt3sas_base_attach(), the error check 'if (r) goto out_free_resources;'
is nested inside 'if (r == -EAGAIN)'. If the first call to
_base_make_ioc_operational() fails with any error other than -EAGAIN
(such as -EIO from _base_send_ioc_init() or -EFAULT from
_base_event_notification()), the error is silently ignored and
mpt3sas_base_attach() returns 0 with a non-operational controller.

Move 'if (r) goto out_free_resources;' outside the -EAGAIN retry block so
all failure return codes from _base_make_ioc_operational() are handled.

Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
 drivers/scsi/mpt3sas/mpt3sas_base.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/drivers/scsi/mpt3sas/mpt3sas_base.c b/drivers/scsi/mpt3sas/mpt3sas_base.c
--- a/drivers/scsi/mpt3sas/mpt3sas_base.c
+++ b/drivers/scsi/mpt3sas/mpt3sas_base.c
@@ -8666,11 +8666,10 @@
 		}
 	}
 	r = _base_make_ioc_operational(ioc);
-	if (r == -EAGAIN) {
+	if (r == -EAGAIN)
 		r = _base_make_ioc_operational(ioc);
-		if (r)
-			goto out_free_resources;
-	}
+	if (r)
+		goto out_free_resources;
 
 	/*
 	 * Copy current copy of IOCFacts in prev_fw_facts
-- 
2.43.0
