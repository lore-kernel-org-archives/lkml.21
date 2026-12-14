Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273025;
	b=FcZR3rcPFYbO8bfQwTctx3+3YkuLLSzdTN6DVHzyPujxqyyLASnAezbLrqRQVvUzNWR/
	 NFmMy4GnCItCC2XKHsrObMBvJh0l05euD6mSrYlKGyzt/JTLsNmMBN2VEkOv0COWd2YbN
	 EmTDa2N8kqqWpWd4MxEC5s7yraXDM21ESlLUhOaEXFFhexZAEBI9lkkU+gbqn/Tu81Ubk
	 kv3C9f+5j7YW1QqTX2/7q9BPKjVTHb+cD/KRXJI/JFcBbcm4glNCB96fU+x77mSGr6UCf
	 POXdl8m8FeDXhg06d6WD660xhjVz9G0++0bi29Xc2YoObdVnzpJWRjRlWhARjjIqlPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273025;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=kTSDLeLYq1qgWvthxLBsdSyBfBof962fqYTWL4pVDk4=;
	b=Cn+GGp8kQ7ujQ/X8Uxg2szOZAq5+AW4w3qAzCYjxnXCrEjQhP25rDbGBanB/PF5l4axC
	 wA4d+elhKpQBs5Un4Ly6Db7aZppvgUsJ6ze4A1G7Qg3ecp2z84RjUvgWUXEHHbQb/bZDr
	 Y8ZCY83ThRqQWdhplaRc8I7hx2X4NGFeQyJNkQaLaf2dJCf3q91jTmx0an6Mo1I7j5Pny
	 bj7BZ6K0hm7CfmRx3TDC+qpHi2YDgyVHN5ZftUEPjuBYamcjyEghI1GizKxsrtk/kh1LW
	 dFyNeVeDSR8ahmD8c/6RHSgUGdID0vHLaSaJCMJOGSNcV5qzgWQ415luLh1R2+/h3Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=c96pb7cj;
	arc=none smtp.remote-ip=209.85.161.71
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 319A1606A33A
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:30:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 319A1606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=c96pb7cj
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-71c7c96d9e7so660523eaf.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:30:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797273024; x=1797877824; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kTSDLeLYq1qgWvthxLBsdSyBfBof962fqYTWL4pVDk4=;
        b=c96pb7cjIwURsvunCMdQ2NYWCGqdkIdVuZuNWyAhZcJaEGxsjxTEL7kx2YvPYHPQGf
         VsO18ZIUHqV1YeIupcucaNwi1a0qwI5iWFxAY8fHDnK/bJU9OTC/EY6gYoHbKOEFgx8n
         ALsFp/lXg3XtFkr/6y5YbOMB3/FeEWNP6t6fExz2grwi9OhSvjGyXCGHDpyVxiXuwxd+
         nb3AL9clMPrNcO8sefwsnQCoXj8DG5pRN+pviAOuM1ibk6MM66RDb31PjEIUZufzugeC
         2JeISS4lwtKyyUPSkLmH5+to1YekNEttwcOBNcFcwLnDfJh79fMOZcT1pEXM+vY/PwQ2
         ZHEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273024; x=1797877824;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kTSDLeLYq1qgWvthxLBsdSyBfBof962fqYTWL4pVDk4=;
        b=NdTbHcJHJJxQNQUgM2XhxZ9bTyz0o2U3UwPgOtKcx6pvZefWKq3gUVnPfJ1XsRxDwx
         IkZtYN85jbUcFQMY+pDGL2vJDtHCJwkIY/2eQfhz84Dw+FnDFOulZLmGDP7cT6kdUx2/
         VnqDja7NAagPnnYPCA9o4MIh8taYwHZczeeyU82EkluqwKKqQkmM1zeNCXQeACxyc+7s
         gEpz4sOhLTUnxz4218jNLCEds/AKjzMJ9wpDBBVAK1ostqPEc1Ha2ZEhYIyzKU/L408X
         0WyyqS5jdY8NhYZhVNH0D1TRjfDyz4vhqUGkJLeDDOWhw/Uzt0eXFhdK13DPObqtQLQ+
         Ow3A==
X-Gm-Message-State: APuU4Z9/XNhIX6XcUo1/85z9ZQpN2O6tztccpKBGrppSPh/o4fR2i2CZ
	r0b1zTePzvQVXDrFo4O/DSSmHHk6NrgOIYykA+vCcUD2ksNSp/SL6g4or2mQw14v4nur7ovpofb
	L++cA82d6+svI9XPanIobBSvGhV68n8BL3f0mkhOz0A98h/2fQelG5SB2feQn43y9LolTjXTMpl
	aUL/uTgtfxjKta9cauiaIoAedlBfhhTPxuCehdgc0b/y8qZa45/d8O5Cs=
