Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797045870;
	b=smbA1KJL2JqKqlw96dkd7t99Sadl25iy9HxaLaNW0y64qFN+LnIeusGVyiDrjFaijVRD
	 cljvFOmyP/dTvIhvOkPoR87rhKZ8g/8SjzDtrm23+NcVvPZGebkfjkHp8qnyTdZTlKhkD
	 /F71bBYHMKztZHrAUaA0XbTnCH99FmhXVeFmyWVxKoL6R+8XkProNu4NOrxekYuJprdmf
	 CTBU66Osx7UlOwHPfnvkzU9XTXLRyM+NruAHtSrZxZDOiCFVydN5+i9U8Q5YY4MjchR4D
	 FRxQpEm3/GYdDJSt1TRP9D6tvIyDDN9veqfeQFMNnXUudK3Pug5Q8tOyhiJCI8Fv8zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797045870;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=63K/MB9udB18d5YHUOccK+ra+YpExoS/eopYqg59Ock=;
	b=NGEjS9gjF9uQ6rj8/6Pay519wqpFRYtzJosebdcnRQHrXkBDedVGghszVFsqnlPFHniO
	 h6g9UTqt8uvTGXXyztnEhueHPBCqPJkWhyIBdbMYuQpiL1BZYO15Eo0zu0cO/85vD4bsM
	 j0RHqxOZbEk/26eGkW4kboc5Z0cwLfXI7c4Z0Oab5fjhum86mtMZWh5W+1VAHD60qbVsT
	 5de6gPLF2XLRBAy5wHuneyh4iE+hODesbT4J9D7CM7MyvJLFZFi7q7h+R18H7sWTn75pj
	 fmYhD5a318BMGx4xlk3yHyg+wZC9/Vg7Yf/Oqtji/y/bz/rkHwrAAizCNRSfOPfpNIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=mlb3n3HV;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3984C606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 03:24:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3984C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=mlb3n3HV
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-93f2f2edb19so121294685a.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:24:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797045869; x=1797650669; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=63K/MB9udB18d5YHUOccK+ra+YpExoS/eopYqg59Ock=;
        b=mlb3n3HVPsY1ODfDiOVtTTDBrvlcHD86kcalkcQKd7TvA0ajCNBaW3zWp0ibdm9O7o
         6DxuETExHkBScz32n/og0SEWKruUwERPbJTUYB0yr24Z/scz34PmNVSHKWtM4VUVAlI9
         y2GyIjcieh+yoKXQPr4tAjfyexNZXPqGhkI7kzHnVtFL/QDSjEcnhoOBrrmjTz1nSVU9
         N2QvLeSs6/D3ltLyQc8Zp2Yq1B9AI4L/Dhs+7TEosHSoJ0kUU9dQZ4+BkZ/tdA1BkByX
         MgmSU8SqdfFtwmI1798m/pQLWNai0e0yPj2caxffE6S7j8CTbuR3qbcbC+WWhX+Ybdbl
         hIBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797045869; x=1797650669;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=63K/MB9udB18d5YHUOccK+ra+YpExoS/eopYqg59Ock=;
        b=LDmw6b9L0zpYojjKlVz3AF/5Gsc256rj0gkfJ3H6T3C/cGyEArwJoFXgmiBI5QSXxJ
         WLiPLd5BlUr02d9Sv+PPuAK9utEa/nu2Quj+ftCQ0q3gLBmJ5e2V6EPWiz80xTW0QB/3
         gOR6j2dGhBQQzejAXqobj3wPkZYlzo/WHaIyfukB5VE5AOrqskdwaw3pPeBzs7ikRZ5m
         QdSJjG3etBSJvPPXH7bAJNzbxhrYQeVHe0VzB19tbQr3YoxFz4eOjDmfKnOyAODbCx0W
         1eong6MZEDs8r91gM0ZuE29u59SNeclbEZEtaMmld+8haWgBZvAs/d+Sx7qQucNKir1k
         motw==
X-Forwarded-Encrypted: i=1; AL+hErHU5VatJX1syPFJCFPpe42gPLb+W5qd2gS/9FmyV4f76kZS3fgak5tEK1vDort0Vwj/S8gZiXwMm/VsOmA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+bwVq+AxMYA711KmR1C6zGsHH+BNBM6TJqiF7pAxSci4oWbmZN
	BzUboR104xNVQHGaTXMfVUmL2nLMBL66bSaNKq52K1xjyIXEHCJkAzBQT/gjuvnOIHI=
