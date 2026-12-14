Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255204;
	b=2AIM0bj7GlCiMTRpajI/yRNs9F0BL3F38/rYkl+nWYz+e/HInscL8z2yOZV/T4qH7UjI
	 fsd0XGVGt3IdI78XLXxB6xnaqwpJkccD2QQYo31sYVCOEilnDniTCVZvt78VwhQ3zDV/E
	 VcW9Iqzb/FrMdtO4/OUTLvDshnNIX8jeysC5L1guiGeS0SsA+vbdoajdp4NeKsykbMTUk
	 RWHyi2cnygRhfmibSEsEMQUWJCBHRNSNJ3/6tktlXvvB0LE0hc1OO2A7cnaIBQJgxewFu
	 yOBWllwpR1t8/9mXJ/mfrehgEQbGAniow6qeM6vpj3GC5vs8Ghoj4XdVSPTYL+UL+ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255204;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WhW7CY3g07XOPB4YPrATlY4KFrISvUEV57ZmqwWQHY4=;
	b=YJhL1Bo+Bv5r3HBdWRqMQvvAKDi7wI83TUNaYnmZD1XllQ1ofMSUK1fH/aGDX+XOr6w/
	 qfdeLRGzRYFDrh5vSlI27crWtG0dLrlZ46QSz4rKmJEFTGGTHYDyeltbtyytOEpC+py4f
	 dkEQWFM1W8flICoUmmSRmDfWeQBp9KUsyhxBs+sy4/CTAwyISk+4+hBMhTVe3bgl0fYwM
	 4L58cYzxIRlFLYAix+pXxMqd33wTjYRalIy+/98KOU3miUpglM7E2IX4ttPcZt8/Oyiwb
	 Z/2YGjhalPE5sUgyHwOXSpHs8zObIlw5/7aUYUI/pwPmcHk3WBV0c5SkPhh9QblxA7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xNZFdidx;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61C59606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:33:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61C59606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xNZFdidx
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8dfd285e3b9so1744249b3a.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 05:33:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797255204; x=1797860004; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WhW7CY3g07XOPB4YPrATlY4KFrISvUEV57ZmqwWQHY4=;
        b=xNZFdidx0edPMbK0JoblvUF7V7LFfmuOXSya+HbdTUTERF8PT0nxPSLm70sC2AqOvV
         2J+FkumniPe8yJO/Lb/gZu9IIUMe4YHudXNTX86TMDaBcuJ9XEYmzhKbf9j4IUiN7zYc
         B/R4a9j+PyQGA9H+KBYYUyZPhOTas+P1cgwr+mThzGN1XoML6XL8xA88dsv+qW+oDjv+
         i1W/E1xhmDpP9+9wXA6x8ZKkE368iAAMGWRAxn7lwBkhIcldE+urVb7muMvdu5h742nr
         XvZpOt0pHvhZD3ztZpiF36+mEd7KtZhU9zaD4WRcQagAAwj+GqgYN4FpkmK+gXeyX7Pi
         8bnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797255204; x=1797860004;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WhW7CY3g07XOPB4YPrATlY4KFrISvUEV57ZmqwWQHY4=;
        b=w7V1IFRgrF3fYQAqH0Mb9Z8XZpgd2psDA9XQLZZNYbo7s9MDdmPll4za1On6qEFczs
         7hT/YXWfVgLxTHr6c6KaG4BchJq9w/gPnUhehG3R0Fc7qKP8XbvaBdIoQ7zqEIAfMTm3
         UP2OopMTZANW8Z3PEvfpXx6PwAOnI97QjlxaA2LPw41yEY+WI9Jhz18GVGIZ1zVLj8al
         EsYsrW+MDD4h4lEVdomXWUmMN7id+t43t31MHADPMEAebY18dfTL1nhvj3tPXLXJKQX9
         NtAs2vfzJ+VbWlCIenbhhMOGrFTQ//Ig1ZiYYGx/EV83Cku9+nafk6/WxJ0cK81Xl0bu
         DDMA==
X-Forwarded-Encrypted: i=1; AL+hErER1vhk8dW2aPrqE16efE+55nDIz7Yfsba9UIxUTkhSxC2gPMqRIRY/8XgGoLvp2Pkg2OB6x3x2n+T0Aws=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqY6j0iY3Tk1d7SnnyZaQ4ZawBcTyJLDOE/VurPkvAP46yhmHm
	zU0wfmpatZDJJY5MEjlR2q+1AEu+3V/4o/awuz+bHVujPMsQozS5/Du5
