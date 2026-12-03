Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.0
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311836;
	b=FYFee4mL5pqBVMeD/dv7pxsYRUV9hs5yCoVx8U2+/9TaAbvMpiU+MeNKMnUP3Q13iBY+
	 jQRCdo49/eNePsW7QBnd9yq6E7SShuBSngTu4MvOxHzHI4XHibrWc5vtvnDu11m18ex18
	 IQvpSUMAR1G0VZancJiESex2LrripTAHZXzJkq6s8BZh4SQhVx2jzJjvwiGItbWWLq9f4
	 NReczyYZ2JFBsHRlYNeh51j8DcPE1xU5piHn/2nVZE/dUAw7iGwJN/E7S8R7TD4El+8DB
	 fBamgeTqS1NFF1w1h7QMAMKih9uD54jf9cLSkskO4k7oNZoGDWYld0RbB4o3Xv/l5xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311836;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cSQCxNdPUopRKelDz2jTKVDSQP9hHAwcTQUKd93uTDY=;
	b=sf+nla9CQwyS8+0TPukmvyX9h9YjcT8/wZDI4yhjF5klgLX3whL4laJA9Qee+pAt8Njy
	 7fj6/k00De5bQiIAzWa209Fq1G7f5MjD+x7vu81mHuo8iAolhTIly6L/2P/q0S/Lszaj0
	 RZz8A3NHB23rkmylrFEvxWmYO2PYll8hDGZcdzvZOvrAg7SME5x7UHRqBLkRE5e+EjsjU
	 AKkUkAATrCbadGNYxYP4PVwFMlxvn6QmtvAFib6TfC9X3xm4vXGE+3+VmZXlKJ+XuYp4C
	 3I8aR9t+lBSbFY5Xp1YUS4FZv4cYKiYNUZIQaTsRZ2ebU9yMvABJpbomGoD18u0gv5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HV9S0X5s;
	arc=none smtp.remote-ip=74.125.229.0
Received: from mail-dy2-f0.google.com (mail-dy2-f0.google.com [74.125.229.0])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12DB4606A33C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 15:30:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12DB4606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HV9S0X5s
Received: by mail-dy2-f0.google.com with SMTP id 5a478bee46e88-3117f9b9e64so1293541eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 07:30:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796311835; x=1796916635; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cSQCxNdPUopRKelDz2jTKVDSQP9hHAwcTQUKd93uTDY=;
        b=HV9S0X5sGcQaPsKDGP0O0NWUDHpsjX0YsFLXaAIwC9q4f8U2RbiGN99/hIjn2xVR5T
         Em6IcqZ0AefpReiZXuM8SfM5HAVpTV2psoX2dBqj0/Z09uQV1xoLYZ5hj6fpQj6NrPrX
         88d43gM+NYSvMz3t6c/ZLu6uZK/bSDajqliz8MnBaOyslpN+cIqSPfTv8ANx+T62W49m
         1Yf/pv3yUbQ6yxNpELKZdD3q+iMkQSR9U/WLYSIoK1vrQuaeOFliSszXgECOZTc0dCsp
         gAjPl04BETYbFurN8Z/j4MLm/UNXT7dS6lvfWIq4xuWCwGpSRLV0fskzARP6gd8gQ/sf
         Vusg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796311835; x=1796916635;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cSQCxNdPUopRKelDz2jTKVDSQP9hHAwcTQUKd93uTDY=;
        b=enV+eaL3z5MiXO50l+3vzLm971XzKaLDjd+gVC8Mw3wbZcRMTfFbiWjrL757+cduwl
         jCMvdxMNkRGkokKhy7EHJUzwYsEfFc55U2J3n97kgyFcAUleKjsfxVecrEPEuHPR7JzW
         2J19XpgToEzJP8aC22zD2YysQCcYaGJ89yjo8klF33C599UgK52lq381z1YpOIlCN3hG
         VOZZ35mB2K8Y2s3cjuvUbmI+RUGc+y21nDuHBLDq6/9MPHUq0dD1Dpzg+PqGdwcAKeEM
         hfguj2rlXkX5obu2MC4QCJncPN3tTAK+KViXMpC5G7RzOcGBEQE2UyKIuq73NU2n6pHC
         YSvg==
