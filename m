Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819510;
	b=jMnhj56+rSCX3uRoEy8pwC/qi2HbD0nm6Pm062JuFC/ptzuzJ/FqYS26d3nkxxAxXc09
	 UrMrUrwqVgsREURJZUpMYfiGFq840TFvZv0PAvKyvNfx3uSD3RebhHgtnH2vvFLzmcOL5
	 U/JN7vCGw9SNRrNw+NTTcDfR5P+m95ARDsWLa6MLWEngd7i7t9yPUoW31vSVr0jLA7ykA
	 YWWaXe5tHYE0N46YIGA3KiCwmlCIMzx2QjISMup849rli4HoLLuh0G93jaZ2zyX66rSo9
	 qtRkwzAoiO/XLNBEQD1b7ii4mMgWAlidudpVN/dISvrQupkw4HuoKOCs76WSPZV6pbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819510;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=rfVs0CIYWjaqxtbqgi3l5X/BxLRWEp6ASVbOiDjEOaI=;
	b=qCPG4pKUV95BmZ2RVHCpFhlzuGzul83HWKiaqnHM1gtw4/FBI51hojPB58qKMaeGdoPa
	 7t8l+6FaZD25RnylkIIMpBJ0wecWAt9J9iVkxVR4FhqKwgd4jTjVp4qjO47A9EZfi/Dqd
	 Z3xzefW1rI4XA3qsMEF2IgpfaGwiIpYHF/PDsEKTV7MXrBPRzJecrLfo7oQ2mz+w4n0fp
	 5ZpthWWXLwhZOb47FarIAXO+Npsqpe7eIjNntJI6wnuWbmq9Rs6ai34MbePzX1x+5oLJL
	 F0vnhrA7aJ7UOU+xy1ssYzQJIGJS8g15ut6Cf6lwiXuqP91qaxLmKfkYqFkXQTrH0QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TCP6iUak;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D244606A339
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 12:31:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TCP6iUak
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B49751F00A04;
	Wed,  9 Dec 2026 12:31:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796819510;
	bh=rfVs0CIYWjaqxtbqgi3l5X/BxLRWEp6ASVbOiDjEOaI=;
	h=Date:Cc:Subject:To:References:From:In-Reply-To;
	b=TCP6iUakd6njBKAQPocQ7XbWw2DysVIG5C7wxqqQA30HvQJ3uIkcuPDcAmLK/4AHU
	 uUqml29QPfULIcAaBSy2mlqwKz2N1/SpcodjH8dIrJUzXM55mg6DVDliUZklkqEJRO
	 mxqMEowQ5onTmaN6GGEvqJVWrLD7WHngM+ZG6STMVnabbfWgMxOzYAk90vAvC/2UFq
	 IdOvhAMxX2jDUCFvEckqHxI6xuWrqT+xGtAL2GrdK6kc+NRv13bgNxgOWi9XHkA8+a
	 1TBb1Z+HdZ4uwZMulRbwr5mjjKCWygj8pKlz0rx6xz6eJMcs+edj8/bDjn2jcBj2kE
	 1VBZKpHrn69Bg==
Message-ID: <f4806893-383d-4a6c-8ade-3b79d1d3cf84@kernel.org>
Date: Wed, 9 Dec 2026 20:31:47 +0800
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
Cc: chao@kernel.org, linux-kernel@vger.kernel.org, daehojeong@google.com,
 linux-f2fs-devel@lists.sourceforge.net
Subject: Re: [f2fs-dev] [PATCH v2 4/4] f2fs: require write permission for
 F2FS_IOC_IO_PRIO
To: Jaegeuk Kim <jaegeuk@kernel.org>, Hungyu Lin <dennylin0707@gmail.com>
References: <20261112214303.16198-1-dennylin0707@gmail.com>
 <20261112214303.16198-5-dennylin0707@gmail.com> <axc0QiaISmHobyh2@google.com>
Content-Language: en-US
From: Chao Yu <chao@kernel.org>
In-Reply-To: <axc0QiaISmHobyh2@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/8/26 06:33, Jaegeuk Kim wrote:
> On 11/12, Hungyu Lin wrote:
>> F2FS_IOC_IO_PRIO does not check who the caller is, so any user who can
>> open a file, even read-only, can set its write I/O priority hint.
>>
>> Require write permission on the inode.
> 
> This hinting doesn't require write permission?

Is it better to check ownership like fcntl(F_SET_RW_HINT) do?

Thanks,

> 
>>
>> Fixes: 5f95c1812a65 ("f2fs: add ioctl to get IO priority hint")
>> Suggested-by: Chao Yu <chao@kernel.org>
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
>> ---
>>  fs/f2fs/file.c | 3 +++
>>  1 file changed, 3 insertions(+)
>>
>> diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
>> index 9d09ce597f72..e25c7166c367 100644
>> --- a/fs/f2fs/file.c
>> +++ b/fs/f2fs/file.c
>> @@ -3985,6 +3985,9 @@ static int f2fs_ioc_io_prio(struct file *filp, unsigned long arg)
>>  	if (!S_ISREG(inode->i_mode) || level >= F2FS_IOPRIO_MAX)
>>  		return -EINVAL;
>>  
>> +	if (inode_permission(file_mnt_idmap(filp), inode, MAY_WRITE))
>> +		return -EACCES;
>> +
>>  	inode_lock(inode);
>>  	F2FS_I(inode)->ioprio_hint = level;
>>  	inode_unlock(inode);
>> -- 
>> 2.43.0
>>
>>
>>
>> _______________________________________________
>> Linux-f2fs-devel mailing list
>> Linux-f2fs-devel@lists.sourceforge.net
>> https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel

