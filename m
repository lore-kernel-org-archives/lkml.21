Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.38
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798011588;
	b=h9gGS/gCQcY2r80kL4cNf8hjbYI5/oggssTpANb8T3Rz4Y0DE0lxpXq91lI68MNHWc7o
	 shfI6HzcW7pWGElTuj25orS9P3Gl2Ez45lTO1goK5G64VSx+oMfx/KUbZB6evL3j/EvHd
	 311xCk+65GiX0yVJe9VXSN7Eg2VwxVhUZfzT1XSSvIQIRf6tz16OuGXYoM9A/L426j9E8
	 ziGIyyOUVzXkP1xRAcNkjqjH6mMUNYq5/db38m7hm1uYzCZD4ckHEIFFqXgzOR+PaB7wa
	 t6cRVLVLX/ONqFgaT4z/zG6/ZYK4j7V7qo/m64tOtB4g2uoyBQTnpkKeJmu5OvIJwlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798011588;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=YQSD3wYQCp7IsBrNLE9S1LTGlJj01P29ucRalNtTu74=;
	b=tWJoIpoSqh0ooD/P5QKWb3RwimJjFsd5xtWVmiKHYQwuFwKRyloOMO6iG2C5OqIDTS3I
	 4IBByIER5qeDQyfD8r38K9nRHDqizf+9Ae8tcrd174jlMShjJUa4kqKnXd041gUdxMGeo
	 QrJ5rzHyndYi+FFMalYQiLY4508qTVtK5L6LaIZY73QxapDg/NEuIjJyZfcBk/80fbc8o
	 to9FolUPt5Cz3lkfVb+B/cZaNQxNB53ANCgENmdgNvKZmgk618taIQI6wnFvu/i90mRKE
	 rhN3m8E1B6E/SIF4E3su6efOh9/BPh2u5CNCRW01Sk6Rt2HFkWPLAt/h3RVNrDhse+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OtKHBKMM;
	arc=none smtp.remote-ip=95.215.58.38
Received: from mta1.migadu.com (out-38.mta1.migadu.com [95.215.58.38])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E54AE606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 07:39:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E54AE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OtKHBKMM
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=6m/iIu6KhxbUQSDNtz2wG/0akU4W29IEqpMjXBeJ44o=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798011585; v=1; x=1798616385;
 b=OtKHBKMM0T7E3i1M5L3g6tk+GYifoxQ0qxSamr1qy7taLVsNI0D6XG5bRgXRmjtEwKBRASGL
 n786qTZiwk+UpU9vUsjDL8kTWYiJqqSd5lo3UFpFDY43Z9Txp7qMZVHmGxjNiIoI1l5aMTgcd64
 IKSyn0GvnkJtdiayRRjB5svc=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id d67d1f6e6661a778;
	Wed, 23 Dec 2026 07:39:45 +0000
X-Mizu-Trace-ID: d67d1f6e6661a778
X-Migadu-Flow: FLOW_OUT
Date: Wed, 23 Dec 2026 15:39:33 +0800
From: "Xu Xin (vivo)" <xu.xin@linux.dev>
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: david@kernel.org, chengming.zhou@linux.dev, akpm@linux-foundation.org,
	shr@devkernel.io, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm/ksm: reject a zero or truncated advisor pages_to_scan
 bound
Message-ID: <ayt6tQmGufqOHFbX@dgvxl46587.localhost.localdomain>
References: <20261223071623.1954855-1-ruanjinjie@huawei.com>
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
In-Reply-To: <20261223071623.1954855-1-ruanjinjie@huawei.com>

On Wed, Dec 23, 2026 at 03:16:23PM +0800, Jinjie Ruan wrote:
> The scan time advisor only recalculates pages_to_scan at the end of a
> full scan. Once pages_to_scan is zero, ksmd scans no page and no full
> scan ends, so the advisor never runs again; with pages_to_scan_store()
> rejecting writes while an advisor is enabled, only switching advisor_mode
> to none recovers ksmd.
> 
> set_advisor_defaults() copies advisor_min_pages_to_scan into the unsigned
> int pages_to_scan when the advisor is enabled, and scan_time_advisor()
> caps the unsigned long pages by advisor_max_pages_to_scan before
> assigning pages to pages_to_scan. Both stores accept zero, or a bound
> that truncates to zero in that assignment. Reject them in both stores.
> 
> Fixes: 66790e9a735b ("mm/ksm: add sysfs knobs for advisor")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
> ---
>  mm/ksm.c | 13 +++++++++++++
>  1 file changed, 13 insertions(+)


Thanks for your work. Make sense to me.

But Just as David said:

"we're closed for everything except urgent stuff during the holiday season, please try
again next year after we had a decent break"
https://lore.kernel.org/all/78c81b25-b867-4825-babe-329090390415@kernel.org/

AFAIS, you can resend it in the middle of Jan next year, since it's not urgent.

and feel free to add my review tag

Acked-by: Xu Xin (vivo) <xu.xin@linux.dev>

> 
> diff --git a/mm/ksm.c b/mm/ksm.c
> index d24b129932bf..11c274aa79e4 100644
> --- a/mm/ksm.c
> +++ b/mm/ksm.c
> @@ -3965,6 +3965,13 @@ static ssize_t advisor_min_pages_to_scan_store(struct kobject *kobj,
>  	err = kstrtoul(buf, 10, &value);
>  	if (err)
>  		return -EINVAL;
> +	/*
> +	 * set_advisor_defaults() copies this bound into the unsigned int
> +	 * pages_to_scan, so a value that does not fit truncates; zero
> +	 * leaves ksmd unable to finish a scan and run the advisor again.
> +	 */
> +	if (!value || value != (unsigned int)value)
> +		return -EINVAL;
>  
>  	ksm_advisor_min_pages_to_scan = value;
>  	return count;
> @@ -3987,6 +3994,12 @@ static ssize_t advisor_max_pages_to_scan_store(struct kobject *kobj,
>  	err = kstrtoul(buf, 10, &value);
>  	if (err)
>  		return -EINVAL;
> +	/*
> +	 * Zero stops ksmd at the end of the next full scan; a larger
> +	 * bound than pages_to_scan can hold truncates when it caps pages.
> +	 */
> +	if (!value || value != (unsigned int)value)
> +		return -EINVAL;
>  
>  	ksm_advisor_max_pages_to_scan = value;
>  	return count;
> -- 
> 2.34.1
> 
