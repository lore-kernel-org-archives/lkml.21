Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273026;
	b=WdlmsUr/1bUud4XkV6OSwZGhDIjvFT0gmmp2qXF+XR7wWwXW/8dnLwWAbLoKeLJrHM02
	 6CtTAuv32EOkB94oNWktI8g4rGoGcG973kKaCX/M5UubJu8tSv8iwplwpuY2l2IeJBqvH
	 E2DGstWcmbONEpkgBzBxdkwS6yXjwWz5gGQcKKa1SMXbXkyh7J9jMT8s8lZcvFAtud1FU
	 KTigSeboaSFP6c0l4lCkwFp7C9pV94N0NmhRLmmp6Sfeh65iIoYHkmir9Z18eqFvkl5eR
	 vOXxGWszqKpQJpaQHXShQaWT5YqTmQD+H7+32hDg48ydt8XIdSsq2LCZCN2AFbMF4MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273026;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=U5iyHeYKV5zBr4jD5AI+9dzUh/kLMIqoYpycMKlP2TU=;
	b=GxMQ70j5329sYiZwf59ANkEwLGF4kxRbLvQLlj3yYsdX7hHnbEgCqap9V35pmUBhHuaF
	 rjAKOQet6D2Kd8tTVUfGj+GWAM2HLWQc9E15XDPdGwm6SZctIwcxOuE8XCKaGOpxUvOEw
	 kF4ltLwKS1ochCCgYuUs9Snlncivb9Zs6KjdLnePsM20edBgK2Kwdv7Dl9fn11o9EWVSf
	 4KZBudcczaMiBMcZ8cyhMuvprNH4LYUAWIiswKMZcffLbeGTLqPj3Fs8ilwvk/07DsVJo
	 r999cCRM5gg8+xKKeU1aGAR1HMvgWINoaCgZ+aUSIyzI48CH78pFc7pQWKFl6b9j9VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=btzysfhR;
	arc=none smtp.remote-ip=209.85.160.70
