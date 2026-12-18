Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582767;
	b=FnK4hEjWGL3Dx/LAFE3lwZ2dNJmIh/iudeP4czXZURGjijswY6+/ebKlRIxe/S9+YCS/
	 q2/xwhZm+yn8Xw+5Y4e/z3RdsMo+AB/z53CRWCDvAk8l6k9KOUwCNPC+uPjq6YO0FKH7j
	 y31FcGPdRRh6y8HIq22r/eCrd1CA6cTg37b1C3DOLd18c9ZatU6TVWh8aSpXGZrKmfBWv
	 +5jAx4emhOPrCJL44zasFsSh81oHwfB9K+zvy51J0yOeTHmyBdlv0acn/A26DS7shPKX2
	 bIgP5ZJdg2efj+9wCN1HS36c73R925/kWnVUHsXCAcaOL5m0ueuuvLXrKtfBdNumDgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582767;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QQxTUBFx5BVOy7ebScshQZnmR4ChIuDUKvJHogtNIO0=;
	b=rrhV2DE0bWdu8DhX5vqHN35WD8rS7MeFvnlgLJ7qsQo6I6xxXHUd5DvBOyri4CzJsf31
	 +je+6/eISiK1JUXm+rYt3E8HurMyEGAFApThvtcpCLzk+jnLcWEXY5dfpuWLs9VGjK7Gd
	 3lCZRci0okl2rI20qUWdJ74/vMVux4Os4Kt11YuHtge96dRTFJKpjB5zNZ0NrFfp0BTx5
	 cB18JfeyZxiCodeA+1/vCXXLK2nGftVTxQ9VwqvQqzrW/pFrbsMJ4LdHGbxtJOfcHgU/I
	 rpCEKsIvP+rZcvjG0Au9hGC/A8/1WeNA8xwCEkVAtp2imcN6QJt7tkdfsHqw10FmkhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HZPqFkE0;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16005606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:32:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16005606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HZPqFkE0
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8b2382bf051so830655b3a.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 00:32:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797582766; x=1798187566; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QQxTUBFx5BVOy7ebScshQZnmR4ChIuDUKvJHogtNIO0=;
        b=HZPqFkE0+Qpq4hquviytyil5UFxwh+qVdFaqpUWH3NisGyAeSDVoKpLrp+NB7u1rZ1
         oxKrRy79OWULydCv7gnC7uraDuT/86OSy03DBH8L8QbL3xjs91enOZ9LbRNepM9mE9aV
         2bBQ+mJtbEARKxCxIdIKEN058lt0r5U2IF2nzgjycCpMuMPruKxlmB3RbCw7bcaHxxnB
         CIKxhBZd2MwXjsXnD82KYPXWEy80nA9QGWiShkhCCWCoI5tyW1qpbNosjO0Ui+QhMFrJ
         tdL/vgowK+ZlsSlW0a19D1dykCMFqbI7sbb8OXuXGRJ9d6oQUj5S+56f+L485a0e4hKW
         SBYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582766; x=1798187566;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QQxTUBFx5BVOy7ebScshQZnmR4ChIuDUKvJHogtNIO0=;
        b=nNBES9Hk+fFmP9NBquHfnh14478XBL0DX2r8kaNQGbYSYyrGNEAmE/OgvVL5/EUc1Y
         SAEvzHZufFxa0xw0yxbjwcldlxAKZccoG328ei/kGLpzjHMneIAAkWxT77OMB605mzyy
         eKEo2bh4MPTs8F4T9a8MKLx/3Y6AMIFi934cd3N194HSubKK7cbMR9uQ3kZDSfqZRajW
         AdqVLeRr4xXq6riFB4/LpUhdOuFM+YS91MfiqY4+gtAUIljEin8Bo4eW9YWi2+P93K02
         IzB0X/1Jm1dHmbefBJRDAC1h+pgYoPXRmWkyVE6+synhj/TN//5MEhzWJ4FncjvdnrM4
         vKmg==
X-Gm-Message-State: AB4q+uHnwv5JhQVj+r3UNm+qAwcrSkoWTelg6420FhiJnagynd9l6wIY
	052Avq2Qmj4hzjhLVLdk08aSjzNIme+PLeiVAIKLCgtuaKMoZa/YTEWV
