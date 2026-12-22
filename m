Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797980702;
	b=e67n4G1XrCO7r9AxZWu+Gm9nVPYp4IwKWj0QDIECVdV4U50Bshi9+jSIdUGMQGiSAr78
	 Zve/EBdD/BpddvsQxtcOlSzx1HatrmsjEWt0yqkiHHRJxlLQ1cx+ZY5njSRJL+puWGenn
	 pycQH+b/qd7Byl7AU5WGUb6rwTSD67aTeelzEkQAYA+DpIVWtSNIHKb6Dr361GktjMJRe
	 wbYIUH+muEBs0h7yI9ksj2MPwJ8jb5O1PWKdRiXzXQrqTWYXZE9ZLgOWiT+Xv72EsWVln
	 CbTfUF2qlvWITqx/bNbQG+Tm//wzYYnIR17H8C51oOzR6Ykn5A3Q6pvRfJ5dkdYDzOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797980702;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Uu3B7mT5BN61ZamvuzGyLg4zdLJWrvFXwbUb8SqxmT0=;
	b=cwQjGeNDG4INs+2B5bdfwuwpklmsv65poGLvzmJugQpceomao+fQfso5+V7A0mB3g9ab
	 +PrJ5JAYrAO1VO61kKobXf3QKUDmIyMmJxYcpP67CR88eyO4snHoxj4drG4edRIELh579
	 GiqeRLf0+t6OiHH4gXe7q7TYidqrfXFOuahj0RKm58VrDGAFEhh0lyjlE2DlakWo/GVsB
	 PpSMqKXFG2RpoWWriGn7yXNBn5C8MxYhVRgu1r6h3v+BMutzQ8VlbpMJJkYvwJzsqEGLe
	 CsG78stM7AY2ldZn30BLEmrTUypQdgIV3TfXu/DJ1KLBITlxaV8ZgRAJj2tJVnBl2Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tle.id.au;
	spf=none smtp.mailfrom=tle.id.au;
	dkim=pass header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=GMzvMiu8;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60F15606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 23:05:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60F15606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tle.id.au
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=tle.id.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=GMzvMiu8
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f743644693so8355805ad.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 15:05:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tle.id.au; s=google; t=1797980702; x=1798585502; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Uu3B7mT5BN61ZamvuzGyLg4zdLJWrvFXwbUb8SqxmT0=;
        b=GMzvMiu8KiindLlnelW+uSCWdUTCYVDRxoNgZfjz7eqlswEnxAWE3U8CtsHk6GBYCx
         PN/rTucv027/QB9rA/cMzDCuzEI/XJAd9mzF0QrY9ME3WCXdDEkYIKHYfazyr/dt2woj
         +3pu1MvJCbXlnI0QBXUKZMWkbtYVtaXtrCpJg3L3x/Pgj7xo2f7kPWaqPmx26Ej5j2ja
         8I7Gwc5QIxuPZ6dlyAheDIODofkoAgxY3UwW9MFoBFKqYc0Zswy/11K0f8iYmlN/CljS
         +dHXDAovpxm/A+/LXAH+kPVa7xLj3fzfeq3WCuGiXqztiAggvqZE5hoSPWNc3N3p8Or9
         Z3Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797980702; x=1798585502;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Uu3B7mT5BN61ZamvuzGyLg4zdLJWrvFXwbUb8SqxmT0=;
        b=JNimCLHaspXeTozvG73iol8id3WdqL7/055DAJ3Yhm7ptf/7obtucjU7ug/wWfBq4V
         4tbKEizlEeNpXARrDUZCVZk9atMSEnk24Riy1a5CkiswM1FAFQXcAOe8H3Qm3Gceryvd
         aqXI/apCaEgBiR0/nLff4r9sIottLbVl1SxHt3drJHaE4nPpG1BpP3Pw2gVkO+tPTeFq
         M97/Qthr19BfE+NJFm2kOLifb8VDxqYmhdDGpP3UHlwlrb3FGdyfbWB1RYyPo6EOyFoI
         n8A2+eGXrNB9/E3W6EhNR/cBRAyDPLkDTBziPB6Uw6EeSQn1Rh617Xo0U1eqtxSCg2b1
         eIdw==
X-Forwarded-Encrypted: i=1; AL+hErHTMOGeN7QBGwHwTBg5Cz5YJgTRWoCoDnSxfx7vLyykp5RWDYdArhBKhET1OQw5lbDfh/RMZGOw2mdYBgc=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/nmwyNChPvelIJdsBd0vyynOYvYsXbBskuIJHJTIy+Z+tQKf5
	6L3VWhLr2kMEHW53oMKDmdtStC6x96L9LVzKxwd6HN4ADPiIF27UVcHbCwgQJpCkF+s=
X-Gm-Gg: AZFdTZe7xg8ogXtw4nXr9nJkA0RkrpJG4eLfb9TcW6PDomZyJ5874AIUJWmD56qAC4+
	0K+O3pN1fIxb8p07cbeGeIEe5ffzpBtezxFiRNSfl26hHMXlyzTvUKLHKBLdqMAf5Wca7+siTeM
	1Hy7dOI/MfmeLzJ0rVeBW1skk16qEMS/YexCTvJmBDni+S9aaRiip6bMSudtYvZInMwAraJ731e
	nv1JmqFJu2YC7GyYRvTQ4uIC5OdawV6ZKIZuSLIKioj20IaCiqfDkgunDcL087yy6mOYZUIt7sq
	+fCS4Hoxz8+xEilnbRYjnwE+S73GL7RrTpEyUqWIA/CFWg9f0HTkGTaqOH9D7mrtPTFaiuZUzdz
	JnoTpVQEphJZco1wt6DRWWwOa73Q4OmbJnimciT6tgyy5UhwylADicen5xkVzrPEXSGk5V7OL+z
	hsZMKb8NBf6qSdpQs/XSka5cdlFUIKjQJ3qGVCm3q+NUdzuqmqdsQP7O5/FdK++GfWEFRt3Q3ul
	AEgm7H1kSyq//Wj1IV6NT23/T8Z/XzQHkXEWXCkvknFHofR4GsHLFtXo2GJuAnrZL26jviMuy1P
	y/eHXYgINhGhgZ6ge2gvVZdNVH3pHeCj47i8VTq5UPQI66krHUQNvDFmXvZs/zVGs8fPcYtOoHL
	AtOy0uxhnHttLUb/Pg9Hmwtmjy42fpchXWwmbctf1RBnYkUuJuYNQerTV8aPwKKGtcsKgG5wvbT
	DkdgZ6uZk5nTCpYwY=
