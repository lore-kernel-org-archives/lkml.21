Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.61
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798696831;
	b=1CR8dUMWhugbUvv/Dibn0kTYJrZPx/KQX5b/leYPtZDBILTMad71raFFrzIiZISvqlOF
	 yngoBMynqESpTDNda2b20RstplSLfNZE6PfGCeaLxSaVdOQdYuOMbWL3uA0j1e36EltZD
	 kHQTL2fQVGLWuRy+mgh4lxbudz2XyYP2rzVWw6IgektMxieOaxLI//0T0a1OH9nq880jd
	 QVeTuVj2BiP116Q5s63p2VeU2H7ljJXx5yZ/VsTZBERKxIHt/64WAtaG1CXS4O6unlmnT
	 kMTYpRLHmkdE7L3Yg+VAoK/0GIJ8STqalRRUVQr6JKITPo7YuP3iKM88xLyJQef634A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798696831;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Cc:Subject:To:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=InSpsmsOUcyfQ0a5vRy8jnY+o20C4/Y4S2ta59ATlN0=;
	b=BG5b8WDCc8DeoEepVkFcqqRmNtNdf5HM9pKyufMK0Hk3RpMFxk9vkw9UBJJocbYuouBG
	 2KHGpikuryghzMCPUuRtPVFi9uFDijQQ8vtLDG3IB6Hk61mxjDBdJVIsm64nSa5M3ZNsA
	 A8Er/uBRVWun/rbjKoIwvSEaxb5DAGx6WGqImhAod1tSGZxe8u2X8UrcQjqY+3Q4PD48x
	 0n70Gt6yAjU/F6+/FT2ripIFxKcnhqJgwzjPKc+mMXmIb9bGhoE2Zl3UqBZSPA4htkPqQ
	 XK1KQXR96ly1kyI+zMFYmyYQNOYruQDxc0AbJOaHujuHDKOpbmZ35xrSN8ajT2EfQxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LohgS3cq;
	arc=none smtp.remote-ip=91.218.175.61
Received: from out-61.mta0.migadu.com (out-61.mta0.migadu.com [91.218.175.61])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99558606A684
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 06:00:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99558606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LohgS3cq
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=dD79IJszIwplNlJBUfXjqeAXDf1hXBXYjSrpwjOJcf8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798696827; v=1; x=1799301627;
 b=LohgS3cq+kmQEUhoK8Pi70TumcwPwZpuNp21C3cRFqAVxC+JBqokSBGFXYoRsf4E6p/nG6E1
 TUEkkSCnRDTOxrMdY1rxqEoT1hJSVa1Zk0ghYgUyg79f/j1Hils4yuSiBgsQdLSnmc21yr4r5d6
 hssFQMxIPfmGEyEgNE+kxxfU=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 01876cb289700161;
	Thu, 31 Dec 2026 06:00:25 +0000
X-Mizu-Trace-ID: 01876cb289700161
X-Migadu-Flow: FLOW_OUT
Message-ID: <af1dd6cd-8233-4f39-b1c8-79bdfc442eb9@linux.dev>
Date: Thu, 31 Dec 2026 14:00:15 +0800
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
Cc: Theodore Ts'o <tytso@mit.edu>, Andreas Dilger <adilger.kernel@dilger.ca>,
 Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>,
 Ojaswin Mujoo <ojaswin@linux.ibm.com>, Eric Biggers <ebiggers@kernel.org>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Zhang Yi <yi.zhang@huawei.com>, fsverity@lists.linux.dev,
 linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ext4: don't enable verity on inodes using the buffered
 iomap path
To: sariorkunemin@gmail.com
References: <20261209-ext4-verity-iomap-v1-1-63635f0b4fbd@gmail.com>
Content-Language: en-US
From: Baokun Li <baokun.li@linux.dev>
In-Reply-To: <20261209-ext4-verity-iomap-v1-1-63635f0b4fbd@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 2026/12/9 05:16, Orkun Emin Sarı via B4 Relay wrote:
> From: Orkun Emin Sarı <sariorkunemin@gmail.com>
> 
> ext4_enable_buffered_iomap() skips inodes on file systems with the
> verity feature, but the feature can be set later with
> EXT4_IOC_SET_TUNE_SB_PARAM. Inodes already set up keep ext4_iomap_aops.
> FS_IOC_ENABLE_VERITY on such an inode then writes the Merkle tree with
> pagecache_write(), which calls ->write_begin. ext4_iomap_aops has none,
> so the kernel calls a NULL pointer.
> 
> Reject these inodes in ext4_begin_enable_verity().
> 
> Found with AI-assisted code review (Claude Code).
> 
> Fixes: bdcbb0f19e92 ("ext4: partially enable iomap for the buffered I/O path of regular files")
> Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>

Nice catch. Feel free to add:

Reviewed-by: Baokun Li <libaokun@linux.alibaba.com>

> ---
> Regression in v7.4-rc1 only. Needs the buffered_iomap mount option and
> CAP_SYS_ADMIN to set the verity feature at runtime. No reproducer was
> run; build-tested with LLVM=1 W=1 and FS_VERITY=y.
> ---
>  fs/ext4/verity.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/fs/ext4/verity.c b/fs/ext4/verity.c
> index 56fe3e5b33..645ff5a6a8 100644
> --- a/fs/ext4/verity.c
> +++ b/fs/ext4/verity.c
> @@ -83,6 +83,10 @@ static int ext4_begin_enable_verity(struct file *filp)
>  	if (IS_DAX(inode) || ext4_test_inode_flag(inode, EXT4_INODE_DAX))
>  		return -EINVAL;
>  
> +	/* pagecache_write() needs ->write_begin, which ext4_iomap_aops lacks */
> +	if (ext4_inode_buffered_iomap(inode))
> +		return -EOPNOTSUPP;
> +
>  	if (ext4_verity_in_progress(inode))
>  		return -EBUSY;
>  
> 
> ---
> base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> change-id: 20261208-ext4-verity-iomap-14aaf03b43da
> 
> Best regards,
> --  
> Orkun Emin Sarı <sariorkunemin@gmail.com>

