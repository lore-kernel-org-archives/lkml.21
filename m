Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798376501;
	b=vfhHnlDQmWjMlY3uko2sA11rwXdnSFWms4Mb3Bhw/EY0UoDhsYQA1FJfXRH+N+Nh7V+j
	 EOVL6CIv80imtR0xQ9sVHu61BCrkFWkoHFr99FBKzsQLE1SY9oe2oe67d+r07+pasfqLK
	 Vib8izL4V/fvM901KVeLlSgDzY785sfGNWH6WdtsLngwoC/488NhovIA6R6xb9XRCEmdl
	 TDYuulNfZ5mlKRAi5rWyCLUXgRq1yGcGWYO5NzCd3iJRnyycJNycjTRZ6E5mGhB337jq2
	 5nkm2xLSVMex9RlW73wrT7//V0HD/KADJ94SC6gmgh3dZZ2HnPLKZ1V/s6SwhlkPH0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798376501;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=h77LrqQUGIJZkQv1cx/M2hoH3r1QRNKd2zR3I9rxT4E=;
	b=MAofjHMYrAPeoPU5e6j5CrixN7z0zfbIyow4ngeyxvxMuobradafiljGnKHffEbYoUFg
	 TexuWNmuxnJ4afOq/dfvAOGcbYxNE1m+c/m0KMjfwJOBylMOMY4C7BK/jD6VJIEml6SMn
	 FLS6HM6XTGHJzRrn4fyXzg1HWzQB6bIRm9y7K9V4/H1qNqPJGEfFclAfLPWj53bORYDD7
	 q84PhCkuUmQlKre+4BXzG02gPRpx2nrjmfLeL+pAGWGZT+PNJVYYBKLeZJVz4JjGe8xJ3
	 OgQOtRRWPwskTmU55up6Rdi/wUAMM59do0MWhFiCaFNpiwYGA+ujJZfGN6QViYp5jWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RenUh3Q1;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B5FA606A321
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 13:01:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B5FA606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RenUh3Q1
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4efdb556955so2407986f8f.3
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 05:01:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798376499; x=1798981299; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=h77LrqQUGIJZkQv1cx/M2hoH3r1QRNKd2zR3I9rxT4E=;
        b=RenUh3Q1+XBv6rjdqTLdClfSXbVhSFAwbUh/sZk1fN/D9ucvcVmlv1AfNkKrzPGQjB
         MiVkLXDBKwoGZJnh/JAv0qXwcOIYFTVArsl8OvwdRrLqCah3RCYK2or6bW1BA/yem2Bz
         +sT4QCigiItWUTYQCbUwvsVD6mT9mRUJXVXRI8KeV8F5FUsVvfUW/YCjJsttp1v8Sh0J
         1yfluqv1bMsD3EfGd0ddlmoC1OwhoTP5G6vlZbd03l7hK1ga5ebXHFZjB6yVEARjjJZe
         xBUlCV0wIzcrH8STkEng0biivuB7xztDD0htSKEZagLg46J9DvJbNXt4iBG5AWt+Micf
         vDRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798376499; x=1798981299;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h77LrqQUGIJZkQv1cx/M2hoH3r1QRNKd2zR3I9rxT4E=;
        b=2ezib1k/Vl7JtpDkga+BARhM21PFo/D0rc+7YRHjmn8deEhQmskmENsdFKjyC9LTyJ
         x/DoppSr0t2oRu38o5c6oSVPvAu5QBcsGwXUAcvbUZawOWQGQIS9djF2YWfF7CIdYjtj
         40b+pcmus9Qd9BFbnpTjddZHU3IUL9wVcDLIJBRINKm1MWmyh4z0xE9T5sTnVlraNSCS
         rl6XB1R7YCwLRbO1K6cWgI0nDTlbXTtt0gYwMOGKE0nCDCmcC045IbrLphEbSrzyXCTI
         1F8X8ySka1G23+NkZScOmv3tqzPlbNHI6ZL/AJT1SwFhpyDoFGij3kLmPvj4aRN+GpKd
         0HMQ==
X-Forwarded-Encrypted: i=1; AL+hErGSm/iU4a8b/xGrESJzQweAjhGGIdH9Fl+NCUI+dRnhTZXdQLL1xgnyY5omVW3TnkfsPezgBCIQB3TmRKI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEC4Sxilr+Z+7pZ3CDb3ZI2zIB2zs31kXERi7ihiCFiyaJJkSAW
	RGY+J4XmAG/GvYLpAfywZG4u15pN1Al2fs1nQEDpvPficC9KmyH+8oCR
