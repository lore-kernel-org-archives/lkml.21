Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798829541;
	b=pkX/oKfTe/SpoNnO8+3BQ9OpeKTIrVMwR+yGqZC5vRV7nwGM4f6+6TZwWIG0phceqHBs
	 tOPbBPL7ePwi1xnBgUbgBu2H06ld/rUIWYIKVLiFeiiZGSNWK0otHyO3T09IoIyhnrqkx
	 9x0X3Z4mWjGyahjgNix/RmlomxVx6k52KezVVwZgXaGyA+0BoUu+9PMkXZV6zHA87WR9i
	 MaGrBD1GKIExPRVqPiDiRu+KvRyWwzIvYqbD8Dm/pBWXAW6hDuTfARGU7LOGnul2e32zD
	 yVqgW2EHYA9FJJ60JF423MtMRfbG22eHQhVaIu3Rx51sWGyruh+Yz1uZ2w65TxF5YtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798829541;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=OpG8LjHQUbVNS3z982XjvqzvmL5pjfN5t6raYB8ItnY=;
	b=GGKZ1zG0n1ml9O+nHht81aI2ydazYyZdWdmCcCDHu0qsCubV3TEmssOVtLBwwFLfSyk3
	 8cBmOzThDkzyX6ExrFWRLO5bYkRhfBV34hHd5wOjiz/3KP2X2tWhq9KMZcLHUCUBdMjO8
	 MulUNk0o5yWogX/tmZjbjfYckhptuM7lJ5Pyhctsc7hShpPymdIc0BaKlbvwcp07y2l7T
	 ujW0cfVWVspmv/xx/taEs290gTZz/w9HU+8JppFzijvotEia6e0byEioH8QKz11NJXDcS
	 6VAgNBL+2xorZ+Gycfw9goDe0Xwn9eljovsrajdaT0HWocwCyeDmi+VpPFPwtrI5aRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=XP5w43c0;
	arc=none smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F106B606A683
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 18:52:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F106B606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=XP5w43c0
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-92651848f35so58596296d6.0
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 10:52:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1798829540; x=1799434340; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OpG8LjHQUbVNS3z982XjvqzvmL5pjfN5t6raYB8ItnY=;
        b=XP5w43c0OMorI36uiJMiN6LB+hCIT2FFdiVElV1l8AN0WOz7NG1gn1BEFe/I9C/zbx
         esE6VY6CLcYFvHe886SL0MYOTnopmhR9W4+GtoCiqAf0neblhgZSePzSYTuYwWL5LQlL
         mRmkW1xIa8clqyG8DBSMgfXTBsayAuRIIv/VduQl6F+I+gOMWFzXM/VklsX+BgX5OjCh
         3QeKq3PDnRu/stknaGo/F6QPyV/ViYzsjUQEsJQnvFUG8HgygrFZpudtRN6PGuY2u/YV
         87QQwYjoKTBAj25uKQvbiUFgjHoC9A56440XVTtpa1B0PPFoaC4JmKw3n2MdJJuHkaZK
         JNxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798829540; x=1799434340;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OpG8LjHQUbVNS3z982XjvqzvmL5pjfN5t6raYB8ItnY=;
        b=iCTJe5StY0XEm+nJeEuvduhAj9nvq1OeV9U1hujkTZLh9Tji+ZijYZK6z/wIXRZX6A
         8WB6nRImo+KzNK+ggQ+gOZke6TTXcCkkV0dRu/4gjRVQ4UiD5MYiOw6VVHgm/m1Szdra
         bKeb+zzWI2JgYdZ24lXE818SLdSO9AF0yK9oAQQt+hhuAyBwPNkvnljeHSPIpoza9w5D
         iaXKpONAqTaktxPxv9aUq4RyuPV+eeveDpDyXuFI5eZAb3yJQvuVA2L31SE+AtoRIR19
         6tegBdblcOAbyqOJn0xhvujsa8rFFmKPlgwEoJOU3REAOCDvza/lxAQ4zoOFwxkkXM+6
         vLFg==
X-Forwarded-Encrypted: i=1; AL+hErHb2+c22kliZEru3BVly+LWCo1mOL2kNU3ZHTbzSFEooGqZSo8scpUXdD2mz2YUrpI+u8H0G5x1C8VkTAI=@vger.kernel.org
X-Gm-Message-State: AB4q+uExRQ/e7DY8iGCqb9QsE6OHapFYsau3YNRZ4OZWt7yrPjZkeRvm
	Cc5fZrVGIDa7cU8PHK28QNFX2JDOLneWtsrTafchYKU/H4QWhdBRD34LeRj4XjjYCA==
