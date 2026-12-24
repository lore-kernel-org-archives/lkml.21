Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798145759;
	b=IJ3uze/FmRiY2+25c3ZvG5bh4CdvceG08R1orhjDtBtpdHNAL/tFqThPk7lCcmA2NZRr
	 LHDiSmKuCRaN7PsXdp+J6C57CG9yMjHe71/fR1a+K53zZ8SFngtIa61gnvI1E7ZLXiCEV
	 4LhXQ9gdwJ6yFiVuxzOWcfnYiGGOoqmunOrmrSC1CEjY6sZ1k4F/rj1rVXZc9+25YD4xu
	 DnSCIADr5En+rAo0NFmtewx71d3OCXGIzmpDeKUlC7LCgORmj9NUKuMfJl0HDR17i9TVo
	 dBNWaEI5c+bFAM6WUoPWeBEZjKfIfEFx5ZjLpCjt8f8tHggdtX3P38wo0X5VcdfeKLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798145759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SzSWW+8cArooKh6rSEmZx/K8tP5XrHVLiTrj8D46XNI=;
	b=ROy7BQ790mpkR9BTk8Ol9gGvHU0j7VvAhA6Oe26aR+WQjMvy2XFO3PPgGQzDjNb0nlgJ
	 Kx/9Wdz28JH+hLI1G0XhUbrGaY68hMuJXOSgoJhR6riZeT3HV7xloLZKHcFI6jzo1sBze
	 4EWOeBNfEj/1hZU10HOmcs6JtdNznBkE7Lz3bXSHzcCxEFHrWk21xa2HOTYKCpcGV6J3P
	 67WnPUiaKs5/eqx6FUR8FjryKROtrENzqFQOopDoOGD/yHcU8Hn3oPzMcOTaoforfaeBF
	 /rEiDWDEFfH8lxX3/wSgvAUnRdmOokd464CMEJPFRqY+86vLP+qLYmIljogGHE87+Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Io/19gvn";
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60852606A699
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 20:55:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60852606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Io/19gvn
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ef78b685b8so2442302f8f.3
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 12:55:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798145758; x=1798750558; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SzSWW+8cArooKh6rSEmZx/K8tP5XrHVLiTrj8D46XNI=;
        b=Io/19gvntNzRnbD8BX9ax+WnZ6xHISkzNgWVLAyq2Tieg7GA9WQgoYekQ+d7Obx5wR
         zI/APEe9tBD/A4xkypnp3vw49msSuc7jHZ3SKKDj0jDSfEdz+BGKusFl1UB8nTEhMdOw
         liWWeoYg+yxAhOc6d0hT7DRyCUKrk8eO1Z2cGx1+qcguCD7ud6OzcddIcZ5+x4PUbeQL
         RXH4ZEcDuGuOourcE284mWoOMYVoHiqqjCnZcB4QsktuaFtS5aAmetFDKTwvJV/psjS/
         Jvuc20DrC1+Yz+JL4UoPAfLk3HpuvXRXYeYAwXec95nTWAJs8fccqFVhEzpfIjEfrbPG
         0XHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798145758; x=1798750558;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SzSWW+8cArooKh6rSEmZx/K8tP5XrHVLiTrj8D46XNI=;
        b=ZFHy1D84D5mcDVhOuOu05gpeCgnkV3I/pl3FkstQggBN5q+I8vHQWSGTOQjx6Zw7fy
         rOHVBGUayYjljS0yKIZQszxL2/lFcOxUo6ry/KoW4C6fkGkat/gNqSSt5z95UjtKcpr7
         GVXI/sYKEZa4mLIkQdbM5KPOm5Yfn+eGKUgPQEEQhAtLgouTnY5hBOsVyPbCqTNKLkP1
         gZFUkF+0LLaVLXRTvfi3W+gzYDV+YyQwYJpPmMaf+g/qD/gvASyFB4zf0FOYHOuwAVx6
         KbHQ71azcXUNzjvS4VA2CHwlwgxjE9Gk6KAzBZFgyQbgan5Jw/foGjDQfBFmheSCV77a
         41Uw==
X-Forwarded-Encrypted: i=1; AL+hErEX3NwZ6wNm9wSozNhMYCLP8wiNWYZWVPtAeip1NDdg0xKg1hDsO/BA2X+mOiTS4FqvIh2po55NGM7FWE0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGQmvo3l8N0Xbb5mGvzBNobACYwml9+jXpPTAbYgA8wXDzOVLX
	oyg6n+UNaaUE0t4qrM2QlT6dzE4CJXEepvOIAy8BLwbVPNrVtuA9DDYc
