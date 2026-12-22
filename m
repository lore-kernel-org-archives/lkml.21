Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797980718;
	b=iUEE8IsjPwY4d4+iSmIa3tyH2RZOS8VCl8eYIVxsAsv8ckIGuJ4BMCUrz1bgTudnbR7r
	 Z1rIK4aQYnYeDWLxt7Bid5v70fP174iGbGVNr1iKfAE7+5WE3zBkyr3lwH2H2RP/WwlHC
	 Nk/LedTuLYP63qXLxbiViMPtSri2EBMnQPk9kn4lMgyW4NJQyhRkdbYLAOMfaF2jIGjuT
	 Hlgmh4zX3+joGGSW7zboQI2JIae0iGgjh95VpvEt9IiNw2+cyH6ROWojNRm1LBR9KltL+
	 sjbWg883GdFnKIQyrPhWIf1NHsR3gdHOWGEz7jD99JdCUGMjtr6OuxI/kNepeE63skg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797980718;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ezQKII7i+L7wyxOFUAYOC05/OhVw7LMNQj0kzCJJrGE=;
	b=3RJBWrOPg+SXnBsnlwaZdFrIKiWqzCmDO8Gq4blfmpzW+JiA3kQASZxtKDAiMGcD1iXv
	 cZlb9JyVDaMiGIaVsiypAqpf3yhwnnDPe2NXg+kQUVqu+BLFG+9iAmIhFzz5kH9sMLM8N
	 Pl7BnyGmRSZrh75lvE/2VpY7AYLycZCJmejxybyhY8KZgcxClNWcSt4eqUNxxrUG1tB+v
	 mLCOjTOyq41ncHlvW0IdIWSklcsReXB/KYn1dUmXQwykODx8gfvgcWCnZraVw8J+hP8Qr
	 bqRLC6FU0AWjFyG1AFFJnevALlcX+Gou+OxbR5pekVGfFJZvH6qZ1w7dYztO+hTyGbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tle.id.au;
	spf=none smtp.mailfrom=tle.id.au;
	dkim=pass header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=XEKeHii2;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F2EC606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 23:05:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F2EC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tle.id.au
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=tle.id.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=XEKeHii2
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f71330bc20so11763215ad.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 15:05:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tle.id.au; s=google; t=1797980717; x=1798585517; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ezQKII7i+L7wyxOFUAYOC05/OhVw7LMNQj0kzCJJrGE=;
        b=XEKeHii2vsEXa7wrgwM6/sJQcdJ0uaqXnu67ocBK+rGc7KyFRvR0Va1tX0zTWOKElF
         S8FxhgjM4ZkIde0WDvVe6G7DyKGD+ZC6kHbc0DT7POAA6A/OmTA8w41wpUmQr2/RFTmq
         FSCdioBMV1AqMFiqhcUjSMkLTyCQOl7iQtxAijTQIYfnrdUHtTMXOFT3C0wEsYDtbZRb
         y8v8yUrEz+3vMvQb344DVEwCGMpYGmha0rlzxQQSAHjnWqLoc/RasWzeJKW3d/UJgKb/
         bALnVVilJXrUC/aR+Cy1jh9UHLM+ADUSZcYLYrWPOTvwSDF+TvniTMnCeZ4wvXknroEv
         Gxeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797980717; x=1798585517;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ezQKII7i+L7wyxOFUAYOC05/OhVw7LMNQj0kzCJJrGE=;
        b=ObNZgoPaOOI7d9lLBEsCNTss8CcvbuOJ7KD2XX1I5f2E5oq3idKjunQyb6JRcbgwwU
         ktA1jZsjAYXi7G7nYgoranQe5HwUcq3KGpohorDFrkHg+rpNbRWbEDI+/YU5RK+YUN2J
         /lKIfILrAMjg8CdllCQHsDj3hFtqRUZ7+QjptfqwHr3PZ1c2V1EQHrM1zpaOZHfllLgT
         Qm5CgQAOfNANce5mQcYLY7cyCHuPh0ESocKfBbM7GyAuThvEQliDx8M8fLDwd/RzNlN+
         DndIQ3Y5EOaxhorihh5Ajx6Sn+Lcg4Puz16QvW3GkZeRpwHLPf3R5bThh89YI0oP+Hnh
         Io9w==
