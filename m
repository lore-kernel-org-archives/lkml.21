Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798844457;
	b=mYlZ0BXtRcoOrcjTolNEXqg503LCVuQgnt13mBcYdaXLG1pmSCK8JA/oYeDW1dgOSf0W
	 po39EWdTzO92uYfUIbSVivOiyzYXzoIw8XvNEDJrb650FtMPHQmxpdhAJ0uf2W40YlI0K
	 +LlQGhs5hBqukFZ0SdhTKx3lqNTncehS0v5xcpMITqZIwHc9PUFHdEDy26weBrWEJLa2B
	 w0zSfxKy1acbzPMJ1C+b2kfnQ5tY+kNg1WmoAefxOCMzvxXCu4qZmisjlwInZIvUTGIu9
	 ydyclETY5TIww8B3W90bdHdq78fe+ti4YYDuRuJL+PFOb/74BuSdAimSXtWKWmfHlfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798844457;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HWZsGgkzjpBvDXuoXSIl2vNmOE9ZjCTAKMc797URHiM=;
	b=ltDTCufNYxN4VcIYeRuzHmijLcxpCIQd592vuPkDTk8iIOB2KYIQ8SqhSzqxGX3awDFR
	 YZwncAzBP9JV1wf7Hn7PxYYq04PVPW/BnR2y8QityYvsBgbwFv7wSOE590Zp4j1yY3LMA
	 ZNVSeREeTxhuc0Cis70pYc17j4jD9Xt/Uf8Z3jXA7NFHYqosAAVDKDrQtWwe+Tz6ofTHI
	 pGT1ioZTrYfuDJ6Ax1fyBnRY83XTdPlXHeQ/y/TYAjjUKaFca86JWecSz2lDfuDFtILYw
	 FNaQcU6Sbatgx74aDlS3FAp3KrD3kbkXwp/3bxN5zWzmAfKQ9Gnm34ZUiz+dGDN94ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YilVHWkf;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F21B606A684
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 23:00:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F21B606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YilVHWkf
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-95302c86c24so1143201685a.0
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 15:00:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798844456; x=1799449256; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HWZsGgkzjpBvDXuoXSIl2vNmOE9ZjCTAKMc797URHiM=;
        b=YilVHWkfinsmJZ+ea/9Ek4tPxV7+d5r3scWg9CEuMJPx1oT17+DZGXjCWZF6bjdROa
         KMlBZDG4DHHCatljHp/sIk9sSKuX4qdUIyaDAZUfYNREugBI3euLVIwQdqGnWwT3wfDc
         gss3ek2tE1FxXG/IY5wHdNoEF3pWvJIKeVNVMrZz9jlHK1/kfKIjwMow5c86/SvVJ8/s
         xa06YcO9VR5YXQODGc702RXrirpsT9FqztUJpikGQgX/ZY37S1uKUb53yv7Ox7A7qHZt
         2oh0UJS1pX5elDxY5AxKMM5pNOCQ1sASB4kpI6vuma+HoQprTzkDgI3c5wqoR/wHXai5
         0cfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798844456; x=1799449256;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HWZsGgkzjpBvDXuoXSIl2vNmOE9ZjCTAKMc797URHiM=;
        b=AZo9c0mprpHpKJYE5hM66kC+qeg4SRI8TIIVHxqtiME/3wQ1VJSlp7fVAVALJo3yzz
         MYUigsY+gxsFW6iSorVkO97b/752aEaHLtCNzYBUmizaTiVPy/SmW+tWx+/14IbQmvbr
         zkWJ1UP6QYpJFU29pSCQmZo2+TZ1pH+J2hBCFRvdHI1yPwkVBuwZeql35Nhb3A5ptR+8
         blb1cYxm3vUFIuloLSg3EzQU3oCaaw1YT1XWhO6FjqVEf7FGeJp9Lv2h64YueRXmlKCQ
         BdBhZjEQLOQ5skI6otuuqQFgURVRALBYq7FPavE6d/TQXf9aqmVXKJKcLnR8wa15Y35t
         fDig==
X-Forwarded-Encrypted: i=1; AL+hErFbhoa1K7Okq2geCGHKvFddr4AueGreeST0RpOtYfHS7xdFWR77Kv31YiUnlbL97/3EQZkc7qSKljXRYz4=@vger.kernel.org
X-Gm-Message-State: AB4q+uF9TqvrnDYZTE4jAwKG6VVmzD1QHfU/XZmzqsrlCC56san7m/t+
	iW3hYnjEV8rhnhrprsJEIS184/SbJ5jRCJkyDtX+7Qmh5PeJKwfMQIvh
