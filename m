Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797114180;
	b=KKNX2/k36v8qgGn7D7/+IVevWj+NXvGLNwFpshNZhXPj78+ggPpLc+2EFhqqxVw30dTL
	 7qwa5ZLzPFRhmEbzvJsowlt1JYEif772CA2hW04jsq9JJMt7aZqcngZA7eykli30JMxZp
	 CS12N91FJBZHhTDsqtN+kDPfKgEF2zi3VyCNa2DijYZme90v8L8Ws8HXlWU1M1XYzACrM
	 bpG3w1tv3smv8BPXSinMwGDv2EIvycOMGVeP1Z9j77ASfE2eADtnqegK+fXxRgc/Qu4a8
	 6ABMLx0aL6ExY/R+h3Zy8xJ7Otpvvl6xs+2qMdRPAuZBjyCLLDcojJ8w15e6tjzbM8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797114180;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=F4N4bUaWXZDZOo5uD6o+KoeRmhbo2ejNKVLeyfDGUbQ=;
	b=Ft7R+4Ph8OtQKTPEyavMDv/Wj+/YQmYItNaQ3rQPp77HI1oAryVlLWtKzWrFpZz8cEuX
	 4jaLztBaOpA+Br45yrreLxpCtqKUxvEi29jWiklqPzT1/F2ZC8Z5rZn82KWfgoQPCvIIt
	 a5LcqlBlCRQKihbULZBQAYZL/uveS8HXmnSsF3pr/qbNT7ax17LbalBIn9FOrFM8xrK7H
	 FEcnmMQDOx2JvE3G9sk6aBHI1od/bj1MiKvJSyi55fU7xvUvIv9OQ5L1YswvtmdcKu5dZ
	 hzyFT+NZWRANUqtgRLyfwdnbPOPdebTLAwVJndb56VyRh7Ll8Mj3/Xtt9RkGtNGOqQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IdIAA0Ve;
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34B3E606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 22:23:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34B3E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IdIAA0Ve
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-55e6cf94434so24771001cf.3
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 14:23:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797114179; x=1797718979; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F4N4bUaWXZDZOo5uD6o+KoeRmhbo2ejNKVLeyfDGUbQ=;
        b=IdIAA0VeIuLpT9r4UtZHgFPptbgvq/7eVNTFpks1vQwdS0ytV136YjKM+gtg/tTeRj
         2tqVtx10+hXIsXwu7+DXMk81FOQNnAxHCULwhnx63Ldut4QVsM1JtThNhaswyuCYhU+b
         7PFyoSbmOd/gj9/SakfxrJR8qeQ9pqYKYfAjbdtpRg6D9aLXbG7URga8aCdDg3DvwQM2
         EJ0lsi6bV1OIClqUmEMt7fg4lpIpsFTdztswTX8ekz6QwW9ki6dAX4iq/cU006kQTsZo
         pR22K2f/+zBjKjtWB1xV3PxD9yIBt6a41ZWO9HVw6zwAlbJDBUz5ahh5Ju5Q/NBwO0bs
         DQ7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797114179; x=1797718979;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=F4N4bUaWXZDZOo5uD6o+KoeRmhbo2ejNKVLeyfDGUbQ=;
        b=zlvZVof4lUai1dkYhSgMgqwACZE2BtEUkvS2rHS2Kv6HIoY5TFMGkMpO9qzFXb7vR8
         q5D19h3fixYHdGA2tgfCiLZc14UZZp3Mt0fQTOIsLtJSAlpxM9+7hpPPYy2qEm01znjF
         9fZdiLxBOh385GfdhZ2Tal4EEdN736Kstb9pUTOkgg3DqTfnoq487D+BGZjJfUXxAc4M
         O/jslAizO9YwcUWmxnhLIKJWhRHBR8mce+ObZknBMDc4kjLrA4iWb2cRct+YYXyuUMup
         qXROIsgfBrP56POkw4L8pkwGaHqReQ9sJ23UZOFrRSRiJAZoGs+JSYvjVNXhX4dlySOf
         ExDw==
X-Gm-Message-State: APuU4Z8VonNBNq2IFAc6x2nFP2MRVO1+DLnhvckgNAMEIlWm84Xfa3CK
	Ks8awc3FzFS7Q7hn4mtAEXI7uRu8Koo5G/IqJz38rE5evjKJ6V5OnMM42pw5pNT4cBU=
