Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.208.142.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844716;
	b=qKyue/4pfsxnUdTuw08cYCLn5CtomSnjsdZbHG4ok42XOkrMbZa5lmflRWXJtSv1Olsb
	 +ws1NMKG2kfsHe8pZw9g2yZNDdlSuiPe1EoR7/O09wE2gEQDT5SPFtcvANu4TNUlkI7G5
	 zcKeGD64UmGZsHOtcczK9GLdK20fWEvEdZUQ+QL4dT9dvFH2JMwIoXCFkC45zpMVT02Tk
	 jStjS+mPjX4RBuvvg6WWh2aYsIE7xj9qc6I4JkmR9a9Xw90jiqYF3sI6N0iyxJfdVszyj
	 I1UO+6oSd9ogTGb656+/xE2NYAhdkts6OF29irmm8quLE8fXxLquD/tQne0NZifECgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844716;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Developer-Signature:X-Developer-Key;
	bh=uvrX8kM3Lp7krCghmbS0d2B9/g0hk63E8SZC9zhtK/4=;
	b=oRTlmUlb+0tKPYpM4MDU7rgAyUgM0QkZrk52sIhM0QfH8UIMVD9I5h00WKP/Zka3l7xW
	 k2sh0NLBgSHkAIxRA1qkc9ItaPE1CbV1MWBdJrkcux+dPGgQzBKCpv2YlIo1C+XbyBKET
	 BqkLcXw1pQyzHjNY5XprGavDpuWqbdNtfz2PICE4yzAx1RN8RifHMSs8a5KfWoyFgbYZN
	 DtlBR7pDr8U9Jv7PQYLpZPXi/jVgCO2SnFjekAxjUcj4ItaPcg/HWykmiYYiTiVyBaWVa
	 V9I/IUnxwWNR5pOsO0BaLoqqP9BJjnDGoalkBDdmtS5DP5t3bO0oz0m46iet2v5SRhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelriot.com;
	spf=pass smtp.mailfrom=kernelriot.com;
	dkim=pass header.d=kernelriot.com header.i=@kernelriot.com header.a=rsa-sha256 header.s=kr2026 header.b=YMBGZpc4;
	arc=none smtp.remote-ip=74.208.142.49
Received: from mail.kernelriot.com (mail.kernelriot.com [74.208.142.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A552606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 19:31:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A552606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=kernelriot.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelriot.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernelriot.com header.i=@kernelriot.com header.a=rsa-sha256 header.s=kr2026 header.b=YMBGZpc4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernelriot.com;
	s=kr2026; t=1796844709;
	bh=en6/kldUTWGt2AL/mNl3neQNLIEul2wVdN4GC7cIzJM=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:From;
	b=YMBGZpc47Wk4xmfoqehdgxoVuUSOp90mNyOHqRc48MlRjgdFpiY0Y76YaQ5MncCdj
	 uNoOMWipFCJvw0rXYvvowhAq9C4QWXzgxIaO3mxbUGtUiuf17NOcIsdMXqJLgUAFkW
	 FZkrkv/BifFAJdoj1ej77iIwmaMynS8LTFqTiSmifXHhcefH2pzycyAqzzwk0+cGvK
	 YmWw3iI75pOWde4GyV/pVBM7TR7hmWcy914aKYCKewI7PO7nzd7LPnJsDIBKDsdInh
	 k6ErhVz7QQ2TDwnz9cq7Sy2MnQbjTGE5LPCyBcq7/u5ICDgN+fnwdeDL64JKsIigKe
	 kooMN9CzVtzYw==
Received: by mail.kernelriot.com (Postfix, from userid 995)
	id 588C981950; Wed,  9 Dec 2026 19:31:49 +0000 (UTC)
From: Magnus Leatti <magnusleatti@kernelriot.com>
To: Borislav Petkov <bp@alien8.de>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org
Cc: "H. Peter Anvin" <hpa@zytor.com>,
	Sohil Mehta <sohil.mehta@intel.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH] x86/microcode/intel: Add Broadwell-X to the old_microcode defines
Date: Wed,  9 Dec 2026 20:31:49 +0100
Message-ID: <20261209193104.1251538-1-magnusleatti@kernelriot.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4192;
 i=magnusleatti@kernelriot.com; h=from:subject:message-id;
 bh=en6/kldUTWGt2AL/mNl3neQNLIEul2wVdN4GC7cIzJM=;
 b=owEBbQKS/ZANAwAKAcuwmeoEBWMmAcsmYgBrGaylw89VZxIiRLGcCm20H5jfWu4SEIi8aL94h
 JHD3iblgveJAjMEAAEKAB0WIQSpvRh1Zlwbry2JERXLsJnqBAVjJgUCaxmspQAKCRDLsJnqBAVj
 JjjND/945jnnlsr+isMwmhv6ZO9myMUClZdiPVtw85am58zHjDVn78DdIboAdnzDAGQJIFrY2th
 VTRq6YcK8Y7gc2i3+XATzRina3pF7qUE1TcJ8LxFX9hu1aAmx1dv+thS586rN/+IqUQV0Vp6RUF
 kFPnilCsLcdXNJlOI54ikD+Fa+PfdI0Saj89zQmE5Yno615k4gwkBNgOzRMKs9odyUV4KkCsHBl
 0Fq2CMaGOtvZJk/4lMBi5VDyo9q+DoWjTMholg386Wqk3sa20vwDAicezJjru4ilo8ZsVkqpcSZ
 covwuBa7FrZgKsEtX13xqTKJhJQfDYvrp6WgdJtFfJxxyTjVNjd+D9vD6/dPoKOrx9v2wFjdZmr
 R1hKSML8CsIAsJ5h8URWeMA0Xx11K27FZ2gh9Umf/ikbzKud/OF4CrfwH3XIsmJsDRDHym0EcFx
 3s6D0ZzxOlJ4k4GZ6RWu33ytq2Bcd8NpOpp9/GWPJNaD8dB0SMNOkmyIF1cmBHRU/LktTpo9KbM
 ijuJ6yFnzUP6guCIIQbvassEwZMjl/ZY9CMVPW55HxtsEbDyaO1D0gYojxLNsNTRFB2Cxnt4UjF
 pX2iGFDkurPqxDIKbyvbOIwK63K1voRjzu/YK3nKyMdrbz0YZWu3XWfV6FoupqQRS+tgkJdcxk9
 i6qezIvMSl1LPKQ==
X-Developer-Key: i=magnusleatti@kernelriot.com; a=openpgp;
 fpr=A9BD1875665C1BAF2D891115CBB099EA04056326

intel-ucode-defs.h is generated from Intel's intel-ucode/ directory.
Broadwell-X (06-4f-01) isn't in it: Intel ships that microcode in
intel-ucode-with-caveats/. So the list never had it.

Without an entry, cpu_has_old_microcode() finds no match, and
old_microcode says "Not affected" whatever revision is loaded.

The caveat is about late loading, and the kernel has handled that
since v4.17.

Add the entry the script prints from both directories of
microcode-20260512.

Fixes: 4e2c719782a8 ("x86/cpu: Help users notice when running old Intel microcode")
Signed-off-by: Magnus Leatti <magnusleatti@kernelriot.com>
---
I ran into this on my own machine, a Xeon E5-2696 v4 I've had since
it was new. The BIOS leaves it on 0xb000038, and every kernel since
v6.16 prints "x86/CPU: Model not found in latest microcode list" and
calls it "Not affected". Which is funny, because that's the exact box
this file was written to catch :)

