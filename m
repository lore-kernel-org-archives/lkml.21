Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321202;
	b=fAGT2wT37NhTVNp4aXYeGGsP2ZTDjnuuaYqz+1bVxgSx9bPVyp6tmuLxsKzsRY/cMTem
	 nnjMUfDyRYjIncINScnTOQDEE+64yz22npnFZmG7mTVajU8/ATKB28I2Mt5EKCyJH29vH
	 i+t2O0M+vOMA3H3HncnaasPv8WemCOkZ6QfL2+GD5dp2dVokSNOijMValOWs2C7u8OrRl
	 V+vVejKUreZrOvVKKLbX4YVz9f9x5lV362JM4+XARpN9gbmledYeRiNQUyqSVoBXXzCB/
	 IuPqS5M8kg3GLgQKDsz0czYi1vmTe/nxqjvNgPmfZRNv/uhaB8tQ0VFv2doVzC1UMLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321202;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-Scanned-By;
	bh=z21IAGP80t/JbuqA1axYbSGSWIsqXMdPek567TyLfpE=;
	b=AjU99i22dSbEjDuviIyWlG8xC1370ZriCPXvG61fdaLkyDMxOsQ69i+ewsCueen1eOyG
	 aZfZFTVTdY4sN4uoJowVtrsvf3XUPJMog4VnnHSmGrO+EaJXrbp5G9ZLzXhtnJo4t12Bz
	 eOvBKTXdFwy2kGOK5XrSzLxHaQ8HywS+CsvZkPE5VumOGXxwyy//znPFAhiQJIo4CDqPd
	 g1CZcwFdzMQAonLIWISvX75b2gzU7AAFG45AaJk6iO7/AxKl5CbVBm93NQw5XKFC3CmEI
	 zE9c9EKomtXqjKdR7yMzzxlKS1PC5utOaoiwpJozYgrAzHNdH1HaM1zlLDvNqsz+rfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=J8wKv0ot;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C9CE606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:53:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C9CE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=J8wKv0ot
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797321200;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=z21IAGP80t/JbuqA1axYbSGSWIsqXMdPek567TyLfpE=;
	b=J8wKv0otWIwtNrx/uFrEPx6Ge4lW+XvUTkghQuNhVkZARzeKJRr2E+di/GO+TsYLZT316K
	T/s9EJiAWxudc5Teiigg2hp9WFskt1RzFTpr9LMo59UQkM7TMbiNuTwL8MNW1Lktg+3VtC
	zX5wB8GAiFIExxty3UGpq3dSTQUJGxI=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-621-VweYzMRVOPiJR2x304vYfQ-1; Tue,
 15 Dec 2026 07:53:16 +0000
X-MC-Unique: VweYzMRVOPiJR2x304vYfQ-1
X-Mimecast-MFC-AGG-ID: VweYzMRVOPiJR2x304vYfQ_1797321195
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id DD01A1800354;
	Tue, 15 Dec 2026 07:53:14 +0000 (UTC)
Received: from thuth-p1g4.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id EC4141800286;
	Tue, 15 Dec 2026 07:53:12 +0000 (UTC)
From: Thomas Huth <thuth@redhat.com>
To: Magnus Lindholm <linmag7@gmail.com>
Cc: Richard Henderson <richard.henderson@linaro.org>,
	Matt Turner <mattst88@gmail.com>,
	linux-alpha@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Arnd Bergmann <arnd@arndb.de>
Subject: [PATCH] alpha: Replace __ASSEMBLY__ with __ASSEMBLER__ in the linkage.h header file
Date: Tue, 15 Dec 2026 08:53:11 +0100
Message-ID: <20261215075311.69404-1-thuth@redhat.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111

While the GCC and Clang compilers already define __ASSEMBLER__
automatically when compiling assembly code, __ASSEMBLY__ is a
macro that only gets defined by the Makefiles in the kernel.
This can be very confusing when switching between userspace
and kernelspace coding, or when dealing with uapi headers that
rather should use __ASSEMBLER__ instead. There are currently
some efforts going on to standardize on the __ASSEMBLER__ macro
that is provided by the compilers, thus let's use this macro
in the linkage.h header, too.

Signed-off-by: Thomas Huth <thuth@redhat.com>
---
 This is a fix for the patch "alpha: Use symbol assignment in SYM_END"
 that can currently be found in linux-next. Feel free to squash it into
 that patch if that's more convenient.

 arch/alpha/include/asm/linkage.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/alpha/include/asm/linkage.h b/arch/alpha/include/asm/linkage.h
index a3f0302c92d00..275de8ac693bb 100644
--- a/arch/alpha/include/asm/linkage.h
+++ b/arch/alpha/include/asm/linkage.h
@@ -6,7 +6,7 @@
 #define SYSCALL_ALIAS(alias, name)					\
 	asm ( #alias " = " #name "\n\t.globl " #alias)
 
-#ifdef __ASSEMBLY__
+#ifdef __ASSEMBLER__
 /* Alpha uses .set for assembler options, not symbol assignments. */
 #define SYM_END(name, sym_type)				\
 	.type name sym_type ASM_NL			\
-- 
2.56.1

