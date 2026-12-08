Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796743369;
	b=xiaYCL+OmwzBfmr4pKdY1BPgPaY+sL+sJrwjad4MW++35AKGlHCR0bj9Z/ZTpQBAS3hh
	 DqOyRkixWLY/gOOMcoz9QivTgyTsOkTtSyrixPH+d9IZ8ADSYPOjWROKliZLTea6qnbfx
	 k26paBPHBNHlRwXMBGKVTivzxQwptJADLuun+8PpdEyrM/2Qo0j9ALfWBCrAu0ZAZFrjz
	 Fwh9H1NLvBIKn5lZ1g3AY/kBsw6WnUfvQcLFNTFreQrt033eOixZfwOBjjKT8PNncON4m
	 R+TCFcTsc0gU261IhMnOomURPDVGASUDGdjHL+OyYMhQ0zaE9RlONidKRrX5vBJMydw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743369;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=BcdQHnsU1XckZzu7u6KcEp1QZ4PjvWr3G6HVXjncEPk=;
	b=pAb+pNBqR/M1nzczxTzko46f0jSlHjmxyk7XracuwRICj1CwQrqov4bEB62PXLmUgfN/
	 pVDIBzdf0zCR4P+rBfAo4w/NSh7/Cz9+41KkO0TEg9Xf613dvD2xClpemSRGL+g4Qg9n2
	 XSDHk19CEOKS9uNuUVJsieoazVyYC7nWk1zGHdmun/pGaUkPr/wUiTWZ5fXR4II5QtS+M
	 JV455+YpDDw7VUr1yOCQ58JWiK2LpFjdDl7EuL1Q3KGaMUdxUF0p2a51psxW0aHI8UywT
	 s27DrcMIfK7RCYAUD9VLUuhPUj7ZfOEASSExbVN0MEi1bci4BVV9yOHawujenADwHOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="DRYF7IQ/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5474F60A2630
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:22:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5474F60A2630
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DRYF7IQ/
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-70bf1671c21so2467944eaf.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 07:22:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796743368; cv=none;
        d=google.com; s=arc-20260327;
        b=Qx+MsrC7gungoaZy3AZLpR7EbewOhGGt2jYZWufGgHneqtUekrn+Cq8Gi+Z7GdHnMB
         KomWeK9NQJBYGjMoc4ruCuEY0PY2rbM4PBJ5RZ9veM8PheX1tw5DqM+bAfYd46PHzr7O
         h5MYtqA3tjTh7cY5/1OvGPGSqoyeXkB8Y2fn/5HpDF5CLBx8z+kRI3Xd2SQaxqAtPNzk
         S5kmURkp2gvSk+MsBGBDvGv5sJDLgcYzokop2KWKoakr9nMconF05mUCZHoKzkLXkWd9
         +dNi6GU6WkcZ19phJyJQxB4SJpsnbFMqi1Y6yanPEk4864PGhwQwhYoIfOewzPHekqqk
         5wWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=BcdQHnsU1XckZzu7u6KcEp1QZ4PjvWr3G6HVXjncEPk=;
        fh=92AklI7AEEHhOojB8fsqLPzA85i7bq1rIuq+MrKcPAk=;
        b=Cc5ZG+o9G8WTDj6y1z+QKVkw8XXdkDoawVkQaEDboDM9pvNztrOiO7oE+M/6ibeXBY
         8GLT8CXQnQn5N/WiidFae+lGseWqpsoLgmi2WuTX9fRMAHyHnFbmBgOs69BE6MqcFJwZ
         xHn+NdcSWwF5RLcr48Fic7un6ltw0E8ORIANQZzy9/+0GPPM+MPDHGUnoWlCRemZ/Dmt
         VrYKP/xmmLnQ1AyxNSFpzXqqJQ9nTTx4gpnSOHWhRq05koHGjD0BJ0HqFI4Jx7I1e9Kl
         Ww5Q1/7+arbN2muWCe3YsLH4PVmsP+uIhc+FolMHDBx8U+V2bGdaphDR2RfQrbWu3gkD
         erkg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743368; x=1797348168; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BcdQHnsU1XckZzu7u6KcEp1QZ4PjvWr3G6HVXjncEPk=;
        b=DRYF7IQ/nFsyoprKQ+X8IiOfnEDGOKG7oVsK99EjxwEkO/6rc0GWCKHILZd54/O05C
         7tPfVsyOBNl/tObkkHV2yoS510hjk/uMYk4AKmnkf8fErBYBeErTYoVShz7a26agALiC
         NZQORNfrY3/E9+/3isAvnLjryh6O6XbzNYPfkddzDNoUx3x7uObr3RY5aWClIUTPmV9A
         uBhJxMwr9t0OdGA8+PQNak7srikeRs0TNMk/H3BEEMDe7zhA60U27k7RhuBb7HvENfcf
         OJcYQ6rSr0aMXGkZLbRekzb5y06UQEr1q2miqmMUGm2B5lAZKrcEW29DhA1rjixj5n0B
         FgFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743368; x=1797348168;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=BcdQHnsU1XckZzu7u6KcEp1QZ4PjvWr3G6HVXjncEPk=;
        b=2vrucZonf7zJATjB0ZQvybbPXtLsel3xq2/wwlfvjvb9t9npa6xmRo66XLIT57BCuA
         p+TwAdasHviVEmRhjbexBCJtpiM9zUj7sStXQl//qRos9JZGe7vqZHI9AYmYS3sBDRSB
         99Jw74OjzgAp6mbrGGNt7dFTwGbuX6RC4fEYfiopETUQx2K+lI6+ADo8Vll6ULA3t8qB
         dFiN4Yx+c1wM+hdExbI9gii9iGzp+L3F/zkSGVZXHzI7LrlePfXyGYQIu1fUOU+5FTVn
         3pW7nE54TA41TeZ/EPy+aQAHrJUKU0brj71+djcLOyhoGYC5kBcvW4aPlY7J5c6gktBk
         5RyQ==
