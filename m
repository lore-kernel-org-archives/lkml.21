Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798145774;
	b=Zrnqu1W2yESo4jqLYlHY1y6ZAKv68KQcPQzPEtqvbQ/yMlm/jz+EZNCryGE18sov1UrE
	 KGRHMvXjrGlkAi1svo6sfZEw5kVspHGIHyQz43L5uhYdfkZoMRA3MqmC9b9yLbX8U/BUM
	 W2UfOMqx5GJLZDC+iSewOYsj6lmIEjenRldsY6HuTJxgsnf3rkq3JT6Z8DAE0CZA8t0Ze
	 5I19HTvef/S+ffCB/7537CIEBMbQsxFEWfcAuJGHBpXsHy0ojhnhx1yDpFzn9hnoovYlG
	 EZV49LMVPAllq2yC5eVr5Ami3hyc+NVUzf6QxkmplJ2KHDKLbCDlHj42dlLE35f1sOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798145774;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OQY7HdaKn/8EPxuWuUGq9FLTL74PW2/XJQdbKm+7GXM=;
	b=b581acClaNgIP6U+JCcFjPxGku6NP9lDbF2gc24uaUGKkxe1gsY1JuyeR2FH1YcYq483
	 FZoOLi/kDZOuBWADwWrY2CP1gWuAcIXYeFkSWieFyFz0Xm/Lz0BXKLO54dr1du3qobmE6
	 tA8QinhUx8K40C0unCyIIehPADTd+wFrDnDKA/uqZKullHboCZAml23p0jZpmBKT0P5E6
	 rImI+D0XDqiL74V0okzhY7OcgotitUMvGuDTcq95sBZwSg6fcsIoNlq+qBul0cBl0sUnS
	 yd2LMGNVfGJyHLBtrDzl9jDqah58NhDD/nyjMjnNwn7mTdd/p6wLCSU/HeE96lbTkkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lx7QH8KB;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7FE0606A320
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 20:56:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7FE0606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lx7QH8KB
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so28742295e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 12:56:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798145772; x=1798750572; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OQY7HdaKn/8EPxuWuUGq9FLTL74PW2/XJQdbKm+7GXM=;
        b=Lx7QH8KBhquPQS79DgOQkD6OYcng34w/c6OumWs6rvUEw1Y224wdnUjEOk1pNvPdWk
         MQAoNtbpgKE0vMPl0VAJOZ2oGAeTuiSASJ+rQGdCiRePUGcwNNjg/qcBQnO9yZti4OVg
         naJZ3zbazmCtgFLinPLrRs9BP7oWi6KrI7jZ5X1p6J1Z2mbisnafQNZOOFWowCdk0MYI
         VvFPi5liAD+f1LEcm+kTLkj24WYX9etOEML4uDDnFmZVujGi4yqGTGzxR0qno9vweVoQ
         yQIdU1rSL1PwH2wn3asUt9mG3htA9puBUc7C5jdi12Mic0p0K/uKeFwNLph4W2ggH8/G
         CDzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798145772; x=1798750572;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OQY7HdaKn/8EPxuWuUGq9FLTL74PW2/XJQdbKm+7GXM=;
        b=a02TN807qFWrMO0Jk+b5b2A8iW+YDVHNwkyRPj/T7WEt+RKT2SLKX6wq5lAIODEfR8
         VJusgl1IUf/56pgzRUQDLbGjQODoycQmOOo9MHd1bvckUSiQcs/wHkYhZHGjBdmkphjN
         J2kIIjq3nDhgI516pagxqURygsb+R3VQEQe0ODMqPEi2KSkAV0wVIAGYBb+bifiignTR
         8/hoXbGBsEO7I5ZWaUk77OcYmjyYTrum35qORTPCoA89YSe2dFKo1X5RWhbW90dShH0s
         2k41jV2FsT+EZV4CSWqSbUAj6vTOv/5muLWCAD8IkdhNoTH0QUr8SeyN9Q19xERDgrQ1
         y0WA==
X-Forwarded-Encrypted: i=1; AL+hErFMT1ofgMM5fGlGKorLIgxUFTPUsrT0hQZLS3qOnYTv2mXMqdl+FJUN8QHPlr8DjMyHH2pyT3LYhfS+ZxU=@vger.kernel.org
X-Gm-Message-State: AB4q+uERKRKo9aFKCzEOiwsq5vpCnx0sRpCfAZj2PsRFqTeW3DNbU7u2
	KTwL936oU+VcSnNmI86416N6l9LeeXXMegJc23q9FWTGNkw94a/+cqL8
