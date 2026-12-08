Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796703990;
	b=dsDlSsW3RcNdelRhPLp725mmY2eEgMiUaixWnbxrbe0ASrZJVTmqTu/q9PJaEiDL7xWy
	 oSWI87nw3TXZSBOXki6E8kpmjygtQRsr7YcDCgAdsatKFq9F/xoCFzL7rMsb1zQ45nGcV
	 /6VIJtHZSN2p7nxvVYypUDj7eIK9Xsv+DUJRjhDLnaboUnmHJGMWwNH6j7Nzrq/4/B8kp
	 C5G3uECFdQDCeOdJqin3m+xL8HiThBSf7qVup2ic3vBOzOOTUrpmjD4WVdvEmZwGTVpIg
	 7J7xHSqtzTqXaG6EFvqivnfR+w1l+Nhgel8FzFLs3//3Dh+cca9LbNjLgdo2gGhRU6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796703990;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QeyjJ5InnHKb5NoNSPNkBJ/BITzJtRq51inkIimbxAg=;
	b=Y4Ulw8KWOS3pXnH0kD4j2KivcWlFztXNl7jFJndyZqZ+bGhLevKd+5XxCGmpbuvnQyQo
	 l2T89jJAmLf0KnBK9tv1H6qh6Yg6Zbk2Py8G2etxfD1KnbKKvgBK9v99yE0xOdQzjL+/n
	 UZp8nE/7VLtSpsqK3DpoagMTbwBvJ0FkOYhmtxUDo744C1idjDN+51oU+U655QKHzBsvV
	 +loEQwOg2SC2isR45xOP6yc7B2pPaKIsGhgKFaut6dcShVReQV38by9kdbQ5y+Gyrvb0S
	 Hl6u4IB7AO6Lv+PSqZBEz1d9x8ynY07Z3U8KSmc107dx1YYkpXLaV/4fPydCfobqK/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ufNo7JMb;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCA65606A333
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 04:26:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCA65606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ufNo7JMb
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f0d23553b1so5718115ad.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 20:26:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796703989; x=1797308789; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QeyjJ5InnHKb5NoNSPNkBJ/BITzJtRq51inkIimbxAg=;
        b=ufNo7JMbTBRl5bouBEIViTIIup+sOqoYpAiG9magMx8DCrBWzl6GX6z61NZ58+QXCr
         vojp83vECO9slRMznOYxK00LC8nJaf4TCyWFtr1rHUCS2kZQvU4ZY1JgAY//Nt+HyEJg
         GBEKOwVufmYUYv6oKOkYW07Fs49O6grPu9Yex+BaAffZJFWk677YCmDxVvlt46nwj+82
         ZLw4hmIHeMs19CpyXgWQQSEYhfGds6hhNyGvNW3ROCod9R/CbOpAdSvEUHzH0mQ4oyoe
         v/gff9oXjrsJCpm/Gkqq9T6H3UVmUH422CtPbcHQ1f69hReyVHsdH/cQlD/mofRuAnqG
         Ff1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796703989; x=1797308789;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QeyjJ5InnHKb5NoNSPNkBJ/BITzJtRq51inkIimbxAg=;
        b=nfD0oRoVBjRAPfDmpT0E98YXMvbb+uhIv+JTz1qTftwKv2nRzIor0moQ0qHN4FLbRM
         QKQlcc1lRWmHjlgjG0GULPGJD0SakRiXXnQe6zVNyDKoTItTjsB/JNP2CXei62BeQ8oM
         CZOW0kUq5RNnmBWgwOk24wW+Y4Rp6ip9hDHVqdJGwOCxrc0yQsNwbbLb47Ca1QPojuGE
         a47RZmvDamHESFWICMjrrxdAHxsNRae9rgn/A0AgU4rGHLwUPStNjD/AK8prrt/3p/1Q
         uwERbr1vk6mbmDHaivKN18sV5FRaT+dSOybL+CY17tVXnsusYQCon6jI7/2TUszLn37g
         eozw==
X-Forwarded-Encrypted: i=1; AL+hErE53xDQozCpzwC0wVysEkpGv5r0ohtM1VaP5FunQ2w4p9/DnkDJn7RBeyMhhDcbVrOpJEVwn2/mvEES1cA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHssFd92s1xqVcPC/UNXcIQUzkD23KuewNyqA0S6Aa5V3IYDbgu
	/0N/HFxj8rN2tG8knIPKRUTFExaKQAXWHQPn1OBmJ70DbwH3Soq9F9a7
