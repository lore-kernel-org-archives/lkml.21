Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796134714;
	b=bOrZLULoIn7JH88h0ugDIl7Af8ZfJqGxzk8UK7PtvHgVJoBem61jd2M7Yu13kyDxSkW7
	 C0PXMqfYSTSoT9z11lXIjmc5nu8VYdjVZVbV4xzmycarUfskRBiUytJ7k1pNEzDhkPecb
	 r/E8H++WmBrn1nvQD/46sEXS64AlOt3qkX/4lsyIP8yS/d2IzJXHhYkgHQ86cX9HC2Kr9
	 4Rk2yk9vqmcgHNr9X6WEm5jp217KUs4bad7ivKPETGHRBVep1wD8lOW4kCqZiUWOvjj7y
	 3IUAHRpTIf5Qs8SM1+YYZf9eE/FTsCuivR9WlYznhH1Nb8Gtk/Jgi0LHbQqjGrAjbFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796134714;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=llMg/XER0gN/NaXgMqHd8erxvHiN3hKlRlaxiaEzx0M=;
	b=NA9PWgyj+vOiWZ3xVH2mT0G6aJRE9eh33CbRbapJM86aaiaA4epSub2igsTKPauJrpZi
	 xe75jgktjK+POc0Ykpozq0R2KtEdNPv7q9oZuAeob5KvGiqL3q2f0tsGsbZpwye4/dfNs
	 5nVVEeXiukZsO1V6Dn8QF2bvchcvKev3e/m19Ez3aN7SPmtNbljDIVnIsSnGZBVckFYjS
	 myp2CrSUEVMlKv/Lnddek9mebEv+U1Pq2y/xau0uBzys83AAWWLSIyf/RIbWBa9hFuK7l
	 geXWbWwV0gQqY7q0PX9YmYFIJ8y/TueiR4G7rA3e1tP0sVDuJGBnNgSc7AqPCpdsVBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=eVHWJzs+;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FD00606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 14:18:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FD00606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=eVHWJzs+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID; bh=llMg/XER0gN/NaX
	gMqHd8erxvHiN3hKlRlaxiaEzx0M=; b=eVHWJzs+AZWQp2cLDXghIWCqwUztrLb
	gsFzs7ALPD5yDgr8z1aRTAyblsR6zF4tYwHc3lcH0H7O7Z9WuhIvhYl09ZtbzC82
	RL1o4KEKqtYH6i4QAdH/6TErYSmXxUkOs77igRo49odspiFZS8OkTJlZ5yZRJEwt
	sOeqN99D4JxI=
From: Shawn Shao <shawnq1@163.com>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: [PATCH] fs/ntfs3: reject undersized log replay buffers
Date: Tue, 01 Dec 2026 14:18:15 -0000
Message-ID:
 <179613469562.187341.13042886466841481819.1796134695.2-1-shawnq1@163.com>
X-CM-TRANSID:PigvCgB3nS4n1w5rXnmRJQ--.9687S3
X-Coremail-Antispam: 1Uf129KBjvJXoWxCw4fuFykCr1ruF1DJr18Xwb_yoWrWryUp3
	yvyF45tFWYkw13J393ta1Yg3ySg397Ar15KF18Jw1Iva15twn7Aa4Ik3s0v3WrXrs5WayY
	qrWYy3W7Xws0vaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jU73gUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8glebGsO1ymIZQAA3-
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

Hello,

During $LogFile replay, do_action() derives the read buffer length for an
ATTR_ALLOC operation from the redo payload or the logged cluster range.  A
crafted UpdateNonresidentValue record can make both the redo length and
bytes_per_index zero while the cluster range equals the cluster offset.  The
computed length is then zero; kmalloc(0) returns ZERO_SIZE_PTR, which passes
the NULL check, and the following four-byte probe of buffer_le faults at
address 0x10 during a read-write mount.

The patch rejects underflowing or unrepresentable fallback lengths and
addition/alignment overflow.  It also rejects an ATTR_ALLOC buffer smaller
than the four-byte value read by the existing probe, marking the volume
dirty and skipping that replay action through the existing dirty_vol path.

