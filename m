Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796170828;
	b=NKRXczA5ZBC0aJPUJmWBrinHCQYuw4UnHMTNhe06H+RMhiSji5M89Yiv3QGtzpT2kb9v
	 YkRdhL2dTthTxuy0BN9B7UxBOLh2Fe0O17z6+mcfPpQTEAivzsvW4esML/8RN4a3thaOY
	 u8wD7VpIfbo2T4a9uO+0KKizKOmHJH7PTGBQyhgIA/BabJdf8tQwjDX/+f8leu/JUdHfw
	 X4NiKYBL0EoQeJE4i0et3DCZ4BoyADu4QEV0zP7//0dLGoWS6nzbCz/dJhWo5iGbDjyXb
	 OvUCtfCALUUPHuJ7gK7ynO1JzB0FbOjiGpKylVY7OhmTnxOo2xf2PqFV9touF4o+7dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170828;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=OOTR7VVik+8d3AWLEzzmeQhvJPXVL7UuzYPEGX1b5Kg=;
	b=YemUiihKNDYJQuxtvZVk3UP59OhcUSKMgp0ZaeAPS3xdSEGxlVv/0hXFSWjPLSrLWwwt
	 hQ1TzSHnsGImjtFYGuxNEsngOfzyrEVt1oZWx8bxWwccS9vTcUuCjXbCi31b9EwUnPFoo
	 zsrXvrHrbyo6rICxeIVGLBZVJAcqt/61Pw5lQ0KlnW+l1jQGR4ZBLwi+DFLJzr/5jpvJu
	 +ejjdHYnJULLpC199H17ULa53MqHYpk5NjGxFFn4CfDkeY1E76V1Xrsiap+Dmb8Jqy9y+
	 Bnut8JFHGXO9F6//dZXfxGSPWcmm05nbfhECxl7dKEkoymzpDlkzydN2QU+iRJThsBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--suseendranb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=H3+YkLmB;
	arc=none smtp.remote-ip=209.85.215.198
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33952606A32A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 00:20:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33952606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--suseendranb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=H3+YkLmB
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cdd97f89731so7331849a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 16:20:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796170827; x=1796775627; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OOTR7VVik+8d3AWLEzzmeQhvJPXVL7UuzYPEGX1b5Kg=;
        b=H3+YkLmBjhV3tCLlguuuLh153Gk+UtpjUg1TetJRYn0cnoQFxfs9NKiAo+LDNB8Y4C
         CHRi09rJrAJ9UbNz6to7qwN49YRyRadcO4v3+oIzZvAZAFhRfoIwRzt2cpU9IRJuvN3A
         TJYzYFB5Q8iFgytjyiwFJ/5ZeRDKvLyGN+p1LQmR3QO8pq3OT5nHa9h+M31pShysbJBF
         IjZCfxxZYUmxK0upgpOYoyyqjKrfMxwSYWSXsQmwlKSzbPrNRiDtG29IfbEUcIn/NW+h
         xP52b/37KpjQy8hIzAq2c++reaEoicSFXjwU81N4TvUSj6J6hZT0X1NqAqrC3MlbOqJn
         p/XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170827; x=1796775627;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OOTR7VVik+8d3AWLEzzmeQhvJPXVL7UuzYPEGX1b5Kg=;
        b=ooVFj/bdkY2jQDwabtluHm8Ey/+Ep1qclqI5UFA7Fe5HgBAtrcZz75No/KtUUHZZuN
         XgNENZ/Xr1GjQhj4W4A3/sOKDMPzaSmxt5aoW/YU5kc7hCW/21Dmk1dY6q69hRtN6Ru5
         5C1aRh6AilC1edSaVtwC0E6+RqxZjXmfJKW9OnQPJC9AdumDbgAa3l3qYunxO8HqKMTs
         trvJyOAGdvreULfr28Vh5l6WgWz5gL3DphKbLGJbXmwRACRRdmukS3EkZ8hKSVEvejaC
         ja28C4lfzJlcpZU9pl1x5piF64v4TMfIe6SlVZr2vPup9FblrF+d+BvlkjKFSQRG2qbo
         uaBQ==
X-Forwarded-Encrypted: i=1; AL+hErHN/WTUolrrM+UbCtukLfkIm2m84TP2GCLq8QPjBXE2XbudGAkvU4x6pf6t61sjZONeH9pHSQMT0bWZ5No=@vger.kernel.org
X-Gm-Message-State: APuU4Z+c0+flF/edfu/JSdkJvSmdXyc2kQj1eF1aEUmRrm1s4jrddpxL
	igJqXgPy/QGpx0n535jDp+grB7Va2LN+V2xt6NDdV0a3ZJbQzdg/rYOM5DwFJvEoaSoE7UWuPt8
	eTO149kCef5FJLCqa53S7Z91JYg==
