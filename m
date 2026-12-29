Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798519980;
	b=yj7nKYM+G5rSt/JeOjoBPXqYqbMhBGgvPfkbHVctokW2aKDXSfDsDvXOdJy8WdTRNb6M
	 B9V50zcrZpCFc5bGCZR14rjy0wUixiYUJawlPWJgF+WXNXOOgcmcqeu/lFr0KG5zv9wuh
	 vCnEwFlasPmD+NkGZ2YS6P/qARqZE3NdjlodiR6DXXVoD6tfUdMVsa4mKptintkokGAS2
	 BcbjpLKPP4TxeEiZ3fy0QsYbVSMzjkIhf1878ma9oXx2aBQmg4leVDwyIb9zfrAXwOBLH
	 oLf0Xx3iYNDg7PJVPdRXgwpJCTJRWMcdhQmIqsuQvHBiZYVoYs82xeumN5AaruCbYEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798519980;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=T6WdmH/QMVoE7fa7+g8czQyGPeA6JvUSpH/okh5J204=;
	b=y305fd/DF9IFEMr9VJkmNZyHn1m0uxJ+ahfPaf4u59hRvgz33EvFYxW+x5KJfHgPsjCg
	 OmyHiQHkujw6nC8pFGSYs2tuirYHj+GCnRjLeDbGDCK56H3h4IhenVSmoNFD8fc/qPzeK
	 pOeiwoB3UnevpQeaXMLzvOu0XBmRcw1bypWd7fGWdqh7tMs5rwPF1Rc5QcDMRVC+o2dOh
	 D+rP7pk/t3DCc+3J8Y8D3DkSwdl1jPvt0FzEyVoaA7Vh8AVAjfG1MG9UVZHfTOPBgyyyG
	 yWCOuqMGAh7LlQ97YMFFbrkA9/zv+QLoEJqfM8MV+64X7GAJ0PLO5xte4haP0LY4CzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hQc2qaN+;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8E4B606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 04:52:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8E4B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hQc2qaN+
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8f22973cad1so2891553b3a.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 20:52:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798519979; x=1799124779; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=T6WdmH/QMVoE7fa7+g8czQyGPeA6JvUSpH/okh5J204=;
        b=hQc2qaN+240H0aR7cfUn05l/eGVUwofp3sOFVzCbFaxqqH20xfsa6/Gk1ElSIis7sw
         buCtw4+EuVn8qdUxslySzrrkxf9B/ZTn4MlxO9rpHBH+/GyhaRqWiEBXGYjL3sGKa7cY
         yhzWA49+z48/68q2wdw+aJEuvHqAujnjMPedul2zUdg63rRfxd/uroYHEl2dsxuHjl0y
         tgsRPsvsRifrE4ARU1VSIIMPyA2o7KTJ5HOf3OyeE8ks6lE62bQIjN+SS6DFT36d6gxt
         HvJ6fKNgdId+ZU8scius6EXSS0xyWLAv5+e9S3ZNdJh8vhMmCuk8hyemtctHtcsCAgkQ
         FKAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798519979; x=1799124779;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T6WdmH/QMVoE7fa7+g8czQyGPeA6JvUSpH/okh5J204=;
        b=zwJbuCF1QQNd4qMMpa9zAimxQFya4cOy4sisGY99pgxa4htGlf11pt/kuMbVjob2j5
         Shf1HKBr7y3ox8ORgv6tLFT6bFevEujDYAFXiXr+fYq88TI6Um5wxFJ+HSuorAJjHheg
         BekT/rIIFxUUOYqcj+xOXFynRLJ6gl5SMk/1IZeLLJVX47x0wMtSqSzxasYtagHSshzA
         OhrqPkcsRnyU79B3utMqicv6A6DCk5V7SdASUG1KZPaGj1EJ+rJngnuXZYtkJdjN38Py
         rU0l2/3yKlpikbrpoVAJmU1+geen+KDnMEAExCovFfdE4FV5Z8xRSSZNTdjpr9lUsFqa
         SVZA==
X-Forwarded-Encrypted: i=1; AL+hErFZo285aIHIWPhgvDyR5eF36m2p/GPF7dh/2h0S1m0T+zRwMh26uRBuQNUKxpErsiUu7H/WifHTKGfw8UY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEt2+VR/Vfd4+ptCC9o8u6c5EN58MtePnVUy0s8sYhxdpPtaftw
	wG1QbqiZGiBoF8z45cv1i47gfbIABB7OMCnLkvQJj+RRfMvJ/QZ3FBRJ
