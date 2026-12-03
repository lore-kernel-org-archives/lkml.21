Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796321287;
	b=ZkQv2MveJXT0lwOpapJvzAsX7/PUjoG7Qsyjp97cBaOgU/P8en/GdBMf0GTM91DVGWwl
	 165mZHWX+Xm1VhJjPp8z7B9UTrVMNYa+i1cNaDcNFteF6wC1Y+YB5Y6tPFjEH8UGTqXjy
	 tcpCZ2oQOwZI7/V8Sm+Aj47WKfhytWoIIkj5xUTXPqSjjkqfNxdzcOu3QJsuqs/xxcZNN
	 pV0bqfM5wjg/8wc57BTe4A0TCbz+WnrTeX7bwj683hxD+NHJAp6BN5zXEa9Qsc3iM2TSU
	 9qdrVQYSM4tWEVkuyARqeo/BovXzu3mvGCuY4tW0AxOyMSW1Xsgwue67ChdMKOUfY8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796321287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=sF+XiSM+LaaI1xrwD9tLGbw/dDRU63W4uDwkGNuZcN4=;
	b=ydJM2SdwqJ+0Oaj2ovl6ABr4wl+GIvofImB85qtHUN+ied5qvKGiJRGF2OOqGSKZByxo
	 IY1JHwm/VYl1H+W/0CptYo3hiw/u2zQlMjHlX7c7YFd38zSo/rwZONaGXP/eSgnF7JSOu
	 JY21/0mMYHiWWVEyb+JDe0YMlftpvRnZ6DXqwtv0P3a5Ql76VlF5swEXD4MjiTx1DlssE
	 Uq67P2KuaOvyPndxJFYqekLkJHmSjguXZsjuL1Zh/eIAS5b/y3PE8boO2zYTh34Grs0kd
	 NugQpT/CKurfN9wUvKdV2Ige3UWZhqy78Om7/yXeqI+vx7ZCvvzTbFraYivnGaSpMEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Z/z4HOib";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58D9F606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 18:08:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58D9F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z/z4HOib
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f0426a65e0so1047405ad.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 10:08:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796321285; cv=none;
        d=google.com; s=arc-20260327;
        b=ovJhi2upWI+GEDAiY1q9C2zox3B3CpOT+gjXrpUqkCDtPDGUwhWTf8QXFuOZutNQeO
         +gySAH8S4S2hgiiQ3TOT40VKkTuHMbmq0wv0R8rtUmp46vYqlSXrHxdMBNS7KNIbg4wt
         G2v6LD02le/krkXqaR9nggRrOfbAFcHZXePNnT2sh4PuQ+FgWr1NgNVynqw/5Cs1z5MM
         Yav4ThR5bOmFET812VYvQkeTqF4cI4oiLC2ipUFxo8lRWoNl20yLQp9kWh7lOqr7k2mx
         mOTBIEtEiEKTEI5GWPvuqzn134JTmYSyFQZkRvd1eg7Q7Q6eVc4QE6eFTVir9zJs1cht
         3CiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=sF+XiSM+LaaI1xrwD9tLGbw/dDRU63W4uDwkGNuZcN4=;
        fh=CGfTAqRnL0lZnpQ2vb3Qv/zsjuk1FaS9ah80T+93daM=;
        b=oP97FQqvVRni5DsiH23l2Baos6d0dsmZADtXwqBRlM8qEqOCEKdmTTlyMgRS45Q/ZN
         nC5Pt8wzLGST2QD/H/9XAjSweQFuyi6FdWOvOMcEroVOTCc02wL04hCJ+0C7CtmcTuBd
         0+SakY5RFKH9gXyAxKZqi0CKuMuARsUL5jnURWX/nZdGsc9FAXALueUVjA/s0Kkn8UfH
         R3TDz5GN5w+PIm8LvW8gDmQOJm3gLZvRzsMjBGt2AJ+kn9v+fsjE59BIyK9AZ+SIX4vq
         5ObhjSFg9jD/rzxmebBMjEaWWsmOvUWJjMakfcrsI+M2Ad1Wm76D8TphpiGOJ0G5HcV8
         mLWQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796321285; x=1796926085; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sF+XiSM+LaaI1xrwD9tLGbw/dDRU63W4uDwkGNuZcN4=;
        b=Z/z4HOibyxV1q4eMcPv+XQH2NJT/p4bnjNCH0vctCWn0WX0P7JKLyd8T6UIF+/x/pG
         GiXR1/h8LpHnl/HCT2Na0n7j9GKS3GtzjBPZgG6AB9EwvEVpQmLKDiUMAVwTOb6W3h/V
         2I64b3YTevZVDy3jte7jwmAF0Uvlfaq97znN231iYyZGekLH+PvaFUid297UxUruHKFP
         tNXTxdpvgqE+2MJ1defEegSlLH76j54lDbKDCvj71ZMlatDU8RIvoG1WRYfZm0VPdJQa
         9EnRVv7Fx5hiAgCsJqetksKS3o0IMah/8fMKBPjVvYf7TehIPwSytMvTP/2IE93gpUJv
         M6Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796321285; x=1796926085;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sF+XiSM+LaaI1xrwD9tLGbw/dDRU63W4uDwkGNuZcN4=;
        b=si9A0Xnnz9qr3g1IsrVs0zWWqUVi8tg2XFyxOKZEl1M/V5G13ubqbxgKSNZjrBZJZH
         O/S16yRoNYie62OCzBP2EZGuuyI3LKfunSg3RrvxpOJ5CdxlJJ3uXKUXxcQ3QZOXoNj5
         KOW445xImkbYE2C/G+Bbp/u2sIQbXqJObinr7oVgAVW0PAv6W0lDFVkfcvYx/Zw1rw3l
         Op4on0+4F/+nGuSIipzu2BMQiBPe0y6q00nD9wnx9DZlM+7B26V7UoGhO333MmJPaK0c
         fuB16LL7CBrgvaZirQyzkV0WdNN8wVPkTFnIuZnPDWSSJFuFKjoNuO4+0SEJVVM2rO9A
         oyGw==
