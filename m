Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797170976;
	b=5FzgUXznSFbaHwdirQC38vsYBOfY6Nexa0M9XyUxE2fWpXf2con086R9qSOFYlLYa+xV
	 e8csVFcEShuWuEZRkJJDK4i+DsQJfORsQ4D3dyW4QegjNc+KHkmbTt6JayoQ5w7y6sSN4
	 XEoMcLUTWh9OHPOQ3jlOxu80xP1FuQG9Ry2nIqK+mxbboVzMENTILq9km3K51NNJNIbF/
	 erLM37P1Kw5IMo1gBsUJO1+h2NLTu+zno4tqFd7FIL4ILxZ0M5Z5vOaSAgEEhx7sKgDo3
	 ZLrl/S2u301xtKMz5IpcudYhIUwsvopcv8vm9bQazuTXsZY9vJDvmMSdCkAlPeJFhnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797170976;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=cHL/ml/ceAlGe1548lYAkKWYUeLuAQOdtXtYH6cirzQ=;
	b=W5H8zLQYryUbh7K7n+C4hVnM3rr3Gbpc3QpFS7tUYLk6f7dyGtGOdnmOTdHW9dhjWBzc
	 Gu2keImt8Vi+U4f24Zs70UXOKa/hr/K0NO/hBNuLYzucU/UB0iwONzrWAdBRfkFAiWxZU
	 njmCybaFMI5ARBMhTRvIjFCv9qSsTVSrbnOWjw5pxysAqKvs3dmmkNiLcmYj6ukZH4T0H
	 1D7gxPlnWo7Bn+xs3259UGZCMfDS+jm3SDiXEw0E+2jwiDAj0NW2VsvpvV0n1k1dPzChX
	 YVZ1PBpPA5kwgs7fxso/xV4JLHQC68Y12Ab6V39xYkcx2zdq8/WK2bzM8ynhhaC4Idw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZoubqDHx;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B912606A336
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 14:09:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B912606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZoubqDHx
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-94b0803169eso80624385a.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 06:09:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797170975; x=1797775775; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cHL/ml/ceAlGe1548lYAkKWYUeLuAQOdtXtYH6cirzQ=;
        b=ZoubqDHxQsVw/OWs/SrzjJnJx/478EZhrRO0zovcq6UEjoMqJJL16th5O+BHky3H6c
         rJFBUCv607z/Vt70Z2bZy/X6EQLpHXMEY8fvlevsWFPE026x+2Ae5xqFoXiGCdZaROBV
         a1wWmHhuCxo8qlFsG0RzUrZbkWNa360tPYVllATVbQ6uqhMlPTzD6FBHO2MQMbVDS8On
         sMxasHNi89vQ4617MKLiv9HA2XtrorzxCan3t5/YBfhJq9I1qUzlaedkUmRC/dQxR6mh
         X5HX3KqHyMY8bJy2zVcC7ULeOvMbL5zVhG5xywInUQdHFGO8xGctC8ppcryyY6dHX1N8
         TQIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797170975; x=1797775775;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cHL/ml/ceAlGe1548lYAkKWYUeLuAQOdtXtYH6cirzQ=;
        b=U9yX1X4Xnx6McwVTLrAMsaHc/W1CFCV9eEdkQ/rBpjdHlJ0ORDGrn4oKwNZexbS/Cl
         7XEvfykEpNW9HXnXU3AIqoRPiPtjcxjqRRpSkYGDWnksdMu+5qqCs8QdnUO8GgPrxUZp
         3uVuDZEk20nyKOAo+fGJcN3rkeBhXh0O4cFoPhzlY9I907b3xoKR0JrHdI9/Tge0vbvJ
         QE3znDbQXkJKjoqpZeB3wAexqThmTu1FCogMVfpgmgJRNGAxH6eoD1poR4Wz21SF+su7
         THoqgvXZH6gKskHCH4fA3OGls/LoXUVEeHn/LRw+vyK7mj8nBW56WvnFQu9NVn/iYIqL
         RRng==
X-Forwarded-Encrypted: i=1; AL+hErE4350L5rLmwqNmdm3WVPxSz0fhhAqUn8ikn2MkvJINrRwVVNJN+sJlBlbYcBLu5zA9EmhwJqhxm+KAtp8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9dlfSn4JKPr5ZAFhGYzF9AqId848GUSamlaBydDtDbR9EbkNvR
	Bge/LvIEnhCH2Dsy/zGXmI4DfYXpJQqK+2uNfkzaQhRY6WPSgey32QN2
X-Gm-Gg: AZFdTZeXzhJor06SpMccowuS64pcwnZueXhEECf6voZ2zxTi7sFhWZPq1GwbPebW4iv
	IAKrWOGW3xs7k+Pqu6PPGQy2bMcwLbGVFq/uceRjDPXDUZ5Kw83Xic7brxR/TWF1aQHCOYc4oVD
	cvF28u1rrw9dqUMKSCbtTx5SkasBQXUE13lRJNaqYSxEwswKeYgVZkq/C9TPbtMAFWs7w7aYGSe
	e+f3jePAV08YWd1v2Aq3hUMsuADAg8ioVMUN5KaPJT+Ev3a8tAYaBalO1mriMjMAKXz5Efk75qe
	/kvZYpAE5ZdIPXFswJ/AuqKt2H8UcrvKmWiekJ7t7+9Dnza2yHCdv8QcZIbaP7kNY+lXihSiuTm
	myMm6mjpo+nYOTGzLDGPx1QuNTQs5TDVzDAuIgSV/8/i89sCh/65qmrp3zdkVv6A0ULCuLXfC+x
	jEHACWmHl65Sb3aX+4Xznw/XFuBjdDsDSZYm8UymLRPxOCdMlF9pWAgt09pcmk3AsW6Y6dz5Sqm
	klS52le9so3R9Y7lVVKgjRhM/wwXvgK9OUGwDrgDGFv8qYFM0v2PI2rGIM+QiALRHFcCgMyb7LI
	LbrmZccIM7OqPUFsjtmIHZKpDDJy61HGBNs=