And these chips are far from museum pieces. AWS still runs H1, I3,
and R4 on the E5-2686 v4, with i3.metal giving you the raw silicon.
Azure's Dv3 still puts you on E5-2673 v4 boxes until it retires in
2029, and other clouds still rent them out too. VMs skip the check,
so it's i3.metal and bare-metal boxes like mine where it matters.

AFAICS nobody ever passed the script the second directory. I rebuilt
every version of the table at its own Intel release, and all five come
out of intel-ucode/ alone. Adding intel-ucode-with-caveats/ adds this
one line each time and nothing else. IDK if it was left out on
purpose, I couldn't find anything about it on the list.

Tested on my own machine, Kernel @ 7.4-rc5 with this patch, booted
twice. Without the microcode image it stays on 0xb000038 and says
"Running old microcode", "Vulnerable", taint 4. With the image it gets
updated early to 0xb000040 and says "Not affected", taint 0.

FWIW the same folder is why my box was on old microcode at all: my
distro only picks up the intel-ucode/ files, so 06-4f-01 never loaded.

Sohil, in November you asked if anyone needs to combine directories
[1]. This is one: same release, and the second folder only has
06-4f-01, so there are no duplicates and the order doesn't matter.
Can the next refresh just pass both? Or would you rather teach the
script about the second folder?

  scripts/update-intel-ucode-defs.py \
      intel-ucode intel-ucode-with-caveats > intel-ucode-defs.h

[1] https://lore.kernel.org/all/39bc7f0e-205b-49a6-9bd3-d23e976cb30b@intel.com/

Thanks,
Magnus

 arch/x86/kernel/cpu/microcode/intel-ucode-defs.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/x86/kernel/cpu/microcode/intel-ucode-defs.h b/arch/x86/kernel/cpu/microcode/intel-ucode-defs.h
index 7f463c85c..f3adf4d2b 100644
--- a/arch/x86/kernel/cpu/microcode/intel-ucode-defs.h
+++ b/arch/x86/kernel/cpu/microcode/intel-ucode-defs.h
@@ -120,6 +120,7 @@
 { .flags = X86_CPU_ID_FLAG_ENTRY_VALID, .vendor = X86_VENDOR_INTEL, .family = 0x6, .model = 0x4c, .steppings = 0x0010, .platform_mask = 0x01, .driver_data = 0x411 },
 { .flags = X86_CPU_ID_FLAG_ENTRY_VALID, .vendor = X86_VENDOR_INTEL, .family = 0x6, .model = 0x4d, .steppings = 0x0100, .platform_mask = 0x01, .driver_data = 0x12d },
 { .flags = X86_CPU_ID_FLAG_ENTRY_VALID, .vendor = X86_VENDOR_INTEL, .family = 0x6, .model = 0x4e, .steppings = 0x0008, .platform_mask = 0xc0, .driver_data = 0xf0 },
+{ .flags = X86_CPU_ID_FLAG_ENTRY_VALID, .vendor = X86_VENDOR_INTEL, .family = 0x6, .model = 0x4f, .steppings = 0x0002, .platform_mask = 0xef, .driver_data = 0xb000040 },
 { .flags = X86_CPU_ID_FLAG_ENTRY_VALID, .vendor = X86_VENDOR_INTEL, .family = 0x6, .model = 0x55, .steppings = 0x0008, .platform_mask = 0x97, .driver_data = 0x1000191 },
 { .flags = X86_CPU_ID_FLAG_ENTRY_VALID, .vendor = X86_VENDOR_INTEL, .family = 0x6, .model = 0x55, .steppings = 0x0010, .platform_mask = 0xb7, .driver_data = 0x2007006 },
 { .flags = X86_CPU_ID_FLAG_ENTRY_VALID, .vendor = X86_VENDOR_INTEL, .family = 0x6, .model = 0x55, .steppings = 0x0020, .platform_mask = 0xb7, .driver_data = 0x3000010 },

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.56.1

