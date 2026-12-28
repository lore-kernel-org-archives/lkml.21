Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798451902;
	b=vP2NdlgrfztfAZ1qs0FT2M0eSe5ijHzgUJfXRhoTdBKk9yO0dZcsZZ8LHXelKTc3S84u
	 ZQCzDc9ZsTgWUJjzx3Kk/8RsYFcZh+fiXxiq1qhFA41QzctOYObu+h8Kq9gFA2ypaKO33
	 wTUEJtCRK2s1tUDfdQjki7X+OVB0dZeP2GJjeJZKNJxDYvAHLzr7bzRWMgEG71jHw6K5N
	 9zUa520MjDHqKbBpFpCflYyP8OU8ayMNaOUEqTOmN02sNo+V33c9FXYBV1ZJW6e6Qa5nh
	 jjUdN/qFFzkDo1eymH1EfszWmOKbh4XOqGIn4bY38ycrPciSPfu9QZ51gjn0nO2fDaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798451902;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6gvqc32kSEtRrTd71xoSUNb6GyHlkiOUOLQwDyqqBjU=;
	b=r6G67QBxBsjZDsu6XCpxb4HFGvgBdmVRkIZ800We0ghhr8GaSyyJa36X1YTKFHlU67Vk
	 QV1abTpCzudT41TqDb4KCoKBKapiD08PlQeD9iqcRh4qMX2mixGf9v/r8Q+zwAVfwA4Gt
	 86zL1Gel07Hm/vFnWe0VQNOf3oucV9kFXdGmLh7CxGoKjZJp0pQYRu4wU1zxUYon5HVIS
	 acIIiGWLXbtTlmNT2XdUENwR1jWThLw2GAIGoaShqR7774YuxO9uRdPI2RYoaSffXMSni
	 Zqop4xwGrWUFRBk+PUOWPAa9/FZErmyo9qUD/24I1Bf2bcCkFBzcSkkLjVEA8Lz7R1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nELuAXIt;
	arc=none smtp.remote-ip=74.125.229.5
