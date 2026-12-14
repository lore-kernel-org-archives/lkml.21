Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273025;
	b=UblhxjgnP0ctScELzxAJ8dV5Wp58rB0/bLbPf1Wtbb/U0HlPrDWgUhSlh2qNX3Q4OOt5
	 fUcYVDAqS2d5/VchwBmYA3mS2rzVSq4XuMkfJ0lfbp8iwus0OYT9+5cq6+j6JBDxNvaVb
	 7Mcdn2bEyBL5UXN7NpaNl++d1Fku7WvgLy+JYNkvgh5silBmcZOBw/i7sGZRtYIVCCSnI
	 po6VYrQZt9jlzEJU7wvTXTDYio13wm6AifD4W0b7z6Wk3nZh4IkY3c19ZDNrnHVQLSYGT
	 7wBeYf6heiEfEql2sfVFC6I1ayJYUEEVRREXEbzJiuyJAs4XyPTaI3DlikCvyM1HyQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273025;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=uG+knrrdYp6vc51gJDb22Wp3YDg5IIPq1nz6hrYt8R8=;
	b=Ic3BS1UuXlGUmLvWz67FOWtxSATZxEbtSfnpFy1NAFGzMRZnHHYIYCUMj5GOKGR7L1UD
	 LZuBJ5ZrkrhQnFOVHXP1KB+QlZYcZ1w2T8suGMARQNbTH5YU0lhrNh1OVzEKdSqqGnF0B
	 uMR9QQHwh479PF6qn2SEshDGHDnoU37aceMIwdLmfBqs9Y+CZE2V7WzjvN8MTa8sB9B1u
	 Wwr+k3HmuiT+4UkXKwl6HJn/WXvSd8ls/50ywVVYmQREcZvJHp3J97dwJI0ppSlEXeGPv
	 kvoi1Yw01HYnoBYwPod2Bc+h768ZNYjBb0mMIqVr/I/mPYXMNZCVfD2URp/8nJ+ucdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DVWGSs8Z;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20FFF606A6BF
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:30:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20FFF606A6BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DVWGSs8Z
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4dab94dc3e7so4336325b6e.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:30:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797273023; x=1797877823; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uG+knrrdYp6vc51gJDb22Wp3YDg5IIPq1nz6hrYt8R8=;
        b=DVWGSs8Znw7K4eb/kfbSIvEE66B0pVF71Ue3vQOiwQnsRdBUXRPAinwB2FOLYBgs9Q
         oRpOfogdhqkxbDGs+lNa0qoq4Vdz33DqN0+qet7isUO3NpRzMQblRMCPWNwAKPodlkqB
         K+9g+mAXeizRVT4yNkGDGrgoXMSC+e9sJ+ZrgxF8vhdrZQOUgW3BCNNH4VPr3IYKmxik
         a179YZcd+bGwFhHurWj7ki3Lf+7jL3ZKQoF/sTe5hsu/v8dac3ulCXYIQUZOFqAnNOkD
         ovVxewb0Nx2d7ifQg6e5MuG4aOmK+VzzbPg6QbBI1Z90IkxSVbQnyFdXk5LASTQmA9pj
         wL0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273023; x=1797877823;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uG+knrrdYp6vc51gJDb22Wp3YDg5IIPq1nz6hrYt8R8=;
        b=jh6XUdDbl18hcQhow+7pEmb7BrYjVksM/trBXbFekCuDSotlBdS2mZu7l1IvRBnlW3
         UlINGEr1et4jdWdNpoQcVbyCbU+78/3U+pLJZNjsAGrRYd5e5060ypL1OTlXMP5PWCzg
         yktwiq2CW1/v1Ni8Z8911+58bFWp8olE3B+95YFSkFoHC4w0aKMtaGwNKCOHFGZQ80Re
         1ns8gexQyKbo5RF1Qs6TPLYW94LoIrLHJhv8V5yaytIxNlfjSFkk+l7WiL/kT8qI4m3+
         XVr8jDnaBJIWVTZr0VpgvgpjriJyaQ724BgJUmDXtW/+Zz5PEwdoY390PHxzTJKTaH01
         BD5w==
X-Gm-Message-State: APuU4Z8iY9taT0jB6rGECmQSbWXuBVbSk5u2/f81y0nt+z0sjo/YtOVD
	PupGIZMu+mc02ivoBvAZG+MEBYTCkRdNUHa7ZBgFufICPcX1D/aFA2T4bsFVb17nWEVOfUlwmie
	EGKt2Ra9ORn0jxtbv7FIXpK7kGiDmwPA4b1NDpgWKFZitfpAF2upjciEkTZO4TVjfUXFzxO2Bxu
	//zC79NbNJoTNcJGrZ0MIzqndyR7IkPasP6GaxBhO+OQaQ55typcD0cA8=
X-Received: from ilbdw17-n2.prod.google.com ([2002:a05:6e02:4111:20b0:54e:a7dd:848b])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:1c89:b0:71a:de26:e950 with SMTP id 006d021491bc7-71c623628a1mr7146273eaf.14.1797273022540;
 Mon, 14 Dec 2026 10:30:22 -0800 (PST)
