Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237272;
	b=NpAx3SLvaZh8jKVemTUF9wJuCuukF1LA5nDzvnmzBeKDVEsf910YOlOgORZgLZgYlNJX
	 E/DpN7B6m43LJCMJ1FRXRkFVVdlhMGijHks00IDWo7Lqziy0UQdRsK89iwCptLil2WLGn
	 fIHZrraLPWwjn5hbTTaNY32x7+ZJ3Lu8uqza4kH2AfvDYQW3Rcr2K7cLTMIlPy+7JqOTi
	 lbEE5w7TnKhY17dZvV6wuZIO9c3Mq0nFmWQCyDMssCwIK/gTx1lEnW7K62n6JTTyWslQF
	 aPGsPAuO41gMSLM5xmEnAuI0w8jBwylIPpmIJGyq3rSsO041AexHgEHU0q5Su/sA87g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237272;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mp7KWF8PUgxUuI9ZN53XtzYSSOwNg3hCx6wtT4aWtw0=;
	b=UyCWvhflipdv4txrYnxodjCnLANwflyr4Svc6XTTEdguDHJ7f1EmRF8SW7jjy1fSeRIG
	 iVY81PF8CnJU4JkzcdT8qOoi00eREwYN17BwtbCFrPU7yzId+jh3Xfuyyf6wV32wjPiYu
	 a1fxKYv34vzrdYLLrlzaCc0PDK8OT/rgsUaSTr0A5mBgMqDNHE1Q0vyjtK04J6zB49ADl
	 2xA9PeBjHfabK3/epz5sRJshnaVETyi0hEhIYPto5zerYnOP6VOma6HR7xTKorsln88/+
	 96hLD0v7KM33VXQ9T4D/+N9IrGH9hEOV8VbbZGuk88p4Ews56O43ZJsWOFFSxbBrqcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ds493VIi;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 244C9606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:34:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 244C9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ds493VIi
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-386d1859e1cso2532035eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 00:34:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797237270; x=1797842070; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mp7KWF8PUgxUuI9ZN53XtzYSSOwNg3hCx6wtT4aWtw0=;
        b=ds493VIiyBVma12s0HN09Wrhq9vdeRJKWFQp9iQi5EfbD/1n6z29ott+G3bhoqlc3Y
         FYE/YA9GK8wMNKFtb7g/ylzjBRO/F/eeteOw3Ebp0IAXLFs2cNr7hDac/dGR/R6I2mXX
         ARQMiJoT72F5K5LQ2GNu0bgL6Mj/9O1pNiEQ9vWwPbsU71VRPNU9Iz5lujlaTSMwhvJ5
         Oh+jJDoBjDOjZmxGvXWR+WQt855b7G1Uffa5j2Ff9oylN+P/A2KH8rP6KkmHbQj8aVO8
         70M8gbZQubbPgT8rkrjx+pTs47yq92kBxf7nbM9RWvXDry5xRRPs6CANAbTrBi2NOFot
         4AEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237270; x=1797842070;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mp7KWF8PUgxUuI9ZN53XtzYSSOwNg3hCx6wtT4aWtw0=;
        b=YhhdPUP+0sgCz2HsAAOeUFQqu5oE4QadhsdCI+uI5BtMlk3E6sY+uarI0wi91ztp8y
         unfOUXMrD/R7nHt30Yh6QGCKrwC/8LlnsB0O+6ld8qCZcrEzH0m/qDw9QlQwPguj5gM4
         qcQM0UTmqP3TdMoCxZLjvdqTOl3QwUNaMSv9e3Tm/AjZboEwHdaYaH7iT45BSbW2Exeu
         HBnAs2LzWAh3eraWiLD8iv6O87s8FOJs1Hhkc/nqQcL1c8ZxrD1aSvv87Egcjs2iyfMd
         wbFxx04PGoT5DQ1VWxedC9LZTlmkJdltrWsaIpne3DdoEAo8SdF9lDzENG7UJxD3mGXc
         gskg==
X-Forwarded-Encrypted: i=1; AL+hErHBrjBC80gWQi7wTgv5l6Lqrpeeiz9GFsKYbLcsq1Hd8A8NtSum8sLP7VWRzKBvA1oG4aypIDAsZKGbdps=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Fa0eKK7PRUqnQ9MHKmsLusd64B7p1HTI8V0iTWDtIelhhq4pi
	Z6+B6GYtEOV1T06ZWIfCAhmUbcmoRnyFJtyoUHGDSu9Tn82Ko9ekHX+1fDWkJXlm9ek=
