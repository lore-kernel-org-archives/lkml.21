Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798373813;
	b=UOAu4NXQzG48mOojZSxwLaHPXZ+7vFunrdmt0vIqsj+gjhj7dUGPSj+vqpH/S6vywfwi
	 Hz0t1RlxbV091Cbf09DafYqVZzVuQJbWE+etQ05TOUCs3e7lan9saSIoKUfD2O54046Tl
	 0fhMMsyJ3LINFPwIVSEvAiQ8K5EP0ga+ypu6Uvm1p/RIej8tp1G8Ovgdff26PFGmoJsgr
	 4T4vIEnhX7FWov91surcN0+YM2i6liaGh00l6IXQDty/+tSfTelhrtvDsRaxE3Fzsp6xC
	 jkAStfSzxBx9B+6SchxpqcokACoIQW9RzxPUgF8QCPpRlpRuHdAvt/ebBiFeUSpGfNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798373813;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Mnsp5yp6qMqYsiTRYYdVk/CU+1+0SQReWQ6kUrO9Hdg=;
	b=JG6XU0Py/HWlCIyadKco0SMLzXUsVmV7Xwb0bsMlsE/yQBCXb9PoAR249lOGVEHQHSm6
	 yGOadNAfziko2aEhnk3taqT8ochPBamRcWqVv3c4WEpoNN03ZVwuwkA5p9pBXcRjGwT+K
	 iF7+PFEA51V9r3WeCYE1pMg+/poW9eLZLo6rS91+ZCtfes7L57cLvbVKBDCb+nFbuqN5e
	 nYN9YgmFRUQsAGsyFY1JLK7mawhfctrFiueDKtbrI5xv+x8F2M6VBZ0oP64XvptJtQGFL
	 J3XfWI3LvvwuR/zOmM35+popPxS/k/zEB5DIvPGNJpHwCD/QTWaFTlqp3/omsj+03Qw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="M0M/nDSa";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 196B8606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 12:16:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 196B8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M0M/nDSa
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-68081eb31cfso3338751d50.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 04:16:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798373812; cv=none;
        d=google.com; s=arc-20260327;
        b=nYpEJMQXz3zFyObBk8I4eJmrm4O6PkB2Du2Xh7AK00OZBTB5Aplvw83Jf4d6vN7Cvv
         hoZHcvXhIp4t3aMhgWMIcZ+pNWYldHinWU+Tg/QS9P1M0o6SiQMDUAlfcDDDlLqLev0m
         32nsk0YD5gEaWPu501u42ytZd+vh0+LZOlW5KQ7uu3j4tMv8W47ndGmEIm7Fx8rCF+nv
         T7jExl6j/6VPKfEYUDrLqI1GKDwR10dIIA2xQkEaLO6ahvvtg6/jv8uyV+LBdcG39gWf
         NG+8m4iqs8CBzX1AA23vY8GLvM3pEiO2jgu6Ih3ViB093qmDQM2FA/Oko5BlL9tGXdBF
         iMRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Mnsp5yp6qMqYsiTRYYdVk/CU+1+0SQReWQ6kUrO9Hdg=;
        fh=vj3HgXDdHJ/6l2wWJIJfZZAXu6i3VWurYJG2hCFoUIQ=;
        b=ITXKiYsVc4WkkoP7bsq2sTpgRU/CNiGAEVkrj/aLfrQgkHT8/aSOGYhxCH0eqg6Mn6
         jKAwGrG9vYlPZYgr+pBBP6vPoJYuZ7LSR5jrzzCK23nXTYbtt3wWYXaOIGTuZ9ssEnPV
         zBvPyg4mRMM3vV2iJx9rN0GUq6Ud2vAi4rTSgLiNY/RpcCWrjFZiHCD2xx3HOPu0DV2x
         wNIl6M+XUpCZ/IMJoVA9SHZVyI2OuyVNO0WbT+nBXR2RqGVIXS8oUm9ZDI+4Q8UYnSQf
         qpNIyzxlpyxuaO0krSC205hKLhtSoIAH/OnUc9NiPb+ZAUCIwsvHhrbb9B2DNkkDDeB3
         8Oxw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798373812; x=1798978612; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Mnsp5yp6qMqYsiTRYYdVk/CU+1+0SQReWQ6kUrO9Hdg=;
        b=M0M/nDSamYaLaPl6ldFnvu9ispiltaO8yqjckb2WpnaI8KX/P3egAzRfWjbVmpbkNZ
         dcKGLGikEtQuIow9RyvET5PjXbBbMx1OMf+O5Wr1D9z+2iTE1lWQANBxp4feZydv/fvc
         HDQNO0oanhgeWRWoi/uVFJRmFa/c1pwia9QI+DPBFSR7OsdwBVDBHsGpyNJIvePbL1Em
         hCteH4Svnw5oPp6m3ztbpeOI4emNnAuFvaC9ArbLSxA8sJbY9aIcnnfESVTGBEVESkw5
         Ua5kPEqKbzs53FWiInoBEHBxV1+wIAoaADy6+14QIxORKtUzmGH6IwfNM6/Uj8sYurxf
         wvcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798373812; x=1798978612;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mnsp5yp6qMqYsiTRYYdVk/CU+1+0SQReWQ6kUrO9Hdg=;
        b=XGbtEfJljv31Bm5+HhRuRrpz6JRLectdnuiadcTGiGSAVHUv+4tWJrdwNsEzt40/4P
         d1Tbs+R8ladnLUVB8CratDxB7s4JROOtTuONNeA7Nm8JP6fqMj8FVodR72ap3p74A2rk
         9L3YGpYzVikO1DA3+MgBYCkKA65x09tozDXl9Gdmf/xBoWZPTbo+xvOZWdL67P1qG58q
         6GrF67NLJx5ATfo0tHXRt9uKwLixrftplhH+sfHKFiKrGV68fFfBeyzARkz2gZKWpVJc
         rfviaNyNdCbq4DSRIFEsMjNcxwujekFGF+yO07wIK9kWmJgsbaT4HegwoRTbrfx0MXE1
         bUpw==
