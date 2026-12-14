Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797248154;
	b=PjrWitSH+eN+vQ0sm/VBleU0wTLA+OmV8mixtJRW9aU831cV92Reg2L3VhQePQptGG/S
	 8GGHN5jW51IuW2OF7KQSYxZLNheOllpyj398CfN21IwwyWOtYIYP3ZAu76YxwL1mOI+TZ
	 86PRyJdj7t4hJc5WxYG2vgQLFDXh12JMIJg5Fv4btwwPMT5I1ZUYYfEu+i0WH3dJct0Jf
	 QWnYcypqVCbdhQKh59c/Bv6BCVNQm3DTipged1CNgmreM2R4cxDIymNRiFV0tD+CF74uV
	 7f7fQ+6ETkwn+kALYqAx0P/5ghOH5jr2PrAkY3veI/gL6HRiF+HcTDqU2OikrloFtdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248154;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=jxRgZCPsgAoaYZRTWHP3Et55U/6XuCqDmrULn4ckXas=;
	b=QS7OWT66aXSW2uo/F0FowLqQc+spEqihXpkijKgFQ+P8W4pLsDbkvN/dYvXKzeWZuupX
	 tprYYevREGIkuVIlS1010oWIXx6bMoX8Llhzqa8THzOjQbTBXE/uMq7Y8gdRZTIDepOkH
	 2uU1y2uIXrn/K4UO/zKZnKTYELvhQdEJsc2Fs6DV2j/WzqSLJ0xRXG5+9zZzEzUryszv+
	 ykBHLRAu5DWWnNSdKwYeQtIJLvBOzkeGLIqYVAt5eQrDD/N2xgsLzq9ghlcffwN4k+MgI
	 aTd+CYley4C+BUBAgaN/383W2qUEfI7Mu+BiKVZ6LvFdI8wHYTx744UT/JuQusRJk2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qmr1z4+q;
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88B00606A699
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:35:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88B00606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qmr1z4+q
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-5366ae57896so28204561cf.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:35:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797248153; x=1797852953; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jxRgZCPsgAoaYZRTWHP3Et55U/6XuCqDmrULn4ckXas=;
        b=Qmr1z4+qFACjg/UmzC/57SkbLfRWv+5CYB3u5X5XLwvIqjZakl6MavTi8bPuCR/d49
         BHIuXepSbNp/93hvcV+feU1JKkIXcJ4G+5QXj7kmsB8f0C5s2otaquzHIRxY++HFSlGS
         OPdtGLnQOHCJseVqAOjaB3K4NXRZfDxCB3JJ5Zd/uTuotbO1v7jzWHj9tOpcYMs8+ubr
         8UyrazCbgeaxp5VBEOsIBhXkExawifUKX5+fGPPNP0lqwm28uZUbYseOVqGFZB7AqhDJ
         uU91a4ZguosPa0E5PowqlzdGf5ZHVQPOEMnhg6RbH0D9GWq1T3GA3Dny1iWdWriEn4gg
         dX7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797248153; x=1797852953;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jxRgZCPsgAoaYZRTWHP3Et55U/6XuCqDmrULn4ckXas=;
        b=W527Dcn57tcgoEkGzgAGPo4UDTW9CB6Ti5kqxOD4K0qZ8KAEsCitLe3xUzWc2nnCX+
         5I+EPFgN7s7oYZfEpg1KRYSIpwTBbpHvjF6uKjZAnRFKwNJvI3BGPqsYMhmTCEwyh7ax
         S7W2xXOVKln7pgT/GZtNWxT30BO+01xMHpifO1lNw+GEcS0W55mE4pj8lO9yAMNUN0Ll
         mbj4unZHyTrdWteAz5/ql4r+Zqj5rt8ZLgNdVcgB4VT+TOYhvjI0nOqeFQrZZAT+bfAm
         OYauM6n39Hjx1YYkDfJv+7fE7aZYE+gdHAh+Fw+79BhKF+cgTxKjhyUmwPb91G8VWd91
         k1Kg==
X-Forwarded-Encrypted: i=1; AL+hErGoih5GIoPRo/mvsE90aImBQIw7GOHgQVegGcBgGSEVABRPiepIO1hkkGmvud+LP0YAniSQWF53b8FO1BQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8fWZsKx0sSuZmk3wFkFejyGqfiGFF7HOXfjHRzbUWg18vPUrQF
	apSaeWoaOFRwENOoJRp9700lvtYe+aSfzLhThemRbJZb/abKANOTyqkv
