Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785189;
	b=ShlYCcYSaifzcWx+uhc4FNCodLxpFVJi3R1iLN/UQ3vxQNSB11raGBmjVXYESFk8yka6
	 5A6BT65AOQ9Un2bj48FviFpJavgMN9gxBSIbMfhLChP+Ag/0tKo4K6xhlAvTb6IvodYk6
	 oL9DUv1fsBEbXu3ceOSA1HyqmCZyr9lgc9Cqp5IXAkLfu+r+NBAV4lw+dJ2rYJfqMWcP2
	 HyiUeBhXkMEtNl4paXCW3oyaMbn+z2uWBxDeMU/pZTcwSdA/sQ6hgMsI7owxg332NTU+a
	 6w6qHaDXq1sYITRvN2T9hlRtHKb/LZuomE7qvZqOIkFo28U8QKu6AHxK15PiJzkrapg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785189;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=SQYyGFXzCm7IwypWmUWoElA3I6944ee/CVOl38/qyDQ=;
	b=S3xYsC/SVe6O3VT6+Z0lFGXnJsnOUezpt5yZjR1OmRUbpszQapbl6q7ybXixO0r2hoMM
	 TJkz/WAxbY+vjR9ZgREljHKU9PVAeqVfEgT4a9fLhZ464AkfnAwzOiIS/ldIcVUV6chVi
	 FgSZXDCNFjreDjiMaDydWhqnf7qJSRlRHaZGVDij6VD+8WKXuPvmxazTXP5UpOW5BNJqb
	 rWuwSwYsq0HVxBjhnUF7Y3tPHMMV1QHyKLYmhvNQffcpwJCaQOzRmv5lYDcqR9rHxa6Nb
	 3pZV3vI5+6i7FYsVpNNUVQRrcpcb1jAI+JASh7xxN6qPXWwAcqUFG8+RTX/EwBn3C9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Jtxgk3lP;
	arc=none smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA64A606A320
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 02:59:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA64A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Jtxgk3lP
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-67da62357acso614993d50.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 18:59:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796785188; x=1797389988; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SQYyGFXzCm7IwypWmUWoElA3I6944ee/CVOl38/qyDQ=;
        b=Jtxgk3lPDDp8Aq5Kwkq9Tj06M1aOrDMa5yauKsVrv50a+lGKmuwHn7KSCkDBJu7Kga
         C9SogiA4Hfy4FideY7RwKF9CL5xyqzsVuGi2CTCo3ZJdpHkiai4hGyt45B8uGCEgeMvJ
         yIWKeKNAtMZztNPhWqn8P9Umchf9jBlSLYUFI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785188; x=1797389988;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SQYyGFXzCm7IwypWmUWoElA3I6944ee/CVOl38/qyDQ=;
        b=eesLNOa62OTj24nMuV2Vk6K3v71GJeUGFiJoNpbQY/X9BcPbyac52cx3W/ZxQRdCUv
         Itug6kthPrrW3FA+2XP1P67OUCkhbk5JZDpaVDU3ER21Bg3Pln1ApCQVN5cQtxWoSbN1
         rSuZ5unyagc39RvSuv97GY58z+ppvNDN5arjK+dHS6AnyMQgMVDZfNOhl2yVMpHRz950
         r+usqsDCnLm5vKXY0+IrVa70qdCtzmjyWDDX0hCLQwqwaPODDro6LsmODQa09BKrYZY+
         T89xCVYUcT4stj6x8YJup+1CfgQ7XCcau8Wu2GWpTs0u90GpAPEfEeWjWUQQnxGCwe0+
         4xcg==
X-Forwarded-Encrypted: i=1; AL+hErGoCvflrc/4lOwJORJ+NAuBy7AcYYWJR0MuD2/s/ZiXQDFN7qRgITCPrd8eP1r2oM407sbsROL9S9nfVQc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEp76CJnAr4GkC3+cPik48hJkWulmufaDjtq/5dOWgoDaTGU209
	Tf4pVKsOEcxVbJ0/yLsQgXqWbzTM9kqa4jyuJG+3yQ+Hs4pZGXrkaBE7wNmy7BEIlZg=
X-Gm-Gg: AZFdTZcSrDNIIFqEWHYh4dPGXUPAuyDyhRi2So/VIxqu1OInefCSsJJAWQCDXBGfZne
	a0Jt5qH61MRGWDrFyuF0VQD/SpgLq12YTeziH1/8lcZp3O5Yy7KRmUJs2tF+ct1rDOTeDY97z5H
	dnvtIR2DtvKmmWTOT9SIv1bvHDyYKarAyedgXVq45RyjIdJz/peIllWni9a3RKmCNxzjtibKN8G
	ZjuxRFGTqZtemcAI9oZs9Zu6HL8rg+heZWuwWoRMSpwm6A21T6SWZlrcivwC6K8GdjotvcQOx64
	PqxG3swZd5UK+p5SwXfm3k8jvwstNnFjmGoFIgrUMvqaB77lM8gMBhYTJpVoCP8wWwof6OFSmpl
	EBuEc3n96qM9Yy+dvjW8geswDs5VF8TsUr3JloCK7ta3dqzZ9+1QnqpuHjpAOmzF1Nm8O5RTCL2
	2qtCUT/8Zjjj9ttUpevdSMh2W3ZLQRkFKRJK4DgzP8WSyczD72xjjzGtmXCwi+NU2akLu2yaRZD
	3xKyFglYeq1+73XGy3o71lw0ZHtETWPZwSbymh7QUTAzniVC/84Vx8tcS+qo532fvUIliipWkRD
	ssfas+Jv4O6X5eU8F4spznbdsXKGWs4cx6Da/KlQ0oh+jIA1AwJGAhoY7P/Q74rKCaP1vIFQSZg
	7SC6G/9eL5rSMJUAikq17xyRK/JApjGNkwU4oPVe0Ju6XDryknaHnMSJpJLJoyx9apz1dnsLolH
	AO7hjnogsdbw/1tFlAtrZSAl8i9bwTZkjalBzdCjJ75obJAawR0shZKP9r/p/8u6ja4fvhpTKGx
	Cp7YgMhWxy133CkOmc=
