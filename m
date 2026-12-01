Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113993;
	b=i3Be61V7k6ISCmJkr4+ecXdacMnteaapPktpeaeuO9vNJNj3t+LqDEs0Wz/xbtK0GebX
	 SZcJaeHfUACalPw/GpRlExvzPjHQD6Ta+XWujnsMA4sdFkxh+jesOwsayTILGUPF6FfDT
	 iym6sHmXHft9xew93A2/I6DkQwkDHQcT3+BaMVdjjbuyEYXfh863Wg0JvhmB9F02EzPd0
	 CzO1Ww6TU0Yn4N2fnLOs3w0MFs5qiZ8pBqEfFU29YBWCw5+HeVVSvd7MxpGYbO0iA/+Kj
	 j0VVH/LbMbI6QoKXTJ+7d3c8I71pPv7uy9t9V9FBZgSkxIJ9v1P1JNqYEqQX9G1Vfuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113993;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+S8zVbYRRoChnRKuxxLc7MimbxZgxc3ITEIhG+zx1vk=;
	b=ubaBwB7pSktpzb/kVb9e3d+E0PgzEH5eg+J3hlxsGn2ViimRZI9uD1T2i7nIQeQk2wBA
	 9lwgs7IRYbbbCZ4n/L/z2twZYctuc55rienATQNY+Z8Jp71DzswkMrnblHuL3VokYXTAH
	 izTvFHAS5U+4PRQB1RJMSrUZVR+umPgA2hJWl4h4viI87f6g3uv3ySwNtrkCBcj/hDk5f
	 a/5S2UT0eYAusfbIdyEWIuNrHbz88Qv48ECvvsCPRR8y5T++eVuUpg/64Eso65hV4vaPF
	 9aXAPorwNeqLCbKcNzpiCQ9BioJqsHV5Si7p1/fPelwYLKsls+g6xIhHff3jqYLWkUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MiZg96NQ;
	arc=none smtp.remote-ip=74.125.227.129
Received: from mail-pj2-f1.google.com (mail-pj2-f1.google.com [74.125.227.129])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80045606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 08:33:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80045606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MiZg96NQ
Received: by mail-pj2-f1.google.com with SMTP id d9443c01a7336-2ed408b0d0bso64577185ad.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 00:33:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796113993; x=1796718793; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+S8zVbYRRoChnRKuxxLc7MimbxZgxc3ITEIhG+zx1vk=;
        b=MiZg96NQoClBkzTw7Xlg/Oh4UK+TtOQnkesFNNkVlsHzIvk1gAqS2srRq+Ki9NlYzq
         AJAkCVpGxbsEeUuZayXzdrh8jWE6Hom/yATqHdEmJFFojD8pnuxK2j1frHV83FdPFN8r
         GguRaKy1dJAr4vx1js03m8eUlI3SvZRzmgJlIvJUVObzP4wcftGAkjJbuZBLgiKRxN2z
         rkP+PhOzZ12bAfdsQPQenmrausj1rwkjrmrdFeuI471KRtUO+yDJTTANKnklp3WY/nr1
         cvSacj6/U7cNwzK7LXPwC/eqRHH+9PeTI7Va2yGCnisqReRAg5BT13ru6IwT871A7hoc
         RfpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796113993; x=1796718793;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+S8zVbYRRoChnRKuxxLc7MimbxZgxc3ITEIhG+zx1vk=;
        b=2Sy023RDKKy1IgUujVnwXyeGOSJ55knOyMUwBFQvU8rWxSKWNg8V0hl1hIUm0F2SEJ
         FdBl6pFtyU2hCfjjRUFjcn9u0skK+Say8SadiMRXp8YDC5rPT+dtaxqv9WU734sLhm+o
         N0rGSc3V9QfAncqA6o3PHFeTP25Ox5lT9EMBZ2+ELoM5aqU425ex1VBlpGMnBWCvrVFt
         hQFou2k3UVTdfGCYK4mrDGMWvIV0QIFjiJ4acfSnOx+em9UhhkbSQJz4GAXPbynJ7Uqc
         +qaTnL6dPpktKJmMqPYsI4ovBtSDdRCMiIenGYYq4Apd3vUBLANJ4SN/4b/JayT/MVsy
         iXZg==
X-Forwarded-Encrypted: i=1; AL+hErF1xESMDwa8MYe1OeMBMIx93DbCPF8R/MR2jk4b67UiI7T4cMqgiloaD37b2PIWe5Y28+LjCMiMhxUB+oM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9kXi3kURT24DwJIlflFl4gNwplk60zzvSgWZR1mqnRYE7VaR5m
	fTZjQ0sNGS2F8H/sQTEgFXqCIjIMRqD81bJu2JmNWqSX72TrBD3UYpb6
