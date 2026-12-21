Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797895284;
	b=F9r1K0a+nOukzTWikjyRjukU3We+MATygJ9aWOfMhvEexbBhUakumb2Mswv39exx9zQA
	 kwAYvDMj5VPz893vCtFJhBRsI+yRLRKG8/ozjHP1JMACXbkq80zFFJn57YZoncIX1HYlf
	 4810Ah0ych1ist9HuYeRVTEhd/3t7Don9Q5wgGekHSO/5u9DdS39pKiQXl1vHgJvW0YKV
	 Ja2Db837i0dkg9cBGmtIhkRQPADM1shZzV/X5YMRS70GOpyHTleohHfhIKwHK9yxn3YmV
	 oGzsjvvqA8hmnv+1x8lLKHwUGYMk2w0sS5DixSK3Y378liD3CKicZz+BjlYhmFvS3SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797895284;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=0vzuHQsJESL614eZKJ67cW+2ZRWl10ntrwSGGl5fS5U=;
	b=0wzvyJD3RUwU6brHjUpDeMiMg4fWYusqdT6LY7+nTw9+X7DhHeym5T1RYRMiA7vkYKAK
	 P4mErhDnVTIB2FEdtaAP01F1I7UmlBipetTM/Jmab+AB0TMovalkOUvWxnJNRHCXFvryV
	 HskMTeWn9T5urC5v+kgVTQRawc8kr69a9+sOmZxzI+TRZCBJmoTmf2r0GlWKHTrhL5nCe
	 mM1l7ey5r0dC7GzP8YfQ3iNPabQDgw/PixcQQPXEIqrQx61XIXmkPi47eu2lYyocgk1q7
	 Dgz8I2e8ss8JkmmHbfimZre5u0zfyQ6TodOSaGWihXGX2a9tX+t8oumXCO4pon9SBmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tle.id.au;
	spf=none smtp.mailfrom=tle.id.au;
	dkim=pass header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=SnZH58TY;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B106D606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 23:21:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B106D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tle.id.au
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=tle.id.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=SnZH58TY
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f712c0186cso1551845ad.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 15:21:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tle.id.au; s=google; t=1797895283; x=1798500083; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0vzuHQsJESL614eZKJ67cW+2ZRWl10ntrwSGGl5fS5U=;
        b=SnZH58TY+ib3pdNBLQL5EGt8yPGDUi/vZkrPtHlaOmHakLkddJ7fLRoWpdMyA6wdfW
         XPxHBOlPfb5WhCIFdupfKDRt1D+xtjluiIug2r5XnAiZnG59RA5r1eCWfOavy9AKCE1x
         vSoLkZejfelwvWD2TmoD9XrXb/XRIEQScvnVCVmbkE5ltKCR+VCDsP8VJYbm7G8TDihA
         757mxRNVI+X9WqJt0N3wR3nT4ul/IdWtml7FY93O+kp+BhApeytoQAp+uUVfRwuZNkW4
         xQmhSd7l4hTco7QBsvlEJSEPx+LX+aMAtiXsxq64smn0BhIvqeKUdrRQFVgQrGoTVW80
         gBtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797895283; x=1798500083;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0vzuHQsJESL614eZKJ67cW+2ZRWl10ntrwSGGl5fS5U=;
        b=k2tisIirT2W7wg55aAzXrIvz2ImLu2yM4+F55ftK7grHNTEfCffYQp2D3Nj3nV4gHS
         dux0Pqo33KiGvKihV7q3343+eoun9afeFSwxNHq+K+qRMyuAnEGMRWMK2kxMDGUOY0eD
         YyWlnpYc+6XaxzdBP75uFbEn5q5w9AVcJpOtuNyiCH7Qq8eGX18gDtvf19qptoE1TCW8
         vUZgdT2lIrYjuGQqklxmeDzbkq7LJ3k+twolIOLq4DDHesHuxzsSX69HXtNFL0p7WCAY
         HGiHqkF4M6L0o4eMSBjTW6i3z+hZ68mSdRwf682bVyFvkw1+XcpQZ1FaTNasx2+s8vkB
         9iuA==
