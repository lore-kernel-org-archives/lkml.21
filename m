Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798253502;
	b=YUD4ovh/ojDJwlDFJWIKUvQw7dh8dV40bnBWs5bl5udxKf437YCnBlgg6cfXcp3Y0653
	 K1U5jqAx9qISbJqXUZmF5hVeC2FghcHPGWgmusvdFu///GDo+rypxWaH/k6VLwPpXgkzt
	 kUiizl4gyw3VbgXdtNAfEi+kwrIOqMBEaKmyizpbjIemgDpOkIeKef+F+eSHLsRMH3/gE
	 m/e/2dWAikSreahXR83UfbwyqMnnh6fv+pX78UCaCqTlTA4ndHxS675T2xbe2+RyGSqSI
	 jPm1JDjly7hx1bG4YmCouifH+sWm0jX+XZ5yHNK+PGifVg8XmkLT5A7V0+jsT/ll6eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798253502;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=uxNolggZ1zZOu/l8dJk6EcY+bIvc6LlDoVmU8HqgAzY=;
	b=MTXAjaLiw+7Pu6PoL2efUwen7oHARdTFPEfB8rwKn/tkO59g9vfJz92MvEfzZl9RZLO8
	 64BiDIf8BEHH2AlfNiRMHqQ7VPYIVtyCgv7DLPbA6vS7R5I+yUpXmtuU0zQuRVWFNPqZi
	 rhnTnaqnd8/HUHYMnhOa8QKMdq3G1J3xgIaVr1X6/HUCpIXgG/XjO0KJwCe4D+UJHwFCi
	 j4Qy039rVTDaP34dE0QZbKc25n+fYbHPWMnkp73xXER6nehPtFsiEkbdgNn1gZULQ3pCd
	 ZW7J8uKubHxZNiP5rMD/TlqSQ8gG4G3lNuQ/7dtMZXIl6wz3Ts5SQozmij1//GuUXRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="wfFr/Tg7";
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B50C606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 02:51:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B50C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wfFr/Tg7
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38ab327ff1bso2495547eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 18:51:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798253502; x=1798858302; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uxNolggZ1zZOu/l8dJk6EcY+bIvc6LlDoVmU8HqgAzY=;
        b=wfFr/Tg75jy6kz/q+5+ctck0Iy28cDEzvCGxXG773tSUvdnuM8Wlmu74GFY/Kbg7xi
         ZYrzpHPw1zqXtkwVo1Fb0rnII/ZWaEEUCX73FJ2Mu+I+Fhv7q5ieEDcecwry/mcZgm1o
         91k8XQWuaWcZIlUGjpSU5mDgCZKPoprerT3RKGcaSQmty7Dk9hWF8Xw3P8syYdU5mwzr
         tfXYkO6ak0Uk6Xt5KB4s9txzJEUWIMXAfPj7/aTJg+v1cDlftYfa3c3ABQQmdb1yNGDc
         Cp5D3bFCCNMRrH85h2OKNoFl9XqRXO1lPXRj0aG6j+kvOBXOS/JB0+HotHUm0QGnLwHV
         cuag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798253502; x=1798858302;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uxNolggZ1zZOu/l8dJk6EcY+bIvc6LlDoVmU8HqgAzY=;
        b=z6aPEaYe4GhDkAjPg7iJXmGOXV5R5yzAtSkyS0RzAGQhq6tHS6nWAniqvj65+s6PnI
         9VDZVMDVk/OzD4AlV5Tl6JVo6dACqSptb5q73aXMQjR7KZlGZ2g/z8iP9fZRYE+zfEK5
         9mZE+F4s8KOx13w2UoHQRamIPydmEJyCj72zxGHUe3MRhpxaoXdgFXdKF3wi+Q6dqXUL
         W/phtgfgT6398wHAevGXS03/E/gk9jbvJfZORcX/tTNIoqj0Ibi191rnd1BRmFA8fcN3
         Wk4OPFdk52r64M1hhcrT+HGmj/WJkISL9cITOo8X8hrjALWsmhSeVDjjQWxqD1Lo3Xv0
         Dsow==
X-Forwarded-Encrypted: i=1; AL+hErHUy8kMcteCbia6X2FQ1IMGTA0S5f3QFcEnodMeXV6MR+DcTSQH6Ah3o3uW3BSYC39s87x4ZMrL3tHgZSA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHB9K5FOmW96WL2nLPrLadnmoimnAnc6lOR7HE8UobqH3Elx5oy
	KKpH1zmiakkoi+LMCWjcYusE4fWjHw4rghMm42+a9xngc7W1TNEsWHCJS6O9gzBntPuF2Q==
