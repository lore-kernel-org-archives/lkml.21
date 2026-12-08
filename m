Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765898;
	b=0UaZw7IuiiJBelbpB9WKOHlKjRuQnVfhoSwyuc4/Zv3hXUcT6bCMlNSYWPkcRrKfNhoV
	 xdA3oa5lb2fexl8wsGSLDiIuHAvjomuhxe/CvTkUFP5V5gbNBO4YnVIfiH/4Xu5/SwcTU
	 DjphCcWEvuEeGmPaMDr0IyRZFPqCMe6klsFkWpUvuO10qJ8YBZ21xBKdAJvdDT6ry6LBP
	 HfOQfJJnTqyyDVSWzIlcH8Cq6GD59JhPFfaxrooZ2MidFP9B2xydcbXXfajclelQGoNOh
	 V+SYyBwRpBvF0GmtWfLAbJ6dbxroKm0VhmwmkxYqOFlY/MMTps3oXO4kI0CdHj1QKNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765898;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=kB60IkJxWTg3orp33zt7wM12zPOIaZYyvyPQGJ/QFW4=;
	b=fP5P8wf4vbv2NBEyia67rAl9S0KfslWRGFDkbGM1nEM/GUqFFFosAoDy3dmoL6aYEGrA
	 wsCHniIHF2vz5Bi2/QTQmcBdMaSpRpM931lR9rDwQ085/Yd9xiA7JdxD2uZWGl/bAujVf
	 Br8buVF/no9WUX6w4RpYTspzb1Zp1suBpuBq4igO5SKNNPCat15FLX20LAv6fZNEY+VA2
	 d76KpuLoVDPWYf3+RL5BgGnyYuoNuO6krAxQOsoDY9sB8kqa2CiKvZ7CMU1T3ZTo//IMj
	 jWi/zbbacmTuExKNGoSnfnI9iB2JwibkRFdnCGyQOKu84kUksNMXMAkPbLnLBsxJw/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=wqKkVGa2;
	arc=none smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08247606A6A5
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 21:38:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08247606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=wqKkVGa2
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b4d26094beso3256237b3.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 13:38:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796765897; x=1797370697; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kB60IkJxWTg3orp33zt7wM12zPOIaZYyvyPQGJ/QFW4=;
        b=wqKkVGa25Yd9irAuhSvu6818LgSC9V+DLvC5POjQ9OaVOR6WUH9/E0NmwxAS3T/GS8
         61MG2WPLbCW52E7nld1/9DRTLUffWY3S/3WjZno0dpEW7gO9/MxzkmPhTeqlPboh51pv
         OxPD7DFrfqRZfjrTvG/8ZPtMkfv1jQ+JBYlmA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796765897; x=1797370697;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kB60IkJxWTg3orp33zt7wM12zPOIaZYyvyPQGJ/QFW4=;
        b=ODmB/Mxg/46znaqufF4rpgCrln/f5q4FWQEe/6W3KvRjeDkvsiajW2SzRvMAE6rEyA
         21Cg1rJbtMMaqLsqDIwQ7bXG7sMx0KzxfloT+UwfNDISaCPsun/uFx3e7e+rRKCprgBj
         ll2IXhg72akm5Ifil62WBuFzqskQ+uZPNmenfeUsfH0MblgR23RTTOH4goEgOjIKUtQw
         i15oy9KvLSG2u/MXxGauPhjjMAkJ52JrIhnTVjeZYj39o4NWNxsspOpU9ek63zWzN7lq
         xouXgQ/u4VrmygCXHAfxN7kQmQ5jdMlxBvE5CqWd73gP/ydRDYCd0bFHedvpK7t+YO5F
         xuLQ==
X-Forwarded-Encrypted: i=1; AL+hErFdBRxahr8pzMRx2Kb80akGQPThCXMXCPUCbwiWXFt+yjLAqiPBUPjsk6aElmbAgcirm23ECSwbCNll33A=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0B8m9stLQFRda/DXbdZ913ELtmU0PE46uPAdhL0z14UtFHN72
	eILQE6HktjCn5pGsVYRB1M7QXulbG+8+1DATbR2h9oaI0ITrxv1XAs9RzBxguUoi9yo=
X-Gm-Gg: AZFdTZf2VaZM/dZ924IDjmj3JotBiOMQRnnSDpimx8C8gZCHwJLTjcOT/MzzBGz0EDB
	h9xl3MbymUV2Mk9pn2l2wMqaoPJBlhfeMJ9gn9sN/CoQG68PP0Ah/6iYdD+j4nclviIs1WYUQ7p
	U/A2NcKQC2YEvbX1il3MhIQpW46kNUplza0mYd0Y7FuCbR4M+iBfCMIW2i1faDNAJ1Pb1WTGnzC
	mJbms7aIVBgi+BL6vJCKFmFA4ol6kPYEyZTG4sGLccKxC1Vb80B6u0uxpWJrbofaszWRMUHPzQ2
	3uf6XTmlMhjBCP+iZMDKIXAcHqCEMZkf9/AZj/NM8risvzqghR3GcCzpmRHuxPDiTTCydQO/JIX
	GrK+QO8uHD8OS7k2iU1AbQoS/ffqy2ikT3i1IDVX1n14Z0dZkF1KqtL3BzCMEW6Y8YCpS5khTkj
	fSD3ftpLlHCzrPnkcKJyd2rGiWbs0EJH9xAVlqZ25nkpwiztkx2ohMnNNB6YcvVk6XOvJBtbCnu
	GjAWh/YwJPzDYcbLlyBQ2A7fYc0oRixt5bYXdQNLJPLyLJho89hYokIWSTkf3r04zBOYr/RDvxJ
	7ntPRzGPq4kKGxD5/wCsFa/8enKgYeMrDLviDGHRDsdsQXDiRjaiVDrNPdlxHJfQcNR7VPSHPCs
	+DN2t/8FalixTrLuc1TrChTc4Qwx5KDmNjpXn0ek941tZ9YZLlvl50N6lODQlhecul9Ni16zMtX
	z1n995e3GQTFeZ4FHuyP5gQ5/0DKesEYVuZYCt3X9I3DyHGaO+QuIThoJCWeTnsckRpvTJYPyZc
	y4h30cQehKRA8wurmY=
