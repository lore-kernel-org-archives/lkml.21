Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797978557;
	b=H7mJYR5DAczHF7bRFazRRmMfsZbYaEG301qFQR2dxu58s8UTvX9jzEcrOpgE9tQiw03l
	 MaQ0jy9l4Tq4hzyXPtM/lhLtrojLfsHko/PDfYosKq1zfl+YEb30ReO4lOR0CG0aTyqBD
	 ibxpFAUFwBA0Vlft3GUJyl12yqeIpjm2/TK8kua6LcL/fuF6HIjumSEsRME1w61dC2mv6
	 l0PxWuORRdpWRElzMXyg3OhCIQxE1f+OCo9bAAe6iOoLQQlh7abocf/ziGelUMX2yStHa
	 PSfzXaAZN6IoEJvAHruct9aVz4sLNcr/KpUm5RTjVzdDWx8oJjFkP6Pxd6gXt1O9P8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797978557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=IT1Wvw0kx7vY6hGsPFtfoGQ2IAhkVDyl44hdcZjWuMg=;
	b=KaYlNg478GVlGkAD/G0qUbz4o9zA75q6NseZkWyzKrJ/imHjXSdm5x04rQX2Rucbk6wf
	 dMMxEG3TrDCh82GkUR450mmXSsrjTbhVBXPEbSzh8YLkgNz3D2kfAwzTvdYCksb1C/5GZ
	 CE2rHiCPO7vf76yz5QU3sddoibzKAc1hY92HyJIgZO0EZ1mMuM6JkfVnvANQK4R7q+V2W
	 6m/ycCHnDSxGN9VpUiei9ftMx63SNsomt5FT0oShZXiLB3vn2WkuxeZau1+xNjqilcqi4
	 UtzNlJixav5Amz4JoOxiS0lWIikurBBxVwQ3NPzZrbUr1Ws7MYCwE7x6Joe3e+0SG2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tle.id.au;
	spf=none smtp.mailfrom=tle.id.au;
	dkim=pass header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=eXxG9qV2;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E8C8606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 22:29:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E8C8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tle.id.au
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=tle.id.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=eXxG9qV2
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8f22973cad1so623364b3a.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:29:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tle.id.au; s=google; t=1797978556; x=1798583356; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IT1Wvw0kx7vY6hGsPFtfoGQ2IAhkVDyl44hdcZjWuMg=;
        b=eXxG9qV2H0MQSy2VmJcs5M41TYNNocpW5cbSu/d2JPbB1aMa6DqcqNMfeq750pvzA/
         6bt6I41aoc+s2BlY+UnuQmcjv5FF2IFn92i4AUmea1pyg3RS8/MYLkKQ6tPLJaaJSTc5
         G63W72A23W/bYLrXT0PvCB52L4wC1Wa3+ohayFjmyWDYDLtdtGTtinISjXDbOi/3YuKb
         KnHFK/TWyT55t6iwCrVwDIKmSrpA3+i3PWivZkfuTJ87gk4xkzUed17Ty/9kfcCX+aIn
         vEnTyvLCLNWQUdYQMtsFj0VJbr+Ku4D2m9vJBQYf3eC0vz0TKRLinyOw5GL5RTQYT/Tm
         xlsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797978556; x=1798583356;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IT1Wvw0kx7vY6hGsPFtfoGQ2IAhkVDyl44hdcZjWuMg=;
        b=RjBurWeuAtQwEsRpaiko8IHVLg5qRgvYhsPpCCimA4i85U4e1EAc+2CYStCTPoRlOW
         lhGUTlNkjDQvfJimgc1Aa5OkcMUrNei3x3973HjJ7ww0zmSaejsnaL/odG2zUcKOrDmD
         RFWJw7iVyXGWXrK7haZEmers2AjKg1yqm0U/LAG3YSgYe4Zmk9D5YVkUgLFvhSct0b7o
         7aLDTJ+wvWOcybA17a+q0kOKYj2rzJD45WibqtsPtgYpVZuano5V01mupnkaxipQvNG5
         orYPh3tz2BSaTRTq93FTs/4u8TrJzIKSnfZbOHzvnekc1J4snJq26kfDxxmZZKlWkIfG
         nRaw==