X-Forwarded-Encrypted: i=1; AL+hErGqiuVdsg8to59mqAarHWHRrH53BvzmU73OKV5VAaPShSikXbiz1gI0XNnVxjX2nuT8Prju/Zy12Jqa18o=@vger.kernel.org
X-Gm-Message-State: APuU4Z9aQlFLVb7Jo3Atvcl2jLA6CN1APs5q8or9J0XF4LdHp6vmUSJ+
	wUDxtaAQVOvA/DECh1v2pvCDgHj7QQ+mIDKNNIE88rV5k1mollXojOsDftee7bLjRV9zz+wyNIq
	dm1uu52/Y4cwjrWG6jZSpIjumdqH5zzY=
X-Gm-Gg: AZFdTZcV9PMc4ULFhn4T3+M2la1I9QXmsIpst2SGi82pNmgPisQvdpyB1TtOASYCQcT
	Y9LFQVsIBw6OGor/FpXAR1POxPltrRwG3xYIgtE19FaoWTALOeL7BHmPeotXTZxFBNcx78Mnfmd
	hS+glTZbtrreN0+MSVp2X7a0L5w4pm3oan2CnaTZyclxFayfl0NDLMIgcl5zUGX/u87EtZdDc31
	GrhSfAxkZ4PLwTS+HPqu1joazSKsxiCJhYYxwcaj8KNRNPeQch5MPRoHVGwoGw2HR/oV9WaEoS6
	AcbZ/VWoYZWybzf3A66nZUaZIXUOZLaY1DcJreF5AGfSCJYwgoKlwGZrYqqP5e+E9TnEDKbqFyY
	6ypP5Oo2jfzcsCBNb6Zgo6dvL2cUondWpC01FXA==
X-Received: by 2002:a05:6820:f029:b0:71a:e7ba:8aef with SMTP id
 006d021491bc7-71bf1ad5ce7mr11294966eaf.13.1796743368096; Tue, 08 Dec 2026
 07:22:48 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 8 Dec 2026 07:22:47 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Yuhan Ren <kh05ifr4nd98@gmail.com>
Date: Tue, 8 Dec 2026 07:22:47 -0800
X-Gm-Features: Aa3M54oapcuLFP1hkycHgcZ9NrxKlGAQDNoqvyr6slKLtvCLDS7p2r__wDO3OWY
Message-ID: <CAOFUVe4kXDaM7AMXxDjJ7D-iurMm2yz2W3YHaiHJ8nfNgHQWnw@mail.gmail.com>
Subject: [PATCH] x86/kvmclock: Leak pages on set_memory_decrypted() failure
To: Paolo Bonzini <pbonzini@redhat.com>, Vitaly Kuznetsov <vkuznets@redhat.com>, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org
Cc: "H. Peter Anvin" <hpa@zytor.com>, Sean Christopherson <seanjc@google.com>, kvm@vger.kernel.org, 
	linux-coco@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

In kvmclock_init_mem() (reached when num_possible_cpus() > 64), if
set_memory_decrypted() fails on the allocated hvclock_mem pages in a
confidential guest, the error path calls __free_pages(p, order).

When set_memory_decrypted() fails partway through or after modifying
page attributes (for example, when TDX MapGPA fails in
enc_status_change_finish() after the direct map has already been
marked shared, or when SEV-SNP page state conversion fails), the
pages may be left in an indeterminate, unvalidated, or shared state.
Returning them to the buddy allocator risks exposing subsequent private
allocations to the host or causing page-validation faults.

Leak the pages instead of calling __free_pages(), matching other
set_memory_decrypted() callers such as alloc_quote_buf() in tdx-guest.

Fixes: 6a1cac56f41f ("x86/kvm: Use __bss_decrypted attribute in shared
variables")
Cc: stable@vger.kernel.org
Signed-off-by: Yuhan Ren <kh05ifr4nd98@gmail.com>
---
Verified against mainline commit 36727e33dc6a ("myri10ge: fix arm64 build
error"). Verified by code inspection; not live-reproduced on a >64 vCPU
confidential guest.

Found during AI-assisted code review; root cause and fix were manually
verified.

 arch/x86/kernel/kvmclock.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/arch/x86/kernel/kvmclock.c b/arch/x86/kernel/kvmclock.c
index cb3d0ca1fa22..8e68128076a8 100644
--- a/arch/x86/kernel/kvmclock.c
+++ b/arch/x86/kernel/kvmclock.c
@@ -251,7 +251,11 @@ static void __init kvmclock_init_mem(void)
 		r = set_memory_decrypted((unsigned long) hvclock_mem,
 					 1UL << order);
 		if (r) {
-			__free_pages(p, order);
+			/*
+			 * A failed decryption transition can leave the pages
+			 * in an indeterminate or shared state. Leak them
+			 * instead of returning them to the buddy allocator.
+			 */
 			hvclock_mem = NULL;
 			pr_warn("kvmclock: set_memory_decrypted() failed. Disabling\n");
 			return;
-- 
2.56.1