X-Gm-Gg: AZFdTZcQx2AzUYeZTqsOf7qiIsSW+1fiujWnc9afbiPq8/34BwJYuSynExwr9pL8o9G
	XJvnGN5TJNmULvuusXwyyrkrQXrQjhliXkH6mHd5yY1wTb/uV3s6bsOK/54u124o3EdffIjys3D
	LxubjaRGqzrAcZANlkWNPxHEYLNVjKcShNcgBNRKQVOvQSDnn8l+x10Tod1UY5anwJnpd+I1Q+F
	3XP/QoZQLj/kfMjOdCU+pDszNqZF+OOsJ9OueiDfFR5aNpAZ12qfT9bI/wWdybpotnUGrEd3wAM
	M/DdX5nFVMIGhnDXPRxYIElK19mWJ5PyE3em3tsO+N20f3SeGiVKCPX97c/Qi4W9ubY121MsLqt
	3v9nswleE/uETxqQ8o4/r4byL0TXtK0d5QGslgpjvzZJg96ZDOA/HDIOv4IOcdpYhVOTybV1vbo
	aomsAhyPvaFNWXt5WYeAbBeJw5OLXTm5k0e+xLYYmTHK6uog1Nf2BhcNNbeWVllXPiJWv05Q+WN
	kgh2SW6F7LORGpn2SUNEUpJVB1rnySL7pwNLNDNIEncyWg/hkWNihi5LdPD7zXcc/aIeymXRqOu
	H0CbBVLKpXCUNL+Jg+za/fl+Jxm7q/j1aVU=
X-Received: by 2002:ac8:5f83:0:b0:555:e775:5d84 with SMTP id d75a77b69052e-55eab5b3421mr37459561cf.44.1797114179207;
        Sat, 12 Dec 2026 14:22:59 -0800 (PST)
Received: from localhost ([70.8.223.26])
        by smtp.gmail.com with UTF8SMTPSA id d75a77b69052e-55f2a4e198esm605141cf.3.2026.12.12.14.22.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 14:22:58 -0800 (PST)
From: "Peter Graham" <petegeeg@gmail.com>
To: "Konstantin Komarov" <almaz.alexandrovich@paragon-software.com>,
 <ntfs3@lists.linux.dev>
Cc: <linux-kernel@vger.kernel.org>
Subject: [PATCH 0/2] fs/ntfs3: fix mmap i_valid and holes in page_mkwrite
Date: Sat, 12 Dec 2026 17:01:35 -0500
Message-ID: <20261212220135.fadc1909921cf95e@gmail.com>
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

This AI-assisted 2-patch series fixes mmap i_valid extension, sparse hole
allocation, and compressed-file write faults in fs/ntfs3/file.c.

Applies on top of Mostafa Amin's pending v2 ("fs/ntfs3: serialize size
changes with mapping->invalidate_lock",
<20261203-fix-krn-ntfs3-inline-read-v2-1-01ffbc2999b5@windriver.com>).

  1. Drop ntfs_filemap_close(), ntfs_zero_tail(), and the eager loop in
     ntfs_file_mmap_prepare(), moving sparse hole allocation and i_valid
     extension into ntfs_page_mkwrite() for MAP_SHARED mappings with
     VMA_MAYWRITE_BIT.  Pre-extend i_valid in ntfs_file_write_iter() only
     when writably mapped so unmapped O_DIRECT and buffered appends avoid
     extra zeroing.
  2. Reject shared write faults on compressed files with VM_FAULT_SIGBUS
     in ntfs_page_mkwrite() without clearing VMA_MAYWRITE_BIT.

Patch 1 subsumes Zhan Xusheng's MAP_PRIVATE mmap_prepare patch
(<20261119151259.3965463-1-zhanxusheng1024@gmail.com>) and leaves
fs/ntfs3/inode.c untouched for his sparse writeback series
(<20261120133604.427285-1-zhanxusheng1024@gmail.com>).

Patch 2 is an alternative to Abdifatah Suruur's "ntfs3: clear
VMA_MAYWRITE on read-only compressed-file mmap"
(<20261118132710.29751-1-suruurism@gmail.com>), which syzbot CI
flagged with a WARNING in mmap_validate().

Tested on arm64 QEMU (KASAN, PROVE_LOCKING, DEBUG_ATOMIC_SLEEP) with
512 B, 4 KiB and 64 KiB cluster volumes (64 KiB also with
-o delalloc,prealloc) on linux-ntfs3 6ad211033e3e plus Mostafa Amin's
v2; applies and builds W=1-clean on mainline 368c8aaaef5e.
A minimal reproducer is available privately to maintainers on request.

Peter Graham (2):
  fs/ntfs3: handle i_valid and hole allocation in page_mkwrite
  fs/ntfs3: reject shared write faults on compressed files in
    page_mkwrite

 fs/ntfs3/file.c | 233 ++++++++++++++++++++++++++++++++++--------------
 1 file changed, 167 insertions(+), 66 deletions(-)

-- 
2.53.0
