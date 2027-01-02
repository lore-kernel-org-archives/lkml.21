Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798895303;
	b=fL3anPhGl0bjIbZVzRB3iZ2bkLDaMuGZSuAYz+JO/z7rUFsIG0/w8CKHqnOsR6HH8+TA
	 yKnjzybdbF1Gy9oOyYTfTHDZG7dmTPJsyEG1DM9EmUrnNsaPuspEZutVFnRjfIY0gcplg
	 bLHpFO/MbV26OgVYpZCy0dwiNeeLUcQ4dVidPtIWp5ophsbgEyhpjHAgRfVez2buc32HY
	 lnlSdg+dcmPvGz5AjOLztypozMKXQ+joieWjOU31ei6fFnw52Bgm2lJLHfnSse8fn+VJ+
	 k7PsWHFCBWQTVh3ltUUUqGkoBb3pCxC8cGq3jUyv7KfDogU/xKgrhjAJac/cBm3HOzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798895303;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=edsxKhDlBTHDat25OtiA6McSqfPm5wtd6taZjMVQ2d8=;
	b=Sn8EK+qnf73yDWS5FRN3E2Zai490d/JIbkdm/iSz5EBcJfYN0YSL2rRTpmo5qAyqazrT
	 I/261BcwHWcCUydDixtDTqBz1OowTrQeZa3rsc3c6VX+iieCubS3dbascl3DN8BiFNO5I
	 ihYA6Oqi1YWPzncKePb8xI75iSCbVA0qo6KRGYAuw5zu8Om+8GJpGlarc03fW4vp2ScJq
	 z0H4kcHTQDx+26hkeUjkizkquvS+BcvV3mFaIdD6jgIkvWbSApeleKlkswIPTiNcJuESf
	 WUQ9WPCfMtf//WM9PMPdP+mNnOlXLq0jt1Y1IaxTZNtk6Js0vr/ALaAFHpZ7pkWdjeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=XIUTX+rC;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1456606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 13:08:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1456606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=XIUTX+rC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=edsxKhDlBTHDat25OtiA6McSqfPm5wtd6taZjMVQ2d8=;
	b=XIUTX+rCOkqejgKZkTnnDcsqQxiAupWak+lsmVPZX83nb2kUGV8gfZh/XzQL8j
	x8yqU+8k8h+tUaPh/5ABCoV8ID52XcuYJbj41rGq1tPSeAtQvVzb7HVG7tUG+ya+
	G0nvQNYAuIT8qk/wuFkSMNkLv/hCR1CfEctkbvvFBOFTM=
Received: from [IPV6:2409:8900:1fd7:d05e:9270:2749:f491:97da] (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgCnh02d9jhrn_tIPg--.2213S2;
	Sat, 02 Jan 2027 21:07:42 +0800 (CST)
Message-ID: <404299e7-cc41-477c-b5c2-dc119a9a4d15@163.com>
Date: Sat, 2 Jan 2027 21:07:40 +0800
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
Subject: Re: [PATCH] ntfs: do not lose the error of the base mft record
To: Richard Varone <rich.varone271@gmail.com>, linkinjeon@kernel.org,
 hyc.lee@gmail.com
Cc: liubaolin@kylinos.cn, ntfs@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20270102115031.3683119-1-rich.varone271@gmail.com>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20270102115031.3683119-1-rich.varone271@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PigvCgCnh02d9jhrn_tIPg--.2213S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7KF1ftFW3AF13JryfWw17Wrg_yoW8KF4kpr
	ZIkFsFkw4kK342k3s7Kw4jqa42gw48Gr47Xwn8GF1Ik3Z5Xr1FgrW0kr10grn29r93KrWF
	vr4UWry3A3yUZa7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U2zuZUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6h7NmGs49p7AbgAA30



在 2027/1/2 19:50, Richard Varone 写道:
> fsync() of a file that has extent mft records can return success although
> the disk refused the base mft record of the file.
> 
> __ntfs_write_inode() writes the base record and keeps the error in err.
> The loop that then looks up where the extent records are on disk assigns
> to the same variable, and a lookup that succeeds sets it to 0. The caller
> takes the record as written.
> 
> Use a separate variable in the loop.
> 
> In a test the disk refused the base record of a file with 18 extent
> records. fsync() returned success and the old date was still on the disk.
> With this patch fsync() returns the error, as it already did for a file
> without extent records.
> 
> An AI assistant (Claude) found this by reading the code, and wrote the
> patch, the test and this text.
> 
> Fixes: af0db57d4293 ("ntfs: update inode operations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Richard Varone <rich.varone271@gmail.com>
> ---
> Released kernels have this bug, too, and the patch can be taken alone. So
> it is not in my series "ntfs: lose fewer old files if the power fails
> while a folder grows". I can send the test script if you want it.
> 
>   fs/ntfs/inode.c | 8 +++++---
>   1 file changed, 5 insertions(+), 3 deletions(-)
> 
> diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
> index 86c0dc22b70e..3a682be7b5d3 100644
> --- a/fs/ntfs/inode.c
> +++ b/fs/ntfs/inode.c
> @@ -3099,9 +3099,11 @@ int __ntfs_write_inode(struct inode *vi, int sync)
>   		int i;
>   
>   		for (i = 0; i < ni->nr_extents; i++) {
> -			err = ntfs_get_block_mft_record(mft_ni,
> -						   ni->ext.extent_ntfs_inos[i]);
> -			if (err) {
> +			struct ntfs_inode *tni = ni->ext.extent_ntfs_inos[i];
> +			int ret = ntfs_get_block_mft_record(mft_ni, tni);
> +
> +			if (ret) {
> +				err = ret;
>   				mutex_unlock(&ni->extent_lock);
>   				up_read(&mft_ni->runlist.lock);
>   				mutex_unlock(&ni->mrec_lock);
> 
> base-commit: 22555a08b7658197ef03882a1425aeb61142468b

Looks good to me, thanks.

Tested on ntfs-next 22555a08b765 with the device refusing the write of 
the base mft record of a file: for a file with extent records fsync() 
now fails with -EIO, where it returned success before while the record 
on disk kept its old times; a file without extent records already failed 
with -EIO.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Tested-by: Baolin Liu <liubaolin@kylinos.cn>

