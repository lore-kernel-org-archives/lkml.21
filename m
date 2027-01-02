Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798878309;
	b=SR11edAldgT4UIkP029GgzpJAE0hbBRbE7MImC9gtyZcqSn35tTGFca4HYY9LR/EZBJW
	 wnxlxrIem3Sfzw6a1qRYM29PC8hHA6NfGtwaL76HXXWejtaS8IwUDgV84fWikFRvHA03T
	 1UjZTUsmbAOWOOLYsLqja0AN7JagB1OmIT/VHLcviUo/XceYnODusTvGQLF32VoRjUx1e
	 Iveg0i/RAEdBudAYQz738lgOo5rIMwA/x0nTORoH8g8q3z6e3J8NzX3Y88UylxaPgUap6
	 gIK1Pl6NvVKxboqpNUMGPJGAdjmFghTKNHA8GezUDoY5yV3mLN3Qb4LXuHPNjSgKE8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798878309;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QNG0m0G48fIQIxQ83MUG1FCR0qymupgCNfolJfy0UtY=;
	b=EP1G2KtUYeFprW4l+1M2GqC7C1QyKKcc3vMJ+nu37OZ1Q0D4t/KXzM/z3n8yu8sxUB+N
	 2OnQrj4LbeywvryA+LvgAYMDUDTwPgu8LgloXWNql205KDZ0bORlBlsgNTngpfkGp3LO/
	 f2kQtfHsJZaXA+Tcc9I+qoAOHqQIZD6N52q3PoG/sYn3A5HrSQJzwC+aN7sXdIvYg7l5k
	 gdqq/mb6ZzLbfmcYunecztUBZUJNXOJK2lWkZzTj1k4sb3NsM9PqubMptrwnryw0HcFS/
	 FnPZ/Ed2JLq82XsHv2vinm++kR7oNJRVrDLPm6HcyFUSDUSwBmNCYUIKozCXHJWajcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pcmcwRBC;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 130D2606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 08:25:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 130D2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pcmcwRBC
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3bc45398fbdso3938559a91.3
        for <linux-kernel@vger.kernel.org>; Sat, 02 Jan 2027 00:25:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798878308; x=1799483108; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QNG0m0G48fIQIxQ83MUG1FCR0qymupgCNfolJfy0UtY=;
        b=pcmcwRBCo01gwQoxJiw1erQUK0GkS083Fp5DXqJM1W6tUd3+Vz1XQAkc2bYqIbHwSF
         1kFy9l6b3vAaogNpXs+Yb5ZlUw/sqo5gAb+6Qz6X0iTQlzkTuzd4G0eKFSzfOadMpjw9
         yUTbaGlOxh4CXQddwUCHfkJl1OY2AGLniAuz+dPuG1+TqcHjfLVN8/WjP1hxkNsA0+EF
         UvUNSAl45HRxEpXjLL6Y52w5VBHEoMjnSsno5eIbS0bQ7lB4pAr+gqyhJDeyCa41O8Gp
         +xZ4i9OcwKsygPRJDqIV8yKCpp5Ik3IBSo/XUYlw/zUJ2U1ljOL8AUctO1a2nlMgzqDb
         4Skw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798878308; x=1799483108;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QNG0m0G48fIQIxQ83MUG1FCR0qymupgCNfolJfy0UtY=;
        b=LL4P4vAsVqlra3ceTVK67c09U557Y0GmlfGXuBzYnqbhMUlU5EZL1fec2LKw8kMKVx
         srLPJdiUoqIVUKx6uMFaheVhlVoIt1gB6KvMKS6816tx2N81z41GkKGMjHov2R9uWkah
         rIWrFCB5XmsABIEQP9fUiMyZMDPekRzZRC4G0+od2sCZn5Z3+wroQWF9hm0haOg84XfL
         JVypqQd1iioimjmSMh+5PdFHtoiYirnN6SUIKH7vHsvT0P4McBvEtD/u6hG9uJJIvq1n
         ydotsQeB8wXb2T7IGVJIjnj6ymmhuRZuYuOLPCf8IXVgAhjco6c6zPRqH2Na507XpBCm
         Fbcw==
X-Forwarded-Encrypted: i=1; AL+hErFk/1TitCD2sioSH7NmXfXLu3ijTol7XwAPIuRfgbuyqWIf8STTyIU2P5cIs33M3pG9eCPH06uPQFc2YqI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRp1c6Jgkz0wbyUQ6/f1u+k44w2jfi4gDPZjMptUDX2CuDWy7D
	Jehh8NCDqvp9WEeSUxdmU9qurCwKT4YnhR3/PmAbfTVcQjYRBSFwDCh1
