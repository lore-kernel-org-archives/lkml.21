Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797171004;
	b=PwDDzmtAiD5IjSyIR8N7wYHtIf/GbmMOTlwK8pmB4SJLl3nfL8M7bMRV5AnlMnxbCBQx
	 cw47MIcEzs0GCOayMAKpNyFTQLCS0y3NHz0fe8E8m6uHSwrZYRxrYNIaynblNUBQdMg9O
	 ZhxlMWzPJYUARBdxLUZCMDS/J4kGNYI7Hzr9UpllfojmVneFSjyWe25ETlhr+UjIDeGOR
	 FC6jiS0oAwLoQh2+Lv7QZN4niepaVh6LdwbC1U+xHvuR3LSUB1C2R9lsYatzLAtzVBa2k
	 ktPsWhCpGkPubfh8af5kT8mptAv81IIsgtWAHAnlxotfBJtFG2lauHXka+F/u4EX6Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797171004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=A+/HYGZjCzxCDPhLzDGyGvrdxvyKJGbzeRrJo0z5ry4=;
	b=tslaWgefy3G6GCUyUcCZKZbKEP6YXPBsauYsPgbhS/Q8f6XEhcCbArckCqhmRU6pCwsh
	 dgUBJLUt5LscE0k8XebobFxWJ1w+Y7tXkeZG3WF5Bp5dUQ74uwBK6eV2lYKH2fwc+8HnB
	 x916IOACnFRybosJwN2j3u8rNlA8tKTxpVCddSNyM8Pxr7ZY4fTw7mnz2NJcOQMLC1sv/
	 ZbwWMpcZIHDvA6Gwx5FL227BRINgZKFbMYlZCEJeDgBdCI64GZV3n7iSIgj/fmyl64O4A
	 uorUkcfXbYfzb3GqxaajsvktBDP+ZMUJa2huvbqTJqYEKc+03jRoqYvsSFk6cVeEVFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J1L5Wsxj;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7C29606A32C
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 14:10:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7C29606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J1L5Wsxj
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-5365d26ccbdso27753301cf.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 06:10:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797171002; x=1797775802; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=A+/HYGZjCzxCDPhLzDGyGvrdxvyKJGbzeRrJo0z5ry4=;
        b=J1L5Wsxj9whznWAcvG0aeCs3Pq5NbEMs58hRN7KDccrEFRRNNOEBf2jz9aID/ffucm
         0/NFGTbHCnIVu4ZuTfhwj7dQ4vtM1c6rXdh2ZRW1D3wU8ajbpCgdJ193TpcTbiIz3J8f
         0o3NdShhN2e4r5JfK3pseF2R4W6q6lvKvcZ/ZxOCtwvxth5607CuoTYaNbEkjXhLKnNq
         jADpwonycidWNSvt6221iRngDLWSED3Ji/kIS438L+TG4WGqNgDu0KOmrPZnNGsKTbzy
         exhbwg7fXRt3A12e020HK+qjqdBJdTK5MTjeerWd94FdStn9wfmOr0x42aXzikn7TcMO
         qPCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797171002; x=1797775802;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A+/HYGZjCzxCDPhLzDGyGvrdxvyKJGbzeRrJo0z5ry4=;
        b=oPUAfqkw21hSlEnR0ktXayFlBSKNG/5EJOsx01usHuB9wdRz+IRC3HhyictiPWgJ1D
         tIsglRFoP0GQJlR84s+WreyyUJfGxx7P60RtTkLki/pg5EHeHwFVAAKgfCogzmdbWM4Y
         AM0sIKdqwYtwkYXCkemXXiuFeafOfn59eDBCkr4FygtgipFzoVd+d1UVljPSTKbzJZM4
         kG4e5HTVqsOqrm7CePtf6Z/gGvpKTqxXhbwWgTeHGL4Zc6eoKSgtALWnARDzbwVn0CHG
         Qi2QioPRHVBUJM9VYUeSPLLqHvyLjWo/xAPQlibT2z2ealb8dkiXG0c89DNG79do/1yr
         64RQ==