X-Received: by 2002:a05:620a:40c1:b0:947:7f5e:2b63 with SMTP id af79cd13be357-94b003529c3mr710568485a.34.1797170975281;
        Sun, 13 Dec 2026 06:09:35 -0800 (PST)
Received: from localhost ([70.8.223.26])
        by smtp.gmail.com with UTF8SMTPSA id af79cd13be357-94c2720b45asm161904785a.11.2026.12.13.06.09.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 06:09:35 -0800 (PST)
From: "Peter Graham" <petegeeg@gmail.com>
To: "Ming Lei" <tom.leiming@gmail.com>, "Jens Axboe" <axboe@kernel.dk>
Cc: "Jonathan Corbet" <corbet@lwn.net>, "Shuah Khan" <shuah@kernel.org>,
 "Randy Dunlap" <rdunlap@infradead.org>, <linux-block@vger.kernel.org>,
 <linux-doc@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
Subject: [PATCH v2 1/2] ublk: clear UBLK_F_NEED_GET_DATA for shmem zero copy
Date: Sun, 13 Dec 2026 09:05:38 -0500
Message-ID: <20261213140538.d235cdb9ec748da8@gmail.com>
In-Reply-To: <20261213140524.2c30e5e4cc5ee07f@gmail.com>
References: <20261213140524.2c30e5e4cc5ee07f@gmail.com>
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

With UBLK_F_SHMEM_ZC and UBLK_F_NEED_GET_DATA both set, a write whose
pages match a registered shmem buffer still returns
UBLK_IO_RES_NEED_GET_DATA. ublk_get_data() then overwrites the encoded
buffer index and offset in iod->addr with the server's buffer address,
while UBLK_IO_F_SHMEM_ZC stays set and ublk_start_io() skips the copy.
The server decodes a bogus buffer index: kublk fails the write with
-EINVAL when the index is invalid, or if the bogus index hits a
registered buffer, the server silently writes wrong data from that
buffer.

Clear UBLK_F_NEED_GET_DATA when UBLK_F_SHMEM_ZC is set in
ublk_ctrl_add_dev(), matching the other zero copy modes. Fallback
writes then copy into the buffer passed by UBLK_U_IO_FETCH_REQ or
UBLK_U_IO_COMMIT_AND_FETCH_REQ. Document this in
Documentation/block/ublk.rst.

Fixes: 08677040a911 ("ublk: enable UBLK_F_SHMEM_ZC feature flag")
Cc: stable@vger.kernel.org
Suggested-by: Ming Lei <tom.leiming@gmail.com>
Assisted-by: Gemini:gemini-4-neon
Signed-off-by: Peter Graham <petegeeg@gmail.com>
---
v2: per Ming's review, clear UBLK_F_NEED_GET_DATA in ublk_ctrl_add_dev()
instead of skipping it in ublk_dispatch_req(), note silent wrong-data
corruption when a bogus index hits a registered buffer, and document in
Documentation/block/ublk.rst.

 Documentation/block/ublk.rst | 4 ++++
 drivers/block/ublk_drv.c     | 2 +-
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/Documentation/block/ublk.rst b/Documentation/block/ublk.rst
index f07611b0d4..b182835fc9 100644
--- a/Documentation/block/ublk.rst
+++ b/Documentation/block/ublk.rst
@@ -599,6 +599,10 @@ Limitations
 - **Contiguous data only**: each I/O request's data must be contiguous
   within a single registered buffer. Scatter/gather I/O that spans
   multiple non-adjacent registered buffers cannot use the zero-copy path.
+- **No NEED_GET_DATA**: ``UBLK_F_NEED_GET_DATA`` is not supported with
+  ``UBLK_F_SHMEM_ZC`` and is cleared by ``UBLK_U_CMD_ADD_DEV``. Fallback
+  writes use the buffer passed by ``UBLK_U_IO_FETCH_REQ`` or
+  ``UBLK_U_IO_COMMIT_AND_FETCH_REQ``.
 
 Control Commands
 ~~~~~~~~~~~~~~~~
diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index 3ab4a5e91b..5e0ed5afb5 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -5030,7 +5030,7 @@ static int ublk_ctrl_add_dev(const struct ublksrv_ctrl_cmd *header)
 
 	/* GET_DATA isn't needed any more with USER_COPY or ZERO COPY */
 	if (ub->dev_info.flags & (UBLK_F_USER_COPY | UBLK_F_SUPPORT_ZERO_COPY |
-				UBLK_F_AUTO_BUF_REG))
+				UBLK_F_AUTO_BUF_REG | UBLK_F_SHMEM_ZC))
 		ub->dev_info.flags &= ~UBLK_F_NEED_GET_DATA;
 
 	/* UBLK_F_BATCH_IO doesn't support GET_DATA */
-- 
2.53.0