X-Received: by 2002:a05:690e:1389:b0:67d:ae4c:1124 with SMTP id 956f58d0204a3-6802d929a2amr617983d50.7.1796785187665;
        Tue, 08 Dec 2026 18:59:47 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802c369eb4sm745046d50.1.2026.12.08.18.59.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 18:59:46 -0800 (PST)
Date: Tue, 08 Dec 2026 21:59:44 -0500
Message-ID: <c703bd46244910a2af6dda58277c4bb101204103.1796785170.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH] mm/memtest: don't overwrite KHO preserved memory
To: Jonathan Corbet <corbet@lwn.net>,
    Mike Rapoport <rppt@kernel.org>,
    Andrew Morton <akpm@linux-foundation.org>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
    Randy Dunlap <rdunlap@infradead.org>,
    linux-doc@vger.kernel.org,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    Pratyush Yadav <pratyush@kernel.org>,
    Pasha Tatashin <pasha.tatashin@soleen.com>,
    kexec@lists.infradead.org,
    kernel-team@meta.com
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

early_memtest() writes its patterns over the free ranges in memblock.
After a KHO kexec that isn't safe, because the memory that the previous
kernel preserved is not reserved in memblock until kho_memory_init(),
and the architectures that support KHO call early_memtest() from
setup_arch(), long before that. So with memtest= on the command line,
the preserved memory is overwritten before KHO has read any of it.

For example, on a 4G x86-64 guest, preserving a memfd through LUO and
then kexecing with memtest=1 gives:

    KHO: found kexec handover data.
    early_memtest: # of tests: 1
      0x0000000000100000 - 0x00000000ad800000 pattern 0000000000000000
      [...]
      0x000000013b400000 - 0x0000000140000000 pattern 0000000000000000
    KHO: failed to get preserved memory map
    WARNING: kernel/liveupdate/kexec_handover.c:1927 at kho_memory_init_early+0x53/0x170, CPU#0: swapper/0
    BUG: kernel NULL pointer dereference, address: 0000000000000000
    RIP: 0010:kho_bootmem_overlap+0x27/0x60
    Kernel panic - not syncing: Attempted to kill the idle task!

One doesn't have to ask for a memory test across a live update to get
here, since kexec --reuse-cmdline carries memtest= over from the running
kernel.

To fix this, let's skip the test on a KHO boot.

Fixes: d59f43b57480 ("memblock: add support for scratch memory")
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/admin-guide/kernel-parameters.txt |  3 +++
 mm/memtest.c                                    | 10 ++++++++++
 2 files changed, 13 insertions(+)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 0b3c140babd9..7159a96b81ed 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -4054,6 +4054,9 @@ Kernel parameters
 			fills the memory with this pattern, validates
 			memory contents and reserves bad memory
 			regions that are detected.
+			Memtest is skipped after a KHO kexec, because
+			it would overwrite the memory that the previous
+			kernel preserved.
 
 	mem_encrypt=	[X86-64] AMD Secure Memory Encryption (SME) control
 			Valid arguments: on, off
diff --git a/mm/memtest.c b/mm/memtest.c
index 520d41534cfa..1bdee49451bb 100644
--- a/mm/memtest.c
+++ b/mm/memtest.c
@@ -2,6 +2,7 @@
 #include <linux/kernel.h>
 #include <linux/types.h>
 #include <linux/init.h>
+#include <linux/kexec_handover.h>
 #include <linux/memblock.h>
 #include <linux/seq_file.h>
 
@@ -114,6 +115,15 @@ void __init early_memtest(phys_addr_t start, phys_addr_t end)
 	if (!memtest_pattern)
 		return;
 
+	/*
+	 * Memory that the previous kernel preserved is not reserved in memblock
+	 * until kho_memory_init(), so it is still in the free ranges here.
+	 */
+	if (is_kho_boot()) {
+		pr_warn("early_memtest: skipped on a KHO boot\n");
+		return;
+	}
+
 	pr_info("early_memtest: # of tests: %u\n", memtest_pattern);
 	for (i = memtest_pattern-1; i < UINT_MAX; --i) {
 		idx = i % ARRAY_SIZE(patterns);

base-commit: ac7c811188aff9c65e9ae64d876a5a7146e26fa2
-- 
2.56.1

