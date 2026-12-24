Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798070478;
	b=w/t66QBnu7HpWoM6gXTxkuU+JXwBQNVnpRmn0qywVLlVuwTFzu/kxGTcpdh7Owzja0qM
	 RHUaZ/vzaUgHZcWY+WTTodeFVXxa24Fv4x28778JQl4QUeTSTISwuQGzoLVOM0VZlx+Na
	 fgBQrF30PbQuVAlEAkMdZcaHFgE7RWHQPqAXffr5Vz3sBB0Uqmq1mFcnSCHVvLPAIhZ3l
	 h7v86GJLJFg5dQ0j2xC2EwmQnhux8Xr1flRHlEHBsEm6BaVGIazXMCwfCDVHGxKbZqobg
	 vsvL1SLKI9hgko81wGFQr0E6tzjyCZsdgGjJ7gVL0PmaKmm3uXcLYlwg3RpEnEvvMSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798070478;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=sDAUsVEDwG9bTvuP9SH6cc3mEPhAn/3Mi34S9O36K78=;
	b=uRi3ovvSkb02+Tcrky2cjzL2BvLFw07w2pejctGFO6rWWVltWp20KMJ9M0Ysv4r1iFrw
	 2NqX1VfWOEyTs5kWLzEpKxdBvpKlgd7057DDzroeGKXoSQNIREpnCs1mZmllX1RoaukQA
	 c7EZNzJ6AWM/YnYDkha/YWS5wv0VKbGaqv3ThEL4vgqXLzGl12N7ZE3Hf82OfQKd8YQHx
	 vtqr7BI9yFyowEBZ0+DXkvaJZy/Mdq89FND52ZUKd6ChgHuIk04DdRbYF9iB752Ke5QF/
	 7Zdht9KjZd7ouSSuoqzUQT6ySfjROOjlmyWpDuioeEBzJC9jQTT8Cu4Ltt56UHnWtlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b="q/0EZCmp";
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71FC0606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 00:01:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71FC0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=q/0EZCmp
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c55995a9ca3so273227166b.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 16:01:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798070477; x=1798675277; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sDAUsVEDwG9bTvuP9SH6cc3mEPhAn/3Mi34S9O36K78=;
        b=q/0EZCmpQ2jv7xErWwyG1ZwHzW+ej/iiXqYWHaLAFpWpnYAf+/axoAjN/PD7WvFan0
         UAWDih54pgkCGdgkqpfbJgD/EUm2u5gV3paBIMogLMPyWLhg7LNQlT96Z3w4XYB+VHDg
         BryLbye9dp7gdulfAfbr46kfUj+3dalhNBuUQKURPvb3P1JlX9d/FxXQkPTmPtNsJDhS
         0k/W2j3IE2OxaDCWLv68Yfqd152GosFfAFfCv/E/y0kgHA/kk40gub/BeoDYcl6avG35
         x+6g+FBlqxEz3hpQabdPL0Ldkkyq8raD3/jtwwQLfvCytrVZHUxhERs61qdN84oaJcHU
         sYKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798070477; x=1798675277;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sDAUsVEDwG9bTvuP9SH6cc3mEPhAn/3Mi34S9O36K78=;
        b=qzNW0lILhTRfKzyNy8CojXiuikd0yux15ZsuspWAbg8iBXRQptj3YGRR+DGrLi0Bm4
         kOpQATPYtpi4YOs0oFK8InXfwuaG/e6ceMFNr0ClOQXOxHgT2+QEh0ESIGWjyrWmx3o0
         NCOcftaN8/V2BJ5rHal/4EOmMjzfM0kguLQnXAZSf53MxIcnMIZinMvguUjMRAuYCNSl
         2LbdrfigehQdKFk9rElNFcWvlVaFoXRQcynOHc0Aul4xfSGQjvfKhGaRM+lDZOOSKLIZ
         kSrZM3nGNngs9vAVQ3P7cUMRbI6g1mBhH4SrWilrcejGiKFYRH6qrJTw4fQEVuh2srUZ
         bGcg==
X-Forwarded-Encrypted: i=1; AL+hErF4pPQGBkCDCiqs+lI+sa/ppWRU0gwVJaCem625VjjzYR+wLSTvXoKiDg/TbVcJ6BSIfemRiAod8o5U73U=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVrPzTLdKsZYxOkl6Fvdd7e8TT341brQOHpmjfIkZT0O181T2s
	KFBZLg1IOYHl651jEZEb+Xy6QGHtYghnmtYxa66iZm5LtGLJ2xfFWQiDyEVWUE2bOB4=
