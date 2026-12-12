Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797088910;
	b=rhaBUwQlnK5PjfSUgcmogYh7mAS/SMZspZfAZCgxmnzvCVQuRcxsPk+eymtrz6krZ9Fg
	 /xTJ86SAlF7pXo+MMdG4vp5bfStaQBhuXutZVWa/fuItEjhWSKlIU30Mq6oTXSglaOEis
	 NJQ+Q+j/Q0FoODYbiQ2kesj1mgAo7a+Z2nfxdJWArWw3E8RFtIYMPmjWKWdpV7inOhNGi
	 qF59UYQuLlvkyMI0CxKAzxS7F+PdSZ4GjMr7PqN7fdZoXzA2iETPd/Vamj/vV/gkrNPiS
	 e9t6Ag7NHhuJcqJ8xTOOmqm4BHA55QVyFqRjqj0eoxuUlFdGfhc8ZUblqgFzDGxHwPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797088910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=04q3MV/yGPcJIWKXj7GmnL6WGBaqfz6UQUtDhzwXe84=;
	b=oa4boaL/Nsm8NXxaYF9xVqPUj6LHA1zZpOW6pLP8q9BzWdu6lh0PaEQTqfujF7YvMDSx
	 SkEcfXtS7dfJdJJvTWjMfTvNZKLDjEANhOgdPhHYyvT3raelz40ioctlRtlA76acNBYCc
	 bTVXJ4yuo05J0xjhg1nNxd5emQHd35ojseiukH7PUUVmpzPMdviRIolYxh8RHOhOZvffn
	 c9sc7WgxF7moVJmtFqsL/9n9wRb06YZMg1QYq1j9cpcWG+eTLUC0TQWpvZomvzOf8FtDO
	 LoGnvesaS7fusKBo9IwHOZw1Pt/aX4rfkJnwr2xnDCTYfJX+Nnit6xyiZvteEsudoBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PbNiMGjf;
	arc=none smtp.remote-ip=74.125.227.201