X-Gm-Gg: AZFdTZeKto36902vs+JwDpfPP8UzWOoAvdXFIWESUt1uyeoBbpjANLB9OOjajZAnMir
	328JmxPxM3pKnifBVtjZTPtSCQchDVZ+gTST9r9QGU3aBsgEJgYvlwnlmrurzH8fQCul8qO8swj
	dObr5tsy7NuGruG1QzRmWGZarLrRrGNtXtlCLXXWOobOO2//YJFITmC/SDcT18jLIZquoOgGJ8u
	vxocDjwzGnHgrDAEX+DN4e5sQvIuVHg0szumtCB2cg9Jv1YVUaoH2MvyFe8JRq2JY00WB+6jLmL
	cwl8ZDPNtt4sFVWwHCCz4ld39S16z+Rtr6k2BELqgbDrD0fcJa/pjTto6Z3F9b6Lwq5lsTOyIlJ
	3MEOGcJQQkVEA5wuDDdmw3fFIHxKigh7KKYH9kp7onnocikbpuk1IueseDwZ9DgSj2MMEq8+T8s
	m5LL/dm71ojIOY/qBLoauxR99fJd3Vs0RUHU7NDfrDChPzDu/p+Y1H52t2jRkOO/sP2ny0OPCWr
	uY6X0lyCsqjt6VPZI/scUEimiS4zqZ+xmf431by1/qQt52gwPjP/p1ntGnaIbI4MGlbxmJfEv5o
	J7QiFxmpEod2U9KnE2Ijmr/cF3i/Q4YAlKBQTI4gquF+g6mv5uPD9ouTpI+pBmt+c5iGigMUzi+
	I
X-Received: by 2002:a05:7301:dd94:b0:389:f4b7:eb47 with SMTP id 5a478bee46e88-38ad4b28864mr15318674eec.16.1798253501373;
        Fri, 25 Dec 2026 18:51:41 -0800 (PST)
Received: from [192.168.1.10] ([138.2.227.22])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm42920284eec.15.2026.12.25.18.51.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 18:51:41 -0800 (PST)
From: Taiqi Ding <yinshibai114@gmail.com>
To: Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>, Mikulas Patocka <mpatocka@redhat.com>, Benjamin Marzinski <bmarzins@redhat.com>
Cc: dm-devel@lists.linux.dev, linux-kernel@vger.kernel.org, syzbot+3de65d76e09d6917dd63@syzkaller.appspotmail.com
Subject: [PATCH] dm-clone: zero-initialize region_map bitmap in
 dm_clone_metadata_open()
Date: Sat, 26 Dec 2026 10:51:21 +0800
Message-ID: <179825348110.35552.18442404284937488341@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dm_clone_metadata_open() allocates cmd->region_map with kvmalloc()
instead of kvzalloc(), unlike __dirty_map_init() which uses kvzalloc()
for its bitmaps.  __load_bitset_in_core() only initializes bits
0 .. cmd->nr_regions - 1 via __assign_bit(), leaving any unused high
bits in the final unsigned long word uninitialized whenever
cmd->nr_regions is not a multiple of BITS_PER_LONG.

Immediately afterwards, bitmap_full(cmd->region_map, cmd->nr_regions)
calls _find_first_zero_bit(), which loads and branches on the full
inverted word (~addr[idx]), triggering a KMSAN uninit-value report.

Allocate cmd->region_map with kvzalloc() so the trailing bits of the
last bitmap word are zeroed.

Fixes: 7431b7835f55 ("dm: add clone target")
Reported-by: syzbot+3de65d76e09d6917dd63@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/all/6b2c84c2.2b5b5d80.356c7.0a21.GAE@google.com/
Signed-off-by: Taiqi Ding <yinshibai114@gmail.com>
---
AI assistance: Antigravity/Gemini assisted with root-cause analysis,
reproducing the KMSAN uninit-value report in QEMU x86_64 with the
syzbot C reproducer, writing the fix and changelog, and verifying the
patch before and after the change.

 drivers/md/dm-clone-metadata.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/md/dm-clone-metadata.c b/drivers/md/dm-clone-metadata.c
index 75ea39d18..011b9c4cc 100644
--- a/drivers/md/dm-clone-metadata.c
+++ b/drivers/md/dm-clone-metadata.c
@@ -568,7 +568,7 @@ struct dm_clone_metadata *dm_clone_metadata_open(struct block_device *bdev,
 	cmd->fail_io = false;
 	cmd->hydration_done = false;
 
-	cmd->region_map = kvmalloc(bitmap_size(cmd->nr_regions), GFP_KERNEL);
+	cmd->region_map = kvzalloc(bitmap_size(cmd->nr_regions), GFP_KERNEL);
 	if (!cmd->region_map) {
 		DMERR("Failed to allocate memory for region bitmap");
 		r = -ENOMEM;

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.47.3

