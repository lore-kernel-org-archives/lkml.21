Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=176.119.200.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796852369;
	b=ifd5scNrOjYkYtd90s8n6IGmFlRDA/b4kV3J36GdaTMgJHTGhPkAwQOaJ6aKEjbj2Mal
	 hJFo8QqOcW20IsQTfBLU1p3Jylk8TCIxC6BsONqwSfZHcZkbuTn4oYW7gtDxTdaR2ZY6J
	 s8ny1DSwwUQXaAO8qwt6iKjTVxSZ6+goSvsJTv5UeyvHF3RqzlBaf2d69xoAkF5BDuMcm
	 VXH05BzULKV1Q0CroAV1AQlPu35KIlyf5m6rkt0K40ifJlOew8+uXZvVNxE2cEU7uyqqy
	 WWo2Qnos4R979rJVADxNVVY0H8myVgRGSI31rn1m6Be8IR1EBiPDuIG59ZuBTyQej8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796852369;
	h=DMARC-Filter:DKIM-Signature:Date:Subject:In-Reply-To:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:From:To:Cc:Message-ID:
	 References:X-SimpleLogin-Type:X-SimpleLogin-EmailLog-ID:
	 X-SimpleLogin-Want-Signing;
	bh=br8QxVcrpDH3XPMCKcEpYuLYbYMEe7Jv6IN1MsI/IkE=;
	b=FDJ9s9Bs69wInQK+lMF7iR8ZWE8angy7PB9ZEqTycRbAej0ezwwILMY6HOmlOjyXicAN
	 HwREIuRAeh31SYFtQ+unpVsD7iIb4+3Kyq3cBMEIGtYNagGq3haCP2MSiSC+IPwheJaq/
	 PWKe7Xx2PBNvmOXdoBHAGZedauqjxSGSWTUFMsD6LB4nN26ZicKjicQPt0uzgVCIzZamQ
	 NGM0pYE+ZVeK16REWDHNpKLAgUw+4GABWyhquoHdeinuxaYfynU16ygApKkogrqoqQDlc
	 SH9IuIgfmT5CmBXq8Qv7GzsozJnis/gjoGJZ9hZ07bmQLmkmrdE1CqXHMYHyqoD1jqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=8alias.com;
	spf=pass smtp.mailfrom=8alias.com;
	dkim=pass header.d=8alias.com header.i=@8alias.com header.a=rsa-sha256 header.s=dkim header.b="BHL2n/vA";
	arc=pass header.oldest-pass=0 smtp.remote-ip=176.119.200.168
