Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796870195;
	b=3GP+6I1pWHz9rbdh8pm1GkW9TfdcE3QCTH8YPA68FVsXhogYib5zIu4GSjzGXZb9UMOp
	 R92CLF2xVxzyjCHQJf9m2ZTMEY477KOqIh5b/KNATDOaeTbVuwrOBWWzHikvQ/DW/WZaB
	 ytBUvXE3XQiysSYZKb+VSMuVO3DwvB3ZBwIPk1gWvoES9tvLTQGzSRNLgv+DEfLIqCH1q
	 z6cN4L7JJcime7gSv0jke640fXbXgIBN8t1p3tDUw2Y8E5TcLmrhxFNsX+sJ7GcCVBxki
	 +nfiZ/ORlOFhH/G4bUJHPc+l9zhB5Tj+u/sx2+oVIkSzVQiPWQG6s3Ep3eGUmheGvpg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796870195;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=/2uxkDsRWpOy8GppKUdSBrXgExDHOC1GGZKvvTeNuuc=;
	b=XY+SDxFZa0HiWROka4fim2ppZvZjtjzl6f5C9Ci11VV2TwWMmrrTFOlXVn8NhzSnJSwW
	 H34bH0RwTBWfj5R2TNpf7x3j2jJB/rasVmux3CVXe4/wd6R3c+iFEYIzsf1/TX2MMoE79
	 Eu7zIjb2lfbo57CEhmgVqp6GA1FXLsqnOEMWorZB2uf6ueAPg1fP4hQ7ufcdmkH69jtxx
	 JqJe1u80nD3teTyyNLLmYi6j/J0T0sSfTBP3s4a8O2n8a2Aq1uflj+NWQk69NitPooK9v
	 0EtOwQJyhEb3s0uCth9x5llnRMixjfCyi5teIYapcg/BjM/7VGTmJMfRM3o1YqtqYbA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d3EBUaWV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2864606A323
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:36:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2864606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d3EBUaWV
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-67583c777abso646604d50.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 18:36:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796870194; cv=none;
        d=google.com; s=arc-20260327;
        b=VmEI8i2e0IbkoMQEsgDtiToOgC7SxsnutxWJyz8eWz/zkQxP0VoOHYHeRE4d/T+X/s
         lk8rmivy48GWPjSPptcU7gYmFjOg274X2dddH2dB9nduxT2MJ2PdMOjzbY1kZQ+NLeqX
         Eq2b+397sQoZsgcuwU7V2lNOlqxNXNCvhhss43aeqSel6sdWzTyG410iF1S5eoKEmKnk
         heMEs72OGFD9EHbG/1vGYE02oYB4ZBfJYhspVLQtXU9VxZE2QHZffENklZpn/eRgVdDq
         3k7rFJ4wmkWcUNvBXYgE9XAwX/0tkXH+Y5tunx6pzLhJWQlTqCCHAyZU3WExhm7gJOEP
         fP0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=/2uxkDsRWpOy8GppKUdSBrXgExDHOC1GGZKvvTeNuuc=;
        fh=dnLcIoWBfcGwQVdmd++rWBTg7HqBZtp4os9pjU/z+Ew=;
        b=Rsd4piKOB88ha2qVuosvsft5uHK8pizxYI+PZ1sl/CB5o03SzmC7fMfJeoVVpHrqkZ
         34sInPpOeytX99XkA5+RW4FuWdhSNise8Pla75Pt5h/KwlAO6ivJdsRO3kE9RNpX3DrC
         ZTeCtjHrgVvatc11U/7HRci+wpWoYXdM9NjoIdndfnItKL6Z4Smmq80gbfS0f7uuUQhG
         Bx7ajGTzASQc63EVe84rvl8NNWB6Ap3IzC9crUE6Se6TiIB9+D+nO9PnrLvzn7juVP96
         dna9bLXVIdkgM10WENNSxXwLVrXTEaUG2lRK8qucMULZiDeEzuVozy2Yyyn/K8Hc0MH9
         T3Ng==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796870194; x=1797474994; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/2uxkDsRWpOy8GppKUdSBrXgExDHOC1GGZKvvTeNuuc=;
        b=d3EBUaWVDx3OgNJEc7O0eRiL3FkaFa5dBZurfJ4XGhspJAbMM6sTDJfEmImsRLOJM4
         jRwObZJLoR/D/0w2cJcuDSptBM8MtCxJc8bvWNgr+rGTWyPQsMSKp1A8ojTfOy1obL4G
         fxfmsgD6/rMSq+miRF2eagk3OMwQUV6pWdItApI7fE/D045cKUGdXc+uv+Z/iOJe3PbS
         JYshxNqYgeSiQzCUVLrv2XZjE4TTqv1VEmV1vS9cBMKeAXnEnKnAlLpcukvjo7wS5UtY
         6EFCXrdXOsd4MqfJHOXjMyXOayYA4cWjey7sPYdLcqnRRprUANLBjq4oweBji8P1jYGk
         dS3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796870194; x=1797474994;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/2uxkDsRWpOy8GppKUdSBrXgExDHOC1GGZKvvTeNuuc=;
        b=wzSsBsB0DuQho+4qHDDsTaXezus0IjQGR6Dbop+UO1BeQa8mjY2EMAhdWkzbUFvj00
         PaL1G8W+PB5E59SDrjlbLsWXIfuFsMe+ANtivMnUmoW/MvcbDUwbF5cX69A9dsLMGFSQ
         O4S/9nhz2pVAhhHt6GeK2LIsGN9RB8c43XGlPjnT3u4hjHDU3+uYbBT9LjwP9y0W7Dqn
         pQQHYWLA1BYU6CPUJ9T+DyGAO1Wgq3Lugf7LJZGZUj7u+jsCx1sHtiI7WDcAIQwzGr7J
         cFhAyJ8c1eT6evQibN+xwQ58qYRVUV6mHDXdL2PVqDKb0YIAy5Anz2ZCIqf8IhnVHRtq
         jnnQ==
