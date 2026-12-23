Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.54.127.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798027715;
	b=P4FidtAa/Dti72HUb3DjyuRPgYQ/7YtuLlCy8NJskJXTZbnhcg6a+1iTYV97L9qzSEfE
	 kb8+25cKxLktCB1O09wXZwlAn7arbv06nVLrCjx+HzZIgTPuWcEUhPhkRbNBd014R1g0z
	 r5F1dn1LHtgh5g+pl9gu2F1cbYRiASYRf8GIggW2orp56T45FkwVRSj4DN6fEg0p/YZ73
	 FsfIyjb8SuDM1LGx8LnfQpYr3r625vpNThiKlZyLVYVh7yVjAUPIeAv9IemK4WIyrvXKi
	 vEFUz4MnGXhTxP/XZ2zp/r9b+mW4IkUDYo1KrvdOLT+7BkVDpXRVYAZPYkOqHpaa8Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798027715;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Envelope-From;
	bh=sNM92BU9dHTDPCCYDniVjQJ5+SpxXlbwozCy2qed0Qc=;
	b=YcDVVr2pOpjgA6+hussBPhzMV0d5wJW2AZiZryyJjhAxRtSMcBfTf4DX2NUB7QhGYmJi
	 LRelseAeY+I7Sf3K48AgfflYKysR5Wno0JMgs7MhFTfv4SmPpJGaqMczLNQh0+tsnncgW
	 KrXSeUQhAAucEFzCFR4fNeoQmRjgxjCcjG+HgJlgGYy5vdHm55jVSzVN1ym+kNfj6II+P
	 TV39TStI9FCMRrxo6Q3aAQOBSfIqmK0c6mEiCIWnXZQdjsjxWgjN3xTEwQBRVGrNdNIYJ
	 Oi9fl/GS5E5AZWqof431ugVyaMlPBZnjxDts5q9YycWAOgZ9QJBfOTfJaaMfEnVdHnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ilyasm.dev;
	spf=pass smtp.mailfrom=ilyasm.dev;
	dkim=pass header.d=ilyasm.dev header.i=@ilyasm.dev header.a=rsa-sha256 header.s=spacemail header.b="OC0m/r0L";
	arc=none smtp.remote-ip=198.54.127.149
Received: from out-2z4y-a149.jellyfish.systems (out-2z4y-a149.jellyfish.systems [198.54.127.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C28FD606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:08:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C28FD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ilyasm.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ilyasm.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ilyasm.dev header.i=@ilyasm.dev header.a=rsa-sha256 header.s=spacemail header.b=OC0m/r0L
Received: from localhost.localdomain (unknown [178.226.34.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jvW3c39DXz8sWP;
	Wed, 23 Dec 2026 12:08:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ilyasm.dev;
	s=spacemail; t=1798027693;
	bh=sNM92BU9dHTDPCCYDniVjQJ5+SpxXlbwozCy2qed0Qc=;
	h=From:To:Cc:Subject:Date:From;
	b=OC0m/r0LEj0dDNNOb2y9pfad67XjVgHQbE0UvkXizcM02JighH2zj3XN96KepRZGu
	 NlyZahlhcKUUp1o5bvmuAf5AjarP5AXVUakHY08G9zPIYX0GTycriVpxVNWpoGcctK
	 lIN2haZycK2hbUg8hNl5BILP0DM+QpnLthFAHQDzT16WlJqsdvNxkVPWX/kE+wJdfs
	 OuLlyjysI51naJ7lNjdiNjXBEWszrf/i2cz3ddfttyTlSkTCCf3+/1vWMGvEulP9dM
	 jZYUgr8t0DeEUCZ4hD48mIihD4mQpxmcKJb3sXmDrdtGtcPHrQv49fVRSuZslvNj22
	 SKLfDPCav0bEQ==
From: Ilyas Mallah <github@ilyasm.dev>
To: Dinh Nguyen <dinguyen@kernel.org>,
	Simon Schuster <schuster.simon@siemens-energy.com>
Cc: linux-kernel@vger.kernel.org
Subject: [PATCH] nios2: uaccess: zero the destination when get_user() fails
Date: Wed, 23 Dec 2026 13:08:00 +0100
Message-ID: <20261223120800.41716-1-github@ilyasm.dev>
X-Mailer: git-send-email 2.46.0.windows.1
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
X-Envelope-From: github@ilyasm.dev

The generic get_user() sets its destination to zero when it returns
-EFAULT, and usercopy_kunit checks for that. nios2 does not do this on
any of its error paths.

Since the 8 byte support was added, a rejected access_ok() and a failed
8 byte copy leave the destination untouched. A faulting 1, 2 or 4 byte
load has always been able to store an undefined value in it, because the
inline asm declares the result write-only and a fault skips the load.

Zero the destination on all of these paths, which covers __get_user()
too. __gu_val needs a "+r" constraint so that its initial value reaches
the register.

usercopy_kunit on qemu-system-nios2 (10m50-ghrd) no longer reports
"zeroing failure for illegal get_user" for u8, u16 and u32. A
local test covers the faulting loads and the 8 byte paths.

Found and written with Claude Code.

Fixes: 5ccc6af5e88e ("nios2: Memory management")
Fixes: a97b693c3712 ("uaccess: fix nios2 and microblaze get_user_8()")
Cc: stable@vger.kernel.org
Signed-off-by: Ilyas Mallah <github@ilyasm.dev>
---
 arch/nios2/include/asm/uaccess.h | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/arch/nios2/include/asm/uaccess.h b/arch/nios2/include/asm/uaccess.h
index 5e6e05cc6ef..264ecb5f415 100644
--- a/arch/nios2/include/asm/uaccess.h
+++ b/arch/nios2/include/asm/uaccess.h
@@ -66,7 +66,7 @@ extern __must_check long strnlen_user(const char __user *s, long n);
 /* Optimized macros */
 #define __get_user_asm(val, insn, addr, err)				\
 {									\
-	unsigned long __gu_val;						\
+	unsigned long __gu_val = 0;					\
 	__asm__ __volatile__(						\
 	"       movi    %0, %3\n"					\
 	"1:   " insn " %1, 0(%2)\n"					\
@@ -75,7 +75,7 @@ extern __must_check long strnlen_user(const char __user *s, long n);
 	"       .section __ex_table,\"a\"\n"				\
 	"       .word 1b, 2b\n"						\
 	"       .previous"						\
-	: "=&r" (err), "=r" (__gu_val)					\
+	: "=&r" (err), "+r" (__gu_val)					\
 	: "r" (addr), "i" (-EFAULT));					\
 	val = (__force __typeof__(*(addr)))__gu_val;			\
 }
@@ -87,6 +87,7 @@ extern void __get_user_unknown(void);
 	err = 0;							\
 	if (raw_copy_from_user(&(__val), ptr, sizeof(val))) {		\
 		err = -EFAULT;						\
+		val = (__force typeof(val))0;				\
 	} else {							\
 		val = (typeof(val))(typeof((val) - (val)))__val;	\
 	}								\
@@ -128,6 +129,8 @@ do {									\
 	if (access_ok( __gu_ptr, sizeof(*__gu_ptr)))	\
 		__get_user_common(x, sizeof(*__gu_ptr),			\
 			__gu_ptr, __gu_err);				\
+	else								\
+		(x) = (__force __typeof__(*__gu_ptr))0;			\
 	__gu_err;							\
 })
 

base-commit: f0457033b41dc8e59db6532666f1f9024c1b4418