X-Forwarded-Encrypted: i=1; AL+hErHh6yPO0V1hlPbGIeof8xT3u6ZFe6foQpXgj2zYmFehw/LcNSIf5bG7YWoJy1YTMLIWNg6tamX45Rglr8s=@vger.kernel.org
X-Gm-Message-State: AB4q+uEY0NflS1ipcQnf6F8uSYb9P/4mz0ZnjrHjxkti4YDPTUejKLjp
	F6kbzlfRjIKGayE3oGnDfkJnBHyMDrRlJ5h6aGXFhmelf5fNNEn4CnV4VLxJbrh8eXW4MsRz7vR
	1VIGHCsOGkg==
X-Gm-Gg: AZFdTZduPQryZSEcdZgNkSizXmD+ZXmMp6ccCSdCogQ/6xcvndoIFMETmNhE+xITOsr
	K/zXnvLqShuOwCQ1DmqNpFIyf/gGeYtPGKeyFH9E2lKy6k5zJPuqHiw+xkLXwuo+Hcc/h0fiwXn
	yH8CCd+y5/7RoSxshFGUVkpZszekkM4omuzk02n/LTyrnZoBR9hGQ5S8Z8cs4C8th1qu84ueF6R
	6bqHu3/94jIi1WveSgCObokvG0ierrIDz57oNJj/QUBuzFLJr52e85TZ58TjHpRj5aheLAkYd8a
	Ckp84+de7hsynxh67uR5JieEoi9LPyB47ObCe+K7fY8ngwct1d2BDNkpntaHVfwrTJ8ShMYhMhL
	bHof/M8N80OXznz1FDscAxZmi25QBbeLb5YgmWSh7JgXa+34phsV4CskqsvgXh83vLzqv/UsNIz
	Oor9+cj0eC4y6Z05qShwJwWylutBUSRlCmZDVJFzRiwoIEjHMBy9Vjl9zuEppQUBa4gNWeUbRzZ
	34quyZ6pW610REKcXQP083HkNdC7h7qWtmu34rKZq0+9vOPZPpSycv4GHB/ypukLNYSaYCrc6W9
	QKGd23S7ITmHoAAu5kNvggg77HwzjpvUl5V1YB1cZQ4O5rQ3IRI9aJCnYWId858V3ZKlUDX+bfT
	hCRW0Zh80uculCo/3y5jqG5odOt9NLG6ClWWca1Q2L2cXbUMKU3fOxqi724UKdVZAE4No/89qKG
	b0zuPoFxdgoYkUWUc=
X-Received: by 2002:a17:903:98d:b0:2f7:1a51:56cf with SMTP id d9443c01a7336-2f7722ffedemr34541885ad.18.1797980717621;
        Tue, 22 Dec 2026 15:05:17 -0800 (PST)
Received: from MacBookPro.lan (2403-4800-34cf-9200-a4e5-8a22-4475-4a35.sta.dodo.net.au. [2403:4800:34cf:9200:a4e5:8a22:4475:4a35])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm79063215ad.19.2026.12.22.15.05.12
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 15:05:17 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: linuxppc-dev@lists.ozlabs.org
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Laurent Dufour <ldufour@linux.ibm.com>,
	Nathan Lynch <nathanl@linux.ibm.com>,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
Subject: [PATCH 4/6] powerpc/swsusp: Copy the image back in real mode under radix
Date: Wed, 23 Dec 2026 10:04:43 +1100
Message-ID: <20261222230445.35663-5-8@tle.id.au>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261222230445.35663-1-8@tle.id.au>
References: <20261222230445.35663-1-8@tle.id.au>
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