X-Gm-Gg: AZFdTZfyJ7wf5nwjA8G2Uv9RC/K4odn2BdTk4JnjoAKraLlEJweSzag0pGmK59BPcW3
	D59tMia/7G4jeGdSgHgUSFNK2HDDy4XctyxVQz5SFAeSRRl/xqUJP/AcnUusGRQ+frwa1Tl4YH+
	HaBSwZjlP8J1poWePwGD0k8C2ulCkZXOp30f7NgxKU+6ITQ2GLu9+XjUbXrl3m4iRci5jUh0Nh4
	hWnZa1KcxHH5l1sadCKpT67XChy3n8sfg0PcVv4XyK1msivuqd2+SUDvcAaCBGxtIu8wufKa2G4
	yQ0zx0i2gfQxhIb8B7tNsPdTRa7nOwlW/dbnCHTlcEH3YRJwWZWUcOrDEAvkgeKFDGtJRTo47T1
	iZ6+vIOG04Qy+it5o1TY+4GyXjyzmEWxpnKyo9fiHEZyWmbsl/z2IvQPfCWg4dNvnAYmhoD387S
	zMoEoYAz8eexwV080WJS7+hjSa7cWry/VjTsKOfDmAP0bWevdxLzYnxjRA2CV/3fJrsJOYwMjmV
	O8KIWrpVtD/flebgfEWHIt2r2Pzcu8JWy5dzPSKyiHvUhHoeu4syP+m+DTSV8DPfIcULMOwIVKD
	fEpGgTzq7dirHrn3/M4PW0WeQqnPhWzDUNo/MqiochIpujqkpBaBW9Xt9Sgx402twuaDQsmT77l
	5Brlda4rVTbYGRcSIRI791TfOkSrp6lDZ0ir7rtFVTsrTCG9ZMZrJzOL26TbcroC94FWCapLMWM
	3ZtCgW/dYBDdB4ag/4pDQHe48MuDq7Z77Q3Ptr4OsKmZjrGI+DI0CWT0+EH6xDYLDhQBjoj74Od
	Y35bVSX1wYsnDxmX5d6QE0=
X-Received: by 2002:a5d:6608:0:b0:4e8:f317:f845 with SMTP id ffacd0b85a97d-4f00dc04037mr22419821f8f.23.1798376499385;
        Sun, 27 Dec 2026 05:01:39 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-a031-d5f9-01fd-ca52.ipv6.o2.cz. [2a00:1028:8388:a84e:a031:d5f9:1fd:ca52])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d53sm55905933f8f.56.2026.12.27.05.01.38
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 05:01:39 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] powerpc/64e: Update IVPR after moving the kernel
Date: Sun, 27 Dec 2026 14:01:38 +0100
Message-ID: <20261227130138.31242-1-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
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

When a 64-bit Book3E kernel copies itself to physical address zero, IVPR
of the boot CPU still points to the exception vectors in the original
image, and the handlers run from there as well. This code misses all
later patching and its memory can be reused, so the kernel can crash.

LOAD_REG_ADDR() used to read the final address of interrupt_base_book3e
from the GOT. It now computes the address relative to r2. When
init_core_book3e() runs right after relocate(), r2 still points to the
TOC of the original image.

Move the second call to init_core_book3e() to start_here_multiplatform,
where relative_toc() has updated r2 for the final kernel location. Do
this even with CONFIG_RELOCATABLE=n, since the kernel can still copy
itself to address zero.

Fixes: 754f611774e4 ("powerpc/64: switch asm helpers from GOT to TOC relative addressing")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
Found in QEMU (ppce500 with an e5500) with kernels loaded at 64 MiB. A
relocatable 6.18.68 kernel (the OpenWrt config for QorIQ boards) crashes
at its first access to user memory, because the page fault handler in
the original image does not have its static branches patched. A 7.3.10
kernel (corenet64_smp_defconfig) boots, but with one CPU it crashes when
a program fills the memory. With this patch both work, also with two
CPUs.

I also built relocatable kernels from the commit in Fixes and from its
parent. The parent works, the commit does not boot, and it works again
with the same change. I did not test on real hardware.

 arch/powerpc/kernel/head_64.S | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/arch/powerpc/kernel/head_64.S b/arch/powerpc/kernel/head_64.S
index a54f6f979..af9c2c54e 100644
--- a/arch/powerpc/kernel/head_64.S
+++ b/arch/powerpc/kernel/head_64.S
@@ -633,10 +633,6 @@ __after_prom_start:
 	LOAD_REG_IMMEDIATE(r25, PAGE_OFFSET) /* else use static kernel base */
 1:	mr	r3,r25
 	bl	relocate
-#if defined(CONFIG_PPC_BOOK3E_64)
-	/* IVPR needs to be set after relocation. */
-	bl	init_core_book3e
-#endif
 #endif
 
 /*
@@ -957,6 +953,11 @@ start_here_multiplatform:
 	/* Adjust TOC for moved kernel. Could adjust when moving it instead. */
 	bl	relative_toc
 
+#ifdef CONFIG_PPC_BOOK3E_64
+	/* Set IVPR now that r2 points to the final TOC. */
+	bl	init_core_book3e
+#endif
+
 	/* Clear out the BSS. It may have been done in prom_init,
 	 * already but that's irrelevant since prom_init will soon
 	 * be detached from the kernel completely. Besides, we need

base-commit: 18aa406c518c80e1665c73b7295b7c7a4e296a17
-- 
2.54.0 (Apple Git-157)

