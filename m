Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798086803;
	b=f3oet+9p16iOOecsgsPS/EKvW6c9pCjVV0VSs/eysgY1ujMbQSFIz5wbpXYRHpDikfqC
	 uecRjJ9ASKzAIHlysD2kz3Zo1VoxCdCDhtrF+/Ke4/aqsCQZzT74DHqJ+LRdl/CKvtKQz
	 eoJpczLJo+blsrjYI18Z4zdrsY7FYPVQLudB8QCN2IGU1+ycTVo6NxaYar24AwvtrJdPt
	 /WEPbQL9JEWFjkOBG1wKHZCEPIFLfrP7jEgWTeRzg16kWtyrgqb93Nvgdjpx+MbXo4Tiv
	 JKxvtCY40ejDfYGTv774Tg43EVngKTxnI3yHUgq/FJUlD7CL7jAL73jQeSsiB7nXoJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798086803;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=4HQd0er66byPWM482VabpT3Zm0sjInnqcaD4UELQJHk=;
	b=ecEhnC6KiJj/WvEKAqVBPnifK5Oj/TgmmlHJ/YIORCcVTAQ72Qhd5ZChtB1v8cVRK5ZL
	 Pvnk/oFtHnPRmnMaTOrh/5rKv6T/eOuEIWh3TH0dDG0Lk/kyBEsL7do00ldg6snU9j0JK
	 v9WjdCBQnBYwmE72zYGgq8bKorChOI+Uq0gZHbIw9AGPnw/nGxYe94WzuMmhZq8XZEkPp
	 z71hGZXvsq662yjTQhY/9m8rJSFg107tanS3uEo102ctsW7YSk+KDFSLyNGngVdw4Z2VF
	 HAsFnkNtgKsTYn4Z1pBUk8vrYFZKR+rLfP2SoinPN2C+EaNXmYaW0WNIxMCdtlx57dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--mtbala.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="iIyGlQD/";
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 849D0606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 04:33:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 849D0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--mtbala.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iIyGlQD/
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bb6edcff86so3291138a91.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 20:33:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798086802; x=1798691602; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4HQd0er66byPWM482VabpT3Zm0sjInnqcaD4UELQJHk=;
        b=iIyGlQD/hpm5+mhZL/oY6Wj+QIZXt61VoqZfZW41kE/HVlEroi9/KgYJDANrdC2XTk
         DwqZU8GlsUZWCW2YS2tZaRpS4oVxvUqy0Pcr3LIYGB7h7DPHTi/q2/1/pZPPUOoQ6AB8
         r6P7ztvNvRZs2aivp9Gqugl+E7+rK4gK4lHgpKfeJwaRLlX3Won+iTW253/6YQvBESUc
         yN50BiHoZr1VljujJ6HYwCMcK1dxjKp+wGhtubQB/tpSWAh3VFhyogzh1pA7W9awNEGn
         qZYk494SjWN7u+3yNYsFlEmeTcsqKzmVRwzUC9qyCM7IULv843hJf6q7vA0Aqi861GYN
         znWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798086802; x=1798691602;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4HQd0er66byPWM482VabpT3Zm0sjInnqcaD4UELQJHk=;
        b=g6Vh6NUHKiP2A7KcQwMKmAoh4L8uuW5vGkNnmjNjyI6XFRCbaWqQZlcft4pQCuPrfL
         tXY3NBjvkJ2AIxsrd0zjAIOrFFcq5p1h6CITN9N/Jp8WVtspSib1cGVxlnIPvjVnomjC
         Rs6NCzFgjkEYGXbL11xGHEmTDibnZxEcq/XRa6hBjjVSO8ftDG71gtoeJEy2PV/6oBnT
         IYODDYcnLGC1N4f0uxT/BZhS96Pa5m8PQrEEL8gOAWrnkVdpKD+mlXc+GOT9T8E3pntk
         S2Uki8x42Kp+V5hTwrGpTC8qxEkOqVzFsNC+Nk47uwjo3qhCoofNJvyTbqqfNMo+ccOL
         X8DA==
