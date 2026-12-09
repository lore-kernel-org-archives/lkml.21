Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796817905;
	b=pffjwmPgARhxMoUwxVLSpe1kPDebmC3xUyVJP9FQD+bkZVUeRhHfQG96IyU05cFKz5df
	 rd/g/AeRmZonKf25A361hSoG1jUKaFoceJZRyOqVmsw2Fia++O4gpRsvuCzPWKN/QkjVC
	 N2YpLPqJLov1BVAqAq+FyPOe7bVam++4sOUSEoPtF9TKx+XT16miEFBQwjHdu2fN5eEAh
	 7M7FxXjrokAioaiUya9oOv7U6kJv5+xWRLN0fFqyIw9NXD/wM5zpndGavfuJr02SJkFZx
	 HdfZoMH6eCYI7bowaExYPVCwEuW/kGthuwO7t/zz5XHrfE8I2qvuFgGCLRKOaVriVNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817905;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=XGkIfoUR1Tg1f2vhI9M5Sf935cZDgdD4KxxMO22bsN4=;
	b=Y+Q55DzGIAyb7MHMLWVkUqCpUTs8hChkg82V8t5mzeOuDsMSzGDsw9ZkUzJ8uaOqFaB2
	 0S0RKuila3aQrnUKadVkvPuX+WwyAUOFk/RWMzG4Yh4/WgMCeWLFzyBwJdfuzBpJidg8x
	 7bA0h1LC77YmUFgPwB92AjULdRKJ91IWcoVrlxhbsZPFDCyjldFMXXWzJ0pXnDLphHbKl
	 dXyw8BaHXltrF6qc/1h5Mofhqoz8ngXP4PLM1fTuEIvXjNjEUqr8X4oN9TJ/SrSmsSLfj
	 1gG9oDZVGjI/VpevibDc8Bt7G+mvCzgOzpt4ZnsVS5pX9eu/PsSm1dRw/jTIAun0DFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PogTXwH4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02779606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 12:05:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PogTXwH4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD6FF1F0092B;
	Wed,  9 Dec 2026 12:05:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796817904;
	bh=XGkIfoUR1Tg1f2vhI9M5Sf935cZDgdD4KxxMO22bsN4=;
	h=Date:Cc:Subject:To:References:From:In-Reply-To;
	b=PogTXwH4FlvDL0hS+Juw8o8lhXXG9EHe6sxWOawxQB9j33hfUKKCvD3GYzcqICVnw
	 4YNi1C9R6k+tVT+REzysdVmDf9bbCRJLPQLvMvA1fI6STtltZAkV+bNoZvAsxvtA4A
	 WDOWkUJ3X1uCpYet01iuaKmGkly3T4hbTApxIj5uZbDTN1XU1MZQpn6+gz+UdhFngL
	 xRDPmvvansKD8/mwk5JtEUUCt4Ricg/uvgkibpvLvqq7XPRAppyP0ckvN9GXQzdweo
	 fE/hNqbIF8rKNP0gOhe/WSHv7QkbaqlgNSKRX5Ks0WatuemtqdettaHYbYPfVcrKhF
	 CDqYrtr5VsdAQ==
Message-ID: <2c62efde-f872-49c9-a5b5-8d3107c75751@kernel.org>
Date: Wed, 9 Dec 2026 20:05:02 +0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: chao@kernel.org, linux-kernel@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net
Subject: Re: [PATCH] f2fs: don't read inode->i_ino after iput() in
 gc_data_segment()
To: shyckless@gmail.com, jaegeuk@kernel.org
References: <20261118-f2fs-gc-v1-1-297612253f6c@gmail.com>
Content-Language: en-US
From: Chao Yu <chao@kernel.org>
In-Reply-To: <20261118-f2fs-gc-v1-1-297612253f6c@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/18/26 20:53, Suyuan Wang via B4 Relay wrote:
> From: Suyuan Wang <stevewong@hust.edu.cn>
> 
> When gc_data_segment() finds an inode that has both the inline-data flag
> and a data block, it puts the inode before logging the error:
> 
> 	iput(inode);
> 	set_sbi_flag(sbi, SBI_NEED_FSCK);
> 	f2fs_err_ratelimited(sbi,
> 		"inode %llu has both inline_data flag and "
> 		"data block, nid=%u, ofs_in_node=%u",
> 		inode->i_ino, dni.nid, ofs_in_node);
> 
> At this point the inode has not been added to the GC inode list and
> i_gc_rwsem has not been taken, so nothing else is holding it. iput()
> may drop the last reference, so reading inode->i_ino for the message is
> a use-after-free.
> 
> Move the iput() below the error message so i_ino is read while the
> reference is still held.
> 
> Found with a static analysis tool and checked by hand.

The similar patch from Wentao Liang:

https://lore.kernel.org/linux-f2fs-devel/233616a7-798e-4229-97e4-0919cc61fc40@kernel.org
https://lore.kernel.org/linux-f2fs-devel/20261207071104.3790955-2-chao@kernel.org

Thanks,

> 
> Fixes: fc01008c92f4 ("f2fs: fix to do sanity check on F2FS_INLINE_DATA flag in inode during GC")
> Cc: stable@vger.kernel.org
> Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
> ---
> Compile tested only (x86_64, W=1 and sparse show no new warnings). The
> use-after-free is in the corrupted-inode error path and hasn't been
> reproduced at runtime.
> ---
>  fs/f2fs/gc.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/fs/f2fs/gc.c b/fs/f2fs/gc.c
> index 5b948c92f981..edbfb45f15fc 100644
> --- a/fs/f2fs/gc.c
> +++ b/fs/f2fs/gc.c
> @@ -1664,12 +1664,12 @@ static int gc_data_segment(struct f2fs_sb_info *sbi, struct f2fs_summary *sum,
>  			}
>  
>  			if (f2fs_has_inline_data(inode)) {
> -				iput(inode);
>  				set_sbi_flag(sbi, SBI_NEED_FSCK);
>  				f2fs_err_ratelimited(sbi,
>  					"inode %llu has both inline_data flag and "
>  					"data block, nid=%u, ofs_in_node=%u",
>  					inode->i_ino, dni.nid, ofs_in_node);
> +				iput(inode);
>  				continue;
>  			}
>  
> 
> 
> 
> 

