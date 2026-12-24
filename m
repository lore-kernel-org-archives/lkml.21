Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798117302;
	b=v+8SnRf9Xv1GqNHl5mNm/+rfU6ZPsWNSnxmhy3zAdP/zgOJeiT8AqKRBCAnLXzDlcjZ5
	 OUE6i0zxJjxk56X/NBcez/cvIxRKHQKtW5aqSNxmANFfRGoWQ/4/HhDDHwMRpq9BhezeV
	 hXJwRzz+hkP5z2ClTqf3UcRDWSdxEQt2EdnxL8hJ4NSOIaWhb+s6/CyBcRp+lWlPqBdkj
	 RZeLe2FCj5CDNuVR8ljtJ/SdO9p6SuyqM7gz50eF7Qz8GJIk+7JTOCpgCUh93NYIn4sJR
	 sAGaeGlhDIQW2lmShRv9Qzl61QXYzHXJFDSBL/wM1ZeRG+PgAJKVEYfDqWNZ/3gJCCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798117302;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=2dHvLKgXX1MGigxCSRG/sw3V+B3J70dnUfSHBaRTjfM=;
	b=mHRjy2KB6R8/DcQ3kAHEj/3hiB2WAJknfGseIV5MNGzKpu7iu+yYcV5bhDGX3kZbXbjD
	 arq2IDCj6PY8ZSO9XX/Z6wHn39IfhaS300Gdn/k4KACvpELXZx+0+WTxfzXMpd9zvOWZa
	 DY3ZLkbfjcjKPhGO2R+PJZWXdng95hwzmIVwUEQLVGJdraMNfP6u4IBr13l6bfA/KQ6tj
	 X/JUYwVypttjAcD/UoMByA+TcVTfXz5AfyDENSNYbkAKg2lR0YJkqjzHvFFw5623ddbcs
	 gjzeyovjQ+12IkvaRcoc+h8ouwyDw53mhrduqyYxHZ295f9DCWcA2zXvjqmC/2OOOJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=Nr7jlE0p;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF743606A321
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 13:01:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF743606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=Nr7jlE0p
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso23116485e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 05:01:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798117300; x=1798722100; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2dHvLKgXX1MGigxCSRG/sw3V+B3J70dnUfSHBaRTjfM=;
        b=Nr7jlE0pWWnBUPxDP8MVuBINlkXE2Oi/e2rHtv4Asfhja5uWOBT07WJjJNOkOIYcPZ
         5zJv3wPVkr6G5g90sBK8sarCiqRn9WxWhPvLMUKC10Yt8dzfSInmByob5ejsvz8r8QqW
         8rhdDly13qr6K0ldzv8v6zgj0zv57bATS+lVejTYSzs8dZmg7x5VWIhtd2ZBaawqawUz
         8rEA6pshLCGJNhBCa5R1D9s6+Zcbxvca4rdyVC/tEGFZQEBH8hTynMCUp00P/NGwOP2G
         45KA14Ra+CbTlVpz/cEtH1HO3hWf3W7Dovqz89xhbkXfA23T9JjuOdoWXm1KyUZA0lHB
         JTfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798117300; x=1798722100;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2dHvLKgXX1MGigxCSRG/sw3V+B3J70dnUfSHBaRTjfM=;
        b=CCNwtz6aEFV9i8STrlYULvrL873TB144U9bXegT/DaxxsEnrV80E+flJCuLPSNiMRF
         lmEeyBJAMgVw6FLDPSVVJ9HGI5Rrm3oDkH9BfAN7/WwCp/Dgl55lwpB9za7fpmT4RvQw
         eVmbLHRP7wdy5CfTbo/cma3/Jo1cT9dy5bsapbXnxiR6a6/IQsMOhW9ZbnGJyWEYKKyy
         fca8ePIYAG+EypA20Dy4Bx+OJWgiDJIkqbL30DtFJ6VTaszJy6Q0Oy2QYev9ge0tVd5a
         iZMy7r83dvPJnBjZg87fUb8hYmgD0mGo48erMkAG79nhSPoQnUYYVW/r35HQExc81gzr
         fKOQ==
X-Forwarded-Encrypted: i=1; AL+hErG8vAJ9Ka7JNNzBTQbdjrdZlj9WPyj/0hnZC3xhfB2oqnpn/7XveRPPYF4NkB6gedPHih3g5zeRadJ00dk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKTIk35poCmtzme+Zs+4rBf2yZhu3qMUdO6tozuruftoK1wLvt
	IFNVjNmuDapm1u0vcZsrGWNyBG0VuQnXELDubvtCw77UGPaYhoeBnKMzpXo1QmomreQ=
