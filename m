Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798890624;
	b=QFv+TDb1JXRSxFbmltUFGvq2vh44319Z2vkpKb74Fhh7Lz+Qb2/OKCXraaIZTIG4ycEk
	 eZNri4SP1ziZaxwoBUFrU9mP1RLMHl1AUQk/9180O3knJHq95AdPMVYkWZOdFQpYdIHyB
	 /3JTABKWB3n5c7+44X2Rz7H8LlF4boFtO60eZctARRhkOWKl71VZSDFUqmplBUzXXZqDq
	 qtMnhEL3koYjhXbkfSo92ccjJNm9ibfbN3yep+ooAZ2vTXuhB45A/M4woSVvghnRahrd/
	 uFVe3aUmhTzQV6tB3v8XPVFddJx4TxsxPqFA8aSvDbUqtTlPMfActd4Y97I+QIDFcNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798890624;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3IJmWmZ0zIU9wZbnfSISFXzkFQfZbpQebKNl0n+DQuo=;
	b=IrYNB8hUjPxq0C9yYFEHtSFUpvZOWYwkOpizWQkYMhMTViDjfXY70EEXYfQ4kohFZzC1
	 16M7dboT60ympnuBPAKgbAFh+b/El5cVWbYxR3LLm7XMvowQGpRWkqHQeFpVN7MDretJ7
	 8nvwycYmmeJIe1OL5Q91s8T9A7ypeyYDowlujDXbxIT0hkYtYyo3W/WLiiIPmdrItcif3
	 7SiVolWcldCmJU5545tn3t3C/5shtXfDmTo2V48ShCvf1RpNjh4bWmRalJAAjgtWbij1q
	 8xIjGV3j6/jdnY1S0C4UiBjq2xxueJJmYVuzv+j6V7JRgjwSyOh9m9rHQi1s10s0AhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rXL2BPrh;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBDF6606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 11:50:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBDF6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rXL2BPrh
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-56077e737d8so106562571cf.3
        for <linux-kernel@vger.kernel.org>; Sat, 02 Jan 2027 03:50:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798890623; x=1799495423; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3IJmWmZ0zIU9wZbnfSISFXzkFQfZbpQebKNl0n+DQuo=;
        b=rXL2BPrhfL0dflFPHjzG8a1GNSaTO4x3DdQ9iBjDaB9QxhEhw164eAmfeffgXrbyiC
         o4Fvkh9T+QQradfBuiAhNfSTprHGGvf02HKSsF0MviwvkIUcPCVQD+bpK4xDlCQf4AQa
         6MTt63U8B2JrvhTiBTtHdz0sJWoj6LYSI7Xdq6Tj4HQqRc5fiRaNsPmt09hpl4Xu/bGf
         WEG7lS0SKEoad7BjC+NpIQmt2NH9TIMbdHxui0nDnbHbS5+hriSqPIogLnrSkWZiHHXo
         PWuGwYTvX3Wj2NuzMV9vXCu1JUpCQAo/1UbySdd3MwxHexcb9zb98TkAC6cL/kWeMsAj
         0tmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798890623; x=1799495423;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3IJmWmZ0zIU9wZbnfSISFXzkFQfZbpQebKNl0n+DQuo=;
        b=j93im1p4M5N3C0TMVUcvnKQMprRRPsioEJ9lvhCiVacvAxyMLIlUamz5F7zYnyC1JF
         vaqQ2AQHpKk2Q5iBFa2RDAm8r24FKrKc6UuVxEJUaLR4v2L5dvFr4YrjVGh3lYDup93m
         l/ULtY5YP3mHhNvC7Y/CL/NHpQ3jTb4Qm4tA7ZpWoRoEZ4tXZVFIp65/pmd3a2wfkIfS
         RpGUenDoGr4ZvjXFVs5JlTBQ4BlD++muSyHonSF7MATLaOAQfWnV2Nc3paanNXJm+fjv
         Gtsh+7VnlyNq1WfCXlVv7ScmWifaKIA5l8h2DflvumLKIMyTF3PZj85x+xIcexjDeoeQ
         dz6w==
