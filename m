Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797533265;
	b=pPEsUkGIHt2Bw3oC5gpaTfOERW19bWaEvPQb4BIgs9vw4eIrjNT4IUB6+HhLXTWP9ber
	 +jDCjz0r0717RXI1yycLwjtslGF/bexIfTsP07eTqlb4sW0IVGTzVSkfCgufjE+q5Um0O
	 MjIXEVs2CjPeYl6fP/NE9t0vpIbhCftVvyQU+45f0YkwnI9HcLmiMMbhJUBe44uYctB+6
	 WdwMYeRLgEuWygvTdBVi88JUv2XSR3I9dSNd9BVSf0Yg7iEK80JB52vKzIGwYcIA6dSHT
	 Q86vNnOAp23Tkjv7aFwiAhqYX+fPgo0v5bNN9uLWvkmGqUOs9yFVBZdA1y0uDYqXneg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533265;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=kYh184frc1uylrWctKAyOGsmGaau+CK4u6S/ATHN9Pg=;
	b=RLgDkwQfD+lXTlXh+Ma2Xrp3N0Fe/MlKr8ZMp92yC43TM05lFXiTxg5jMT1X5YbLdGtR
	 PNFN/yYg7lsqib1g41xzYP4htWrpl7yPN+a1tjzIBpqP0pSv4LXePOrvRB+SmAA9U+XzU
	 K1DIuk0IVC7SJEygIk422oQ8yPD2atJDXI/RDu79RVG8rDSdd/fl5wKFB7LZU93EeYrU6
	 auoi650cZFF70hEWW55tmqMTt+Se6052xsg3CaiCyV9fuHCnJkUdC1jzedXnkGL7bcrjK
	 lwkU8wngi7mk1YZP/4S1wx8PHB6Wy8Z6ArhvDeodqh2hrS0ORrlXvNyc2WXNO9kCG2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k2WjFprd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.48
