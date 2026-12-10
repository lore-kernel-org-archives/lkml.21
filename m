Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910875;
	b=BzbLS4v3ZQkgdhh9j2Ggb3qjUP2OU9qedpIwUwNyd09hLLk4UgbrEYrrcm5KADXxfbHP
	 m3RFBXB2aUpHSYfeSIBIw3X19quoxE9L/FR4km8nbAwZ5otooqIcEyzdjk7c1adCY51l4
	 Z3EsAzxhs7aLb+jzb2zc49wq+nEFxqvjdGnIm4ORliMr8lghTmlRa9bVv1Q56b2ibpsLK
	 zbLSD8w3kispL3n75VhRPO5W4qR/XTvsqFy+aAuhLV1r3SK/c3UuetkwWkVir4s/vtt8M
	 CLxCJwp1H5eIJIfLrJo5w76D+wxeHD/jXSlJcvBUtbLJIOE8F96QVP+9l4V1S1iv1Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910875;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=i6dfOi2PLe8Jy6Wha4V6fGSLgxa/TpdpaNeJpTkEN/c=;
	b=UMaI1GeGSjAdOtH34J4RgCbi6QulQklHVhKzrdBD7p8xYE/33CVu6bcdhTOgsVNnNt0x
	 cGwF+YsY6fLvH5memG7vzwYZFxSGZOnZW4aaHp9oUBwO3Aecij6fN7LTu5MDYoPYTL2Oz
	 91/UoK8rHEUm3Ywudx637jB16xmIT8FTbO3gcgCYrUXktudOBX0KZt6QPj07QwVLQvrmz
	 A57ZiWBUuVgXt96mzOUga8TAgk2W0XDtA85R8rdBd+OXn9hE7Z4WTn1hHRzH2sBNXTQks
	 r8xiqgn4m6oXYI0jfHqI8UHVaLoJd3xNmFUo0oDHSqz6pLqcscw2bSbibSxzrq7bK6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mUL2p7CH;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 830BA606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:54:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 830BA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mUL2p7CH
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso444892f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 05:54:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796910874; x=1797515674; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i6dfOi2PLe8Jy6Wha4V6fGSLgxa/TpdpaNeJpTkEN/c=;
        b=mUL2p7CHdlH1R6mA91W0AXR9LVrV8JSebvcYlbsFZ7Zu7ActJYp3otokuRG55GhlVD
         AacWFpzQHXJBwJsdKWCa9TG+YV7T67UnX/waQQgI9A66zkeOASRh7udVZrbWhuKNIHwJ
         KOIIvqC6WywUoA5A2NRv9kwT1A4ueUhUT4Jg7QvcEhirbhu5UAtAb8zM7LbbMx1j7qQK
         5e4X1e+SlDH8iTPCjzGEf+oeZ6m4UWrBEuh+SJyablKyvkO/ro+iO0O10yLoyGOnOCFv
         IsdRawtfA6k4wnnvfy2trjQ5b+1ftYkE9TOtyMiaeUOSdgoluX1ncKm2LvXd1h+OMsUU
         BvZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796910874; x=1797515674;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i6dfOi2PLe8Jy6Wha4V6fGSLgxa/TpdpaNeJpTkEN/c=;
        b=eOxPKtCpIbmUebreI51RcMeeOi9AGYmBmZrST9MBglh/c+yRDBoci0gDQmwfIiRMal
         u/7sMOKAc/Q97GgOGHn2gfPSgaaAsWs+gyZ8/Mx22h3L6Vq8qMGr2Ej2eoMzLWyUxZ0I
         Eh89Xx3vOYxZODgU/KWAoRFzCNMi6jj+Oak+ZqkOzyFxHwif+h73ZLgOyr6bPZPyPs3J
         B5Z4pnEteXXit6jDwHh6uB8PvcVfmXL94Rhmtkngg2mDCPXYe1cV/iTPSyPf5W2Erq+7
         qfmPpype5++U03kUxCEuhjmk3UrsaT7wK1P6GldILQ5b0rDkDdgOyKFouqvrCRT4qRkk
         hG2Q==
X-Forwarded-Encrypted: i=1; AL+hErHZLSW/6T1jNnitB8Q9yTEvSP8wmgMq6RS7E5+86uzFygL5hDWtk7cdsnuAryCgOVDfRxRPL8OyKMaUtLU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLWMQw7z3S0je56+v7AdpOaASdOjV9wYhOMGQppSlVdNzZSdTp
	xkZiLPUVkxoqmOtnSBrMSlS9/aYRJDdVhebVixb7PvSA2MhBdB/BkRjH