X-Received: from pfbld1.prod.google.com ([2002:a05:6a00:4f81:b0:88f:f68e:660b])
 (user=suseendranb job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a21:a4a:b0:3fa:c74c:756c with SMTP id adf61e73a8af0-4014e45e611mr30249926637.35.1796170827061;
 Tue, 01 Dec 2026 16:20:27 -0800 (PST)
Date: Wed,  2 Dec 2026 00:19:45 +0000
In-Reply-To: <20261202001946.1226273-1-suseendranb@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202001946.1226273-1-suseendranb@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202001946.1226273-11-suseendranb@google.com>
Subject: [RFC PATCH 10/11] x86/kaslr: avoid placing kernel in carvable high
 memory when extmem= is set
From: Suseendran Bhaskaran <suseendranb@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
	Dan Williams <djbw@kernel.org>, David Hildenbrand <david@kernel.org>
Cc: Alexander Graf <graf@amazon.com>, Alison Schofield <alison.schofield@intel.com>, 
	Andy Lutomirski <luto@kernel.org>, Borislav Petkov <bp@alien8.de>, 
	Catalin Marinas <catalin.marinas@arm.com>, Changyuan Lyu <changyuanl@google.com>, 
	Dave Hansen <dave.hansen@linux.intel.com>, Dave Jiang <dave.jiang@intel.com>, 
	David Rientjes <rientjes@google.com>, Frank van der Linden <fvdl@google.com>, "H. Peter Anvin" <hpa@zytor.com>, 
	Ingo Molnar <mingo@redhat.com>, Ira Weiny <iweiny@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	"Liam R. Howlett" <liam@infradead.org>, Mark Rutland <mark.rutland@arm.com>, 
	Michal Hocko <mhocko@suse.com>, Oscar Salvador <osalvador@suse.de>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Peter Zijlstra <peterz@infradead.org>, 
	Pratyush Yadav <pratyush@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Thomas Gleixner <tglx@kernel.org>, 
	Vishal Verma <vishal.l.verma@intel.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Will Deacon <will@kernel.org>, kexec@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-cxl@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	nvdimm@lists.linux.dev, x86@kernel.org, 
	Suseendran Bhaskaran <suseendranb@google.com>
Content-Type: text/plain; charset="UTF-8"

Cold-boot extmem= switches early memblock allocations bottom-up, placing
direct-map page tables right above the uncompressed kernel image.
Physical KASLR scans all RAM without checking extmem=, so placing the
kernel above 4 GiB lands the image and page tables inside carvable high
RAM -- breaking 1 GiB contiguity, preventing a clean max carve on
secondary nodes, or causing fixed-size carving to fail with -ENOMEM.

Prefer physical KASLR slots below SZ_4G on cold boot when CONFIG_EXTMEM
is enabled and extmem= is set, falling back to mem_limit if no slot
exists below 4 GiB. KHO bootmem placement and virtual KASLR are
unchanged.

Signed-off-by: Suseendran Bhaskaran <suseendranb@google.com>
---
 arch/x86/boot/compressed/kaslr.c | 30 ++++++++++++++++++++++++++----
 1 file changed, 26 insertions(+), 4 deletions(-)

diff --git a/arch/x86/boot/compressed/kaslr.c b/arch/x86/boot/compressed/kaslr.c
index 290153818d0f..73c672d6f2ae 100644
--- a/arch/x86/boot/compressed/kaslr.c
+++ b/arch/x86/boot/compressed/kaslr.c
@@ -33,6 +33,7 @@
 #undef _SETUP
 
 #include <asm/kexec_handover.h>
+#include <linux/sizes.h>
 
 extern unsigned long get_cmd_line_ptr(void);
 
@@ -74,6 +75,7 @@ static unsigned long get_boot_seed(void)
 #define MAX_MEMMAP_REGIONS	4
 
 static bool memmap_too_large;
+static bool extmem_cmdline;
 
 
 /*
@@ -271,6 +273,9 @@ static void handle_mem_options(void)
 
 			if (mem_size < mem_limit)
 				mem_limit = mem_size;
+		} else if (IS_ENABLED(CONFIG_EXTMEM) &&
+			   !strcmp(param, "extmem") && val && *val) {
+			extmem_cmdline = true;
 		}
 	}
 
@@ -823,11 +828,28 @@ static unsigned long find_random_phys_addr(unsigned long minimum,
 
 	/*
 	 * During kexec handover only process KHO bootmem areas that are known
-	 * not to contain any data that must be preserved.
+	 * not to contain any data that must be preserved. On cold boot with
+	 * extmem=, prefer slots below 4 GiB so neither the kernel image nor
+	 * bottom-up direct-map page tables land in carvable high RAM, falling
+	 * back to mem_limit if no usable slot exists below 4 GiB.
 	 */
-	if (!process_kho_entries(minimum, image_size) &&
-	    !process_efi_entries(minimum, image_size))
-		process_e820_entries(minimum, image_size);
+	if (!process_kho_entries(minimum, image_size)) {
+		unsigned long orig_gb_huge_pages = max_gb_huge_pages;
+		u64 orig_mem_limit = mem_limit;
+
+		if (extmem_cmdline && (u64)minimum + image_size <= SZ_4G)
+			mem_limit = min_t(u64, mem_limit, SZ_4G);
+
+		if (!process_efi_entries(minimum, image_size))
+			process_e820_entries(minimum, image_size);
+
+		if (!slot_max && mem_limit != orig_mem_limit) {
+			mem_limit = orig_mem_limit;
+			max_gb_huge_pages = orig_gb_huge_pages;
+			if (!process_efi_entries(minimum, image_size))
+				process_e820_entries(minimum, image_size);
+		}
+	}
 
 	phys_addr = slots_fetch_random();
 
