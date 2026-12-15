Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797347486;
	b=TZH7GuBlU2mLMTKm6t/WyjVQDGdtKef9A7v6l+YempjxAEswRBCV46uTuqorukjEpSIl
	 MLkGJH0IlDS+isQW4euTu2bS9t//TnOpOtml6ZZCUsXFdtWSVlDMHgWbrsvqucg+38PXt
	 ILhmK3lTTKFdBfiFrWqNsGHoSlhAyTnV3vfxrf1u/g4++ckToQ2v+E9y8Kh3l1K5HHGk7
	 v6osLIGmXDMZN9eUifbLuTCy3kLvaejNaLn5R05Be5NTslCb3GwMnGuxZHlt5TCb5gohP
	 u/vPtgN5bcGHCIRm9MFTY9V0J0QM1XCygNObCU1CZhIdXl++uISd4MCP+qz4msNM8Rg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347486;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=x+sOwGigx3vJK8Wvht7PePX6DpIpkI+kKH3tDWKXWwU=;
	b=ZzGihRo0jaGrJA8o5tik497yPRXWRV6HMJPY5FAFru81Tz0lOnhWOGBUuLR/n+GjZIT0
	 5cHGgK7BQqlSG7svSvSh2Q7NgdasjZuLYQB5WigL3wK+WbJ7r1J7PXqGYASWYirAYpoZN
	 AUGIbRRJ8vYEDwFDqXm8H+oiMGFXSwO6KXBn3CxJa/BaCrdr+35Ypu25gYXkYMhk852X4
	 M2REBb0saF8f+Dc5i5AuDvg2G2EAZkBTzhn1ngfkxY2I93TyuHn+hrF60X0400ctVCDA9
	 GxPaq6Kw+AfQr3emHr+Mbcn/oi8qPCdn7nlbmVsYSsUsh8rXqbx+rFiwKNybEZs0hRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ko3p2HFr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D237D606A322
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:11:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D237D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ko3p2HFr
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-67db23d8892so886287d50.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:11:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797347485; cv=none;
        d=google.com; s=arc-20260327;
        b=QXVwFwj1WssD/48AdyRrM7g2uJLrLsvrNQMOj9rUtybX7rUnDYtle8FbBC9W0x3vaj
         QWtJYs/ZJ3bamxQEocd7yGq4ekqASI6N6G4R5OnfuWM63j72VeVJ840k8e+K5PlTlql1
         2Hg9ah6Tc17cOPUeHefoTV7u5JqjxLyxsNgfea87tpu+7YtBM627v4iBPDrq1s9Grwc5
         CyhueYU+i6cIsScFOkTvOkkDDk3w+xUpwCojQRPJt/5w6XkvN9sY16PG4kKwMggBt63E
         evsonEO1fyRT8fwC/LonnOKlsc3XYCZGcXJTkWJA8sHfzzeEmGRUiMmdldtYeS6QQ+Jh
         nnqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=x+sOwGigx3vJK8Wvht7PePX6DpIpkI+kKH3tDWKXWwU=;
        fh=7SLQI54sxzE95HNjjyTC49bggIIQrGb6V5EcfkVb4RA=;
        b=Ji84npMOYAZ5NkHJTGgJr04r+bTVHKc3EIE96/iYsQ1PXYBFHsORU5BCY0P+//BMBJ
         8kPBQ9MP0XLDeM7EgVCeEZgquGD/4yD4k4iUnWOdWnDMB2eWVk6wVGH7P8Hm4yvv5Jaw
         5rwQ1PXwF157K+dRxaJ7lgdgH+UV0T2mvy/IzveGApp14Z/KAAHQK2T8zPSFOaxGjrT9
         gNH0Rhvb/Klg2JSdyCLd40s+b64a9wAoeBNDYhm6vjWHvmCZfaeYar2HDC30KeqXu6uw
         8mrZuHvg/eP5/IjFYiD0E8jwrtyZFnPm0KdV8ELVb62vtWpePty6o4leCUw6S8fn0e17
         Yirw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797347485; x=1797952285; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x+sOwGigx3vJK8Wvht7PePX6DpIpkI+kKH3tDWKXWwU=;
        b=Ko3p2HFrc5nvKhWOTBgbmnCDbLtOxiN+tFD7AHeAakfrO2/t8ySedI+jOGCvoAzYZH
         0cSHZXUl4RGwxWz41UdeAqPgGjC8Rg0uT/VWC6Rwb5ReJZdz3i2LV31zfFf4vjpRuAbD
         KDiqVauW8FF40JfXxlvVoG0Sc2Myuz7NCIFDSolPUAvRuzNgc31gdKbmJ44VbJzebF+n
         A2vCcBRB9gMG32P431uY4XMYGuNVkDvlJR5oPPdrbyj0kz91q7c6NByXANdIVFN702sS
         Cy6JnwhL1H2fwxNFSjc40Bh3r6BzHvBOKy2omG1OCUXu94xlV+IvmQXkOL3Qh//EcXde
         KrZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347485; x=1797952285;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=x+sOwGigx3vJK8Wvht7PePX6DpIpkI+kKH3tDWKXWwU=;
        b=n/6NwQkR2l5MZQja5VxIqON+mq7kIUssNRqa9Zgf5RtZiw36llDR/oDvmlxxU2t7J1
         +XAxdtK8cWq/Ia9Q9S9VzsniEnl6pMca1LCq5jF8YiANrK23m2edWW7kMq0wN3AKpiYQ
         0AxRa6lelZzMT3LmTCdi3mxX3V3xVflNTwsp4opKmLJ0K5x4W9Jh8d8pzEQhjW2rePXS
         GgzGHJfWAMvKU7qdB1cPGibZRtFb7S5HtQ2r7OOviTW0PyZECXG/oh2fNZmW+GVWmf66
         tVkqsEYuVrIZboxWb5mlr+8bpJAUC3nfphPCL1Y1xld4jXleDJPIich2B03f88dYeg8P
         JqVg==