X-Forwarded-Encrypted: i=1; AL+hErHZHa+hNjKCMsJbamaEn+7slsK9ytp+oot5vH9Fe8DalmDT9ot9ZkFuKrskq2IbJMYiHF3dTipxF16TJgQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEbcjc+IlHzFy2mmchuYtfqx8k0KxYH1V0ozVuFy0MN75CPLKbL
	UGLT+uWDE8X/2525GZsgAfxWUeg3ERm6KCK2c7gebIeKAAvJeNL6yiSI
X-Gm-Gg: AZFdTZe0tb0FRHww32NFFG1Kqh1cF8y5lTkqJA7ann8tgjoHyjkunRo1fTmHX25F4kh
	lb3ae1LjOB2KgHGyE8f+wijDpJ0e9HoHIL6ghgldsaH9KHGGfYjpRIPM0eLftARlRfAnYPPw+5D
	+IgaHOxT9PZhtdKiBJifwAH8fX/xgQQNnq8K5ZxSbDhM9aZ8d26jOy+DAPrLW8ZKV6jxUlw8gGO
	LPRGHv9qvbrOmQp1y/spEqLx8fFTpPD+3/e3cGxWif096E9ArCegsc8wEiu3Q8jgIC3ym7HFz35
	Ev1I7DZsPcNfwoy/DbW6jP8lutBq47k0JPwONXiodn3fcbY1FA3P7imdOLJm/naqprh4CkPeOoA
	IVRXul1MqOpAvgYhIxxCfOYyl6xVjYcFELf7q0EdvJy9u8WYFzCUym+LJFcqx4CgnoLejC28ADP
	VpF9TytQsWyQ6nUcLEbxYcL03YJMXILGqpXZqG4CdyYDlAeRzSmA7NHYHOJSSQa5ZERklTW7EQM
	AXREN7FeXztQ3BPgVN9KivtDu5a69t+ybqAPFm+2MB91snvAPj910tZ4VBBRTje38flNC2Q/dsb
	tngMY4oDcSWRk6RuPyvQIQW8INoTtSHahAFnGAgfEg+qOf9YV1ZowfVmkFbc8ujwbxygDs8L2Vx
	dF63Un7PijVJw5/PPKK2r2iYTVqxYw7w8GP8eHS30gBBhMQQjOa2e6hK3ipUlplu9QGdus9mC4m
	uayHGwseGd+h7owak5u9N1OzEOy9xC
X-Received: by 2002:a05:622a:1789:b0:560:71d3:da90 with SMTP id d75a77b69052e-5608f46fd2emr614013071cf.53.1798890622754;
        Sat, 02 Jan 2027 03:50:22 -0800 (PST)
Received: from battlestation.varone.cloud (pool-100-38-106-31.nycmny.fios.verizon.net. [100.38.106.31])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a63b11dsm335777591cf.7.2027.01.02.03.50.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 03:50:22 -0800 (PST)
From: Richard Varone <rich.varone271@gmail.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: liubaolin12138@163.com,
	liubaolin@kylinos.cn,
	ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] ntfs: lose fewer old files if the power fails while a folder grows
Date: Sat,  2 Jan 2027 06:50:16 -0500
Message-ID: <20270102115019.3681656-1-rich.varone271@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAKYAXd8orJfSG4-Snmk-YjRzUrrZeDTB_GmYkJUZfYDGvDQaiA@mail.gmail.com>
References: <CAKYAXd8orJfSG4-Snmk-YjRzUrrZeDTB_GmYkJUZfYDGvDQaiA@mail.gmail.com>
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

Hi Namjae, this is the patch you asked for, in three parts. You and
Hyunchul have had the script since 2 January. If the power fails before
all of an index split is on disk, old, synced files can be lost.
Patch 1 writes a new index block before anything leads to it.
Patch 2 writes the mft record before the blocks of a split index.
Patch 3 makes fsync() return write errors of the parent folder. If that
has extent mft records, it also needs my separate patch (see patch 3).

