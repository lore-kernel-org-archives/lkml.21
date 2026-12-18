Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797625771;
	b=jS3SD0Hx8yOseyswWjK4FqNwxKFvipkE7S1Ye06Lo6wi8nUT7YIP0H9z6g8Qee0OW8Yr
	 wv6O9BtXeoNAus0VlzIGmLc2MYle+wVUIbsFGN70a64+L8LlC6Ibf0t4/gcZazmdyJARa
	 8CuzRL0uymGJtO9DNPiOVFbqCn4vZl3D6HMM5z0ec7e0Dzu0KpHD9AW9ubg1YGcZIxdUF
	 aSV+Gvergse+llY84mQ+BuGFXd8gquSPkKo/4fHg0LbPkfvPMqXJfQILoeR13xo8dEI8l
	 zFw+kzq72fcZ3GsHKBKI8oHXyOBOvzeRlLDPCOZUOOXKyfVL85v7/lrS9f6d/+Symqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797625771;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=E2Dohz/vPAeZtoEiBi/a3tCfI5666GHSBOCqfMyid+o=;
	b=21D8FNDJ/SgClRpHQQ+G9hA5vYnI+yYgKc7PcW/Mzz7lpiMkgzMoenO6CByOXRRb6qHQ
	 VjHHaXMxxuNOoS1Tg70SZqON366Xf0DzdYYwgbSD58qa0hs6UU42iRx6c5ijZ1+KxcjCL
	 Qu2ao7DFtMQKXl0Xw3BndGH7whd4nFVfw6BWdpmqkRvT6UTeIvnbDwd9oxnVx446gCBGX
	 pNcHsRgZEmog6dMSBBXC1DW7oJ6ji6C5dtmLqRYe9bvAjQ5QtDAMPSZLV5Jv0reXfacMG
	 Lbzku+LtO2Dg+hGsJlSAF/2k2mt+PsEOjNrgAHQiAA1KNArxk49ERsEy1Xpq/4up9ZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DdEAuH5K;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE92E606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 20:29:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE92E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DdEAuH5K
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8f2417f38baso155875b3a.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:29:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797625770; cv=none;
        d=google.com; s=arc-20260327;
        b=PZf/51pxpKk6qDxgGY9li9t+XkrJ+4qMr6WJXr2MqhUy23RffSMwhd2MvyEewlRFV9
         dvOv7Vswr/um5fbciK6dCFTRJqx4jtwltGw4PKKvC2/ElBKzlHtKrISXVfuatg+UANCe
         Ytgot3/xHIcliaGyJH5L8+rkY3AJ2O8gAqmudG7dZlFgLt1hJNgHYuMIgCfJZgArXqs/
         uQWLQzGNz1puE4TBmoh60yFCFnH5JazOHCsVBqywcft2r/+3iVs9v99EvPvQVXOgDr9Y
         yu5XF44jU/89NAavqORNafx0uApxNTUcW31h7BvnLzeb+GV7AneWzG2hzxsG/Om5acOK
         yZcg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=E2Dohz/vPAeZtoEiBi/a3tCfI5666GHSBOCqfMyid+o=;
        fh=YGNO0NlqG+Qy7/BXFs6g38tjhK7ogydtWglsJwYKWTg=;
        b=jDkj1PxYY9Yl2dI+ofzRHEHFIwuwU2MMbvg8wOMcMqS8HpAQqiXTzVIbmSkETwUTDC
         LJtvZgxjs1Tqyp1ocX+mph4UediSOqj3AZ340tXrDdX33uJt9UXbQ4HM/Uj8tm8icVPA
         ZUAXTtZd3Z/N4IV9pmgOG/Jsb62aMw+7/EgWS+QvVpyTadcBfTRG3x0+RG7NvbVgVtrz
         +el2bVfiV0SNwXhs/wPcmk/tzbnqneh9C2Mi+C3apL/cicY6rKDwH7ivt/g84UpdSbZs
         TxlSox4MeCibEWFUCYtlErb2ubtGnq4ALZtW9po4RRPd6yjYcXQVT4Q+rD9gfxGZ+mek
         Bc1g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797625770; x=1798230570; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=E2Dohz/vPAeZtoEiBi/a3tCfI5666GHSBOCqfMyid+o=;
        b=DdEAuH5KHoZjdHsI5D+06P6vSx6fR/zM5YJCTh/XzBDKaoqx/yJWNM+j/vB9vbZnSm
         RnjtgdelLjaM35OG0GB7sRz1a+jx7BRJ9DWia/YOS0wR+zs0A0fX9TV7/V2DzBwEsVJO
         hGjULtM+lQPvGdjIYX28eE3jYM5L8N4f5DgIJWhUYTV1Kt2aVeeVuMjC1iKgO0LAhyZI
         9cut72tL/WCty0XgLVQroTeaAwNjI7SX5MiA69QGS7ESWKwiZFTzumM2K3YozeGDq5Tu
         YwFsdoxOndq4SHPdSvj5f8RQkwCXzl/YmI2C6+EUD4bDQsUknPO1jZo4RbQJpLxfe9F8
         LxRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797625770; x=1798230570;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E2Dohz/vPAeZtoEiBi/a3tCfI5666GHSBOCqfMyid+o=;
        b=xD8cdY+Ao5d761YddebZ3McvCxwVCMsmyk2vsIPlJ359fMHJlyPNjSrjQcvg2GBCyu
         +pPOSDrEzYIkjM4QxL22PBS+qFZ9spd+ZW/6EucSj/FXh9SS2jJCPMCnVwtwSlJm7Jdl
         9ot+LSEZAvG9TRRrhTMhgHEB3vuLIu2Ne1rmOL0bO5eHSme93nZlSUUvfN3GbL44AwO3
         Pax/+WHK23jytCF7WXVS2P+5SC13uaIiwKUHoZ0JBKLfMDydrz5B5vH2EFxbrJfjyyYT
         hy4e0MkdtEtXxKG+5yKVFun9CBSamaLoR6F2SKVx1Y6yFaXQwMkoFvIoHszfeEQQBMMR
         g64A==
