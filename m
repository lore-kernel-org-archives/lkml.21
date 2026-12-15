Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797307550;
	b=zH78jSVt/CYHKDr8Qi5NR7tfcvbz3uRttw0pBjgZwMnjXeM3xEN6cWa1EhLWNH9oNw4w
	 +Gq529aR8jKs28l2dIjE/DRcHF3hoGTWRzc3sgCmftJpKv++tJce9gw2y70+NX5usZ9WB
	 R3o4q1Eu0pBLnD8BEZtChuzCYqFHp+EJE0Ivlh2BjUL8+WLNG72tCLJkSl2RD/XrlEi6q
	 VP5q2yV3Lo1ON2E3Uaxtp5eluMYfzprwuIuqn4A0uNf6+8h6nPc3x01qWp9+Px6oDsXm1
	 5sUQDJC60/+yjYl6bnQMz4nvhp0fkZPsKvzUpTxGGwDDg7L33EJKun0SPYTfeVMnnMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797307550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eJGPFbHw7mThfdBM+PmEFtzPUzFOYNJlmhvEh6qkEzU=;
	b=EPjnNtL0HWlpwegcusth+KI80TjBLTm7tJoVoMMrH0puuySym4fT6z0X4BLSR82Z/mys
	 aESkWfp+hz3ZPXwuOlBltoM8b5SP9VGyt2/2pqCgeTDb6XLM0TAcirUR0h/mTHbhJr9Ex
	 IElLeHwLuOqSwSb802RTVoUJSQTz+NHduZPrtORfflEi2c221AvPlrwUgFNEpB+Qv1Wx5
	 y/fxWtgUBxYIxdSySE/Gbck1JSV/jUaRkz9YODznMC/pnWMSIQCI3+OIaHxb1pua9fghu
	 NDn7vILi+ZZUNMR6vS1MMqRZd06wo3iMHdeD2Mqiao5dSQ1z8miEgnxtd8p218RdaUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SUMZBzWB;
	arc=none smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0BA5606A324
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:05:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0BA5606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SUMZBzWB
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-67be4f2f4d4so400674d50.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:05:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797307549; x=1797912349; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eJGPFbHw7mThfdBM+PmEFtzPUzFOYNJlmhvEh6qkEzU=;
        b=SUMZBzWB8VpGrLj819TDKKmm7O8rn3HACBMhsZ9jJACf353cST2aXJYqmSMuhGYuHZ
         0gWoAD+9Tq7dGjxOzwx16eQsJq5bx0fHUE6Qg2d31+EdG3/0/+akm107t8rV7x9yu5Jh
         2IEEMSp9LvtwBHH1358fkZXam4k3y8vDxRG+EPlSJQ4WsAZD+cUI/ZMYCggOAZz0h3Bg
         o5Le7FinjMUavRMDYq1K0vcz/LEhSq8xSA1rwre+Lz7P1MXeUdHy/g5MTK1AvP0Je3MD
         HfbuRmfrqj0xoolrk/K6+mJ+nsKyAvo7YkYf9Klozr1m207oaZ/0q4nHXnJEh6IRD+mU
         omUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797307549; x=1797912349;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eJGPFbHw7mThfdBM+PmEFtzPUzFOYNJlmhvEh6qkEzU=;
        b=GBJMR9XqMwsBjKsQJHcMA5/IRWwbtySUDJj5EzRYSlC7P3W+322KXhMmJDJQMqvj/w
         muXecr56ZdzthgRyGH2gZc7F8TwE3mbK8pUUeA7xVEiNfFq6IH/HnhXLUQpjJ/fPtkwo
         LtMij1ExN/0rNNi/0SVOSWZNnfgH4SXvHs1wot+n4P1Z9PzEdMekmRlWvfq2ZRJpL8mR
         84N/vQmpddqW/fAbPcQUSPIuCubGFttdmBpTSJP0kk6rjKrWIWJPhvsIYTwj8ZwS9thX
         cr4nrd7iT/DY9iAlsERGHJU7SwaYjugZ6yfIwMrv6/tJbAPdcRdxWVoXbIuQEyZNL2MS
         itFw==
X-Forwarded-Encrypted: i=1; AL+hErF09pJK1fJjeTxOg6LlcgoI8b8HhF3SiROwK0OsQ/IE/rj596V0IuP2ye+i199l0JnMwFcyq+B+hcnKOQ0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHy9HI4gBsPZtEocPOPBS3xwjegUFDRek09zARBhzfyPs1A5lUi
	5WLHSdjrYe7jrkTWltDxQVR0GVvVC3mNOZa85mvnKQjcmw8FGoLaMTfy
