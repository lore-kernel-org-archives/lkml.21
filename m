Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796692750;
	b=vC1uBkUyjL2JCHjP9+0ZwFYqyuTCl1S5PG7//l4ApwoHWWXI6Ob7iQclJFNDXQUbrh2X
	 fb68Czh4lFX+hEiTuGLBcdaAHQHCosI7qsPkRQKY0s8IRytcvnklxa+phpPu5HvtgJ006
	 2IV2Z4OPiDNHW29BzGAmkVmy94dhSqqL/t3U7BfwTQxDguRrLtvI7Kv6Cg2scOry4QHpo
	 J6ywiGv+qplP+xn3B/eARQBct3NwIvKJPD8Zt2Hg2ga5bWHN81ohbqQp108lMqKq/O+wJ
	 KgUElMU91GzryXYtYtKmjp1enuieWHhSlgnr8PIvMMSjM1scqMzT5OwuBh6rqtgV9/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692750;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=dXlq8ABr8HZx9czzuXpm066RQq8js6irvn9hm2BpxjA=;
	b=WWrEUk7VLe2EAPoRNMOmBRCVnH5YdpO5B2qtBVgxSfomfEZuT0tvNLuK8UlN5iBBCZoS
	 L+2E55XkedFO3/wm4jS5I8r3TzxuQYgNkElu2G4Dk3TTESe/0xF3v88uz2DtdHn0j1DFJ
	 V5FbAXpKMHrPlLwfwmWRS8p2pLIxZqzTZ07vzBGHOiZUweNTSzcVUmtTo/mme6zKyq+Lh
	 AG+L5pqJSVgdhqruhmkJ0SG9SdZZO+r2V2rNoBMVYoG1Br1MUoEB/uwWJ1aW+embZYHmm
	 +Pt+9zer0dTsHdGSlxNmV5AzdKF86Tw/+pWmxQFgWlBs2+fxmZdrO8Nu+P0pNPkq5qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=C+kyNmgu;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0240E606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 01:19:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0240E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=C+kyNmgu
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-18818daa3e7so269208c88.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 17:19:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796692749; x=1797297549; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dXlq8ABr8HZx9czzuXpm066RQq8js6irvn9hm2BpxjA=;
        b=C+kyNmgu4WwMiOZV/n91E2p65Bse68r6medbFSZQPt5rXhdGy75Ej9slN1C8w2s72H
         7eUGhgjbzyR/cmD7KA9GPrj7dB1mMZc+wUjqIaLHXtrJTO2xNl6PGVZM19tY8HARzSO6
         GNa1OffCc/7llcXiaj4eGG2ECiU2xsBGHmgTE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796692749; x=1797297549;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dXlq8ABr8HZx9czzuXpm066RQq8js6irvn9hm2BpxjA=;
        b=JRM6ogPQORgS8cbWqqyZRvBfjTHsDsyfAfQifVlOIJrXqcpREaHcKyndAQZ47yMIaS
         EmgiFYwumZ8Kzg6sRKclCNOB7tPVxymWoXqjw5/uI40LhnfUFtrG8JfQhwlhsRC8eBjW
         ps1AEzeL6dNfsNuidC7PDqHOu7yXkyZQZ3qbw/DNHxVxGhgG6iXdUulrhOeblHJmj6ZO
         AoLbFzRuwqmIfKS0kCvRUH3cFp0gIKzuYsTTCkcAAAGi73HFmEFOTpbB7LfMVzZ7b4xM
         GikqWokjQ8KNK37GzmjYkAW2pL8Tnob6APyBUVTkxqvhhx9QA9boJz3WNjIylpjILVEv
         ALyw==
X-Gm-Message-State: APuU4Z/rkvcDWmU5xSAPKGxxbgz5cPtYf/LsbzbE4Sqsjb/2sRC20oWn
	P9mM0AoFwhK4xIGlv76X74QqF27xNoARaxp5CJ+yZT63ySNli0lJDJBSvkCIGN7S9COAd68GTw/
	i1tkSG8IzDg==
