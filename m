Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798077874;
	b=Dq2JsTA/D2u3W4DUxIFMIjcfcwLiBBfw5Z9XQSSAgn7Hef3DXzUGAp1jonXWsk4oJLj8
	 pHcKLlHMJKZBlvU9i6aUVdvmu4cLG4FFIVI2FUd7FOUUPdw0EG614qZ3z8CRDF9sVsvkC
	 ZKjZdCJaCyzXDYji9s3k+RA0tjrOBd1FweufdXqLhbSt2CEUVA5mZbVIlTHKcWVVILrEO
	 JTAwxHuN+jD3nakZr8sd3gnbS5vmlfWPXzo5+UwGAaTUH/FYACK43hKEFOxhWsSE9dhWl
	 FnnpfKurSfYvHiklGVNPdkqVWrwLu0VogCuGJmD4hSqhPhWlNujBCgAQ6LpfUXCnYEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798077874;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=SSs2rwtXBUrXV29XcldMiyDceejuVQYWx27pUejiYH4=;
	b=tGOAgq4DtkhKlya/3rgZ0Q0yodPXDpOwxteRXJdBMHySO+dE8lKVSvxqeqI5EEKfqo5B
	 53txy0JAsdXc6cwaZdVvuTbMbZAD3DHuvKUeP3i0Hsb/9UEdEMvGMC68EgHPRyJbnLo62
	 6gVMwm1JBkUTn3cRoNXEt7dfAH/omIXupCBX7M/k4EfCFWTC06AMHx+Hk1nusOd/on1h6
	 ISFmqbimf+R+xTb6bOl+x1b/HwabYaoVSFYIppPDjdF8o1HExNqu76dNubryRDKI3hLbE
	 QF8ufbd391XgoKzTnW2C4YYBttuL8dMv6jUQx6pyNLJXkkym6cgJ7tiW4+BgECW12LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=Zzqk4h7w;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C2E7606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 02:04:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C2E7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=Zzqk4h7w
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bdd16d737bso20918455e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 18:04:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798077872; x=1798682672; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SSs2rwtXBUrXV29XcldMiyDceejuVQYWx27pUejiYH4=;
        b=Zzqk4h7wDjBhxL52XxIlBk5YbmQa9aK/lnu/W5lmf4PRxhijKQOi1dxQa4WyC1vgWc
         qxhJwVivqQKCsRMFxC8el3ffGm6mgJk6O51ElAIRql+aA04jIRyjdJVoZy6rdVdEinG4
         GbsnwQMH/g2d8oFAQIkZQUYWPi3pcYPIDwaRxuZppsOr6K6unnY4WqLK3pYplq5bgSWE
         TBR/XSt7f2sInb+qU9qsWi/A3tVuKqp7DKttlC7OSUupTwobNs/+w9bYevA9KNQD+Her
         NjLuKu2SaqSdkz5xiu4uOk6J7oG1sm3oOTSA7qGN4pN+njS07yZ8JUhXkvO+fP1fa8hQ
         +vjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798077872; x=1798682672;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SSs2rwtXBUrXV29XcldMiyDceejuVQYWx27pUejiYH4=;
        b=brHe6dkvXf8i4dcFyLPI3m+567fK64zBQdxNcL85QMv64xv5z84ageLYkgvWJqELFq
         um5v0lGcfzt+eNEZpUMlpQvPTD571DUYsKnyS/VJPGWYcRKFa88atzpWt+nuWvIniilh
         ZnoSgjZUyu5wO0g1X/BCysx9fGZBG7oqASLmOXtyelaaGFNSRJ+j1jwCJWlBMG+Cx6gw
         v6pYKV2q4lPNCKbBM/ekTFAb2ieCwf99v925YL3vZqzOk9g46P2fJy3ZXvCD2gpmsuSb
         cOnArJYnPTnzs8tR10hRyJCkfYnCyIU37hjQkp/FW0qvgT7ww/AtzsM8sfmNeZJTtXnR
         /2Nw==