X-Gm-Gg: AZFdTZfoFheOOTb7pFYmUo1aaq7/ih3bCXdubHnVxrFYy8rixG6P2wImOI4G+IlX5ET
	HMFG4iko3sGMZbU/rMTzoOCcPmPZyenqfxwL7bPev48s5VJKcGKTRqG5yA6yjA+8kfmx4l0GUBF
	3XdjDQkVdzXlhKmMXymOn9RLMNjCGZZjuAIscwSeelThoMmktQnzFGayu2j7HVkZ7/7Y5NDW2xt
	bEvf9bA2eBmFO9WVHc0nkyVxOG0ydFAyrccwgOS0P8KHlgmCuL6l/WDH8yCIJRhROZVlQy15DEX
	+p7y5CKJ0vKDp0T/izle89dAYRbETJo7q4ZzzPanc17N8zpWywFcMycG0I1y2DOWWF4Rgio9QW5
	g+S3WjXyi2HdX1Ld24/0IKJ35nNpDcjySkErqLcQNYdgFlYPkh5iwSdGO3eFY5BJZwN5Bv9UftR
	/CwhIz5x1kC13ie2c0I/XDRoaqnxbmSijvFdxQBGA2ggWNGfpRHTNlXWaaxUGhpMEhm+aaBfpLk
	c/14VRYr/uMJizxkN5XtESuHX4e9ImemmyfALY5bmMysBaqs5gDWleZ8QseNnFD8iil9rP3GsNO
	xEkHJV3gy0vQTWPHxkfEPjJtEnFZUqRhIx6zdECbHUmPFi7lUg==
X-Received: by 2002:a17:903:1b06:b0:2f0:3cbf:743d with SMTP id d9443c01a7336-2f1e8457076mr157082775ad.4.1796703988994;
        Mon, 07 Dec 2026 20:26:28 -0800 (PST)
Received: from security.datascience.hku.hk ([175.159.181.20])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784da99sm59883535ad.11.2026.12.07.20.26.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 20:26:28 -0800 (PST)
From: Yu Junzhe <junzheyu1@gmail.com>
To: Thorsten Leemhuis <regressions@leemhuis.info>,
	Jens Axboe <axboe@kernel.dk>,
	Alasdair Kergon <agk@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
Cc: linux-block@vger.kernel.org,
	dm-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [BUG] blk_update_request: NULL integrity complete_fn on loop via dm-crypt integrity:none
Date: Tue,  8 Dec 2026 04:26:24 +0000
Message-ID: <20261208042624.439-1-junzheyu1@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <785ea6f1-e016-4bb8-95f6-acd7961f0769@leemhuis.info>
References: <785ea6f1-e016-4bb8-95f6-acd7961f0769@leemhuis.info>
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

Hello Thorsten,

This is not a regression introduced during 6.6.y, so a bisect inside
that branch would not find an introducing commit. The same reproducer
also crashes 6.1.193, 5.15.226, and 5.10.275. I agree the 5.x branches
are EOL.

The faulting source is already in the v6.6 tag. block/blk-mq.c calls
req->q->integrity.profile->complete_fn() for a successful REQ_INTEGRITY
read and does not test the profile pointer. drivers/md/dm-crypt.c
sets on_disk_tag_size from integrity:<bytes>:none and
dm_crypt_integrity_io_alloc() calls bio_integrity_alloc() whenever that
field is non-zero. crypt_integrity_ctr(), which requires an underlying
integrity profile, runs only for AEAD or an integrity IV, so "none" on
a loop device never takes it. Loop does not register a profile.

What makes 6.12 and later not crash is mainline, not a 6.6 stable
commit:

6a6c56130aaa ("dm-crypt: support for per-sector NVMe metadata", v6.11)
attaches the integrity payload only when tuple_size is non-zero.
integrity:N:none stores the size in used_tag_size and leaves tuple_size
at 0 unless crypt_integrity_ctr() copies it from an underlying profile.
A loop queue has none, so the read is no longer tagged REQ_INTEGRITY.

e9f5f44ad372 ("block: remove the blk_integrity_profile structure",
v6.11) removes the complete_fn pointer this oops dereferences.

6.6 and 6.1 still have the original NULL dereference. I did not bisect
6.6.y because that call and the integrity:none path are present at v6.6.

Thanks,
Yu Junzhe