X-Gm-Gg: AZFdTZeR5+U9NycDTdV077WnD0CxM+93lbDBs6CycZCmEK3bYiJhxLwytZ4pTO/CHpS
	/DheDXfp/G6DbgGmlqWhI7bSRy6Cge4DH0+1ffEL9XYTl9+Lm3/XIoPmKbGxC2Imq8HVUpy51dJ
	oD93tbuBmDCEOujwwtfOjq1PvrTksVJuTE36hWjxUQ/ZXsTAX3c/dFkF/IByRiAAcR14XU0RFoF
	AtJdoiX4+j1Y+8Om45W5iMgBQvIvJcBWomlC+Ohh2ciuSZRcuR+8txpoeOr+V91ATiDqC9f27h7
	xaBAWx3F3rOxQZHK+QQgAqvY0bTPu2yIhVDX8Z3WE13ZO9uz/3mj2Fba+JOqQ+b2+JRVEHmKgME
	HZmTHD2gbvHTT4+3+E2CYI4bGCDNKKbKhwun7rpRkMlhWQtkRjoZ+1LU8nmtLr45GqLyNnVe3qD
	2Xd0Vfwo/dq4YKagERmQMi98Mog3ZamhOzVx5Fa/OFsQuwQJtfaMI28Of0uOTqbVfgWVJCfKUXA
	vFjzZ4c9+ouCm2wip2frzr31SIAG05bLQKwdR/lERoFf9CvNrI4caztJ6nXqyvO0v2EkUGqWiQv
	TLWvxeZtrepikz1n1WnPtjjkQWzzKpw8TSnSHKL0XQlPSyWeJKFhasRs3DWnmfGXo6PMiDGwcfR
	r+sV3BLtzuJcwFqFk/PbcktIGagfshlnQwGoSuqUvTfevQ8hC34yE+zS3DXx62ddL3tiS1KEQ8C
	8S4D8wemBqT45Op6YewMfhspsfuP0=
X-Received: by 2002:a05:620a:4449:b0:949:70ec:7e9d with SMTP id af79cd13be357-9562c002b9amr6187291485a.14.1798844456086;
        Fri, 01 Jan 2027 15:00:56 -0800 (PST)
Received: from battlestation.varone.cloud (pool-100-38-106-31.nycmny.fios.verizon.net. [100.38.106.31])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-928e79646a0sm1186346d6.9.2027.01.01.15.00.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 15:00:55 -0800 (PST)
From: Richard Varone <rich.varone271@gmail.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: liubaolin12138@163.com,
	liubaolin@kylinos.cn,
	ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [BUG] ntfs: old files lost if power fails while a folder grows
Date: Fri,  1 Jan 2027 18:00:52 -0500
Message-ID: <20270101230052.206241-1-rich.varone271@gmail.com>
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

Hi,

If the power fails while new files are being added to a folder, files
that were in that folder long before, and were safely on the disk, can
no longer be opened afterwards.

ntfs_ib_split() moves half of an index block to a new block and puts
the way to it into the parent, which is the index root or another index
block. The blocks are written with the $INDEX_ALLOCATION inode. The
index root and the size of $INDEX_ALLOCATION are in the folder's mft
record, which is written with the folder's own inode. I see nothing in
normal writeback that orders the two. In between, the disk can have

 - a record that leads to a block which is not written yet, or
 - cut blocks, and a record that does not cover the new blocks yet.

ntfs_inode_sync_filename() can also cause the second one. When a file
is written back, it writes the index block with the file's name at
once, also when the other half of a split is only in memory.

I have a short script that shows the second one. The log then says:

ntfs: (device loop1): ntfs_lookup_inode_by_name(): Child node vcn 16 is outside $INDEX_ALLOCATION in directory inode 0x1b.

I saw the first one in a recording with fsync() on the folder.

I recorded all writes with dm-log-writes on Ubuntu's 7.3.0-27 kernel and
the ntfs module that comes with it: 300 old files in a folder and 300 in
its subfolder, then 2500 new files, no fsync. In 3439 of the 5067 disk
states some old files could not be opened. The longest such period was
25.6 s. That is not a vanilla kernel. I have not checked whether chkdsk
brings the files back.

The script puts 300 files into a new folder, unmounts, mounts again,
adds 600 files, and copies the image every 1.7 s. A copy is the disk as
a power failure would leave it. On ntfs-next 8f2594c03330, in copies 3
to 5, 147 of the 300 old files cannot be read, for 3 to 7 seconds. From
copy 6 on all are back. Two runs gave the same numbers. The script first
adds a line to 15 of the old files, so that their writeback calls
ntfs_inode_sync_filename() after the splits, and it shortens the
writeback times. I can send you the script, .config and dmesg.

Mainline 4282ca8931bb has the same code.

Baolin's patch "ntfs: flush directory index allocation in
ntfs_dir_fsync()" [1] is about fsync() on the folder. It does not
change the normal writeback, which is the case here.

In my own copy of the driver I changed the order of these writes, and
the script then loses no file (on kernel 7.3.0-27). That is not ported
to ntfs-next. Would you like a patch, or do you prefer another way?

An AI assistant (Claude) read the code, ran the tests and drafted this
mail.

Thanks,
Richard

[1] https://lore.kernel.org/ntfs/20261224151735.665840-1-baolin.liu@linux.dev/