X-Forwarded-Encrypted: i=1; AL+hErEurKwQO4UkeGjjpRbpl+yEOa16/7NXVVM5G1b65kCOkNTfq3G3vtjEZoRjElOg2dROaR3APriDHBTTTrE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxHPDL0bBQ/ys2oi8lcLO7FDXtL6IB7TgHyubcMbWmprodDhhj
	FR9UZefxcPOHFY2i9Z/KnZRmrGw1xvjuuvfvxUSRukUXsXpVWKhkU2BtRdYaT9nrHPs=
X-Gm-Gg: AZFdTZeCsj3A2KOFKGCsyWYASpSkqrpu/3rTxM64QPdSUxTJbzVqORallRnLI0P8s66
	2t3WUaz/YzNtZAqvAHW3sqLuTFcaWIT0YAnUpvZUOQHzXJSfTHdrtAycp8HC/vFFxRTDr5FPUWI
	5bCMycGEyZ5+Am4J6vMvjUkl2ftZlBtuw7fxUl2RMp2FjI0t/DYoIivFRxmwtNYQWIoQqhoui1S
	eUx4a1U5CfMdVvVhxBFsFEhR9Blhgp6bf0TxQxlPII46cbiyjQpnNidokR3ACplBxvD1r5E6OJk
	thOMwPLaZrnc0geTKIIrdXVVZ12S/3s+bnSipl7hTOdtOpup2/X0n0llaOP1Kg1NW0+XCwHbyQt
	K72H1/0aZOQO5bovWYNso9wHpukub4hGcVjhna70H6q59UymG64Ktpidp53SiOAkIiYLEOmmDs/
	mOX9hwriywfETSpoRN0Edx60XKx8RnfKtmpFvahIiB37giI9iUPZ8djSHI4/HyPbDzN332wBG5V
	QhaCG006f4o7jEjx0A544pyus0lC8oeS5BCOuaTXdw/8n34SAIzS9QzYRcxEgrFT3kSq1u2xmo9
	T9R0viiGYQ/dlfl+mShrOyrK9nas/Hv7/S4fabsWFSh85/axnlbvn1Qa7qxJd9GdbqpV8kTjjkb
	n2Sx2voQuPa5ttjDzcydpyMfJ7gpojWBsOA/+BQBKG8Zolj2zmaOVpBpwhx2yGKCxOV3MsBMncY
	vzHAldZ+NGhnsQqf/c9efCPyUgvQZor07rYs12
X-Received: by 2002:a17:903:230f:b0:2f7:2f2e:4288 with SMTP id d9443c01a7336-2f7722ca1femr798855ad.33.1797895282993;
        Mon, 21 Dec 2026 15:21:22 -0800 (PST)
Received: from MacBookPro.lan (2403-4800-34cf-9200-e096-8d40-4dd5-751d.sta.dodo.net.au. [2403:4800:34cf:9200:e096:8d40:4dd5:751d])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a4ff7f6sm54448395ad.32.2026.12.21.15.21.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 15:21:22 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>
Cc: linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Segher Boessenkool <segher@kernel.crashing.org>,
	Julian Vetter <julian@outer-limits.org>,
	Madalin Bucur <madalin.bucur@nxp.com>,
	Sean Anderson <sean.anderson@linux.dev>,
	Andrew Donnellan <andrew+kernel@donnellan.id.au>,
	=?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
Subject: [PATCH 1/2] powerpc/io: Use machine word accesses in the I/O block operations
Date: Tue, 22 Dec 2026 10:21:04 +1100
Message-ID: <20261221232105.3275-2-8@tle.id.au>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261221232105.3275-1-8@tle.id.au>
References: <20261221232105.3275-1-8@tle.id.au>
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
bytes at a time, also on 64-bit, and fall back to single bytes for the
whole block when the device pointer and the memory pointer are not both
aligned to four bytes.

Access the device one machine word at a time, as lib/iomem_copy.c does,
and only require the device side to be aligned; the memory side goes
through get_unaligned()/put_unaligned(). Nothing changes on 32-bit apart
from the alignment handling.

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
rather than on memory now see 8-byte accesses. That is what such callers
already get on the architectures that use lib/iomem_copy.c. The ones I
found are fsl_lbc (save and restore of the local bus registers), fman
and the ocxl global MMIO sysfs file; I could not test those.