X-Forwarded-Encrypted: i=1; AL+hErGJcO0uPmby8u6yc4mnk7Vle/HC2FFP3yovV/Br3gEEKfx942qrx6lodQFJPDJ31iHm1MVq6Je8u+lw8+8=@vger.kernel.org
X-Gm-Message-State: APuU4Z910+NXMOH6MhIjFoLLS9zV0KkVJ/V6ZMbk7LAYKYLe9N0ZOqxl
	wGqHeGUzyjH1BfqSqYNeZwuUOod3k/Hj/3Tv6VYuHiX79dziy2q8M9+aKV0UMOJp9laZXCiLXGi
	qKYOM4p2QrR+aJfVDnCd0fz+LrTn+SkI=
X-Gm-Gg: AZFdTZfqoMA5FlJbdjNfHA53xkyHeobCzN+0RW7ps+8Z3l164PTxtJbO7lI3ZFeeEG1
	uiEilovUnOcBWv0ORF4jo/nrpv1rTDmb6DekdEMNulCh7Kf4uG3me5LadScndB89QufQrdKWiOc
	a0ij+b0EbFV1gDmhI2+AX4iIUJ2VQThE24jl5hA5kVXD/1uVUlkOQqTx0YBLb5CmZadK6oyGGhc
	TmkQ8HO+QxDdaOoqx15pq7wsWYvuNdDb1MQzrO46rl/mwjh6atzDh7lhK2UvaV0ck2RO9ZfftME
	4vSblkH7BieQN4e7TtAo6eKSHp5cwVNBVNWMF+iqihZxFYv7QKzM6Y/wsxDds3hym0kChOMj68/
	JN6MDgKmuoQ300EgS/LHmbJr3T5mte+JlQEOWoQ==
