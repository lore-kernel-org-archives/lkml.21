Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798721189;
	b=DJ68phyx5a4/cWd/aZbMzeCj/U8IH/CINnLWxAP1whquRQvtTIK525v5OjBQ0BUTxOzo
	 YpgNFdn7fcQjJ0SO9EJkRqhqeknE4MK2FOyhfGAM3TNfcQLNY6URvSX/cJEgydb5HcS4B
	 LIzBVdRjUN5GoqAJw4gmGJn1Pe4rDOiKYwwqbrd+9eKnJxvruG8MbroHLv+5gYnG/8uLv
	 HOBuEng7s0TGi0tSdRifq8DrxZgVrstbh7Jp/eZJIZ9H4+n/i/x8WBKDQVaQxtqfecAWI
	 XiPieRo9Sgzi10lUOKjo60lPQW3/c95+hR2iprw8U3bFp8Ob4AOwSL5zSrqsJtcPwEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798721189;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kzIJc9iLx3gCtsR7JbyjQlw2kfRgHNA2raQBUSB+EPQ=;
	b=Aozq2GUbPvYS6jnfRL2eS6TWujPpzrnHyZNGfQdODInzZp1x6MVGEL9PT7WDAIIojQeK
	 //wYbcalsaXAnzSDwoGkdUh2r0KTjf7RYnZ5zdn9q30B0KR3SpfDCHOHByqOPYKiUCc9z
	 J9S6usjW2oemGT406z1V0OQ7R5jHxQouxZK5EFWNpxj+JN4/kwG5o5iI8U7cPpz+cQXql
	 bG07geA5DS7iFxpNlFB5d4RKt2WJTBGNhDHYTZOSqpf/HNobP/d0u4hlyIy++WJ20zThY
	 aKOAsKpCd9RPKnnsamLmwBVe/kRL+SKhpdD+JEaVLq2DDQiOpRqxaF4xeKc5TJrRILg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qPXme9+d;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31600606A684
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 12:46:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31600606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qPXme9+d
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c59f95a796eso981060766b.1
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 04:46:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798721186; x=1799325986; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kzIJc9iLx3gCtsR7JbyjQlw2kfRgHNA2raQBUSB+EPQ=;
        b=qPXme9+deBZ7WSPGAvRcCHZjBFaxxQ//I5UEeQP8T3NTAPK8D87bSoOnXRlibOkQzb
         L9NvLR3wQMQtthdgMlls+At0fEnsniD2VBPvykvjjc/1uQxXicypnpV+dOsSwxKgPvg4
         WA33NRzxNzJeEoxaWb0clz1ZV1NZgjcBiSHMQKsfDO0mXFDoK7P/mqKk79Z8Qhs9QeA0
         OJIP8eXmJVytli9eGMuB1RWAC4yROrP6lo5M//rLv9Yv1EV+GV+luwwcDfe+xp6FtrfY
         kLyKze5CVlUIUwjegGR/MjENK3KmjoCqQ+5owsyV+vayJSAuE3A85gfaGr7p3PF6Vpjp
         CynA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798721186; x=1799325986;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kzIJc9iLx3gCtsR7JbyjQlw2kfRgHNA2raQBUSB+EPQ=;
        b=W6HcjusNcIh8TlDzftvtG8sewhdV6kcwHNFg2Nd5hJ6x6alhRVcQW5BE6E23hlhk1d
         06Cb2c8ZCX0AwLBS7a4zLGOmhy8Su4lqit+5k5jNfvsJ7Atvt/RkvP8A+ePlj0n6iq6r
         o1Ct1wGyeEzV/LkaBzloFOe+1OCxBcxJ62+BbVaKpFuzWvmtaYjZVQX+hk70cnhYyF9r
         dQF/y3vxQic8eCZew8gan/Use1tYo8SG3YdfWkcw/zivNkVnp4/cDCfmHY3naAnAERcS
         KBpfCtYyQDJr9qfaE9iq6Q7hHrmc4R7dZfP+dNZ3JqJTFoWJyyDzRkw8RIzxZYtYzta3
         zdOw==
X-Forwarded-Encrypted: i=1; AL+hErFuOC7uniaNsqpDrNkJCKXPJBDx/ZVanLtOJXb5ImS7C8pNlXtEySHRczDhnnsHctO1uWog3NbZ5P85NvI=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4DJsi6JDVwdzSu90tsl8w/wwi6ZAqY794fVGDF73rONr/YrMV
	/yZXl3V2HuL0WvN0N7nGLWNwblT+hj4QeE8cw4pI5WlNsIr62bQqkYtO
