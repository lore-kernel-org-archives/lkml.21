Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798818600;
	b=Rlh3TjeFWGJmiDLKoc6mbbO8LyGFV8jxMy7HfoTyeDcizfMQ9gknEblCAxOB63LuPipU
	 SxVqdAl8V0QH0DXEvyKZJODt/7DHm0ZV9uXPHWdx4v90/AbUR0n6EUWcdQN4ndOYlRXBu
	 FYUz2g3iqBuddSpSoDgqx6ave39o7e7PB1sY9gpKNq89cjH8vtD+W6B/l/KuVz5uxJZbD
	 KHccTW/iTfgEUqN2iqiCRYmB+pipVa85vxkU/FQiVaXpIUULPVqCRdWaEjqvP1IET8wVp
	 yGEbPl8WODeljn6QJK6uy2Ox90sls7bkXq9zCsg/MxZ9q5gRHCi0U1FGGVEVDK3YmHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798818600;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=1c7AYTLop4HequyKP4lADGHWfN9CuD/Wg/YvLv5ANxM=;
	b=s24xfCxslLDsBc7WnqFf62c/5/+vXYUyXCfoPCAjXB7oV6IyFpYsHSZKTXsMxNEPxn5o
	 yZEAXzWrIk6PZYTvHFTK4pD1iYoSkDLV5Ie81tcUYN6sSsLR7aqQ6ls0QoJ+gu0KFz3Fl
	 c/JuU4+d96i0fzja+p1hn8G4iIEy8K0zmvkUnK3glyWwxurxKj6G1ODHc5xpAY6fj0Ryj
	 1pzSyoevy7Map/EYR7YjK2mWi0l2Xhp/8l1Sh6FmaWizFUQaoOxUeFNhQLde4BwHO41xl
	 9b9K0hOBxUc4fdqyqha7mlCYG8Qfbd3h6aHOfe6bTbienHa5u27qiGR+jChnPqC0MOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cuc.edu.cn;
	spf=pass smtp.mailfrom=cuc.edu.cn;
	dkim=pass header.d=cuc.edu.cn header.i=@cuc.edu.cn header.a=rsa-sha256 header.s=default header.b=Q3Whyy1A;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04F38606A683
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 15:49:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04F38606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cuc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cuc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cuc.edu.cn header.i=@cuc.edu.cn header.a=rsa-sha256 header.s=default header.b=Q3Whyy1A
Received: from zyh-syzfuzzing.b903.lab (unknown [36.112.162.225])
	by smtp.qiye.163.com (Hmail) with ESMTP id 72f56db45;
	Fri, 1 Jan 2027 23:49:53 +0800 (GMT+08:00)
From: Yihuai Zhang <ptilopsis@cuc.edu.cn>
To: Baolin Liu <liubaolin12138@163.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>
Cc: ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yihuai Zhang <ptilopsis@cuc.edu.cn>
Subject: Re: [PATCH] ntfs: fix recursive locking and self-deadlock in named stream paths
Date: Fri,  1 Jan 2027 15:49:53 +0000
Message-Id: <20270101154953.1074010-1-ptilopsis@cuc.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <f9410958-427f-4ca9-af61-90d31bc17f45@163.com>
References: <20270101123927.901984-1-ptilopsis@cuc.edu.cn> <f9410958-427f-4ca9-af61-90d31bc17f45@163.com>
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
X-HM-Tid: 0aa2d1f17b6803a2kunm36a6642eb4f1a
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaSB8ZVkwZHkxKQkMeTUMfGVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlITVVKSklVSk1JVUlJTllXWRYaDxIVHRRZQVlPS0hVSktISk
	5MSVVKS0tVSkJLS1kG
DKIM-Signature: a=rsa-sha256;
	b=Q3Whyy1AhJV7BeoAT8lZOgpKNnNSdBjCX/SLRPs++p1fwgf866i6Mz+SuMLbs6OGzpzuZ4XtNgRQ1JPvru+h1mm3/11k+3tlGCS4KwZbqki+4LQREGrKv3lknStV6y3kOsO/90DHaoG785c0Mnt/3NfW1GWv4LFHOZzW8b8MbkI=; s=default; c=relaxed/relaxed; d=cuc.edu.cn; v=1;
	bh=1c7AYTLop4HequyKP4lADGHWfN9CuD/Wg/YvLv5ANxM=;
	h=date:mime-version:subject:message-id:from;

On Fri, Jan 01, 2027 at 10:56:59PM +0800, Baolin Liu wrote:
> Hi Yihuai,
>     Both problems are already fixed on ntfs-next, by Namjae's "ntfs:
> lock named streams and base inodes in rename order" (8f2594c03330,
> merged today).  It takes the base's mrec_lock here instead of the
> inode lock, which removes the lockdep warning, and open("d/.:s",
> O_CREAT), open("d/..:s") and open(".:s") return -ENOENT at once on
> 8f2594c03330, so the self-deadlock is gone as well; I checked both,
> with no lockdep warning.  The patch therefore no longer applies on
> ntfs-next.
>     The -EINVAL for "." and ".." is still worth having:
> Windows refuses those two as stream bases as well, and today they fail
> with -ENOENT from the lookup, which reads as a missing file.  The
> check on the MFT reference is not needed,
> ntfs_stream_lookup_inode_by_name() already returns an error when the
> entry resolves to the directory itself.
>     Could you send the check in ntfs_stream_path_parse() on its own, as
> a separate patch?

Hi Baolin,

Thanks for testing against ntfs-next and pointing out commit
8f2594c03330 ("ntfs: lock named streams and base inodes in rename
order"). Glad to hear both the lockdep warning and the self-deadlock are
already resolved there.

Agreed on rejecting "." and ".." directly in ntfs_stream_path_parse()
with -EINVAL rather than failing later with -ENOENT. I will send that
check out separately based on ntfs-next.

Thanks,
Yihuai