X-Forwarded-Encrypted: i=1; AL+hErE3+LFrqHgyQ2D7SAMILeHPtQQD5kYsYNwE+hcZ5JrqfCQrAOuFzwNlJEElw8jYbY/Gc7CsmExkh71Ud0c=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbJaGi6t4ecLGepjDJ4is/3eji9KycVihrIFeRDHOfCIU6GfV/
	hSu6X+Ju0vvjLz3nFp9Hq/LVVp/QUY1a7gjiK68bJCY5GNxo3w6ttTxXtVbuunvqAKPsyatCj91
	RKUeLkDxznnVfnKI5GnGnmuDPJeRGEaA=
X-Gm-Gg: AZFdTZexg168YgXqr1wOIU5Bm4iyMCPwZNCTWnnHzJfBVLAQfYLDkABD9XtFrtFdu/j
	FJiDhbcaX/0cTM4NFNiyRqZoJPWG8g3kYJdkRI2j5k4lyjv9hWBB+iTYC3NWyZUWeRF2kjC07i+
	uGwRtnX4nEyCvjRcfC2dmlG+MI3mwQFPyVshIPi4SzQApp/8yM5umO731Upk2zNyGMDvU1xczKl
	Mif2UPD+x7KBQnBMqXFS2azg4YJm64jPQ8a9l27ERgDQRpZusn6lk4fUHW97Rtb/wniB05jW42W
	9fhFOrOvf9gz0PLjFrOf6apjzJOVreTSqh+s3YdXntXlejwVUJs+hrKdvRFB3G6Z/LWlnlLFJuB
	2IEBoNQUpWITdlPh7M+nFDEvHo34WXNzgy4n3L5iAqd45m46abFGq3RoaQtbfuL3wazKHHCw23x
	3pltOp5SwRxjQPuV0IelIiJaM9yralJJM0XGo=
X-Received: by 2002:a05:6a00:1911:b0:89f:454d:8e6a with SMTP id
 d2e1a72fcca58-8f22c5729dbmr3084316b3a.10.1797625770161; Fri, 18 Dec 2026
 12:29:30 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261101160427.85701-1-maxmuzaf@gmail.com> <179502478384.194898.8139869410612997037.streamfolio@tychen.cc>
 <av3vMMhFbiaop7zA@KASONG-MC4> <20261119082441.196139-1-hi@tychen.cc>
 <20261121205953.30737-1-maxmuzaf@gmail.com> <CAMgjq7DDUHrHEXiGDnPn6+keL6VxWWMabAr-BRrNM_bwsKPZnQ@mail.gmail.com>
 <CADiQCWJDCSMUvQrvrL9pvNiONAkEeh=Fv2q06YxguAn1PuGE+g@mail.gmail.com>
In-Reply-To: <CADiQCWJDCSMUvQrvrL9pvNiONAkEeh=Fv2q06YxguAn1PuGE+g@mail.gmail.com>
From: Kairui Song <ryncsn@gmail.com>
Date: Sat, 19 Dec 2026 04:28:52 +0800
X-Gm-Features: Aa3M54qgzhTusvl8kI1yOGVTV2DXohFfCTsZLTM4u8F_YwVHETACw_vCq5QMpJ4
Message-ID: <CAMgjq7C4Sd-n4F77=QKiiekz7ZKzuz9RECWRj9xfRkujvGa8ng@mail.gmail.com>
Subject: Re: [RFC PATCH 0/1] mm/mglru: MADV_RANDOM page cache never ages and
 thrashes the oldest generation
To: Maxim Muzafarov <mmuzaf@apache.org>
Cc: linux-mm@kvack.org, Tianyi Chen <hi@tychen.cc>, 
	Andrew Morton <akpm@linux-foundation.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Barry Song <baohua@kernel.org>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Yu Zhao <yuzhao@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, David Hildenbrand <david@kernel.org>, Michal Hocko <mhocko@kernel.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 1:56=E2=80=AFAM Maxim Muzafarov <mmuzaf@apache.org>=
 wrote:
>
> Hi Kairui,
>
> Now that MGLRU-FG has been merged into mm-stable, I'd like to continue
> investigating the refault distance approach and play with possible
> workloads.
>
> As all three promotion thresholds you tested resolve the regression in
> my reproducer:
>
> distance < tail
> distance < total / 2
> distance < total / 4

Thanks! That's very helpful info!

> I'd like to find workloads that can distinguish between them and
> better understand the trade-offs. Do you have an experimental RD patch
> or branch on top of the latest FG that you could share? The version
> you used for these experiments would be sufficient.

I haven't fully tidied up the cases for this yet. What I have
in mind is it will be better to do the refault distance after
objcg_map:
https://lore.kernel.org/linux-mm/20261209-b4-objcg-map-v1-0-a896dc7ca970@te=
ncent.com/

Because that series will free up 24 bits in the page shadow, allowing
us to have an untruncated distance and gen number simultaneously (else
we lose the gen number). We are now quite limited with the shadow size.

It might be OK to implement the refault distance part first though, by
checking recency using the eviction number of last gen vs the
distance, which is not that pretty IMO and we lost the gen distance.

For the numbers, yeah so far these are just magic numbers used as
examples to show the idea works, but I hope & trying to make them
mathematically explainable and avoid hard coding.