X-Received: by 2002:a17:903:98f:b0:2f4:984d:5757 with SMTP id d9443c01a7336-2f7720fd402mr33557545ad.2.1797980701692;
        Tue, 22 Dec 2026 15:05:01 -0800 (PST)
Received: from MacBookPro.lan (2403-4800-34cf-9200-a4e5-8a22-4475-4a35.sta.dodo.net.au. [2403:4800:34cf:9200:a4e5:8a22:4475:4a35])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm79063215ad.19.2026.12.22.15.04.56
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 15:05:01 -0800 (PST)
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
Subject: [PATCH 1/6] powerpc/swsusp: Don't run hash MMU flushes on resume under radix
Date: Wed, 23 Dec 2026 10:04:40 +1100
Message-ID: <20261222230445.35663-2-8@tle.id.au>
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

After copying the image back, swsusp_arch_resume() flushes the TLB with
the tlbia macro and then calls slb_flush_and_restore_bolted(). Both are
for the hash MMU.

tlbia expands to a loop of old-format tlbie instructions. A radix
pseries guest under QEMU's TCG takes a program check on the first one:

  Oops: Exception in kernel mode, sig: 4 [#1]
  NIP [c0000000001538d4] nothing_to_copy+0x38/0x108
  LR [c00000000033d690] resume_target_kernel+0x190/0x230

slb_flush_and_restore_bolted() has no business running under radix
either, where there is no SLB.

Keep tlbia for hash on bare metal only. Move the rest to
do_after_copyback() and choose there: tlbiel_all() under radix, the SLB
flush under hash.

Under KVM HV on a POWER9 the same guest executes the loop without
trapping, and stops at the next problem. The loop does nothing useful
for it there either.

What hash executes on bare metal is unchanged. A hash guest no longer
executes the tlbie, but I do not expect it to resume: hash is not
tested at all, in a guest or on bare metal.

With this patch the guest under TCG gets as far as the one under KVM,
to the next problem, which a later patch deals with.

Signed-off-by: Trung Lê <8@tle.id.au>
---
 arch/powerpc/kernel/swsusp_64.c    |  9 +++++++++
 arch/powerpc/kernel/swsusp_asm64.S | 10 +++++++---
 2 files changed, 16 insertions(+), 3 deletions(-)

diff --git a/arch/powerpc/kernel/swsusp_64.c b/arch/powerpc/kernel/swsusp_64.c
index 50fa8fc9ef95..6cbeea748d3b 100644
--- a/arch/powerpc/kernel/swsusp_64.c
+++ b/arch/powerpc/kernel/swsusp_64.c
@@ -10,11 +10,20 @@
 #include <linux/sched.h>
 #include <linux/interrupt.h>
 #include <linux/nmi.h>
+#include <asm/mmu.h>
+#include <asm/tlbflush.h>
 
 void do_after_copyback(void);
 
 void do_after_copyback(void)
 {
+#ifdef CONFIG_PPC_BOOK3S_64
+	/* Drop the translations of the kernel that loaded the image */
+	if (radix_enabled())
+		tlbiel_all();
+	else
+		slb_flush_and_restore_bolted();
+#endif
 	iommu_restore();
 	touch_softlockup_watchdog();
 	mb();
diff --git a/arch/powerpc/kernel/swsusp_asm64.S b/arch/powerpc/kernel/swsusp_asm64.S
index d977cc44a6ce..68a7aaef2933 100644
--- a/arch/powerpc/kernel/swsusp_asm64.S
+++ b/arch/powerpc/kernel/swsusp_asm64.S
@@ -13,6 +13,8 @@
 #include <asm/ppc_asm.h>
 #include <asm/asm-offsets.h>
 #include <asm/feature-fixups.h>
+#include <asm/firmware.h>
+#include <asm/mmu.h>
 
 /*
  * Structure for storing CPU registers on the save area.
@@ -178,7 +180,12 @@ nothing_to_copy:
 
 	sync
 
+	/* The old-format tlbie is for hash, and traps in a guest */
+BEGIN_MMU_FTR_SECTION
+BEGIN_FW_FTR_SECTION_NESTED(96)
 	tlbia
+END_FW_FTR_SECTION_NESTED(FW_FEATURE_LPAR, 0, 96)
+END_MMU_FTR_SECTION_IFCLR(MMU_FTR_TYPE_RADIX)
 #endif
 
 	LOAD_REG_ADDR(r11, swsusp_save_area)
@@ -253,9 +260,6 @@ END_FW_FTR_SECTION_IFCLR(FW_FEATURE_LPAR)
 	sync
 
 	addi	r1,r1,-128
-#ifdef CONFIG_PPC_BOOK3S_64
-	bl	slb_flush_and_restore_bolted
-#endif
 	bl	do_after_copyback
 	addi	r1,r1,128
 
-- 
2.56.1