Received: from mail-oa1-f70.google.com (mail-oa1-f70.google.com [209.85.160.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CBCD606A683
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:30:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CBCD606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=btzysfhR
Received: by mail-oa1-f70.google.com with SMTP id 586e51a60fabf-49dd26d6f07so2975956fac.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:30:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797273025; x=1797877825; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U5iyHeYKV5zBr4jD5AI+9dzUh/kLMIqoYpycMKlP2TU=;
        b=btzysfhRJ2mYXOW3NB97abgOA4WFZqyCNdUwoCZ20sWloEAwJ0okjLXJ+nXmw5G2a+
         VextCX3AMLUVfTYY+gi3IA71A6UUAfzEGx/3i6mKMruWwtupiQkLB2O/Aj3FjhHsPoPj
         D5eNHQKbTuNwiaRntq5z2kGYMptvQgCFdgqGYcOGqs7opjy4mWTNdhxG5ap10Vn0FYFw
         wSepQbWzaqWKXc/pgnrJilDKZb0P1KGujKXNCtdYZ693KXQyD6tW1OPbrtyZBf/LU/Yf
         +B0YfSsp/J/yQg/cXEypxu9+zt75Rg+UoUgwmkMMz3MO7omKdj0ETaUhEuGDpoLpvU6I
         J/DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273025; x=1797877825;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U5iyHeYKV5zBr4jD5AI+9dzUh/kLMIqoYpycMKlP2TU=;
        b=0llS2Lh0FZaSBU8kTm92+1JcQhJrN9yRpTqAjaY5RPCz63ejxkyIS+T7dgW7MaBbAq
         xhpplnrOp3ft8yOoXgoaCqHf3et24Z+hQSIqmPOnBfxRWtSbRzGFUn2G+MEjEYThdMlX
         PgYFxxBiAec/FuA4ylbh45lyAUQ37yHkbw7eLqDGsZ1sxhDySUJXjbo4XSkg8WIfxXYa
         TsFZJnhU0DOfk7yNrcXQttRnoRXCDLDElzy6Rw5MvRGGRa7g5M27fhSlmxm2GZ+UdZfn
         rLUP9fdZy52U+X1u8IxroAZE2UGGZXzceEPqnpmzoVNJamt8Kiwsl8QoY3ulpr8bfNKh
         jJrQ==
X-Gm-Message-State: APuU4Z/pi0RAm7YbSf6ehTu9bBvXXIiX7H5BmqbMlYTcRRwe3UPaDi1p
	tT73cjj2ABqcSbiCM9Fre4bSZhU3FfUK68jNKCNeJS7NxpAbxyYs0q7Sys49+DV0NwODOJ91lHA
	mqh+IaN/+AYDOVLr4GiulnHnYzjD3pSQRTUpbC4AVO46WTAKNeL0kvMOPPcuncfPY0t7IchMweH
	rTzadyXwiYWT7SFUpCBJzxXcCvj3fxeXOKgl0BKFj5aOqqNR5YJnR+384=
X-Received: from iofz11-n1.prod.google.com ([2002:a05:6602:850b:10b0:9ca:bcca:dd8b])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:150b:b0:71a:fb0f:810c with SMTP id 006d021491bc7-71c623d19d4mr7025128eaf.63.1797273024978;
 Mon, 14 Dec 2026 10:30:24 -0800 (PST)
Date: Mon, 14 Dec 2026 18:29:26 +0000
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
Message-ID: <20261214182938.3188494-8-dmatlack@google.com>
Subject: [PATCH v2 07/18] selftests/liveupdate: Support kernel modules in vmtest.sh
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

Add TEST_MODULES to vmtest.sh test definitions. vmtest.sh builds the
modules in the Makefile's TEST_GEN_MODS_DIR against the test kernel,
and places the listed modules at the root of both kernels' initrds,
where the test binary can load them.

The modules are built with MO= so that their build output goes into the
workspace rather than the source tree. The kernel's own modules are
built too, since external modules need Module.symvers.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 tools/testing/selftests/liveupdate/vmtest.sh | 24 ++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/tools/testing/selftests/liveupdate/vmtest.sh b/tools/testing/selftests/liveupdate/vmtest.sh
index 02c16b3ecf38..3d7be794be6e 100755
--- a/tools/testing/selftests/liveupdate/vmtest.sh
+++ b/tools/testing/selftests/liveupdate/vmtest.sh
@@ -21,10 +21,13 @@ KEEP_WORKSPACE=0
 #   TEST_BINARY          Test binary to run, as named in the Makefile
 #                        (default: the test name)
 #   TEST_ARGS            Arguments for the test binary in both stages
+#   TEST_MODULES         Kernel modules to place at /<module>.ko in the
+#                        initrd, built from the Makefile's TEST_GEN_MODS_DIR
 #   TEST_QEMU_ARGS       Extra QEMU arguments
 #   TEST_TIMEOUT         Timeout for the QEMU run
 #   test_check()         Host-side check, run after the test passes in the VM
 TEST_ARGS=()
+TEST_MODULES=()
 TEST_QEMU_ARGS=()
 TEST_TIMEOUT="30s"
 
@@ -152,6 +155,11 @@ function build_kernel() {
 
 	$make_cmd "$kimage"
 	$make_cmd headers_install INSTALL_HDR_PATH="$headers_dir"
+
+	# External modules need Module.symvers
+	if [ ${#TEST_MODULES[@]} -gt 0 ]; then
+		$make_cmd modules
+	fi
 }
 
 function mkinitrd() {
@@ -161,6 +169,8 @@ function mkinitrd() {
 	local output="$workspace_dir/build"
 	local init="$output/init"
 	local test_binary="$output/$TEST_BINARY"
+	local extra_files="$workspace_dir/cpio_list_extra"
+	local module ko
 
 	# Build the test binary and the init process, from scratch since the
 	# workspace may have been used for another architecture
@@ -169,6 +179,18 @@ function mkinitrd() {
 	$make_cmd -C "$test_dir" NOLIBC=1 OUTPUT="$output" \
 		KHDR_INCLUDES="-I$headers_dir/include" "$init" "$test_binary"
 
+	# Build the test modules against the test kernel, and place the ones
+	# the test needs in both initrds
+	: > "$extra_files"
+	if [ ${#TEST_MODULES[@]} -gt 0 ]; then
+		$make_cmd -C "$test_dir" KDIR="$build_dir" MO="$output/modules" gen_mods_dir
+	fi
+	for module in "${TEST_MODULES[@]}"; do
+		ko="$output/modules/$module.ko"
+		[ -f "$ko" ] || fail "Module $module was not built"
+		echo "file /$module.ko $ko 0644 0 0" >> "$extra_files"
+	done
+
 	# init passes these to the test binary in both stages
 	echo "${TEST_ARGS[*]}" > "$workspace_dir/test_args"
 
@@ -181,6 +203,7 @@ file /init $init 0755 0 0
 file /test_binary $test_binary 0755 0 0
 file /test_args $workspace_dir/test_args 0644 0 0
 EOF
+	cat "$extra_files" >> "$workspace_dir/cpio_list_inner"
 
 	# Generate inner_initrd.cpio
 	"$build_dir/scripts/gen_init_cpio" "$workspace_dir/cpio_list_inner" > "$workspace_dir/inner_initrd.cpio"
@@ -196,6 +219,7 @@ file /test_binary $test_binary 0755 0 0
 file /test_args $workspace_dir/test_args 0644 0 0
 file /initrd.img $workspace_dir/inner_initrd.cpio 0644 0 0
 EOF
+	cat "$extra_files" >> "$workspace_dir/cpio_list"
 
 	# Generate the final initrd
 	"$build_dir/scripts/gen_init_cpio" "$workspace_dir/cpio_list" > "$initrd"
-- 
2.56.1.987.g2ec0ab4260-goog