X-Forwarded-Encrypted: i=1; AL+hErFMAT8BaXmR/oPRH+iqpTarT6lUEjQvymEs5ayCbMi6TTlYxMwfz4K0tnbGYJZ/QAOAef814qD4VAueLB8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8itKxUvOmlj+UJbhRjiZj/kLa3NA3de8xFhFFJjs+yCTJsSddS
	vR3H68m0SLAIFf33600RJnR0M57oyiIAuF44696Ui0nsndsaV7RETcmlS9FoegmKPklvOiB9rnL
	Ihsmmhkfr2NLWrN1HnUu1QrX+rllX8Qs=
X-Gm-Gg: AZFdTZetOMKFT35rEbptB81m7GoWPJOHgyMnHlKozpM9KhvrYP8BwA4d4oUNp+dk4XH
	zqZuCXdNmgr83vSBY65Sm9K6CsX2XweeCuM1PKV1roodhZi3i0Dk4apyrHhxLwp83h1lP1gxz6E
	L9TxWyF674o6JLXtJksAgwF9/r9Hoyt0lWtfzqMQi7zmZ/Lm5R4+csl246tiKgC5uRyY+RYGFpV
	sPXOz61YbXuSmlPGAIgj2PuGG923uC8/Y6IKte4o+vyQiBTU2H/nRuCBDn0QFgHqEcBRVOCJUc1
	CYb45CtXDzG2RpCeita2bzp9mnWmh2XXzTzqV+rX9Uv9gBBJIl3ZBZaK2bPHcxHJNkVpBvJkjBX
	NbPZ7bcffTFRFex5ch5+/GsUl/MmnaU6klIArct0+Fy48j3tN/k2/Xhd9GP0rU67sYTyx9mz93R
	BI+EnjQA+VEnc83BpypSvK0Ig=
X-Received: by 2002:a17:903:acb:b0:2f0:25ea:8fb7 with SMTP id
 d9443c01a7336-2f03f0c19f1mr431908685ad.3.1796321285491; Thu, 03 Dec 2026
 10:08:05 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201110842.1825797-7-chao@kernel.org> <20261201110842.1825797-11-chao@kernel.org>
