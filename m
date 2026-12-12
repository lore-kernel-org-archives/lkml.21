Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797062613;
	b=5QMJTelJQgWJup2xY+5N4nzTFkdJE05QNm3stVb4QBrUCgfdA6H5VTHidouAl8Fx8t8r
	 zo2uu2PANX5iUuluae8Pgw9nWUbEA4OC7gOln6y3S+IPUINGD9yZaGl8faZ0bnVzor3RO
	 dvVoXlqyibOfPXohwj1iBveeHcGe5ZVn4S8+nzGCQDM699yqfdS3WYarrMKrbC49BtNvD
	 vAMdvh/npRyr1T5ZGcVy7AkSFgXchhtLmhtrnrp6aFmAkdGuOX8NYIDqzdf5l9Vigo4/C
	 8swDwtiRiUZoipGYg9NA9hWUwFeQhbGcaG3Nzj/O+bYxVvgvQukeZF9tkxJkJFCRxEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797062613;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=l1YanExJ2mr7QwFXLre7QrAv921bgtK03fk39fRJQak=;
	b=gYtLTjsBoK989CxzSteEjoVFJ50EZkAZF0XdZcOUrwcyiFab6u+HblMiFZk24CKrbY2S
	 rgY2Ve/+b4WfJQ5ynvU/zB/Tf24Znx8w3ITLb/3XdreMDACySsI/VvJ+IoLsUdEFI86ml
	 7jdwD5kVIUSc/UH99t2ZRV+MAw4qt7JFYAGEOcEqIFOoNL/bdNrfiperP/moTHWY7FEQW
	 l4b+rCB5zSie2+K7LrOU7PKw3CRyblMFIcaP8l+nkwNmlkQPmMrDdwdW7t8Sw2UNSrnC+
	 3GHsHCFjy/zChMs6vS9vB7h5AOAZU8eYV6JsD4x2AA6PROPZV3fAK3t7xEzZLeeA/ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SJHy4lQl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1860A606A327
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 08:03:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SJHy4lQl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C73681F01562;
	Sat, 12 Dec 2026 08:03:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797062612;
	bh=l1YanExJ2mr7QwFXLre7QrAv921bgtK03fk39fRJQak=;
	h=Date:Cc:Subject:To:References:From:In-Reply-To;
	b=SJHy4lQlQv8QVbqAHrm0ZD3mY8X4cBZYXcBYzeFEEJqRaFfymzYyL7a3uMlT4vTGb
	 I0CPBoL8mc/Rk12pgfs0KT8h6ARVKBS3BMnSER8zAFEY15J5HBhZjb8aYl+FdkDpRk
	 J9ikLe6uwS3vDsi8lPayVigT1dA1FX0lrsnQMliHgAodmxilDPophoyVl7Ryu85ccV
	 HFob72SW5idp1V57zqaoRk8ZAiG37+vnl9aayiFOwYoKoU4ONlBWLkox4PX2Psjhjv
	 SE2To5aSjILeOABlO0qXt8CWZqcef2XLnAkBQSqXvCLu2jcsRE9yzfIZUbtNnHY021
	 xZsZtfTIuVQ/Q==
Message-ID: <b03b9169-5768-4d06-bd0b-d20e61493fe6@kernel.org>
Date: Sat, 12 Dec 2026 16:03:30 +0800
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
Cc: chao@kernel.org, Jaegeuk Kim <jaegeuk@kernel.org>,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/2] f2fs: return an error when the entry to unlink is
 not found
To: Yifei Chu <yifeichu24@gmail.com>, linux-f2fs-devel@lists.sourceforge.net
References: <20261211124813.719943-1-yifeichu24@gmail.com>
 <20261211124813.719943-2-yifeichu24@gmail.com>
Content-Language: en-US
From: Chao Yu <chao@kernel.org>
In-Reply-To: <20261211124813.719943-2-yifeichu24@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 20:48, Yifei Chu wrote:
> f2fs_find_entry() can return NULL with a folio that is not an error
> pointer, and in that case @err is still the result of the previous
> f2fs_dquot_initialize() calls, so f2fs_unlink() returns 0 without having
> removed anything.
> 
> That 0 is indistinguishable from a successful removal for the caller.
> Through ->unlink() it is hard to reach, because the VFS looks the entry up
> first, but f2fs_symlink() calls the function directly and the rollback
> added by the next patch has to tell "the removal was performed" from
> "there was nothing to remove": return -ENOENT when the entry is not found.
> 
> This says nothing about whether an entry may be left behind; that is what
> the rollback path in f2fs_symlink() deals with.
> 
> Signed-off-by: Yifei Chu <yifeichu24@gmail.com>
> ---
>   fs/f2fs/namei.c | 8 ++++++--
>   1 file changed, 6 insertions(+), 2 deletions(-)
> 
> diff --git a/fs/f2fs/namei.c b/fs/f2fs/namei.c
> index cac03b8..4f93e1e 100644
> --- a/fs/f2fs/namei.c
> +++ b/fs/f2fs/namei.c
> @@ -582,8 +582,12 @@ static int f2fs_unlink(struct inode *dir, struct dentry *dentry)
>   
>   	de = f2fs_find_entry(dir, &dentry->d_name, &folio);
>   	if (!de) {
> -		if (IS_ERR(folio))
> -			err = PTR_ERR(folio);
> +		/*
> +		 * f2fs_symlink() uses this function to roll back a name it has
> +		 * just created, so a missing entry means the removal did not
> +		 * happen and must not be reported as success.
> +		 */
> +		err = IS_ERR(folio) ? PTR_ERR(folio) : -ENOENT;
>   		goto out;

It needs to rebase the patch to dev branch?

Can you explain more about why in error path of f2fs_symlink(), we will fail to
find symlink entry in __do_unlink()?

Thanks,

>   	}
>   

