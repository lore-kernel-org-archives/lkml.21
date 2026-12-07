Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796661090;
	b=BHEBsvd8UGQl6e5hauYCVz7TzzK4Ln2vQX/0zlcJrSxqk/JNm3FWC+fhKuF6JnIDZCdh
	 SoPHlaGWkLOw+25SuDVGYWfbNO09aY5AjmPgsCi3Le0qJ2xfOgjt9gA49OzLPfA9sMMrw
	 26VV6nRPtcevBgl+gu+1+I5BFiIaBJLLWFcaWufYLapPYHwaF0R3RqI5YXJTVmN3r9DoD
	 +B75SAT1MqVLOpnaCjcYs9vxNIeIBUpYW9rM43HJiBXECqbXTABsf5W4lAuh5g2CJhvvC
	 ppJuq8+u2jBhgWRjaJDC8X3dexBi/Ti5FnG/9JAZKPVdZh70RBOwMJzp+i7t+PPRcwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661090;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=rQPIV86k2C4fAGrBff3TJ27szWx8zZ0GsN0WL+rpvW8=;
	b=AqR+lFNuvvJ8hUyNkS+g17thU8wMgPp2A3s8PRGE0lYGXm3UUuVmAsVVmxiQFx5JOCNe
	 GgFtOKiL5q+c8Z3/+AV2lqgyTns839p8QxC3qUdHJixKDyRo7UYn3N/i+qk5eScY7EdR7
	 TzUIrZH39ai3kDnWI2uuCjRleluQ/F0lJNuYqotYT5aPk4ECyMHoEkjN2Jj/4ee9hILav
	 YKORQiEbv7KzhXARQ4xIJYiZUA6l1R4MPP2v3zmhWK89eZG8DC81YzK3Ow5+cNF6USQEJ
	 PVXAmUkAOQu5Rs9XC9k+WxL33ncgRyPZittqv8IMHcFdGB1GzL+oQ9eP0FBz7AaCodw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=iL2asUqQ;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73440606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 16:31:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73440606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=iL2asUqQ
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-3866a784546so4976725eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 08:31:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796661088; x=1797265888; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rQPIV86k2C4fAGrBff3TJ27szWx8zZ0GsN0WL+rpvW8=;
        b=iL2asUqQaR1DO9GnBKEBRkSqA9xvZJbboCbFaHQn9YEQXAxBnSlbQZmp1jagQZPrhd
         EjcjlUDoFLx6Y9clkIrl1MexTVK3NyhvwFjloml6VkubEIx0Le3vmf1TWZik6Jbfyy2Q
         wDr4HPsNA3Dk4ae5xQDZzQMfLqkvqEhjHZIJ4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796661088; x=1797265888;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rQPIV86k2C4fAGrBff3TJ27szWx8zZ0GsN0WL+rpvW8=;
        b=mSIF6HmtuAXwnfYNQikA9FYlMGsWrIMaHKOPRReXskSi2oX2Dv+FbA2uIz40WXg+0J
         5gm8BcGR5JD+tZ8TDwVmZJ0h2tKyhluvBm+XKbakJropKDEu/XpfMFHgP9ET/F1OTpXw
         L3xC84nJs9HW4S8WiDcp6NQCTD0jBWAlJ1MTqyuksMiv4maM5uJd21r8q/oQwNuXMDlA
         13/cqmtZ/t1kDtIlIKRIMH4gLE5J9KnCIOsNoSWsQKu3a/xnQEpfr86RwLAoXCnDsDHP
         5u+6/Ycm/pB8w3+W068CbkBDcSqCOvIRLILz6Zk1m2nN7mafuhG6JqRZeWhOnTsVHhRM
         +v+g==
X-Gm-Message-State: AB4q+uFh0hTbNMXgjMHjKeP1eWrBVYV005fzLIwUU98uuZ50nysTPHUi
	uaVFS2V8mCpQmZnUCFQEouu1OUp8E3go3hJ2tA19nNG1a7mYBIDW6voBWG8qHeoD5GP3ra+EUZF
	gwb1sHf/vaA==