Date: Mon, 14 Dec 2026 18:29:24 +0000
In-Reply-To: <20261214182938.3188494-1-dmatlack@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214182938.3188494-1-dmatlack@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214182938.3188494-6-dmatlack@google.com>
Subject: [PATCH v2 05/18] selftests/liveupdate: Build vmtest.sh's binaries
 with the Makefile
From: David Matlack <dmatlack@google.com>
To: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-pci@vger.kernel.org, linux-riscv@lists.infradead.org, 
	liveupdate@lists.linux.dev
Cc: Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	Alex Williamson <alex@shazbot.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	David Matlack <dmatlack@google.com>, Jacob Pan <jacob.pan@linux.microsoft.com>, 
	Jason Gunthorpe <jgg@nvidia.com>, Jordan Richards <jordanrichards@google.com>, 
	Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>, Mike Rapoport <rppt@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Parav Pandit <parav@nvidia.com>, 
	Pasha Tatashin <tatashin@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
	Pranjal Shrivastava <praan@google.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Samiullah Khawaja <skhawaja@google.com>, Shuah Khan <shuah@kernel.org>, 
	Vipin Sharma <vipinsh@google.com>
Content-Type: text/plain; charset="UTF-8"

Build the test binary and the init process for vmtest.sh's initrds with
the liveupdate selftests Makefile in NOLIBC=1 mode, rather than with
separate compiler invocations in vmtest.sh. The build output goes into
the workspace, and is removed first, since a workspace given with -w may
be reused for another architecture.

This leaves a single description of how the tests are built, so that
any kexec test added to the Makefile can also be run with vmtest.sh,
including tests built from multiple source files. init is now built
with the Makefile's CFLAGS rather than stripped and optimized for size,
which doesn't matter for the initrd.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 tools/testing/selftests/liveupdate/vmtest.sh | 36 +++++++++-----------
 1 file changed, 16 insertions(+), 20 deletions(-)

diff --git a/tools/testing/selftests/liveupdate/vmtest.sh b/tools/testing/selftests/liveupdate/vmtest.sh
index 6cbee44cd27e..8d465f969f8b 100755
--- a/tools/testing/selftests/liveupdate/vmtest.sh
+++ b/tools/testing/selftests/liveupdate/vmtest.sh
@@ -139,29 +139,25 @@ function mkinitrd() {
 	local build_dir=$1
 	local kernel_path=$2
 	local test_name=$3
-
-	# Compile the test binary and the init process
-	"$CROSS_COMPILE"gcc -static -O2 -nostdinc -nostdlib \
-		-I "$headers_dir/include" \
-		-I "$kernel_dir/tools/include/nolibc" \
-		-I "$test_dir/lib/include" \
-		-o "$workspace_dir/test_binary" \
-		"$test_dir/$test_name.c" "$test_dir/lib/lu_utils.c"
-
-	"$CROSS_COMPILE"gcc -s -static -Os -nostdinc -nostdlib		\
-			-fno-asynchronous-unwind-tables -fno-ident	\
-			-fno-stack-protector				\
-			-I "$headers_dir/include"			\
-			-I "$kernel_dir/tools/include/nolibc"		\
-			-o "$workspace_dir/init" "$test_dir/init.c"
+	local make_cmd=$4
+	local output="$workspace_dir/build"
+	local init="$output/init"
+	local test_binary="$output/$test_name"
+
+	# Build the test binary and the init process, from scratch since the
+	# workspace may have been used for another architecture
+	rm -rf "$output"
+	mkdir -p "$output"
+	$make_cmd -C "$test_dir" NOLIBC=1 OUTPUT="$output" \
+		KHDR_INCLUDES="-I$headers_dir/include" "$init" "$test_binary"
 
 	cat > "$workspace_dir/cpio_list_inner" <<EOF
 dir /dev 0755 0 0
 dir /proc 0755 0 0
 dir /debugfs 0755 0 0
 nod /dev/console 0600 0 0 c 5 1
-file /init $workspace_dir/init 0755 0 0
-file /test_binary $workspace_dir/test_binary 0755 0 0
+file /init $init 0755 0 0
+file /test_binary $test_binary 0755 0 0
 EOF
 
 	# Generate inner_initrd.cpio
@@ -172,9 +168,9 @@ dir /dev 0755 0 0
 dir /proc 0755 0 0
 dir /debugfs 0755 0 0
 nod /dev/console 0600 0 0 c 5 1
-file /init $workspace_dir/init 0755 0 0
+file /init $init 0755 0 0
 file /kernel $kernel_path 0644 0 0
-file /test_binary $workspace_dir/test_binary 0755 0 0
+file /test_binary $test_binary 0755 0 0
 file /initrd.img $workspace_dir/inner_initrd.cpio 0644 0 0
 EOF
 
@@ -268,7 +264,7 @@ function main() {
 	build_kernel "$build_dir" "$make_cmd_build" "$KERNEL_IMAGE" "$target"
 
 	local final_kernel="$build_dir/arch/$arch/boot/$KERNEL_IMAGE"
-	mkinitrd "$build_dir" "$final_kernel" "$test_name"
+	mkinitrd "$build_dir" "$final_kernel" "$test_name" "$make_cmd"
 
 	run_qemu "$QEMU_CMD" "$KERNEL_CMDLINE" "$final_kernel"
 	ktap_test_pass "$test_name succeeded"
-- 
2.56.1.987.g2ec0ab4260-goog