swsusp_arch_resume() copies the pages of the image to their places
with the MMU on, using the linear mapping of the kernel that loaded
the image. That mapping is not always complete. KFENCE keeps guard
pages and freed objects unmapped, and the image has contents for those
pages too. Each write to one faults:

  BUG: KFENCE: invalid write in copy_page_loop+0x4/0x1c
  BUG: KFENCE: out-of-bounds write in copy_page_loop+0x4/0x1c
  BUG: KFENCE: use-after-free write in copy_page_loop+0x4/0x1c

One resume of a 4 CPU QEMU pseries guest gave 274 of these under TCG
and 260 under KVM. KFENCE handles each by reporting it and mapping the
page, which means taking a stack trace, printing and allocating in the
middle of the copy, in a kernel whose memory is partly its own and
partly the image's. The page tables in use are themselves among the
pages being overwritten.

Under radix, switch to real mode for the copy loop and the cache flush
after it: both MSR[IR] and MSR[DR] off, by way of rfid, and on again
the same way. Every address used in between, and the code itself, is
in the linear mapping, and real mode ignores the top bits of those, so
between the two switches nothing depends on a page table.

Turning translation back on does depend on one: it uses the page
tables the image has just put in place, through the process table the
loading kernel registered. That works because the kernel that loads
the image is the kernel in the image, booted the same way, with its
tables in the same places. The code assumed as much before this
patch. The generic code checks that the two are the same version and
build; nothing checks where things are.

MSR[RI] has to be clear while SRR0 and SRR1 are loaded for each rfid.
It is left clear from the first one until MSR is restored from the
save area, further down. In between, the paca, the stacks and the
kernel data that a machine check or system reset handler uses are being
overwritten, and after the copy they are the image's while the
registers are not yet. Such an interrupt cannot be handled safely, and
with RI clear it is treated as unrecoverable instead of being returned
from. Under hash nothing changes here: MSR is not touched and RI stays
set, as before.

SRR0 and SRR1 are not part of the image. After the resume they hold
what the loading kernel left in them, which with this patch is what
the rfid used. Call srr_regs_clobbered() so that the resumed kernel
does not trust them.

Hash is left as it is: a hash guest cannot reach all of its memory in
real mode, and hash is not tested.

With the whole series there were no KFENCE reports during the resume:
see the cover letter for the runs. Taking the image still trips KFENCE
about 300 times (invalid, out-of-bounds and use-after-free reads in
copy_data_pages), because kernel_page_present() is a stub on powerpc.
That is a separate problem, not addressed here.
Signed-off-by: Trung Lê <8@tle.id.au>
---
 arch/powerpc/kernel/swsusp_64.c    |  7 ++++
 arch/powerpc/kernel/swsusp_asm64.S | 62 ++++++++++++++++++++++++++++++
 2 files changed, 69 insertions(+)

diff --git a/arch/powerpc/kernel/swsusp_64.c b/arch/powerpc/kernel/swsusp_64.c
index c569e11b69f1..562ea7e51f55 100644
--- a/arch/powerpc/kernel/swsusp_64.c
+++ b/arch/powerpc/kernel/swsusp_64.c
@@ -13,11 +13,18 @@
 #include <linux/nmi.h>
 #include <asm/mmu.h>
 #include <asm/tlbflush.h>
