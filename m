Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797678855;
	b=WwYiSG9rIHHymzQI9kVMZF3gMgLoP5Gx5IRenXHdC+F13XBnLPh4V2MJbu7py/z1cs5c
	 yd+VIbTv4lb6JM/DIdoAUzMbVJVAVp4c+crgzSLMIasHoEfLdmGA+YkyVe9ZVxg6duioy
	 3SJ8tArhnkWcRyHsEy0jZ6zGq06rLUHfmhwRc9F3OV+DcgbNUSbPsWCqK2/0IG5Ef0ifZ
	 UjLHV3U0CL6mXCBi2QtwML5jO2v2czBKQppgi9Im1vutG6khPAqAFRiyXD/HjZXJv8VTP
	 c5vPaximQ+bfcEdYP/YT42mQR8EovfTjBVfIAT4tHrm+2GtlSrlv686ECDYNvzqP2xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797678855;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=mkihlzE/Am95dt0bzLc9dVmd3nQnEqQnRQlQ6mPYzCE=;
	b=L6+jn9kVX+2olMvUs6webGiD3fLjXWxST+vpgKhArNTLtUOoCm1inHRbBxz/v+UKrNGN
	 U47ywDciqrt4VQ9jQd3Cx3QullWwy1YpxlcegDKvXIExi+2BtyeI4ttCmp+1/x/TInx7P
	 Q/27UvEGj7ZZqr49HsAer7JA9zZIwY6K5YNAZgWP5ZpcH4zd+aMTAh6AVE4kwVAoaxzTU
	 596YG+quVxH/JOC6JAn7fWsVuayRCBRoCpFbolnTP23esuAKM1/6y32XK/ZHpD6OUmxuN
	 cKml8JyxsgHk2nrsqo8N2hM0N3UdW4x44OLLbqiQmPtAlqcGwPFrL0G1FSedGWUEAtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=iloZJj7v;
	arc=none smtp.remote-ip=95.215.58.225
Received: from mta1.migadu.com (out-225.mta1.migadu.com [95.215.58.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1868606A339
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 11:14:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1868606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=iloZJj7v
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=1/tuBw4j9xfwGcpknza0zYqJfv2vVuk4ObdjEuM33K4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797678851; v=1; x=1798283651;
 b=iloZJj7vDWXVO1e0yjlhIa0BBQrIJL0FCmIUbGk2PqUQY+uegEAaKadQz5sT6cYj6lgE/r5D
 zxEj/Hndbr+vQp8aQ/8T7iDxBT8W6loAtF8BUnSSeUA8cpcbZXCRu2bHITrL6xmFyGsnhj9jhf8
 wC6k3M473fn4t0nsu3ebJGCs=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a36f45e5fbdbd184;
	Sat, 19 Dec 2026 11:14:11 +0000
X-Mizu-Trace-ID: a36f45e5fbdbd184
X-Migadu-Flow: FLOW_OUT
Message-ID: <ee2475c5-35cf-40fa-8687-ebff21a1ffe2@linux.dev>
Date: Sat, 19 Dec 2026 11:14:09 +0000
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
Subject: Re: [PATCH net-next v2] ptp: Annotate lockless max_vclocks reads and
 updates with READ_ONCE()/WRITE_ONCE()
To: Kerem KIRMACI <kerem300yt@gmail.com>,
 Richard Cochran <richardcochran@gmail.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261219101955.1945-1-kerem300yt@gmail.com>
Content-Language: en-US
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
In-Reply-To: <20261219101955.1945-1-kerem300yt@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 19/12/2026 10:19, Kerem KIRMACI wrote:
> ptp->max_vclocks is updated under ptp->n_vclocks_mux in
> max_vclocks_store(), while max_vclocks_show() and the early check in
> max_vclocks_store() read ptp->max_vclocks locklessly.
> 
> Annotate the lockless reads with READ_ONCE() and the update in
> max_vclocks_store() with WRITE_ONCE() so concurrent sysfs accesses do
> not cause KCSAN data races or load/store tearing, without taking a
> sleeping mutex in max_vclocks_show().
> 
> Found via code inspection while reviewing drivers/ptp/ sysfs locking.
> 
> Fixes: 73f37068d540 ("ptp: support ptp physical/virtual clocks conversion")
> Signed-off-by: Kerem KIRMACI <kerem300yt@gmail.com>
> ---
> Changes in v2:
> - Drop the sleeping mutex_lock_interruptible() in max_vclocks_show() and
>    keep the lockless early sanity check in max_vclocks_store(), using
>    READ_ONCE()/WRITE_ONCE() instead, as suggested by Willem de Bruijn.
> - Drop Vadim Fedorenko's Reviewed-by from v1 since the implementation
>    changed from mutex locking to READ_ONCE()/WRITE_ONCE().
> v1: https://lore.kernel.org/all/20261213150739.916-1-kerem300yt@gmail.com/
> 
>   drivers/ptp/ptp_sysfs.c | 6 +++---
>   1 file changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/ptp/ptp_sysfs.c b/drivers/ptp/ptp_sysfs.c
> index 8e0e0aa09..ce0a96315 100644
> --- a/drivers/ptp/ptp_sysfs.c
> +++ b/drivers/ptp/ptp_sysfs.c
> @@ -287,7 +287,7 @@ static ssize_t max_vclocks_show(struct device *dev,
>   	struct ptp_clock *ptp = dev_get_drvdata(dev);
>   	ssize_t size;
>   
> -	size = sysfs_emit(page, "%u\n", ptp->max_vclocks);
> +	size = sysfs_emit(page, "%u\n", READ_ONCE(ptp->max_vclocks));
>   
>   	return size;
>   }
> @@ -305,7 +305,7 @@ static ssize_t max_vclocks_store(struct device *dev,
>   	if (kstrtou32(buf, 0, &max) || max == 0 || max > PTP_MAX_VCLOCKS_LIMIT)
>   		return -EINVAL;
>   
> -	if (max == ptp->max_vclocks)
> +	if (max == READ_ONCE(ptp->max_vclocks))
>   		return count;
>   
>   	if (mutex_lock_interruptible(&ptp->n_vclocks_mux))
> @@ -325,7 +325,7 @@ static ssize_t max_vclocks_store(struct device *dev,
>   
>   	kfree(ptp->vclock_index);
>   	ptp->vclock_index = vclock_index;
> -	ptp->max_vclocks = max;
> +	WRITE_ONCE(ptp->max_vclocks, max);
>   
>   	mutex_unlock(&ptp->n_vclocks_mux);
>   
Reviewed-by: Vadim Fedorenko <vadim.fedorenko@linux.dev>

But net-next is closed, you will have to repost once it opens, early
2027. You can add Rb tag to the repost
