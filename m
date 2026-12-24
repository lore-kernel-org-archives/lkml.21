Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798101270;
	b=xDY9/avvkjW9fyjQ1fz6jDrelJJZxICNJ4vdYUyc8q0ExCx5iDc6MCSmWkRBP2L5QAz0
	 5ay5Eeefn37qIHbZ8z3DlnQgtlZoKY5Sh5K+MVpH2TJmi1ZLImaUzXKoxOyhEMkZ8OfXj
	 fIerbILFW5AH4Xj5r2OF+LqmVDK0HymfDGbsUm0cx6IznOuhEx0MZL6U5RAAkTDBM0JJq
	 9JZMYDlFjDOeZC9LOCokVPyHzd0+EimCVieKOyvZlFtP2idGQ8M3uEy0A1/sDr3mpM9XR
	 o/uQU0xPTMnYOHnbIV296nk6qyUW/YatiDgQhOg8cxmpzT1kH1OoSCFlt24NPcnOwqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798101270;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=k5cQKdZvfGQ+Rd8T/xC7yop1HQY2CYa0ZJVRKEzAYdk=;
	b=GMrsGGCqoo6AYxU4PHnf3poJxEGNYn0vn3lV48TJzFpzGqVHNw6A69PGzbj0bS4TnLCN
	 8OJmm4mOwYpPddxt8ooR8F+P5FzbaXZbxuNyToSTxKBx4UCRh7/4HWrMKTdrHx9kgehIx
	 S/09aaH8XJAqV4tlH79rTbVZbjkNEXk17K3i11C7ymP+erFA8fHLzNOHP6NSBDGzkE8lq
	 eM9N/AGEfXcnG3tv3+W2IrVegs6z2NINaWMr9e5PoHQy2Zg6Ebjz8FTWv7MtiVUBeN6JP
	 8Ih7skaONfwfjHoCh9ALAzN4LAcSjNvwoQT5ZzbAQrPsMtcdUNZD34+8OykNz5nubqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pcL43+hI;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5B41606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 08:34:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5B41606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pcL43+hI
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce1b324c772so1582569a12.2
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 00:34:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798101269; x=1798706069; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k5cQKdZvfGQ+Rd8T/xC7yop1HQY2CYa0ZJVRKEzAYdk=;
        b=pcL43+hIj7qf3TH9GS7W4358FVxIeOIP/oKuMg4zFwwAQWBsvtnKB7qe/1E1h7XhVY
         AejYDj+/+uY54fhWkZorfQKn+eelf6a8iluq1cIUJgpkA1jLbjSATke5d/lyJVFN2+v3
         0ofGQgDfatGbUySMybhlsQog2pwT//cDpAk+NP/f2kPoxvJo1cjClLCpUCPTz8EgxrO/
         RaONi/cY81lQ8wMUteoSV83HPhUrCbjr73oW2bho/e6wPaWMt6vWuC/ZsHVYgW/fc2WA
         B6krMzByY11HBzw+TIyD7iBOSPIwQxk5YzrUrHa24iY+RLDSVpFs5OhE2Zidj3oWVEMn
         yFqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798101269; x=1798706069;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=k5cQKdZvfGQ+Rd8T/xC7yop1HQY2CYa0ZJVRKEzAYdk=;
        b=b8Qyyo/SbeqAPpPmh5sIPUjgosOvNXCsR8ZkqppMBNdYLhJiBPd9LKIy/2GlPGn2lg
         pw2HQ/7yz7wTIZIHmyeSTgL3oohJ1ZAKI1Hypm7x/qIu+WBNP/z/+9dA7Qggfcd8JiaT
         w2X8a9dwUwBsvTPKsq8SmJ+l4Spe4+UVuSB6t+HO2MXXOa6w4ZpvpdZsvAIG1q+893M+
         zoFvVUp4DmMty82P4umPjnhIxcX1etLSlSTFReJ8/9cjrljYu+nS21TW9edauTEenQSS
         LUlFvcXdxLf1NNFDY12eE2J+1P5H1rYqJ0mpkyO1VICBRsgEaXCTltetIhs0WJR2t06v
         8zvg==
X-Forwarded-Encrypted: i=1; AL+hErFNezINw/yYubGj9HvsIwQpMU5C59rxoA5X99Ax3h0xt0cQ9LqRiuQ0IGn0lNnIdLPQFWfFrnGUwxXQahg=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5XmNVhdANFh8kMS0gT/nCATUXxGejFuGPx0JEwIuFtLGMJYMg
	aYhIcHl9TYNu2q1BE77bHdlNV7k7mJQhx5sWthjuKA2tfDT9z3cqlxooFeNXbSF3