X-Received: from ilbep9-n2.prod.google.com ([2002:a05:6e02:2a09:20b0:51f:7667:1233])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:7095:10b0:71a:f082:3c7b with SMTP id 006d021491bc7-71c7a8c7d41mr981568eaf.52.1797273023912;
 Mon, 14 Dec 2026 10:30:23 -0800 (PST)
Date: Mon, 14 Dec 2026 18:29:25 +0000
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
Message-ID: <20261214182938.3188494-7-dmatlack@google.com>
Subject: [PATCH v2 06/18] selftests/liveupdate: Support test definitions in vmtest.sh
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

Allow a test to be described by a <test>.vmtest.sh file, which
vmtest.sh sources. A test definition can set the test binary to run and
the arguments to pass to it, extra QEMU arguments, the QEMU timeout, and
a host-side check to run after the test passes in the VM. vmtest.sh
writes the arguments to /test_args in the initrds, and init passes them
to the test binary in both stages.

This lets tests that need more than the default VM, e.g. a specific PCI
topology, keep their setup out of vmtest.sh. Test definitions can also
live in subdirectories, e.g. "vmtest.sh -T pci/root_port".

Signed-off-by: David Matlack <dmatlack@google.com>
Reviewed-by: Pasha Tatashin <tatashin@kernel.org>
---
 tools/testing/selftests/liveupdate/init.c    | 49 +++++++++++++++++++-
 tools/testing/selftests/liveupdate/vmtest.sh | 44 +++++++++++++++---
 2 files changed, 84 insertions(+), 9 deletions(-)

diff --git a/tools/testing/selftests/liveupdate/init.c b/tools/testing/selftests/liveupdate/init.c
index 824c9da2facf..bcb401295801 100644
--- a/tools/testing/selftests/liveupdate/init.c
+++ b/tools/testing/selftests/liveupdate/init.c
@@ -19,6 +19,8 @@
 #define KERNEL_IMAGE "/kernel"
 #define INITRD_IMAGE "/initrd.img"
 #define TEST_BINARY "/test_binary"
+#define TEST_ARGS "/test_args"
+#define MAX_TEST_ARGS 32
 
 static int mount_filesystems(void)
 {
@@ -95,21 +97,64 @@ static int kexec_load(void)
 	return err;
 }
 
+/*
+ * Split the contents of TEST_ARGS, if it exists, into @args at whitespace.
+ * Returns the number of arguments, or -1 on error.
+ */
+static int read_test_args(char *buf, size_t size, char **args, int max)
+{
+	int fd, nr_args = 0;
+	ssize_t len;
+	char *p;
+
+	fd = open(TEST_ARGS, O_RDONLY);
+	if (fd < 0)
+		return 0;
+
+	len = read(fd, buf, size - 1);
+	close(fd);
+	if (len < 0)
+		return -1;
+	buf[len] = 0;
+
+	for (p = buf; *p; ) {
+		if (*p == ' ' || *p == '\n') {
+			*p++ = 0;
+			continue;
+		}
+
+		if (nr_args == max)
+			return -1;
+
+		args[nr_args++] = p;
+		while (*p && *p != ' ' && *p != '\n')
+			p++;
+	}
+
+	return nr_args;
+}
+
 static int run_test(int stage)
 {
+	char *argv[3 + MAX_TEST_ARGS + 1] = {TEST_BINARY, "-s"};
 	char stage_arg[32];
+	char args[1024];
 	int status;
 	pid_t pid;
 
 	snprintf(stage_arg, sizeof(stage_arg), "%d", stage);
+	argv[2] = stage_arg;
+
+	if (read_test_args(args, sizeof(args), &argv[3], MAX_TEST_ARGS) < 0) {
+		fprintf(stderr, "INIT: Failed to read %s\n", TEST_ARGS);
+		return -1;
+	}
 
 	pid = fork();
 	if (pid < 0)
 		return -1;
 
 	if (!pid) {
-		char *const argv[] = {TEST_BINARY, "-s", stage_arg, NULL};
-
 		execve(TEST_BINARY, argv, NULL);
 		fprintf(stderr, "INIT: execve failed\n");
 		_exit(1);
diff --git a/tools/testing/selftests/liveupdate/vmtest.sh b/tools/testing/selftests/liveupdate/vmtest.sh
index 8d465f969f8b..02c16b3ecf38 100755
--- a/tools/testing/selftests/liveupdate/vmtest.sh
+++ b/tools/testing/selftests/liveupdate/vmtest.sh
@@ -13,6 +13,25 @@ headers_dir=""
 initrd=""
 KEEP_WORKSPACE=0
 
+# A test named "foo" either runs the binary "foo" built by the Makefile, or is
+# described by foo.vmtest.sh. A test definition is sourced after $arch,
+# $target, $test_dir and $workspace_dir are set, and may override any of the
+# following:
+#
+#   TEST_BINARY          Test binary to run, as named in the Makefile
+#                        (default: the test name)
+#   TEST_ARGS            Arguments for the test binary in both stages
+#   TEST_QEMU_ARGS       Extra QEMU arguments
+#   TEST_TIMEOUT         Timeout for the QEMU run
+#   test_check()         Host-side check, run after the test passes in the VM
+TEST_ARGS=()
+TEST_QEMU_ARGS=()
+TEST_TIMEOUT="30s"
+
+function test_check() {
+	return 0
+}
+
 source "$test_dir/../kselftest/ktap_helpers.sh"
 
 function get_arch_conf() {
@@ -42,7 +61,7 @@ Options:
 	-d)	path to the kernel build directory (default: .luo_test_build.<arch>)
 	-j)	number of jobs for compilation
 	-t)	run test for target_arch (aarch64, x86_64, riscv64)