X-Forwarded-Encrypted: i=1; AL+hErHC1W/wPigv9xM9EN6T+QrM50oCooFOso8mjth/7t8YptPZei8EkGiPdjJ5ABqAPYloiGJWW8184I/RTb8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHra74REXX4HsP/7ISQ0aRuyQiYS5cQnfigOuihmmyByozi4laU
	uJKs0Swg5Lr3Mwx0BquY0Z0bdyia7bmRqB1bMfTq1S+dxkPweMnzNe5Ibu7Ax7ZD2NK38Vd4rAk
	GN6mLq75e5rE1nMrHERefJ/BDvRzYrkc=
X-Gm-Gg: AZFdTZcfSg12ga1tkh5vqbQ7orzirxTMGvYWcfHVulZv+DVDU7GV8XQDyUZfhs8Y7vZ
	RelN60WByi2PPn7LG8ob9BPVHYTsV4CxpEoJPvFEMFp7FO4NvJK7iPrdUNBPuzeExZhE/PfUTMj
	+6p0iQUXFMbpCeegwWTiRQ7ilk3g9glTUDGSVYmo0ELEFinvXDs4mZjItHiwkRtPq4z8fF7qbAn
	qKbRtmVMYOp7TIvnupzUbHRFy9xB4JLdk8njWrVTPji0e4nuzodwfdsi7cXGJISgrGjLbNflfpC
	NQnx/ai9eSi4h9vmLMHN4qHFluoEfZGOrP94ljHHFqYkkqPYmClxcwjw+QWAh6UBj1ioh7iPd6N
	WIKigDD3VQouJijXLz0zHce5x0q1scMhQnC70jjiEmr/1ykMrG1TfJCPz7fQQkrG0aQBSSK6l0m
	rjnj0vWVGNGDFIhMCNRKqLpwIECmQ6rY5g7j/xLJjhZg==
