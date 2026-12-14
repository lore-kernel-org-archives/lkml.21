Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273027;
	b=EyOBGLXrKkkhmFMCGMINX+syxu5v5h92WuNvFCzmGkfQ+67oyPu4tRFC8fi1Ci+R8WvF
	 3+69yWHXVgdWXtdXqH30+/vqCHlfrUCQ+eDdmy+nJYrYwe/H7NkvzpxVy3OL1Rp+VtDtP
	 EOGhcXmaYnwUI3kS75Co6Hn7klMoXwJ++4LhWeUWIE9oeezWc6I85slfQAB8FEQISxlbn
	 1g55q2Pa5bIa5ePP0GZKduQVAfNqN1ZFNkx1V8ft02A9r4kwGBVK7b/C5yvX1qEo9qtRe
	 tnsEVI7F0otOD98UT8zcdZ5lWXQOiY1u99WsGQ2T/LytOyUIadE3pYm6UDnwceFtDQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273027;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=oX5TY1/kg5v+l2t1R01E8f5vEqkLUJXVaXc64+QvVaA=;
	b=GAGdgWLaHwIyKYJBsGKEX4wHskSfECKU2KYHnaBbQRjhJ0I5mo5r3+j0rapLndNI4D6F
	 1MZx1kIbPsS/KOHXIv9jzSzJgNkVcvelKoRQirkQYuCjIRZVT1cR4SRWkQIPfHVjg/i+C
	 CCGEGMGioHeJ3iqKiHBCgchY4m64kMjgrKvgaf7arsrQpPEy2Ss2EBBCgQXZxQ3XBkzMK
	 ODBLeoTuZdRVzac+V4X3at5tFyzzHS/6ZE8oPUbIgpfD12yswsA/kUL6bF20y6KHy26vK
	 YIBzjSONmrEJSMUp/7SJXtCmUOL5NwmxAzKbLj4jByZQM1fBWmMqopv6rxWSn5QhkKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hT+LWLO8;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F08D60A381A
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:30:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F08D60A381A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hT+LWLO8
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-57f0cbbac11so370835b6e.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:30:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797273026; x=1797877826; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oX5TY1/kg5v+l2t1R01E8f5vEqkLUJXVaXc64+QvVaA=;
        b=hT+LWLO8ib6VkT3poggLn1kpEleLvOTilNPnBGKtcfGWgoQnKPr1bdbB0msomAv0D6
         rsebKVeZP0DGRkvza9VECxXQsY1npAkjfP1IJrUXrFnRMxj0iPlRnvxz2AkYqk+Tvf0y
         7gu6gv7Nscpr1UEZW73XfFJ1xDM/touwsXj8rPqgFqr4y/GfVpVvWEIloGpqz8QSCoMo
         46WKa6YrK/f5UKKCtuzmG7tl5TdfSGxxY5oyt9WkQFOUISyoS3NfwUVWzK/0+XTTSAMf
         Ukc4UGVVpw5q0I3bA6n8FE4FK13AFeOiDSOxGln38PvaLlKWLN4co836HkKHE+uo87KT
         l/Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273026; x=1797877826;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oX5TY1/kg5v+l2t1R01E8f5vEqkLUJXVaXc64+QvVaA=;
        b=q3afYmpDmuZdsm6A/XGepjL+3rr5+DNgLjn67TK92i6fr087hcsS8K9rOr0AVOz8iy
         tKmsJGoJMiBVQ24SgRJ12n+9pJEt6e/Cm82pkdQWRJ5anjNi+t0N1po7qnHK9RXnknrN
         KCOqhMEbRcw5xl0KOq+26zcQYWdsCzGxPjogq37pmIHAEv9V+65gY4iPaLS2pSq40tnm
         lGAlQYa1/EMk7Wjs/omAOSFTnea8ICnKkLfbC2NXIvJD2gCuOVCbqo4A2/mi4+hZIFiH
         RvjRhyytCH2wDEz9Qb+vAbL0ZCRZz9mz+MgPJizwH+UCW9+Yj0iRA7AY/OSBL2rIlJ2J
         mDdQ==
