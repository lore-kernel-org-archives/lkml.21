Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797193187;
	b=R0MMoSO1LNGoVWAsGrwOqqZCtjdoynP/9S7kN8iy5VZaIxOzOoB5zEDHR2L2u8ooOKz6
	 1gSRzPo/S9QP+kge8csm83/sNtemUvs3w9e8RR9XcH9duLel5eL/6cKvO6vEs62Do5Kpl
	 +z3w/T0V+He/tgP3MpZl3pKWkXSVQV9TlCbK0GmL3sif/TYM2/5FujTVuAC2ZX1bSFNxa
	 I+Fgyvmv0/Fg5SsXQjorRUGSuvskNEEsRRJ+GMZjZklnNov8e9mEWpHUx4Bi/hYsa7aIO
	 E2vOeMUPB4EdgcjuDYcm1Ly9p6ii9KEi2oEQ56oGgpBwRQua3L3oiWYApZgtDccDCfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797193187;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8YZxWm/G9xd7KIUg/zxwCGYlY0XEm5MRo8Zpm8ynoE8=;
	b=Hirm6iXivZQwYure04SevlQn+SPBFOHZU0nJMrr2TNatrlAVmQEataN7cgSlPvlNIa67
	 VlUZE/89tTK4xdev5bfbGllE4anCiVBSSHDSQApJwlir3dN+r832JUUjXf+oyC8ya97jQ
	 ts2W3vuA+go1sdAt4/f31ggoYYvUEOPT+bqSrYpf1Dp7fcoIDuXWfxrAAU7g6Hd61uXm4
	 KBmvxjBaeSBkA+YHg4LI/6m3JgrEkSaCBTQvMawwClk8CnBEekQh4GZCrLFH/G2xR9cOj
	 bcAccdgledWf/FlxQqstpA98SfwDrNcE176ZOXaVQQQxpa2yStxq+UaQVvEJxbMSvqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XshmSSCo;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50CA9606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 20:19:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50CA9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XshmSSCo
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-94b0361b7cfso95036385a.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 12:19:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797193186; x=1797797986; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8YZxWm/G9xd7KIUg/zxwCGYlY0XEm5MRo8Zpm8ynoE8=;
        b=XshmSSCokmy2//4U+pTyrKypwEQwBqiAbRJebvnodnN+XKm2sDM7Yajr4Ge56lnaZf
         zHgGx7Wb/kOFHNczllcWYGj7+sQtSuDgIJ1BmYESmRdHDlyXuv5TBNuJSQZ66m4ronIi
         V324Wdo5fWRLe0drOxdvhwa9DVoX4c7munqOw7D7aAFBR34n7dUwrF6BcJIdQg6voZnJ
         fPy+eN2NjkEv67rEExNVuVi7gUxKaPCi1y7v5B1yjQXXPD3ezMObxBXOhrXvcIIFJesG
         HRS1EPSg823Yvj+7bhUKUEBZhOSPLOwDl6NWQqk4/Yxs9HwgHhhZ27hFHlTDh+QA8VTk
         RSVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797193186; x=1797797986;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8YZxWm/G9xd7KIUg/zxwCGYlY0XEm5MRo8Zpm8ynoE8=;
        b=r3wj4ImAgkIEEzdHVDlFM2jPT4jvZFvcZm2i5srJe882HHN5eBFUvszY9wlYNHSjWx
         JTY9XQ8QAc7CJ/7iKR3xnms7yQqmlhTsHnp7wkK20Q3+L4NQSse9Hq5WHHeV0MGEHzgP
         Vqqt9gGbDBn4dtkND2MlWi1KHHthiOtIxt14b7mx7ogcpSFEUdXJnjnKUna8hq2Wxf/k
         iyCFLGZYDKe3QpxKoeBbBYQoz9bBVmrx2PbwcWUBR51IgxGyWJrE3zmvyhQs/6jbnEOY
         LMFTO3FDCjr/OySb7xzx81qrwsKHPkiKueybybXcnrMfY6V+ST+dSD7dHFH8uGWoUbs6
         eXsg==
X-Forwarded-Encrypted: i=1; AL+hErEdKbbhvGErRyyHJWtb+8SCF0yt5NJoWTS+5pU/h2OYqrUJDHjM/y+WV6+bRi7aTtIar0bvtqLDVoZ0HSQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Ofi8HRDTHJqIH5lzI4mS0wowF4XOENKyC/KAyu5/Rk7kzC32f
	IPmXdQfWUIgYH6lJM8PM2uYqqC59y6aRkeyu349pWz1j2IcfKQ3V3gnq
