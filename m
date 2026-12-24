Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.157.23.187
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798120015;
	b=K2AxR4fiyWyUDwKoAb5i8ncQTnSg8kM814l7G7HQDdq7D5deWFkehdFkwmW0+dM2K8Ry
	 0xNIsnTbatreiCG3DVr+mImJR6KgcNtilgYu/3fWfj1fYXkiTWsWnacR6FVou4MP8z5pz
	 +63y17GMmPbQRElMN9BkUTHgFnKwKNZZPg/nJBpZnHpY+YAcWGAY8vdX2bWPwvZoePlG6
	 lmK2lCU3Pj+SKLq6GQ4I7o3tK36b2uOTl9WgW4ERmGfLfAYvf2T7UbIiyBArRYPHUmlFN
	 kEqnJrKllbJ77OEkK3LVNJaq2NSweZhqbWBQ0WgXuts9qgy51GLW6+v8pI9gTPM1okQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798120015;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:CC:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy;
	bh=eJkNXWNa8/7uclk7u6j20q1xKEtGQfA+a4dPBlh9Q0s=;
	b=wJMCtz8vXYcvr66z4sJitzdwD+IZ7udVFr81BFI1W/2JI0aiaagtpQLPhFHAuPv2NIdd
	 AP4AsdiTH1cX80+ublPPZNnQ/ACVQjXNXWmC3DFfA6pYECm3QcOQQVRfo3NzfVsHYIZea
	 Q54yAr7DVrtghXADh+/4GE6Jap9Imy3ASBFaeFaCPbwg7rFi5Xg6Bhzj3dgWHgevr+OyO
	 ktsV3UFFRAHBOEFFKi2lKoPC/dfvpSBjjrZh6K4fPDQwMIUezTJOthdC+Pvmj4fLVTvFX
	 u2WclnODIhSuMze8olIiWRf0k1vbjX+Dzy6UfHO+bMhur6pG9HhTIF9QPsiyEwJIUUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paragon-software.com;
	spf=pass smtp.mailfrom=paragon-software.com;
	dkim=pass header.d=paragon-software.com header.i=@paragon-software.com header.a=rsa-sha256 header.s=mail header.b=L586ZETk;
	arc=none smtp.remote-ip=35.157.23.187
Received: from relayaws-01.paragon-software.com (relayaws-01.paragon-software.com [35.157.23.187])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0369A606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 13:46:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0369A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=paragon-software.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paragon-software.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=paragon-software.com header.i=@paragon-software.com header.a=rsa-sha256 header.s=mail header.b=L586ZETk
Received: from relayfre-01.paragon-software.com (relayfre-01.paragon-software.com [176.12.100.13])
	by relayaws-01.paragon-software.com (Postfix) with ESMTPS id 8B1601D06;
	Thu, 24 Dec 2026 13:47:29 +0000 (UTC)
Authentication-Results: relayaws-01.paragon-software.com;
	dkim=pass (1024-bit key; unprotected) header.d=paragon-software.com header.i=@paragon-software.com header.b=L586ZETk;
	dkim-atps=neutral
Received: from dlg2.mail.paragon-software.com (vdlg-exch-02.paragon-software.com [172.30.1.105])
	by relayfre-01.paragon-software.com (Postfix) with ESMTPS id 39F222182;
	Thu, 24 Dec 2026 13:46:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=paragon-software.com; s=mail; t=1798120013;
	bh=eJkNXWNa8/7uclk7u6j20q1xKEtGQfA+a4dPBlh9Q0s=;
	h=Date:Subject:To:CC:References:From:In-Reply-To;
	b=L586ZETkEN3OFqweSQWcxA+XLf7jJfS1IRI/n6SuKUjdw3K2bnZPMgeUd0OQdksML
	 v47JsEVDXqnA64tyJXd3goy7qc+VQ9I3V7Sajn954SuA1LUdTlh+zRHj1OV2/pR0QJ
	 Ynmjhq5x0DkqugdKzaEf7tGVmKvBujIkSNny4Atk=
Received: from [192.168.80.128] (172.30.20.168) by
 vdlg-exch-02.paragon-software.com (172.30.1.105) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2375.7; Thu, 24 Dec 2026 16:46:52 +0300
Message-ID: <63243bbb-abad-43d2-a3a5-291d21db3cdf@paragon-software.com>
Date: Thu, 24 Dec 2026 14:46:50 +0100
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
Subject: Re: [PATCH] fs/ntfs3: advertise nodump in the statx attributes mask
To: Hungyu Lin <dennylin0707@gmail.com>
CC: <ntfs3@lists.linux.dev>, <linux-kernel@vger.kernel.org>
References: <20261103010437.55455-1-dennylin0707@gmail.com>
Content-Language: en-US
From: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
In-Reply-To: <20261103010437.55455-1-dennylin0707@gmail.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: vdlg-exch-02.paragon-software.com (172.30.1.105) To
 vdlg-exch-02.paragon-software.com (172.30.1.105)

On 11/3/26 02:04, Hungyu Lin wrote:

> ntfs_getattr() reports STATX_ATTR_NODUMP when ni->nodump is set, but
> omits the bit from attributes_mask. The returned mask therefore tells
> statx callers that the flag is unsupported even when attributes contains
> it. Callers that check both fields cannot recognize the nodump state.
>
> Include STATX_ATTR_NODUMP in attributes_mask, whether the flag is set or
> clear, to describe the state already reported by ntfs_getattr().
>
> Fixes: 33f29fc7c67e ("fs/ntfs3: add fileattr support")
> Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
> ---
>   fs/ntfs3/file.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/fs/ntfs3/file.c b/fs/ntfs3/file.c
> index 1624f9b014e0..d5c87d608bd9 100644
> --- a/fs/ntfs3/file.c
> +++ b/fs/ntfs3/file.c
> @@ -295,7 +295,7 @@ int ntfs_getattr(const struct mnt_idmap *idmap, const struct path *path,
>   		stat->attributes |= STATX_ATTR_ENCRYPTED;
>   
>   	stat->attributes_mask |= STATX_ATTR_COMPRESSED | STATX_ATTR_ENCRYPTED |
> -				 STATX_ATTR_IMMUTABLE | STATX_ATTR_APPEND;
> +				 STATX_ATTR_IMMUTABLE | STATX_ATTR_APPEND | STATX_ATTR_NODUMP;
>   
>   	generic_fillattr(idmap, request_mask, inode, stat);
>   

Hello,

Your patch is applied, thank you.

Regards,
Konstantin