Received: from mail-dy2-f5.google.com (mail-dy2-f5.google.com [74.125.229.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EA88606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 09:58:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EA88606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nELuAXIt
Received: by mail-dy2-f5.google.com with SMTP id 5a478bee46e88-38ab487eddaso1225239eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 01:58:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798451901; x=1799056701; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6gvqc32kSEtRrTd71xoSUNb6GyHlkiOUOLQwDyqqBjU=;
        b=nELuAXIt1GjXAnXk81uKrgIWVkymWopsT2fZLIevNio5Co9Ne2m4h53kQYq5cyPJS6
         8khoVRuKBfAE5Q7d2aSdMtc6G34X2Tt1Jsn1fWd+zpEBFuFCRyRH+f60a7r0KAv0Da5s
         I0xFHRqxDMPVtgwuqFhSmQNiICiwgJIsi3OHhskrkhM6an0ZZ+44jgp3qFW1zEBeGBv/
         NB5+0sB/NxKsmK5lywHwtWj74GpN3PLPccLdmV9awCYMXw2Wlny6eooLCeC3MLK1qqtd
         +uidxc6EkpnItGQ6yuG4HVDLPFMZ/d5UIl3bHDStXGPqG7RRDL3VhndiMNUqOPBKw0/e
         ZWgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798451901; x=1799056701;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6gvqc32kSEtRrTd71xoSUNb6GyHlkiOUOLQwDyqqBjU=;
        b=lXKi2+g6ZlN80g5nYI4SCbP89H2gKPAXyxvlIEEDzk5jouJg5ZoVpBi2m8Vsa7h+6i
         KFBrOR9/pqnkxsgIBokCt3iS88SWW4VJh0dncNmRCS20wdn/v7yMn2VG7JJWCWM+hCU6
         8zUsGNlWAc+g3/0qT6QRRNLqK0e5r4hreA6nrPUNn3w25TgJnE3E1gwLqNq0fPx0Wc2Z
         Q2I55CQriNvmcKfnjoYuCWyvbRRvkIDFrRAWaS/1CQDMKEKpc5yNeFY4vrxT45X2VNAL
         PHiEhRuF7fSeJmXxsZTh3x7Z7bde1uSdWQccAYvWXGF3Fio9PlAQJPyvBmJ6OBUO3QQ1
         CIDQ==
X-Forwarded-Encrypted: i=1; AL+hErEOWQKbNo0nWkXklPIWcNlLZEu6TRxjCIgFlxGdX3uFlA4ds/kaARdZ2p0ZpthWboglMug5hc/k3ihHUaU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqPEL1m1jVPELSX28P3AfGmdqMhxUzQpvuIzazKEVq/dfqE2Mw
	u0Cqt5MReGu510rsy0jGyJsbU9U/RIdHNcJi30Sp7R2m7C18bWZ7G6hg
X-Gm-Gg: AZFdTZcrIJFD8yoMVCIY757nPRs+03SYt5iNwExmfffZupWlemxmjupgRY0jKtmpqeQ
	XpzkiSUzQ+8KtstgeEfFRUQ4vSesuHt520cO+ClYbg6K9BJuGLPeQbToFuNahW0q/t+gpLCd++C
	ddlVDaA4WH1EGDX+M+UQQOGtJDm3fv+9bgsVQbi0HOcnH+Vfr75Js2B5FhBm+IapDslc7pVntCp
	G/dBpigR0fcC9du63KrazgDZE7yAOTitBqT8qzY3ChOwbhjErPF59aiytFKRULYZ6qEUYsG6U+e
	0ACR+SaVRlnw/X4+mQv5s9O47hu2RqasBRgCcAC4s/BUsJWIFOQg4hP2UUGC0ryM+u4iAPQszXl
	W3R4AjeE2q6xkPbRj886JIh2S46aKMUgDCGfT47YSf8D5o9gp1MMM5/4JhK4xVSwxTsJQtOu66R
	rADDCpP9ZhQgHTro8+X5Ou5esVeKUnUsQXHxKRAIKjc6SWKq6x42NZMANkyiO6GwLKzsxei/6oh
	Ai2oJgH3DOBUEjBoIKbgArwLHCcYMrHg5yyyEMs+KBxKrWzf36g4V7KMTxTLlMxQYsstP0sIV6Q
	6vaciQxZXH++ukB17k1J79r3qSnTki4EZvItC9kU0gWRkQ==
X-Received: by 2002:a05:693c:8844:b0:38a:b414:e22c with SMTP id 5a478bee46e88-38b18357f2dmr21436824eec.14.1798451901420;
        Mon, 28 Dec 2026 01:58:21 -0800 (PST)
Received: from MS-A2.. ([38.71.27.225])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d047cd103sm61917264eec.0.2026.12.28.01.58.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 01:58:21 -0800 (PST)
From: Li Ruijian <li.richking@gmail.com>
To: Jason Wessel <jason.wessel@windriver.com>,
	Daniel Thompson <danielt@kernel.org>,
	Douglas Anderson <dianders@chromium.org>
Cc: Daniel Thompson <daniel@riscstar.com>,
	kgdb-bugreport@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Bradley Morgan <bradley.morgan@linux.dev>,
	Naveen Kumar Chaudhary <naveen.osdev@gmail.com>,
	Tim Bird <tim.bird@sony.com>,
	Jens Axboe <axboe@kernel.dk>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>
Subject: [PATCH v4] kdb: fix NULL dereference in kdb_summary() before bdev_cache_init()
Date: Mon, 28 Dec 2026 17:58:14 +0800
Message-ID: <20261228095814.4023083-1-li.richking@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Running the kdb "summary" command at an early kgdbwait prompt crashes
with a NULL pointer dereference in nr_blockdev_pages(), because
kdb_summary() calls si_meminfo() before bdev_cache_init() has allocated
blockdev_superblock.

Calling nr_blockdev_pages() from kdb is also unsafe later on since a
stopped CPU may hold blockdev_superblock->s_inode_list_lock. Read
totalram_pages() and global_zone_page_state(NR_FREE_PAGES) directly in
kdb_sysinfo(), and drop the "Buffers:" line from kdb_summary().

Fixes: 1008fe6dc36d ("block: remove the all_bdevs list")
Cc: stable@vger.kernel.org
Signed-off-by: Li Ruijian <li.richking@gmail.com>
---
v4: Drop the "Buffers:" line from kdb_summary() (Daniel Thompson,
    Bradley Morgan).
    v3: https://lore.kernel.org/r/20261226051836.194855-1-li.richking@gmail.com
v3: Drop <linux/fs.h> and the blockdev_superblock check (Bradley Morgan).
    v2: https://lore.kernel.org/r/20261224104633.3159354-1-li.richking@gmail.com
v2: Rewrite the commit message concisely (Greg Kroah-Hartman, Bradley Morgan).
    v1: https://lore.kernel.org/r/20261223070203.461205-1-li.richking@gmail.com

 kernel/debug/kdb/kdb_main.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/kernel/debug/kdb/kdb_main.c b/kernel/debug/kdb/kdb_main.c
index 40c332d2179d..ffb497fbe9a7 100644
--- a/kernel/debug/kdb/kdb_main.c
+++ b/kernel/debug/kdb/kdb_main.c
@@ -24,6 +24,7 @@
 #include <linux/vmalloc.h>
 #include <linux/moduleparam.h>
 #include <linux/mm.h>
+#include <linux/vmstat.h>
 #include <linux/init.h>
 #include <linux/kallsyms.h>
 #include <linux/kgdb.h>
@@ -2371,9 +2372,13 @@ static void kdb_sysinfo(struct sysinfo *val)
 	val->loads[1] = avenrun[1];
 	val->loads[2] = avenrun[2];
 	val->procs = nr_threads-1;
-	si_meminfo(val);
-
-	return;
+	/*
+	 * si_meminfo() calls nr_blockdev_pages(), which dereferences
+	 * blockdev_superblock before bdev_cache_init() and takes
+	 * s_inode_list_lock, which a stopped CPU may already hold.
+	 */
+	val->totalram = totalram_pages();
+	val->freeram = global_zone_page_state(NR_FREE_PAGES);
 }
 
 /*
@@ -2412,9 +2417,8 @@ static int kdb_summary(int argc, const char **argv)
 
 	/* Display in kilobytes */
 #define K(x) ((x) << (PAGE_SHIFT - 10))
-	kdb_printf("\nMemTotal:       %8lu kB\nMemFree:        %8lu kB\n"
-		   "Buffers:        %8lu kB\n",
-		   K(val.totalram), K(val.freeram), K(val.bufferram));
+	kdb_printf("\nMemTotal:       %8lu kB\nMemFree:        %8lu kB\n",
+		   K(val.totalram), K(val.freeram));
 	return 0;
 }
 
-- 
2.43.0

