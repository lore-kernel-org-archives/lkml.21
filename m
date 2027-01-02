Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798874630;
	b=PN79WaAhdggBdy6W51ZDREZClqwu0am++y5ZmSKUAsrOVmpaj6Zz1mMEaJcRQFCx3r7z
	 JEmMhiqozOrVbQ8VNTZ9WDQs1Ih0TLa+SPphgg3WANp5etE0RNAsYE7lfgXXShRSgiYlo
	 yL2n/T1OA11YhvfTeH8nVfYP/UYrNnVS+Go7JGJhAm33SBPIBgIkIZ4KxMxdSc07z/42H
	 LlND4LD2sbkafcpBzzhq4fb2RM5cwV6JtVrlODQG16p6ZtfdJsOjRFp0HykhIdfkmdblr
	 s7DVmPBJ5jGD0mZ6TKYoexQ4IJDKiqy9Le0U1wvHwq1w/+gMWu/TkX8cuCTDRxzVnJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798874630;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bU0SxAJ0KHisWwjMGSH7gfx12WJJniDLixgk8PsMu78=;
	b=bRoJnKwURX1QqpzZm+Os7+djN+OYn3/+2AafRTW2RILiSy/ZCcvJ5VMCCta0LastQNb6
	 cfMo7++of4+u72wff5kRonMtX+WeusNrn4u0kvRu9Y7MJ47tm2sk+qoMKFoBmCxnpS7v7
	 Q6DnsDuIi2a/6kc20KJ+j+b1fHjjRRMndYwI6yjdEXAEwnOJttUlUtLXbhjxgOLnEYb6O
	 FzdbRBLGbjmratqSFAJkYPV/tfOv3OZUPTLuR1y3Nj0fPmWqWqUYj6bHymeItGbAtOW3R
	 LV/EXdtOHNU6XS/jkZBBwjC6wo5GDYxExGSjvQtnnwweat1PoQWsY8aZpVNDPrHR2Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GqdLMWbc;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 630C0606A683
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 07:23:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 630C0606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GqdLMWbc
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8f156ce1844so5127932b3a.1
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 23:23:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798874630; x=1799479430; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bU0SxAJ0KHisWwjMGSH7gfx12WJJniDLixgk8PsMu78=;
        b=GqdLMWbcwVzFikWPDxE+5BKNNvKcg4uCvzVdIEmWUjQ2n2HAXPJOLiZPxuVkUbbpXr
         Ndla7xWCgtvkPxifndfps61LlMJu1LBVKnx6LFrmzzzqtXHD3MWKUJO9yNGhoBOL3r9E
         ALiiHksRecOtvpY1mm5ix7xYBprDg+2FIo43tlRICUaKPcZy86qGf3L1ZQxGNkryi/7F
         HsRxqqGtNdkl2R/mNuWYdbVnze6G6sBBKfZo2Aedq5XuKJ9V1C4IAo77DpWPFrrT9qCx
         Wy7fO38/RVhfBbH10eVkKSOyJRrct0FHzJsPvhYLkieRq9mgxljQVUhoDXZhKYGrIjZg
         We/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798874630; x=1799479430;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bU0SxAJ0KHisWwjMGSH7gfx12WJJniDLixgk8PsMu78=;
        b=1xS/2fSk6a7eSYWFn7bStBPwQON1a7tXL0zrk1NIXGq8HdfZKENRJ2E8a+/gUK70GU
         UQONwKaILf8WRHymIPlIvvN1TyyqV+CM5sVNhYh+rYU/1H5ZX3tf1tdrekENiZgFJZ/b
         MCJeouakHytaySZOPhglg/0UMa3XgjIbd1X9jvUd5NDPZ4B5G0rq+3YdHA0pB4frJVmu
         b2qD2yLmlnFOY5okxn3H4Az7RW0pbF50q4uuXKR9RBfJHIf4xsKMl0J8QcDiAvrPX61/
         9NWV9j3g/hgSIG1VSUX0Fv1uXXY8g305UhuHC78aqXpNahoBe88c/KaAnK99tXZyzp53
         T8LQ==
X-Forwarded-Encrypted: i=1; AL+hErF+t1oEHEjCxm3pvhQ2Tx3UWfp/TXaNHaU1V27du93NRm4KeWuByJT9CFFsY0RZFSmizJdCmxAXzB/BZjc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHx6djN/jFjdGi2D1LcCb9Sm3m7GQx3vj+XJvEWoXd+tjuGRSfJ
	+ZBtsaZRrPBx9ZJaTKKy5Ss38O1QKABvEYp8/+SyXCUEamaWKvS/S0X78jyiSkHQkW4=