X-Gm-Gg: AZFdTZfjhWBYp1rV4hIR5yeognHqas1NiPonj5N6Et3NGbL7fiJRTzjMCFIbk6Jx7fQ
	R3bpe2XzxTQHqsFxx8hUw1KH5mBNXFGphsS9BXBVXU2NDoNM+4KoybPu3J6oKnWmucdsG23HwIH
	6axoN73jstEZ5HkFHxZJqYK+BZoW2PVLCkuVHSbLbQRL5hotkvFBVL21xtOAgPWlrrkgI/stbRj
	aChZTZbTdLh865YRFRZCsfUBaB42CWCDZsnVyoNqsOPYtbNDB96Pq+6CVjmQeAULzM2W2KTQ268
	f0Hw8u8GsnvKq4/wLVuIuSsumybJwSn28QVVXoCqvO1qK60hTG7a6f/wgxZcuoA6ojglVtB5GMI
	o/YP0SKBkYwO3CQiN1ZynR7g29xZ99yuBycPzCXAWgTbu5leH+DA0xUkpwBL41XFGMy2H9dlFK6
	oMnPHsahK2lECd4VXmkUZDHYutH6ajrFkfWhqNZ7ZiiwvJR365nrYQL6AZ0hGeF3qQnWq67eVAR
	6unkU8wOK4uwqWY4t2eWzBMc9v6h2a5GhXXOVyL4piywVKgKHxOfzV4b6bBphH46QhSuXZzu/rv
	dENnJZ9oHPDFfC0xrrxsxxLLmPJ72fle0iBp12uOTNkl5jU9EQ==
X-Received: by 2002:a05:6214:d8d:b0:926:5925:4a88 with SMTP id 6a1803df08f44-92659254ae9mr607966716d6.39.1798829539757;
        Fri, 01 Jan 2027 10:52:19 -0800 (PST)
Received: from rowland.harvard.edu ([2601:19b:d00:161a::83b6])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9248fb96536sm300058676d6.4.2027.01.01.10.52.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 10:52:19 -0800 (PST)
Date: Fri, 1 Jan 2027 13:52:16 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
Cc: gregkh@linuxfoundation.org, linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] USB: core: add smp_mb__after_atomic() in
 usb_hcd_submit_urb()
Message-ID: <aca14c4b-de69-4c21-8452-a45bb6728041@rowland.harvard.edu>
References: <179881814723.715276.8723031187317976496@otcaix.iscas.ac.cn>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179881814723.715276.8723031187317976496@otcaix.iscas.ac.cn>

On Fri, Jan 01, 2027 at 11:42:27PM +0800, Yang Wang wrote:
> usb_hcd_submit_urb() increments urb->use_count with a relaxed
> atomic_inc() and omits smp_mb__after_atomic() before
> usb_hcd_link_urb_to_ep() checks atomic_read(&urb->reject) under
> spin_lock(&hcd_urb_list_lock). On ARM64 and RISC-V with queued
> spinlocks, spin_lock() is acquire-only, so the increment of
> urb->use_count can reorder past the load of urb->reject. Root-hub
> submissions and zero-length/PIO transfers also skip map_urb_for_dma().

That last sentence has no connection with the patch, as far as I can 
tell.  The part about spin_lock(&hcd_urb_list_lock) also is unnecessary 
detail.  You can just say that there are no full barriers between the 
atomic_inc() and atomic_read(), so on ARM64 and RISC-V the increment can 
be reordered past the load.

> usb_poison_urb() and usb_kill_urb() both execute
> atomic_inc(&urb->reject); smp_mb__after_atomic();, unlink under the
> separate hcd_urb_unlink_lock, and check atomic_read(&urb->use_count) ==
> 0 on wait_event()'s fast path.

Again, why do you mention unlinking under hcd_urb_unlink_lock?  How is 
that relevant to the patch?

>  Without the matching barrier after
> atomic_inc(&urb->use_count), either call can observe use_count == 0 and

What calls are you referring to?  Do you mean either routine (i.e., 
either usb_poison_urb() or usb_kill_urb())?

> return while the URB is still linked and active, breaking its
> idle-on-return contract and risking UAF.
> 
> Add smp_mb__after_atomic() immediately after atomic_inc(&urb->use_count)
> in usb_hcd_submit_urb(), matching the existing barriers on the submit
> error path, __usb_hcd_giveback_urb(), usb_kill_urb(), and
> usb_poison_urb().
> 
> Fixes: 9a9bf406df3c ("USB: separate out endpoint queue management and DMA mapping routines")
> Signed-off-by: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
> ---
> Verified against torvalds/linux 4282ca8931bb and checked under an
> AArch64 ordering model (before: submit sees reject==0 while poison/kill
> sees use_count==0; after: prevented). Not run on ARM64 or RISC-V USB
> hardware.
> diff --git a/drivers/usb/core/hcd.c b/drivers/usb/core/hcd.c
> index 7869403..445ba3f 100644
> --- a/drivers/usb/core/hcd.c
> +++ b/drivers/usb/core/hcd.c
> @@ -1523,6 +1523,8 @@ int usb_hcd_submit_urb (struct urb *urb, gfp_t mem_flags)
>  	 */
>  	usb_get_urb(urb);
>  	atomic_inc(&urb->use_count);
> +	/* Order use_count increment before reject check; pairs with usb_{kill,poison}_urb(). */

Please copy the style of the comments at the other places where 
smp_mb__after_atomic() is used.  And don't just write "reject check"; 
readers will have no idea which check that refers to.  Instead say 
something like "check of urb->reject in usb_hcd_link_urb_to_ep()".

> +	smp_mb__after_atomic();
>  	atomic_inc(&urb->dev->urbnum);
>  	usbmon_urb_submit(&hcd->self, urb);

Aside from the contents of the patch description and the comment, the 
patch is okay.

Alan Stern
