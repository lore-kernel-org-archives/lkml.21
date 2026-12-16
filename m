Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.208.142.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797406282;
	b=07DQEOcuToMGlUQtPsqqh7oW9ajEV5ysWUboqWoGW9etoA1hXJplud8oCU98h/60nNri
	 kMSMKnV2Dnf1sc/0v1tt+1UMkwpimHwyaORrONCvgP82qQOY7T81DBiR2bP5Nu3f75GVT
	 RdfJ3C/tFuSSdHIsP+YYqTLNc74blOafWmftSY5bz1cFa/JeMs9EjrDDedcnRND+5g7Eu
	 PacSxzaVN75128c78JfQGMx8MM4ktFZm5+2iT+M/GrQc3aMmlpO7XBhguh1H5OWRHzPTv
	 FIoq/S58zNL3mdkzkv1xDshtKD1jpiSJymJxUBiCLKDu7V+ceyXHJaUMEmvpmTFLhjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797406282;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Developer-Signature:X-Developer-Key;
	bh=0naieq1/jLfG+ShB0lPrvhduto+h88xRiftPSM8MKGM=;
	b=QLl5eY0zIUjsDDUlm11v0/6FQ1Tskj3DiR+ccscrBfwryEOh/ulTDRNMEdXHu5AjYuiv
	 qMVRqtkrhQEaLLwtO6RDjykHVBtLbt3PkWuDCyV7UAt33VyuNrSWWKYGdtgIzefRGZv/3
	 8+SvqIT9+c6DXPD2EA54DOi/zQyeiqmqowMzDVBg5pn1L77v1VdlaROk6kYZmhYkcH1DV
	 uMT5wyRZGBizOlislxTWVUD0z4KrIukFbxHp9F/43TNvMm+mRGOukLs6wJ8eJd8esXG0y
	 cQLcnLuS3ap+WVZzapTvxPySwIZiofL2DXTK0vzWPDmNnMohBN1Ep3twLeUKyeXEsHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelriot.com;
	spf=pass smtp.mailfrom=kernelriot.com;
	dkim=pass header.d=kernelriot.com header.i=@kernelriot.com header.a=rsa-sha256 header.s=kr2026 header.b=nYBJgGvG;
	arc=none smtp.remote-ip=74.208.142.49