X-Received: by 2002:a05:690e:1c08:b0:67d:bcde:a161 with SMTP id
 956f58d0204a3-6803ca9ab5cmr693774d50.16.1796870192580; Wed, 09 Dec 2026
 18:36:32 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <ext4-htree-dotdot.20261206@iiitd.ac.in> <20261206130012.1327058-1-piyus@iiitd.ac.in>
 <axW2tY-HL3xuDjPB@mit.edu>
In-Reply-To: <axW2tY-HL3xuDjPB@mit.edu>
From: Artem Blagodarenko <artem.blagodarenko@gmail.com>
Date: Thu, 10 Dec 2026 02:36:21 +0000
X-Gm-Features: Aa3M54oQTDodsbuMEnYOmlANpZS-ZVrbsAMtSeGyu9fzqeFLa4mYwlAcNbuS-4k
Message-ID: <CA+rD4x-oPocn9Qr4wiKtddkrKrhHdRemmFyHe_r8-32DgSreVA@mail.gmail.com>
Subject: Re: [PATCH] ext4: check dot and dotdot of the htree root before
 readdir uses them
To: tytso@mit.edu
Cc: piyus@iiitd.ac.in, linux-ext4@vger.kernel.org, adilger.kernel@dilger.ca, 
	jack@suse.cz, libaokun@linux.alibaba.com, ojaswin@linux.ibm.com, 
	ritesh.list@gmail.com, yi.zhang@huawei.com, linux-kernel@vger.kernel.org, 
	kapil@presceralabs.ai
Content-Type: text/plain; charset="UTF-8"

On Sat, Dec 06, 2026, Theodore Ts'o wrote:
> 1. We require that '.' and '..' must be the first two directory
> entries in the directory (in that order). and they must fit in the
> first directory block.
> 2. If there are any other '.' or '..' directory anywhere else in the
> directory, which because of (1) means they are duplicate entries.
> we also declare the file system corrupted.
[...]
> What do folks think?

Hi Ted,

I agree with both rules. Lustre FS already works this way.

One request: please keep the dirdata format in mind when the checks
are written. With the dirdata feature, '.' and '..' can carry a LUFID
record after the name, so they are longer than 12 bytes. Current
Lustre FS writes a LUFID only on '..', but filesystems formatted by
Lustre FS 2.0 to 2.3 can still have one on '.'. Both entries stay in
the first block, so rule 1 does not change for dirdata. But the checks
should take the entry length from the name and the dirdata records,
and not assume a fixed size for '.' or for '..'.

The dirdata series (v15, patch 06) already changes ext4_check_dx_root()
to find '..' and the next entry from the real rec_len of '.' and '..',
not from a fixed-size struct, and to keep them before the checksum
tail. This function is used when a directory becomes an htree root,
not in readdir, but the same length rules apply. If it helps, I can
rebase these checks on top of your rules, or send them as a separate
patch.

Patches 01-08 of the dirdata series do not add the feature flag and
do not change what ext4 writes to disk (patch 05 adds only the
definitions). They are useful for ext4 without dirdata too:

- 01 fixes an out-of-bounds read in ext4_dx_csum_verify/_set(): a
corrupted dx count made the checksum read past the block.
- 02 fixes a mismatch with e2fsck in the index node limit for
casefolded+encrypted directories, where e2fsck and the kernel
reject each other's index nodes.
- 03 and 04 make namei.c use only struct ext4_dir_entry_2, and
replace the open-coded checks of the dirent tail with a helper.
- 06 and 07 remove struct dx_root with its fixed offsets of '.' and
'..'. The htree root is read through the rec_len of '.' and '..',
as the other users of this block already do, and is checked to
have room for dx_root_info, two dx_entry slots and the dx_tail
before it is used. This is close to what your rules need.
- 08 renames ext4_dir_rec_len() to ext4_dirent_rec_len() and
documents when the length comes from the name and when from the
entry itself.

So 01 and 02 are fixes, and the others make the directory code
easier to read and to change later. Could you consider
taking them before the rest of the series? The dirdata series would
then be shorter and easier to review.

Thank you,
Artem
