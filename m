Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.45.100.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517672;
	b=nfjiFw3iSv2jAD3fUDLub3g/At1I0/794DO4yJ0kNt3vgSs5o8KflXx+4hAmW0NXFslk
	 hj+5lyJMeomflRlGUiC4r+JU6YoUhr8IEWj2Ie2/tIflYTdE8lL4vphueikygH1EdNZ2D
	 YSQiw524H1jq7f6ngqVWc1XRCZ5sPqsjpoE8Dp6rbYYqr0IsAgH2K0eCl1dh4II6CUYgG
	 VDIPuJppTRSwJdJYoZ6WZITS5+brPx+YWcndrAJf7xgRsEAl11HKt9KAxmPgBZ+wdA5Kb
	 5SoNIJXXa8e/pnhzXN3y6gfJ/YkoYffJ6uGIy5ibSUMtQ+qa4sdJ3wR1Z/Sx/DGCyNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517672;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=qvyYTtolG2QTcr8zzig2l5WSdGV83vYXY63yheHQfT4=;
	b=f2zq48su+Y51W6bYMv3MjRjSAGEo35jJb+IxC1LD6Aherv+CYptDHVQesaffWucqy2c/
	 ejfVghdnumKCojxyrVHlIEZVQhH9M9lD+z6hGCAZGW/GXXRn2nTAWkTkAoaifctWmQP7e
	 blFKUh5g9rrLRlngHu1DLaTEMY+xoz2217FA9ngK7G6ccXqcX8m3Ytf8jZwL7ai0UTs+W
	 KtZ6nozPhGJwUnjj8/f7O742I91PC6zp/kuhDrfU1FIL/FyNu6XDgFPN+SYkS/rJ+69nl
	 v/rlKnNBrFNFBGDiYFwRDUwodH+eajz2gV2Ym/nNlZdFWXIsGUTtO6VKo6kpnxG8odQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=geekplace.eu;
	spf=pass smtp.mailfrom=geekplace.eu;
	dkim=pass header.d=geekplace.eu header.i=@geekplace.eu header.a=rsa-sha256 header.s=202612 header.b="KK9e2x/q";
	arc=none smtp.remote-ip=5.45.100.158