My questions:
1. A create now waits for its own new index block. Is that acceptable?
2. If that write fails, the create, link, rename or delete that needed it
   fails. Is that right? A delete can then lose another name, a rename the
   file it replaces.
3. Patch 2 is over the 100 lines for stable. Do you want the series there?
4. In place of patch 2 I tried writing the mft record and the parent block
   at each split. For it: while a normal folder grew, no old file was lost
   in 5356 disk states (one run). Against it: 20,000 creates at 5 ms per
   write took 13.5 to 13.6 s, with this series 4.7 to 4.8 s. With a
   non-resident attribute list all 5000 old files were missing for 24 s
   (one run), with this series or none for 0.02 s. Which do you want?
5. I send no flush between the steps, and have not tried one. Do you want
   it? If a drive loses a random half of its cache, 28 and 32 % of the
   tries were bad, unpatched 67 and 64 %, the other way (4.) 26 %.

I recorded all writes (dm-log-writes, disk images in RAM). A program then
looked for 600 old files on the disk after each write. "Bad": some were
missing. 4K clusters; rows 1 and 2: two runs each, totals rounded.
                                 bad states (of)     longest  most lost
  1 2500 files,       unpatched  3352, 3421 (5067)     26 s       600
                      patched     115, 117 (5370)    0.05 s        87
  2 mkdir+fsync,      unpatched  994, 2431 (12800)      8 s       600
                      patched      39, 23 (12900)    0.05 s        87
  3 blocks reused,    unpatched     10184 (12636)      26 s       448
                      patched         630 (13440)    0.07 s       433
  4 row 1 with 30     unpatched      3824 (5145)       52 s       600
    writes per second patched         155 (5832)      0.5 s        75
A second test, with another recorder and ntfscat as the checker, gave 4995
bad states of 6698 for a load like row 1, up to 26 s, and 46 of 6894 with
the patches, up to 0.5 ms. But one of these 46 had lost 438 of the 600
files.

Worse with fsync() while a split waits (by reading, see patch 2): a delete
can lose an old name for good, and a folder can be unreadable for a while.
Without fsync() both could happen before, too, but by chance; now the
record goes first each time. A refused record holds back the index blocks.
Still as bad: some splits into a freed block, names that a delete moves,
new names after fsync() of their folder, and a very large folder (all 5000
old files missing for up to 1.1 s; other settings than in question 4). And
a file that a rename replaces without fsync(): for up to 31 s neither the
old nor the new one could be read, with and without the patches.

Cost at 5 ms per write (simulated): 20,000 creates do 868 synchronous
writes and take 4.7 to 4.8 s, unpatched none and 0.2 to 0.3 s. Moves into
a growing folder take 4 to 7 % longer. While a large index goes to a 5
MB/s disk, a create elsewhere took up to 4.0 s, unpatched 0.1 s.
Tested only in virtual machines. xfstests: 277 passed, 66 failed, 3 timed
out, 360 skipped; unpatched 276, 67, 3, 360 (generic/411 differs; alone it
passes there, too). Patch 2 names one lockdep report.

An AI assistant (Claude) found the problem and wrote the code, the tests
and this mail. I asked it to find out why old files are lost, to port the
fix from my own copy of the driver, and to test and review it.
Thanks, Richard

Richard Varone (3):
  ntfs: write a new index block before anything leads to it
  ntfs: write the mft record before the blocks of a split index
  ntfs: return errors of the parent folder from fsync()

 fs/ntfs/aops.c  | 96 ++++++++++++++++++++++++++++++++++++++++++++++++-
 fs/ntfs/dir.c   | 14 +++++---
 fs/ntfs/file.c  |  8 +++--
 fs/ntfs/index.c | 32 +++++++++++++++--
 fs/ntfs/inode.c | 29 +++++++++++++--
 fs/ntfs/inode.h |  5 +++
 6 files changed, 173 insertions(+), 11 deletions(-)


base-commit: 22555a08b7658197ef03882a1425aeb61142468b
-- 
2.56.1