X-Gm-Gg: AZFdTZepiWwV2l2H0KKu6nWu8YKa/sgKyV3nFbaMgTmAmr2LfzRIoObiilMawDTLwih
	0E5KzpsiaHRPvasZQW6zu7DLEBXkQe2g4+m08o8dP/YSJ+gJFNYJNpsp2fPYxwry3Mdq5ocmfjF
	w3iSQDSSgRtDAf11th8sh7C0T8oUlBYRyXI+WiQ740cski3fgPTPUha5Za8/sl0fXhPHLsHadfW
	tcGcbYLZr5itH3cG8ZuSOADYaGlakZXdzMucpFn0svPvOZ+co2vQ6oA4IzFl1I1doYor69lc1tc
	vcJ+6ig/nmkUdN+Gi/ghiVTVP25NaU+lFEVGspcMs1ZpHl9zDEK8K+jxLAPqkdmRiRaUKvgcKpH
	P+63+ca+/TJXf6DIiph8r1LcVNCp21qUgY/5ZmiAk02AclZmWN9X04TT2bGCQPijL3hUqsSnaZS
	BTWkC1AWQFHifFvsThrIJs5ThPRcaVWx2oZCNRC89uI73mtkkJQa4AEs6QZau4t2XQb3gjenumL
	9fm/UMLxPx7rXjSvcF5kWfnzpZmYxw5Y7uL5LIoGyOpM6s2SlX4duHl90yXHSIPr9lyofHZRIWO
	tgDhiB7nm3O5hVXnFDHanq62CSw+nZPZfhzUvHZHMwJxMKQFeuq/4U4AH2X1/Gwe6lH1HrPKAA8
	lcd4HnVvAgcHF3jHQ9GqAOqeb6fAk+0Vyd8aaiais7d/s8ziqOFlX42dG5QNXtHk2MB3wIeaDQk
	aTYdfQGPKpOWhw6KRCM+O/1Sm5yg+HebNu4wKa1zjIrjyssxIbDzOiR9q4oATiiR1C78e2ubWBB
	MA8yr88C8+UkstDM1yFmfk6/m1nXUYcqXMAvA==
X-Received: by 2002:a05:690e:a46:b0:67d:c50e:5683 with SMTP id 956f58d0204a3-68067e136dbmr3621070d50.33.1797307548766;
        Mon, 14 Dec 2026 20:05:48 -0800 (PST)
Received: from tokyo ([2601:c2:b00:663::c746])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-680953c5823sm292957d50.19.2026.12.14.20.05.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 20:05:48 -0800 (PST)
From: 0xAtharv <atharva.a.vartak@gmail.com>
To: davem@davemloft.net,
	andreas@gaisler.com
Cc: sparclinux@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Atharva Vartak <atharva.a.vartak@gmail.com>
Subject: [PATCH] sbus: flash: fix inverted size clamp in flash_mmap()
Date: Mon, 14 Dec 2026 23:05:37 -0500
Message-ID: <20261215040537.166397-1-atharva.a.vartak@gmail.com>
X-Mailer: git-send-email 2.56.1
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

From: Atharva Vartak <atharva.a.vartak@gmail.com>

flash_mmap() replaces 'size' with the requested length only when the
request is larger than the flash region, so the clamp grows the mapping
instead of limiting it and the remap can run past the flash into
adjacent I/O space.

Use vm_iomap_memory(), which validates the offset and length against
the region.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Atharva Vartak <atharva.a.vartak@gmail.com>
---
 drivers/sbus/char/flash.c | 12 +-----------
 1 file changed, 1 insertion(+), 11 deletions(-)

diff --git a/drivers/sbus/char/flash.c b/drivers/sbus/char/flash.c
index 6524a4a19109..c4d5a7527741 100644
--- a/drivers/sbus/char/flash.c
+++ b/drivers/sbus/char/flash.c
@@ -59,19 +59,9 @@ flash_mmap(struct file *file, struct vm_area_struct *vma)
 	}
 	spin_unlock(&flash_lock);
 
-	if ((vma->vm_pgoff << PAGE_SHIFT) > size)
-		return -ENXIO;
-	addr = vma->vm_pgoff + (addr >> PAGE_SHIFT);
-
-	if (vma->vm_end - (vma->vm_start + (vma->vm_pgoff << PAGE_SHIFT)) > size)
-		size = vma->vm_end - (vma->vm_start + (vma->vm_pgoff << PAGE_SHIFT));
-
 	vma->vm_page_prot = pgprot_noncached(vma->vm_page_prot);
 
-	if (io_remap_pfn_range(vma, vma->vm_start, addr, size, vma->vm_page_prot))
-		return -EAGAIN;
-		
-	return 0;
+	return vm_iomap_memory(vma, addr, size);
 }
 
 static long long

base-commit: c283b6cbdd9cc1c8e658d629297abf7a8a309273
-- 
2.56.1

