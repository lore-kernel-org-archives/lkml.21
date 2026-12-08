Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747083;
	b=mwWuDTAOfSKkwmXmljhB31b0MOwGwlY8rt0HXMcEi2ZM5xIxNWe5NX6H/rk8LazkDG8e
	 qHQ0m6S6jCckCOh/1t/ZXFdHGtzV38Aao/dZdAb6u3B/hic4TPAEYaYkjroiS2XQjBBei
	 bz1l/mBg4/LzKZK10dJUunuLG6udTZkn252zeQDMZgxSg/kVyfww/SOEJOVytOmYzj7vs
	 6fz2QmE7Fcy+3Cftb5pPCGywwE08CA2xsS+K9Zg7mfnNlSoqXT3vx+xn/WAfKwRja/SIg
	 JswfdWknAumyZXsX/7k+yqcXkGAf414se+ajTwTI/pwuuhnH113roEwr5wl6buCZU9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747083;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PRw9jLt29n0Qnwcw73rme+bUIycEj55zAQLHl9APzn8=;
	b=Ap4X3LB4GqxI0CeE6t7MJDpfDrY46725s2dMomKl4YgwJcEcXAn2xMjIk61/WnpLEqQk
	 QSFrh1DfiAb1EUdo/UbyjxwG/GUMHxNMJ9tiLQUqF/ZBtrqUxaJJFiy4zS51Dfc8IuTWw
	 /PksXHcpqZljZFyKObm/GYbaeMOVeoMxY2DvbKjZ7wYHY0i7+UolCkkwQTAecRfKo000C
	 Jhm/Ese7bxwlcA4pqp8U7ikLFBdHq5VKpPARYTG+UAT7KwQqs2hu4TdLsMclGXAudENzf
	 w5D3I5giR/aRIVcYLJ5Mhec91y2LDEE7KoRMzmS69NWkeSEbJsnwbmH5dlGmic0ASnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BwRBxsUC;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 374C7606A334
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 16:24:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 374C7606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BwRBxsUC
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so7708812c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 08:24:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796747082; x=1797351882; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PRw9jLt29n0Qnwcw73rme+bUIycEj55zAQLHl9APzn8=;
        b=BwRBxsUCR9O8wAXz4T2MBrVeeNoNGLRmvLeKP9M8EHEOtHMtPkUQdFyl60W4caUgkd
         mgEHr5KhmsGsZSBz3OrL4WsRUXKnCfqwtTMZebtsWHZUJ7Ull0zmeqH1wxsZWt9uFgkN
         xFJ+Wfk+4dH+LvI4fyO0Af+LehsYfAGodEiEPZEALvvdLM3++/CF3JmutQRzcArwhE60
         rsLcyUMq2CndTh0dzWwc9OwsttxoA0ZA9ucFKgWU6pYSxrqkaYW1OaoCul47sdV53upd
         EJKi5fcAUN5YixpUoN8cXFUY9ikOIBb9qTrc/bNIJzgYBzcIAO8Nw1laXXoq1H3vHrDY
         KJBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747082; x=1797351882;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PRw9jLt29n0Qnwcw73rme+bUIycEj55zAQLHl9APzn8=;
        b=0QVWFDIyYjlBLMm2Hw2fsYZQ8W6w9bIeWm+2zh4kXyHUGxwCE7GrfS0vOXg7dSPK5V
         Zwi4qn5a0htJ3+vIsK+wTKh7X6AC2TEI9QYOlcVL1/ZDpJcwbSOr5/bEYJX57JTtODyg
         Kjwf9sCJ/CS7+g8Saz37Uo8jLLEWu0EcfObZBTuAvLwJr3SPEGTYK2hT2qja2+o4gfYd
         5BG651kqP1Nb/y3Vf3MIXZ/xG7kzB1q7QM2R4y48o8fhKslg7o1dCDeTY804Xcc3o/2P
         HzRsVIQg0r4d7m4tbvoUubUGyUymhQi7l5R8KrjHunecgSAlG2NHCJR2W8ayfek2PtpW
         eaxw==
X-Forwarded-Encrypted: i=1; AL+hErF5sPb3oafKZ5k4gxyqPSADX8ZJJH3LC2g/d+/1RvlYAENmAtVOO6EJUkXeBcZ2HYTzGpk5kvA43abKeCQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/07+cmChjoi7JJR/TP3/Zw0FOCHzzFuo33bVZ5Jr4Rq3B1cE9X
	sF4QgxBex6X/xNqTwSsKqCYs7zketSmUSc2EnbnPxMIhGxtqOyqJwOfI
X-Gm-Gg: AZFdTZcFo8IIH//HkgwGJ/E1QYbVlhDteTwRxrJ2xkWxz/XgKMVOIf52Sbo+o4/MesU
	GF76c1cxhFYfdYHxBTQc/Y/yrDuTsX8yDNQfHcWhVzxDWMERAj9jvU7cjRvc46l+zRpN1SMdU3u
	SEb0DhPDtOUUWW6lz8MLJrLikYSjxkhYsDaLInrY971wCM4PKrkZKs5c/RjtnUqG9UGo5bXOXFy
	n8tMRPv4vSlq6Hjqh+VLZ7I9APJAb1P4ewQky1dToWecL1KxO7QfXeuWL8JMAOEIn7hOXtPdVLl
	dSjh4NAqYjT9kynHDCwbizWxVSgZF+DtnhkN+aVKqBPKvyc+B+LWrL4PtoeAcCGXvt/5RxlXc4D
	+7OWNmME2lpr3153bfaGBAvn7TwCoZ20YkPqz9JiZszjvhnRXIRaEidErvbCVDj2vPoanN97jNE
	q7mUibq+SR3rU3BpfgKxCQbF1G6pdP+USzVLp+7gkLKJ1MimrEyueL2hc1BKwAsV/+9OKBSZyJl
	YE9AttdQ7OtFgC5+PbIwXLCEuyVKgcDwle+0UmA0HMmA2aR/GF5cQWnL+vORQr0uUB1bBtFbcp9
	+v6ITjwQdSroCWS3SovdNqYdEo04wA==
X-Received: by 2002:a05:701a:845d:10b0:15e:6541:3099 with SMTP id a92af1059eb24-1b5d70c485fmr15852335c88.7.1796747082143;
        Tue, 08 Dec 2026 08:24:42 -0800 (PST)
Received: from appleA3448 ([192.220.16.113])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875221a4a3sm55284674eec.24.2026.12.08.08.24.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:24:41 -0800 (PST)
From: Yuhan Ren <kh05ifr4nd98@gmail.com>
To: Paolo Bonzini <pbonzini@redhat.com>,
	Vitaly Kuznetsov <vkuznets@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org
Cc: "H. Peter Anvin" <hpa@zytor.com>,
	Sean Christopherson <seanjc@google.com>,
	kvm@vger.kernel.org,
	linux-coco@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] x86/kvmclock: Leak pages on set_memory_decrypted() failure
Date: Tue,  8 Dec 2026 11:24:36 -0500
Message-ID: <20261208162436.76514-1-kh05ifr4nd98@gmail.com>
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

Fixes: 6a1cac56f41f ("x86/kvm: Use __bss_decrypted attribute in shared variables")
Cc: stable@vger.kernel.org
Signed-off-by: Yuhan Ren <kh05ifr4nd98@gmail.com>
---
Changes in v2:
- Resend via git send-email so the Fixes: tag is not line-wrapped.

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