X-Gm-Gg: AZFdTZeKEI3UZtb12GTuWvHJn+5gRekSkd6U2iiEDkXe32xDCwAAnsUEaGV0w7y4Z9j
	uzE5EPoDfxNZi3iHE1ilW30UuBrVelNcZ4PN/Jmv8ZUzui3KwMdhw9KGiT4ul+SZ4OCVQwXDTVM
	BsO9rN7EGJ/rxpkcVNUMyBTPleBiFpxwQafF9BT99EwLEbGobeDQm0CB0Vnsgrbggt/DTVNv4GA
	oeiSh6coOXs2A2JWEQd2py4FN9JDshEyAc5/lPDM3iM/yhhegTjzgzi0GlO56t7hCp1wR8LAfAR
	hMxcaHLbkAGS/cvXyfmGhiSLjda8uyBJa4ckCd+U6t+H3QHqdaufAjZSw2N32QWVgRAM031VKF6
	G73Yl/M0mwDGVu1pFK3e4At0+/q1xjBnQYSHWCqZgOWbeYqCctu01KEzk5czmW+NGYaHSHWcND2
	JezKx8NomI259csfpxD3376T8dIs3rAhu04iaBgB3blNpGKO4Jp1fbRT4FDOkFag1aLw/Y4pEWH
	eNz940vGW5VRWq1c3optGHCrhGx05W6rz4Od6kzf4b9gOhjOAZ4dHgIgA8qjiKMlcwbNxh5IRLY
	QaJQ2ZTTHQ1+Usl0oBjAWpC0QdkkBIOpcPr/WVNmWIEirMTNfaIfvkNXi6UsaQbUxtHZ/XSsFzr
	jbJmcvbK72TGpAlVB2zIwlVQXNqXzZr4tpcjYKQ==
X-Received: by 2002:a17:906:4788:b0:c50:521f:13de with SMTP id a640c23a62f3a-c59ea82a2a3mr1958861066b.35.1798721186488;
        Thu, 31 Dec 2026 04:46:26 -0800 (PST)
Received: from buildhost.darklands.se ([2001:9b1:ff:d701:51eb:176f:63d9:53f8])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6374basm1076528966b.63.2026.12.31.04.46.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:46:25 -0800 (PST)
From: Magnus Lindholm <linmag7@gmail.com>
To: richard.henderson@linaro.org,
	mattst88@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-alpha@vger.kernel.org,
	linux-hardening@vger.kernel.org
Cc: linmag7@gmail.com,
	kees@kernel.org
Subject: [PATCH 4/8] alpha: issue write hints earlier in the EV6 fill loops
Date: Thu, 31 Dec 2026 13:45:26 +0100
Message-ID: <20261231124614.1639465-5-linmag7@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261231124614.1639465-1-linmag7@gmail.com>
References: <20261231124614.1639465-1-linmag7@gmail.com>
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

The EV6 fill loops prepare the next wh64 address two cache lines
beyond the current store. The hint issues one iteration later, so
it leads the stores by one line. Increase that lead to three lines
for memset, __memset16 and __constant_c_memset, the same lead that
ev6-clear_page.S uses.

wh64 leaves its whole 64-byte block UNPREDICTABLE (Alpha Architecture
Reference Manual, 4.11.11), so only hint a line that the loop will
overwrite completely. Use lda to compute the address four lines from
the current pointer. Require 40 quadwords, including the eight in the
target line, before selecting it. Otherwise keep hinting the next
iteration's own line. Keep the initial hint and the existing loop
layout. Only two instructions per entry point change.

To check the limit, the fill tests were also run under QEMU with each
wh64 replaced by stores that trash the hinted line. They pass, and
fail if the limit is lowered to 39 quadwords.

On an AlphaServer ES40 (EV67), the kernel routines in a userspace
harness took about 34% less time for aligned 4 KiB streaming fills
on each of two CPUs. Across four fill patterns and five offsets,
median time fell 23% at 1 KiB and 35% at 8 KiB. Hot buffer medians
were essentially unchanged.

There is a trade-off for medium streaming fills. Median time rose
2% at 384 bytes and 7% at 448 bytes. Choosing the distance by size
avoided that slowdown but cost about 3% on hot 128-640 byte fills.

OpenAI Codex assisted with the patch, testing and analysis.