X-Forwarded-Encrypted: i=1; AL+hErEdTliVmdDJuLCu7md5gTxVWV2knGFZsFicc/UJ+1HqyOuesO/D1z9PKGVCjqYTPj7/iZAi091CCcsCza0=@vger.kernel.org
X-Gm-Message-State: AB4q+uESR9RMD726kAzb79ESU2f7TA/d3voMQ/3i+MA3DwyBi2wNVrAy
	ClvGAdZFz3lHsGOfbUhigXJ+E8fqGyPXYHNTOohB4NYIyEL3ARLfcZX9B839sfuOnMVABtLpziC
	CQ1RElg==
X-Received: from pjje12.prod.google.com ([2002:a17:90a:630c:b0:3b3:b733:4d9])
 (user=mtbala job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:4c90:b0:3b9:c2b0:864f
 with SMTP id 98e67ed59e1d1-3bbbb7c8b8amr7236849a91.51.1798086801362; Wed, 23
 Dec 2026 20:33:21 -0800 (PST)
Date: Thu, 24 Dec 2026 12:32:51 +0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261224043251.1892464-1-mtbala@google.com>
Subject: [PATCH] checkpatch: skip MISSING_SENTINEL on incomplete ID arrays
From: Bala M T <mtbala@google.com>
To: akpm@linux-foundation.org, apw@canonical.com, joe@perches.com
Cc: briannorris@chromium.org, linux-kernel@vger.kernel.org, 
	Bala M T <mtbala@google.com>
Content-Type: text/plain; charset="UTF-8"

When a patch modifies the declaration of an existing *_device_id array
(for example, renaming the table) without touching the end of the array,
the unified diff hunk can end before the closing "};".  In that case
ctx_statement_block() returns a truncated fragment, none of the sentinel
patterns match, and checkpatch reports a false-positive MISSING_SENTINEL
error even though a sentinel is present further down in the file.

The same false positive also occurs in --file mode when
ctx_statement_block() stops mid-table at an inner element after #else
(for example, sound/hda/controllers/intel.c and three sound/isa/ drivers)
or on macro-split table definitions without a trailing semicolon (such as
cxgb4, cxgb4vf, and csiostor).

All six sentinel checks already require $stripped to end with "};".
Guard the MISSING_SENTINEL error on $stripped =~ /};$/ so incomplete
array blocks are skipped, while complete tables missing a sentinel are
still flagged in both patch and --file modes.

Fixes: 22c2ed6996ac ("checkpatch: check for missing sentinels in ID arrays")
Signed-off-by: Bala M T <mtbala@google.com>
---

Notes:
    Tool assistance (Documentation/process/generated-content.rst):
    An AI coding assistant helped inspect ctx_statement_block(), test edge
    cases against upstream *_device_id tables, and draft the commit message.
    All code, tests, and wording are reviewed and verified by the author.

 scripts/checkpatch.pl | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/scripts/checkpatch.pl b/scripts/checkpatch.pl
index 2e43deadc..2bdeffb95 100755
--- a/scripts/checkpatch.pl
+++ b/scripts/checkpatch.pl
@@ -7860,7 +7860,8 @@ sub process {
 			# Strip field assignments.
 			$stripped =~ s/\.$Ident=//g;
 
-			if (!(substr($stripped, -4) eq "{}};" ||
+			if ($stripped =~ /};$/ &&
+			    !(substr($stripped, -4) eq "{}};" ||
 			      substr($stripped, -6) eq "{{}}};" ||
 			      $stripped =~ /ISAPNP_DEVICE_SINGLE_END}};$/ ||
 			      $stripped =~ /ISAPNP_CARD_END}};$/ ||

base-commit: 902b6b938e50b59e47d86d701f9ad36f24d57a48
-- 
2.98.0.rc2.307.g244b56dba8-goog