X-Forwarded-Encrypted: i=1; AL+hErFP+I0TWkdFwIKu+QcbEQ/LRXBO+ROKSXZn+sYRYpArk0B2wF/Sgfb0zmd99X+i27tTrv7j/bMd9vWAwJk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGilJ8UCq5/+03etgFuSfNLj90Pdrl7nsoDwbcD7/s1mJ6n345S
	hob0D3HtoeOOor8hkJmZ6LFZoue8gVnpCg36YLgri4maYXv6eCr7CNQsZo6pjZtrhkiXtpqf3v9
	hYg7c35HGtUnibP3MekZjdYjfjH9g1LY=
X-Gm-Gg: AZFdTZfF/M8OkKByB7YnpHdvwqKlm7+XP5QNwNaeTS1xtBv34aTb5esThBnQVZdNpve
	J7zm0/nKLAVFRypnffNPbDeFikaa8EnGjqE0EQ0fgqYcfPPZu8d5zT+Ylp5x2XzbIUNEFSqNFD+
	uWER7OjnogyFPHiER6k5upykAklGI3Kh4x7QAfR0BA5oGkAlmqF6w7LWb63A5hn8ogBJek9WyH1
	GjNipTeyQdwxpNO8F/HsZ4H4dO4NX/XnPRp7JPDwzzC2AV0ClnURGWgYv9pTTdHY48jQQDmYy30
	0DEcRbPZr7ddZzmwijqMLViFZBYjVR8vWQScdgT7i4FCJRcRNwDdiDRFdY1x1/F1a4+EKb6Ysyq
	OAWEaUhCa7iwHu8Ju4VbJTGIAoGY1sjIwlQ==
X-Received: by 2002:a05:690e:1202:b0:679:9e0b:dc48 with SMTP id
 956f58d0204a3-68093de3518mr1316741d50.102.1797347484511; Tue, 15 Dec 2026
 07:11:24 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215113757.1239042-1-georgi.djakov@oss.qualcomm.com>
In-Reply-To: <20261215113757.1239042-1-georgi.djakov@oss.qualcomm.com>
From: Jin Jo <jinjooo0321@gmail.com>
Date: Wed, 16 Dec 2026 00:11:13 +0900
X-Gm-Features: Aa3M54qldcl-ta08nJnA46qCqWd9fqbAsMl9thY2oKiLtubBjLWN7sXN85PoXo0
Message-ID: <CAJBmuSge1pyBKs1xBDC6Fz-u6tacw=sPJG2fck6y69uGXhsgAQ@mail.gmail.com>
Subject: Re: [RFC PATCH 0/2] mm/damon: migrate pages to a specific zone within
 a node
To: georgi.djakov@oss.qualcomm.com
Cc: sj@kernel.org, akpm@linux-foundation.org, damon@lists.linux.dev, 
	linux-mm@kvack.org, david@kernel.org, jgg@ziepe.ca, jhubbard@nvidia.com, 
	peterx@redhat.com, liam@infradead.org, vbabka@kernel.org, rppt@kernel.org, 
	mhocko@suse.com, tatashin@kernel.org, pratyush@kernel.org, 
	linmiaohe@huawei.com, nao.horiguchi@gmail.com, osalvador@suse.de, 
	gourry@gourry.net, ziy@nvidia.com, joshua.hahnjy@gmail.com, rakie.kim@sk.com, 
	ying.huang@linux.alibaba.com, matthew.brost@intel.com, byungchul@sk.com, 
	apopple@nvidia.com, hannes@cmpxchg.org, surenb@google.com, 
	brendan.jackman@linux.dev, harry@kernel.org, kasong@tencent.com, 
	baohua@kernel.org, qi.zheng@linux.dev, shakeel.butt@linux.dev, 
	axelrasmussen@google.com, yuanchu@google.com, weixugc@google.com, 
	baoquan.he@linux.dev, baolin.wang@linux.alibaba.com, 
	kexec@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-cxl@vger.kernel.org, sudaraja@quicinc.com, sukadev@quicinc.com, 
	pdaly@quicinc.com, obabatun@quicinc.com, djakov@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Georgi,

> Figure out if "ceiling" the right exposed semantic, or should it be an
> exact target that fails rather than falls back

I think an exact target would be more appropriate for the
ZONE_NORMAL -> ZONE_MOVABLE use case. If allocation falls back to
ZONE_NORMAL and the migration succeeds, we incur the cost of copying
the folio within the same zone. With an exact target, if allocation
in ZONE_MOVABLE fails, the folio stays in place and no copy is needed.

Is there a DAMOS use case where falling back to a zone below
target_zone would be useful?

Thanks,
Jin Jo
