Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796822393;
	b=SMx0td2mrHihL6HiXZAlqt+0La5zb8XTEGu99JUMJ7efOOgwkOaUDGqLp24y0NiYuY96
	 MXc8cUpwCCKtDx1IDqfOBTk/1dtuq/NBgxXYLsdTtWlUv6RqnV75lmbJIe4/eU7yvTL33
	 6sIxxVp4mMYYlhYhGKE4p0mDIl9DzTmjqgpx+MUxgsmC/c4KqLHobrwBHocsO9UqaiBTu
	 /+5i05mv77xXnxhZovH6ck3VPdGBM4fOSl9ZkQecQFhZOpxF8PMvErViuUIyaBAm5yQNm
	 GyR7HjjakJQ7k0/9AWiTHu4yzl8YdClAiJH7ApAkd5QzO1b++vZOo7PiIemdIsaS8UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822393;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=6jPMmG3RCQ5XP+74VWlEpX+tuaG67C5qk0qDVIlTfYE=;
	b=UKb503nmlurDRJHdXIOvQVTmoaGsybsVLQLuYkYfI8/nuW/Lv8M5DgKDZfJ/QqaFxTC/
	 P5simT4vjd0RM0vXLlixN8G8VB1kk+w6sn8xa0y67n2gZja1wVaIFYG8qImqmZDdCAWY2
	 gMMNMYN3aXPVjduQd6rva9eftS2wNgMDOfWMYbFdSHn33U7Z84bufu9r30Ow27e9kkb+G
	 waYY2I7y+oOmsd7iUyk8YuHyTCGIoGj5DfoQMf9EiBSWY7S02XDS0R2lzZUFDlE72AOnp
	 jqse8krui9JKGYy6MMR5Z+mdmiJyqk29BrrxESexmxMtv2+4q88NKZqrx55bxgx5hkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="N/0kYucy";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F06E1606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 13:19:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F06E1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=N/0kYucy
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 2C86E1476;
	Wed,  9 Dec 2026 05:19:48 -0800 (PST)
Received: from [10.211.55.3] (unknown [10.57.80.61])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 514E43F632;
	Wed,  9 Dec 2026 05:19:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796822390; bh=J1MH+hQhCNM5s8vF1QgKH9dTbBsZg6Rb2Dm4baJ8XBs=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=N/0kYucy1PjEBGZoN5sSTzlWke9Uteqmm8veZ59sK1Mm1o7ZHdxzIpvZ73d+vjL/H
	 WFh+YKDZZ1/Un8AttmRM4BvcAoxVqb92klFBbigCKsDpNSTZl3KX66pw4cXMhGith9
	 vBS87GFy76lDPsdValxGpH3lNdxzY9ovtbueYnrk=
Message-ID: <3f773a40-6915-4868-97a0-eeb47feaa86b@arm.com>
Date: Wed, 9 Dec 2026 13:19:47 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Thunderbird Daily
Subject: Re: [PATCH v2] arm_mpam: make the mon_sel_lock guard return -EIO
To: Ping Li <leeonion.muyu@gmail.com>, james.morse@arm.com
Cc: reinette.chatre@intel.com, fenghuay@nvidia.com,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
References: <20261209124943.2539948-1-leeonion.muyu@gmail.com>
Content-Language: en-US
From: Ben Horgan <ben.horgan@arm.com>
In-Reply-To: <20261209124943.2539948-1-leeonion.muyu@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Ping,

On 09/12/2026 12:49, Ping Li wrote:
> The mon_sel_lock guard class reports -EBUSY when the lock cannot be taken,
> but every other failure path of mpam_mon_sel_lock() returns -EIO.
> 
> Encode the error with ERR_PTR(-EIO) in the guard class, so that
> ACQUIRE_ERR() reports -EIO as well. The cleanup must not unlock an error
> pointer, so it now uses IS_ERR_OR_NULL().
> 
> Suggested-by: Ben Horgan <ben.horgan@arm.com>
> Suggested-by: Reinette Chatre <reinette.chatre@intel.com>

You don't need a Suggested-by tag just for Reinette's review comment.

> Signed-off-by: Ping Li <leeonion.muyu@gmail.com>

Reviewed-by: Ben Horgan <ben.horgan@arm.com>

Thanks for fixing up my mess.

Ben

> ---
> 
> Changes in v2:
> - Use !IS_ERR_OR_NULL() in the cleanup condition (suggested by Reinette
>   Chatre).
> - Drop the Fixes tag and the resctrl user-visible effect from the commit
>   message: the ACQUIRE() sites do not return to resctrl, so this is an
>   internal consistency change.
>  drivers/resctrl/mpam_internal.h | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/resctrl/mpam_internal.h b/drivers/resctrl/mpam_internal.h
> index 1f86cc158100..b31a5b26e483 100644
> --- a/drivers/resctrl/mpam_internal.h
> +++ b/drivers/resctrl/mpam_internal.h
> @@ -204,8 +204,8 @@ static inline int mpam_mon_sel_lock_init(struct device *dev,
>  }
>  
>  DEFINE_CLASS(mon_sel_lock, struct mpam_msc *,
> -	     if (_T) mpam_mon_sel_unlock(_T),
> -	     mpam_mon_sel_lock(msc) ? msc : NULL, struct mpam_msc *msc);
> +	     if (!IS_ERR_OR_NULL(_T)) mpam_mon_sel_unlock(_T),
> +	     mpam_mon_sel_lock(msc) ? msc : ERR_PTR(-EIO), struct mpam_msc *msc);
>  DEFINE_CLASS_IS_COND_GUARD(mon_sel_lock);
>  
>  /* Bits for mpam features bitmaps */
> 
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364