+#include <asm/interrupt.h>
 
 void do_after_copyback(void);
 
 void do_after_copyback(void)
 {
+	/*
+	 * SRR0/1 are not part of the image: they hold what the kernel that
+	 * loaded it left there.
+	 */
+	srr_regs_clobbered();
+
 #ifdef CONFIG_PPC_BOOK3S_64
 	/* Drop the translations of the kernel that loaded the image */
 	if (radix_enabled()) {
diff --git a/arch/powerpc/kernel/swsusp_asm64.S b/arch/powerpc/kernel/swsusp_asm64.S
index 68a7aaef2933..a9d7646799b5 100644
--- a/arch/powerpc/kernel/swsusp_asm64.S
+++ b/arch/powerpc/kernel/swsusp_asm64.S
@@ -12,6 +12,9 @@
 #include <asm/thread_info.h>
 #include <asm/ppc_asm.h>
 #include <asm/asm-offsets.h>
+#ifdef CONFIG_PPC_BOOK3S_64
+#include <asm/exception-64s.h>
+#endif
 #include <asm/feature-fixups.h>
 #include <asm/firmware.h>
 #include <asm/mmu.h>
@@ -147,6 +150,44 @@ END_FTR_SECTION_IFSET(CPU_FTR_ALTIVEC)
 	cmpdi	r12,0
 	beq-	nothing_to_copy
 	li	r15,PAGE_SIZE>>3
+
+#ifdef CONFIG_PPC_BOOK3S_64
+	/*
+	 * Copy in real mode. The pages being written include the page tables
+	 * in use, and pages of the linear mapping may be unmapped on purpose
+	 * (KFENCE), so with translation on the loop can fault, in a kernel
+	 * whose memory is half old and half new. Every address used from
+	 * here until translation is switched back on is in the linear
+	 * mapping, and real mode ignores the top bits of those.
+	 *
+	 * Radix only: a hash guest cannot reach all of its memory in real
+	 * mode.
+	 *
+	 * MSR[RI] is cleared here and stays clear until MSR is restored
+	 * from the save area below. A machine check or system reset taken
+	 * in between would run on a paca, stacks and kernel data that are
+	 * being overwritten, or that are the image's already while the
+	 * registers are not, and must not be taken for recoverable.
+	 *
+	 * Under hash MSR is not touched here and RI stays set, as before.
+	 */
+BEGIN_MMU_FTR_SECTION
+	mfmsr	r9
+	li	r0,MSR_RI
+	andc	r7,r9,r0
+	mtmsrd	r7,1			/* SRR0/1 are about to be used */
+	li	r0,(MSR_IR | MSR_DR)
+	andc	r8,r7,r0
+	bcl	20,31,$+4
+10:	mflr	r10
+	addi	r10,r10,(11f - 10b)
+	mtspr	SPRN_SRR0,r10
+	mtspr	SPRN_SRR1,r8
+	RFI_TO_KERNEL
+	b	.
+11:
+END_MMU_FTR_SECTION_IFSET(MMU_FTR_TYPE_RADIX)
+#endif
 copyloop:
 	ld	r13,pbe_address(r12)
 	ld	r14,pbe_orig_address(r12)
@@ -180,6 +221,27 @@ nothing_to_copy:
 
 	sync
 
+	/*
+	 * Translation on, whether or not it was switched off above, and
+	 * MSR[RI] still clear. Until do_after_copyback() the TLB is still
+	 * that of the loading kernel.
+	 */
+BEGIN_MMU_FTR_SECTION
+	mfmsr	r9
+	li	r0,MSR_RI
+	andc	r7,r9,r0
+	mtmsrd	r7,1
+	ori	r7,r7,(MSR_IR | MSR_DR)
+	bcl	20,31,$+4
+12:	mflr	r10
+	addi	r10,r10,(13f - 12b)
+	mtspr	SPRN_SRR0,r10
+	mtspr	SPRN_SRR1,r7
+	RFI_TO_KERNEL
+	b	.
+13:
+END_MMU_FTR_SECTION_IFSET(MMU_FTR_TYPE_RADIX)
+
 	/* The old-format tlbie is for hash, and traps in a guest */
 BEGIN_MMU_FTR_SECTION
 BEGIN_FW_FTR_SECTION_NESTED(96)
-- 
2.56.1

