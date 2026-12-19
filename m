Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797711201;
	b=2rdn3z9aI5Er6l5FUaL+dXbTaaLy13nSTHMGMhOkoH2ASvmfA7xHxXmibwmS0+k8ykzd
	 QKV7b3hZ7XYMh7ze7u9zn2wxUpW/KSsG5BYg8aQscbjN73ybziHWwcHO/5/1cS4QH2chQ
	 MYUBLmwQD4xhvF4fWmwwT4sUoKhf7np7FIjPgFzdQX60o0iKewfl8SOTUlpKOM4mK1s2e
	 NhiS+LmSOToXctOv1KAxvNXNyrSS8H9ESu6VAxA+olJR2jgCMlVZY+NWN/DXhB9nT1KCp
	 LUAdw63ZWMZCzxYqa4NOY6I0grvTvtwNiRIf1JKuhzsZzRhvryYcH4+zIK9BFijHXCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797711201;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3jp40uFdg7qnMh+4zw0IFK6pNlJcVIs8zHIqoDRrnkQ=;
	b=ypG4TPvsuUNJBik3iei4mRAdJEBUeVaRve49UvTxFKtA7WaSEya92asFDa8JkQYX1GKP
	 CrxGIZ3f+hSKARRzKXKPtADubax6bJcgiFvKILj3r3gTgUD7Z0G3Qng7Itfk5euh/XHt/
	 4vIktKL6yn6fpMVJKy23XemWR+Q0GczShhfhdW7HkDht+a9t7Nt+JGsrpdne27dGoWW6s
	 BWbbjhJAy2evKLamKmPOjG94GFgbgUOB2Adth09+sGQ4YlOTTssGX1GxAcQDNd7rqZtNE
	 7uC0xIomLdGzQV8vbyZgeSqoOwh5vI2u4hgp/2e5I4JibM8f9uTZ1t0bGWGPeRTgtyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MgN9aJLt;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CBB3606A333
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 20:13:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CBB3606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MgN9aJLt
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-386bd881d39so6318470eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 12:13:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797711200; x=1798316000; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3jp40uFdg7qnMh+4zw0IFK6pNlJcVIs8zHIqoDRrnkQ=;
        b=MgN9aJLtSpsxC/5sw6VyYOY7+Tpx6taTEBK3PxeuZPoM0h3oyOh+/C95UW+c+4v3DS
         4hLT+2DKTHonKZK1UTk9RBdAldPYUwT4ZA5cEOaRf7/Bm71ka8fsJsNh7kbXECTj5E5T
         WKkbU14VT4my4IMhEwGaMw5NffBu4fuKaD9jlXHmqaGKXKC6bcTIaxeqz37O5kg75Wy3
         K27A09dtY9l2ueuMEXFIvZk8A+qdGV5oBeywwb8GeCho70VcOrIu0cBKSdLKIk/zttEt
         ZLhj0xrS4QNFHD0HYpNY76H5CSCrpuG4P+gUzLE+XCIP1/2t6bshL6RzrViUAzdgjUi5
         0eXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797711200; x=1798316000;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3jp40uFdg7qnMh+4zw0IFK6pNlJcVIs8zHIqoDRrnkQ=;
        b=wUvMtE69gMD8m46mHlmKf9cgmPdQ4NSTgjjft+GL2Q7A8PwjEahSAdy3DbPxM/aUUl
         a1VO8+WWlqEPVp5iJlDzyVV4mOrIUFpgKtlJ4eWVbM3u7WctKDWfRp0Z/o1C6JquIfNr
         0MCbsgwgTmaaaI/HCDyu7N7EKEg2CTrS/1jI3bDWKfhJQ05xsUedRWO9XQ0g6diZx0p4
         ntBGSeA3n/KxX8solwUoOlSl7kBtsf+98BLYJbAINGXK3zAWNquMN9r6fs/ahXF8s+m9
         S425MbSZFWtDnwVQURQlLOJQ6aDQd5pyWMT94i8RHd1wHnfqyX9qf+PRbw60/i0mZiib
         YB4g==
