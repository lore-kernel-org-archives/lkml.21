Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530623;
	b=aucjkKbsmhSPt7c47QfPknhsTdWH14QrAnb52A8GmuQPaMcRwh051W5w6WgZfBk9DM4i
	 +pXi0zuVgpw/iB8mDqhdHK8fRvuy66lDJsgNSM7hnvRZvnNbuHsnw6Gw/vHwORUY7TEh4
	 OOcofFHzEIFQEy/mV5kGOia6bADBo6xL3WDNLgQGlcTnu6tRGdnNPB94ua+fbBpFobW8B
	 d/YfjeMFqIPHPs8HNUJSgzg4c9qoIS+tTDmhRLalZHjc7plvqzmo/OiXTf6kVcbOq3CXr
	 ZR2jXFzbsvPdTP3kBmlwHmrRa2KECprLv/3/CSx7HtSd3Bvq4o7iRVyCliUjbpMZwZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530623;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=crQOvBDihBTpZoJz86z7xEVDnEKKylJA0Z5Uq8WZ9mc=;
	b=bzLrEEEqSbVwY4OrEXxcx0+WTqhxaXDoLNmaOVyn4SOeQe6BGKnTW/zcqOo2fwTcvrye
	 2zPab6EtrZbeVqaOR6Cixe9YcPh+I5xJ1/b1Z0lCEqu3G43l40kQiJs4uFe1zQRxz6zcr
	 CgoBDfMUiKxDcPmLBvJCuq1DTGR4hNTGZwcL51tgTKKgDBNC6dPJdP6M4aL7T6ujZFDkQ
	 fgPcCrUHFqI9Dwlpv5wU4WW7yycKCkC3eQHsVnRaf12Zz2cnjo8DZXRvrYoAAxwYjb409
	 dNBgVH/BgTLBqSIOdA/qkR1BWz/R+KeTsksCjyqFwNXjrkNGilr2KlxWWYZ3LT2qDKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Czf/ylCN";
	arc=none smtp.remote-ip=209.85.161.69
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com [209.85.161.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47203606A33E
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:03:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47203606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Czf/ylCN
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-72666ac6573so835755eaf.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:03:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797530622; x=1798135422; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=crQOvBDihBTpZoJz86z7xEVDnEKKylJA0Z5Uq8WZ9mc=;
        b=Czf/ylCNQU7xyvGSnIyiJ/aGHBeJ+5b/ZN88boR4MvNvRhCohhyqUtQ9QpRUfvb6A6
         oGeuMPzqmwAiAoC9Xa8uzMeh+nU3E3GYZfwDXXJ+L+HFKc9dxEqjwEcE+Uf5UzP6ICn4
         m2NR/YaD2QcNHJTH6dkrgZTvvUxYezK7gBhuN6q4NyAxN6sgsPkQQBrfQRGkIqMFatCI
         jZ1Lj9MdViB31IX+BWpMHUEuDamPmcs3+T0un7Wen6N3D41FgoaX8DDms9atUW4Nfq2M
         565B0vVKBGlZJzEJA4K8qMrVvV8lFCS/muMRB1xbChIyEuTTJVbjQx4buKYZrcCr8e+J
         pcRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530622; x=1798135422;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=crQOvBDihBTpZoJz86z7xEVDnEKKylJA0Z5Uq8WZ9mc=;
        b=LCpuNaSyZ8WDwH02WCcZ/OqnbOs+RSVB1D3cO8t31X/zV1a4mixR7WnF33H+RPTCzk
         VPCGqJwCGR4vgM6wXv11XIWYwXMLi0e2o5dTd7BnzMyThQnP75P5zUBAax/7N/87P5W6
         LmllLbiFijI9raEivw8xzU5pzo3YZi382pcE5xQZv4ckhhIv5Umbrdjne2G/qmd4Cg0I
         Ixj4F/C7k+AD7gz2JsqxeR4YcEW8wv+ZLt8JnPLIsBhmkX3+np6etVublhS9BNaU7LAX
         x36GKhc/ADTHZvNNEaxFuUWxNaOcdTUQXGr4od6tVDl8qiztafsZx8vOel41qp70v2J5
         jlGQ==
X-Forwarded-Encrypted: i=1; AL+hErEsa7d1C4jIc0ioEBN3jj4TAhb3m9VFZ69i/o7fbZebPDdgxaOGcplZl02RjjzSsVzp8NDEHI/L3Pu3nuo=@vger.kernel.org
X-Gm-Message-State: AB4q+uE5yifC0vBC4LCJeUTG3bRMfNFocCz2ExpwWJl/vmaybAt69FZm
	FZI9eDEjtguoXWKQW7SZe/Mkro0XSO1nBPA/EWnsColaS+wL9I10qUjFjsGD+XFKAq40ESxf0SS
	ci7b3eX3M4O44PIe9ug==
X-Received: from oackd11.prod.google.com ([2002:a05:6871:bb0b:b0:4a7:25a5:4c2e])
 (user=penghuang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:1526:b0:71a:e1a9:4b6d with SMTP id 006d021491bc7-725d9183c3cmr1813971eaf.54.1797530621954;
 Thu, 17 Dec 2026 10:03:41 -0800 (PST)
Date: Thu, 17 Dec 2026 10:03:41 -0800
In-Reply-To: <20261217174341.3069717-1-penghuang@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1797477291.git.penghuang@google.com> <ayOTyR-jZ0G1RyCP@gpd4>
 <20261217174341.3069717-1-penghuang@google.com>
Message-ID: <20261217180341.3106026-1-penghuang@google.com>
Subject: Re: [PATCH v2 0/3] sched_ext: Fix proxy donor blocking on class switches
From: Peng Huang <penghuang@google.com>
To: Andrea Righi <arighi@nvidia.com>
Cc: Tejun Heo <tj@kernel.org>, Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Juri Lelli <juri.lelli@redhat.com>, sched-ext@lists.linux.dev, 
	David Vernet <void@manifault.com>, Changwoo Min <changwoo@igalia.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	John Stultz <jstultz@google.com>, Tao Cui <cui.tao@linux.dev>, linux-kernel@vger.kernel.org, 
	Peng Huang <penghuang@google.com>
Content-Type: text/plain; charset="UTF-8"

Hi Andrea,

Turns out this is already fixed in tip/sched/core by commit
9e86bd0f478d ("sched/core: Refuse SCHED_FLAG_KEEP_PARAMS that would
change the policy or the class"), so no separate patch is needed.

Thanks,
Peng