In-Reply-To: <20261201110842.1825797-11-chao@kernel.org>
From: Daeho Jeong <daeho43@gmail.com>
Date: Thu, 3 Dec 2026 10:07:50 -0800
X-Gm-Features: Aa3M54o7xY4K4Nky_x-88ZolHBPMvMYP235po6eOCRs60zlrW_D21RfywqdxGt0
Message-ID: <CACOAw_y0dgnQNowTXcGCwbiYTdzgV8utuXoXGQH_9-zLNrHuXg@mail.gmail.com>
Subject: Re: [f2fs-dev] [PATCH 5/6] f2fs: atomic: fix to avoid preallocating
 blocks in original inode for atomic file
To: Chao Yu <chao@kernel.org>
Cc: jaegeuk@kernel.org, Daeho Jeong <daehojeong@google.com>, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 3:10=E2=80=AFAM Chao Yu via Linux-f2fs-devel
<linux-f2fs-devel@lists.sourceforge.net> wrote:
>
> From: Chao Yu <chao@kernel.org>
>
> f2fs_file_write_iter() preallocates blocks in the original inode via
> f2fs_preallocate_blocks(), and calls f2fs_truncate() to free blocks beyon=
d
> i_size if the write fails or is short. However, blocks of an atomic write
> are reserved in the COW inode in ->write_begin(), so preallocating blocks
> in the original inode is useless, and causes two bugs:
>
> 1. In atomic replace mode, i_size of the original inode is reset to zero,
>    so f2fs_truncate() after a failed write frees committed data, even w/
>    commit "f2fs: atomic: fix to keep committed data of atomic file in
>    f2fs_write_failed()", e.g. w/ 4KB blocks:
>
>    write 512KB, fsync                     committed blocks 0..127
>    f2fs_ioc_start_atomic_write(truncate=3Dtrue)
>     original_i_size =3D 512KB, i_size =3D 0
>    pwrite(0, 100000)                      written to COW inode
>    pwrite(600000, 8192)
>     f2fs_file_write_iter
>      f2fs_preallocate_blocks              preallocated > 0
>      f2fs_buffered_write_iter
>       f2fs_write_begin                    -ENOMEM (FAULT_PAGE_GET)
>        f2fs_write_failed                  keeps committed data
>      f2fs_truncate(inode)
>       f2fs_truncate_blocks(inode, 100000) frees committed blocks 25..127
>    f2fs_ioc_abort_atomic_write
>     i_size =3D original_i_size (512KB)
>
>    After the abort, 103 of 128 blocks of the original file are zeroes.
>
> 2. In non-replace mode, blocks preallocated by a write beyond EOF are lef=
t
>    in the original inode after the atomic write is aborted:
>
>    write 64KB, fsync
>    ioctl(F2FS_IOC_START_ATOMIC_WRITE)
>    pwrite(65536, 32768)
>    ioctl(F2FS_IOC_ABORT_ATOMIC_WRITE)
>
>    st_blocks of the file grows from 128 to 192, w/ 4KB or 16KB blocks.
>
> Fix it by skipping f2fs_preallocate_blocks() for atomic files, then the
> original data is intact in 1., and st_blocks stays 128 in 2.
>
> Fixes: 3db1de0e582c ("f2fs: change the current atomic write way")
> Fixes: 41e8f85a75fc ("f2fs: introduce F2FS_IOC_START_ATOMIC_REPLACE")
> Cc: stable@vger.kernel.org
> Cc: Daeho Jeong <daehojeong@google.com>
> Signed-off-by: Chao Yu <chao@kernel.org>
> ---
>  fs/f2fs/file.c | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
> index 10c198117f57..5ad772a41f9b 100644
> --- a/fs/f2fs/file.c
> +++ b/fs/f2fs/file.c
> @@ -5747,6 +5747,10 @@ static int f2fs_preallocate_blocks(struct kiocb *i=
ocb, struct iov_iter *iter,
>         int flag;
>         int ret;
>
> +       /* atomic write reserves blocks in COW inode in ->write_begin() *=
/
> +       if (f2fs_is_atomic_file(inode))
> +               return 0;
> +
>         /* If it will be an out-of-place direct write, don't bother. */
>         if (dio && f2fs_lfs_mode(sbi))
>                 return 0;
> --
> 2.49.0
>
>

Reviewed-by: Daeho Jeong <daehojeong@google.com>

Thanks,

>
> _______________________________________________
> Linux-f2fs-devel mailing list
> Linux-f2fs-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