X-Forwarded-Encrypted: i=1; AL+hErEb70JIoNe8toxckOMgrqcpC8ojjDWXZJFQUR2drOWZgLtQasTpFcQs/ktFfCIPe/dM1tVSySZ2fqWuvlw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFjxZPQ8hT7qt2LeHXtljL7KyeOVDQaY74nfR28TxiEu2FbtX+D
	9sdwLUbvnQjprcuN7Z3WHdCLdd2EtHW5pbD3BuJSc3tYEWWIESJNxkUeUkXOS0yKNPE=
X-Gm-Gg: AZFdTZeMl6eIiNaC3t2iiOwRD0AKeb+++NPk4oN538R6pXPziDtOb2g5TlaZ8qM5li7
	OaeG6dTL4TnM7erFtgjrFfalR651UuW5nYcJ40QQCS/bDeiujw7KlTkNrMZCJ3WkQ6MDj4zRas0
	Eb5gizPlsdTv4/Z1C+N1LECKs3LZJyyyPDPX+qlTcl7akl5MfQsCoe0W7Xh0C+N+kcUEOgp7tMx
	g2b7lji1BCZ6Zc/nOLnZaIX9FB7sCMSq3iufye2wiW90dg1ODZBApd7YevusWnaifaS3ILt6WoZ
	XOlQk6WIHzVRmZSzqW+WS+69N/5Q4OdQ3AAVlVPbp/3dz0sgU8nhlE5v0L2gY2N9KaUxkI5Rvca
	0CEH2j+w9+ISXk5RX/X4P8RRqXjJS1Yf/kveT4T0LgknBTdhE3AZO/kvj4zC5fh1nUepOF9pjZw
	LIdZNTIFSgdLVqGa+l/Af9SE3RxzXDBkwLm+34ue+535Enf5hfYCkvwWGXUhUrjXKuhmhs4VC+A
	tS5HUjyTitz3eAeDMCVqw0qs1Ol7404SvntQqC5yH+2ZE4cBVKZWjEjaItFVwegWreztn40KFG4
	m50mcqKvFXkQUYmTjI60Cv+88ziGHqd32wMyeRPdbX0Nvjec/277pf0U6BPTZ8L6CnNQZNpfaCB
	elnDcKz833Ft8Pilo5DNwCE6F40z1m26j5pzqq3IsBVJyJVNMbXJy8xyf5iHSXdSPTNyIF4HaAm
	31WHxvalOrfRjsGh+j
X-Received: by 2002:a17:90a:d890:b0:3b9:7f98:ba1f with SMTP id 98e67ed59e1d1-3bbbb8dd4f5mr3204050a91.52.1797978556352;
        Tue, 22 Dec 2026 14:29:16 -0800 (PST)
Received: from MacBookPro.lan (2403-4800-34cf-9200-a4e5-8a22-4475-4a35.sta.dodo.net.au. [2403:4800:34cf:9200:a4e5:8a22:4475:4a35])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98db565easm11523537a91.3.2026.12.22.14.29.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 14:29:16 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: linuxppc-dev@lists.ozlabs.org
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	linux-kernel@vger.kernel.org,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Segher Boessenkool <segher@kernel.crashing.org>,
	Julian Vetter <julian@outer-limits.org>,
	Madalin Bucur <madalin.bucur@nxp.com>,
	Sean Anderson <sean.anderson@linux.dev>,
	Andrew Donnellan <andrew+kernel@donnellan.id.au>,
	=?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
Subject: [PATCH v2] powerpc/io: Use machine word accesses in the I/O block operations
Date: Wed, 23 Dec 2026 09:29:05 +1100
Message-ID: <20261222222905.35380-1-8@tle.id.au>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_memcpy_fromio(), _memcpy_toio() and _memset_io() access the device four
bytes at a time, also on 64-bit. The two copy functions fall back to
single bytes for the whole block when the device pointer and the memory
pointer are not both aligned to four bytes.