X-Gm-Gg: AZFdTZeGYiTOqOYVt0VdkimUx9ScWxOso77sWblmi/JxfjhKR9WACvZwcd1NpkWY7OT
	vvwovP5xvb/ZBmO/OXN5Bt2LwB56PYH36YgXaLh+WZ/Uur95baZ+BPjdGB34vJRDDB5OkjstgyZ
	G7ptW46PDsfiKXb9akvSoVFUeSqT/LSYWzs87irY4L3dresfViujeIxiPvMFjy9XkFqwHquyjdv
	Gm23FWYdmJDtmInRoCZZuRFXLUvJNSLGdpzIaEYHB3pcb9fOfUeek1Qkx5H1rW1jPDlYknKV2H6
	VYQdJN86osYT6HdF6cqtccGyxBHoPMD6zUOS8ms7NOjEXrdYsDITQfRxZ4hHcP8XIkXKfSt2Sj5
	4DkXdxhCLk6fAUalg/rAZ6QXi7KlCOLzlsirvGThv+O/0W4WSta8l5xsUIBisKB4IKWP33wOVhL
	HrFQ8GrauWmyu/lZazc16NlrnP1DBQa/pTDayRZolpdE4PyLoVkWVNFvy3KYGp1KuM5T4gPcNlA
	ZmAwLqaJfycq5HiZygcCGD6VHf9Nff7KP6hIB8nBjCM/D1r+b6a0Jc7w+c5tAA9ZX175FrS8+kh
	iZDJ+97wi+Ey9a2ADKpJBpWZS/uxNyrAycvwub+UmC1HpQXefK406Q/qRiN2aNm+DxYZ639sXZR
	iB7dd
X-Received: by 2002:a17:90b:4b03:b0:3bc:ab99:b051 with SMTP id 98e67ed59e1d1-3bcab99b353mr1752875a91.27.1798519979062;
        Mon, 28 Dec 2026 20:52:59 -0800 (PST)
Received: from localhost ([211.173.3.137])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6f38fab0sm45607716a91.1.2026.12.28.20.52.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:52:58 -0800 (PST)
Date: Tue, 29 Dec 2026 13:52:55 +0900
From: Hyunchul Lee <hyc.lee@gmail.com>
To: Wahid Khan <wahidzk0091@gmail.com>
Cc: linkinjeon@kernel.org, liubaolin12138@163.com, ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2] ntfs: don't pin $DATA attribute inodes in
 ntfs_writepages()
Message-ID: <azM8pxS2Ue2sKCIl@hyunchul-PC01>
References: <20261228055344.2084116-1-wahidzk0091@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261228055344.2084116-1-wahidzk0091@gmail.com>

On Mon, Dec 28, 2026 at 11:23:43AM +0530, Wahid Khan wrote:
> ntfs_writepages() holds an extra inode reference while it submits bios,
> so that the final iput() of an unlinked inode cannot wait for writeback
> from inside that writeback.
> 
> A named stream inode is unhashed when the stream is removed. If that
> happens while the flusher writes the stream back, the iput() in
> ntfs_writepages() can be the last one. ntfs_drop_big_inode() does not
> keep an unhashed inode under I_SYNC, so it is evicted, and evict() waits
> for the writeback that this worker is running:
> 
>   INFO: task kworker/u16:1:48 blocked for more than 20 seconds.
>   Workqueue: writeback wb_workfn (flush-7:0)
>   Call Trace:
>    inode_wait_for_writeback+0x219/0x320
>    evict+0x2e1/0xa00
>    iput+0x680/0xb20
>    ntfs_writepages+0x2bf/0x350
>    do_writepages+0x234/0x560
>    __writeback_single_inode+0x128/0x1760
>    writeback_sb_inodes+0x6ce/0x18d0
>    wb_writeback+0x224/0x9c0
>    wb_workfn+0x126/0xc80
> 
> The flusher never returns and later sync() calls block behind it. An
> unprivileged user with write access to one file can trigger this with the
> default mount options by writing a stream with NTFS_IOC_STREAM_WRITE,
> calling sync() and removing it with NTFS_IOC_STREAM_REMOVE, in a loop.
> 
> Don't take the extra reference for $DATA attribute inodes. If the remover
> drops the last reference, evict() now waits in the remover's context and
> the flusher finishes the writeback. Base inodes and index allocation
> inodes keep the reference. A stream inode holds a reference on its base
> inode, so the base inode cannot lose its last one during stream writeback.
> 
> Tested on ntfs-next with KASAN and lockdep: the reproducer hangs within a
> minute without the patch and ran three times for 120 seconds with it, and
> once more with a 500 ms delay added after iomap_writepages(). A stress run
> mixing stream removal with create, write and unlink of plain files was
> clean. The hang also reproduces on v7.4.
> 
> Fixes: 48996054b706 ("ntfs: add named stream ioctls support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>

Looks good to me.

Reviewed-by: Hyunchul Lee <hyc.lee@gmail.com>

--
Thanks,
Hyunchul Lee