X-Gm-Gg: AZFdTZeKPE8C6PPU2faPwrhqxenz9/HvwjIY0CKPisMTl+y3PRITAvAaBVmKNW9GMg3
	yKFy2/pJGRmvdk3f4lsfn3MjKSBvk7pXJJFuwLiIhwAk/6X3r3vRetHJt7mscYD38eh0wbKj3wr
	9KSMBl0eFnnvn1kN+dzJuQGsgzlT4CaAPPtB6Ab+a8eGX9cyK5nULaqf2U6beD78fWPsygJU2Bs
	SFTuFRnMu/35jxoUlsfJoOuWX22klnmFZAUCH+fhocSgA/36BagJ+NqLdClclj+WYpmYFPa8OnL
	yGsP3jtHyHA+PoJxiVUJdcdnN8CjkxUovbnj25ZRxCHZB70HK7Oj5HCrGaSQxPx2agMQieXogjl
	qRLHzbvPDmDmV7m38jLiKMHTGNesnYB+ApeesiTnJu6WVuADQZun6wpJL+UltPU/2FvaAWdjZnm
	i1be89W02/7BSY1ZOH3+XfENuueaDroJALEN6HyyADQgClu14aErC+K3jH15xeAv10rmVgJoFf2
	yPPx73jDg1g5a9KRf41NiYXBU0O8qsSVsu3SoJAYj7gpfe4Hcp8G9Xm46T8QYK8OoYkBunrkZIB
	359JFT6QBD1RMz4mjviGKffUHcWxYoRkU0KzdzfKIKjkEgM0w6DMYoRWqo8BE+FMoFrjnWCMKSc
	=
X-Received: by 2002:a17:90b:3849:b0:3b9:582d:f5a7 with SMTP id 98e67ed59e1d1-3bbbb440e35mr30009045a91.17.1798878308224;
        Sat, 02 Jan 2027 00:25:08 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.218.132])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba839b713sm36435433a91.4.2027.01.02.00.25.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 00:25:07 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ceph: zero the holes that a partial write to an encrypted file reads
Date: Sat,  2 Jan 2027 16:25:03 +0800
Message-ID: <20270102082503.3931785-1-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20270102-ceph-fscrypt-rmw-hole-v1-1-2b4dcb7ba25d@clyso.com>
References: <20270102-ceph-fscrypt-rmw-hole-v1-1-2b4dcb7ba25d@clyso.com>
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

Hi Xiubo,

The patch itself looks right and fixes the hole-handling cases cleanly.
I also tested it on ceph-client testing (bdf85c3de6e2) against Ceph
Pacific 16.2.15 (with both -o nopagecache and O_DIRECT on a
test_dummy_encryption mount, init_on_alloc=0), and all the hole-block
corruption cases in the first object pass with it.

Reviewed-by: Zong Cao <zong.carry@gmail.com>

Two notes from reviewing and testing the surrounding RMW code in
ceph_sync_write():

1. Just above this hunk, when first && last, the second sparse-read op
   is initialized with the file offset last_pos and raw ci->i_truncate_size
   instead of object-relative values:

     osd_req_op_extent_init(req, 1, CEPH_OSD_OP_SPARSE_READ,
                            last_pos, CEPH_FSCRYPT_BLOCK_SIZE,
                            ci->i_truncate_size, ci->i_truncate_seq);

   In object 0 last_pos equals the object offset, so writes near the
   start of the file pass.  In object 1+ (e.g. a 3000-byte write at
   0x600000 + 3000 across two crypto blocks with 4 MiB objects),
   r_ops[1] sends an offset past the end of the object (kprobe shows
   0x601000 instead of 0x201000).  The OSD replies with an empty extent
   map, so with this patch alone the untouched tail of the last block is
   silently zeroed (instead of corrupted with garbage).

   Because write_len is clamped to a single stripe unit of one object,
   using req->r_ops[0].extent.offset + (last_pos - first_pos) and
   req->r_ops[0].extent.truncate_size fixes this across all objects
   (0/19 failures when combined with this patch).  I can send that as a
   separate follow-up patch if that works for you.

2. Minor optional nit in ceph_fscrypt_rmw_block(): checking
   op->extent.sparse_ext[0].off != op->extent.offset ||
   op->extent.sparse_ext[0].len != CEPH_FSCRYPT_BLOCK_SIZE (rather than
   only ceph_sparse_ext_map_end(op) != CEPH_FSCRYPT_BLOCK_SIZE) would
   also catch an unaligned single extent ending at CEPH_FSCRYPT_BLOCK_SIZE,
   matching the alignment check in ceph_fscrypt_decrypt_extents().

Thanks,
Zong