X-Gm-Gg: AZFdTZctWiGpo6qoBCFg7C84chBqPp7muqPYQtIcadAuUvkrMjANjV/hjgr1IePDs8H
	Fs4/VnV5+je1Y/xmty1DrFfi2kOrV1fYQIQpdMeoWcjea0hdrcVousK2Ix2hbz+qEHKzyz8uVxH
	haTfvxM6VGIaeWfPVFZs5j6jyocMt2suiWg3533/oWovbega6b7EDdfsoSshqvMewB2bOj9uwjy
	Nj5wi6OsZGdZW6s8fS+mwGNArSnkdA8RaphiKAjPHwofxoqirhqfR4Mz93q3kj5JIuObPtfBzor
	tswwDlvNgkVDgBznMVTMV0TTTojLRHGNt4d4R7zdHs1d9D4K5kb3FscD+dGYBgjUYZ+6aX8myfl
	Oj5LV7jbX7atMGMziJvkSdx5WnBl3vHTaULFAvR7kUop7Y8FnpUNPTsrvGS4rIsehvG3LDC32Db
	nQwMt/5w2PholelpnBy5HCJGEsRAfersJkGJOPzagZa+I/lmjnE+7voP4tuxM8KXk2e1QwPH54W
	jW5hi6QEX9/6lr4f/N0THpaWGbn4kNPg1C3IyN+NjWaZ7ZHK4UHWiWjudipmRVk1Ke332Db8GPG
	REPiU0ZZBBJktAa6u9xouTmYkA==
X-Received: by 2002:a05:7301:fc0c:b0:36a:2f6c:490e with SMTP id 5a478bee46e88-389f4879bfdmr5799896eec.6.1797237270204;
        Mon, 14 Dec 2026 00:34:30 -0800 (PST)
Received: from dell.vpn.host.chaitin.net ([2001:49f0:d142:0:1fa4::])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758ec66sm23861925eec.8.2026.12.14.00.34.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:34:29 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: Richard Weinberger <richard@nod.at>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] mtd: nand: ecc-bch: Clear ctx.priv when freeing engine configuration
Date: Mon, 14 Dec 2026 16:34:24 +0800
Message-ID: <20261214083424.3846701-1-0xbeac@gmail.com>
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

nand_ecc_sw_bch_init_ctx() assigns engine_conf to nand->ecc.ctx.priv and
frees engine_conf along with its internal buffers on subsequent failures
(such as nand_ecc_sw_bch_init() failure or OOB ECC layout mismatch),
leaving nand->ecc.ctx.priv pointing to freed memory.

Callers such as raw NAND drivers that invoke nand_ecc_sw_bch_cleanup_ctx()
on their error path then see a non-NULL nand->ecc.ctx.priv and trigger a
use-after-free and double-free across engine_conf, bch, req_ctx, and the
scratch buffers:

  BUG: KASAN: slab-use-after-free in nand_ecc_sw_bch_cleanup_ctx
  Read of size 8
  Call Trace:
   nand_ecc_sw_bch_cleanup_ctx

Set nand->ecc.ctx.priv to NULL before freeing engine_conf in both
nand_ecc_sw_bch_init_ctx() and nand_ecc_sw_bch_cleanup_ctx().

Fixes: 9994bb3f36e3 ("mtd: nand: ecc-bch: Create the software BCH engine")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Notes:
  Compile-tested with `make W=1 drivers/mtd/nand/ecc-sw-bch.o` (0 warnings).
  Reproduced the KASAN slab-use-after-free and double-free in QEMU by calling
  nand_ecc_sw_bch_cleanup_ctx() after nand_ecc_sw_bch_init_ctx() failed on an
  OOB layout mismatch, and verified 10/10 iterations pass cleanly with this fix.
 drivers/mtd/nand/ecc-sw-bch.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/mtd/nand/ecc-sw-bch.c b/drivers/mtd/nand/ecc-sw-bch.c
index 9d382d11e97..5d1ea985144 100644
--- a/drivers/mtd/nand/ecc-sw-bch.c
+++ b/drivers/mtd/nand/ecc-sw-bch.c
@@ -267,6 +267,7 @@ int nand_ecc_sw_bch_init_ctx(struct nand_device *nand)
 	kfree(engine_conf->calc_buf);
 	kfree(engine_conf->code_buf);
 free_engine_conf:
+	nand->ecc.ctx.priv = NULL;
 	kfree(engine_conf);
 
 	return ret;
@@ -282,6 +283,7 @@ void nand_ecc_sw_bch_cleanup_ctx(struct nand_device *nand)
 		nand_ecc_cleanup_req_tweaking(&engine_conf->req_ctx);
 		kfree(engine_conf->calc_buf);
 		kfree(engine_conf->code_buf);
+		nand->ecc.ctx.priv = NULL;
 		kfree(engine_conf);
 	}
 }
-- 
2.53.0