The reproducer uses a crafted NTFS image and mounts it with the in-tree
ntfs3 driver.  Two independent non-KASAN baseline runs fault at the
ZERO_SIZE_PTR load.  A redo_len=8 control and an unmodified image
mount without fault.  The fixed-kernel positive image is also included in
the verification; the malformed action is rejected and the kernel does not
fault.

The issue requires a crafted filesystem image and a read-write mount.  The
mount operation requires CAP_SYS_ADMIN; I do not claim an unprivileged
user-namespace trigger, information disclosure, memory corruption, or
privilege escalation.  The demonstrated impact is a kernel denial of
service when a privileged service mounts an attacker-controlled NTFS image.

HEAD commit:    7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
git tree:       194227446ae61b4971eea1b7bed06856fe3cc477
source version: v7.3-23903-g7cd8495c0f162 (Linux 7.4.0-rc4)
compiler:       gcc 11.4.0, GNU ld 2.38

The Gist contains the image-log builder and verifier, mount PoC, kernel
configuration, baseline/control/fixed console output, patch, and full build
and QEMU instructions:

    https://gist.githubusercontent.com/shaos26/59408b516b6301d431564110ee2b2711/raw/9127b8fb0a888b9ddf50f7facd40bc5cb71ac368/poc.c
    https://gist.githubusercontent.com/shaos26/59408b516b6301d431564110ee2b2711/raw/9127b8fb0a888b9ddf50f7facd40bc5cb71ac368/craft_log.py
    https://gist.githubusercontent.com/shaos26/59408b516b6301d431564110ee2b2711/raw/9127b8fb0a888b9ddf50f7facd40bc5cb71ac368/verify_log.py
    https://gist.githubusercontent.com/shaos26/59408b516b6301d431564110ee2b2711/raw/9127b8fb0a888b9ddf50f7facd40bc5cb71ac368/kernel-config.txt
    https://gist.githubusercontent.com/shaos26/59408b516b6301d431564110ee2b2711/raw/9127b8fb0a888b9ddf50f7facd40bc5cb71ac368/console-output.txt
    https://gist.githubusercontent.com/shaos26/59408b516b6301d431564110ee2b2711/raw/9127b8fb0a888b9ddf50f7facd40bc5cb71ac368/fix.patch
    https://gist.githubusercontent.com/shaos26/59408b516b6301d431564110ee2b2711/raw/9127b8fb0a888b9ddf50f7facd40bc5cb71ac368/repro.md

Fixes: b46acd6a6a62 ("fs/ntfs3: Add NTFS journal")
Signed-off-by: Shawn Shao <shawnq1@163.com>

Thanks,
Shawn Shao

---
fs/ntfs3/fslog.c | 16 +++++++++++++---
1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/fs/ntfs3/fslog.c b/fs/ntfs3/fslog.c
index bb8d40bb58696..69ad03b40ade8 100644
--- a/fs/ntfs3/fslog.c
+++ b/fs/ntfs3/fslog.c
@@ -3262,12 +3262,22 @@ static int do_action(struct ntfs_log *log, struct OPEN_ATTR_ENRTY *oe,
 				bytes = t32;
 		}
 
-		if (!bytes)
+		if (!bytes) {
+			if (lco < cbo || lco - cbo > U32_MAX)
+				goto dirty_vol;
 			bytes = lco - cbo;
+		}
 
+		if (bytes > U32_MAX - roff)
+			goto dirty_vol;
 		bytes += roff;
-		if (attr->type == ATTR_ALLOC)
-			bytes = (bytes + 511) & ~511; // align
+		if (attr->type == ATTR_ALLOC) {
+			if (bytes > U32_MAX - 511)
+				goto dirty_vol;
+			bytes = (bytes + 511) & ~511;
+			if (bytes < sizeof(u32))
+				goto dirty_vol;
+		}
 
 		buffer_le = kmalloc(bytes, GFP_NOFS);
 		if (!buffer_le)
-- 
2.43.0