X-Received: by 2002:a05:690c:4342:b0:8b4:e51a:c4f7 with SMTP id 00721157ae682-8b735b8b5aamr2049767b3.60.1796765896831;
        Tue, 08 Dec 2026 13:38:16 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366dec83sm1530087b3.36.2026.12.08.13.38.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 13:38:16 -0800 (PST)
Date: Tue, 08 Dec 2026 16:38:14 -0500
Message-ID: <2eca4e934dd7aabb5f39e80e8f7b2b2f55e76572.1796764253.git.chris@chrisdown.name>
In-Reply-To: <cover.1796764253.git.chris@chrisdown.name>
References: <cover.1796764253.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v3 3/3] Documentation: kdump: Mention that the crashkernel
 offset must be aligned
To: Andrew Morton <akpm@linux-foundation.org>,
    Baoquan He <baoquan.he@linux.dev>,
    Mike Rapoport <rppt@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>,
    Shuah Khan <skhan@linuxfoundation.org>,
    Randy Dunlap <rdunlap@infradead.org>,
    Pasha Tatashin <pasha.tatashin@soleen.com>,
    Pratyush Yadav <pratyush@kernel.org>,
    Thomas Gleixner <tglx@kernel.org>,
    Ingo Molnar <mingo@redhat.com>,
    Borislav Petkov <bp@alien8.de>,
    Dave Hansen <dave.hansen@linux.intel.com>,
    x86@kernel.org,
    "H. Peter Anvin" <hpa@zytor.com>,
    linux-doc@vger.kernel.org,
    kexec@lists.infradead.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com,
    sashiko-bot@kernel.org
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

kdump.rst says that if the start address in crashkernel=size@offset
isn't aligned to the architecture's alignment, the space below the
alignment point is wasted. That isn't quite true even for s390, which
rounds the start address up, since the reservation then just starts at
the next aligned address and the memory below it stays usable. But x86,
arm64, riscv and loongarch pass the offset unchanged to
reserve_crashkernel_generic(), which actually has different behaviour.
It, instead, simply reserves nothing at all, which is quite different
from what the docs say.

So, let's document the rules here to avoid confusion and a missing
kdump when it's needed.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/admin-guide/kdump/kdump.rst       | 15 ++++++++++-----
 Documentation/admin-guide/kernel-parameters.txt |  4 +++-
 2 files changed, 13 insertions(+), 6 deletions(-)

diff --git a/Documentation/admin-guide/kdump/kdump.rst b/Documentation/admin-guide/kdump/kdump.rst
index 7587caadbae1..b0c270ba66e6 100644
--- a/Documentation/admin-guide/kdump/kdump.rst
+++ b/Documentation/admin-guide/kdump/kdump.rst
@@ -264,10 +264,14 @@ crashkernel syntax
 
          crashkernel=256M
 
-   If the start address is specified, note that the start address of the
-   kernel will be aligned to a value (which is Arch dependent), so if the
-   start address is not then any space below the alignment point will be
-   wasted.
+   If the start address is specified, it has to be aligned to a value which
+   is arch dependent. For example, it is 1MiB on x86, and 2MiB on arm64,
+   loongarch, and 64-bit riscv. If it is not aligned properly, nothing will
+   be reserved.
+
+   However, note well that on some architectures like s390, unaligned start
+   addresses are rounded up instead, and the reservation starts at the next
+   aligned address.
 
 2) range1:size1[,range2:size2,...][@offset]
 
@@ -341,7 +345,8 @@ Boot into System Kernel
 
    On x86 and x86_64, use "crashkernel=Y[@X]". Most of the time, the
    start address 'X' is not necessary, kernel will search a suitable
-   area. Unless an explicit start address is expected.
+   area. Unless an explicit start address is expected. Note that X, if
+   explicitly specified, must be aligned to 1MiB (0x100000).
 
    On ppc64, use "crashkernel=128M@32M".
 
diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index dce9b8f3ae98..91592d86e998 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -1061,7 +1061,9 @@ Kernel parameters
 			upon panic. This parameter reserves the physical
 			memory region [offset, offset + size] for that kernel
 			image. If '@offset' is omitted, then a suitable offset
-			is selected automatically.
+			is selected automatically. Some architectures require
+			offset to be aligned, and will fail to reserve anything
+			if it is not properly aligned.
 			[KNL, X86-64, ARM64, RISCV, LoongArch] Select a region
 			under 4G first, and fall back to reserve region above
 			4G when '@offset' hasn't been specified.
-- 
2.56.1