X-Forwarded-Encrypted: i=1; AL+hErEop9bLYyqCWko80EqX9FioElsKsNMeq15Y5OVlxICbRRChkwpup39ZjNnjfOwI9TcMo5n+VlJek44L7Vc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9QjdWjtyCBUuAHPPub/8VFAMC1JhGwN5RCytsBiRjHr1WgrQeq
	0Omp64JDTG3olSiL//hK45+5Vn4NmB66xmqCJUG5E1RHNKOeo8NHnT+h
X-Gm-Gg: AZFdTZcJQYeo5QIovuvecPD8gpay0myvJnu7Oxi2HJvwVJBTmjJioNSRGac8yPDH0dn
	zFozwvA4uk2g3kHIKjYCZJEPDUj+5uiAuOOSXTsoqg58WqKeKn6XhetJfTIEckh+GAbkuZpweY9
	OYT0xUj5hDYJlC98sV6WBY7JkNKl7NCT5noQDvXo6xfKZrZvIPMtQaxOfIjdTuwQNdN1EWVToZZ
	qPWj1vU2IAha3yrh/EoPCZJ9zTOM5+FaCrbXGjF/pxXFML+OnUkdq6mN1S2ZpbSAzjtDfHiplrB
	7J/GtLrzLZRLRN35nJC8lSSN6zbOtXTDLd6KElGJHQtxJPySaG7g8oq3QdClSPs41EJ/f74y5w0
	D0mbGEcN1zra80wbiPLAW4c37PzO9/xXgUo5MofWBJlalLrglQ0ChScfVQU+0tlFpbzOkeiNw6e
	LEilSg1C0cCIdaV+oAXnYByZhEX7mMUt69a97HsHCrCPmhMedvkavgERcfbTBR7FWxcf+wpBWjb
	7TjPMSDYOAJc8j25q9jGWiIAkP3/GsaKq7ABslws5NRj1+llNlOwCROWetE/Akk2OTUVEWmJU/L
	uOHLSkh0LZGZo0VSLhIDHL1cz3w2fSHBJImjMLjSlmpjsp+zK+/cwfIjpw==
X-Received: by 2002:a05:7022:b1da:20b0:1b5:c305:2f72 with SMTP id a92af1059eb24-1b5ceba2877mr1973219c88.0.1796311834644;
        Thu, 03 Dec 2026 07:30:34 -0800 (PST)
Received: from arch-thinkpad.tail5a6161.ts.net ([181.173.162.145])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b56ef9fd16sm100901752c88.4.2026.12.03.07.30.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:30:34 -0800 (PST)
From: Alvaro Parker <alparkerdf@gmail.com>
To: Ard Biesheuvel <ardb@kernel.org>,
	Ilias Apalodimas <ilias.apalodimas@linaro.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>
Cc: linux-pm@vger.kernel.org,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Chun-Yi Lee <jlee@suse.com>,
	Alvaro Parker <alparkerdf@gmail.com>,
	linux-efi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] x86/efi: Map firmware runtime regions before boot services regions
Date: Thu,  3 Dec 2026 12:30:17 -0300
Message-ID: <20261203153018.26852-1-alparkerdf@gmail.com>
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

efi_map_regions() gives every EFI region its virtual address in one walk
over the memory map. Regions are placed top-down from EFI_VA_START and
each keeps its offset within a 2M page, so the address of a region
depends on the size and position of every region mapped before it. The
walk covers the runtime regions and also the boot services regions,
which are mapped because some firmware touches them after
ExitBootServices().

