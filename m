Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797449540;
	b=3rUI1X7h1f0XCw3R1JuTv6bhpaaGduIL9iMLCzHbT7voJWfwgJuKR2oBnjUQcI5kj7JT
	 FwJ4bZj6g0ejXLSH8up7nEjQt24pK5gx5es+FTtxsuZu05RZ2N2CaxFgzCRu57cAYD0+V
	 rGxs5HRwE/mrlVv3O1XNzd/wTAjx5BjIuGGCaDtJ7Kntt/jH3alw+B9a3lQVFxs1XU17K
	 FsCjNLmyvxHSyaEy/6UEyu9/INBPSYDmAQkKurFZRkmm/YrlA0Gn9Rl1tDo51z0N0WX3T
	 lo3Zqc/z+9q0kWpdkd5/+/SiP7tI8dv6u4/M1c5L+wyc43SQozVx+t9RmyTbLyiWVIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797449540;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Spam-Status:X-Spam-Checker-Version;
	bh=HJG1w9FldETACNg+O5hWHM7SalHri1Qob/BdJfunr1M=;
	b=3FgFIZPb0hklzVBt0q/OAGEnTia0lpgyzf8QljOTeZROM9IAwL6rhJh7drEiEEacaJ1X
	 KFD51cvJLmANFqEfyrHHbiN/fo6OZwN17uVS9uqYhwkjXTpPrn+KRDi06KB2QnEenHJ2V
	 7zDz+/8QONTHO4dPDWHyWya8/l3krqcu4/O5SXCoNiDP4tbzsxUBA8NQj/aabzufe1QEU
	 HPjebFiL2rpL+mD1DSGg0+bHHjoZSrEuqn+rlmJV3ESuwazR9rMpFtfd0ZyYod5GgPtD/
	 qwyHXRTO+eEjjyYOUK4AiPR3fP8qRT1deM5yrMmozloqeTr34lRSUM7N0Qt26lqOXoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=TFNaX590;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 60BDC606A326
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:32:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60BDC606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=TFNaX590
Received: from UbuntuVM-22.efytirfs5hsengjwslc1ligxab.xx.internal.cloudapp.net (unknown [20.112.67.58])
	by linux.microsoft.com (Postfix) with ESMTPSA id 5071420B716D;
	Wed, 16 Dec 2026 11:32:13 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 5071420B716D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797449533;
	bh=HJG1w9FldETACNg+O5hWHM7SalHri1Qob/BdJfunr1M=;
	h=From:To:Cc:Subject:Date:From;
	b=TFNaX590bc02fF0+iCwthWpLQZDbdSutd1vxOyFaSyyxQE+xhx8aukoku7J1RYiSD
	 T36NLhPROh2ij3vIEiIjAj5TjeQtYcy75iNQ3PxlI6z2WK3fgFtUHsdAyL303OUW3w
	 MI/B8wWxqBk96KjDfycIXHn7RzWQQiVlmKbKt/7E=
From: Hardik Garg <hargar@linux.microsoft.com>
To: tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	x86@kernel.org
Cc: hpa@zytor.com,
	baoquan.he@linux.dev,
	rppt@kernel.org,
	pasha.tatashin@soleen.com,
	pratyush@kernel.org,
	akpm@linux-foundation.org,
	vgoyal@redhat.com,
	kexec@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] x86/kexec: don't write before an omitted command line
Date: Wed, 16 Dec 2026 19:31:54 +0000
Message-Id: <20261216193154.43677-1-hargar@linux.microsoft.com>
X-Mailer: git-send-email 2.34.1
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

kexec_file_load() accepts a zero cmdline_len, in which case the command
line buffer is NULL. setup_cmdline() still passes it to memcpy() and
then terminates the string at cmdline_ptr[cmdline_len - 1], which for a
normal kexec image is cmdline_ptr[-1]: the last byte of the boot_params
structure that precedes the command line in the same buffer.

That byte is padding and the buffer is zeroed, so the result is still an
empty command line, but the code writes outside the command line and
calls memcpy() with a NULL source.

When no command line is supplied or reused, the x86-64 bzImage loader
in kexec-tools passes a single NUL byte (cmdline_len == 1). By contrast,
u-root's kexec command passes a length of zero to kexec_file_load().

Only copy a command line that was supplied, and terminate the result
only when it is not empty. A crash kernel's command line still has the
trailing space of its prefix replaced by the terminator.

Fixes: 27f48d3e633b ("kexec-bzImage64: support for loading bzImage using 64bit entry")
Signed-off-by: Hardik Garg <hargar@linux.microsoft.com>
---
 arch/x86/kernel/kexec-bzimage64.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/arch/x86/kernel/kexec-bzimage64.c b/arch/x86/kernel/kexec-bzimage64.c
index 3aa77006adab..af5d957cd4e9 100644
--- a/arch/x86/kernel/kexec-bzimage64.c
+++ b/arch/x86/kernel/kexec-bzimage64.c
@@ -86,10 +86,14 @@ static int setup_cmdline(struct kimage *image, struct boot_params *params,
 			len += sprintf(cmdline_ptr + len,
 					"dmcryptkeys=0x%lx ", image->dm_crypt_keys_addr);
 	}
-	memcpy(cmdline_ptr + len, cmdline, cmdline_len);
-	cmdline_len += len;
+	if (cmdline_len) {
+		memcpy(cmdline_ptr + len, cmdline, cmdline_len);
+		len += cmdline_len;
+	}
 
-	cmdline_ptr[cmdline_len - 1] = '\0';
+	/* Terminate the line, replacing the trailing space of a lone prefix. */
+	if (len)
+		cmdline_ptr[len - 1] = '\0';
 
 	kexec_dprintk("Final command line is: %s\n", cmdline_ptr);
 	cmdline_ptr_phys = bootparams_load_addr + cmdline_offset;

base-commit: d74658b96e25068f71203c4be3d2c2c827f8b10c
-- 
2.34.1