X-Forwarded-Encrypted: i=1; AL+hErHw6fiXk6LZdyICLXppFWuvHzhf4eiKizKv9+yl3MOzqH6J04ZExPdQ4KOPEP0Uz2dr/02d6dyv23gGFBI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8rL4qSvXJ5U8z5YT4fS9XB4Orh1EFRtca5ly1PrMuhq6AXepuT
	s/AdRRZ7TL5ZNKKJv5AYDAZZWdjNC8byQP9qFk6rQGRSp8eTPkR0eMyM
X-Gm-Gg: AZFdTZd4v1hrDi7NZhdiE2PZrDYb7OLA+eqmQSJ6yDNZ8pDJkjTmZXOn9Afj2NBc6CF
	lXtakN7emHX91qw0XxVELTBZ31UTj2u64FW2tYLWeOGmyU3RJR+xfC+181bNPdSxfgWIC5/PjgA
	kLbaPI2oAFZSq1ilyubnZeUwBf+VcxOCk8hu2MKthJuHx95RhMfoMBzekfpWEd970D5mFWLXRq6
	SxjmAUWljLzujpilcNx0VF8CtQdbYG99F6YgFhF8l4BvdE/NHWGG7rmA9g21G1ijCTICbRK/JCM
	4F5RL/1Mme1w4ryVBDv7Y33TJzWqRBUoYFrH1XCMDCe+G0YS+2/jsce+ywn8TDEndLy5DRoaxsM
	GILLxPhc+ZV1VtRfSXhYVf8y+e7PT8CTehV64uS4B2d4uuD8AuFcRdJ1WrLNZrvIJNFzEmeCfCo
	FskPwJBC5xbpcbNFg4bgEvCrZGM2tbPpJHH25v88UnqyEE3FoMD1RtMRzi2JHQWY71ogiyUFvGy
	pa5leYWYVFUdSoOXvin0Aq05lOCGwicTopCsajglrqKHsjDJx56hC+JoC3kh2ALSEVBZZc+87Y0
	ftYZKgFxofaKwML/W2O7RQvu8VXb9KXFLBE=
X-Received: by 2002:ac8:574b:0:b0:55d:876:8691 with SMTP id d75a77b69052e-55ea9c98d73mr73115781cf.4.1797171002494;
        Sun, 13 Dec 2026 06:10:02 -0800 (PST)
Received: from localhost ([70.8.223.26])
        by smtp.gmail.com with UTF8SMTPSA id d75a77b69052e-55f2a4e198esm16926961cf.3.2026.12.13.06.10.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 06:10:02 -0800 (PST)
From: "Peter Graham" <petegeeg@gmail.com>
To: "Ming Lei" <tom.leiming@gmail.com>, "Jens Axboe" <axboe@kernel.dk>
Cc: "Jonathan Corbet" <corbet@lwn.net>, "Shuah Khan" <shuah@kernel.org>,
 "Randy Dunlap" <rdunlap@infradead.org>, <linux-block@vger.kernel.org>,
 <linux-doc@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
Subject: [PATCH v2 2/2] selftests: ublk: test shmem zero copy with NEED_GET_DATA
Date: Sun, 13 Dec 2026 09:06:05 -0500
Message-ID: <20261213140605.955215aed5d442f4@gmail.com>
In-Reply-To: <20261213140524.2c30e5e4cc5ee07f@gmail.com>
References: <20261213140524.2c30e5e4cc5ee07f@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add test_shmemzc_05.sh on the loop target with --shmem_zc, --htlb, and
-g (UBLK_F_NEED_GET_DATA). Run fio CRC32C verification first from the
registered hugetlbfs buffer (zero-copy path) and then from anonymous
memory (fallback copy path using the FETCH_REQ / COMMIT_AND_FETCH_REQ
buffer), and verify that UBLK_F_NEED_GET_DATA is cleared in the
negotiated device flags.