Signed-off-by: Magnus Lindholm <linmag7@gmail.com>
---
 arch/alpha/lib/ev6-memset.S | 32 ++++++++++++++------------------
 1 file changed, 14 insertions(+), 18 deletions(-)

diff --git a/arch/alpha/lib/ev6-memset.S b/arch/alpha/lib/ev6-memset.S
index 89d7809da4cc..2e784a4673c8 100644
--- a/arch/alpha/lib/ev6-memset.S
+++ b/arch/alpha/lib/ev6-memset.S
@@ -28,6 +28,14 @@
  * is worth it.
  */
 #include <linux/export.h>
+
+/*
+ * Computed one iteration early, so the hint leads the stores by 192 bytes.
+ * wh64 may trash the line, so all of it must be inside the fill.
+ */
+#define WH64_OFFSET	256
+#define WH64_QUADS	((WH64_OFFSET + 64) / 8)
+
 	.set noat
 	.set noreorder
 .text
@@ -151,19 +159,15 @@ $bigalign_b:
 	 * Scratch registers available: $7, $2, $4, $1
 	 * we know that we'll be taking a minimum of one trip through
  	 * CWG Section 3.7.6: do not expect a sustained store rate of > 1/cycle
-	 * Assumes the wh64 needs to be for 2 trips through the loop in the future
-	 * The wh64 is issued on for the starting destination address for trip +2
-	 * through the loop, and if there are less than two trips left, the target
-	 * address will be for the current trip.
 	 */
 
 $do_wh64_b:
 	wh64	($4)		# L1 : memory subsystem write hint
-	subq	$3, 24, $2	# E : For determining future wh64 addresses
+	subq	$3, WH64_QUADS, $2 # E : Entire target line in range?
 	stq	$17, 0($5)	# L :
 	nop			# E :
 
-	addq	$5, 128, $4	# E : speculative target of next wh64
+	lda	$4, WH64_OFFSET($5) # E : Target of next wh64
 	stq	$17, 8($5)	# L :
 	stq	$17, 16($5)	# L :
 	addq	$5, 64, $7	# E : Fallback address for wh64 (== next trip addr)
@@ -329,19 +333,15 @@ $bigalign:
 	 * Scratch registers available: $7, $2, $4, $1
 	 * we know that we'll be taking a minimum of one trip through
  	 * CWG Section 3.7.6: do not expect a sustained store rate of > 1/cycle
-	 * Assumes the wh64 needs to be for 2 trips through the loop in the future
-	 * The wh64 is issued on for the starting destination address for trip +2
-	 * through the loop, and if there are less than two trips left, the target
-	 * address will be for the current trip.
 	 */
 
 $do_wh64:
 	wh64	($4)		# L1 : memory subsystem write hint
-	subq	$3, 24, $2	# E : For determining future wh64 addresses
+	subq	$3, WH64_QUADS, $2 # E : Entire target line in range?
 	stq	$17, 0($5)	# L :
 	nop			# E :
 
-	addq	$5, 128, $4	# E : speculative target of next wh64
+	lda	$4, WH64_OFFSET($5) # E : Target of next wh64
 	stq	$17, 8($5)	# L :
 	stq	$17, 16($5)	# L :
 	addq	$5, 64, $7	# E : Fallback address for wh64 (== next trip addr)
@@ -517,19 +517,15 @@ $bigalign_w:
 	 * Scratch registers available: $7, $2, $4, $1
 	 * we know that we'll be taking a minimum of one trip through
  	 * CWG Section 3.7.6: do not expect a sustained store rate of > 1/cycle
-	 * Assumes the wh64 needs to be for 2 trips through the loop in the future
-	 * The wh64 is issued on for the starting destination address for trip +2
-	 * through the loop, and if there are less than two trips left, the target
-	 * address will be for the current trip.
 	 */
 
 $do_wh64_w:
 	wh64	($4)		# L1 : memory subsystem write hint
-	subq	$3, 24, $2	# E : For determining future wh64 addresses
+	subq	$3, WH64_QUADS, $2 # E : Entire target line in range?
 	stq	$17, 0($5)	# L :
 	nop			# E :
 
-	addq	$5, 128, $4	# E : speculative target of next wh64
+	lda	$4, WH64_OFFSET($5) # E : Target of next wh64
 	stq	$17, 8($5)	# L :
 	stq	$17, 16($5)	# L :
 	addq	$5, 64, $7	# E : Fallback address for wh64 (== next trip addr)
