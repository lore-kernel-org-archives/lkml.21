Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796590852;
	b=fDTx3/sSCKkrQ2ykReRQNKWegIJVyyucTcBjS5HMlSpSUn9yNpu+HCDPOp4n7cXr3K2P
	 QB+ArLZUnvp/12AurjnSaz2sEcpJY6cFje4LCv7331Ew8jrQ4ye9ev7vFWzeSZYgwmYNy
	 2c/0J7Zx9tQMvadMQ4uIlXlHlaz8//KFbbCP4zcTsvKWGHOrPOx6o/ZeWmDi/SWudYzik
	 LZvPLpzop85sGRM6RiS2hBbPBUJi+5kmuYjrazZHh5qzwpLy/Nj5N3zB8ejhOHBHoFONO
	 B+IepnpEMhPkvTIb20urBfw44SaqgEotJvLWoMjZ1fJy3+DMbbeZzcuEaXCPCRUytGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796590852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=q4zY9wOdnsML7IbOnZohsSPTHv2RdeSswbRHQeEM9nM=;
	b=vzNqq2J5oWwPNNKzVbEzINc9SwmT36/KEHv76k2P5OO2dVGi9NcEjh6rSTm+ytgyiCxQ
	 k4hQ8+4XTXjLZE/nubyev3alfRlmbvbP328a2aVqpfyXIlsTobJqQP4czuiq5y+bFx2Sm
	 NWZrl6i69LEKOoxFm0DcxtZx9RPJD40jWQKR1W52yLR5LhnGIPf0kJaXif4ORweQG6B2O
	 DFO2fFQ95h37amkI/KRij6cqAZSl3osw1biOdj59jShU1Fnih9mfbN8I+wKM1SfO4xspw
	 VgRVvws8w77qT1fH34UUtqsIQbpQpuO0Q0J5QPmXN87cQTa7v+2X1zQAVlSP5XvXrJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=NSMasYQx;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00F80606A33D
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 21:00:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00F80606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=NSMasYQx
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3b421e8d111so1628953a91.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 13:00:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1796590851; x=1797195651; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q4zY9wOdnsML7IbOnZohsSPTHv2RdeSswbRHQeEM9nM=;
        b=NSMasYQxzYcS1l2O2uw5KyO+J6jsXJ6z2xm01NLyXZ4wY5gqHuzeS06wQzQvC+mXzd
         40jWUZbbN2YkiOYIdO+6QHmMcAju4OY+xDyfjTbGP66jPsjwl4GxhRZdjEMolWPGneVd
         9fS4Io3WKzxWAxxC1nuiS/TYnc55qEVYIxYpriVfYL2reZx4peASgZNftYGRW2m6wGwh
         2jtypNira7+DF3ChEu1cYGdDtv0eEzCBaHttAruABRYUhDWABHYUHteCXLVFjq0myDS5
         GjJ588RT5/mBZF/JI3/KM8eUev4SsyC5oxZrVRiISQbO98wZIMMRvHRfNvAOqVaf2WOv
         9PIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796590851; x=1797195651;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q4zY9wOdnsML7IbOnZohsSPTHv2RdeSswbRHQeEM9nM=;
        b=x5xuyZhKiU3T33UxpGZBIR03y+g5gmXO0Pv7t8PeP+zBv+M9c8vEvUjSSO5BKQp3et
         AEO6YPcvHRp2N1AbfZ0OqfQHUbHNkKmad/a7u3fB0mfOZC1TLURwULYFrOcUxTkHxMyZ
         aWZaZKqqL72egv9D5sy8zTVWct3yWJIGdGPrV8BITm31zxUoXy6THQmBjxalr/ACKaQq
         SwbAt83jEY+gmCyzqr50k6kqciMRtj+O+U+IRM2Vg7AlcMbH49kh7Mjvu25zbVCL43Bz
         krPxW5BmSYi1QX4En7Nxz+bX0tba1Vugg2VRMn/THrLPp9QhsrG+SiZV3G/cxsYYebaf
         kHsg==
X-Forwarded-Encrypted: i=1; AL+hErFp7TplAoL6iKduuSO6R4NTQWA7UPjuucNqjVAlw+65BS10xBfEh+/SrVI/b6pEGIOpq3Gr3naUpVi5oY0=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8oE0ZBLXjjYkNKsnXdLrJSn+aOriP1Li4Bp3hdRY8FAo6huMK
	Xmhatde8dEpujXuwEpsP3hrEoEmquMot4stgTFks+WwwgnyXpUSF9H9S1w8P6hqv30V8+89ozAa
	/w4SwVRYlUROfvv7OO3kJUkF3zsUHlN/LriIN
X-Gm-Gg: AZFdTZdNSik1dqqYVtVc47PY2DSSzWkWthgaxB/tFLXXYU/uus8UJ4zwd5cTraR8Cj/
	7YHk49Dc6AT3nR2OsyauMGPHOqGwEjDXpTtIA4mQyQEaExDNCX8N4avmr4GmDV3L/BxmzZ07ISG
	o2IPALvdsx6PK7zvMWW8CMQbHoe8MJ+XcldzAXsrSnyQL4TjZiGlIxtauV6dtwegIAW9vk2i3Wi
	ZY2VIYztA0TZguJoHmk/Xlh9U3ZLgIPLhO19p3TCB0DSRUAioX9o/DhA9DH2mHiSao7QtdsGTwl
	ISAST1ZyYqFof3k17OKi6S+sav/pxYdXb2lrDJT7SIYlgfdVOmUoA0WDD0kpt0X1QLlKzPKPOdV
	alJegf7A9kRWv1nq3xepSD2lpteamBBAJh1V5Rxs=
X-Received: by 2002:a17:90b:3d8d:b0:3b4:e19:e127 with SMTP id 98e67ed59e1d1-3b5e06be122mr8355906a91.63.1796590851192;
        Sun, 06 Dec 2026 13:00:51 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.128])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b61662cb75sm2169404a91.1.2026.12.06.13.00.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:00:51 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id 780DF341831;
	Sun,  6 Dec 2026 13:00:49 -0800 (PST)
From: Tim Menninger <tmenninger@everpuredata.com>
To: leon@kernel.org
Cc: jgg@ziepe.ca,
	bharat@chelsio.com,
	dsahern@kernel.org,
	idosch@nvidia.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	shuah@kernel.org,
	slingappa@everpuredata.com,
	rpatil@everpuredata.com,
	linux-rdma@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 3/3] RDMA/core: Use the CM source port in IP route lookups
Date: Sun,  6 Dec 2026 21:00:49 +0000
Message-ID: <20261206210049.1022603-1-tmenninger@everpuredata.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179643105116.3146.11951961371618442363@kernel.org>
References: <179643105116.3146.11951961371618442363@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> Can this lead the iWARP drivers to resolve the destination MAC of a
> different nexthop than the one rdma_cm picked?

This is the same problem as the Chelsio route lookup discussed on v1,
where the mismatch was measured without this patch. Leon and I agreed to
handle it separately, since none of us can test on that hardware. I've
reported it, covering irdma and qedr as well.

    https://lore.kernel.org/all/20261206205415.1018938-1-tmenninger@everpuredata.com/

v3 will mention the iWARP drivers in the commit message.

pw-bot: cr