X-Gm-Gg: AZFdTZeKXKhjSDDlIkkhsjEPfCYOBdK4K4jElny5OH1m6G50PcLlIBa8BxsPNI3JIQd
	ZiwCgT3b3X9reNpB2VoiKodmhiSSHyHunBMS2eotKvjBwfyPxC3rkM/KoZV0QLlJkq1U5KjJjtv
	5n9zb1JsX7BtNmL/JVNUqMBU1dkYRJbcsPkYo1QjvL9s5t4VRwFnMYmJGlsZ2HgcCPu9tDBANHo
	wx265hlFSDG5XsEnUYoYXnbi0QGcvT8ZBUcqggALz37vv0IQQRj6G+cvbh7C5ybiavo60hYnnrg
	jGz8e6dG3XH5eTMF4vdYVV9R8pt7ZPDTLyiK+Ss/esqDcj7FY64B+Qd4iY8W2iKsi+LK8jNsbC2
	VSx/c1il6/Ga1YQC/ptik9/p3I0LujF/YvHvtzFh2qUsCSF5vddvGG1VZiFMHgyJcYazLPS/7MC
	8nb6neSbIkCB4J4AQfm/IQfW9Y9ymdRztd4cHKSdJC8RUK1xGRwdFmY4XL+Ra4x2WF6BRdWgUcj
	xFxAHieMkeYsYuO4t2Amf+351NiMWb3uxRJ88XTps9m2l1C0RCvYc4GHYHrDz54sv/n0nT2HKnu
	gIktes6yATXM47mDs/TmXjGx/puSwAM0oZdcXCtj3v2rq/ZqH6997fmSLgpHaIvVeyk3vVlYV5q
	oF23wM3oWiJBO7FY=
X-Received: by 2002:a05:6000:40c8:b0:498:1a65:50ce with SMTP id ffacd0b85a97d-4e0466ffd73mr11135593f8f.22.1796910873818;
        Thu, 10 Dec 2026 05:54:33 -0800 (PST)
Received: from nixos-office (bl22-190-205.dsl.telepac.pt. [2.83.190.205])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be5af2sm10690925f8f.18.2026.12.10.05.54.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:54:33 -0800 (PST)
Sender: Julian Braha <julian.braha@gmail.com>
From: Julian Braha <julianbraha@gmail.com>
To: maddy@linux.ibm.com
Cc: mpe@ellerman.id.au,
	npiggin@gmail.com,
	chleroy@kernel.org,
	ritesh.list@gmail.com,
	sshegde@linux.ibm.com,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Julian Braha <julianbraha@gmail.com>
Subject: [PATCH] powerpc/math-emu: cleanup dead udivmodti4.c
Date: Thu, 10 Dec 2026 13:54:29 +0000
Message-ID: <20261210135429.575497-1-julianbraha@gmail.com>
X-Mailer: git-send-email 2.56.1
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

udivmodti4.c has been dead code since:
commit d2b194ed8208 ("powerpc/math-emu: Use kernel generic math-emu code")

That commit removed the only caller of _fp_udivmodti4(), which was in
arch/powerpc/math-emu/op-2.h.

Without any Makefile or includes for this file, it is completely dead.
Let's remove it.

Signed-off-by: Julian Braha <julianbraha@gmail.com>
---
 arch/powerpc/math-emu/udivmodti4.c | 192 -----------------------------
 1 file changed, 192 deletions(-)
 delete mode 100644 arch/powerpc/math-emu/udivmodti4.c