X-Gm-Gg: AZFdTZfWSTO2cMPuzOO89ULGArfmhLBkV9VwimAbRV//QApnJ+ykSeycEqKa0g6fgN6
	UY4gEyQwAK8ychVD3AwFyajQwvKiMlgBBdoPSJUNgdDatujMsQoCCrwb1MGIJ8kMfgAGUvWVQV+
	q+q+2ajfCZrDH4dTyGzgcj8cpZj2esOEs+kuevQrrHd5q0rbQHXSRz9FFUwYeXZEueOOEZBGGaU
	U753ISoVH8i4AX7EtB5XJp7sbcKuCJcjNdpL5g8RGDaVf6/jLR0LWcGFp4U+7mczzkQk7QZfRv6
	XP4bdqEn+Tfjz9RbNLkTe06ZwpVpU5UMhGMldE/zeJXRXfkItPX5jscTgNblXqc4o6efq/+/mzT
	YZAWLpOAbXDwuXeBlZgeHtnSm4NCC0dxwzk6V0UwI2Owz41AgMMInV8Shuqq3h5Ql9dJNSxRLJX
	3OzK3nWzlLHUB+iaXCmNXFzSoSlOwtQUIhjD8/rOLLlyMmL+n/n0XELYBW0uaRd2vDcXoe+xvsz
	DP7HBoGQHSTvUvJOLD9a2GF4YUhORbW+XYhFF5EeDTYjc4l0AQ4KVnOWF2+UuwPAmyoxytCiZee
	zVfdU6cm87D99OGH1G9e/yNqemoNzzBtRa0SeOxrXzPqfsP3eNQCMtNHS3ux3wJoPR0QAdK2wWr
	Hul4byIt35xkljWcCd34vjtQ4jmc/HMmN23qO9dZ9/2kcx1WEC4kKXJborkFljAAI
X-Received: by 2002:a05:693c:4153:10b0:389:147a:fc4d with SMTP id 5a478bee46e88-389147b0693mr5557616eec.39.1796661088240;
        Mon, 07 Dec 2026 08:31:28 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bc9fsm41702940eec.6.2026.12.07.08.31.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:31:27 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	ntfs3@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH] fs/ntfs3: bound OpenNonresidentAttribute data by the log record
Date: Mon,  7 Dec 2026 22:01:23 +0530
Message-Id: <20261207163123.2851113-1-piyus@iiitd.ac.in>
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

The analysis pass of log_replay() fills an open attribute entry from an
OpenNonresidentAttribute log record: bytes_per_attr_entry bytes from
its redo data and undo_len bytes of attribute name from its undo data.
check_log_rec() only checks that redo_off and undo_off are 8-byte
aligned, so mounting a crafted image whose $LogFile has such a record
with undo_off + undo_len past client_data_len reads past the record:

  BUG: KASAN: slab-out-of-bounds in log_replay+0x8bf4/0x8c30
  Read of size 16 at addr ffff888019b448d0 by task x/9435
   log_replay (fs/ntfs3/fslog.c:4806)
   ntfs_loadlog_and_replay (fs/ntfs3/fsntfs.c:330)
   ntfs_fill_super (fs/ntfs3/super.c:1470)
   get_tree_bdev_flags (fs/super.c:1821)
  The buggy address is located 80 bytes inside of
   allocated 88-byte region (find_log_rec, fs/ntfs3/fslog.c:2472)

A redo_off near the end of the record does the same to the entry copy
(Read of size 40 at fs/ntfs3/fslog.c:4795).

Fail the replay before the open attribute table is touched if either
copy would go past the end of the record.

This was found with syzkaller driven by an AI agent; the fix and this
changelog were drafted with Claude Code and reviewed and tested by us.

Fixes: b46acd6a6a62 ("fs/ntfs3: Add NTFS journal")
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Needs a crafted image.  Tested with KASAN on d70570cf8003, whose fs/ntfs3
is identical to mainline c3500c5ef648: undo_len past the record hit this
in 7 of 7 mounts before and 0 of 8 after, redo_off near the end in 3 of 3
before and 0 of 4 after; the rw mount now fails with EINVAL.  The image
without the corruption mounts on both kernels.  Reproducer available on
request.

 fs/ntfs3/fslog.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/fs/ntfs3/fslog.c b/fs/ntfs3/fslog.c
index bb8d40bb5869..54b49a6f514c 100644
--- a/fs/ntfs3/fslog.c
+++ b/fs/ntfs3/fslog.c
@@ -4753,6 +4753,17 @@ int log_replay(struct ntfs_inode *ni, bool *initialized)
 	}
 
 	case OpenNonresidentAttribute:
+		/*
+		 * The entry is copied from the redo data and the attribute name
+		 * from the undo data: both must lie within the log record.
+		 */
+		t16 = le16_to_cpu(lrh->undo_len);
+		if (le16_to_cpu(lrh->redo_off) + bytes_per_attr_entry > rec_len ||
+		    (t16 && le16_to_cpu(lrh->undo_off) + t16 > rec_len)) {
+			err = -EINVAL;
+			goto out;
+		}
+
 		t16 = le16_to_cpu(lrh->target_attr);
 		if (t16 >= bytes_per_rt(oatbl)) {
 			/*
-- 
2.34.1

