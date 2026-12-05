Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796468164;
	b=MUBR3zWc23uIdmUMImtbc+2RKf1TPZXpalCtjH9H+O5aeWUWfXreIGf3ABsvHxtWB7Fv
	 ZmAhx08uXA4NM9ctJJBTtTj1NCY6kZFi0ff95dAyjEelH0qJm+J6TZCe9g2CWha29quCi
	 RRpxGNfsXc33SyhuvPcZ//7MDnr1C7vYxEL1iHrG9dxouFgKdle4W/oVT0Xwn9feycRtK
	 o2+l+PxqsguIwgX15M8h6BBeIr4PJMu5X68jSyAcYwohUowKz2b3fnrJfXU0CN66XKy6G
	 rmFPy9050+7aCrgqSJGJylx7i2zSPsP5W9ZhuD73f4dwN+Pjik9wbkPWgNeqVC+halg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796468164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3Hs7U08ZcaupYbwa9fWI3NR6GgMTI2YZnEuZNy7TPuY=;
	b=jhmyPtnmOT0yrDy6QdR4Qokb8PORk4aeroqicInu79+AScIUv/javWsWeZtEGFp0nmdD
	 uVPu2GHXDwPgmYIfrQY7UrQriDeec3NROeMFGlIz3Cysqsz5JKI+HZRU4eeJEFgtFOVem
	 GXFUbXSaLJOKb7u8M2PSBdXKYoWKkIks9w6IAqBqHvphJORAxCo2Dtc9oGnRce33ygnmp
	 cBENd0DtmEWfEoqkn5ZiuvL00OSRximP/zyI/jFKx0oqH3ka10dRc6rG23cVoQD3NPXWO
	 y992LXsXBlyZ4ebor/8sJ1+DFgB0yvrW0nOIq8guwr+IiXttg1q3wx6+yuACohR4pnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pujTyF9+;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1C8D606A33D
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 10:56:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1C8D606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pujTyF9+
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-387504e1934so1934226eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 02:56:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796468163; x=1797072963; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3Hs7U08ZcaupYbwa9fWI3NR6GgMTI2YZnEuZNy7TPuY=;
        b=pujTyF9+6z2iYzfzI7ryNiEd26GEFls7PLaHm3Mdt8gTb+VtDlYa2DlkPmBYJB7l0Y
         fuo9nVOM87IxylOz5/aSQ8G3IfL6lwP7HpZwq+LhyXbQ1eiillFw7pkLlJJ19KwRlZ1V
         9QcIzevNYEdBVMQDOaV3WkupnjP5SMwcjHPbpaEWZXNcx+dAHh9kyHv7EP2NZ9MWWIvf
         sAYoe7sFN61hrA4vzAUCcpEni1uig/ZqpkTqV95izF2aiCZBwpaAGZPuz1x/y4BduDoQ
         Y9A6Az5mT8rQXuZnvyd4ebSukf25syQaYRSb8RhSzyeAe+on+VXXa5XKzcacoL7WMfBZ
         cWaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796468163; x=1797072963;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3Hs7U08ZcaupYbwa9fWI3NR6GgMTI2YZnEuZNy7TPuY=;
        b=JSmB3zZyBIPNfv58iMRTFPgN9b8pgRzunWqgeeif6VGHbTR/mietZRd5ZcNvDcmfXS
         fuv2YO32+7znilmxnPAbpZGCKIYVub3v1uXt2iBQXNnt+t4UCHRjkGY/KhTUSt8NaG+2
         LcD+WypH0rSq0cEP2+gKe73fL7Ab2ovYMgk8HiCZzhAJ+lAvaSxfBl81KjTefaPqRRqO
         k3wHtlm0sgahvvFnWEjnLWTm1TbSMI3biNqbzCZ3G8JAsrmPAJ83EATYgFz8zgYdTKH0
         bkfxAlE7a7/aFQ+1BBDdVICSDPkaUh23seW4jrlXiYL5r8I0IGViN6ngPWUfDEYR3qrP
         BYnw==
X-Forwarded-Encrypted: i=1; AL+hErHW+3AbK4oTbi84GeUDss7RXvdhXztzm14b1/nKh+otxvNGOz4PWZ2OYa9UjofKLStrtVqC6q4elPqb0Is=@vger.kernel.org
X-Gm-Message-State: AB4q+uGP2+dYP/8/3+I9fIHSl9YKRRO5Ax5kFzE9VyEZO9qYAo061xtU
	6xfkaPgGxNr6ACPJgMp7YiN5sEIBe2z0/4w7IoIh++SkiT+rsbqRSOfx