X-Gm-Gg: AZFdTZfJ+2zf8Aq5n4sj8RcPCChosDIFz5F2wuLib+YDHJEFVRfH+0o7nYWuXY6UDl1
	wvGD3IfX1hl54V6zktf4HYbseSDTBiW2GEeiRsAdeJWIII9UkK06d8aQc7gFFpWKwxjspb1xqm6
	19B7A8TtRrSDJTP3xVnfuDfdQIZTgkCq6Fh9j5rsQbjuVFKZiuIm4nLPzCDH7SeR80x1Bq4jR4r
	9eHIMHs6ZncHm++2kqM+Te/WCnr9j50RKxMU4irUHYJ7pm5USNn4U2FSxaYe/EbM2YvTVsusovR
	OFVsOfRHQMlu8Z7uL0nRlYsCEweC9OXWvhqijSS5gXQ0laJZZBRCGTmtZ3gRNm0GuN5WG/zpXR4
	HFX35Pu+yOiFOSQVyj5A79AQR4YRM03RDOO0W8j4likmm3Gkypa0N7eAuL1tGFt1AWV6XCYQswX
	JkRGemkZo+TgMs//guo1dqiwSxhREw2L3e8umn++CwZgw1BgL5uHzSjdN7KqAZVJy7mHQUPOSoG
	DVC9klIOAFABrDb5/pcZIbRbRpEsMCmFA1LNHXroQbgP5x69oH8JZlDgiTqhJUx8RqRusi1B/JO
	439B68vMINwh9C0s0mWrbpVK0srQxsljh+505kxH8qjyShBNM0QYOMICE6DI007HfITAveHN7Ym
	X/VbXgws=
X-Received: by 2002:a17:90a:b82:b0:3bb:e710:32f7 with SMTP id 98e67ed59e1d1-3bbe710345emr2876810a91.38.1798101269104;
        Thu, 24 Dec 2026 00:34:29 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm22709479a91.8.2026.12.24.00.34.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 00:34:28 -0800 (PST)
Subject: [PATCH] dm log-writes: Drop the super block reference when logging a
 block fails
From: Alex Guo <alexguo1023@gmail.com>
To: Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>,
 Mikulas Patocka <mpatocka@redhat.com>,
 Benjamin Marzinski <bmarzins@redhat.com>
Cc: dm-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Date: Thu, 24 Dec 2026 08:34:24 +0000
Message-ID: <179810126444.3850431.5016793608664247191@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

log_writes_kthread() takes one io_blocks reference for a pending block
and a second one for the super block write when the block has
LOG_FUA_FLAG or LOG_MARK_FLAG. The super reference is consumed by
log_super(). If log_one_block() fails, log_super() is skipped and nobody
drops that second reference. Every other io_blocks increment in the file
is paired with put_io_block() on its failure path.

log_one_block() can fail when alloc_page() fails in write_metadata() or
write_inline_data(), for example under memory pressure. io_blocks then
stays above zero, and log_writes_dtr() waits for it in wait_event()
forever, so removing or reloading the device hangs.

Drop the super reference when log_one_block() fails for a block that was
going to log the super block.

Fixes: 0e9cebe72459 ("dm: add log writes target")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Evidence that the bug can trigger:
      FUA write or "dmsetup message <dev> 0 mark <name>" queues a block with
      LOG_FUA_FLAG/LOG_MARK_FLAG -> log_writes_kthread (drivers/md/dm-log-writes.c:470-486)
      increments io_blocks twice -> log_one_block() fails (alloc_page failure in
      write_metadata :228-232 or write_inline_data :281-284) -> log_super() is skipped.
      Later log_writes_dtr() waits for io_blocks == 0 (:626-627) and never wakes.
    
    Similar fixes:
      Same file: write_metadata() :252, write_inline_data() :312 and the error label
      of log_one_block() :397 all call put_io_block() on failure; the super
      reference is the only one without a failure-path release.
 
    Build: Compile-tested with x86_64 allmodconfig: drivers/md/dm-log-writes.c.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/md/dm-log-writes.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/md/dm-log-writes.c b/drivers/md/dm-log-writes.c
index c72e07c3f5a0..ddfa0b6d46ba 100644
--- a/drivers/md/dm-log-writes.c
+++ b/drivers/md/dm-log-writes.c
@@ -479,6 +479,8 @@ static int log_writes_kthread(void *arg)
 				ret = log_one_block(lc, block, sector);
 				if (!ret && super)
 					ret = log_super(lc);
+				else if (ret && super)
+					put_io_block(lc);
 				if (ret) {
 					spin_lock_irq(&lc->blocks_lock);
 					lc->logging_enabled = false;
-- 
2.43.0

