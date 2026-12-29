Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798511481;
	b=BJYhWQCQ0MrgKeqTCifZ6HQxU+VDQj1uUXI1cAQdZnBOR9cGwQF+8e40JZX+yxnzQ7sH
	 PcwiXMTwuyg/4+R3yO6bBEiRIPamqFLlPuXnKWNC9ILalQd/Qm8jHuo1jKciMetK/474m
	 GrzPJPInzNvC13a9v4CiCXFjO0VI2ynOde3RxXyuXfZnfSrNUwSkfsOTiPJY9d8vbgxgo
	 Y/ymTfccavaEuT3Avuzzq1+WO4ZY3adhcJ583SzrC81cHDVpsnMfcsXJsFGQyUgITac9e
	 RhAYAatWUoR9SFIMdDARoqSx2SPDHaHMd4p95uRiqb3Ssx49pi5EaK2HVgkcSmCE6ZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798511481;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=jZ52dmKDZ+/a0a+rmdS+IAcaa/cb0H30YbxyT86Euwo=;
	b=OdQfBJ+1lajJ23spyIJT/nn5CnSFn3Ix85+edZAETq9TSVmIa3DFuKmoo6yXd2EU6aj5
	 o5TSrriVtgg2ak5bBB/QxHAvSHEpan/lC2+2BTQt/g6fzGBX2JvHDxD57snK06KVUR1tC
	 GttXm2dOCChKE94PLYW09FG79oETHSAy45VlxIundWpjr6NASkeM/LN93UNgwhpxOy2MN
	 gNpAX4Mw3Z982pGydRqOQpOcNzlG3CKxPiVrjbYk3l019YKKytLgCCtO+SEmWr5igOeRB
	 QB3JPnL2qgEsBq7EWf25x2768Uf4wTp37112BSTGu5gGfBfXvkujKdgksRtbND2tWZg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b0+JRMWN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01FBD606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 02:31:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01FBD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b0+JRMWN
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-5603e0fe3bcso66447521cf.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 18:31:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798511480; cv=none;
        d=google.com; s=arc-20260327;
        b=PIt+GKmuKseEsV8CJ37Kw7DCz6paUddkbowQgMEStuYkMP3dkQSVH+GLfx1PT5hkxa
         tFEkCMnE758lzXBmxX8inqYzPA6sYpVyrpWttP8JWKYJk4XF+7dHp3Q3sZxqvwWblX8+
         ykx7VUFGENhoS9oHnaOjzlDTdNu43YmBeaXLBOJFlBDFG+dnS4H99/Pyv9VtW5heX9Pa
         y7+Ns36Ig14rGMDxuhysOOPgU74SL4U3R3lEnpDYZ6rEHvZrYdALC2ZgsITK3FpjeKb+
         cj8e9HV2biboM9E+IAZ026EJRcPzybZg1Yy61M8sjXrO8mUXns0GUpUb3JxDQ1FqX7ag
         Eaxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=jZ52dmKDZ+/a0a+rmdS+IAcaa/cb0H30YbxyT86Euwo=;
        fh=zG0/ZBpGt+3WHUcsn8kC8fE813wvK3pqP06NbK3q9BA=;
        b=qG15J51FxgTvBhaMh2Yel3Yy9cBV8Jz7LEPoBLdW3py+GXKq98bb+D02zp/lHlgsZr
         wKRL0xu+hiJd6r6yJPFPr9Ex+Pjys4KQzel93HIKPkOLwwY0Fi3nEJYAHnfqV7rZNffr
         puZNkGIa8954GahlYmWHJrD3y1uVpdy+CZ0UbFJoZWKlC5oIDXQUBtxyzGycYEUP7EPt
         Wq9LKmoIQYldQs5O/OsInspNq1K2/9o2EPQMSwGocuNY6DRtvQAYCxzlIk42RchFw/au
         58NYgFfk58ncx9CcYgu0Dt6wOFL7ovx1F6D5XpnQ6glTymf112Xm7jma2lcU1oI8YWi9
         83bw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798511480; x=1799116280; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jZ52dmKDZ+/a0a+rmdS+IAcaa/cb0H30YbxyT86Euwo=;
        b=b0+JRMWN1LeyJsNwk3MqcyCyVZTCLy86jCNSwrwhEfwlKoVyQ7DsmAmr/czZTcTTsP
         QS7JuHgXM2LG17/3T88I7C+TpJ7zXsfi+cTe/ly9nsTZILIoSmVxel7HdSG3jetpS6Dr
         rscShlu8Qa3YlnIZzCv6GPz6dZBb5E3a2NfOEpnrAeYCHyBtKS/SxppxHnjSx/zKeST9
         +O5UXQCxFlQb1cXMV6vuSyV44fgJeRI+I5SnLdKuxQU2rnQD0k/JvDdqsMzAa/0cSSwB
         vt3YlpidH69+lzPCBJnJk4gYmlRJnBYVn4ZQCmtitfWO2zD61MHY/UrSQJZIjPkAM1+b
         0vcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798511480; x=1799116280;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jZ52dmKDZ+/a0a+rmdS+IAcaa/cb0H30YbxyT86Euwo=;
        b=lVhsfLn08EwejM530tjExXTXMSzG7jAk3wu7bJwQL/TA3OVyYfe5Vb33dEhcRUin6E
         DvfdwZKITuRWhKdcW4Q+fujGIcpI4BB3O2sPNeAnaed+2bIEdm8rpS9R5Q4UVZmFL8SI
         ybArybF0hIOVsphVfCdgO/zia0+eOn88VXBUrvterkrW7lFLtFMpjnhDvqItgKRg9MX5
         S9h/o1plsDWNzwgctTE5rSkUy/7oudn6qpeCg3SSctsFiR27cjTha5TlHD15CDksNSbW
         +s/lS+eL8a8VjzDEIhpXmu9QCet9iaXxxENQ1fBZ9OKS5N6CEHePQiKMXKvgJvHAe+FY
         jFjA==