Access the device one machine word at a time where the block allows it,
and only require the device side to be aligned; the memory side goes
through get_unaligned()/put_unaligned(). On 64-bit, a block that starts
or ends half way through a word gets a four byte access there, so that
no part of a block is accessed in smaller pieces than before.

A copy to or from an unaligned buffer, which used single byte accesses
on the device, now uses the same accesses as an aligned one. That is the
only change on 32-bit.

The order of the accesses is unchanged: ascending addresses, an eieio
after each read in _memcpy_fromio(), and the mb() at each end of the
block. On 64-bit a pair of 4-byte accesses becomes one 8-byte access.

The cost of these functions is the number of device accesses, so this
halves it on 64-bit. amdgpu saves 32 MiB of VRAM with memcpy_fromio()
while probing a card that needs long memory training
(psp_v11_0_memory_training()). On a POWER9 (Blackbird, Radeon RX 6600)
that single call, measured with the function graph tracer during boot,
takes

  before   12.22 s
  after     6.11 s

and the display comes up that much earlier.

On 64-bit, callers that use these functions on a block of registers
rather than on memory therefore see 8-byte accesses. I found two, and
could test neither:

 - fman clears a register area with memset_io(). It gets 8-byte
   accesses already on arm64, through lib/iomem_copy.c.

 - The ocxl global MMIO sysfs file reads an AFU's registers with
   memcpy_fromio(). ocxl is powerpc only, so this is new for it. The
   driver has 64-bit accessors for the same area
   (ocxl_global_mmio_read64()).

fsl_lbc's suspend code and lite5200_pm save and restore registers this
way too, but are only built for 32-bit.

lib/iomem_copy.c is not used here because it has no barriers: it would
drop both the mb() around the block and the eieio between reads.

While here, _memset_io() now builds its fill pattern from the low byte
of the value, like the byte stores at the unaligned ends already do. The
pattern was wrong for a value above 0xff.
Signed-off-by: Trung Lê <8@tle.id.au>
---
v2:
 - Add a four byte access at each end of the block on 64-bit, so that
   nothing is accessed in smaller pieces than before. With v1 a 12 byte
   block at an aligned address went from 4+4+4 to 8+1+1+1+1.
 - Drop patch 2/2, which removed the eieio after each read.
 - Commit message: the EEH sentence was wrong (Arnd); say what does and
   does not change in the order of the accesses; correct the list of
   callers that pass registers.
 - The timings are from v1. For that block, 32 MiB at an aligned
   address, the loop is the same.

v1: https://lore.kernel.org/linuxppc-dev/20261221232105.3275-1-8@tle.id.au/

 arch/powerpc/kernel/io.c | 78 ++++++++++++++++++++++++++++++++--------
 1 file changed, 63 insertions(+), 15 deletions(-)

diff --git a/arch/powerpc/kernel/io.c b/arch/powerpc/kernel/io.c
index bcc201c01514..fa2f6badc768 100644
--- a/arch/powerpc/kernel/io.c
+++ b/arch/powerpc/kernel/io.c
@@ -16,6 +16,7 @@
 #include <linux/types.h>
 #include <linux/compiler.h>
 #include <linux/export.h>
+#include <linux/unaligned.h>
 
 #include <asm/io.h>
 #include <asm/firmware.h>
@@ -125,26 +126,45 @@ EXPORT_SYMBOL(_outsl);
 
 #define IO_CHECK_ALIGN(v,a) ((((unsigned long)(v)) & ((a) - 1)) == 0)
 