X-Gm-Gg: AZFdTZcGVoNAlGkoVQ+sezrEOxAgy6twV8AvoOoqWs3VBcvVxCwaST9XboLGmPZ/0Tc
	UJMfPUaGvHD2JhyUzZdBplDPcawXERf5yK5qCFKzl6MErL0VZrDiGJH48jucbRKTYzGGBWd1f01
	z6MzvQdzE06ooaILkLEhFIeHJqUimhiVEG/18cQ7xf5EY1/zE3F3NfALvuDUsdPc+tDRJNTV1Ms
	UvWgbcn08QZ0VDlCl65tJvIWEIvugk2VxyQG4xB6/K2sBmdeYCKCeQyRcJr2qRf/jxc0a4WJK7G
	Z1876N0dDM3W0Js3+JYsaNyrOdvJiPjSprcnL1hCwL/zAaIN6YVuk5dUpHtSSK8uHLA1kBEderc
	EUtCtEkEpWgqkR/ddFVZro+3QUWxJDaupF/lGA8ZUGocEg9EpPBgFxq9TE2lh3g+FXqMHXbNO77
	O1SXlUxBfvP+ATMpin9INFjyDWnFQVtlkh/34CJnC0jg6LnU523NRWjN75oCxQUNmlB0rh6KiP4
	lhiveHs0IaLuKU4jHPiDqsUjg7NjB9oFR7HvqAgchUBDuRS6PxZvpxzeI6GWFuY4V1WHsftUDeb
	JHYy/QuyJ+2DkaylsXa2Gsv9nysnwoa1o/Fk+Q==
X-Received: by 2002:a05:6a00:94c7:b0:8e1:421e:740c with SMTP id d2e1a72fcca58-8e981462d6cmr5085199b3a.3.1797255203389;
        Mon, 14 Dec 2026 05:33:23 -0800 (PST)
Received: from localhost ([143.92.118.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea422fef60sm3608990b3a.7.2026.12.14.05.33.21
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 14 Dec 2026 05:33:22 -0800 (PST)
From: "YuKun.Song" <rkun422@gmail.com>
To: Theodore Ts'o <tytso@mit.edu>,
	Jan Kara <jack@suse.cz>
Cc: linux-ext4@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+c9c72dac0af06fc4c94e@syzkaller.appspotmail.com
Subject: [PATCH] jbd2: use proc_remove() in jbd2_stats_proc_exit()
Date: Mon, 14 Dec 2026 21:33:17 +0800
Message-ID: <20261214133317.43869-1-rkun422@gmail.com>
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

jbd2_stats_proc_init() does not check whether proc_create_data() for
the "info" file succeeds. If that allocation fails,
jbd2_stats_proc_exit() later calls remove_proc_entry("info", ...) for an
entry that does not exist, which triggers the WARNING in
remove_proc_entry():

  WARNING: fs/proc/generic.c:742 at remove_proc_entry+0x313/0x520
  Call Trace:
   jbd2_journal_destroy+0x4ef/0x930
   ...

This can be reproduced by mounting an ext4 filesystem with fail-nth
fault injection.

Use proc_remove() on the journal directory instead. It removes the
directory together with whatever entries were created under it.

Fixes: 8e85fb3f305b ("jbd2: jbd2 stats through procfs")
Reported-by: syzbot+c9c72dac0af06fc4c94e@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=c9c72dac0af06fc4c94e
Signed-off-by: YuKun.Song <rkun422@gmail.com>
---
 fs/jbd2/journal.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/fs/jbd2/journal.c b/fs/jbd2/journal.c
index ee8c916cb9..00aff705f2 100644
--- a/fs/jbd2/journal.c
+++ b/fs/jbd2/journal.c
@@ -1246,8 +1246,7 @@ static void jbd2_stats_proc_init(journal_t *journal)
 
 static void jbd2_stats_proc_exit(journal_t *journal)
 {
-	remove_proc_entry("info", journal->j_proc_entry);
-	remove_proc_entry(journal->j_devname, proc_jbd2_stats);
+	proc_remove(journal->j_proc_entry);
 }
 
 /* Minimum size of descriptor tag */
-- 
2.31.1