X-Forwarded-Encrypted: i=1; AL+hErEO23cTxE9K8Tbshew8FTuLz0xAwvz6SmgzXnoby/bDhruOQkzLF1flHD3MO66u2cvny9/tHx4i6dYFQvI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYtD0mcuhsi6orrsQYJIZ7czvmsSkujipEI2bggte0yHRUM2/3
	yWUSh3WZkOUJvLrMbIP142OvEjQXsraDTfk/X/GorDtYxhAgZXKoArzL4F/16tCm6PeZh7yZb11
	Dq2NiVtMf3Y+wwbXUKh9T2RD1smrutuk=
X-Gm-Gg: AZFdTZf3aVjCueR9QVwz96x1B0/h0E0XzmFtCeWin1KSifgCTOdA+iI27hJoGJHbhgh
	oUtp2rzq8i3lxSqPodRPLjaRlFvKKUD2mkfnT1u67KI9RPH2+KxoSphFSKqundOjdBqnjthcSIv
	wuOwf4Yt87mLkvWsKA7W/v7GMQZ+KPYEVSkbyALn+o3+aDVS2VtBRcnTr8lfJ+VSHMxLuLse55u
	wAh1EnFKxfiaFsucCfW8dJ88T1aBeBO8OIi3whAzzED+fTtouKXyg2DItppgyExYGW6oWrwNoh0
	lxwkIoUUMDlRGe3ahTnhHJEHydoru7+pzeBpm5EyVDoS/KDV+hahVXTblYqckdHQKoMlOpxucr3
	mah6ddqlSBqBH8nsmpY0P194i2siB8lqoUZx+GI9yGXjLvMaZCj2cPUoZHnI=
X-Received: by 2002:ac8:5dce:0:b0:560:472f:591d with SMTP id
 d75a77b69052e-5608f483a57mr366981471cf.44.1798511480028; Mon, 28 Dec 2026
 18:31:20 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227101045.1829312-1-r772577952@gmail.com> <azLtoUDlhRWUNc5V@shutemov.name>
In-Reply-To: <azLtoUDlhRWUNc5V@shutemov.name>
From: Jiaming Zhang <r772577952@gmail.com>
Date: Tue, 29 Dec 2026 10:30:42 +0800
X-Gm-Features: Aa3M54p7mdBLoh7p2_W9BqETMJE9Roqkkyviw42DGdjOYv0uLrDZvO4rvtTjpPs
Message-ID: <CANypQFaZuH=0T_SnHWMgzFvfUPrGe1uRhP+V6stw8yqen1UEDA@mail.gmail.com>
Subject: Re: [PATCH] mm: annotate data race on compound_info in folio_flags helpers
To: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
Cc: David Hildenbrand <david@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	"Matthew Wilcox (Oracle)" <willy@infradead.org>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, Dec 28, 2026 at 03:16:39PM -0800, Kiryl Shutsemau (Meta) wrote:
> Wouldn't READ_ONCE() be a better fit? That's what the other lockless
> readers of compound_info use.
>
> Actually, I think we can go back to PageTail() here. It was open-coded in
> 4de22b2a6a74 because of page_is_fake_head(), which is gone since
> 32c440d67e6c ("mm: drop fake head checks"). PageTail() is now just
> READ_ONCE(page->compound_info) & 1.

Thanks for the review!

I think your suggestion makes sense, and I will update these two sites
to PageTail(page) in v2.

Best regards,
Jiaming Zhang