X-Gm-Gg: AZFdTZdq0WSIRjVnM5dhSsuWLUohMF7qWayo9N/NhMUtKmgjn7v6GdcydBrWMXmhon+
	EO1GMEsdglG7Jqq98y9jabfPjH7XBGjgFAbYR2D+d7tiDaHjAFfKayypieXoq76J8OQta8JMKcl
	gSRhAdV3nfsM8iR0wqUB5rqs1HXli4cc6cOCEVkbroAYTkAe9RICjEw8QTaFEr9AGeArQKX3vcN
	jgisUS8sWJj41r4rZ7DD/nuRMvz8mYmhNmBBZkgIE3dwil511FdMoQ1jHx5SUPa3aVN5P3knNq3
	RJ7oOgp5HhA0KcXwZoNhwNYEm9ssNbdM5JDkrZqTphKj4fQn1LaZK/I4hsA/aiyVGSsAZYKKWYt
	zHBO3dp+JPlekYyR/R3YScS0iLKRMRivQO+PMguTri/kzpyWd5NmJW1vzhBdq3BdjRzniUQXHmA
	XvphIpuntI+TXNnzysyOOWqBjYVsY7Wvo4i3ppYDJ/S3yU8l7jYLxJoPypfjpyELdXVKPc0xJhB
	G3kJy4SRKmDSQ0IvwtG9PiTz4GG9AoOMJThaiVl44ubLEGrh2peOh3hluuv75NvS3lQhQc6aLtE
	UIXHr7MsrYdSLMPBnhuVT5Jd8p2DFr+Rc+vtUEcuRckBYXL6VwJPN8PBcVfuJEZD/oIwoXPZFhD
	ZlyK2rT2HIxDP1/BbXlyHR/ZivjknwaE5icB0R56x8tOYSjFbFAfbldFl2I3/41xxFGAvBCvFma
	ktzmxY6+5RAkWvZP+8OSRcEGivjkUlndHT9aWdmnjkMu45jsPT57A5LOlPT/EfBcO1l4fwK8aZI
	jQ=
X-Received: by 2002:a05:6000:2381:b0:4ef:855a:4eb2 with SMTP id ffacd0b85a97d-4effb7a5c47mr17610772f8f.2.1798145757724;
        Thu, 24 Dec 2026 12:55:57 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-28cc-b446-46e9-8104.ipv6.o2.cz. [2a00:1028:8388:a84e:28cc:b446:46e9:8104])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm19283151f8f.15.2026.12.24.12.55.56
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 12:55:57 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Anatolij Gustschin <agust@denx.de>,
	David Howells <dhowells@redhat.com>,
	Scott Wood <oss@buserror.net>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	linuxppc-dev@lists.ozlabs.org,
	kvm@vger.kernel.org,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 3/4] powerpc/barrier: Include asm/synch.h for LWSYNC
Date: Thu, 24 Dec 2026 21:55:51 +0100
Message-ID: <20261224205552.40369-4-pepe.schlehofer@gmail.com>
In-Reply-To: <20261224205552.40369-1-pepe.schlehofer@gmail.com>
References: <20261224205552.40369-1-pepe.schlehofer@gmail.com>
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

asm/barrier.h uses LWSYNC, but it does not include asm/synch.h, which
defines it. Before barrier.h was split off, asm/system.h got that header
through linux/kernel.h. When linux/list.h is included before
asm/synch.h, list_empty_careful() passes the word LWSYNC to the
assembler.

GNU as takes it as the name of an instruction, and for e500 it turns it
into sync, so this works with GCC. The LLVM assembler makes a real lwsync
of it. The e500v1 and e500v2 cores do not have that instruction, and a
kernel built with clang stops early in the boot on a P2020:

  Oops: Exception in kernel mode, sig: 4 [#1]

The instruction is in finish_swait(). QEMU executes lwsync on these
cores, so the crash does not show there.

With GCC, e500v1 and e500v2 still get a sync in these places, now with an
entry in the table of lwsync fixups like the other barriers. Other 32-bit
kernels now use the same instruction here as in their other barriers.

Fixes: ae3a197e3d0b ("Disintegrate asm/system.h for PowerPC")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 arch/powerpc/include/asm/barrier.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/powerpc/include/asm/barrier.h b/arch/powerpc/include/asm/barrier.h
index 9d2f612cf..ec9a3719f 100644
--- a/arch/powerpc/include/asm/barrier.h
+++ b/arch/powerpc/include/asm/barrier.h
@@ -9,6 +9,7 @@
 
 #ifndef __ASSEMBLER__
 #include <asm/ppc-opcode.h>
+#include <asm/synch.h>
 #endif
 
 /*
-- 
2.54.0 (Apple Git-157)