X-Forwarded-Encrypted: i=1; AL+hErFUEJhlBmvgEvQo8rWDwW7ZguUqHaNPjaDBYiq3dO+JStSTOe8cNTm8gn5xG7tt8a2GCWl0AyRVLqgVsl4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgl6TR59Gd09mM0oLPatMvIdZ0ZbSMefGDVRdjAKgrJKE39UR7
	VWSyQWbFEaelUPMT3gBQ25g8lABMoM9Hlf5jUbc+nRNXsxv2BWazEOGZ
X-Gm-Gg: AZFdTZdP1Ukcx+BD3Wse082XcUFptDddwl8FRT5fUUCiFJqFj6n03XvMVLdiC/NROXw
	bin3C4HikYW17LFZZtHSC2eiOO9jH4JG8hDuweE59Mv/BvdXvbW2HzkPjamr1OA9uS3tpommuYN
	gCSJJNuCJWbCl5pEx19KxUX9o0W+BW+VlDspgVnwF1xhw6rVeKfENXb0j2AeDEgOD6pXjRw61Kv
	LRyFZ3XKey6+r6Zpvng2ztWibxtRevAwm6EfEucUUa0eiqjd9wRPA/aZXXbuR16MwKUxwj1paef
	PTFES+JIafx/05R1CuHZlRB8f70qCTdaSb1jitX6DlolI202ORdNcW0iP8QKV2Skd3mef2Bg4+w
	6+5hr8kf9SmfY5o7mR4jiMqZMHQa6uuwNE8fCHwHQ77C0C5FjZ2I7sb/nbPFs/MQmCpWu1M66+p
	vsEoJ3LfUnFT5jPdFRXR9hRCyHg+xY3V32X6qLhSuycleh+/ii8o/XYExg7Nb/eKZPERl4oC611
	XgrSMaPUwhkA1152IKUDyFFY46yDweaHvqdESerZkP8p2eI938QmP+Him1kBxIJrppNx7qXuCeD
	9X3oDsIM6QTF+KKBF/cFrMWYkYNK05H5KSS22NgeKpYzVAwG7t4=
X-Received: by 2002:a05:7300:3243:b0:386:c4f1:bbdb with SMTP id 5a478bee46e88-38a9cfa4ff4mr3704713eec.21.1797711200125;
        Sat, 19 Dec 2026 12:13:20 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a337b35sm9328032eec.12.2026.12.19.12.13.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 12:13:18 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: linux-mips@vger.kernel.org
Cc: kaloz@kernel.org,
	Florian Fainelli <f.fainelli@gmail.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	linux-kernel@vger.kernel.org (open list)
Subject: [PATCH] MIPS: Use the generic exception table header
Date: Sat, 19 Dec 2026 12:12:22 -0800
Message-ID: <20261219201231.1920984-1-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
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

MIPS uses the same pair of unsigned long addresses and the same
fixup_exception() prototype as asm-generic/extable.h. Only the name
of the second field differs.

Drop the private header and have Kbuild generate the wrapper. Use
entry->fixup in fixup_exception() and do_be() for the address at
which to resume execution. This preserves the layout of both the
exception and data bus error tables.

With CONFIG_MODVERSIONS and genksyms, the field rename changes the
module_layout CRC, so versioned modules need to be rebuilt.

Boot tests on 32-bit and 64-bit MIPS hardware and QEMU confirmed that
faulting user accesses still return -EFAULT. The generated code and
exception tables were unchanged.

Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
---
 arch/mips/include/asm/Kbuild    |  1 +
 arch/mips/include/asm/extable.h | 14 --------------
 arch/mips/kernel/traps.c        | 12 ++++++------
 arch/mips/mm/extable.c          |  8 ++++----
 4 files changed, 11 insertions(+), 24 deletions(-)
 delete mode 100644 arch/mips/include/asm/extable.h