Received: from mail-200168.simplelogin.co (mail-200168.simplelogin.co [176.119.200.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 963E2606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 21:39:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 963E2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=8alias.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8alias.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=8alias.com header.i=@8alias.com header.a=rsa-sha256 header.s=dkim header.b=BHL2n/vA
ARC-Seal: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626; t=1796852360;
	cv=none; b=kdLYNNOWux73k3NbrBH1Y6NOavojgxUXMaD1XihHOGwn/vz6OG5SE+JKOEhFt8v781RbuC4WmdiNXB09unmxIePsbOJjv1XThvm1vvWDRg72Rke5D3+CK4aaYLFJQnUODDV6yqL9YDnw1tgRUCp8GteLGUYUXPqhkIr48f+TNkcvc4/F3QukUMc93IAvM4bG2KZ+tycPI+4uNIWyYGtP/mv+smICAXlAXqoU2d5k6N+p/yHGSmMUAAbOjBAOjayFZPY01W4+harXpHN3mQtsMfGDAKwGgJeCotRNVRWNTWpn+s6zz2ZAY/tWNvTZ1fumDqytZOsmDmb/pix3vMxxiA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626;
	t=1796852360; c=relaxed/simple;
	bh=br8QxVcrpDH3XPMCKcEpYuLYbYMEe7Jv6IN1MsI/IkE=;
	h=Date:Subject:In-Reply-To:From:To:Cc:References; b=tq4chz8zlFaS2l8HcG+ICfAmcyOZDvilCJFUNfO+C/QJRNT12CbFavid+yuup4mdmhQae5XYUq3TITYix+B5UlqDg59Aev08Qw2micsoFjBcXAXtxR7cnqWhiB/ClbTczWvGGQKQuJ0yb15fmlsnpRz+Qcr3Z2P5tp+pMlJ15jq2/jwtriUbFMcbmRFoyCoEpi422DuHTn8K9UoTUDfaVF7XUWFCUTHLw9c/EWXuChZiqBIeI5R8dlfpf8jB0gjErqv1SClfmmTOmw55s72a9lEJIYFmYYGJtJ+Z0B+sxx4n5ZveF3zQlSIzdUOHpwwc8aF8zQKbyjP8X9uG0fjvVw==
ARC-Authentication-Results: i=1; mail.protonmail.ch
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=8alias.com; s=dkim;
	t=1796852360;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=br8QxVcrpDH3XPMCKcEpYuLYbYMEe7Jv6IN1MsI/IkE=;
	b=BHL2n/vAXaZuwon/6/hRiKgH7+mO9HWiwFvCi8N6wfn8dQQYMYt79hKvrc8lWB6GVhXxg/
	qM+3mOE0fASfasqJSfSw/TFS5O/if05vT11aTq03lDF9VW0JIn0doH00Pi6K4ExOLyOudQ
	u+kIboCMPWY88BKw6jwrMqF6bmgZ0LQ=
Date: Wed, 09 Dec 2026 21:39:14 +0000
Subject: [PATCH RESEND 6.12.y 1/2] x86/ioremap: Sign-extend PAGE_MASK when
 aligning the physical address
In-Reply-To: <179685226611.7.829265824136840032.1847888462@8alias.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
From: =?utf-8?q?Radek_Marci=C5=88a?= <github.unusual340@8alias.com>
To: stable@vger.kernel.org
Cc: Thomas Gleixner <tglx@kernel.org>,Ingo Molnar <mingo@redhat.com>,Borislav
 Petkov <bp@alien8.de>,Dave Hansen
 <dave.hansen@linux.intel.com>,x86@kernel.org,Andrew Morton
 <akpm@linux-foundation.org>,David Hildenbrand
 <david@kernel.org>,linux-mm@kvack.org,Arnd Bergmann <arnd@arndb.de>,Michael
 Kelley <mhkelley58@gmail.com>,linux-kernel@vger.kernel.org
Message-ID: <179685235968.7.2957432771086903781.1847891231@8alias.com>
References: <179685226611.7.829265824136840032.1847888462@8alias.com>
X-SimpleLogin-Type: Reply
X-SimpleLogin-EmailLog-ID: 1847891267
X-SimpleLogin-Want-Signing: yes

From: Radek Marci=C5=88a <github.unusual340@8alias.com>

[ Stable-only fix: mainline is not affected since v6.13, see below. ]

On x86-32 with PAE, resource_size_t is 64-bit but PAGE_MASK is an
unsigned long, so in __ioremap_caller()

=09phys_addr &=3D PAGE_MASK;

clears bits 32-63 and ioremap() of anything above 4 GiB maps the alias
at the low 32 bits instead. The RAM check runs earlier on the original
address, so the alias is mapped even when it is system RAM, and the
caller's MMIO writes land there.

Commit ffa71f33a820 ("x86, ioremap: Fix incorrect physical address
handling in PAE mode") fixed this by masking with PHYSICAL_PAGE_MASK,
which casts PAGE_MASK to signed long. Commit 4dbd6a3e90e0 ("x86/ioremap:
Fix page aligned size calculation in __ioremap_caller()") reintroduced
the plain PAGE_MASK to compute the size before the high bits are masked
off. Cast it the same way here.

Mainline lost the bug when commit efe8419ae78d ("vdso: Introduce
vdso/page.h") and commit d4a65302dd84 ("vdso: Change PAGE_MASK to
signed on all 32-bit architectures") made PAGE_MASK signed on 32-bit.
Those rework PAGE_MASK for every architecture, so they are not
backported.

Fixes: 4dbd6a3e90e0 ("x86/ioremap: Fix page aligned size calculation in __i=
oremap_caller()")
Assisted-by: LLM
Signed-off-by: Radek Marci=C5=88a <github.unusual340@8alias.com>
---
 arch/x86/mm/ioremap.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/mm/ioremap.c b/arch/x86/mm/ioremap.c
index 8d29163568a7..14529884671e 100644
--- a/arch/x86/mm/ioremap.c
+++ b/arch/x86/mm/ioremap.c
@@ -223,7 +223,7 @@ __ioremap_caller(resource_size_t phys_addr, unsigned lo=
ng size,
 =09 * Mappings have to be page-aligned
 =09 */
 =09offset =3D phys_addr & ~PAGE_MASK;
-=09phys_addr &=3D PAGE_MASK;
+=09phys_addr &=3D (signed long)PAGE_MASK;
 =09size =3D PAGE_ALIGN(last_addr+1) - phys_addr;
=20
 =09/*
--=20
2.56.1



