Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797738612;
	b=1VypX7sQGM74wXhjhnTCUMTPa80cPgwSRleCovm6h55TDJN6TTNHbDWwulWJXw9R1rPZ
	 ZQpsc6bLvmljwBJ+NMqP59uaLCXBi7YOfl6+mSl2JRVYOP1LJNPpABokqruqO4t1TNTMy
	 2YJefVaGHqhhOl7+6jti4iRJy1bzlW2GYqDSoW8QzOcYl9y9hjJ7RaIkiUyOe6FRzdCAX
	 Ef75/ArJ2+3SF4hqwr2K6mDNVwethRCY6H8UvEcGPPjHQCSSbAOQBFEd+/Jm1VUpUuMbC
	 aqgGgRfOc2YswP+il1A+/iAZLazGP9EmQw7RIizIevNS7zMUTPfwq6DzixGu86D7How==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797738612;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FzTYK+iFMQ/zd2ZQMZZLaNI03yU0FP8ZbNCkbi4JTjI=;
	b=dJPdjO+mk/AVCfI/LHk2n9R91lq1JAzuxB8NPa8vLz84qnDReT2C+tYdOXiltx7m5+b9
	 Ybz2zDmnZOaxHItx9iAtjMmEPWFEWPgUIWfjEJugdYkO3q6X3z4QHEkWipPXdBqKMpDdz
	 nixQG+BS10QJzsnJAqAB9eejhruk/vMi5jGc8/JClKR662sgyWTBXhRSXxv7zJB7T598Z
	 JYfnDpNbRTBo3gdIXcVPcOOS2jK9SCHTm5mqY8yJ5e7SWR2mu1bdLWhs8nRxP/wZRvs0O
	 atWRFPkjHnV3cSThTfOLw18O2hZRVwr7qxrBjYBQ/2oJgjm+XyFOC5ptZmDm6U4jc4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RLcT75rd;
	arc=none smtp.remote-ip=74.125.227.133