diff --git a/arch/mips/include/asm/Kbuild b/arch/mips/include/asm/Kbuild
index 9771c3d85074..bf99fa191eec 100644
--- a/arch/mips/include/asm/Kbuild
+++ b/arch/mips/include/asm/Kbuild
@@ -7,6 +7,7 @@ generated-y += unistd_nr_n32.h
 generated-y += unistd_nr_n64.h
 generated-y += unistd_nr_o32.h
 
+generic-y += extable.h
 generic-y += kvm_para.h
 generic-y += mcs_spinlock.h
 generic-y += parport.h
diff --git a/arch/mips/include/asm/extable.h b/arch/mips/include/asm/extable.h
deleted file mode 100644
index 78d0ae156058..000000000000
--- a/arch/mips/include/asm/extable.h
+++ /dev/null
@@ -1,14 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 */
-#ifndef _ASM_EXTABLE_H
-#define _ASM_EXTABLE_H
-
-struct exception_table_entry
-{
-	unsigned long insn;
-	unsigned long nextinsn;
-};
-
-struct pt_regs;
-extern int fixup_exception(struct pt_regs *regs);
-
-#endif
diff --git a/arch/mips/kernel/traps.c b/arch/mips/kernel/traps.c
index 19a8946e14ae..61f8830424f4 100644
--- a/arch/mips/kernel/traps.c
+++ b/arch/mips/kernel/traps.c
@@ -449,7 +449,7 @@ static const struct exception_table_entry *search_dbe_tables(unsigned long addr)
 asmlinkage void do_be(struct pt_regs *regs)
 {
 	const int field = 2 * sizeof(unsigned long);
-	const struct exception_table_entry *fixup = NULL;
+	const struct exception_table_entry *entry = NULL;
 	int data = regs->cp0_cause & 4;
 	int action = MIPS_BE_FATAL;
 	enum ctx_state prev_state;
@@ -457,13 +457,13 @@ asmlinkage void do_be(struct pt_regs *regs)
 	prev_state = exception_enter();
 	/* XXX For now.	 Fixme, this searches the wrong table ...  */
 	if (data && !user_mode(regs))
-		fixup = search_dbe_tables(exception_epc(regs));
+		entry = search_dbe_tables(exception_epc(regs));
 
-	if (fixup)
+	if (entry)
 		action = MIPS_BE_FIXUP;
 
 	if (board_be_handler)
-		action = board_be_handler(regs, fixup != NULL);
+		action = board_be_handler(regs, entry != NULL);
 	else
 		mips_cm_error_report();
 
@@ -471,8 +471,8 @@ asmlinkage void do_be(struct pt_regs *regs)
 	case MIPS_BE_DISCARD:
 		goto out;
 	case MIPS_BE_FIXUP:
-		if (fixup) {
-			regs->cp0_epc = fixup->nextinsn;
+		if (entry) {
+			regs->cp0_epc = entry->fixup;
 			goto out;
 		}
 		break;
diff --git a/arch/mips/mm/extable.c b/arch/mips/mm/extable.c
index 81bc8a34a83f..2d3791279ff1 100644
--- a/arch/mips/mm/extable.c
+++ b/arch/mips/mm/extable.c
@@ -12,11 +12,11 @@
 
 int fixup_exception(struct pt_regs *regs)
 {
-	const struct exception_table_entry *fixup;
+	const struct exception_table_entry *entry;
 
-	fixup = search_exception_tables(exception_epc(regs));
-	if (fixup) {
-		regs->cp0_epc = fixup->nextinsn;
+	entry = search_exception_tables(exception_epc(regs));
+	if (entry) {
+		regs->cp0_epc = entry->fixup;
 
 		return 1;
 	}
-- 
2.53.0

