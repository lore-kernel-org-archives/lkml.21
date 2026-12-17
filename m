Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797472381;
	b=vWfjkikLs63OB+2o70tgI3NGQBfFyh1OsVvubTooAUYOMGVQrwloxqNT8y3wuQDHei+0
	 xBBHkYLCmLWRWYo0N4gaQoeaNseXOdzNZAxc/Q/+ousu0dKoUKmS+m4joAr2GDaac8r5c
	 E7TnbmNQyXgVHmoaNr7xWPWWKyNX6tgndrscHlEnV4psCz9yVfXcN+QEusXG+UYo4gvAX
	 j1Vs0AJxImsKrNYkEXYP4RLFywQT5UffyEE+0lEvfjvOpyQCMNucAFgw2lNy2mRngNXhZ
	 evuH2zPmpN5JFKZ89GQ3exl05pUnFFZHrr6AvmdxllpBZaAjYlWoY7q0hFQcEMn5oWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797472381;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=HWPdZ9KlyiAN7OQV1junrdyCeW7fcpcK120IvBAx5xs=;
	b=wgR9A+VwtQjmgz9BOPSN0RtkZRN+Plyjz87uiXHXMNmipBY0/lIYALLeSsCE0BjBFlrR
	 f5hL3gCWTerM9PSh4m9kZrtSh1Yus1J8Q8ut7NIUtxXPkRH3021QSytuW5g4cwanhwXTU
	 lpVf+kmWY9vwnqgzT1O5O3wYHNEIVEg+aR5ULh2hA3SB3JIUSyNJyinie1e72o03yG9Hu
	 vhkVB4aB/u63gDBo5lK+JLc7PwtxF5RPVBAF6eFjnb7vBPakoTyRLct9VBzZ1UEC14zcU
	 4c/9H2hqxTXlI+d7EjBuqXtaFwPs92cPHaUi9N7UvATB/9K4+d1EZWX+vbU5Yww6BsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bWqncaTR;
	arc=none smtp.remote-ip=209.85.219.71
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2422F606A320
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:53:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2422F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bWqncaTR
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-923f23c7782so3465446d6.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:53:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797472380; x=1798077180; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HWPdZ9KlyiAN7OQV1junrdyCeW7fcpcK120IvBAx5xs=;
        b=bWqncaTRXNvaypT3iXTJxmVqevljMV+J64oG2IZ8RIm2NWi9oSK4DMA/N8y8Np3EKY
         dbIlWFqTXLzu1YCoVYAUHaHn6TOpQvI49JzRMl4xEwaS9YnRjTFMizGcwb/yh0RlZ05c
         uP2Aqpg7gQnGhCpBu7ZIommT6UgpgiG3u81Ri4ncKJ9xlx8wYypsGAUswTIvLswjcbXA
         JpCbPcWya8zshpufeATyV8ktAUEdGFc6KpUWLbN6sXKQIMsyE/3CGm/vyB6VXOUJn6JP
         wt8HfSOFj9QjhU3AGXgeJzbhiSOkFNntBmwy7VkLcIOrXkHrQQ1iDbXXI/Lzn15UZIxX
         EOOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797472380; x=1798077180;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HWPdZ9KlyiAN7OQV1junrdyCeW7fcpcK120IvBAx5xs=;
        b=HW6V2QwqwdEa5RNkbzOQZZXkhHe6KRb4qfciyI3C5i71rZHY5s8Yd3NPkF2UkYSFwI
         eQQ2y2U4Z+wuQd1+JmjTMF4TxiASLOARobmkPa7i3yVAKWRD80WDbhhWNUFCITYISotI
         LHEnKigj/fr5OkPEYhIqy7+Kl8Ed8Rgx7KkZzsmXp4Nx6Gw/Zh8axWBaDBRzPZMAu4bn
         mjH90aRp+DDlqSP3acsIX41VAhtNNfCBl7zYx+O86kImBJ69tO3Te9rWVbwVjFrtJQ+Z
         7vxQ/lZ4yHi/6I81118BThEmNaXU9uFzqxmAhZOlrRY4Na2QtIt8ppKfB8Rr7vmUOYzT
         66aw==
X-Forwarded-Encrypted: i=1; AL+hErEVE8xjuyfY9FWIQDqNn/A2aSaMjBrFwEqc69iyxOkSeQLlNKkKpSTb5o1IcY/isO04xx4eBGA79VDmOys=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6ffwXCnSxezedrjGcAczMON5vBl+wQE/Z9Z7LA1gBJNMg/PYT
	Idp5I7Rj6IKUxBAM4lUqja5S+uW3Hc10booWkuK9+J9cTWfBRoehX3bwCkZUDOtlz+vA+9Uq6VR
	twFyfxy4KnA==
X-Received: from qvbgh8.prod.google.com ([2002:a05:6214:29c8:b0:924:226c:c119])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:489b:b0:55f:62f7:6254
 with SMTP id d75a77b69052e-56050b13c2cmr2400071cf.41.1797472379888; Wed, 16
 Dec 2026 17:52:59 -0800 (PST)
Date: Wed, 16 Dec 2026 20:52:59 -0500
In-Reply-To: <20261216035032.1403-1-chenaibing@cmss.chinamobile.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216035032.1403-1-chenaibing@cmss.chinamobile.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217015259.643841-1-willemb@google.com>
Subject: Re: [PATCH net-next v10] net/rds: check the loopback address directly
From: Willem de Bruijn <willemb@google.com>
To: Aibing Chen <chenaibing@cmss.chinamobile.com>
Cc: Allison Henderson <achender@kernel.org>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, 16 Dec 2026 11:50:31 +0800, Aibing Chen wrote:
> __rds_conn_create() decides whether a connection is loopback by calling
> rds_trans_get_preferred() with the destination address.  That runs from
> the rdma_cm handler path, where cma_ib_req_handler() already holds
> handler_mutex, so the check ends up locking the probe id's own
> handler_mutex, a different instance of the lock class that is already
> held, or takes rds_trans_sem under handler_mutex.  Lockdep reports these
> as recursive and circular locking, but neither is a real deadlock since
> the probe id is private.
>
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
> Reviewed-by: Allison Henderson <achender@kernel.org>
> Signed-off-by: Aibing Chen <chenaibing@cmss.chinamobile.com>

This patch does not apply cleanly to the current net-next tree. As a
result, the NIPA checks could not run. Please rebase onto the latest
net-next and resend as v11.

-- 
pw-bot: cr
