Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798151833;
	b=fI23wmcFHf1QRNtIjaN0YKDrQKWuykkTp9UYr6Q1J34KuMAuwMJfSK3CkTFQgQ4M/HSr
	 fy4ET2SecUeFTPH+NvOGLObkRUFOSCb/qEytaK+PPKlzlxQJw6y3FD756Wc8DMAgWDtwR
	 qHlcQILlscKoLcmOmQB6uHg4qtkU0+vUG6K+5YdP0rzLgcFYacMVAms1+uLBHNDdkQgi6
	 6NMOP8vGC6+fuV3GzrUk6wooMqv04PeiU2RBZEPCNfFRpn2TPUhkuFyRG8mZX2oPiIMZN
	 T/ije1KaP6+1h3P4LyaUYziVreB3cxS2jTLtTsHYThUrjm7ZkfAUytnrTaXjY+G8r3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798151833;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=OV51jT6Fm3BoiVHNnnoHmGcDRtrIv+ZuaLD88OGWoek=;
	b=DnlR1HW66VIxbNSXyBCaahrPTkBETD7Lk63pdLNmArkxKB2NxoM/Ct5WE+dn8Why4XeU
	 Tmwh6dNR4z6DKPhTzzqwSszrVJCCGAe9TmP4aKaYdzyuXe8+pPa7GQTjpPNlfbxwR9TQv
	 Kn9JCu6TtCawsvt1hhnA2wtLTiqEjaH7cNGMWGY+JExVthppgc2ArfttKfvfUB1dWoHu7
	 BH0XTSsVkwlyCuz8rTzH6gwrBozJDAKh2XNf+iwRO+GXhx9XmXtUNXlHyIJ5/YrDoyoU/
	 rhtyyf+FY4zsu2/C851trD224okVk2CSSao0NzAFnN4w8t0XGta3f97QWQcAiVSJW5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iJeCqzPa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68698606A680
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 22:37:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iJeCqzPa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 689341F000E8;
	Thu, 24 Dec 2026 22:37:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798151833;
	bh=OV51jT6Fm3BoiVHNnnoHmGcDRtrIv+ZuaLD88OGWoek=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iJeCqzPaHFYWF8vsF0iWPTsxuZZ8zYInjLpMdRCX7fAUA3ap9BXVQBAqtkJdpvVqR
	 12Vdicb0jZ5zumIK21pR64+Zp7nPlIJto6IS86Ctp4lU+3ZjQPW1XMbAThJMQ6vdz7
	 stDKKCQwl+OYCYBnwAxViGIr2IfC8emHWq2KLbcMUUvG+s6pJE9IcyUHCVAfW/m+XX
	 ku/oh3S1ZoeE8Qq99g76PyctbvH4ItP9893WPZYKNt4pp+KDxrrFiLxwZTbG1I7uHl
	 V5O+Ff/SaQ9DmFqiGDzeVi1GcSkEmqZLMzu6areqI1TgnHxzC3QMAT4bzlbj3ledmH
	 kvS8j+Z/90rUA==
From: Pasha Tatashin <tatashin@kernel.org>
To: bp@alien8.de,
	dave.hansen@linux.intel.com,
	mingo@redhat.com,
	tglx@kernel.org,
	x86@kernel.org
Cc: baoquan.he@linux.dev,
	dave.jiang@intel.com,
	hpa@zytor.com,
	jschoenh@amazon.de,
	linux-kernel@vger.kernel.org
Subject: [PATCH v1 4/4] x86/boot: Exclude memmap type conversions from physical KASLR
Date: Thu, 24 Dec 2026 17:37:06 -0500
Message-ID: <20261224223706.861134-5-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261224223706.861134-1-tatashin@kernel.org>
References: <20261224223706.861134-1-tatashin@kernel.org>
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

The E820 percent operator can remove RAM or convert it to another
type. For example, memmap=2G%1G-1+2 converts RAM between 1 GiB and
3 GiB to reserved memory. The decompressor treats the length as a
2 GiB memory limit instead, leaving the first GiB of the converted
range available for kernel placement.

Avoid the entire affected interval rather than replaying E820 type
changes in the decompressor. Clip exclusions to the placement limit
before computing their ends so that adding the length or aligning
the result cannot wrap to zero.

Fixes: ef61f8a340fd ("x86/boot/e820: Implement a range manipulation operator")
Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 arch/x86/boot/compressed/kaslr.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/x86/boot/compressed/kaslr.c b/arch/x86/boot/compressed/kaslr.c
index c12d57143f5b..f6f1b3c7e52d 100644
--- a/arch/x86/boot/compressed/kaslr.c
+++ b/arch/x86/boot/compressed/kaslr.c
@@ -135,10 +135,14 @@ parse_memmap(char *p, u64 *start, u64 *size)
 		return -EINVAL;
 
 	switch (*p) {
+	/* A type conversion can remove RAM. Avoid the whole range. */
+	case '%':
 	case '#':
 	case '$':
 	case '!':
 		*start = memparse(p + 1, &p);
+		/* Keep the exclusive end and its subsequent alignment in range. */
+		*size = *start < mem_limit ? min(*size, mem_limit - *start) : 0;
 		return 0;
 	case '@':
 		/*
