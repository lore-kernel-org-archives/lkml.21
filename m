Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798118447;
	b=kgISTyOiWKQxca+Rs4RjQZHaGZzg15I67TKb5GdPlM/gC7ktm/Efi/bCh6Ts7Fjymi7h
	 POZM+2VuZmAwoUx+e4yVLqJ9k1vUhGuJQRtAua7Bc2lx/n1E3Jc4owCTSTKdReqAbmkrC
	 seI6N03JXTbvtH49/xRC1rs+iT99LJd72E8tD6eDEJnWFLz2gCFKzmir2j2JXZnhhYbxg
	 dOJvt59FtCFSLVj2z61EYugPvqcaJbqyoAFPFUDi41DNcSeo8Lj5ltvrS58LeOIFqED4a
	 a3AGzRDKA8pVTQZeX9voygINDbYl9yJ4ZCn3j/oSuZYLpEBIQYeUWXrQPmY6+eq66Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798118447;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=km6R2Dakjz8SF93w8Bkx4PVQdGVg8on73hcYK27PGY8=;
	b=ovIRQB3jrZAicsYekU3BXj70fj6La5HVUMOyhHqx6Peu9VjXSacQEdThPZEdK4kSFSuN
	 r6YEsE2KH0i3yINmyXBB554G5EDhjSeodPqTm1KBByHbuvpYeDsFQleettEE/fsDqJJBV
	 OhulcupkfSDLPo+qCi6aA6PrhddvObfYyrUzHoZ6MKYL3DkFsTnT8XPCcqdxwZWhyeZOT
	 mdbsjH8UsPAPYX6E8xEAEKEU4lc8RT9RoJznFdFEXMIbS79qMQDAUDyttH5EWPk85djiv
	 Kb1hkvEMRs/O9LchAYtRIAaaJmErdFq255BMehHNN7bksgNewBS491oXkoRGUYqdLfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m11gnbRf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A87DE606A31F;
	Thu, 24 Dec 2026 13:20:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m11gnbRf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB9A21F000D9;
	Thu, 24 Dec 2026 13:20:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798118447;
	bh=km6R2Dakjz8SF93w8Bkx4PVQdGVg8on73hcYK27PGY8=;
	h=From:To:Cc:Subject:Date;
	b=m11gnbRfTbqhMd5rQthITEQQsG3abDRpfsSUAreL6+iigBpEsoOb9F/c+EBH8ugvU
	 YStZDiVKxY6yT5h40c4wJ/daXiTtEDjVej5RuO6CQtJ2z3y/MjQxHgJFEuCcpZmONO
	 S+/rmO/VwAJ+2kAFPCeJzLyQftMoDQZO3qpzQSv4F7cbIUNiEy7JFs8/7Lh1VIXGgw
	 bnsmdFcE2l9veaq7WPTtU5yfVnmeWoKLR94h/jKwpT13xZgHCDO1GcwuHeJTd5OPrx
	 hlL0glAMSwzYl2aMCxFS25HSSAu0GwYjcWkxW7t3QoYKXosINVWKgthqiZOYMIcO68
	 kSQQ9ses0DT4w==
From: Pasha Tatashin <tatashin@kernel.org>
To: akpm@linux-foundation.org,
	pratyush@kernel.org,
	rppt@kernel.org,
	tatashin@kernel.org
Cc: chris@chrisdown.name,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	liveupdate@lists.linux.dev
Subject: [PATCH v2] mm/memfd_luo: snapshot the file position only at freeze time
Date: Thu, 24 Dec 2026 08:20:44 -0500
Message-ID: <20261224132044.879188-1-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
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

Sashiko flagged an unlocked read of f_pos in memfd_luo_preserve().
KCSAN confirmed races with concurrent lseek() in both
memfd_luo_preserve() and memfd_luo_freeze().

Drop the redundant snapshot in memfd_luo_preserve(), since
memfd_luo_freeze() always saves the position before handover.

Userspace can still access the memfd during freeze. Taking f_pos_lock
would not exclude all position updates, as sendfile(), splice() and
copy_file_range() can update f_pos without taking that lock. Waiting
for the lock could also stall kexec behind an ongoing I/O operation.

Use data_race(READ_ONCE()) to take a best-effort snapshot without
blocking or failing the update. Userspace must quiesce operations
that change the file position before freeze if it needs an exact
offset.

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>
---
v2:
- Document that userspace must quiesce file position updates before
  freeze for an exact offset (Mike Rapoport).
- Add Reviewed-by and Tested-by tags from Chris Down.

 mm/memfd_luo.c | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/mm/memfd_luo.c b/mm/memfd_luo.c
index b8b995f65e8c..1ff63bfb7334 100644
--- a/mm/memfd_luo.c
+++ b/mm/memfd_luo.c
@@ -43,8 +43,10 @@
  *   allocating pages for them during preservation.
  *
  * File Position
- *   The current file position is preserved, allowing applications to continue
- *   reading/writing from their last position.
+ *   The file position is snapshotted at freeze time, allowing applications to
+ *   continue reading/writing from their last position. Userspace must quiesce
+ *   operations that change the file position before freeze if it needs an
+ *   exact offset.
  *
  * File Status Flags
  *   memfds are always opened with ``O_RDWR`` and ``O_LARGEFILE``. This property
@@ -84,6 +86,7 @@
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
 
 #include <linux/bits.h>
+#include <linux/compiler.h>
 #include <linux/err.h>
 #include <linux/file.h>
 #include <linux/io.h>
@@ -387,7 +390,6 @@ static int memfd_luo_preserve(struct liveupdate_file_op_args *args)
 		goto err_free_ser;
 	}
 
-	ser->pos = args->file->f_pos;
 	inode_size = i_size_read(inode);
 
 	ser->size = inode_size;
@@ -423,11 +425,8 @@ static int memfd_luo_freeze(struct liveupdate_file_op_args *args)
 
 	ser = phys_to_virt(args->serialized_data);
 
-	/*
-	 * The pos might have changed since prepare. Everything else stays the
-	 * same.
-	 */
-	ser->pos = args->file->f_pos;
+	/* Userspace must quiesce f_pos updates for an exact snapshot. */
+	ser->pos = data_race(READ_ONCE(args->file->f_pos));
 
 	return 0;
 }

base-commit: 507b1167dcd868ab7ad0fdb92051a723aa4bb44d
-- 
2.98.0.rc2.307.g244b56dba8-goog