Moving powerpc to lib/iomem_copy.c instead would be a larger change:
these functions are called through the EEH wrappers and order the block
against the surrounding accesses with an mb() at each end. This keeps
that structure and changes the access width only.

While here, _memset_io() now builds its fill pattern from the low byte
of the value, like the byte stores at the unaligned ends already do. The
pattern was wrong for a value above 0xff.

Signed-off-by: Trung Lê <8@tle.id.au>
---
 arch/powerpc/kernel/io.c | 50 ++++++++++++++++++++++++----------------
 1 file changed, 30 insertions(+), 20 deletions(-)

diff --git a/arch/powerpc/kernel/io.c b/arch/powerpc/kernel/io.c
index bcc201c01514..03b194e6421f 100644
--- a/arch/powerpc/kernel/io.c
+++ b/arch/powerpc/kernel/io.c
@@ -16,6 +16,7 @@
 #include <linux/types.h>
 #include <linux/compiler.h>
 #include <linux/export.h>
+#include <linux/unaligned.h>
 
 #include <asm/io.h>
 #include <asm/firmware.h>
@@ -125,24 +126,31 @@ EXPORT_SYMBOL(_outsl);
 
 #define IO_CHECK_ALIGN(v,a) ((((unsigned long)(v)) & ((a) - 1)) == 0)
 
+/*
+ * The block operations below access the device one machine word at a time,
+ * once the device side of the copy is aligned to it. The memory side may be
+ * unaligned.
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
+	while (n && !IO_CHECK_ALIGN(p, IO_WORD)) {
 		*((volatile u8 *)p) = c;
 		p++;
 		n--;
 	}
-	while(n >= 4) {
-		*((volatile u32 *)p) = lc;
-		p += 4;
-		n -= 4;
+	while (n >= IO_WORD) {
+		*((volatile unsigned long *)p) = lc;
+		p += IO_WORD;
+		n -= IO_WORD;
 	}
 	while(n) {
 		*((volatile u8 *)p) = c;
@@ -159,19 +167,20 @@ void _memcpy_fromio(void *dest, const volatile void __iomem *src,
 	void *vsrc = (void __force *) src;
 
 	mb();
-	while(n && (!IO_CHECK_ALIGN(vsrc, 4) || !IO_CHECK_ALIGN(dest, 4))) {
+	while (n && !IO_CHECK_ALIGN(vsrc, IO_WORD)) {
 		*((u8 *)dest) = *((volatile u8 *)vsrc);
 		eieio();
 		vsrc++;
 		dest++;
 		n--;
 	}
-	while(n >= 4) {
-		*((u32 *)dest) = *((volatile u32 *)vsrc);
+	while (n >= IO_WORD) {
+		put_unaligned(*((volatile unsigned long *)vsrc),
+			      (unsigned long *)dest);
 		eieio();
-		vsrc += 4;
-		dest += 4;
-		n -= 4;
+		vsrc += IO_WORD;
+		dest += IO_WORD;
+		n -= IO_WORD;
 	}
 	while(n) {
 		*((u8 *)dest) = *((volatile u8 *)vsrc);
@@ -189,17 +198,18 @@ void _memcpy_toio(volatile void __iomem *dest, const void *src, unsigned long n)
 	void *vdest = (void __force *) dest;
 
 	mb();
-	while(n && (!IO_CHECK_ALIGN(vdest, 4) || !IO_CHECK_ALIGN(src, 4))) {
+	while (n && !IO_CHECK_ALIGN(vdest, IO_WORD)) {
 		*((volatile u8 *)vdest) = *((u8 *)src);
 		src++;
 		vdest++;
 		n--;
 	}
-	while(n >= 4) {
-		*((volatile u32 *)vdest) = *((volatile u32 *)src);
-		src += 4;
-		vdest += 4;
-		n-=4;
+	while (n >= IO_WORD) {
+		*((volatile unsigned long *)vdest) =
+			get_unaligned((unsigned long *)src);
+		src += IO_WORD;
+		vdest += IO_WORD;
+		n -= IO_WORD;
 	}
 	while(n) {
 		*((volatile u8 *)vdest) = *((u8 *)src);
-- 
2.56.1

