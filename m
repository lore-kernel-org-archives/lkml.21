Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798012330;
	b=WcvdNAgPSs2VkuwFInxv5VMPYkn6Hb6uxYoorJ5Dd7Qx67y8oaDtYGnCxShy+aFP8kQt
	 vNwfSVsvC4h1y5HUXPLXelbAzZg+TPdc5O6p2VJ9tyiZMpUDSU+PW/6TBiWK8/I42EBsX
	 CFvDhvjEwIqbOn9L9bIKdRp6DTFDxBb4rfPjuDTJzXIcN9Whwz+b6T001mMSmGoQ4HP8Q
	 XFN9d4N3MXsQ9dtrDYqG8wnGmOCb5mLA5e1yihn8Akk1Xqff0gJh5X8Xxz9ybSKd4+XSG
	 bHbeSGT2emdOWyplxs5vhcIM4b1RVp5i6CYgLr6slLu0TJTCrwHx/j1eEvWwT4nWPeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012330;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=P26TQo6OeMUXXxMEPI9RD9+a/NVcbRBDq8eBY2gr7XY=;
	b=kKQyJ59B21KSPOAU7PxsSozsQY7deBonbXPZQSmDbMnp9bl8nyCiZbNcS0dxAdm0PG+V
	 Q0NVhABXdeT0GPNGJl0dUtp5Kf9OfzbSC3ALu4BUprm+hOAB4MggF5yWHTn5yAQltIPYK
	 nIdw9Wp62U4671w9QPMfz2NDHyN/9ZKuR9LS6sgJhfWBvaZf/ztJg6R5hhYUaoNyHkPXS
	 Ji37OiKwaF/yJzQcrkk+2cwB78xQvUmmiw8j3Un5SNVGF0ckUpaNmIR9EJ+cPu7C1Hq+C
	 NEMTzoDIN83uDkwe5HOa/dZGeU7fctBqnmb9jbvr03K8mgUkS4CZRdmZP0YLlHAgeaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VPA+NeCE;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3313D606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 07:52:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3313D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VPA+NeCE
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8e9fb9ca464so765609b3a.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 23:52:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798012329; x=1798617129; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=P26TQo6OeMUXXxMEPI9RD9+a/NVcbRBDq8eBY2gr7XY=;
        b=VPA+NeCERTnq3HGn3Nu+1jWGiuWEh9csoE2PzY7uJUJCPKSLqJN79GnC1cpl/dXOvZ
         4DY0fcXJz5GxGv0j1LLug54kTUIbqqwqCev1PFviKi4Kd/vwoiu9bEBzei5xRf7Y2zdR
         +39uXio96kLM7Dj6GNkRq4jkUCGef2qD0G+qBktxxqq5dbi+xn0QEbD+TdbEeRi3y5Bv
         VWht6A4UMDrqr+eJSDRg6iGL8kH+L5ru5BpnoDo+EJ04wy0JZHfLKRqhyK2Ii1TWbFbw
         SorqAtwhvPeGN7B+369H3ONzi4uchO+ShUccaqbCrMJnRWvW5qeYpfaMpeUZGPh+VjQP
         /Uyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798012329; x=1798617129;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P26TQo6OeMUXXxMEPI9RD9+a/NVcbRBDq8eBY2gr7XY=;
        b=qBbvF9/O9cyQH1SCnXjy3tyfSFe3grrw0G78B4agPrHVtfT9aQd1XeIPBpcc/Lenio
         D8Oh++yD3I2sImM/sxgTx5eMjp0JquzCJW0U9nmy/MzkSBqa7XWwWlW1fB+xvMgHZdAo
         aA1xRE3zSKF52z+hcqKqqJypHHKjv4pDOc7yayVjnmKNAImE2lBGq1obJxXaTDNXglcY
         AuAmd5U9E2J5sr9lUZda3yg5alGsD4AvQM9nVNLUVxz6GAAIN0i+RnYrtsp7s2GvKeG6
         h01NzSEmJdYzBmQdkmy6xZnn5IbHprzmVSdTFAKEIgNFjWUIA+J213m/P1W+3uS6h4Bp
         2G8A==
X-Gm-Message-State: AB4q+uGGjEFTxvgDqfHlhguxI37EWkv2TZf4PPn17eRzEVWaeZgJzUdG
	RVOOXu121UM99MvWbgQ5DMDbiK0EtUWR++ESCO9tT493rPm7uVYWZcqI0eW23NhB