X-Gm-Gg: AZFdTZfNf5dxPdcDLjc519ml0wZXfeiaheh0sHUVI9OJUPL3sdDargFi3CFQsxarIcC
	SfyfzR+GamAQFCv0UZmukVqLq3pQ0i9Hv7hh67Si7jlGzqR+B+8N7AvK/R8Xe9k1FgeBaTQXaDm
	ay6oXbWAZrNMQ04OEr8BWtGXw7mVSEeniAapjHHILKQPNzeK5lxS8+4MLt+IfugZWecleXdCTpj
	VVRHuRnGQjINLmQ41LDb3GVxTkT2tLO1VQTZmlmFlO7aEBjDRC1+OaI42p2zYdCNE7O8p5Sbwrf
	29C+Oft2qaZ8P8MwoIEzcqrj8SWADwUHQ31FzWFvjRPtT0n1fRMAe3Q18aK5zurU+QO7ZrYyolQ
	Ed+DI6qXeXlASmamn7AmC4uMlnVZkrgO2VXH7v0/GrQSTXtR2+QrXqKhmqHvVaWCK1GMY8sy1aa
	7oaIcLyVr0QX6MPFV7EkQgBWnMjLV1wGVVQR2gOy5tIZX7gpFvHPI0KE9D4dVDAcdOMQFBia8A1
	6cjq1HkjMqlXaLLgSPxHk2N29teTn7JBkraidb2s1mV682hpby6YuNZWBaX2xmvdcu3BtbRUQUe
	boKPJY/JRyCARfhb4+YjqySmjhoda1GvGkRmofY1b4GZ5r+hwftzjRXy+PAOwj3EoAJvz9JFU91
	EuIiyqSSXMIFtK5J3tnqTZDo=
X-Received: by 2002:a05:622a:304:b0:536:458d:525e with SMTP id d75a77b69052e-55ea9de17damr3571741cf.37.1797045869139;
        Fri, 11 Dec 2026 19:24:29 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:dd5e:58b9:ee7a:d349])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3eefe0csm36049516d6.35.2026.12.11.19.24.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 19:24:28 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>,
	Guixin Liu <kanie@linux.alibaba.com>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] nvmet: check Flush data length before skipping write-through flush
Date: Fri, 11 Dec 2026 22:24:27 -0500
Message-ID: <20261212032427.8896-1-bugs@stellman-greene.com>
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

From: Andrew Stellman <astellman@stellman-greene.com>

nvmet_bdev_execute_flush() returns success if the bdev doesn't have a
write cache, skipping the call to nvmet_check_transfer_len(). In
testing, the target returned 4 KiB of unexpected data to the host. Move
the length check before the write cache check so the target rejects an
invalid Flush regardless of whether the bdev has a write cache.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex); I wrote this changelog.

Fixes: d416800776b5 ("nvmet: avoid unnecessary flush bio")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on mainline 03b7d7c0643b (arm64 QEMU, KASAN, write-through
bdev): 16 of 16 malformed Flushes succeeded before and failed after.

A reproducer is available on request.

 drivers/nvme/target/io-cmd-bdev.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/nvme/target/io-cmd-bdev.c b/drivers/nvme/target/io-cmd-bdev.c
index 72618dced191..704df727dd57 100644
--- a/drivers/nvme/target/io-cmd-bdev.c
+++ b/drivers/nvme/target/io-cmd-bdev.c
@@ -349,14 +349,14 @@ static void nvmet_bdev_execute_flush(struct nvmet_req *req)
 {
 	struct bio *bio = &req->b.inline_bio;
 
+	if (!nvmet_check_transfer_len(req, 0))
+		return;
+
 	if (!bdev_write_cache(req->ns->bdev)) {
 		nvmet_req_complete(req, NVME_SC_SUCCESS);
 		return;
 	}
 
-	if (!nvmet_check_transfer_len(req, 0))
-		return;
-
 	bio_init(bio, req->ns->bdev, req->inline_bvec,
 		 ARRAY_SIZE(req->inline_bvec), REQ_OP_WRITE | REQ_PREFLUSH);
 	bio->bi_private = req;
-- 
2.53.0