Hibernation needs two boots to arrive at the same layout. The kernel
that loads the image calls SetVirtualAddressMap() with the layout it
computed, and the firmware relocates its runtime code and its runtime
services table to match. The restored kernel then goes on using the EFI
page tables it built when it booted. Nothing checks that the two layouts
agree.

Firmware keeps its runtime regions in place from one boot to the next,
but not its boot services regions. On a Lenovo ThinkPad P14s Gen 5
(21G3, BIOS R2DET41W 1.26) the firmware allocates less boot services
code when it wakes from S4:

                  normal boot               S4 wake
  BSCode    0x6f954000, 2987 pages    0x6f973000, 2956 pages
  BSCode    0x6f4fb000, 1106 pages    0x6f521000, 1068 pages
  BSData    0x68cbf000, 22592 pages   0x68cc6000, 22585 pages

That is enough to move the 88M boot services data region, and every
region mapped after it, up by one 2M step:

                  normal boot           S4 wake
  BSData    0xfffffffee94bf000    0xfffffffee96c6000
  RTCode    0xfffffffee8eff000    0xfffffffee90ff000
  RTData    0xfffffffee66ff000    0xfffffffee68ff000

After a resume, the function pointers in the runtime services table are
2M above the addresses at which the restored kernel mapped the runtime
code. The first runtime service call faults, and EFI runtime services
stay disabled until the next boot:

  [Firmware Bug]: Page fault caused by firmware at PA: 0xfffffffee9264460
  WARNING: arch/x86/platform/efi/quirks.c:797 at efi_crash_gracefully_on_page_fault+0x55/0xc0
  Workqueue: efi_runtime efi_call_rts
  efi: Froze efi_rts_wq and disabled EFI Runtime Services

Map the firmware's runtime regions first, and the boot services regions
after them in a second pass, so that the addresses of the runtime
regions depend on the runtime regions alone. Boot services regions that
the kernel marked EFI_MEMORY_RUNTIME to keep them reserved, see
efi_arch_mem_reserve(), go into the second pass: they move with the
other boot services regions. The order within each pass is unchanged,
which keeps the relative offsets that EFI_PROPERTIES_TABLE needs, and
the same set of regions is mapped as before.

With this change both memory maps above put RTCode at
0xfffffffeefcff000 and RTData at 0xfffffffeed4ff000, and that machine
resumes from S4 with runtime services working.

The cause was found and the patch was written with the help of an AI
coding assistant (Claude Fable 5.2 in Claude Code), working from memory
maps and logs taken on that machine.

Fixes: d2f7cbe7b26a ("x86/efi: Runtime services virtual mapping")
Signed-off-by: Alvaro Parker <alparkerdf@gmail.com>
---

Notes:
    Tested with 7.3.6 (Arch config) on the machine above: one S4 cycle with
    the patch. The wake boot's memory map was recovered from RAM afterwards
    and was the "S4 wake" variant, so the unpatched layout would have
    shifted on that resume. The unpatched kernel has failed on every such
    resume here. On current mainline the patch is only compile-tested
    (x86_64 defconfig, arch/x86/platform/efi/efi.o).
    
    Not addressed by this patch:
    
     - Nothing detects a mismatch. After a resume the kernel could compare
       the firmware's systab->runtime with efi.runtime and disable runtime
       services before the first call, instead of faulting in it.
    
     - An image written by a kernel without this patch and loaded by a
       kernel with it, or the reverse, now always mismatches. x86 accepts
       images across kernel versions, so this may call for a RESTORE_MAGIC
       bump.
    
    The same failure was reported in 2015, with a patch that gave boot and
    runtime regions separate VA ranges. It was not merged:
    https://lore.kernel.org/r/1438230757-30840-1-git-send-email-jlee@suse.com
    
    A recent report with the same signature on another Lenovo machine:
    https://bbs.archlinux.org/viewtopic.php?id=312435
    
    I can send the full memory maps of both boots.

 arch/x86/platform/efi/efi.c | 72 ++++++++++++++++++++++++++++---------
 1 file changed, 56 insertions(+), 16 deletions(-)