X-Gm-Gg: AZFdTZfq8ue+qboaPD8YGqAbR01ooGyCRVxRfjhtcxzoVg/PNoiOj28EYM/ahxK+RoZ
	/NWaAm7t+exeRSps0am9hGb6iUYVhPZymaA1HedYxbU7YStIGK7AxThVBmmz+2k1zN5cg9sK450
	xkspXz+sE0nQPJtwJqm+UOwHRutIAboeq0vjctaPln8p/Cl5kxncyac30rwdcptSOWNkAz1d+0L
	1kbYW7UbLnRD05kr5uk6Vc+J+nvOoiXDyy7sSBxvWVKyneqaGpnLh/LCr2W6x/DoZ0dCmTpyQ+I
	8HMQPrN6mDyq/FbmESt3Uyc4Tl3eFwjCzvzTaNU701FSOSmTV8hfBFQ5DKFIv7uzGMaI88djDU+
	egS+Pttv1fkRF/kvNBeyYOhO+ZTtIrHGIA37kqAqMy1/eOnaj3HF7d8c+0uq8FYSfIv3VZzlVW4
	8J180BfNj0LVO/q8SkdGzZssvzUgGwJBkcQJh8wTx2o+qcNPqbp8q2IcI594Z4DF646valVE4vT
	k4UA1JvYb/na/p/7mZy/eDTi+U5NTDvzxLdK0lMv2adkiE9vx+xKf5SyiF8is0VuF5bjDXcBsf+
	0q7TooZUTe7Yy+oyCujODjDWrgr3F6UqNnL4o7EQ5bXPkcNLn08Qn3Q10ATlfr0lJ9+rLdyafZR
	nZEI7R+fVFRLvuiTHqcGrK39V8jcmnsTOJQ5cqvVlr1BxW+JEc2j7i+uMescaCgkl
X-Received: by 2002:a05:7022:ea8d:b0:1b5:6e28:a2a6 with SMTP id a92af1059eb24-1b5f380078cmr1028398c88.9.1796692749026;
        Mon, 07 Dec 2026 17:19:09 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d63d04e7sm39794343c88.1.2026.12.07.17.19.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 17:19:08 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	ntfs3@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH] fs/ntfs3: hold the base inode's lock while setting up a stream inode
Date: Tue,  8 Dec 2026 06:49:04 +0530
Message-Id: <20261208011904.3084222-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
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

ntfs_init_ads_node() walks the attributes of the base inode to find
the stream and, for O_CREAT, inserts a new $DATA attribute into the
base record and its attribute list with ni_insert_resident(), without
the base inode's ni_lock.  The other writers of the base record and
list (setxattr, unlinking a stream, writes) and its readers hold that
lock, so they race with a stream lookup or create: al_add_le()
reallocates the attribute list under them and the record is changed
under their pointers.  One thread creating streams of a file while
another set and removed xattrs on it got, on a plain volume:

  BUG: KASAN: slab-use-after-free in al_find_ex+0xea/0x310
  Read of size 2 at addr ffff88804b835004 by task p/9515
   al_find_ex (fs/ntfs3/attrlist.c:162)
   ni_find_attr (fs/ntfs3/frecord.c:223)
   attr_load_runs_vcn (fs/ntfs3/attrib.c:1492)
   ntfs_set_ea (fs/ntfs3/xattr.c:353)
  Freed by task 9518:
   al_add_le (fs/ntfs3/attrlist.c:336)
   ni_ins_new_attr (fs/ntfs3/frecord.c:438)
   ni_insert_resident (fs/ntfs3/frecord.c:1514)
   ntfs_iget5_flags (fs/ntfs3/inode.c:569)

with slab-out-of-bounds reads in ntfs_set_ea() after it, and once a
general protection fault on an address made of the xattr value bytes.
Two threads creating streams through two hard links of one file hit
the same use-after-free in al_add_le() and ntfs_cmp_names().

Take the base inode's ni_lock around ntfs_init_ads_node().

This was found with syzkaller driven by an AI agent; the fix and this
changelog were drafted with Claude Code and reviewed and tested by us.

Fixes: be310476e886 ("fs/ntfs3: Add basic support for alternative data streams")
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Tested with KASAN on d70570cf8003 (fs/ntfs3 identical to c3500c5ef648;
applies to next-20261204), with our two other stream fixes applied so
their crashes cannot hide this one: the xattr test above in
4 of 5 runs before, 0 of 5 after; the two-link create test 3 of 3
before, 0 of 3 after.  No lockdep report.  Reproducer available on
request.

 fs/ntfs3/inode.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs3/inode.c b/fs/ntfs3/inode.c
index 45f894d182dd..18f3dd2b83aa 100644
--- a/fs/ntfs3/inode.c
+++ b/fs/ntfs3/inode.c
@@ -727,10 +727,16 @@ struct inode *ntfs_iget5_flags(struct super_block *sb,
 		}
 
 		if (ads) {
-			/* base record is loaded. Init ads node. */
+			/*
+			 * base record is loaded. Init ads node.
+			 * It walks and may extend the base record and its
+			 * attribute list: hold the base inode's lock.
+			 */
+			ni_lock(ni);
 			err = ntfs_init_ads_node(
 				inode, (__le16 *)&name->name[name->len + 1],
 				name->ads_len, flags);
+			ni_unlock(ni);
 		} else {
 			err = ntfs_read_mft(inode, name, ref);
 		}
-- 
2.34.1