X-Gm-Gg: AZFdTZfVpZWiPW8LHDvNG+jvxoRmfh8dxobLANGGxeRWN7veTKE01LLpZRDfeS0VAuk
	b7h1tEbcdtA5Y51PT759B1wYLQzNRbJVHucSLCupoWVUcnri4jQHW4BhMh9aHQfSxQqa4SBpacm
	7O8n0Uu7B1Nw14Rlq4DAYJHr4BDh3wFv/naQZ0IeLa1FFn2/gonQpqWAkKbIBJ5ia+hqc1p3IBy
	CT72VGk37SE8viH5UwWCGw8qUbY00rPrIBXH6L1u33Rt0cjBONHo53lrARPH8/TCG2PKMGw5b8j
	gFbYWyKo3+gAVG0PbkhMej01oE9gvWjL6t0nv+TY0OK7V35rIHkS7sgrn6aDRRc00tFxOJ9rkKF
	fjiSu1aQSesr3QCJkOEf75Qp009IrOMd/dFzduaK2ikjPe/ssy0jdluLHIVh+05SIV1jYgaIP2i
	SmFuzY0bn9SP8oCqGRrDBdDPoCifSUhbuRf/hpv7Q41zzRuJO+1tbACWEV1ozdS+Dnf4TspDTQ6
	gOJl/hXaEgQg90FpTTb+vIoJ547iaINtx9SQxNCYX75HmqT4bMgUhLAMFuS0ROMcyQGurYC5M+p
	jux8NlOuDWiGC8/UGFgirdGmut3RydWjFyKVP/DBfWOMZoT0LRABwRqhphrwbRerUuxqi3mDv5A
	2JGSYVNiw/wFs+PLXnAoiEWON00mApS90s8SY1Hc6tJHmhWzfd+T9Abs01Ycs1nyXI6ymYiea8a
	xwauE8Vin0TKQiQ1laK5RPiAOVcoRe9FlS/XFGcPTUDDKddvxAtfoqWSJd
X-Received: by 2002:a05:6a00:218c:b0:8e0:4cad:4928 with SMTP id d2e1a72fcca58-8f274dfc6d5mr4224671b3a.53.1798012329222;
        Tue, 22 Dec 2026 23:52:09 -0800 (PST)
Received: from spider.bream-herring.ts.net ([103.6.151.236])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cba8sm10409207b3a.35.2026.12.22.23.52.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:52:08 -0800 (PST)
From: Matthias Goergens <matthias.goergens@gmail.com>
To: hirofumi@mail.parknet.co.jp
Cc: linux-kernel@vger.kernel.org,
	syzkaller-bugs@googlegroups.com
Subject: [PATCH v2] fat: mark the race when copying a FAT block to its mirror
Date: Wed, 23 Dec 2026 15:52:03 +0800
Message-ID: <20261223075203.1930310-1-matthias.goergens@gmail.com>
X-Mailer: git-send-email 2.98.0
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

syzbot reports a data race between fat16_ent_put() and fat_mirror_bhs():
fat_mirror_bhs() copies a block of the primary FAT to the backup FAT
while another task updates an entry in that block.

This is only about the KCSAN report; I know of no effect on disk.
I/O errors aside, every task mirrors the block after its own update, and
the backup buffer's lock orders the copies, so if a copy catches an
entry in the middle of an update, a later copy replaces it.

Mark the copy with data_race() and say in a comment why it is harmless.

Reported-by: syzbot+018e6f695ad9bccb182a@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=018e6f695ad9bccb182a
Signed-off-by: Matthias Goergens <matthias.goergens@gmail.com>
---
Changes since v1:
- Mark the copy with data_race() instead of taking fat_lock, as you
  preferred.
- Say in the commit message that this is only about the KCSAN report,
  and add my missing Signed-off-by.

Testing: in a VM with KCSAN set to report every race it sees, eight
tasks allocating and freeing clusters on one FAT16 volume gave thousands
of these reports in two minutes without the patch, and none with it.
The two FAT copies matched at unmount either way.

v1: https://lore.kernel.org/all/20261031033232.2490931-1-matthias.goergens@gmail.com/

 fs/fat/fatent.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/fs/fat/fatent.c b/fs/fat/fatent.c
index acb77bc56ca9..76f5c38cc412 100644
--- a/fs/fat/fatent.c
+++ b/fs/fat/fatent.c
@@ -396,7 +396,13 @@ static int fat_mirror_bhs(struct super_block *sb, struct buffer_head **bhs,
 			}
 			/* Avoid race with userspace read via bdev */
 			lock_buffer(c_bh);
-			memcpy(c_bh->b_data, bhs[n]->b_data, sb->s_blocksize);
+			/*
+			 * This can race with ->ent_put() on the primary block.
+			 * That is harmless: whoever changes an entry mirrors
+			 * the block again afterwards, replacing this copy.
+			 */
+			data_race(memcpy(c_bh->b_data, bhs[n]->b_data,
+					 sb->s_blocksize));
 			set_buffer_uptodate(c_bh);
 			unlock_buffer(c_bh);
 			mmb_mark_buffer_dirty(c_bh,

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.56.1