Received: from mail.kernelriot.com (mail.kernelriot.com [74.208.142.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1419A606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:31:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1419A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=kernelriot.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelriot.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernelriot.com header.i=@kernelriot.com header.a=rsa-sha256 header.s=kr2026 header.b=nYBJgGvG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernelriot.com;
	s=kr2026; t=1797406275;
	bh=vOHKfhOWBtB4YxqFEBzeIcKPYbqjgdKdMowHHu7Oklg=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:From;
	b=nYBJgGvGwePaMz9OMpzG2OYnRClS6dinsHECFObMbMVphdeE07VPGCROpp3z4yJrX
	 pi9to/VNBxawW+MU9vjKPqstvgbhwxBP883OtHJQmYhi8p/7nDTL913M0z0YIi0ijD
	 XKMp+K9sUozeOR0AXbtQpu/uE6QRt99r5c/21o1KSbmaEzXQAUCQVdFMiuWR7m+iZd
	 PnAHL3i8MkBytKWlC4P2yv9RU6+CDfg9zNOhKqFdYASZsVcndEu9QY0WvCluq/DKWD
	 qXPZPE+XXNYxlatmPXb7rGcQjPowG6RftNmqqUF7Hdfl4VcxTiXCxr0Ks5CMOsR8QJ
	 d+7uoumo+tWmA==
Received: by mail.kernelriot.com (Postfix, from userid 995)
	id 2F89080157; Wed, 16 Dec 2026 07:31:15 +0000 (UTC)
From: Magnus Leatti <magnusleatti@kernelriot.com>
To: Dave Hansen <dave.hansen@linux.intel.com>
Cc: Thomas Gleixner <tglx@kernel.org>,
	Borislav Petkov <bp@alien8.de>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Josh Poimboeuf <jpoimboe@kernel.org>,
	Pawan Gupta <pawan.kumar.gupta@linux.intel.com>,
	Sohil Mehta <sohil.mehta@intel.com>,
	x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH] scripts/x86/intel: Search directories recursively for microcode files
Date: Wed, 16 Dec 2026 08:31:15 +0100
Message-ID: <20261216072950.278562-1-magnusleatti@kernelriot.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4083;
 i=magnusleatti@kernelriot.com; h=from:subject:message-id;
 bh=vOHKfhOWBtB4YxqFEBzeIcKPYbqjgdKdMowHHu7Oklg=;
 b=kA0DAAoBy7CZ6gQFYyYByyZiAGsiPkOgfT1Dl4QeTTpVWccq99F8PXT93DpyfuiD/J/E3K/v0
 okCMwQAAQoAHRYhBKm9GHVmXBuvLYkRFcuwmeoEBWMmBQJrIj5DAAoJEMuwmeoEBWMmoeYP/jC4
 JImWtM/64JEJNGGBp0FuovDifPIm0BdCjxkHZXlwlsj78KhK1rDjhCLuKx33tu4J5cVorA87dgn
 ZGk4BZIJ2aJIuWPFcLNfHaiGMgxnLk92H3bru0Urf/W0eMEAmtjRfZESSBqmUue2MkDRwhiE595
 tAKUkLNToSZSpuT/MbaE+b+X/cKtSYqAlfJhDnGh3yS0dmYD7izV+BEVmo4OH7cfYeqvyYv5p/q
 fGm9F8sAqCfPIIIK6BTG9YHrAnOaApFaqhu0lGRefXtKvNyDaSGfmy2HHdAvZJhj6A1V7nrYYpL
 y6kXTyf2vzFwYvMgizgNSa1evQJB0KxEG5a393eL/dnCkjxkJM71KrME+YlOOnx0LhkOe31o68D
 soVwF6e10wcSbD3xEQUSdnkHFHfNX8+3pqVFYy33n9BbtwhEKRadN2iDmd1yS+fn7fPNoaMqHVW
 3bpoJbQ0J5tNjC5YAMgrz5i9M0Z4m0lNcpJKwPEvMv+YtVYn39Ed5GeXgBCNGXaW7+Yyic4kC2x
 VYWUZw7fjSAP4r0W/RZXkEqDGDDWEGCUHLfb0gvNUQ4mkfk0NFO9j8pRyMujnScvHHPboKrzIB4
 v+WpSlsCnXhGxSbrvmbSlYWGf6W16NT2brYLp7eKkhjg8fxYF6BrZccapNdASkjLmT98oeLL4ta
 zRQrC
X-Developer-Key: i=magnusleatti@kernelriot.com; a=openpgp;
 fpr=A9BD1875665C1BAF2D891115CBB099EA04056326

Teach the script to walk directories recursively and look for files
named the same way as in arch/x86/kernel/cpu/microcode/intel.c
(06-4f-01). Also accept the .initramfs suffix Debian and Ubuntu use
for early loading.

Now it is possible to pass Intel's repository[1] to the script and keep
Broadwell-X in the list the next time it's regenerated.

Suggested-by: Dave Hansen <dave.hansen@linux.intel.com>
Signed-off-by: Magnus Leatti <magnusleatti@kernelriot.com>
Link: https://github.com/intel/Intel-Linux-Processor-Microcode-Data-Files # [1]
Link: https://lore.kernel.org/all/3b699431-5233-4144-834b-4054cdd1a32b@intel.com/
---
Dave suggested this in the Broadwell-X thread [1].

I tested it against every release tag in Intel's repo. Given the
top of the repo, it prints the same header as the old script given
both directories.

The only differences were in four releases from 2023 where Intel
shipped older revisions in files ending in _DUPLICATE. The new
script skips those.

I also tried the microcode packages from Debian, Ubuntu, Fedora
and openSUSE. No difference there. Without .initramfs in the regex,
Debian and Ubuntu would lose 21 images, 06-4f-01 included.

AFAICS this is the simplest fix we can have now. It only touches
the script, nothing that gets built, and leaves the way revisions
are picked alone.

Without this patch, the next time someone at Intel regenerates the
list, anyone with Broadwell-X, me included, goes back to "Not
affected" whatever microcode they run.

[1] https://lore.kernel.org/all/3b699431-5233-4144-834b-4054cdd1a32b@intel.com/

Thanks,
Magnus

 scripts/update-intel-ucode-defs.py | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/scripts/update-intel-ucode-defs.py b/scripts/update-intel-ucode-defs.py
index 9d6cc2c60..ef743ede0 100755
--- a/scripts/update-intel-ucode-defs.py
+++ b/scripts/update-intel-ucode-defs.py
@@ -24,6 +24,9 @@ expected by intel-ucode-defs.h.
 Usage:
     ./{script} /path/to/microcode/files > /path/to/intel-ucode-defs.h
 
+Directories are searched recursively for files named like microcode
+images (06-4f-01), so the top of the repository can be passed as is.
+
 Typically, someone at Intel would see a new public release, wait for at
 least three months to ensure the update is stable, run this script to
 refresh the intel-ucode-defs.h file, and send a patch upstream to update
@@ -36,6 +39,8 @@ justification.
 SIG_RE = re.compile(r'sig (0x[0-9a-fA-F]+)')
 PFM_RE = re.compile(r'pf_mask (0x[0-9a-fA-F]+)')
 REV_RE = re.compile(r'rev (0x[0-9a-fA-F]+)')
+# Debian and Ubuntu name early-only images ff-mm-ss.initramfs
+UCODE_NAME_RE = re.compile(r'[0-9a-f]{2}-[0-9a-f]{2}-[0-9a-f]{2}(\.initramfs)?')
 
 # Functions to extract family, model, and stepping
 def bits(val, bottom, top):
@@ -73,6 +78,16 @@ class Ucode:
         return "{ .flags = X86_CPU_ID_FLAG_ENTRY_VALID, .vendor = X86_VENDOR_INTEL, .family = 0x%x, .model = 0x%02x, .steppings = 0x%04x, .platform_mask = 0x%02x, .driver_data = 0x%x }," % \
                 (self.family, self.model, self.steppings, self.platforms, self.rev)
 
+def find_ucode_files(paths):
+    files = []
+    for path in paths:
+        if not os.path.isdir(path):
+            files.append(path)
+            continue
+        for root, _, names in os.walk(path, onerror=sys.exit):
+            files += [os.path.join(root, n) for n in names if UCODE_NAME_RE.fullmatch(n)]
+    return files
+
 def main():
     parser = argparse.ArgumentParser(description=DESCRIPTION,
                                      formatter_class=argparse.RawDescriptionHelpFormatter)
@@ -86,7 +101,7 @@ def main():
         print("Error: iucode-tool not found, please install it", file=sys.stderr)
         sys.exit(1)
 
-    cmd = [iucode_tool, '--list-all'] + args.ucode_files
+    cmd = [iucode_tool, '--list-all'] + find_ucode_files(args.ucode_files)
 
     result = subprocess.run(cmd, capture_output=True, text=True)
     if result.returncode != 0:
-- 
2.56.1

