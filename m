Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796590881;
	b=2d226LIWQ1ebfEv+p0iOJ64fLDmluWY0OgzmLpwLA8WetUT1ILusC38IJ2xlJRDqYG3S
	 SXCsU2VQVLy0rNQyQzjdjkusenOwrnijj0sdxDO4BHpUOmABgn9QeBdO1B612kH2nG2GX
	 56PKTxsi6WpjUoJLXb+FZZopj93bGBMTfGTy68mV8ia5AGPkBndcKzifaKRDJL6ajehNQ
	 RxWwzBP/Dej/6KiilZyT/FWPbuGO49pxqoDBWJ0asi0kCKvffQUlPbWr7ZJrax8uEfnNX
	 ObcC5rPB9GYzpTrbflvf/SMzq00rGFjyQeTdf85K93PGOSfjAGHMQ5j6a2akw/3UPkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796590881;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Fyawt/oK04EwobtKDF9rHOz9guQpn6j6N8NX2h15dp0=;
	b=kVIhNbawtRao2cyYPFm3gUdIMBwGWNauF4GdRYKVfD4o3lJwznN7piBBniEUsERzWp/B
	 25uXFZKupK8dMDak0taLjAjbVSo1GF6Qqk2Ir3SLytimBh2tVokt/sKEAC6i5+Xano6bE
	 +TqZDAGZDZCKtdqn+IDfcdT3G7EmFEqufCQltt/KZ/nBvRA7lXdbztQ/TQlDPMiXcuSqY
	 XOcGvSfFkiDIJsW8HDH6UtTg7Wjv+IzTlHoScGhvKGJaG8qsK8SvZQ6PGDLC2+92xvGNj
	 Z8BEzIzYOC6W7vM82v3RogtxZ0HEBH6zrNHpMisw8qBWNTtn9ywiaiQG8bM5SAN1BFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=wzXzDwFB;
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01D6C606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 21:01:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01D6C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=wzXzDwFB
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so1400915a91.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 13:01:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1796590880; x=1797195680; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fyawt/oK04EwobtKDF9rHOz9guQpn6j6N8NX2h15dp0=;
        b=wzXzDwFBs2QyWfssiQrdEJHcIbJaUeHUF6UtYp9nFcHF/gz0te5pFR+GHBuR2pSgyz
         5uSr0EkV0CdRDbZRuKPwaZZjN93jKo8YOHB4qV+ydhED2MsTQnEEoJptPdPsUi7FYiQx
         RFswcXjQJ1nQKbe8GAttYozLmDie4SZVCcyOIRImj3mFr6JR5AM3Yyr9ORnX9UauJGk2
         ZcI4ezqGBoii2sy8BDEiSp5YYSUfaQc0Iizjvd3rJRiYZk6dEc/FQdQS2jZh4ornlXa0
         HGYACswEyp796YtnKUtlkdeBL5EE5CiC9gkUCh1VP9vDJBuW6NPh95ynTH3Apg2GpoPo
         ZWQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796590880; x=1797195680;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Fyawt/oK04EwobtKDF9rHOz9guQpn6j6N8NX2h15dp0=;
        b=zTlWVBv/7mSK5YE9xq5EPNIHspBrl+hFm4IDvbLA2HQW5YHCZgsSf3hbwoisHjs9gy
         uNC41Y0sOsvgJ0jNOlJ5qm6uZ/6ZfS7UKIkhcA5EzlZ6EIGum1ODqFKURg3fX/UDCz6p
         fd6xuATtslhzmcwsQN2p+5ZJVkQ+CWdL/l+eJfvGzR0XIlkSR5u0Ps2AIqxvckVmrK7Z
         N4fliT19vGtJKJuBp4P8/WHLoeARHXgy1AEiTUAcLPBimwU4TsGauT6MQeP/uRut4JV4
         vScUANCLJNUa46TLuN5LRusKcN8c1NVVjmPphkfAH0jLoW9sM4wg6EC0LoqZrW8hW8ZB
         Rg0A==
X-Forwarded-Encrypted: i=1; AL+hErGBhuTebYyjDZ78Vr8sEdPHX6Bi9m87hmnonnry5UMJz4Ak/qfEMDH58/i9XqPQ4Pw0bQh6D7NPByhw/jc=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/L8NLycLWwjxKPSjIjKIBBweq7U/QkyHc2na1U+e9ERrNZrrg
	kZVg7RUzmTFfYCfwSDHtG0l++YiOq2YYRwBmgev3jslwAu9Inx/Io0k3BG/U+lxjp3F6P5/+YI1
	N4inlMnFHSqPYfVMJ8TifhNx1OdxDl2t5hT3i
X-Gm-Gg: AZFdTZeFj/DsvxRBiFCCoXgsQHD9vijecc37n7BgzBM6JiX3T6db2IKT//GttXbRiLB
	xhngG0IDeaSkFeDv0nSja8wJsItdHQxCKDtleqCcD6g82UUYYFimoTkzmg9DeLqYQhpe35wtEHD
	IDJWsAza7HbbLRAT7VuY5TafZcS9m4oiggl0cUPPTdp7Sg4UKC1tntGv/0SLbNULMjszrhmus06
	6HiMfjReRgqbGHWjH7LilkbD14HgtGN3J4Buv+/L5wEcqVrszbSUIdiUtfxaiKGealbbi1zTR2a
	boxuo23ak+wEOsSPKp6V80zvgzUHm27IE8JF0QH61nkndQspUdbEXk6Psr2t21ZdO+x36oizAqr
	j8RRjXUUOVqbghAvBGndoguWIZkM/XT1Vojexk4A=
X-Received: by 2002:a17:90b:4a92:b0:3ac:7c52:faeb with SMTP id 98e67ed59e1d1-3b5e06bd158mr8339121a91.41.1796590880363;
        Sun, 06 Dec 2026 13:01:20 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.128])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b61664813dsm2162576a91.2.2026.12.06.13.01.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:01:20 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id 907803401BB;
	Sun,  6 Dec 2026 13:00:48 -0800 (PST)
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
Subject: Re: [PATCH v2 1/3] ipv6: Use the selected nexthop for source address selection
Date: Sun,  6 Dec 2026 21:00:48 +0000
Message-ID: <20261206210048.1022567-1-tmenninger@everpuredata.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179643104797.3146.10807230740872201020@kernel.org>
References: <179643104797.3146.10807230740872201020@kernel.org>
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

> Should the new branch skip routes that have RTF_LOCAL or RTF_ANYCAST in
> f6i->fib6_flags?

Yes. Will fix in a v3. Same objection raised by both bots, only responding
here.
