Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797818483;
	b=vQvNQ4wX2kNOFX1RJBoa0FhQPSAwR+3bnwTmVtaLRLT+GNqspnOTBAdkDZD2FxZBZo3C
	 uXD/h9L4ZMiACmsbHtjLJJ+1DwhJCCjbo6ZA37ZVm0KW5hQ7lzc+qKvLzAD3V3XdUcsZx
	 p0dumBXgqPU3x7z62NI3BEoQhtJuC4kbRwBrDRj2InpAcXn7Hu7sGMm65NE4bJ47jfvbT
	 sN3aA3XSAC7d2/abzzFektb4AjTI4tWsEDH+3S9kfJEvg7IYv0vPQo43NW808skNQIDT/
	 YI3dEiimuf2H8Yndo88HKGxcFSmFTlofPJVPMS24tJhddJHFc3f8Mrji1FHyGvTL59Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797818483;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=KmiQT8m0CNB9Yj6jUs++J6cyXlsmp6cQYeSa6qm5XM4=;
	b=fQDHWRc9RBrPtQRYOlguxrjmd4y8gVA3QV0CUAh3y11eA295dFx3Hdy3auF4zEdC//gN
	 PWtaIMsn/hFxbEwyUvtlJwsbEl7x28fwT8LkMJ51WaKBe51DbrU8C4yjg31c53yzvXtL2
	 cFhhC+DIHSpQsRRVeLME6k8NRx7ApSKljX0WUrpAZA0KmvxGQ6RF9nBg4C8OAjx76AiPt
	 TU/6YglToWAzS8tFIx7jyvvetIXlZcqRWfQIPw13+oual3d+0zvejNJLDJ4FYV5t4g0nh
	 gnf7udDrpnaiE9UrZsifPqQB5vBonK1DyZMeMtuOCyG7KRC5LxGkO14slE3qCYqbWqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=SI677DYm;
	arc=none smtp.remote-ip=115.124.30.98
Received: from out30-98.freemail.mail.aliyun.com (out30-98.freemail.mail.aliyun.com [115.124.30.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44E25606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 02:01:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44E25606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=SI677DYm
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797818480; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=KmiQT8m0CNB9Yj6jUs++J6cyXlsmp6cQYeSa6qm5XM4=;
	b=SI677DYm0N0WSqbntw0bSnc23DNLbEuySBJGk4VWIYUFALcmCtZxDbQqt+/ewRBsg49uRCbcOzmFqBGQ5Dt41OY//XrO/BHF7N3bcEEz0nfTeMW+4W4fr+TaQ77d4cM4AejdfkfS6scUaxQk+I224Om/PaheGA7WM6KJV6TQBHo=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R521e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045144198;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=6;SR=0;TI=SMTPD_---0XHjsMEm_1797818478;
Received: from 30.221.146.12(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XHjsMEm_1797818478 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 21 Dec 2026 10:01:19 +0800
Message-ID: <d96e283c-6bdd-4a77-b034-7e894cb77ee9@linux.alibaba.com>
Date: Mon, 21 Dec 2026 10:01:18 +0800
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
Subject: Re: [BUG] ocfs2: out-of-bounds read in ocfs2_dx_dir_lookup_rec()
To: =?UTF-8?B?6IOh54Sc?= <huk23@m.fudan.edu.cn>
Cc: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
 Heming Zhao <heming.zhao@suse.com>, ocfs2-devel@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <D269140E-1A6C-422A-B028-D44735895233@m.fudan.edu.cn>
 <4131da60-1997-4782-ab97-ab1423b4d31e@linux.alibaba.com>
 <2C8EBB8E-A36C-4C0D-9CDF-F469009D0D82@m.fudan.edu.cn>
From: Joseph Qi <joseph.qi@linux.alibaba.com>
In-Reply-To: <2C8EBB8E-A36C-4C0D-9CDF-F469009D0D82@m.fudan.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 12/19/26 11:41 PM, 胡焜 wrote:
> Hi Joseph,
> 
> Thanks for checking. You are right.
> 
> I re-checked the reproducer and confirmed that a corrupted on-disk image
> alone does not bypass ocfs2_validate_dx_root(). The crash only happened
> because our test config had CONFIG_BLK_DEV_WRITE_MOUNTED=y: after
> mount() succeeds, the reproducer opens /dev/loop0 O_RDWR and overwrites
> the dx_root block (block 30000) directly in the block device page cache
> before triggering lookup:
> 
>   /* executed after mount() */
>   loopfd = open("/dev/loop0", O_RDWR);
>   build_dx_page(page, 0xffff, 0); /* sets l_next_free_rec = 0xffff */
>   pwrite(loopfd, page, 4096, (off_t)30000 * 512);
>   open("./n6966319", O_RDONLY);
> 
> With CONFIG_BLK_DEV_WRITE_MOUNTED disabled so userspace cannot mutate a
> mounted block device underneath the filesystem, opening /dev/loop0
> O_RDWR fails with -EBUSY and the read-time validators reject the bad
> l_next_free_rec as expected.
> 

Writing to a mounted block device underneath the filesystem is unsafe by
design and explicitly unsupported. ocfs2 (like other filesystems) isn't
expected to defend against arbitrary page-cache mutation.

So this is not an ocfs2 bug.

Thanks,
Joseph