Received: from zulu.geekplace.eu (zulu.geekplace.eu [5.45.100.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A52B4606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:27:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A52B4606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=geekplace.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=geekplace.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=geekplace.eu header.i=@geekplace.eu header.a=rsa-sha256 header.s=202612 header.b=KK9e2x/q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=geekplace.eu;
	s=202612; t=1797517665;
	bh=qvyYTtolG2QTcr8zzig2l5WSdGV83vYXY63yheHQfT4=;
	h=From:Date:Subject:To:Cc:From;
	b=KK9e2x/qe3fp1QG/Iyc5J+FFaygdXkZtYaRVEYaP2+X3Tk3/R6Vc6I9+UBG8QgW1s
	 RdfCseq1sYQmZ6TiLpgU8f2RY849c3zN4p4RNdyw+tAYxCXBucQkJwreW8gHYt4SbA
	 0r1al06QkdT8mcs/wZbk9L7SQdBx3loSlnQCS3hzVwUtDKEZsfzIhPViCp32f3Rom+
	 Lzv3oC5EjvEkTqtqohrH06+kF0E6ufHKaZSq1vZIU9RIVZKRqJ2js7/xY8FsosNIkC
	 nQfP/k9ukN07LHbuvQwGbVTG3dFwiHI+1UU/Ftpfgkz8afa78m/gsV0VBd1jXTmP3U
	 HV3jiMSgzS4NQ==
Received: from neo-pc.sch (unknown [IPv6:2001:4090:a245:86a3:34fb:50ff:feac:591b])
	by zulu.geekplace.eu (Postfix) with ESMTPSA id A4FEB4A002E;
	Thu, 17 Dec 2026 15:27:45 +0100 (CET)
From: Florian Schmaus <flo@geekplace.eu>
Date: Thu, 17 Dec 2026 15:27:34 +0100
Subject: [PATCH] ARM: module: Use generic cmp_int() instead of custom
 cmp_3way()
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-arm-cmp-int-v1-1-866d3d138019@geekplace.eu>
X-B4-Tracking: v=1; b=H4sIAFbxI2sC/yXMTQ5AMBBA4avIrE1iKvF3FbGoGoxESYtIxN0Vy
 2/x3gWenbCHKrrA8SFeFhtAcQRm1HZglC4YVKIyUpSjdjOaeUWxG5ZlmikqWs6ph1Csjns5v1v
 d/PZ7O7HZ3gXc9wMCXF0KbwAAAA==
X-Change-ID: 20261217-arm-cmp-int-9936218be71f
To: Russell King <linux@armlinux.org.uk>
Cc: Paul Walmsley <pjw@kernel.org>, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Florian Schmaus <flo@geekplace.eu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1868; i=flo@geekplace.eu;
 h=from:subject:message-id; bh=hD+Ifng+JncaUtU1HAsfdAXuIExH8QGCdZN4JyUxFbM=;
 b=owGbwMvMwMWoZLn8xddWhSDG02pJDNnKHxMlREIzdNTFV1o0VH3nmvOhT3FmcfeR/8kqP/RWR
 vGuFbnSybiehYGRi2GmmCLL9FLW+VaKdx5mP/m9DmYQKxPIFGmRBgYgYGHgy03MKzXSMdIz1TbU
 MwQydIziIXJ6DBqZxcWlqUW6aQVFDnn5JYklmfl5xXr5Bal5BekFemmZaSUZGflFxalAI/TyUks
 szc1NDUwt3YwdjQxdnF0NzZxcTdycHF2NjIwtHc1dLdxMLUyNDEyNGLg4BWCuebWI/X/2z4Z7ZQ
 ezuwym/JytcclgQ9qkFce7XM/H3kmse/2MZffW8iMBCT/k5s1+x7brIH/9O/fVSVMlrr5j1y3Yc
 C8r3S7v7He9WTMt0pYG3WppehihFRP0tP8yz+nsx1c+/q7c4nqbl4VdWt/GNrTGt+naqw0Lv0nu
 +8Z+tWW/lrDXnr9xR2fubLyz5Ywv85Hdh9Z6cV5zllh1zG99vJqlSOc+6/1HFbwOCxYHb+GfKVR
 f6Jj2KdxdY80Ng7KuunOd/ecYd9cWR4v2cuWeadjZMdtIQed2S0Rvkfeq6apX7X8Lpx77z8iucu
 LaxK0XQo9t/qN16s3i+QGvp+vLmNpF6O2413/lXapbZjXTi2veTx0B
X-Developer-Key: i=flo@geekplace.eu; a=openpgp;
 fpr=1357B01865B2503C18453D208CAC2A9678548E35

The module-plts.c file defines a custom cmp_3way() macro to perform
3-way comparisons during relocation sorting.

Instead of maintaining our own implementation, use the generic
cmp_int() macro provided by the already included <linux/sort.h>. This
removes redundant code and relies on standard kernel interfaces.

This is similar to commit 3e17a4b443bb ("riscv: module: Use generic
cmp_int() instead of custom cmp_3way()").

Signed-off-by: Florian Schmaus <flo@geekplace.eu>
---
This follows up on Paul's request when applying the equivalent riscv
change [1]. LoongArch was already converted in commit 4b5b0b79d1f8
("LoongArch: Use generic cmp_int() instead of custom cmp_3way()").

[1] https://lore.kernel.org/all/f0796b8a-ffc5-234e-bb9e-79e8deedf908@kernel.org/
---
 arch/arm/kernel/module-plts.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/arch/arm/kernel/module-plts.c b/arch/arm/kernel/module-plts.c
index b5338fe59706..b15b29a5db42 100644
--- a/arch/arm/kernel/module-plts.c
+++ b/arch/arm/kernel/module-plts.c
@@ -94,17 +94,15 @@ u32 get_module_plt(struct module *mod, unsigned long loc, Elf32_Addr val)
 	return (u32)&plt->ldr[idx];
 }
 
-#define cmp_3way(a,b)	((a) < (b) ? -1 : (a) > (b))
-
 static int cmp_rel(const void *a, const void *b)
 {
 	const Elf32_Rel *x = a, *y = b;
 	int i;
 
 	/* sort by type and symbol index */
-	i = cmp_3way(ELF32_R_TYPE(x->r_info), ELF32_R_TYPE(y->r_info));
+	i = cmp_int(ELF32_R_TYPE(x->r_info), ELF32_R_TYPE(y->r_info));
 	if (i == 0)
-		i = cmp_3way(ELF32_R_SYM(x->r_info), ELF32_R_SYM(y->r_info));
+		i = cmp_int(ELF32_R_SYM(x->r_info), ELF32_R_SYM(y->r_info));
 	return i;
 }
 

---
base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
change-id: 20261217-arm-cmp-int-9936218be71f

Best regards,
--  
Florian Schmaus <flo@geekplace.eu>