X-Gm-Message-State: APuU4Z9tNUP/GmvFawtQuFDb5cXqLADiz35xwCI36HYfeMf2oc6V2a6/
	O/3qOiQ9naKxJg287tYi1G0E9M+xhzcxuHTlsuyQmDRLYoDGf7lo7UmnPIs4mFME8tYe8DN7UJ3
	2uAvR0n9SYa8EOSyx0C72qLtVzg9Q/R7ljUtOMEYaaJdW6j+UVRppZru4Jst24CCsQyA9qE0ebC
	vKr5ydHFC9UxYB7iz2PHB2phy2fuqskq4nuE15m4L7JND/63MvPFuVKAM=
X-Received: from ilej7-n1.prod.google.com ([2002:a05:6e02:6207:10b0:54e:9334:25f5])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:16ab:b0:71c:38d4:910 with SMTP id 006d021491bc7-71c90b9de68mr724156eaf.25.1797273026172;
 Mon, 14 Dec 2026 10:30:26 -0800 (PST)
Date: Mon, 14 Dec 2026 18:29:27 +0000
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
Message-ID: <20261214182938.3188494-9-dmatlack@google.com>
Subject: [PATCH v2 08/18] selftests/liveupdate: Support a different command
 line for each kernel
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

Add TEST_CMDLINE_STAGE1 and TEST_CMDLINE_STAGE2 to vmtest.sh test
definitions, which are only passed to the first and the kexec'd kernel
respectively.

When either is set, vmtest.sh writes the kexec'd kernel's full command
line to /cmdline_stage2 in the first kernel's initrd, and init uses it
instead of the current command line. This lets tests check how the next
kernel handles preserved state that was set up under a different
configuration.

Signed-off-by: David Matlack <dmatlack@google.com>
Reviewed-by: Pasha Tatashin <tatashin@kernel.org>
---
 tools/testing/selftests/liveupdate/init.c    | 33 ++++++++++++++------
 tools/testing/selftests/liveupdate/vmtest.sh | 26 ++++++++++++---
 2 files changed, 46 insertions(+), 13 deletions(-)

diff --git a/tools/testing/selftests/liveupdate/init.c b/tools/testing/selftests/liveupdate/init.c
index bcb401295801..45abf45c206c 100644
--- a/tools/testing/selftests/liveupdate/init.c
+++ b/tools/testing/selftests/liveupdate/init.c
@@ -21,6 +21,7 @@
 #define TEST_BINARY "/test_binary"
 #define TEST_ARGS "/test_args"
 #define MAX_TEST_ARGS 32
+#define CMDLINE_STAGE2 "/cmdline_stage2"
 
 static int mount_filesystems(void)
 {
@@ -50,21 +51,22 @@ static long kexec_file_load(int kernel_fd, int initrd_fd,
 		       cmdline, flags);
 }
 