X-Gm-Gg: AZFdTZf2dejKy2sDy9TeBOj3Me2cTjGAnVSDMrwBYaQIzXb3fjk6MAmsUyjN1ACj2im
	Ikn4g9Nvwj6uOtXEzjDtqGaufoKOA1nJrkIvJ9P9TBo9GrCHOZPO/BO9Wd7JVevMX9jnzuN5NQt
	XLVA5dr3u3bTIkL694O0/Yz9lU389ou7JNRJD/SaHUn+97TjJHfyaiW8ib5Uczv63GBTXRXM6jn
	ch7AEpRKPQmr+BoU0SGEUioUZgoMpQutdVbaaotF831qI+P2D6ah93L0WQJKwMAc2P6OiyQ9ZQ/
	4lLAnehIr8QQnYi5zsp204z0GY3FchL8/yeMZkvDA9WEgIonWkaDt9QAtcozAOrRNwPyHMoFZRo
	oOiF99gM6dg0dm1fRQRQRxgdW6lbQOKJbWcLYVQ0o97/jImxslMcMe8LIW7MXb2KVU3lFh3lh8s
	lrXZK3MdBjyUmpoSP9O105iXRVSsp5Rs2eg/FTX99lZfCcipH4x50KLA1DVvIYTpEZJiJPI8wsW
	LmEIuip/wGX88NjRzBnd09gHeW7daatE13cdOvsf90seoyqlXCAGZRzlTJy880YkHS5BqGMqjVM
	MPArb5a+DdoUyy3MiTPysCfKbz55GgpYCgeCc/KdSilIOmCFcUzvyn+VZicmxoRA
X-Received: by 2002:a05:6a00:4f8e:b0:8e0:feb:2030 with SMTP id d2e1a72fcca58-8f2113266damr3790045b3a.60.1797582766261;
        Fri, 18 Dec 2026 00:32:46 -0800 (PST)
Received: from ustb520lab-MS-7E07.. ([123.124.147.27])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a5a0b12sm10718065b3a.50.2026.12.18.00.32.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:32:45 -0800 (PST)
From: Jiaming Zhang <r772577952@gmail.com>
To: Andreas Gruenbacher <agruenba@redhat.com>,
	gfs2@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
	Jiaming Zhang <r772577952@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 2/2] gfs2: discard mismatched I_NEW inode in gfs2_inode_lookup
Date: Fri, 18 Dec 2026 16:32:32 +0800
Message-ID: <20261218083232.251194-3-r772577952@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218083232.251194-1-r772577952@gmail.com>
References: <20261218083232.251194-1-r772577952@gmail.com>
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

When gfs2_inode_lookup() instantiates a new inode with type DT_UNKNOWN,
it reads the on-disk dinode via gfs2_instantiate(), unlocks the inode,
and only then checks whether no_formal_ino matches:

		unlock_new_inode(inode);
	}

	if (no_formal_ino && ip->i_no_formal_ino &&
	    no_formal_ino != ip->i_no_formal_ino) {
		iput(inode);
		return ERR_PTR(-ESTALE);
	}

When a stale lookup (such as an NFS file handle lookup with a cold
glock LVB) hits a block whose on-disk dinode has a different
no_formal_ino and di_nlink != 0, unlocking before checking leaves that
unwanted inode hashed on the LRU after iput().

If this occurs while gfs2_create_inode() is creating a new inode at
that block before insert_inode_locked4(), the cached stale inode causes
-EBUSY retries.

Check no_formal_ino inside the DT_UNKNOWN instantiation path before
unlock_new_inode().  On mismatch, clear the glock object and unwind
through fail (iget_failed()) so the mismatched I_NEW inode is unhashed
before waking any concurrent waiters, while retaining the existing
post-unlock check for already-cached inodes.

Fixes: b8e12e3599ad ("gfs2: gfs2_inode_lookup cleanup")
Cc: stable@vger.kernel.org
Assisted-by: Antigravity:Gemini
Signed-off-by: Jiaming Zhang <r772577952@gmail.com>
---
 fs/gfs2/inode.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/gfs2/inode.c b/fs/gfs2/inode.c
index b8a06007e62e..bfa30b1fa06a 100644
--- a/fs/gfs2/inode.c
+++ b/fs/gfs2/inode.c
@@ -215,6 +215,12 @@ struct inode *gfs2_inode_lookup(struct super_block *sb, unsigned int type,
 				glock_clear_object(gl, ip);
 				goto fail;
 			}
+			if (no_formal_ino && ip->i_no_formal_ino &&
+			    no_formal_ino != ip->i_no_formal_ino) {
+				error = -ESTALE;
+				glock_clear_object(gl, ip);
+				goto fail;
+			}
 		} else {
 			ip->i_no_formal_ino = no_formal_ino;
 			inode->i_mode = DT2IF(type);
-- 
2.43.0