diff --git a/arch/x86/platform/efi/efi.c b/arch/x86/platform/efi/efi.c
index f569d9a7c5ab..31af1b0876d4 100644
--- a/arch/x86/platform/efi/efi.c
+++ b/arch/x86/platform/efi/efi.c
@@ -703,6 +703,21 @@ static bool should_map_region(efi_memory_desc_t *md)
 	return false;
 }
 
+/*
+ * Regions the firmware itself uses at run time. Boot services regions do
+ * not count, even when the kernel tagged them with EFI_MEMORY_RUNTIME to
+ * keep them reserved (efi_arch_mem_reserve(), efi_reserve_boot_services()):
+ * the firmware is free to place those differently on every boot.
+ */
+static bool efi_is_firmware_runtime_region(const efi_memory_desc_t *md)
+{
+	if (md->type == EFI_BOOT_SERVICES_CODE ||
+	    md->type == EFI_BOOT_SERVICES_DATA)
+		return false;
+
+	return md->attribute & EFI_MEMORY_RUNTIME;
+}
+
 /*
  * Map the efi memory ranges of the runtime services and update new_mmap with
  * virtual addresses.
@@ -713,31 +728,56 @@ static void * __init efi_map_regions(int *count, int *pg_shift)
 	unsigned long left = 0;
 	unsigned long desc_size;
 	efi_memory_desc_t *md;
+	int pass;
 
 	desc_size = efi.memmap.desc_size;
 
-	p = NULL;
-	while ((p = efi_map_next_entry(p))) {
-		md = p;
+	/*
+	 * Virtual addresses are handed out top-down, in the order the regions
+	 * are mapped. Map the firmware's runtime regions first and the boot
+	 * services regions after them, so that the addresses of the runtime
+	 * regions depend on the runtime regions alone.
+	 *
+	 * Hibernation relies on that. The kernel that loads the image calls
+	 * SetVirtualAddressMap() with its own layout, and the restored kernel
+	 * goes on using the EFI page tables it built when it booted. Firmware
+	 * keeps its runtime regions in place from one boot to the next, but
+	 * its boot services regions can differ, for instance when it wakes
+	 * from ACPI S4. With both kinds mapped in one walk, such a difference
+	 * moved the runtime regions by a multiple of 2M and the first runtime
+	 * call after resume jumped to an address the restored kernel had not
+	 * mapped.
+	 *
+	 * Within each pass the regions keep the order efi_map_next_entry()
+	 * gives them, which is what EFI_PROPERTIES_TABLE needs.
+	 */
+	for (pass = 0; pass < 2; pass++) {
+		p = NULL;
+		while ((p = efi_map_next_entry(p))) {
+			md = p;
 
-		if (!should_map_region(md))
-			continue;
+			if (!should_map_region(md))
+				continue;
 
-		efi_map_region(md);
+			if (efi_is_firmware_runtime_region(md) != (pass == 0))
+				continue;
 
-		if (left < desc_size) {
-			new_memmap = realloc_pages(new_memmap, *pg_shift);
-			if (!new_memmap)
-				return NULL;
+			efi_map_region(md);
 
-			left += PAGE_SIZE << *pg_shift;
-			(*pg_shift)++;
-		}
+			if (left < desc_size) {
+				new_memmap = realloc_pages(new_memmap, *pg_shift);
+				if (!new_memmap)
+					return NULL;
+
+				left += PAGE_SIZE << *pg_shift;
+				(*pg_shift)++;
+			}
 
-		memcpy(new_memmap + (*count * desc_size), md, desc_size);
+			memcpy(new_memmap + (*count * desc_size), md, desc_size);
 
-		left -= desc_size;
-		(*count)++;
+			left -= desc_size;
+			(*count)++;
+		}
 	}
 
 	return new_memmap;

base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
-- 
2.56.1