-static int kexec_load(void)
+/*
+ * Read the kexec'd kernel's command line from CMDLINE_STAGE2 if it exists, or
+ * reuse the current command line otherwise.
+ */
+static int read_cmdline_stage2(char *cmdline, size_t size)
 {
-	char cmdline[COMMAND_LINE_SIZE];
-	int kernel_fd, initrd_fd, err;
 	ssize_t len;
 	int fd;
 
-	fd = open("/proc/cmdline", O_RDONLY);
-	if (fd < 0) {
-		fprintf(stderr, "INIT: Failed to read /proc/cmdline\n");
-
+	fd = open(CMDLINE_STAGE2, O_RDONLY);
+	if (fd < 0)
+		fd = open("/proc/cmdline", O_RDONLY);
+	if (fd < 0)
 		return -1;
-	}
 
-	len = read(fd, cmdline, sizeof(cmdline) - 1);
+	len = read(fd, cmdline, size - 1);
 	close(fd);
 	if (len < 0)
 		return -1;
@@ -73,6 +75,19 @@ static int kexec_load(void)
 	if (len > 0 && cmdline[len - 1] == '\n')
 		cmdline[len - 1] = 0;
 
+	return 0;
+}
+
+static int kexec_load(void)
+{
+	char cmdline[COMMAND_LINE_SIZE];
+	int kernel_fd, initrd_fd, err;
+
+	if (read_cmdline_stage2(cmdline, sizeof(cmdline))) {
+		fprintf(stderr, "INIT: Failed to read the command line\n");
+		return -1;
+	}
+
 	strncat(cmdline, " luo_stage=2", sizeof(cmdline) - strlen(cmdline) - 1);
 
 	kernel_fd = open(KERNEL_IMAGE, O_RDONLY);
diff --git a/tools/testing/selftests/liveupdate/vmtest.sh b/tools/testing/selftests/liveupdate/vmtest.sh
index 3d7be794be6e..7ea1408d304e 100755
--- a/tools/testing/selftests/liveupdate/vmtest.sh
+++ b/tools/testing/selftests/liveupdate/vmtest.sh
@@ -24,11 +24,15 @@ KEEP_WORKSPACE=0
 #   TEST_MODULES         Kernel modules to place at /<module>.ko in the
 #                        initrd, built from the Makefile's TEST_GEN_MODS_DIR
 #   TEST_QEMU_ARGS       Extra QEMU arguments
+#   TEST_CMDLINE_STAGE1  Extra command line for the first kernel only
+#   TEST_CMDLINE_STAGE2  Extra command line for the kexec'd kernel only
 #   TEST_TIMEOUT         Timeout for the QEMU run
 #   test_check()         Host-side check, run after the test passes in the VM
 TEST_ARGS=()
 TEST_MODULES=()
 TEST_QEMU_ARGS=()
+TEST_CMDLINE_STAGE1=""
+TEST_CMDLINE_STAGE2=""
 TEST_TIMEOUT="30s"
 
 function test_check() {
@@ -166,6 +170,7 @@ function mkinitrd() {
 	local build_dir=$1
 	local kernel_path=$2
 	local make_cmd=$3
+	local cmdline_stage2=$4
 	local output="$workspace_dir/build"
 	local init="$output/init"
 	local test_binary="$output/$TEST_BINARY"
@@ -221,6 +226,13 @@ file /initrd.img $workspace_dir/inner_initrd.cpio 0644 0 0
 EOF
 	cat "$extra_files" >> "$workspace_dir/cpio_list"
 
+	# Only the first kernel needs the command line for the kexec'd kernel
+	if [ -n "$cmdline_stage2" ]; then
+		echo "$cmdline_stage2" > "$workspace_dir/cmdline_stage2"
+		echo "file /cmdline_stage2 $workspace_dir/cmdline_stage2 0644 0 0" \
+			>> "$workspace_dir/cpio_list"
+	fi
+
 	# Generate the final initrd
 	"$build_dir/scripts/gen_init_cpio" "$workspace_dir/cpio_list" > "$initrd"
 }
@@ -231,8 +243,6 @@ function run_qemu() {
 	local kernel_path=$3
 	local serial="$workspace_dir/qemu.serial"
 
-	cmdline="$cmdline liveupdate=on panic=-1"
-
 	echo "# Serial Log: $serial"
 	timeout "$TEST_TIMEOUT" \
 	$qemu_cmd -m 1G -smp 2 -no-reboot -nographic -nodefaults \
@@ -318,9 +328,17 @@ function main() {
 	build_kernel "$build_dir" "$make_cmd_build" "$KERNEL_IMAGE" "$target"
 
 	local final_kernel="$build_dir/arch/$arch/boot/$KERNEL_IMAGE"
-	mkinitrd "$build_dir" "$final_kernel" "$make_cmd"
+	local cmdline="$KERNEL_CMDLINE liveupdate=on panic=-1"
+	local cmdline_stage2=""
+
+	# By default, the kexec'd kernel reuses the first kernel's command line
+	if [ -n "$TEST_CMDLINE_STAGE1$TEST_CMDLINE_STAGE2" ]; then
+		cmdline_stage2="$cmdline $TEST_CMDLINE_STAGE2"
+	fi
+
+	mkinitrd "$build_dir" "$final_kernel" "$make_cmd" "$cmdline_stage2"
 
-	run_qemu "$QEMU_CMD" "$KERNEL_CMDLINE" "$final_kernel"
+	run_qemu "$QEMU_CMD" "$cmdline $TEST_CMDLINE_STAGE1" "$final_kernel"
 	ktap_test_pass "$test_name succeeded"
 }
 
-- 
2.56.1.987.g2ec0ab4260-goog

