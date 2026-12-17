Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534972;
	b=v2JwmnyH8CK/rOH9iazhXJdGbPjJCpwWqYN+4hiItfo/aXDYMFfxmEPh/2kqu6uRW0Jx
	 bWXJ6Tx4+Ncb5P1BxDdT4LF3Cpl/3zV6xD/loUuHAKSGyFW0vM6Db4dojWcIqdC12QTIO
	 5qvjrjHexAwdCeVeyBYsPG7xLGYMxKWvr/UkSsLEJQSlMGeSiDow/aErh8SEwwM4jwfNN
	 p1Qw03bM9pmFnCjI9rp05v0HrOzI7Lhk8WgcIQkiS6Fahub6uaOnPhCqhQQwWOF220+AL
	 RpMwiOBdFXJDu7dFxmE4DFepPe6l1xDyoERuzV+bQcrCGEFSdU8W4C5ZdIQ/Cn4g4vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534972;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=33u5J41O93/d6gyhXrMrCim79SYEG1RW/rI+bJbXr5g=;
	b=vaANQ20iloQP8WUR0UW0QroSojQAOa9HfFIN1c0V3L9QmxmT5gqLSEqFA8HGPTpP5UXK
	 VrKKhBlPEeVDGIUH9N1k7YKjCgj/OZrQzEfqydya6knhZi13Y9PYdxkYNSWjySfzSv06w
	 /DP/9MDyfsJAJ9kt+7G8pLjpg+L9HZnV53leIPj1+sQAAbNVigiKmwcISp8ArrEZQQbg1
	 3v4gCbuTqMORvRKijveyewXz1XFNs1C9a5j+ipZGP3sVraKqPinLTo/bVQijEE8eARJ9M
	 g7vTV1h4NsyJLx9lohQprjnRmc63KmPTgyuur15aL3M35/PorIZJjVIg4LkWXvDYLvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GdV2VeWr;
	arc=none smtp.remote-ip=209.85.210.197
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3EC2606A68F
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:16:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3EC2606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GdV2VeWr
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8ea828e2415so608035b3a.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:16:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797534971; x=1798139771; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=33u5J41O93/d6gyhXrMrCim79SYEG1RW/rI+bJbXr5g=;
        b=GdV2VeWrWZ7hTDA5Xg7GJb7dGr6FpNbSoZeiEuzdixWpVz7Xj4rSXUYdyXgxBEO9bT
         pLra2K8QDJuyKlzP5acrKFMXv0HI4b1+uT8MrH+Hq9C2P3FdFrY5PFaroZJf+V2EZVo1
         VepZOYVkGqy6cLBFNCC0IFoV+/bOO5Z+8suSu3BVjIbKPjhoJ74Cqq1h//VjKUfBEj67
         y6aWJDbpQerSS2Pi9KKEWucseuwjH7xx6OCrylQk4lqO8dF6/huVfhO+Akq8bRs+hXkZ
         ZwW4GF7iiUc9TUQFdeICsJRk4F4146/e0J4VciF7nhzDL8ahO+BD9Q4dXD6HTkrqCmR5
         Qm+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797534971; x=1798139771;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=33u5J41O93/d6gyhXrMrCim79SYEG1RW/rI+bJbXr5g=;
        b=hnbctJH3gS+aV0ZmsCINTvTUCydkBzo8ueUXLiYp5g6jV0Mp+37iwU5phfZytIBunV
         hwvCFRVoPuAt8dv19e9q7UV5hVAOC1Xi7zIVivuLSnMVoSeomhhN0ghO4soEg6nNqHVl
         GU4nCYQniXIuyVVK9hxDhmod+3OH+oHgUAgd3WOTv/5ES3cIVzYcpFOLKvmORxmyZ6iG
         IYuwFr2bxjsg/Q/JP3sbzK0hAYT+Vl14dGkXC7t5/65SvPZEibeakGXaGJ/Xlu68dufK
         p430W+U5nXQZ0J82OYgNDJ8cXTmJSzV3prk068ohuDE+NRLhc41WYQ1Y1plr2gRC415G
         ejmg==
X-Forwarded-Encrypted: i=1; AL+hErECa71A6r57t/sZOBdfpMpP1kPOwPtGrYbn6Xob+c6aucyd7ghLNS+yhEh3F6MQlvk5/5hNy1mwLMWHs9s=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDq8YQ3FD6o10h8CXrccMvn0w7MYl01kQ4jDFr8Pi91AJ5xDVv
	U7S7sjvP3omuCKInnppEEUqA4JP0zfAYaGG/hfs3U3GT45d1EXDFMDby4wPNorMD/KAuiYdOpNa
	1YuKbj55KJ3sw40Jano9pvzQxgOlQNG28Pg==
X-Received: from pfbig2.prod.google.com ([2002:a05:6a00:8b82:b0:8e0:a61:6ec7])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:1898:b0:8e3:671d:c37b with SMTP id d2e1a72fcca58-8f210ef0a24mr2195157b3a.34.1797534970873;
 Thu, 17 Dec 2026 11:16:10 -0800 (PST)
Date: Thu, 17 Dec 2026 19:16:10 +0000
In-Reply-To: <20261217092430.1332832-1-huanggaobin23@semi.ac.cn>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217092430.1332832-1-huanggaobin23@semi.ac.cn>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217191610.1479025-1-rathodpriyank@google.com>
Subject: Re: [PATCH] cxl/pmem: release device locks before put_device() in devm_cxl_add_nvdimm()
From: Priyank Rathod <rathodpriyank@google.com>
To: Gaobin Huang <huanggaobin23@semi.ac.cn>
Cc: linux-cxl@vger.kernel.org, dave@stgolabs.net, jic23@kernel.org, 
	dave.jiang@intel.com, alison.schofield@intel.com, vishal@kernel.org, 
	djbw@kernel.org, iweiny@kernel.org, ming.li@zohomail.com, icheng@nvidia.com, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hey Gaobin,

On Thu, 17 Dec 2026 17:24:30 +0800, Gaobin Huang wrote:
> Commit 96a1fd0d84b1 ("cxl: Fix race of nvdimm_bus object when creating
> nvdimm objects") added two function-scoped guard(device) declarations
> in devm_cxl_add_nvdimm():

Tightening the lock scope fixes the put_device(&cxl_nvb->dev)
unlock-after-free, though keeping `goto err_alloc` / `goto err` inside
`scoped_guard()` still mixes `goto` with cleanup.h guards, which
include/linux/cleanup.h explicitly advises against. Factoring the
locked registration block into a small helper (or dropping the gotos)
would keep the cleanup order clean and avoid repeating the 96a1fd0d84b1
pattern.

Thanks,
Priyank