X-Received: by 2002:a05:690e:168b:b0:681:f6ec:5020 with SMTP id
 956f58d0204a3-6820eb6afe3mr3812714d50.72.1798373811934; Sun, 27 Dec 2026
 04:16:51 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261225121931.2460982-1-holyting07@gmail.com>
 <20261225121931.2460982-2-holyting07@gmail.com> <20261227101532.349085-1-nzzhao.sigma@gmail.com>
In-Reply-To: <20261227101532.349085-1-nzzhao.sigma@gmail.com>
From: =?UTF-8?B?7J206rK97J6s?= <holyting07@gmail.com>
Date: Sun, 27 Dec 2026 21:16:37 +0900
X-Gm-Features: Aa3M54p-dxf8_uDLSekoJfJI-ksjMrPOC9Su4kyAkzg5S5D4nT4pHV6KuckxyWU
Message-ID: <CAMB6_Zicbd0NRKabLe21xme29tGntepXuwDqqiCCrEzyDLHJzA@mail.gmail.com>
Subject: Re: [PATCH 2/2] f2fs: update blocks in place while direct I/O is
 using them
To: Nanzhe Zhao <nzzhao.sigma@gmail.com>
Cc: Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>, 
	linux-f2fs-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Nanzhe,

Thanks for looking at this.

> /* no dirty, no writeback tag */

The dirty tag is still set here. folio_clear_dirty_for_io() clears
the folio's dirty flag but leaves the xarray tag in place. So the
range writeback can still find the folio and wait for its lock.

I also tested this with a 20 ms sleep in that window: all 1100 direct
reads that started during the sleep waited.

I'd keep the current ordering. With the proposed change, the folio
can have neither tag on the retry path after -EAGAIN, so fsync()
could miss it. If I send a v2, I'll add a comment explaining why the
dirty tag matters here.

Thanks,
Kyungjae

2026=EB=85=84 12=EC=9B=94 27=EC=9D=BC (=EC=9D=BC) =EC=98=A4=ED=9B=84 7:15, =
Nanzhe Zhao <nzzhao.sigma@gmail.com>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1:

>
> I've found the following race condition between writeback and O_DIRECT re=
ad
> which was not covered by patch 2:
>
> Let B_old be the old physical block address returned by f2fs_map_blocks_c=
ached()
> for the folio being written back, and B_new the block allocated by the
> out-of-place write.  Assume B_old is the last valid block of its segment,=
 so