X-Gm-Gg: AZFdTZdG/LVBX1fbosfM1z3whGyOeyVqWhDfN0l3qSOYL+s+o52T7Y20AjzT/k9e7RR
	xzGkPeW3ZAHy1mBbbHujDqTwk+ciYy1lIxczgiOYUThXr+upslsfC/5GsLwahntVT1dtoerVTWu
	61gyYnJiHAKSEeg2fXMJXphcfSrMBrNXMLitGlyE0dsvI8Y4l6ARMwl+80zA6KGcIggo4lT+si5
	CMkB8PeLIHTy/E80d8SVw8LR/tFEnUFr4NT5giH5Ug57xQdH1pKmZP1D0ZvZbyC515Ic1F5fH70
	dm6AX9p8FSvodS8QyshDlGg4j2A6EVO0e87WOFjaRK+MMTGiyDK4Vql93QPLqgs/N2uoTPi3h+C
	7jG/KnpxYiju0mSg9JsdgVjqQ7iOgeVtVAlG1M71pwKbnjwols3bnFxKx8Qr54X5s5BIciwiEMk
	9e4B93tLQkYIUGdrz3Ej8YV/fOszveof0lTvEBZwbANVLZR6/eyCInE71bzoHZPK+mS2BMfkupD
	TJuQf7dujU9X9FQe6hdi+st7dQzCDoHXwN2maou5rQY74E7PHLALu5r26a1YdcFFAYGxqGMNn/I
	0TgCFWLOlxHX8Umu4uvNULKfWWdnMUeY8nVekDC1Wcic2gogtFXNwXSASc1iSmcp2pdn
X-Received: by 2002:a05:7301:f23:b0:386:d310:4c1c with SMTP id 5a478bee46e88-3875216e25dmr4900564eec.21.1796468162668;
        Sat, 05 Dec 2026 02:56:02 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224312fsm18084565eec.26.2026.12.05.02.55.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 02:56:01 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Kees Cook <kees@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>,
	Chris Mason <mason@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Jan Kara <jack@suse.cz>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Gregory Price <gourry@gourry.net>,
	Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>,
	Florent Revest <revest@chromium.org>,
	linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-api@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] exec: don't honor PT_GNU_STACK PF_X under MDWE
Date: Sat,  5 Dec 2026 10:55:46 +0000
Message-ID: <20261205105547.1251214-2-hang.zhengyang1010@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205105547.1251214-1-hang.zhengyang1010@gmail.com>
References: <20261205105547.1251214-1-hang.zhengyang1010@gmail.com>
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

With MDWE (PR_MDWE_REFUSE_EXEC_GAIN), mmap() and mprotect() refuse to
make memory writable and executable, and MDWE is inherited across
execve() by default. But a program whose PT_GNU_STACK has PF_X still
gets a writable and executable stack: setup_arg_pages() adds VM_EXEC
with mprotect_fixup(), which doesn't check map_deny_write_exec().

Under MDWE, clear VM_EXEC for EXSTACK_ENABLE_X as for EXSTACK_DISABLE_X,
and warn once. Don't fail the exec: the marking can be an accident, as
in the first example of commit 47a2ebb7f505 ("execve: warn if process
starts with executable stack"). A marked program that runs code from
its stack gets SIGSEGV instead.

Fixes: b507808ebce2 ("mm: implement memory-deny-write-execute as a prctl")
Cc: <stable+noautosel@kernel.org> # code run from the stack gets SIGSEGV under MDWE
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
---
 fs/exec.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/fs/exec.c b/fs/exec.c
index 8d2b14e1d455..d23f87301abf 100644
--- a/fs/exec.c
+++ b/fs/exec.c
@@ -660,12 +660,21 @@ int setup_arg_pages(struct linux_binprm *bprm,
 	/*
 	 * Adjust stack execute permissions; explicitly enable for
 	 * EXSTACK_ENABLE_X, disable for EXSTACK_DISABLE_X and leave alone
-	 * (arch default) otherwise.
+	 * (arch default) otherwise. MDWE refuses writable and executable
+	 * memory, so under MDWE treat EXSTACK_ENABLE_X as EXSTACK_DISABLE_X.
+	 * The marking can be an accident, so don't fail the exec.
 	 */
-	if (unlikely(executable_stack == EXSTACK_ENABLE_X))
-		vm_flags |= VM_EXEC;
-	else if (executable_stack == EXSTACK_DISABLE_X)
+	if (unlikely(executable_stack == EXSTACK_ENABLE_X)) {
+		if (mm_flags_test(MMF_HAS_MDWE, mm)) {
+			pr_warn_once("process '%pD4' asked for an executable stack, not granted under MDWE\n",
+				     bprm->file);
+			vm_flags &= ~VM_EXEC;
+		} else {
+			vm_flags |= VM_EXEC;
+		}
+	} else if (executable_stack == EXSTACK_DISABLE_X) {
 		vm_flags &= ~VM_EXEC;
+	}
 	vm_flags |= mm->def_flags;
 	vm_flags |= VM_STACK_INCOMPLETE_SETUP;
 
-- 
2.53.0