X-Gm-Gg: AZFdTZfIBwT3wL/oWcG9r2tF5e99HmTmA5D1WgPNjxHOiCcYl+ZIot7nrj+dvvkKIbn
	dmQDHnPrdIwHDEZuB75zUm+EV4c6+SMPj93qr5fTgk9rG4wIB8FbJriLNfad+oUm3e0eM0VoaTj
	41olMAIZPajAXUjD9QWgQ3CY5SlP8VNWNmN1vM1oKRBAlf+G1/qTWPi/ilUwoJhe5kxZt21VEMZ
	+rDD18X6gWjUR9TmdaUYlkB8jtiaYorcQ1NWF//83LOAmB4LiB96ob5yLjn0ZvJFgF3XTYKIP4D
	o/EHs/abv/S1zxwct7Zz1ZxwafzfcJVuvCPao7OP2kIQsBBfVFZ0rYYJVK9DWgq34JHNy7cMRWp
	2JdqbdSK++cOSI0aHjr9AZioX1eCyh1XUvMQ+9sA347fDlAq4sg86MJaNZh8jnWnhJgEaqCLlJl
	TYk41k3zwv2m2ZcmNBtyUL+YxOEJ985TfhR6voRI6V76/0IUMLHrWsqwMLqTgNifWmdZUme3fNO
	3aIIGk/qJJoysOElOYp6mEGyuPflVoJds4F4nLJFdYqFZl44pNQjuHNACu0HvjvfTPA4l/1BRLI
	61heWbEHg0LuQpbTPGn82iaVnWU7XGoWIfQalWLMdMqNKbX2gckbK0ApdD2mkn+YkskYmbkSHiL
	26O5CR3ZfLmbh82baZEuL
X-Received: by 2002:a17:90b:3c83:b0:3b9:730d:678c with SMTP id 98e67ed59e1d1-3bbbb42112dmr21871347a91.20.1798874629634;
        Fri, 01 Jan 2027 23:23:49 -0800 (PST)
Received: from localhost (60-248-16-127.hinet-ip.hinet.net. [60.248.16.127])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb815599a7sm64509067a91.5.2027.01.01.23.23.48
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 01 Jan 2027 23:23:49 -0800 (PST)
From: Chiachih Wu <wuchiachih@gmail.com>
To: Ryusuke Konishi <konishi.ryusuke@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>
Cc: linux-nilfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] nilfs2: fix endless readahead loop at mount
Date: Sat,  2 Jan 2027 15:23:46 +0800
Message-Id: <20270102072346.29074-1-wuchiachih@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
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

When nilfs_search_super_root() finds a log at the start of a segment, it
reads ahead the next segment. The number of that segment comes from the
disk and is not checked. If it is so large that the last block of the
segment is the highest possible sector_t value, the condition of the loop

	while (b <= end)
		__breadahead(nilfs->ns_bdev, b++, nilfs->ns_blocksize);

is always true. The mount never returns and can not be killed, and the CPU
is stuck in the kernel.

Skip the readahead if the segment does not exist. It is only an
optimization, and volumes with such a pointer which can be mounted today
can still be mounted.

The bug was found by fuzzing with Papora. Claude Opus 5.6, an AI assistant,
was used to analyze it and to write this fix and changelog.

Fixes: 050b4142c9f3 ("nilfs2: apply readahead for recovery on mount")
Cc: stable@vger.kernel.org
Signed-off-by: Chiachih Wu <wuchiachih@gmail.com>
---
Reproduced, and the fix tested, on nilfs2.git for-next at 124a4904ee3a with
x86_64 in QEMU (2 CPUs). Not tested on real hardware.

xfstests on the same kernel (also in QEMU, 3 GB devices, default mkfs
options), 632 generic tests: 174 pass, 422 do not apply to nilfs2 or this
setup, 35 fail. generic/740 does not finish in this setup, and 21 slow
tests were left out.
The results are the same without and with the patch. As there is no fsck
for nilfs2, the volumes were not checked after the tests.

A reproducer is available for the maintainers on request.

 fs/nilfs2/recovery.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/nilfs2/recovery.c b/fs/nilfs2/recovery.c
index f5e0d86abb..986180146d 100644
--- a/fs/nilfs2/recovery.c
+++ b/fs/nilfs2/recovery.c
@@ -967,7 +967,7 @@ int nilfs_search_super_root(struct the_nilfs *nilfs,
 			goto failed;
 		}
 
-		if (pseg_start == seg_start) {
+		if (pseg_start == seg_start && nextnum < nilfs->ns_nsegments) {
 			nilfs_get_segment_range(nilfs, nextnum, &b, &end);
 			while (b <= end)
 				__breadahead(nilfs->ns_bdev, b++,

base-commit: 124a4904ee3a18a6e98b386d711fa55ecc12c597
-- 
2.43.0

