Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375890;
	b=kBMjns2aS+aYGgAiyT95vSJeAuXTi4yYNDxH3AG1ghxmHqnlDuPKbTzMWBbsU98RrFWe
	 PN53JAntojnaYI5Zh7Ma7cJSmG7IjnFFw00rgb4MI1kZzjUXJ2jQxJegQ+Zxm+4uoRxd4
	 DH7UOtkTGdCGRjHKkG3tVmnl5JqUjPA3FV1JKXQno1l0o5/A7BtVWJmmaX8oECNl0Ucvc
	 VZ9FpytMyv51xLJ5fwu+7abh7KLFZSqWz/WnvVQOe75NnO8074HXruUoM5DVc3O/dO967
	 Z7JvdA4ThD4Xmw0/2TYpBvauuSOeiMI18eo4hBI6zC48fxa3KjCafch3LhniEyoJImQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375890;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=lhifwFMGb2Y9b67PgG4Gg9bOwekDEsxgw292kW21khs=;
	b=3Xq5xEW42fWH9YoN5KPUa8orYB6z2Vr994aFihbgW3rE9jMuisxMXQCO9p0YxRkPrur0
	 DOCP7ro76Wkh7cC7T/CdgPaknqL6dWKPQOcEwA/l0tM9/9AYlbk74xmWtC4ABr4sKWpTL
	 En/tK9TlZEnCUKakYTX6095g0bvy03yj3y4BzgDsRL2ZIOQEWtcIYre8hJbHB1V6qUhjF
	 8oNr97ZehlV2G6DGo8dl8U365KwfH/e0ysyEVX0qh6IR7usMJp8BeRQkTCelyODn4dsMA
	 tzXMtrxu6ON/q3bod7lFvzJ4NgtL9yrSSBIwEHEC8AMAHJ+h6OWRqEu5EbYdcWrLhOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K9zf2ARX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16A3E606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:04:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K9zf2ARX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EFDEF1F00936;
	Tue, 15 Dec 2026 23:04:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797375889;
	bh=lhifwFMGb2Y9b67PgG4Gg9bOwekDEsxgw292kW21khs=;
	h=From:To:Cc:Subject:Date;
	b=K9zf2ARX44xqGrPJDq2dEirceINSpJFbBVXQxRsdcsNwqOCU1lxLwNbdXeRGqGv92
	 JM2rMKtnQmaHg36y1SNXmYDFz7AkSQx+yPnmbWQec7Dl9Rv25ygUkFPt6RIogSGfPZ
	 hJ7+inlN2oUeIROOZodmmQoAs3UQzCSt1FypRWwHdAjeDYMfSftN1t9EF4MGb50Qcb
	 qiVISlwzhZNP2+H1CM4L4RQHZup7PikNiT6Gt5qRnN+MQJyjpTyqEAelKe9DJLRg9q
	 HR+cQhCDCnJbcJFlb4uVIU9Gg3JKr+ZtmQcxeTFzDZ5E2CA8r4YuEbAIbBE/9m79qi
	 AE52Re69Lyh1Q==
From: Helge Deller <deller@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: deller@gmx.de
Subject: [PATCH 0/6] Drop architecture-specific msgbuf.h header files
Date: Wed, 16 Dec 2026 00:04:40 +0100
Message-ID: <20261215230446.22864-1-deller@kernel.org>
X-Mailer: git-send-email 2.54.0
Content-Type: text/plain; charset="utf-8"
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

From: Helge Deller <deller@gmx.de>

The msgbuf.h header file holds the msqid64_ds struct.
Fix the generic header to support 32-bit big endian architectures
which then allows to drop the architecture-specifc headers.

Helge Deller (6):
  uapi: Fix struct msqid64_ds for big-endian architectures
  parisc: Use generic uapi/asm/msgbuf.h header file
  xtensa: Use generic uapi/asm/msgbuf.h header file
  sparc: Use generic uapi/asm/msgbuf.h header file
  powerpc: Use generic uapi/asm/msgbuf.h header file
  mips: Use generic uapi/asm/msgbuf.h header file

 arch/mips/include/uapi/asm/msgbuf.h    | 68 --------------------------
 arch/parisc/include/uapi/asm/msgbuf.h  | 40 ---------------
 arch/powerpc/include/uapi/asm/msgbuf.h | 36 --------------
 arch/sparc/include/uapi/asm/msgbuf.h   | 37 --------------
 arch/xtensa/include/uapi/asm/msgbuf.h  | 50 -------------------
 include/uapi/asm-generic/msgbuf.h      | 15 ++++--
 6 files changed, 10 insertions(+), 236 deletions(-)
 delete mode 100644 arch/mips/include/uapi/asm/msgbuf.h
 delete mode 100644 arch/parisc/include/uapi/asm/msgbuf.h
 delete mode 100644 arch/powerpc/include/uapi/asm/msgbuf.h
 delete mode 100644 arch/sparc/include/uapi/asm/msgbuf.h
 delete mode 100644 arch/xtensa/include/uapi/asm/msgbuf.h

-- 
2.54.0