> after the out-of-place write marks it invalid the segment becomes prefree=
.
>
> Thread A: buffered writeback                 Thread B: O_DIRECT read
> ------------------------------------------   ----------------------------=
---------------
> f2fs_write_cache_pages()
>   folio_clear_dirty_for_io(folio)
>   /* folio is no longer dirty */
>   f2fs_write_single_data_page()
>     f2fs_do_write_data_page()
>       need_inplace_update(fio)
>         -> i_dio_inplace =3D=3D 0, choose OPU
>       /* window: folio is neither dirty
>          nor PG_writeback */
>       f2fs_trylock_op()
>       f2fs_get_node_info()
>                                              f2fs_dio_read_iter()
>                                                atomic_inc(&i_dio_inplace)
>                                                smp_mb__after_atomic()
>                                                __iomap_dio_rw()
>                                                  kiocb_write_and_wait()
>                                                    /* no dirty, no writeb=
ack tag */
>                                                    -> returns without wai=
ting
>                                                  f2fs_map_blocks_cached()
>                                                    -> returns B_old from =
extent cache
>                                                  iomap_dio_submit_bio(B_o=
ld)
>       __folio_start_writeback(folio)
>       f2fs_outplace_write_data()
>         f2fs_remove_read_extent_cache()
>         do_write_block()
>           /* allocate B_new, invalidate B_old */
>           update_sit_entry(B_old, -1)
>         f2fs_update_data_blkaddr(B_new)
>       /* release cp_rwsem read lock */
>
> Thread D: checkpoint
>   /* f2fs_lock_all() waits only for A's cp_rwsem read lock,
>      not for B's in-flight direct read */
>   flush node/SIT -> clear B_old in ckpt_valid_map
>   set_prefree_as_free_segments() -> segment is free
>
> Thread C: O_DIRECT write to another file
>   /* takes only its own inode/allocation locks, not A's
>      i_gc_rwsem[READ] or A's i_dio_count */
>   allocates B_old from the freed segment
>   writes file C's data to B_old
>                                              [B's read bio to B_old]
>                                                -> returns file C's data
>
> The root cause is that f2fs_do_write_data_page() calls need_inplace_updat=
e()
> before __folio_start_writeback(), while f2fs_write_cache_pages() has alre=
ady
> cleared the dirty bit; in between, the folio is neither dirty nor under
> writeback, so the O_DIRECT read's range wait returns without waiting and
> f2fs_map_blocks_cached() still gets B_old from the extent cache before
> f2fs_outplace_write_data() removes it.  The in-flight direct read only ho=
lds
> the target inode's i_gc_rwsem[READ] read lock and i_dio_count, so checkpo=
int
> and another file's block allocation can complete while the direct read is
> still in progress.  Once B_old is freed and reused by another file, the
> direct read returns that file's data instead of the data of the file bein=
g
> read.
>
> A minimal fix maybe:
>
> --- a/fs/f2fs/data.c
> +++ b/fs/f2fs/data.c
> @@ -4043,27 +4043,31 @@ int f2fs_do_write_data_page(struct f2fs_io_info *=
fio)
>         /*
>          * If current allocation needs SSR,
>          * it had better in-place writes for updated data.
>          */
> +       __folio_start_writeback(folio, folio_test_dirty(folio));
> +       smp_mb();       /* pairs with smp_mb__after_atomic() in DIO */
>         if (ipu_force ||
>                 (__is_valid_data_blkaddr(fio->old_blkaddr) &&
>                                         need_inplace_update(fio))) {
> -               __folio_start_writeback(folio, folio_test_dirty(folio));
>                 f2fs_put_dnode(&dn);
>                 if (fio->need_lock =3D=3D LOCK_REQ)
>                         f2fs_unlock_op(fio->sbi, &lc);
>                 err =3D f2fs_inplace_write_data(fio);
>                 if (err)
>                         folio_end_writeback(folio);
>                 else
>                         set_inode_flag(inode, FI_UPDATE_WRITE);
>                 trace_f2fs_do_write_data_page(folio, IPU);
>                 return err;
>         }
>
>         if (fio->need_lock =3D=3D LOCK_RETRY) {
>                 if (!f2fs_trylock_op(fio->sbi, &lc)) {
>                         err =3D -EAGAIN;
> +                       folio_end_writeback(folio);
>                         goto out_writepage;
>                 }
>                 fio->need_lock =3D LOCK_REQ;
>         }
>
>         err =3D f2fs_get_node_info(fio->sbi, dn.nid, &ni, false);
> -       if (err)
> +       if (err) {
> +               folio_end_writeback(folio);
>                 goto out_writepage;
> +       }
>
>         fio->version =3D ni.version;
>
> -       __folio_start_writeback(folio, folio_test_dirty(folio));
>         if (f2fs_folio_has_ffs(folio)) {
>                 ffs =3D (struct f2fs_folio_state *)folio->private;
>                 atomic_inc(&ffs->write_blocks_pending);
>
> Not sure whether moving __folio_start_writeback() earlier is the best way=
 to
> fix this; open to other suggestions.