X-Forwarded-Encrypted: i=1; AL+hErFVgO11bzPVOXOhTxbng+OX+nXoc3g5JakkWQBYXCpJMqPGZj255TKPvcus1ExjvYvb82wgUKCP86VMie0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXHy1wZi7SwEh9RkbBF7y0JyUJywjbCOrU8ewamCTFlRg85Cro
	zd1qH4ViqMdsTRwe51DEM29GKBL6u3TKf0E52s1be3XqRnUf49qTroNIAwiRtdVIG2YiQuKeBxf
	WQT/ycGQ=
X-Gm-Gg: AZFdTZejVctIoic+GRa7bQ16J2mShb6x74yu5e/sgJGZrDRKHifBjnKDcnK5sAjhkdG
	xTRp+QDPIvhJA5/CLk8L2n9VhyEbYv8MWuMYWVvbNxirtftEZQM2jxCUKeVIaoFe1F46fuva2bR
	5mjsjVOajlYAZU6B4QUh+35e1+/VT2ON43BwPZNkbed4V/YIjFsOEh/p12MkpSYOTBiMWuhL8pL
	9RlTgONzEzU5UT3ZO/0L1Q5RkrZuc253ka2YICrA1DSZ9lRlOplm5P6E6fkgseswj/F3yqP1K4l
	+updNyZzOz1hGf6tR29DnsUZVB3E40zsu0DQJg/vD+B6ZgB/U9DbDeJep/Dt3QCyd2ukqUcygUA
	PrWyLVtk+9XNO6ET/z3NJe4YMr+c4r0rhnr0vVnR1iY4caK55WVSlnd+O4FpasKu2NEHxNUpigb
	5se5aD57AK+S0qsLEmv4NfXKL/gsy8onvrr1HuzHjl6uJptBSzP7duQEt3pB+BOFFFuQ866zRSn
	rlAmEKECjfQxoUdBEGiLb6gvVLd2poCn59QOIiGllt6EUl1m+Ymkxt+3GEhgHvijtFCAbpSEY8T
	RlQ7wBopq9S4R4VXrVOCz2yKKhdc/fi7eub5/o6hVLzGjxCVByAM4/Ru+CvmxFAQwcp29P+XShC
	J1W0AhI/p1PPNYKjRngOOkRhbJmGwAC8vU5SWMnkEJ6UMFZODm+QgovUpxTfLm+gAMHq2Jbp/Jk
	6FOzddObZriAvQZpzaOMA8s8gQ87Nq
X-Received: by 2002:a05:600c:8b84:b0:4bc:245f:67ab with SMTP id 5b1f17b1804b1-4bdcf8c0617mr109282555e9.35.1798077871892;
        Wed, 23 Dec 2026 18:04:31 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6afbecfesm21338874a91.17.2026.12.23.18.04.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 18:04:29 -0800 (PST)
Message-ID: <c4d3bb24-3555-402e-86f8-77d4c6f777d1@clyso.com>
Date: Thu, 24 Dec 2026 03:04:26 +0100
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
Subject: Re: [PATCH v2 1/4] netfs: pass the kiocb to netfs_write_begin()
To: Max Kellermann <max.kellermann@ionos.com>, idryomov@gmail.com,
 amarkuze@redhat.com, ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261221131950.787808-1-max.kellermann@ionos.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261221131950.787808-1-max.kellermann@ionos.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Max,

On 12/21/26 2:19 PM, Max Kellermann wrote:
> netfs_write_begin() gets its folio with __filemap_get_folio() and
> FGP_WRITEBEGIN, so it loses the IOCB_DONTCACHE flag of the write, and
> an RWF_DONTCACHE write never marks the folio for dropbehind.
> 
> Pass the kiocb to netfs_write_begin() and get the folio with
> write_begin_get_folio(), which turns IOCB_DONTCACHE into FGP_DONTCACHE.
> It also passes the length of the write as a folio order hint, which
> changes nothing for mappings without large folios.  Ceph is the only
> user of netfs_write_begin().
> 
> Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
> ---
Tested on ceph-client/testing (52117d176e39) with KASAN, lockdep and
DEBUG_VM, as part of the whole series.

And code LGTM.

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>

Thanks
- Xiubo