X-Gm-Gg: AZFdTZf6ugcIdu5tW82zE4AuzvM8ne90P2JS8f3hp5dwDGeCwX+rJKuKFSBGMz8GWLk
	PYzvNKpujd2zXKzdssbZ3T/VDSGUUcPbd6gwJe1VDw3OGyqdKshkibiDlJwkD378uUSwI9TtqOq
	Z8xhwOR7fCrEaSKwu5orZSY6reBb9QPMvXSRoipMrGGuOy0A+QiJg8ZXl+uYbbTEFavqFCb0XxR
	qWsNnfSVQbUKWTl1S7amCeqqtQO0EiWipFfYRTc9eii2Q/6LP7tKziqZw3DCDvL/Pek7UweSzOc
	BO4F42uO0rJOGTDCFC9QIW2hD+2djPCo85h/jvIM3SZAaeLlpoZNp+9gmgQHvKo3lnS+XGXA8MP
	i68ocRI90cyO59K1RJDd21UrzozZmCnhcJPelte0UciXRTWF/MZN+u7+Bjah87TPXreCEHv32G3
	qL5MMKUCI8RExjiCl2yuWdtn38uw0l2tPlXtZqau6FHTeW2IC1BwSFQKVrYLSyttPAFWGHhMn5s
	UWUzUWpcqwcxqSoPuuBA87+j3Iazaye1y1yyQyCyOKCW36ujTjlMDNR3Nj13v6u3jY7/l+by19g
	KdZULLS26kvi55b6zuh9JczFj8x/plwT8wgGjuzuDwDTJg==
X-Received: by 2002:a17:903:240e:b0:2ef:f656:2dc2 with SMTP id d9443c01a7336-2f03f14102emr375343345ad.31.1796113992786;
        Tue, 01 Dec 2026 00:33:12 -0800 (PST)
Received: from ThanhNguyxn ([2001:ee0:4101:4a8f:294a:adcf:603c:1c4d])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0742996aesm148404315ad.11.2026.12.01.00.33.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:33:12 -0800 (PST)
From: Thanh Nguyen <thanhnguyxntester@gmail.com>
To: David Woodhouse <dwmw2@infradead.org>,
	Richard Weinberger <richard@nod.at>
Cc: linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Thanh Nguyen <thanhnguyxntester@gmail.com>,
	syzbot+f9e8c522812e12a70ee5@syzkaller.appspotmail.com
Subject: [PATCH] jffs2: reset unchecked_size on summary fallback to full scan
Date: Tue,  1 Dec 2026 03:33:03 -0500
Message-ID: <20261201083303.521-1-thanhnguyxntester@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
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

In jffs2_sum_process_sum_data(), summary entries for INODE, DIRENT,
XATTR, and XREF nodes are linked via sum_link_node_ref() with
REF_UNCHECKED, which increments both c->unchecked_size and
jeb->unchecked_size while decrementing free_size.

When an unsupported compatible node type is later encountered in the
same summary, the default branch falls back to a full eraseblock scan
and restores c->free_size by (c->sector_size - jeb->free_size), while
subtracting wasted_size, used_size, and dirty_size from the superblock
counters. However, it fails to subtract jeb->unchecked_size from
c->unchecked_size or reset jeb->unchecked_size to 0.

This leaves both c->unchecked_size and jeb->unchecked_size inflated by
the previously scanned unchecked nodes, violating the space-accounting
invariant and triggering BUG() in __jffs2_dbg_acct_sanity_check_nolock().

Subtract jeb->unchecked_size from c->unchecked_size and reset
jeb->unchecked_size to 0 before calling jffs2_free_jeb_node_refs().

Fixes: 7807ef7ba2a4 ("[JFFS2] Fix summary handling of unknown but compatible nodes.")
Reported-by: syzbot+f9e8c522812e12a70ee5@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=f9e8c522812e12a70ee5
Cc: stable@vger.kernel.org
Signed-off-by: Thanh Nguyen <thanhnguyxntester@gmail.com>
---
 fs/jffs2/summary.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/jffs2/summary.c b/fs/jffs2/summary.c
index 4521a7723..94d0ce7bb 100644
--- a/fs/jffs2/summary.c
+++ b/fs/jffs2/summary.c
@@ -557,7 +557,9 @@ static int jffs2_sum_process_sum_data(struct jffs2_sb_info *c, struct jffs2_eras
 				c->free_size += c->sector_size - jeb->free_size;
 				c->used_size -= jeb->used_size;
 				c->dirty_size -= jeb->dirty_size;
+				c->unchecked_size -= jeb->unchecked_size;
 				jeb->wasted_size = jeb->used_size = jeb->dirty_size = 0;
+				jeb->unchecked_size = 0;
 				jeb->free_size = c->sector_size;
 
 				jffs2_free_jeb_node_refs(c, jeb);
-- 
2.56.1