Received: from mail-ua1-f48.google.com (mail-ua1-f48.google.com [209.85.222.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 468D0606A68C
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:47:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 468D0606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k2WjFprd
Received: by mail-ua1-f48.google.com with SMTP id a1e0cc1a2514c-9a18c0f51e1so508869241.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:47:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797533264; cv=none;
        d=google.com; s=arc-20260327;
        b=X7R6uXNfoPKKq+I4etqQvq5NF9swbXB8m3PoLatD9vcB26OepQ+A24R5tMJTMvkivD
         7wzZh7rawh3g0iEPxR7OFAxNz57QyQkRpFUJ/WuMfRp2HmBUVI9kzbw8F5MV7UwwFOSo
         9PNn3EmitklznxXAU3jqoSITEk+lJ+ttcsCkQMFFZBFkrq9sjni24stnvq+MId7rh83q
         fTw4aXsMiPkrhsULSvLpJs/FSY4uDDkmpvOn6xlONhLkLBa77FIXKQwv+HnyB9j5UoPe
         pY6CBxIXeBxrDLIo4yGKe2m/Jf7su8k6/LA5JAKRepql+qloEMdui67JozVavj+OyCbP
         zSzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kYh184frc1uylrWctKAyOGsmGaau+CK4u6S/ATHN9Pg=;
        fh=0930CuC8urt4AaRoUxvZ93Oc976B94M3Hj/yxW5kvGA=;
        b=IcnqQj7GFgcblz8QdZ+Wi5t9mGyQfTlAgMdKnXDbinTQ0UNBM1sfG0sKuYWrP37AcZ
         GpeHHlFbQCt6TRVamTjt22eby567mwQTS3EHJsw7Eu9WkSJr1Rtw0q3u73Qyd1Nej5xY
         kVAKdO0X7llgCkq9ByjGzdIjSR1B3ThaHv5LFBGXmuvqteNlxQ4rhrhLpd27UI72kIAs
         T53gZ0MrgPlQ55BH8uLiZ6zF44IUF8JFgaAw6af6yQ+6unXWW/n1W8gUMrkdsG1Gr7N2
         mHxC9gcJm9SEo3SKj1NmBKIMrPUouQZH4FG+V7h75X9OfWI7LH5yw34Wed3ggAZDkdn/
         Dt3w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533264; x=1798138064; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kYh184frc1uylrWctKAyOGsmGaau+CK4u6S/ATHN9Pg=;
        b=k2WjFprdhR52equG1iRTQ3WCDiI1rSnNKiYEUA9vJ5HD3cYq4yad96Nbbtu33FoagQ
         H099Lg8GSW8KNqbQ68IWgvzubmnENuQt3jlwaPDS4H0Prb+c07LtLfbEpoSpRNFf9beE
         h2sv/6Y0cnxyvMavPlePSdbV2w32lYs3bUTbVDTdbPZ0pAMzeUiUG9viNGnjFy/rcPgH
         lrQjzEVbqsaq5ylVs2U3CspUlWlFHlggRQfcKeSStMOef77hyIsLcEA3z84qUu1IBqKJ
         dE111Z/10NwSNzdRbtw2SABG/VtZq7mP0EhKJK1s6/Z9m9eNeUMFYvYpdnHmeTJQkKNv
         btIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533264; x=1798138064;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kYh184frc1uylrWctKAyOGsmGaau+CK4u6S/ATHN9Pg=;
        b=QEq3cGfesMnZLVSbCH20APgvuvEpXvhVri2BnjoI46WdpzPlXa2gvxyXxQo6qVeR+d
         1FTRHNhPAjd5evtd9tfhDPukeDcyvZIqQ409Vc5Ldj+AYtKYwmBG10F7Ns2vgzoI0qCC
         sf3Ep/SnMiIYljeOMSw4YERrGYG/CYWuM4w4VWDVXJul8ULi6P5VeK9wlQ3sRzn1c9PI
         7LugbWZ2RDcs3LExs+As81qQ+eHfwvsgkS1ACJhk5Ej7xQiEReZB6iIGwY1RxqLH6zNc
         uIirGwigl0/lSgfkugj5LjnuW1MorcdRYIjEBuVGMkgyDy7NQbpg4+qjad4Zg7TvtViV
         74FQ==
X-Forwarded-Encrypted: i=1; AL+hErGshouAHW6ks9yv7vLZmkWsaIh64WzfIvY4Td9nTu7yWReZP8PTS6847CUk2rJJ7YQzn/DdX1blwSUvEpg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHH6t1OrMDfjjX9hgwr/7lt9k2EgLV8fr1D196a1IHkHx15eLO6
	ggk5Bwst1F45q8zAkBSBItse9ElFPTArlZt04HWl1h5yqvpyT7xl9PLXwGjVZZvnGImLYrK5jFw
	mX1N7lNF0e2PO3F0fbLo0Jxd/r8v11ic=
X-Gm-Gg: AZFdTZf2NWMaRqoYCmEsQznLPGU4LH7Y9I6fsuAfs4vMOG/YVhcQ/6oQ8yIMqk9NIS8
	VEVTeaFqYEDBYkY+9dl1Z3KvFG/7pU9iVdxCU+wivJtCEQqOSSMyU/vhYVDze2cTD0HetI0VXHd
	RCMEpaZZO91MNUC5TwwthYYPYN8ipdES2FGusAbH+Yl2tl+ztYlTUwQzaxnJnsLby+DUfdCF4D8
	cmFS8PzkENu5BKESRgskmHwZWIKlXe+5r1/mqsWiJG0t0xUlge6d308AcmLqo4lhKcgtRnO4ZOE
	cBHbzvpYiRQrFEaDaxkiGFmG7v7W9oLLIA6aPWJlVxvHo/SK3siehAPWuMbDvkn2xYyD9WzCjUE
	pC9iYkZwvte8dzmEH1PqfY5ewvwxKXiSGU5HgHNXZqdxWa2wkOpTMZiWHo+FzO6oT6Q6y3xG9LP
	cNzE6vSZcRlv76LWGw
X-Received: by 2002:a05:6122:3303:b0:5f0:d45:46c with SMTP id
 71dfb90a1353d-5f1bfcd33camr1645017e0c.15.1797533264183; Thu, 17 Dec 2026
 10:47:44 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-mempolicy-fixes-v1-0-25d5529aa0d6@gourry.net>
 <20261211-mempolicy-fixes-v1-5-25d5529aa0d6@gourry.net> <20261217124932.500509-14-joshua.hahnjy@gmail.com>
 <179752627825.2329398.1424373411132672183.b4-reply@b4>
In-Reply-To: <179752627825.2329398.1424373411132672183.b4-reply@b4>
From: Joshua Hahn <joshua.hahnjy@gmail.com>
Date: Fri, 18 Dec 2026 03:47:33 +0900
X-Gm-Features: Aa3M54qGgHw57EOKSzmBzlYCi5zQRD67XlXHLIVrQinXTiGQMdWMEnQvSpdXb4c
Message-ID: <CAN+CAwNKUPC3XoWc995veExP9Y1diG+k5xrXvj4zzdvZkdJF7A@mail.gmail.com>
Subject: Re: [PATCH 5/6] mm/memory-tiers: mark the access-time mode read
To: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, Rakie Kim <rakie.kim@sk.com>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Arnd Bergmann <arnd@arndb.de>, Feng Tang <feng.79.tang@gmail.com>, Michal Hocko <mhocko@suse.com>, 
	Wei Xu <weixugc@google.com>, "Aneesh Kumar K.V" <aneesh.kumar@linux.ibm.com>, 
	Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 1:51=E2=80=AFAM Gregory Price (Meta) <gourry@gourry=
.net> wrote:
>
> On 2026-12-17 05:25 -0800, Joshua Hahn wrote:
> > > Use READ_ONCE() for the mode test and WRITE_ONCE() for the sysctl sto=
re.
> > > The test needs a single mode value, not ordering against another fiel=
d.
> > >
> > > Reported-by: Sashiko <sashiko-bot@kernel.org>
> > > Closes: https://sashiko.dev/bug/linux-1857714f-15f3-4df1-94d1-d4bc147=
052ca
> > > Fixes: 33024536bafd ("memory tiering: hot page selection with hint pa=
ge fault latency")
> > > Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
> >
> > Tested-by: Joshua Hahn <joshua.hahnjy@gmail.com>
> > Reviewed-by: Joshua Hahn <joshua.hahnjy@gmail.com>
> >
> > Not to be all "this isn't caused by your patch but I found
> > another bug"... but  I did run into the same data race in
> > folio_can_map_prot_numa() with the same value changed: 0x3 -> 0x1
> > warning as well. Maybe we can fold that into here as well?
> >
>
> I'll see about adding another patch if i can reproduce, unless you
> already have one?

No plans for me ; -) Please feel free to send a new one if you would like t=
o!

> Thanks!
>
> --
> Gregory Price (Meta) <gourry@gourry.net>