Assisted-by: Gemini:gemini-4-neon
Signed-off-by: Peter Graham <petegeeg@gmail.com>
---
v2: new patch per Ming's review, covering loop target with --shmem_zc
--htlb -g and fio verify for both zero-copy and fallback writes.

 tools/testing/selftests/ublk/Makefile         |   1 +
 .../testing/selftests/ublk/test_shmemzc_05.sh | 145 ++++++++++++++++++
 2 files changed, 146 insertions(+)
 create mode 100755 tools/testing/selftests/ublk/test_shmemzc_05.sh

diff --git a/tools/testing/selftests/ublk/Makefile b/tools/testing/selftests/ublk/Makefile
index 2021ef6431..730dcc0fb4 100644
--- a/tools/testing/selftests/ublk/Makefile
+++ b/tools/testing/selftests/ublk/Makefile
@@ -64,6 +64,7 @@ TEST_PROGS += test_shmemzc_01.sh
 TEST_PROGS += test_shmemzc_02.sh
 TEST_PROGS += test_shmemzc_03.sh
 TEST_PROGS += test_shmemzc_04.sh
+TEST_PROGS += test_shmemzc_05.sh
 
 TEST_PROGS += test_stress_01.sh
 TEST_PROGS += test_stress_02.sh
diff --git a/tools/testing/selftests/ublk/test_shmemzc_05.sh b/tools/testing/selftests/ublk/test_shmemzc_05.sh
new file mode 100755
index 0000000000..3ff4edc1fd
--- /dev/null
+++ b/tools/testing/selftests/ublk/test_shmemzc_05.sh
@@ -0,0 +1,145 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Test: shmem_zc with -g (UBLK_F_NEED_GET_DATA) on loop target
+#
+# UBLK_F_NEED_GET_DATA is cleared when UBLK_F_SHMEM_ZC is set, so
+# zero-copy writes from the registered hugetlbfs buffer keep iod->addr
+# intact and non-matching writes fall back to the buffer passed by
+# FETCH_REQ / COMMIT_AND_FETCH_REQ.
+
+. "$(cd "$(dirname "$0")" && pwd)"/test_common.sh
+
+ERR_CODE=0
+HTLB_MNT=
+OLD_NR_HP=
+
+_cleanup_htlb() {
+	if [ -n "$HTLB_MNT" ]; then
+		rm -f "$HTLB_MNT"/ublk_buf
+		umount "$HTLB_MNT"
+		rmdir "$HTLB_MNT"
+		HTLB_MNT=
+	fi
+	if [ -n "$OLD_NR_HP" ]; then
+		echo "$OLD_NR_HP" > /proc/sys/vm/nr_hugepages
+		OLD_NR_HP=
+	fi
+}
+
+_exit_cleanup() {
+	local devs=()
+	local dev_id
+
+	[ -f "${UBLK_TEST_DIR}/.ublk_devs" ] &&
+		mapfile -t devs < "${UBLK_TEST_DIR}/.ublk_devs"
+	for dev_id in "${devs[@]}"; do
+		_ublk_del_dev "$dev_id"
+	done
+	rm -f "${UBLK_TEST_DIR}/.ublk_devs"
+	_cleanup_htlb
+	_remove_files
+	[ -n "${UBLK_TEST_DIR:-}" ] && [ -d "${UBLK_TEST_DIR}" ] &&
+		rmdir "${UBLK_TEST_DIR}" 2>/dev/null || true
+}
+
+_prep_test "shmem_zc" "loop target shmem zero-copy with -g test"
+
+trap _exit_cleanup EXIT
+trap 'exit 1' INT TERM
+
+if ! _have_program fio; then
+	echo "SKIP: fio not available"
+	_cleanup_test
+	_show_result "$TID" "$UBLK_SKIP_CODE"
+fi
+
+if ! _have_feature "SHMEM_ZC"; then
+	echo "SKIP: SHMEM_ZC not supported"
+	_cleanup_test
+	_show_result "$TID" "$UBLK_SKIP_CODE"
+fi
+
+if ! grep -q hugetlbfs /proc/filesystems; then
+	echo "SKIP: hugetlbfs not supported"
+	_cleanup_test
+	_show_result "$TID" "$UBLK_SKIP_CODE"
+fi
+
+HP_SIZE=$(awk '/^Hugepagesize:/ { print $2 * 1024 }' /proc/meminfo)
+if [ -z "$HP_SIZE" ] || [ "$HP_SIZE" -lt 8192 ] ||
+   [ "$HP_SIZE" -gt $((64 << 20)) ]; then
+	echo "SKIP: unsupported hugepage size"
+	_cleanup_test
+	_show_result "$TID" "$UBLK_SKIP_CODE"
+fi
+
+HTLB_SIZE=$((HP_SIZE < (4 << 20) ? 4 << 20 : HP_SIZE))
+NR_NEED=$((HTLB_SIZE / HP_SIZE + 2))
+
+OLD_NR_HP=$(cat /proc/sys/vm/nr_hugepages)
+echo $((OLD_NR_HP + NR_NEED)) > /proc/sys/vm/nr_hugepages
+NR_HP=$(cat /proc/sys/vm/nr_hugepages)
+if [ "$NR_HP" -lt $((OLD_NR_HP + HTLB_SIZE / HP_SIZE)) ]; then
+	echo "SKIP: cannot allocate hugepages"
+	_cleanup_htlb
+	_cleanup_test
+	_show_result "$TID" "$UBLK_SKIP_CODE"
+fi
+
+HTLB_MNT=$(mktemp -d "${UBLK_TEST_DIR}/htlb_mnt_XXXXXX")
+if ! mount -t hugetlbfs none "$HTLB_MNT"; then
+	echo "SKIP: cannot mount hugetlbfs"
+	rmdir "$HTLB_MNT"
+	HTLB_MNT=
+	_cleanup_htlb
+	_cleanup_test
+	_show_result "$TID" "$UBLK_SKIP_CODE"
+fi
+
+HTLB_FILE="$HTLB_MNT/ublk_buf"
+if ! fallocate -l "$HTLB_SIZE" "$HTLB_FILE"; then
+	echo "SKIP: cannot allocate hugetlbfs buffer"
+	_cleanup_htlb
+	_cleanup_test
+	_show_result "$TID" "$UBLK_SKIP_CODE"
+fi
+
+_create_backfile 0 16M
+BACKFILE="${UBLK_BACKFILES[0]}"
+
+dev_id=$(_add_ublk_dev -t loop --shmem_zc --htlb "$HTLB_FILE" -g "$BACKFILE")
+_check_add_dev "$TID" $?
+
+# Zero-copy writes and reads using the registered hugetlbfs buffer
+_run_fio_verify_io --filename=/dev/ublkb"${dev_id}" \
+	--size=16M \
+	--mem=mmaphuge:"$HTLB_FILE" \
+	--hugepage-size="$HP_SIZE"
+ERR_CODE=$?
+
+# Non-matching anonymous buffers fall back to the FETCH_REQ copy buffer
+if [ "$ERR_CODE" -eq 0 ]; then
+	_run_fio_verify_io --filename=/dev/ublkb"${dev_id}" \
+		--size=16M
+	ERR_CODE=$?
+fi
+
+# Verify UBLK_F_NEED_GET_DATA (0x4) was cleared during ADD_DEV
+if [ "$ERR_CODE" -eq 0 ]; then
+	flags=$("${UBLK_PROG}" list -n "${dev_id}" | awk '/flags 0x/ {
+		for (i = 1; i <= NF; i++)
+			if ($i == "flags") { print $(i + 1); exit }
+	}')
+	if [ -z "$flags" ] || [ $((flags & 4)) -ne 0 ]; then
+		echo "UBLK_F_NEED_GET_DATA not cleared (flags=$flags)"
+		ERR_CODE=255
+	fi
+fi
+
+# Delete device first so daemon releases the htlb mmap
+_ublk_del_dev "${dev_id}"
+_cleanup_htlb
+
+_cleanup_test
+
+_show_result "$TID" "$ERR_CODE"
-- 
2.53.0