X-Gm-Gg: AZFdTZeplP+5OOdy3+RfK5MYYcHRfNwcMWPja88nEuDnB+E8+VxcM0NxIkx+kopOx5u
	oRiCnQZ6rIuasos1plz8m2kZpb80OHRabW4Pj+JuG9C/pUM6Zgm74TOk6au8xVWjwLM+g8o0aUb
	ZLK6vLxvTtTS2Uk5oBvwM5rOWDsntpxMeycFgME0XGFnkot+5MN5avt5AjRtLGUYxoJ87iF5Qxj
	zCDE64GUBuGiP6lge/rnfsa8Ff53FzEfR0GdsTW4O5lzVGIWCzKA/1k93pgOTc03J8f6TlGVJMO
	IFVCANc+BTLDRLYkcSkl9PIrTKBOJwRYunq6fVzvd67RJ+HsCE8sALSNcXtV/wVj/zEBznyzoli
	2cKQrn+DjbkhciZafCkucYsjI0m15HuVlY6m6kpMHBbmGPik7nPiuordvkVMWvkkGVPXGOdVqSH
	BffMSVvPi9lvvkFjAjDuibUYlFM4zyGXpZaeewOTqad/j/Nvl2LDNihf5R0Kfr0ZrKrD/NrnrjM
	fUt35is7GOlSR9Lla/AEaWQL5Qvnu0lLwWbms5jY/uC5lW1H+pd8hfpcvR13GANDYRX3LuUjuzn
	ZaA6Ro2rOSiAOgXwMNKDvo37l3lJ60zmb8XB/5iwDx7lG6lnb2T/eifT0vNQ
X-Received: by 2002:a05:622a:1923:b0:55b:b758:9c4b with SMTP id d75a77b69052e-55eab57442fmr96456541cf.13.1797248153483;
        Mon, 14 Dec 2026 03:35:53 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:12::])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92407bda661sm33947446d6.19.2026.12.14.03.35.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:35:53 -0800 (PST)
Date: Mon, 14 Dec 2026 03:35:52 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
	Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Arnd Bergmann <arnd@arndb.de>, 
	Feng Tang <feng.79.tang@gmail.com>, Michal Hocko <mhocko@suse.com>, Wei Xu <weixugc@google.com>, 
	"Aneesh Kumar K.V" <aneesh.kumar@linux.ibm.com>, Ingo Molnar <mingo@redhat.com>, 
	Peter Zijlstra <peterz@infradead.org>, Juri Lelli <juri.lelli@redhat.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH 1/6] mm/mempolicy: respect the size of the last input
 bitmap word
Message-ID: <20261214113136.500509-2-joshua.hahnjy@gmail.com>
References: <20261211-mempolicy-fixes-v1-0-25d5529aa0d6@gourry.net>
 <20261211-mempolicy-fixes-v1-1-25d5529aa0d6@gourry.net>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211-mempolicy-fixes-v1-1-25d5529aa0d6@gourry.net>

On Fri, Dec 11, 2026 at 11:38:37AM -0500, Gregory Price (Meta) wrote:
> set_mempolicy() and mbind() can return EINVAL for nodemasks with nonzero
> padding beyond the requested size. On a 64-bit kernel, a compat call
> with a 1056-bit zero mask ending at a guard page returns EFAULT because
> it reads four bytes past the mask.

I the issue is actually even bigger than is presented, since the window
is not aligned properly I think this also means some nodes aren't
checked.

> Validate only the significant bits in the last word. Keep the backwards
> walk word-aligned so it also checks unsupported bits on small-node-limit
> configurations.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/bug/linux-63f6e8fb-3a25-4aa5-94b3-1e1eaacf85f1
> Fixes: e130242dc351 ("mm: simplify compat numa syscalls")
> Cc: stable@vger.kernel.org
> Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>

Looks good to me, have a great day Gregory!
Reviewed-by: Joshua Hahn <joshua.hahnjy@gmail.com>

Orthogonally get_nodes() was pretty dense to understand, a bunch of
bitwise operations that I didn't really understand :p (but maybe that's
just all bitwise operations)
