Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.126.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676568;
	b=lyX6m5TWRrV+ReyP9zAbe8ntCNgrbZs9Z6v7udXoMbYMVYhC0yj8v9sQFKUyhKXjiqmk
	 GN8fGWabvJTsDGWz/bCyGH5JPtFdtXnsg5/DAA+z7bjzsGBv/p0UZd3qQNdDu8WJspPb6
	 JlIYl+NC+jRXAOQZOOdwqOP2po+ldIFQXq1mGFMzXv0AKapzXjI8bjQI8P2C4ONCWvRWS
	 n87Qwoxx2qRXUOEx+oTSVvQFH1Ugf42oRmcIHsik+NdAevu4BGfWF9LopgBOtFYYIZhzz
	 IK46ufysrYbwRzVEFVTLkj06W5x9ibArFWUaZRTMzPz3vESYEcpoij+7nNbqF790K5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676568;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=mk8Wtktvk8A1poIqeVcZ4L6sqB0kmFPhJ2i0BkzCu+Q=;
	b=WnF/KWQQhI0UnclviwKTaEDi1baMPMCv3Qx7/S1toJIsxzmYDbumjA9hi9RXe2MYZNxe
	 Hd+8saTym5KQuUCR3Vr/FE5aEX5CTGEByJ6LtI4VAhZfjerjOs1yhvjCm/Oa5S/H6CGlU
	 w1JoUuvPUZnzOk6G6CB0wrZ4dD9vkFNP17wcJsiEVrmYnaKWfIsJ2L63mObGjEfieewEg
	 E3854AKsLN8CLHrd+E185VhrQ1VMgHFUlPE4CS1XAbQ6I3ArLxX56vaeV9FtYpuhIVgAZ
	 4q1BB1aynh10v3NAYaDO6E7bnmrncwEJojk4Dh5wT4QZyuq2sP+BjOU7/QBRGWRqcVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=weissschuh.net;
	spf=pass smtp.mailfrom=weissschuh.net;
	dkim=pass header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=U0ZISEdv;
	arc=none smtp.remote-ip=159.69.126.157
Received: from todd.t-8ch.de (todd.t-8ch.de [159.69.126.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A268606A6A2
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 20:49:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A268606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=U0ZISEdv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1796676553;
	bh=pUzHw96R8GaOnJ96qcDIqS4TI+t22VVghEXEQy6dg5c=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=U0ZISEdvELFXBEYmLJffDNITtwrWDs3stiOvYKx8PxitXmUsuUsUWfD0+jaRTN0dU
	 q2gos6M3AKRyIyIWR6UEV2M6Zig/cQzRp/3Ry8I29ML0KHbJzicLbRMZ5578U1Ke0A
	 HTs9mwecM6jxC1qgaTC+r7BpTkoJLsNL7gy6Q5iI=
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
Date: Mon, 07 Dec 2026 21:49:09 +0100
Subject: [PATCH v3 1/4] tools/nolibc: derive clang target flags from ARCH
 if CROSS_COMPILE is not set
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261207-nolibc-fcntl-v3-1-71bcb94f63e8@weissschuh.net>
References: <20261207-nolibc-fcntl-v3-0-71bcb94f63e8@weissschuh.net>
In-Reply-To: <20261207-nolibc-fcntl-v3-0-71bcb94f63e8@weissschuh.net>
To: Willy Tarreau <w@1wt.eu>
Cc: linux-kernel@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>, 
 Danish Khateeb <danishkhateeb03@gmail.com>, 
 David Laight <david.laight.linux@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796676552; l=1356;
 i=linux@weissschuh.net; s=20221212; h=from:subject:message-id;
 bh=pUzHw96R8GaOnJ96qcDIqS4TI+t22VVghEXEQy6dg5c=;
 b=1o32/M0tnYDSX5TMcRtZ2lbBk/6meJvuf/sM3ACsRE9D7OrEfqXVdj71ygbupJASNQ8uJD0ad
 iY/Pbu3jA+YCD2Oxb4kOQp/69DG5eXYIXyfVO5wXMtUIw86Td1pt4H3
X-Developer-Key: i=linux@weissschuh.net; a=ed25519;
 pk=KcycQgFPX2wGR5azS7RhpBqedglOZVgRPfdFSPB1LNw=

The clang --target= flags are important to make sure that the UAPI
headers match the clang's architecture. If they don't match the
header test compilation may fail spuriously.

Currently the --target= flags are only derived from the CROSS_COMPILE
variable. This variable may not be set for native builds or for native
LLVM builds. Currently this works by chance.

Fall back to ARCH to determine the --target= flags if CROSS_COMPILE
was not set. ARCH is always set.

Signed-off-by: Thomas Weißschuh <linux@weissschuh.net>
Reviewed-by: Willy Tarreau <w@1wt.eu>
---
 tools/include/nolibc/Makefile | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/tools/include/nolibc/Makefile b/tools/include/nolibc/Makefile
index 0880be0f6ef5..20160f3f9547 100644
--- a/tools/include/nolibc/Makefile
+++ b/tools/include/nolibc/Makefile
@@ -122,6 +122,14 @@ headers_standalone: headers
 CFLAGS_s390 := -m64
 CFLAGS := $(CFLAGS_$(ARCH))
 
+ifneq ($(LLVM),)
+ifeq ($(CLANG_CROSS_FLAGS),)
+SRCARCH := $(ARCH)
+include $(srctree)/scripts/Makefile.clang
+CLANG_CROSS_FLAGS := --target=$(CLANG_TARGET_FLAGS)
+endif
+endif
+
 headers_check: headers_standalone
 	$(Q)for header in $(filter-out crt.h std.h,$(all_files)); do \
 		$(CC) $(CFLAGS) $(CLANG_CROSS_FLAGS) -Wall -Werror -nostdinc -fsyntax-only -x c /dev/null \

-- 
2.56.1