Received: from mail-pj2-f5.google.com (mail-pj2-f5.google.com [74.125.227.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01413606A334
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 03:50:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01413606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RLcT75rd
Received: by mail-pj2-f5.google.com with SMTP id d9443c01a7336-2f04158d3cbso11207215ad.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 19:50:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797738611; x=1798343411; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FzTYK+iFMQ/zd2ZQMZZLaNI03yU0FP8ZbNCkbi4JTjI=;
        b=RLcT75rd55VyhKL9rHt5+fUDlM6pxqn4gtqAGwba7hhNUWhw8+eJOpgmWEj6qJPCK0
         f52Y18truMYyebD5Y7P/hzOTLVjR0LRj7wgutVjycxLMTb5dLoQ7CeyXpoU3gdzYO97w
         jzgYj/NI38Sh9Cblxg6Gyx9en/yKjz+2MYUVrm5UIGY6FANxtcbvN/mFdwwwwn9UVn12
         vpn0vU3h8rnScHWjBPUIxll1hick5vxEHBKxhG22WKh3ikRJtGYX7X8AxU7JPjH5z73U
         EpERUgS632+pGc5TOpUKINP4x5o4hJew3QQRDoDHmMLmBAycH3efXyC66faaVO1t1d4T
         EFNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797738611; x=1798343411;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FzTYK+iFMQ/zd2ZQMZZLaNI03yU0FP8ZbNCkbi4JTjI=;
        b=RPJSOrfjhqUlKxBcMvOxUNmvPMTfJWo8G7hFxmWwTuk/VJ/UQntYaFtiIK65s9dv68
         59UXSmGVJepmkEI4PH5jTw1Wx1byKpDqswziRPAjKHR+LcGJaurmbiayzQCKvbznDNma
         af9hJFaigzBgeCFHJQEYEpFj1M8yvM4hIFtRQDai2w5ZfiHT+oiLGrUaln6+M6unF0uT
         x1fRvPVXasoh5XdDNAtlyc1MInM3rWUgVg5cgQ9GNr9zDMFfjWFLwxBD7FlzPKDROxP9
         C/aygXDdS1ic4mTxXTxjzy2aeK7075EYmx4L7dn4t2ErgCl9VO0xJroHWurpYcngAjpv
         yeBw==
X-Forwarded-Encrypted: i=1; AL+hErHDU4EushCSFQY/q9LFf7mPn4qs+imB/yIsNg4sKdlGTcU48Ye9wvHiUb+yJcuVOxxZpMznffgb+JHZw6w=@vger.kernel.org
X-Gm-Message-State: AB4q+uFeaTUoLVOfNHw/AqAqQ/FG5JXJsOZozHCpvp75J0RntOMWZk5D
	5cHLI/ZqnmpRM7E6uRQLv9kZlhtqJ0kMzcnrWq2y20/dBHAab7zulf100S0xpAP3
X-Gm-Gg: AZFdTZe93bEWfjsVD8RAe8qsOriQR4brvT55xXrKknEdFHAedoINMkc3cWCyF28d212
	sG8Nm2TJmu2CQhib7S0PeiuqYlDjshXFaegy7LGoYRmi5sjaC5sxT0dTkY37lZJTdI9yJhstHtD
	gvum7MPAL63SH6RYHTUWUJR4oWazSC6zCYUDWvvNNsJr6qowHhnhdtbRp3V6fVtp0sTl0ji/mt7
	m2qMYzDpILlLkOjPcrZ02GItHRhMTZ61blbc8FoZcEVQy3m/7P0rl2m/FlqK2qwM5PiPNaJ06im
	tw+Qao75lTBUXEzshk9RhtIeiOEHgrsibwn6QnYyXqA+iqQce8NXbxn6VDXbDHhucBBbAdBAK2Q
	SVdU9C2vtpnA8G3NKRA11rEqmJ241Qw9ioMjpFyLuj5zJP5ifvYwC5NCojb+QQNh4bvlRyTagIF
	Vzwwry0jYIY3LLeBlAvdsFUNWbPVQJKoKsbeLhYFsskiuuKMIunw8nwWSpLUqqRCYNMcagctMxq
	rVrDPDQu7ns6zMGwB/lQKLC1FO/YMDZhzme1nPaVVfBM/Stkpx8i0NNVQ2E4qzpczjv978Nb5OV
	w7oH3G/sYFFi6yE0WQoJy/Xggjys9QvqY/RGuHBISk1BfuHano7fQg0kov8JGjOCEw==
X-Received: by 2002:a17:90b:394c:b0:3b3:be94:8ddc with SMTP id 98e67ed59e1d1-3b9b3a99605mr2530478a91.12.1797738611219;
        Sat, 19 Dec 2026 19:50:11 -0800 (PST)
Received: from mac ([117.185.180.124])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb79f00fd9sm37153a91.14.2026.12.19.19.50.08
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 19:50:10 -0800 (PST)
From: mahuixin <enjoyyourlife615@gmail.com>
To: Masami Hiramatsu <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-trace-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] selftests/ftrace: test uprobe behavior after executable replacement
Date: Sun, 20 Dec 2026 11:49:53 +0800
Message-ID: <20261220034953.38763-1-enjoyyourlife615@gmail.com>
X-Mailer: git-send-email 2.50.1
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

The existing uprobe test verifies that a probe fires on execution and
can be removed. It does not check what happens when the probed path
starts referring to a different inode.

Keep a hard link to the original executable, then rename an identical
copy over the probed path. Check that only the original inode triggers
the event, even after disabling and re-enabling it. Recreate the event
and check that only the replacement triggers it.

Share the ELF entry point to file offset conversion with the existing
test so both handle non-PIE executables.

Ran both tests five times each on an arm64 probes/for-next kernel
under QEMU. All ten runs passed. The new test skipped on a noexec
temporary mount and detected a deliberately rebound probe. Also
checked the offset calculation with PIE and non-PIE executables.

AI assistance: OpenAI Codex proposed the test, prepared the change
and changelog, and ran the tests.

Signed-off-by: mahuixin <enjoyyourlife615@gmail.com>
---
 .../test.d/dynevent/add_remove_uprobe.tc      | 24 +-------
 .../dynevent/uprobe_file_replacement.tc       | 59 +++++++++++++++++++
 .../testing/selftests/ftrace/test.d/functions | 21 +++++++
 3 files changed, 81 insertions(+), 23 deletions(-)
 create mode 100644 tools/testing/selftests/ftrace/test.d/dynevent/uprobe_file_replacement.tc

diff --git a/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_uprobe.tc b/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_uprobe.tc
index 19430bd58..70f2c1b4e 100644
--- a/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_uprobe.tc
+++ b/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_uprobe.tc
@@ -13,29 +13,7 @@ echo > dynamic_events
 
 REALBIN=`readlink -f /bin/sh`
 
-# Get the entry point virtual address from ELF header
-ENTRY=`readelf -hW ${REALBIN} | grep "Entry point" | awk '{print $NF}'`
-
-# Convert virtual address to file offset: find the LOAD segment containing
-# the entry point, then compute file_offset = e_entry - p_vaddr + p_offset.
-# For PIE binaries this is a no-op (vaddr == file offset), but for non-PIE
-# executables the virtual address is much larger than the file size and
-# must be converted, otherwise uprobe_register() rejects it with -EINVAL.
-ENTRY_DEC=$(printf '%d' "$ENTRY")
-OFFSET=$ENTRY
-while IFS= read -r line; do
-    set -- $line
-    [ "$1" = "LOAD" ] || continue
-    VA_DEC=$(printf '%d' "$3")
-    OFF_DEC=$(printf '%d' "$2")
-    FSZ_DEC=$(printf '%d' "$5")
-    if [ "$ENTRY_DEC" -ge "$VA_DEC" ] && [ "$ENTRY_DEC" -lt "$((VA_DEC + FSZ_DEC))" ]; then
-        OFFSET=$(printf '0x%x' "$((ENTRY_DEC - VA_DEC + OFF_DEC))")
-        break
-    fi
-done << EOF
-$(readelf -lW ${REALBIN} | grep LOAD)
-EOF
+OFFSET=$(get_elf_entry_offset "$REALBIN")
 
 echo "p:myevent ${REALBIN}:${OFFSET}" >> uprobe_events
 
diff --git a/tools/testing/selftests/ftrace/test.d/dynevent/uprobe_file_replacement.tc b/tools/testing/selftests/ftrace/test.d/dynevent/uprobe_file_replacement.tc
new file mode 100644
index 000000000..314e76493
--- /dev/null
+++ b/tools/testing/selftests/ftrace/test.d/dynevent/uprobe_file_replacement.tc
@@ -0,0 +1,59 @@
+#!/bin/sh
+# SPDX-License-Identifier: GPL-2.0
+# description: Uprobe events follow the original inode across file replacement
+# requires: uprobe_events readelf:program
+
+# Keep the name "sh" so that a BusyBox shell works through either link.
+bin=$TMPDIR/sh
+old=$TMPDIR/old/sh
+mkdir "$TMPDIR/old"
+cp -L /bin/sh "$bin"
+if ! "$bin" -c : || ! ln "$bin" "$old"; then
+	echo "Need an executable filesystem with hard links in TMPDIR"
+	exit_unsupported
+fi
+
+offset=$(get_elf_entry_offset "$bin")
+enable=events/uprobes/replace_test/enable
+
+remove_probe() {
+	echo 0 > "$enable"
+	echo '-:replace_test' >> uprobe_events
+}
+
+check_hit() {
+	clear_trace
+	"$1" -c :
+	grep -q 'replace_test:' trace
+}
+
+check_miss() {
+	clear_trace
+	"$1" -c :
+	test "$(grep -c 'replace_test:' trace)" = 0
+}
+
+echo "p:replace_test $bin:$offset" >> uprobe_events
+trap 'if [ -e "$enable" ]; then remove_probe; fi; clear_trace' EXIT
+echo 1 > "$enable"
+check_hit "$bin"
+check_hit "$old"
+
+# Replace the pathname with a byte-for-byte copy on a different inode.
+cp "$bin" "$TMPDIR/new"
+mv "$TMPDIR/new" "$bin"
+check_miss "$bin"
+check_hit "$old"
+
+# Re-enabling the event does not look up the path again.
+echo 0 > "$enable"
+echo 1 > "$enable"
+check_miss "$bin"
+check_hit "$old"
+
+# Defining the probe again must bind it to the replacement.
+remove_probe
+echo "p:replace_test $bin:$offset" >> uprobe_events
+echo 1 > "$enable"
+check_hit "$bin"
+check_miss "$old"
diff --git a/tools/testing/selftests/ftrace/test.d/functions b/tools/testing/selftests/ftrace/test.d/functions
index 3cf8ac5fb..68f7c0a8c 100644
--- a/tools/testing/selftests/ftrace/test.d/functions
+++ b/tools/testing/selftests/ftrace/test.d/functions
@@ -238,3 +238,24 @@ get_mnt_options() {
 
 	echo "$opts"
 }
+
+# Convert the ELF entry point to a file offset for uprobes. For non-PIE
+# executables the entry address can be much larger than the file size.
+get_elf_entry_offset() {
+	local entry type offset vaddr phys filesz rest
+
+	entry=$(readelf -hW "$1" | awk '/Entry point/ {print $NF}')
+	entry=$(printf '%d' "$entry")
+	while read -r type offset vaddr phys filesz rest; do
+		[ "$type" = LOAD ] || continue
+		vaddr=$(printf '%d' "$vaddr")
+		filesz=$(printf '%d' "$filesz")
+		if [ "$entry" -ge "$vaddr" ] && [ "$entry" -lt "$((vaddr + filesz))" ]; then
+			printf '0x%x\n' "$((entry - vaddr + offset))"
+			return
+		fi
+	done << EOF
+$(readelf -lW "$1")
+EOF
+	return 1
+}

base-commit: 2bfe7e5b87100719a75135550618cd19798bb589
-- 
2.50.1 (Apple Git-155)

