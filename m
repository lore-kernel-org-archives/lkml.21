Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797319980;
	b=0CgAvh8sr+uJkI0hURipI6r0Ergywix3Kr3OaUSVnQ9kHmt2jXHvoDOH4pU92K+s28FV
	 0q8y6azMeNlmoHBX99zxElspxVwrv2FBYMY4XowAP0ovGzY30jhKNAcW1rZ8+BA37jEfQ
	 ZwGrwFjgbGq5/F7zrV34hPHIFr6SJcnSnfmKwKYHchxCzyojsNaLU206o2FFg1ZWiGPj4
	 7rrQ+NqfHvNF78doYm3OvI0gIcoNcmRclTAZIERoF9whje0H3T/8jWAK0q9+rQJxvcQjT
	 9W6gv1iBVrpE9wdG1vq0o4uOzsn1Luf15IGpUiQXJmFrWHNf892hhGGp2UrHeXOW1wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797319980;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-Scanned-By;
	bh=d+HbYZ/rvxQXJFhtp8Zqnv6MZx+jbSezhsNCQ6Pv8Sk=;
	b=nsMGQDjZdw5GgZStXT+fRK0OXGqfUwi7s/dvwFxixCIv5BznN8HMAHibgXXMCC3N+Cow
	 Ej9QE9PaWvH5c81xiLhFMvjKYhChuI0sFkIbcFuZNuz/cE99EOUELYwMc26OWebcV0BcI
	 SSqDCnamVAqpmUFNIU70v9PKPaTliHjae/XBDGx5gFzPqCVOnFWIj0qgi+3EXVB0pKUBM
	 w+7UW/14tA9azJN/hs9nLbSyDKQPZSlhU/UxNNAEtENG5sgKb4h9F/IljoXSquYgN1fhs
	 YwkASGmcGyFgK08WhkIyAEbyOr3CJPMaFD1R3iudZR1d9fSXWa8IzpTpQnmnK93yq4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BLHaMhcg;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42A05606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:33:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42A05606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BLHaMhcg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797319979;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=d+HbYZ/rvxQXJFhtp8Zqnv6MZx+jbSezhsNCQ6Pv8Sk=;
	b=BLHaMhcgPh6aYgo08HE7mZbL4WbfZZCnv/cIretDKqJklG5jQKGAwK8PYv7e30+jAe4/cE
	WcNshIJsHJNS5Vajn9huwXg2rG35DWtLr2V+IymcLuBdA9f4m4mZjs9wa/rWVz5UaI5oRf
	+iWtQul8p+Kmi8P/tIR5LYRMJ0ADI9E=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-627-sOq5wo4PMfKD5lMZXPgNcQ-1; Tue,
 15 Dec 2026 07:32:55 +0000
X-MC-Unique: sOq5wo4PMfKD5lMZXPgNcQ-1
X-Mimecast-MFC-AGG-ID: sOq5wo4PMfKD5lMZXPgNcQ_1797319974
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 7D135195608C;
	Tue, 15 Dec 2026 07:32:53 +0000 (UTC)
Received: from thuth-p1g4.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 68DC718004F5;
	Tue, 15 Dec 2026 07:32:51 +0000 (UTC)
From: Thomas Huth <thuth@redhat.com>
To: Geert Uytterhoeven <geert@linux-m68k.org>
Cc: linux-m68k@lists.linux-m68k.org,
	Daniel Palmer <daniel@0x0f.com>,
	linux-kernel@vger.kernel.org,
	Arnd Bergmann <arnd@arndb.de>
Subject: [PATCH] m68k: Replace __ASSEMBLY__ with __ASSEMBLER__ in the m68060.h header file
Date: Tue, 15 Dec 2026 08:32:49 +0100
Message-ID: <20261215073249.53046-1-thuth@redhat.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93

While the GCC and Clang compilers already define __ASSEMBLER__
automatically when compiling assembly code, __ASSEMBLY__ is a
macro that only gets defined by the Makefiles in the kernel.
This can be very confusing when switching between userspace
and kernelspace coding, or when dealing with uapi headers that
rather should use __ASSEMBLER__ instead. So there are currently
some efforts going on to standardize on the __ASSEMBLER__ macro
that is provided by the compilers, thus let's use this macro
in the m68060.h header, too.

Signed-off-by: Thomas Huth <thuth@redhat.com>
---
 This fixes the "m68k: Add helpers to read and write the 68060's PCR"
 patch that is currently in linux-next. Feel free to squash it there
 instead of picking up this patch separately if that's more convenient.

 arch/m68k/include/asm/m68060.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/m68k/include/asm/m68060.h b/arch/m68k/include/asm/m68060.h
index 2e87c33c54712..b96a4cd06445a 100644
--- a/arch/m68k/include/asm/m68060.h
+++ b/arch/m68k/include/asm/m68060.h
@@ -14,7 +14,7 @@
 #define M68060_PCR_DFP		BIT(1)		/* disable the FPU */
 #define M68060_PCR_ESS		BIT(0)		/* enable superscalar dispatch */
 
-#ifndef __ASSEMBLY__
+#ifndef __ASSEMBLER__
 
 #include <linux/types.h>
 
@@ -31,6 +31,6 @@ static inline void m68060_set_pcr(u32 pcr)
 	asm volatile (".chip 68060; movec %0,%%pcr; .chip 68k" : : "d" (pcr));
 }
 
-#endif /* __ASSEMBLY__ */
+#endif /* __ASSEMBLER__ */
 
 #endif /* _ASM_M68K_M68060_H */
-- 
2.56.1