X-Gm-Gg: AZFdTZdMChVwbeCKeHPiYyfN4xIrmQk8FZ5+06MmtDAjyqM/qaiEv73GbPDQTd8caHh
	0vx7PqGtVFH7xFPHMs8GZhoOvN9OLi6L/47+pFguExwP5Fu7aUyXM3kuTqV+/ocVu5JBDhbTvgH
	oEoJFQ33eVBwkv2LW8H7Spsj6r0YgbgTuDuaE2r4FOwBxQ8HtT3ndMf6tfETxoYNrT/DCvzgne4
	OmbZpgOzNXhcS5wdruUe1M4EqwN6ro6ZbbEkA+UXu8cXtZmse9ABR5b0BgG/yCNEo2A4G6cn76/
	lvQYP/BFN722ZrSJzblpNCgBcrXfg/ouGLwLBDDQyCvoDd2/bASxAn8v8zmaVim4YgSnbdPndha
	/V5uaCwG2BDxHIIUSg3ACXmkizLhU7mBeAQ/TzkifAh2U740XQNwxS2ItsP+64ROJuXHfBggTgz
	j+YTS2FY/umcn4rKSLpm8bYfpYxfDbKkHEBn/vzGxSxQauHrb2fUiPrV3nNVdY9bIbhxY0/JBZF
	IgNhcndZb88HZyE7/+MJO9WWDOZpPhKhdTvAFYDyamShPh3uK9+/stpHGZD4D9OWJgSE2bSQebg
	/6pYDoD3lGXFDJ/n9cADNZMPnnwjaZMjSDwkdOR0GhsRPiQPMviowg7JVsnOgsNWQjKAscXOzKK
	g5Kj7Wy9V6THye8k+NrtwDgcHAptoFGPgya3zg/OF0U+0Y3878ayf9nc+N2fAfUzsLRNE4z2tFi
	RFm+LNyIc=
X-Received: by 2002:a05:600c:4e0b:b0:4bd:9a29:3cee with SMTP id 5b1f17b1804b1-4bdcf8f1f22mr152742425e9.34.1798117299854;
        Thu, 24 Dec 2026 05:01:39 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59abee659sm113116865ad.46.2026.12.24.05.01.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 05:01:38 -0800 (PST)
Message-ID: <081d0808-9f2f-4495-be77-77b691e75ad7@clyso.com>
Date: Thu, 24 Dec 2026 14:01:31 +0100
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
Subject: Re: [PATCH 3/3] ceph: clamp the MDS result in ceph_async_create_cb()
To: Max Kellermann <max.kellermann@ionos.com>, idryomov@gmail.com,
 amarkuze@redhat.com, ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
References: <20261221134958.810317-1-max.kellermann@ionos.com>
 <20261221134958.810317-4-max.kellermann@ionos.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261221134958.810317-4-max.kellermann@ionos.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Max,

On 12/21/26 2:49 PM, Max Kellermann wrote:
> ceph_async_create_cb() passes the server-controlled head->result to
> mapping_set_error() without a range check; values outside the errno
> range trigger the WARN in errseq_set().  Use ceph_mdsc_reply_result()
> like ceph_mdsc_wait_request() does.
> 
> Fixes: 9a8d03ca2e2c ("ceph: attempt to do async create when possible")
> Cc: stable@vger.kernel.org
> Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
> ---
>   fs/ceph/file.c | 3 +--
>   1 file changed, 1 insertion(+), 2 deletions(-)
> 
> diff --git a/fs/ceph/file.c b/fs/ceph/file.c
> index b3e6da844762..5aa7ea0e693c 100644
> --- a/fs/ceph/file.c
> +++ b/fs/ceph/file.c
> @@ -622,8 +622,7 @@ static void ceph_async_create_cb(struct ceph_mds_client *mdsc,
>   	struct dentry *dentry = req->r_dentry;
>   	struct inode *dinode = d_inode(dentry);
>   	struct inode *tinode = req->r_target_inode;
> -	int result = req->r_err ? req->r_err :
> -			le32_to_cpu(req->r_reply_info.head->result);
> +	int result = req->r_err ? req->r_err : ceph_mdsc_reply_result(req);
>   
>   	WARN_ON_ONCE(dinode && tinode && dinode != tinode);
>   

Tested the same way with the async create reply: the WARNs are gone and
fdatasync() of the parent returns EIO.

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>

Thanks
- Xiubo