X-Gm-Gg: AZFdTZc2xs4rGX5eBdZeGyLnIf/SRzWC04pty/higeRlYzMJlBWZ5qb4gNOGJeLNeME
	f2mIkVILOIxi8Ykylm0UUcHUU1TGO4LdQWe9aso4rGEJiz/CDx1kHoGPJ6j5T/riLnVoj3CoCan
	+dzlbpOTZkkAt/a7Y9NM2GkKA1qGVKW5EjoeLMwPAS0BkZt07G2xxKh+onJBzK3mvtn1Zu6UD5U
	RjRxC05ZJ3sWXHqnlQQMChxd/PjEAXqg7cighvLS6JW6rSAjju7/u8sPuoGv5vDJculf+Jx5C38
	whZqSH2kHf8h4f2TRQVXd65CEyKmMc6ndtBwrUW/3PMrvl+asymCT0Cmu1Kum5BfOPF8RGsmufc
	BPRhT4c4vj75FMH5ZeIvfWtMQ2Oi7x8Y1EhbipMgzHcsKANXBDz3i3LCeySywdcV7dUMk01ftbe
	LxLL9iVytNxDsiYPDppmd6rxv+kFwiofSfg7AVpvB2BKO5yD6wmz6to+rqFZK1ffdBpUoJP2Quh
	kauNLGy0+CuXxVs/49w1ignO7Wb0faLBmEPMQbI4YUgXzL6lEgwulLFgQMf7dteKg7jIEsLs4HN
	KrFpslIynpXlq4zBD5RYv+E7SGh8rL2EPe+Dvbspv6T+OVbiORztFqibuvxuEiZMkCCTZQ7uPzP
	W8nDcz7Qe0tmWLDMAHg/MVvBhsC0Bq8L3+CL27Y52z1kiq0qzSpIMbI+eF8sOB3VDpCR5zDSyvz
	CACld3cuOL3h3RHqIqa7/kMR9mLQta
X-Received: by 2002:a17:907:d402:b0:c58:f229:450e with SMTP id a640c23a62f3a-c59ea957352mr482869166b.46.1798070476263;
        Wed, 23 Dec 2026 16:01:16 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626bab2sm11895989b3a.34.2026.12.23.16.01.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 16:01:15 -0800 (PST)
Message-ID: <b5f02341-34ae-4ac0-980a-48fa82336bfa@clyso.com>
Date: Thu, 24 Dec 2026 01:01:09 +0100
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
Subject: Re: [PATCH v3 00/30] libceph: EC direct reads, pool migration and EC
 pools over zones
To: aainscow@uk.ibm.com, Ilya Dryomov <idryomov@gmail.com>,
 Alex Markuze <amarkuze@redhat.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 Alejandro Pacheco <ale@alepacheco.dev>,
 Daolong Zhang <dlzhangak@isoftstone.com>, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org
References: <20261222-libceph-ec-direct-reads-pool-migration-v3-0-a0d2eba46bc1@uk.ibm.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261222-libceph-ec-direct-reads-pool-migration-v3-0-a0d2eba46bc1@uk.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On Tue, Dec 22, 2026 at 04:08:01PM +0000, Alex Ainscow wrote:
 >  - Patch 12: a watch or a notify follows a pool migration again.

Hi Alex,

Thanks for v3.  I tested it on a KASAN kernel against ceph main, and the
watches follow a migration now.  With 6 mapped images and their pool
migrated once:

                                              v2       v3
   watches on the new pool                0 of 6   6 of 6
   redirects in 20 idle seconds               24        0
   watch errors (-110) after marking the
   primaries of the headers' PGs down          6        0

There is still a problem in 12/30 though: in two cases a delete that the
source has already applied is applied again in the target.  The details
are in my reply to that patch, so please don't add my tags to it yet.

I also ran these on v3 again, with no bad data and no KASAN report:

- CephFS (EC 2+1, EC 4+2, replicated; buffered, O_DIRECT and 4K reads;
   with and without sparseread) and a krbd image with an EC 2+1 data
   pool, with read_from_replica=balance.
- O_DIRECT reads against full-stripe writes on krbd: no torn read.
- Readers killed, timed out and force-unmounted while their split reads
   wait for a stopped OSD, and split reads while OSDs are marked down.
- Writes and reads of PGs with a primary-first pg_temp.
- A replicated pool migrated to an EC 2+1 pool under krbd reads and
   writes, and a CephFS data pool migrated to another replicated pool.


Feel free to add the following tags for all the other patches:

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>

Thanks,
Xiubo
