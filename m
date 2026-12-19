Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797640520;
	b=M+EU0SzAzv/eR9Hw1loDupwkR58E0YI+VPmkkiZKN07es+NS1PzQEfvfPz3M/ALhcK5a
	 3/dE5MfTnuIUVX+nT9/ByztrDx21JtqNR1iTmbHYWNmyuuPDBr2RxFbBj3H5F+BI+7z/E
	 GhPNQgVYFDjSkAYF5UigiK8crg8XakJqY9jGW1d4C7eP8/XEIassKGFr2v/8ZhyI46Hc0
	 m2jljx7gUCnKPSrCP8wXeQwLGF4h7HnGZ680//Pxp1f47Yb+GdNIlgeue1/sV+VKOrm3F
	 JPcuE3BK2ylVfD08ZbKaQVrLSetBAjzRYlt2uAbgsNP60/xVdg8mFWwjKCoqjSp+D5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797640520;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=7tIgdAVcZokvkTnHG6/+QPY8+oWmX7el9DzRyJGT85A=;
	b=HO57pWfQvLCx93M/0LUoK6updjYp2EuaNUR4Vw8OEzbbHcQfBKEpWeONLRTpyhaOz+b5
	 yF1bSk/AxVju9IC4aFcLUeYjbW/kxU17Op+LXDIBRK2v5j0g+a2HalFDYLr4NWSGhnWJ4
	 oqeRrxTjzjImhaxJjeBeMQGaj2lJhxAVqHOh0AQ5unkH0Qx0qJL6JqURSTFbm37Uen2YH
	 B22aerkmNidTn4zGYe3c+nRGk88fK6vpB4T1b1smQpzlBH0H7poWUg/B510ARJw0L5Gb7
	 MNwyiLpChlgz0V+P6RCngZjN2RpCpOD0ZIsuso+PpwEEeDRDnxTE/5/JFW8UHla7mPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=PiohcDvL;
	arc=none smtp.remote-ip=115.124.30.99
Received: from out30-99.freemail.mail.aliyun.com (out30-99.freemail.mail.aliyun.com [115.124.30.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFE47606A32D
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 00:35:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFE47606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=PiohcDvL
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797640515; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=7tIgdAVcZokvkTnHG6/+QPY8+oWmX7el9DzRyJGT85A=;
	b=PiohcDvLIoiUUxD5LXwZzYjDAazL1zU8UwNsaOWYBMlt78+d4nYbwcqAS8VAsuzrdq8RalhfBqvIR09PuqLpTyPvXa0AvaHRxQlpEfnbbFxAZe8C/t21MbCA6ct0E07KX119la8RMkLuTRciFl1mA6uTXPUgvWa37fp++wBxIyc=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R521e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033071064103;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XHfV4MT_1797640514;
Received: from 30.180.33.101(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XHfV4MT_1797640514 cluster:ay36)
          by smtp.aliyun-inc.com;
          Sat, 19 Dec 2026 08:35:14 +0800
Message-ID: <474c083c-7c92-4f39-a941-5d487129b4c8@linux.alibaba.com>
Date: Sat, 19 Dec 2026 08:35:13 +0800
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
Subject: Re: [PATCH v8 00/12] Sashiko inspired OCFS2 fixes
To: Siddh Raman Pant <siddh.raman.pant@oracle.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
 Heming Zhao <heming.zhao@suse.com>, ocfs2-devel@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <cover.1797582668.git.siddh.raman.pant@oracle.com>
From: Joseph Qi <joseph.qi@linux.alibaba.com>
In-Reply-To: <cover.1797582668.git.siddh.raman.pant@oracle.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Andrew,

Could you please pick this series?
For patch 04/06/11, I've reviewed just now. And for others I've already
given my Reviewed-by against v6.

Thanks,
Joseph

On 12/18/26 4:32 PM, Siddh Raman Pant wrote:
> Initially had posted the last commit (== v1), but Sashiko review loop
> led to a rabbit hole with AI fun.
> 
> v7 -> v8 : Address Sashiko review for patch 04.
> v6 -> v7 : Addressed comments by Joseph on patches 04/06/11 and added Rbs.
>  
> Thanks,
> Siddh
> 
> Siddh Raman Pant (12):
>   ocfs2: reject local xattrs with both an empty name and an empty value
>   ocfs2: reject xattr names that overlap the header or entries
>   ocfs2: reject xattr bucket entries that overlap the header
>   ocfs2: check the layout of cached xattr blocks
>   ocfs2: check the space used by xattr values and value roots
>   ocfs2: validate the extent list in external xattr value roots
>   ocfs2: reject invalid short external xattr values
>   ocfs2: reject misaligned xattr name offsets
>   ocfs2: reject overlapping entries in xattr blocks
>   ocfs2: copy all xattr names and values when converting a block
>   ocfs2: exclude holes from the xattr bucket's name/value length
>   ocfs2: use the bucket accessor when restoring xattr search
> 
>  fs/ocfs2/xattr.c | 258 ++++++++++++++++++++++++++++++++++++-----------
>  1 file changed, 199 insertions(+), 59 deletions(-)
> 