diff --git a/arch/powerpc/math-emu/udivmodti4.c b/arch/powerpc/math-emu/udivmodti4.c
deleted file mode 100644
index 1e52633dcbb7..000000000000
--- a/arch/powerpc/math-emu/udivmodti4.c
+++ /dev/null
@@ -1,192 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0
-/* This has so very few changes over libgcc2's __udivmoddi4 it isn't funny.  */
-
-#include <math-emu/soft-fp.h>
-
-#undef count_leading_zeros
-#define count_leading_zeros  __FP_CLZ
-
-void
-_fp_udivmodti4(_FP_W_TYPE q[2], _FP_W_TYPE r[2],
-	       _FP_W_TYPE n1, _FP_W_TYPE n0,
-	       _FP_W_TYPE d1, _FP_W_TYPE d0)
-{
-  _FP_W_TYPE q0, q1, r0, r1;
-  _FP_I_TYPE b, bm;
-
-  if (d1 == 0)
-    {
-#if !UDIV_NEEDS_NORMALIZATION
-      if (d0 > n1)
-	{
-	  /* 0q = nn / 0D */
-
-	  udiv_qrnnd (q0, n0, n1, n0, d0);
-	  q1 = 0;
-
-	  /* Remainder in n0.  */
-	}
-      else
-	{
-	  /* qq = NN / 0d */
-
-	  if (d0 == 0)
-	    d0 = 1 / d0;	/* Divide intentionally by zero.  */
-
-	  udiv_qrnnd (q1, n1, 0, n1, d0);
-	  udiv_qrnnd (q0, n0, n1, n0, d0);
-
-	  /* Remainder in n0.  */
-	}
-
-      r0 = n0;
-      r1 = 0;
-
-#else /* UDIV_NEEDS_NORMALIZATION */
-
-      if (d0 > n1)
-	{
-	  /* 0q = nn / 0D */
-
-	  count_leading_zeros (bm, d0);
-
-	  if (bm != 0)
-	    {
-	      /* Normalize, i.e. make the most significant bit of the
-		 denominator set.  */
-
-	      d0 = d0 << bm;
-	      n1 = (n1 << bm) | (n0 >> (_FP_W_TYPE_SIZE - bm));
-	      n0 = n0 << bm;
-	    }
-
-	  udiv_qrnnd (q0, n0, n1, n0, d0);
-	  q1 = 0;
-
-	  /* Remainder in n0 >> bm.  */
-	}
-      else
-	{
-	  /* qq = NN / 0d */
-
-	  if (d0 == 0)
-	    d0 = 1 / d0;	/* Divide intentionally by zero.  */
-
-	  count_leading_zeros (bm, d0);
-
-	  if (bm == 0)
-	    {
-	      /* From (n1 >= d0) /\ (the most significant bit of d0 is set),
-		 conclude (the most significant bit of n1 is set) /\ (the
-		 leading quotient digit q1 = 1).
-
-		 This special case is necessary, not an optimization.
-		 (Shifts counts of SI_TYPE_SIZE are undefined.)  */
-
-	      n1 -= d0;
-	      q1 = 1;
-	    }
-	  else
-	    {
-	      _FP_W_TYPE n2;
-
-	      /* Normalize.  */
-
-	      b = _FP_W_TYPE_SIZE - bm;
-
-	      d0 = d0 << bm;
-	      n2 = n1 >> b;
-	      n1 = (n1 << bm) | (n0 >> b);
-	      n0 = n0 << bm;
-
-	      udiv_qrnnd (q1, n1, n2, n1, d0);
-	    }
-
-	  /* n1 != d0...  */
-
-	  udiv_qrnnd (q0, n0, n1, n0, d0);
-
-	  /* Remainder in n0 >> bm.  */
-	}
-
-      r0 = n0 >> bm;
-      r1 = 0;
-#endif /* UDIV_NEEDS_NORMALIZATION */
-    }
-  else
-    {
-      if (d1 > n1)
-	{
-	  /* 00 = nn / DD */
-
-	  q0 = 0;
-	  q1 = 0;
-
-	  /* Remainder in n1n0.  */
-	  r0 = n0;
-	  r1 = n1;
-	}
-      else
-	{
-	  /* 0q = NN / dd */
-
-	  count_leading_zeros (bm, d1);
-	  if (bm == 0)
-	    {
-	      /* From (n1 >= d1) /\ (the most significant bit of d1 is set),
-		 conclude (the most significant bit of n1 is set) /\ (the
-		 quotient digit q0 = 0 or 1).
-
-		 This special case is necessary, not an optimization.  */
-
-	      /* The condition on the next line takes advantage of that
-		 n1 >= d1 (true due to program flow).  */
-	      if (n1 > d1 || n0 >= d0)
-		{
-		  q0 = 1;
-		  sub_ddmmss (n1, n0, n1, n0, d1, d0);
-		}
-	      else
-		q0 = 0;
-
-	      q1 = 0;
-
-	      r0 = n0;
-	      r1 = n1;
-	    }
-	  else
-	    {
-	      _FP_W_TYPE m1, m0, n2;
-
-	      /* Normalize.  */
-
-	      b = _FP_W_TYPE_SIZE - bm;
-
-	      d1 = (d1 << bm) | (d0 >> b);
-	      d0 = d0 << bm;
-	      n2 = n1 >> b;
-	      n1 = (n1 << bm) | (n0 >> b);
-	      n0 = n0 << bm;
-
-	      udiv_qrnnd (q0, n1, n2, n1, d1);
-	      umul_ppmm (m1, m0, q0, d0);
-
-	      if (m1 > n1 || (m1 == n1 && m0 > n0))
-		{
-		  q0--;
-		  sub_ddmmss (m1, m0, m1, m0, d1, d0);
-		}
-
-	      q1 = 0;
-
-	      /* Remainder in (n1n0 - m1m0) >> bm.  */
-	      sub_ddmmss (n1, n0, n1, n0, m1, m0);
-	      r0 = (n1 << b) | (n0 >> bm);
-	      r1 = n1 >> bm;
-	    }
-	}
-    }
-
-  q[0] = q0; q[1] = q1;
-  r[0] = r0, r[1] = r1;
-}
-- 
2.56.1