-	-T)	test name to run (default: luo_kexec_simple)
+	-T)	test name to run, e.g. luo_kexec_simple or pci/root_port (default: luo_kexec_simple)
 	-w)	custom workspace directory (default: creates temp dir)
 	-k)	keep workspace directory
 	-h)	display this help
@@ -138,11 +157,10 @@ function build_kernel() {
 function mkinitrd() {
 	local build_dir=$1
 	local kernel_path=$2
-	local test_name=$3
-	local make_cmd=$4
+	local make_cmd=$3
 	local output="$workspace_dir/build"
 	local init="$output/init"
-	local test_binary="$output/$test_name"
+	local test_binary="$output/$TEST_BINARY"
 
 	# Build the test binary and the init process, from scratch since the
 	# workspace may have been used for another architecture
@@ -151,6 +169,9 @@ function mkinitrd() {
 	$make_cmd -C "$test_dir" NOLIBC=1 OUTPUT="$output" \
 		KHDR_INCLUDES="-I$headers_dir/include" "$init" "$test_binary"
 
+	# init passes these to the test binary in both stages
+	echo "${TEST_ARGS[*]}" > "$workspace_dir/test_args"
+
 	cat > "$workspace_dir/cpio_list_inner" <<EOF
 dir /dev 0755 0 0
 dir /proc 0755 0 0
@@ -158,6 +179,7 @@ dir /debugfs 0755 0 0
 nod /dev/console 0600 0 0 c 5 1
 file /init $init 0755 0 0
 file /test_binary $test_binary 0755 0 0
+file /test_args $workspace_dir/test_args 0644 0 0
 EOF
 
 	# Generate inner_initrd.cpio
@@ -171,6 +193,7 @@ nod /dev/console 0600 0 0 c 5 1
 file /init $init 0755 0 0
 file /kernel $kernel_path 0644 0 0
 file /test_binary $test_binary 0755 0 0
+file /test_args $workspace_dir/test_args 0644 0 0
 file /initrd.img $workspace_dir/inner_initrd.cpio 0644 0 0
 EOF
 
@@ -187,15 +210,17 @@ function run_qemu() {
 	cmdline="$cmdline liveupdate=on panic=-1"
 
 	echo "# Serial Log: $serial"
-	timeout 30s \
+	timeout "$TEST_TIMEOUT" \
 	$qemu_cmd -m 1G -smp 2 -no-reboot -nographic -nodefaults \
 		  -accel kvm -accel hvf -accel tcg \
 		  -serial file:"$serial" \
 		  -append "$cmdline" \
 		  -kernel "$kernel_path" \
-		  -initrd "$initrd"
+		  -initrd "$initrd" \
+		  "${TEST_QEMU_ARGS[@]}"
 
 	grep "TEST PASSED" "$serial" &> /dev/null || fail "Liveupdate failed"
+	test_check || fail "Host-side check failed"
 }
 
 function target_to_arch() {
@@ -250,6 +275,11 @@ function main() {
 
 	local arch=$(target_to_arch "$target")
 
+	TEST_BINARY="$test_name"
+	if [ -f "$test_dir/$test_name.vmtest.sh" ]; then
+		source "$test_dir/$test_name.vmtest.sh"
+	fi
+
 	if [ -z "$build_dir" ]; then
 		build_dir="$kernel_dir/.luo_test_build.$arch"
 	fi
@@ -264,7 +294,7 @@ function main() {
 	build_kernel "$build_dir" "$make_cmd_build" "$KERNEL_IMAGE" "$target"
 
 	local final_kernel="$build_dir/arch/$arch/boot/$KERNEL_IMAGE"
-	mkinitrd "$build_dir" "$final_kernel" "$test_name" "$make_cmd"
+	mkinitrd "$build_dir" "$final_kernel" "$make_cmd"
 
 	run_qemu "$QEMU_CMD" "$KERNEL_CMDLINE" "$final_kernel"
 	ktap_test_pass "$test_name succeeded"
-- 
2.56.1.987.g2ec0ab4260-goog