X-Gm-Gg: AZFdTZc2M+U5PiHa7PwN+3tm1UgXD1PRgwf6MSxfnUizJvVM/oeKZ7Asaw0GOc0DqcM
	ymojlYm8XMsrAOXvnn5gw8resUeOOkn3RJPc2Bmr7fCid3QWl02LBIeEw7VFXkcd8wbzFpWVzbg
	+k8FITOGuuf8Xlh0wk/JGOCG4VQ1QEIlbu5M4fLcjpNl13pQ4191XWs/VvADnDxXwqBqGnDcl/Q
	EVRuXunhX4GHsEdPqwn1waGQ//+CtQncdqbhYiBxEiO8w8Csae0PWR67vyOamTXyek26IFALkrL
	YqicGviyJRtdNxlPTh4CbDkVSV/AAEZ8f6i9YXPlmpWXircCQ6+fnSUJh/K/zI3GrhQeqNgZolR
	gYhEl1N77SSOdS7g815Pfy51C2tDDCTt90U/24Zcg57xuIl9y/C8HNjicVI163h4PBJ3niDT6fp
	iYhKIW3tc+JFoL2D2Dv66wJxeemM/K8FzPZPl3u67QB+79+huuaSeDshPXIycO1+TJO/qGD9r4d
	v+Ww6Mw3w0Wxiw425zhR155ajGg8sVI33YyShsUUy3XkGxc5+tdpBJKnqpwFOOOwYOKrL6LEZ6V
	HHOdwTUixUwv4gQTtk5yXxoybLw/9FkM7cEg9Fc2+qKu9JdjdAuiw9X0Z7AUAAoBjaYq707tiq6
	wKshd3ai8/WzRwWeAoEsyrf/2CcWHiYhV6Vn9JEw1804yoz8hTNwBHLuU3p+u7RAcW7KcZGPh
X-Received: by 2002:a05:620a:701b:b0:94a:8f4c:7d97 with SMTP id af79cd13be357-94afdefb038mr857463585a.51.1797193186295;
        Sun, 13 Dec 2026 12:19:46 -0800 (PST)
Received: from localhost.localdomain (c-107-3-155-154.hsd1.ca.comcast.net. [107.3.155.154])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94c27325ebbsm224996685a.16.2026.12.13.12.19.44
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 12:19:45 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>
Cc: Baolin Liu <liubaolin12138@163.com>,
	Ernest Borowski <ernest.borowski.git@proton.me>,
	ntfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] ntfs: discard freed clusters before releasing lcnbmp_lock
Date: Sun, 13 Dec 2026 12:19:40 -0800
Message-Id: <20261213201940.32534-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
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

On a volume mounted with the discard option, __ntfs_cluster_free()
clears the bits of the freed clusters in the cluster bitmap, releases
lcnbmp_lock and only then discards the clusters.  In between,
ntfs_cluster_alloc() can give the same clusters to another file.  When
the data of that file reaches the disk before the discard does, the
discard destroys it.

Discard the clusters before releasing lcnbmp_lock, so that they cannot
be allocated again until the discard is done.

Fixes: 11ccc9107dc4 ("ntfs: update runlist handling and cluster allocator")
Cc: stable@vger.kernel.org
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
On ntfs-next (b327e561ac1e). Tested in QEMU (arm64, virtio-blk with
discard). One process truncates a file of 1500 one-cluster runs on a
full volume while another one writes and fsyncs 1200 one-cluster files.
Without the patch 64 to 70 of them read back as zeros after an unmount
and a mount (three rounds); with it, none. The same 1500 discard
requests are sent. Four writers and fstrim for 40 seconds, and both
tests on a kernel with KASAN and lockdep: no report, no hang.
The first hunk is next to a line that "[PATCH v9 18/18] ntfs: check and
reserve free clusters in one step" changes; the two patches do not
depend on each other.
Found and written with the help of an AI coding assistant.

 fs/ntfs/lcnalloc.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/fs/ntfs/lcnalloc.c b/fs/ntfs/lcnalloc.c
index 7e00016f42ad..149faf08ab0e 100644
--- a/fs/ntfs/lcnalloc.c
+++ b/fs/ntfs/lcnalloc.c
@@ -1007,10 +1007,6 @@ s64 __ntfs_cluster_free(struct ntfs_inode *ni, const s64 start_vcn, s64 count,
 		total_freed += to_free;
 	}
 	ntfs_inc_free_clusters(vol, real_freed);
-	if (likely(!is_rollback)) {
-		up_write(&vol->lcnbmp_lock);
-		memalloc_nofs_restore(memalloc_flags);
-	}
 
 	WARN_ON(count > 0);
 
@@ -1019,8 +1015,11 @@ s64 __ntfs_cluster_free(struct ntfs_inode *ni, const s64 start_vcn, s64 count,
 		u32 gran = bdev_discard_granularity(vol->sb->s_bdev);
 
 		rl = ntfs_attr_find_vcn_nolock(ni, start_vcn, ctx);
-		if (IS_ERR(rl))
+		if (IS_ERR(rl)) {
+			up_write(&vol->lcnbmp_lock);
+			memalloc_nofs_restore(memalloc_flags);
 			return real_freed;
+		}
 		rl_off = start_vcn - rl->vcn;
 		while (rl->length && total_discarded < total_freed) {
 			s64 to_discard = rl->length - rl_off;
@@ -1050,6 +1049,10 @@ s64 __ntfs_cluster_free(struct ntfs_inode *ni, const s64 start_vcn, s64 count,
 			rl_off = 0;
 		}
 	}
+	if (likely(!is_rollback)) {
+		up_write(&vol->lcnbmp_lock);
+		memalloc_nofs_restore(memalloc_flags);
+	}
 
 	/* We are done.  Return the number of actually freed clusters. */
 	ntfs_debug("Done.");

base-commit: b327e561ac1e6a63d6a718ea05534089d68a1534
-- 
2.39.3 (Apple Git-146)

