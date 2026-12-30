Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798589686;
	b=YQKoauUE9cIKQwceHAmZsdewY0KXEH43bUFi34GKV8AhdDu7mDVh0y/iynbgYwyimtpl
	 N63jascA8flXHqeB3LFOXB83/17Okk0zhxvvbQMFATBTca1gpXvl3NqKtG1+WprbUsxOL
	 rRL7KLutQU9uoDpgta0PdcDcTUkgE7gpF42ewVkXN8pJOmfyTW1gizf0S9GoqV3sGLI0x
	 mF7Q59P/yRrWiid3wDTUGSTsKVkgHaOzYcNza5H1tZZpomYxh7Td6ORWA5fVimMTCI3wU
	 gf0LatmxmNla89Z18B7aTNI0TQMiTPGTg4rLWQzLnt2pobZCHBzroMgH7s53Ab0klOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798589686;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=YwpepmTkMVXi9sWWKDb4pvQEiDSdvqz62iMuot+p5CM=;
	b=bzDQKgiyGB4gA9JGGCrSWdK04uIOAkjS/f9p7c76CcHCCyed4xjuFPxQIkyAZFYj9eaQ
	 u36kFVc7WrvPULaiE7d/KinPCWZgYAU6Y5DY1pJt2k69GH7lxTODY4Hmc3kvj6P/6cSjF
	 bTnlHHNmxlEkSOKmn0N0egPd5za1daltLYAxqruvvLHeba1QoI78pEV7u8mZFiZBO/MYC
	 ruCBy5aBxlY2wL22bJhId1p6K7Q09KnqyblMq2G2VDV0hqLSGR0RcVAhHeBgxZ3BwOAx4
	 JDPdmG9HEIiU95KOxA4p6lwmdfGBv3Faqp+RtpRaGlZRGfq5a0PjuMxWn8Pcx7JhTgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=FbDvCogQ;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A548606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 00:14:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A548606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=FbDvCogQ
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 9A42140E04AA;
	Wed, 30 Dec 2026 00:14:36 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id B8XOr0JJRPXu; Wed, 30 Dec 2026 00:14:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1798589672; bh=YwpepmTkMVXi9sWWKDb4pvQEiDSdvqz62iMuot+p5CM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=FbDvCogQuM3FVYj54Qw405ey6UCbxKQZ05e1F8oYxww0sgiZDCUa6A914WYuaar4B
	 HBODlwFZQ3Tic+XIVDbfbdK6BGHD9x4WK8VB5KTzKlU+jAqmu/w5lWqPgUucC+NIrO
	 RiLuTfOnkpn66qzXhAOTAoRN1CoXTtDDTdXGXzDIkPLV54vjt/silULvcDTFnFnt01
	 XRpJpVusXQh0h7nUQGaRZX1ftouZHUWKsx5FPYUy7phd2eM4ExN5fjuQlgfYCDLbmi
	 UDtA6A+nj+ktNIZJB3Jyb7F6cZ10h4K2i6C1n71zkjS1JVI3XJ5e+wSlUL8Rq37xoI
	 Sh+z52rd1iRG4xHNX7CwE+uhSxsWm3tO/M8xqEIGIjbK5TWrF/CUFPjs4XEasVL+yh
	 XHqLt9hPtRiegWk33314ysX3KrtqaWnDWEamHbOELCxCTPeNy0laB9wYM8QPfa48hM
	 FOFbi2hrWwlIsx89kvIolY3G7hPWuGbSIPoFEpHM/86qNEtRljHQ/3Umfx1DRd8Ekb
	 V8Woez/E1UnbXU8/dtMgqrhiMHHskm0lpDEk2gK+lXkNhFZ/a34b8803r0KkPdPgon
	 6WGRK3VqDvC88OU2EoKTvn6QsyUNMlZidIhjcmKrN6LWndzSzAwEYRdC8Wb4r7HCgK
	 urnCYmjT6S3iVnM/pX4snpBQ=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id E211640E00C2;
	Wed, 30 Dec 2026 00:14:23 +0000 (UTC)
Date: Tue, 29 Dec 2026 16:14:20 -0800
From: Borislav Petkov <bp@alien8.de>
To: Erwan Velu <e.velu@criteo.com>
Cc: Erwan Velu <erwanaliasr1@gmail.com>, x86@kernel.org,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H . Peter Anvin" <hpa@zytor.com>, linux-kernel@vger.kernel.org
Subject: [PATCH] x86/microcode/AMD: Document the signature verif
 vulnerability handling
Message-ID: <20261230001420.GAazRM3LSs-NzNSUJK@fat_crate.local>
References: <20261125175203.1003294-1-e.velu@criteo.com>
 <20261126004429.GCaweA7XoIaa5k_ZBh@fat_crate.local>
 <CAL2JzuyqD-2Ka-D4hhURtn892tDvHacz2C6V7a-wFMxQkEe_qg@mail.gmail.com>
 <20261127013138.GAawjdekyHPeTYi5_C@fat_crate.local>
 <4b338256-e3e9-4be6-be0b-1c3284a0195e@criteo.com>
 <20261203234753.GIaxH_qS6JsxIIGCil@fat_crate.local>
 <ada89757-ab88-4753-a880-4e31b48797e5@criteo.com>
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
Content-Disposition: inline
In-Reply-To: <ada89757-ab88-4753-a880-4e31b48797e5@criteo.com>

Ok,

something like this I guess:

---

From: "Borislav Petkov (AMD)" <bp@alien8.de>

Add an explanation how the signature verification vulnerability handling
is done wrt to what needs to be updated and why.

Reported-by: Erwan Velu <e.velu@criteo.com>
Signed-off-by: Borislav Petkov (AMD) <bp@alien8.de>
Link: https://lore.kernel.org/r/20261125175203.1003294-1-e.velu@criteo.com
---
 Documentation/arch/x86/microcode.rst | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/Documentation/arch/x86/microcode.rst b/Documentation/arch/x86/microcode.rst
index df1fb2c82333..9f495656dfc4 100644
--- a/Documentation/arch/x86/microcode.rst
+++ b/Documentation/arch/x86/microcode.rst
@@ -238,3 +238,27 @@ the final kernel image. The early loader finds them and applies them.
 Needless to say, this method is not the most flexible one because it
 requires rebuilding the kernel each time updated microcode from the CPU
 vendor is available.
+
+Misc
+====
+
+The fix for CVE-2024-36347 made a BIOS update mandatory before any further
+microcode can be loaded on AMD systems, see:
+
+https://www.amd.com/en/resources/product-security/bulletin/amd-sb-7033.html
+
+for more details.
+
+This means that machines which nave not received said BIOS update can load
+microcode up to a certain revision number, called the "cutoff" revision. The
+current list is contained in arch/x86/kernel/cpu/microcode/amd.c, search for
+"cutoff". Any newer microcode needs that BIOS update to be made first in order
+to continue loading future microcode updates.
+
+The README file in the firmware-linux/amd-ucode repo [#fwlnx]_ which contains the
+officially distributed AMD microcode lists also the minimum base revision
+required before update to the latest microcode revision can be done.
+
+.. rubric:: Footnotes
+
+.. [#fwlnx] https://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git
-- 
2.53.0


-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