X-Gm-Gg: AZFdTZdb3zLELFaABOw3jTNkZdcX6LqF86HQD7Z/eG3HHZwBpgxQZ9dozjdyxuhRCA8
	dQZnJWK4MXtWCJO+yEM3FDZArtN9/iIuZqvKRr34ceD4YO/eaOdAsbOutGt004+zm2aGXlX/u55
	dwQvhodiE1x2M7p/uYiKJ46AHREdA+/owMMmKSqx/bdYGU06NbKB5gnJ5rQn2Lu6p7xAkESwwDG
	CcKXx/DvjNjhN0wiwdT9K7FPCjqYmXB9CgXime7qpNIL7wgE2MAAxvantjsEr9BNA3+n5hGRlG9
	gIikRL5p/NymQZi8LCzgoKqCI2UN6c3U0c2BBmCCNtS5DWZ8gS3Z9pu8YZ9Q3OGtQxw0Drqjt1g
	gx6N6PhzshCyRSboeHUUknFVkXGa8a68Udn/LaU3/wJrAw0vRarEOnmwBSVpDLfJdpBt3PY9zK0
	TlliJV/EF1TlzNPu5UbRBY070qhS8FUXXA3ATK7IVh1tumC+I7absetEq2cb5MJMpbBSeBXEevl
	ffJFEU8IQiatq1JXaUunREQ9CYo/C5qnzhDAtIxHsPIITepU8cK+rWBu/5YNa1yfkbZb4uXWqu2
	qu3WOpxnPP9s0NNSjOUAE9si4Thn7Fln1Ph+5y6jjIKGrI2EeMLL1qavA+oZfHH0mR5MdsJoOWu
	RtyMrNbbVI59gK8DJQkj57UojMi34UsAh16WJAPOoREhKSydKSS31LC+WtnZgkVP1lzVkTUyWuN
	CaQ2IBcYdgpDpN93r0+RKf6CphQZeYCn6wXL7plfydrIeaMF5EQfLtckSBxbtfUPw0n1mF4XBy5
	U9s/esNOm+Ucy07u6IP12/Q
X-Received: by 2002:a05:600c:3e87:b0:4bd:945e:e134 with SMTP id 5b1f17b1804b1-4bdcf8cfb56mr162529705e9.25.1798145771931;
        Thu, 24 Dec 2026 12:56:11 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-28cc-b446-46e9-8104.ipv6.o2.cz. [2a00:1028:8388:a84e:28cc:b446:46e9:8104])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a20esm379870235e9.11.2026.12.24.12.56.11
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 12:56:11 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] powerpc/module_32: Fix the debug message about a relative jump
Date: Thu, 24 Dec 2026 21:56:09 +0100
Message-ID: <20261224205609.40642-1-pepe.schlehofer@gmail.com>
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

With the debug messages of module_32.c turned on, loading of a module
ends with an Oops:

  BUG: Unable to handle kernel data access on read at 0x0104acfc
  NIP [c0016504] apply_relocate_add+0x27c/0x50c

The message uses a part of the address of the instruction as a pointer.
Print only the target and take it from branch_target(), which is right
for a jump back too. The messages above already show the address and the
instruction.

Fixes: e0c2ef43210b ("powerpc/modules: Use PPC_LI macros instead of opencoding")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 arch/powerpc/kernel/module_32.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/arch/powerpc/kernel/module_32.c b/arch/powerpc/kernel/module_32.c
index 61152deff..58bb13e4c 100644
--- a/arch/powerpc/kernel/module_32.c
+++ b/arch/powerpc/kernel/module_32.c
@@ -266,9 +266,8 @@ int apply_relocate_add(Elf32_Shdr *sechdrs,
 
 			pr_debug("Location after: %08X.\n",
 			       *(uint32_t *)location);
-			pr_debug("ie. jump to %08X+%08X = %08X\n",
-				 *(uint32_t *)PPC_LI((uint32_t)location), (uint32_t)location,
-				 (*(uint32_t *)PPC_LI((uint32_t)location)) + (uint32_t)location);
+			pr_debug("ie. jump to %08lX\n",
+				 branch_target(location));
 			break;
 
 		case R_PPC_REL32:

base-commit: 18aa406c518c80e1665c73b7295b7c7a4e296a17
-- 
2.54.0 (Apple Git-157)

