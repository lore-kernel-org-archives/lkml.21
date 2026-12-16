Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391185;
	b=r1O6tszKhiTQtYbBqV5PbPn0spUR7xP7hqKVy/l+QZLIvF6Cbe2GHUTv/wOfJrsDcuwz
	 6y6llKzkDeCMHlgfsn3HxMlvHRqIvang5a9NbMwIMs1wGfsilfpPBWFScviZbTM/YTN0W
	 3Ez9zk0RrCir34SkVRCotbs8sAgrf6YWKbvxF7YWvLWsY/sB/rBCjpm/9tB1lj4hI4bXo
	 mKQd4fWWBlmEgfWjFGC+5MfbwurXkbkfUukczk2Qxmn+fvTiLw7kf6X9YUCuxp1/Ercj8
	 kTCo2tf38+M+jDAHwL5LNCntsD+vf8378PQG2SbtWMOal8yRsahbmUcpTG9CeubfAKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391185;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=aB8OOcl5gxxdGtdykKfCbVCbeZKSUoc+4xVqG6nM8yc=;
	b=PfPWRdrl8j5ci4Dp47IMp3wjIUPW0aNL9ppr0fS4Lm4fxdhHLclIBJDdzV9qqBwlOiRv
	 WanppeT1niAayrdGFuOJqsi6WkCve3v45TVbweNfRs2KCDRGQkutl328gUJnRpMJUokuV
	 vujhtIm9+8O/Q/dsfWpUk0rJEUF0XrubRYr7r/EqmiJAlaenTS6PrjmNTODYo7Pz1AdMM
	 G6DLFc/Xs4uCzEiwJ2CxE6oNsWbB/h5O5IfqF1YsOqHfxiiBqA85opfvH/BkVncVt6p+s
	 Z1evdBLe0/pwlPIlX46lO6nBkBqEDUFM+SMbAHo+Vzuu7N1DV89u3lw3xMH8JX1hjtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bW4MYN05;
	arc=none smtp.remote-ip=209.85.222.197
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA9E0606A324
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:19:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA9E0606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bW4MYN05
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-949dc497896so200134085a.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:19:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797391184; x=1797995984; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aB8OOcl5gxxdGtdykKfCbVCbeZKSUoc+4xVqG6nM8yc=;
        b=bW4MYN05iNqYls8usI96bg85qPBv5TkyQ1pabScOH79fPUoZc+O5qQDaK2/aHKLXgs
         RCbYtR+7dhHQHrOB8447z1SzsnYfdFfqdx8xJUkGsg55+LxEYScckI47r3Mll0toTPbv
         CDFNiRBaD6/zQijl+eixDMgIJo9rORwAeqz+COk5FBGQwZhXv7Fesj5nFfC6VvAJJRIS
         lcl8j+uMOoJDx9z9x2S/aTrtXgrbcaJ2Deu5GUduApb959FH+nYfC7IMeW2fUMUfr+Ld
         dZBuolq8vKv70J4dIiKg93AdhuhSklXaEtaibCMLSYViXNztuMHca6NuFsAbKcTObdix
         RU+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391184; x=1797995984;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aB8OOcl5gxxdGtdykKfCbVCbeZKSUoc+4xVqG6nM8yc=;
        b=ruWQSPdqFvHR2wtJTFziXPjBn8eYPwWocgqlHA7Rpy0Z9oNRiRqokfTrrerkWFxqNy
         ACh8FdhaFDb8DuSLaEPXIfIMmF0qQnhwF0jTL8ShJeAXdQ2g7E9tRJP2JAjfq9s6bUQr
         rC+GjyJPy/M4zv51s3Ln7kmNnJrd1rSWdZhl84j25ld88sOFGvbAvosnnXM6QHhy5ssf
         /arjt940hOZKYV+dnoMGzyitGVgqL4AOls4U8csCj62Lh9/6gexXY0wAM5outQNqvXii
         1Kk6s5tBbbkHcPKqoUcG8b52NKSPw9QFsPuc7/x9Ta0kCEFg6AHDd/vVDfnXWDhQ9oMB
         Etig==
X-Forwarded-Encrypted: i=1; AL+hErHohNGHgStCf41TCxWj3eprNe9VLhmpKR4wMevVgWBSqhrFg1gqetsfmUivRYVSysbW8jGUCN0XjocCesI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEtUGV3oCofFwuawZSuvAkf2oVvN+S+2uar5qejMosYEr80+zpf
	q4tT39ZSlr0n7MSFOvmUA2ieso45i0ML/lucWKPHPNYm5tu0VwYmOHT4577M58cSUuqYL5jfOKg
	DCCGgEL271A==
X-Received: from qkbg7.prod.google.com ([2002:a05:620a:a347:b0:94b:d007:5eb8])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:1995:b0:949:7893:397d
 with SMTP id af79cd13be357-94d7fb64673mr142556085a.23.1797391183462; Tue, 15
 Dec 2026 19:19:43 -0800 (PST)
Date: Tue, 15 Dec 2026 22:19:42 -0500
In-Reply-To: <20261209090759.1214-1-chenaibing@cmss.chinamobile.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209090759.1214-1-chenaibing@cmss.chinamobile.com>
Message-ID: <willemb.373cf8fe91856@google.com>
Subject: Re: [PATCH net v9] net/rds: check the loopback address directly
From: Willem de Bruijn <willemb@google.com>
To: Aibing Chen <chenaibing@cmss.chinamobile.com>, 
	Allison Henderson <achender@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

Aibing Chen wrote:
> __rds_conn_create() decides whether a connection is loopback by calling
> rds_trans_get_preferred() with the destination address.  That runs from
> the rdma_cm handler path, where cma_ib_req_handler() already holds
> handler_mutex, so the check ends up locking the probe id's own
> handler_mutex, a different instance of the lock class that is already
> held, or takes rds_trans_sem under handler_mutex.  Lockdep reports these
> as recursive and circular locking, but neither is a real deadlock since
> the probe id is private.

Since this is a false positive lockdep warning only and given the stable
backport warning below the --- this is more suitable for net-next esp.
this late in the cycle. Applying it there.
 
> All the decision needs is whether the destination is a local address, so
> check that directly instead of probing every transport: compare against
> the loopback network for IPv4-mapped addresses, inet_addr_type() for
> IPv4 and ipv6_chk_addr() for IPv6.
> 
> This is the same answer rds_tcp_laddr_check() gives, without taking any
> transport lock in the rdma_cm handler context.
> 
> Reported-by: syzbot+ccdb5058c3df2d94811c@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=ccdb5058c3df2d94811c
> Suggested-by: Allison Henderson <achender@kernel.org>
> Link: https://lore.kernel.org/all/6f68f3e15dcbe159ccb4503f27329de05c125047.camel@kernel.org/
> Fixes: ec16227e1414 ("RDS/IB: Infiniband transport")
> Cc: stable@vger.kernel.org
> Reviewed-by: Allison Henderson <achender@kernel.org>
> Signed-off-by: Aibing Chen <chenaibing@cmss.chinamobile.com>
> ---
> v9:
> - describe the handler mutex accurately (the probe id has its own
>   instance of the same lock class; neither report is a real deadlock).
> - update the helper comment and the loopback check comment.
> - move the helper above the comment that documents __rds_conn_create().
> - use ipv4_is_loopback() instead of casting the address.
> ---
> Note for stable: this uses ipv6_chk_addr(), so stable trees where IPv6
> can be built as a module need "depends on IPV6 || !IPV6" on CONFIG_RDS.