Received: from mail-pi2-f9.google.com (mail-pi2-f9.google.com [74.125.227.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A9D9606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 15:21:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A9D9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PbNiMGjf
Received: by mail-pi2-f9.google.com with SMTP id 41be03b00d2f7-cdd9779aac8so473243a12.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 07:21:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797088909; x=1797693709; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=04q3MV/yGPcJIWKXj7GmnL6WGBaqfz6UQUtDhzwXe84=;
        b=PbNiMGjfbbINyN6YNPVKdJH4A80jTDoeoi896dqftu3lRWMNHr9Szc0F2NiH0TebMp
         IYMb/U9MS/9GXuxNhq6UX/81hm2iVq3YDziUkwRNyuwJG5m4NL/L3FRh6Hv13o/hCdCH
         TExcbzXvrq4loQZ0yc5qB0calQg7wq69A9hgHtItWlGVv4++tchZNLYaJ8XB6B3aZ2ax
         yjieTSyh5ycijF92DBBX+xx9xI4yGToZxHCPKti0pOY/pb7zcztGZWJLsVI2JPpztZkE
         bXZUbRT4wfqp88ZUjK+LXzcotQ1v4ykLEg01B55bm57XrSNRyIxRpjHztAyjfrcmenSg
         bgYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797088909; x=1797693709;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=04q3MV/yGPcJIWKXj7GmnL6WGBaqfz6UQUtDhzwXe84=;
        b=OHaHiJn+fLMgu7u1nZVvZKhMx9s8GAUD62d62e2D7Q515UdF+Miw+9pJE/JkOAqemz
         NdzE+xMQJF6xAQOZ8PtrJ3IY02jMvFqP43VlKuAKNsf/AAt9SAQPxNzSo50mSQhevFvU
         D839ELun9cxpENfeE3Xyegb9NwkPnRx3MW1I0Q1WJc9Y0jKSuJnG112FO8mhApIUcQwU
         TOdbeZSBnvaK/s9JluXG23U8nDPF/5YwicEh5iRYB8IEMqqrYQhrfJ9am+04aVAN7hX2
         pT7/UR07YFCqdpoF108QGlklcRioQPJcMVETm5vqEvKSDUmS0qrUcuqSCzHVpDWKgvPg
         LXEg==
X-Forwarded-Encrypted: i=1; AL+hErH/jLwS96WW5/8dGFFjQpaoMb4Xz2LY/HrCascOBxt6JS306aqs5V/F1gbsiSvy9/HRD7/vHGh++4+SUoU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHugwp6AvuTYMFKigbEoLlcVNrHR+V0fKtfB+XXtK0YrgBnxvW
	uZxsqhI8LGFy/xvqvbsClRyl8niU9GjFigiY1oWJhyosXhTDDD31Vt9F
X-Gm-Gg: AZFdTZe5jIT0eG6zjJp1zVgxCmdEC26Vw3ytqihfCqmsaQ/qD5sEA/xRxYFAkvPqCiA
	8faGqqQhLR9Wc4ha9EHXBYjNiorKx0qE1yU75IKng6XcIiKidHwc5kKOJ92j5GBCZ8XM/1+b4It
	FJXMdbW6DAqUmnXf/isSTiUeReujCRUdwkshLjH1c9RA3G6qIlT0ibR/4br4NCu0V4tZrK+kCvh
	AgMj/4z0KPPgrbi7i/oycyKvM0TJbiwaCiYPWKcXpd1SzmKm33E6t1MzvkdSCUaY/KkW4k8IVpV
	ckuhq4sfhmMGrpSPdW9f//JQkT8vs8a3mZwk+lkphz3Qn+V5YmYmd+4XWa8F88AlaxG4SPRn9sG
	zqKYzuE7bEuNWkSdcjeeUgxVi8nwYitjxVWb5dCFGByeUSsHj/nDjxAvafsdMxjOWiRsPqeM1Uk
	cZXAzFzowxw2PIp12MW451d55ibLgofjWAndWamzJhT32OG3rTUp6ygRkN9GkqsFTEGuQS5xW9/
	UUOhVla0aOyybxonK7F6WdZUMyr8t75VUPgEF7MigJQxBy+yINLd4W6ExunVvZUizk74IyK+eOy
	6TVtczMVFXM7l6bVmrQhD5E4/DtwVCCOUJmFrw==
X-Received: by 2002:a05:6a00:330f:b0:8e0:8137:5277 with SMTP id d2e1a72fcca58-8e97e7926admr1542275b3a.0.1797088909451;
        Sat, 12 Dec 2026 07:21:49 -0800 (PST)
Received: from mac ([117.185.177.57])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea451737e0sm368323b3a.33.2026.12.12.07.21.47
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 07:21:48 -0800 (PST)
From: mahuixin <enjoyyourlife615@gmail.com>
To: Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>
Cc: linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] kallsyms: sort only symbols that share an address
Date: Sat, 12 Dec 2026 23:21:36 +0800
Message-ID: <20261212152136.75961-1-enjoyyourlife615@gmail.com>
X-Mailer: git-send-email 2.50.1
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

sysmap_read() already sorts ELF symbols by address and name.
Collecting symbols and pruning the table preserve that order, so
sorting the entire table again repeats the address comparisons.

Sort each group of symbols with the same address instead. Keep the
existing weak symbol, linker-provided symbol, leading underscore and
input order tie breakers within each group.

On an arm64 vmlinux in an Alpine Linux container, qsort comparator
calls fell from 32,361 to 299. Across 40 paired runs, the median CPU
time of the second sort, including the scan for equal addresses, fell
from 234 us to 36 us (368 us to 71 us with --all-symbols). The 60-pair
measurements of the whole kallsyms invocation showed no clear change
in wall time.

An arm64 Image build and relink produced byte-identical System.map,
vmlinux and Image. The host tool also produced identical output on
the same vmlinux, an ELF with symbol aliases, and an empty input,
including map-only, binary output and combined output modes.

Codex assisted in identifying the redundant sort, producing the
change, and writing and running the comparison tests.

Signed-off-by: mahuixin <enjoyyourlife615@gmail.com>
---
 scripts/kallsyms.c | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/scripts/kallsyms.c b/scripts/kallsyms.c
index ecb444078..bcb97c09a 100644
--- a/scripts/kallsyms.c
+++ b/scripts/kallsyms.c
@@ -789,12 +789,6 @@ static int compare_symbols(const void *a, const void *b)
 	const struct sym_entry *sb = *(const struct sym_entry **)b;
 	int wa, wb;
 
-	/* sort by address first */
-	if (sa->addr > sb->addr)
-		return 1;
-	if (sa->addr < sb->addr)
-		return -1;
-
 	/* sort by "weakness" type */
 	wa = (sa->sym[0] == 'w') || (sa->sym[0] == 'W');
 	wb = (sb->sym[0] == 'w') || (sb->sym[0] == 'W');
@@ -819,7 +813,18 @@ static int compare_symbols(const void *a, const void *b)
 
 static void sort_symbols(void)
 {
-	qsort(table, table_cnt, sizeof(table[0]), compare_symbols);
+	unsigned int start, end;
+
+	/* sysmap_read() supplies symbols in address order. Sort aliases. */
+	for (start = 0; start < table_cnt; start = end) {
+		end = start + 1;
+		while (end < table_cnt && table[end]->addr == table[start]->addr)
+			end++;
+
+		if (end - start > 1)
+			qsort(table + start, end - start, sizeof(table[0]),
+			      compare_symbols);
+	}
 }
 
 int main(int argc, char **argv)

base-commit: 1fe824029e30e5192eeeee71c4259ad2d8d64b00
-- 
2.50.1 (Apple Git-155)