+/*
+ * The block operations below access the device in ascending address order:
+ * single bytes up to a four byte boundary, one four byte access if that is
+ * needed to reach a machine word boundary, machine words, one four byte
+ * access if at least four bytes are left, and single bytes for the rest.
+ * Only the device side has to be aligned; the memory side may be unaligned.
+ */
+#define IO_WORD	sizeof(unsigned long)
+
 notrace void
 _memset_io(volatile void __iomem *addr, int c, unsigned long n)
 {
 	void *p = (void __force *)addr;
-	u32 lc = c;
-	lc |= lc << 8;
-	lc |= lc << 16;
+	unsigned long lc = (u8)c;
+
+	lc *= ~0UL / 0xff;
 
 	mb();
-	while(n && !IO_CHECK_ALIGN(p, 4)) {
+	while (n && !IO_CHECK_ALIGN(p, 4)) {
 		*((volatile u8 *)p) = c;
 		p++;
 		n--;
 	}
-	while(n >= 4) {
+	if (n >= 4 && !IO_CHECK_ALIGN(p, IO_WORD)) {
 		*((volatile u32 *)p) = lc;
 		p += 4;
 		n -= 4;
 	}
-	while(n) {
+	while (n >= IO_WORD) {
+		*((volatile unsigned long *)p) = lc;
+		p += IO_WORD;
+		n -= IO_WORD;
+	}
+	if (n >= 4) {
+		*((volatile u32 *)p) = lc;
+		p += 4;
+		n -= 4;
+	}
+	while (n) {
 		*((volatile u8 *)p) = c;
 		p++;
 		n--;
@@ -159,21 +179,36 @@ void _memcpy_fromio(void *dest, const volatile void __iomem *src,
 	void *vsrc = (void __force *) src;
 
 	mb();
-	while(n && (!IO_CHECK_ALIGN(vsrc, 4) || !IO_CHECK_ALIGN(dest, 4))) {
+	while (n && !IO_CHECK_ALIGN(vsrc, 4)) {
 		*((u8 *)dest) = *((volatile u8 *)vsrc);
 		eieio();
 		vsrc++;
 		dest++;
 		n--;
 	}
-	while(n >= 4) {
-		*((u32 *)dest) = *((volatile u32 *)vsrc);
+	if (n >= 4 && !IO_CHECK_ALIGN(vsrc, IO_WORD)) {
+		put_unaligned(*((volatile u32 *)vsrc), (u32 *)dest);
+		eieio();
+		vsrc += 4;
+		dest += 4;
+		n -= 4;
+	}
+	while (n >= IO_WORD) {
+		put_unaligned(*((volatile unsigned long *)vsrc),
+			      (unsigned long *)dest);
+		eieio();
+		vsrc += IO_WORD;
+		dest += IO_WORD;
+		n -= IO_WORD;
+	}
+	if (n >= 4) {
+		put_unaligned(*((volatile u32 *)vsrc), (u32 *)dest);
 		eieio();
 		vsrc += 4;
 		dest += 4;
 		n -= 4;
 	}
-	while(n) {
+	while (n) {
 		*((u8 *)dest) = *((volatile u8 *)vsrc);
 		eieio();
 		vsrc++;
@@ -189,19 +224,32 @@ void _memcpy_toio(volatile void __iomem *dest, const void *src, unsigned long n)
 	void *vdest = (void __force *) dest;
 
 	mb();
-	while(n && (!IO_CHECK_ALIGN(vdest, 4) || !IO_CHECK_ALIGN(src, 4))) {
+	while (n && !IO_CHECK_ALIGN(vdest, 4)) {
 		*((volatile u8 *)vdest) = *((u8 *)src);
 		src++;
 		vdest++;
 		n--;
 	}
-	while(n >= 4) {
-		*((volatile u32 *)vdest) = *((volatile u32 *)src);
+	if (n >= 4 && !IO_CHECK_ALIGN(vdest, IO_WORD)) {
+		*((volatile u32 *)vdest) = get_unaligned((u32 *)src);
 		src += 4;
 		vdest += 4;
-		n-=4;
+		n -= 4;
+	}
+	while (n >= IO_WORD) {
+		*((volatile unsigned long *)vdest) =
+			get_unaligned((unsigned long *)src);
+		src += IO_WORD;
+		vdest += IO_WORD;
+		n -= IO_WORD;
+	}
+	if (n >= 4) {
+		*((volatile u32 *)vdest) = get_unaligned((u32 *)src);
+		src += 4;
+		vdest += 4;
+		n -= 4;
 	}
-	while(n) {
+	while (n) {
 		*((volatile u8 *)vdest) = *((u8 *)src);
 		src++;
 		vdest++;

base-commit: 18aa406c518c80e1665c73b7295b7c7a4e296a17
-- 
2.56.1

