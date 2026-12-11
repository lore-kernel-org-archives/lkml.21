Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999118;
	b=zLquQVk397YxAQx6YHPL3DmgKxwxFVgNZA2ib++0KQp8Mwhb0Jk2mBSxD8ib38GIVm5E
	 cxpq6g3zeJXxSJROfVf9PIW4rlgVTYgEaW7E/4IkxJcATpfmCvuJSrcsTkgAZB5Vv9CJF
	 UvkwTYehbLV4eJ81wXlXciN7YSHsXR/xQFEHbCYuzIBrMeD0OEM9WosSrR3kuk5a42zuX
	 UEGC/YG2uWuoI6KZ6iRMy1410+t3W3TckOxm8JpNzV6FVBBPZphwTuKSG3gbR/M/gbdJ/
	 hhX8hN3R/Swvr30gQ0L+VTQOXqifcLJt6qOG/PS5O1yfbeb0bgHjLGjVMIsYXF4dE7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999118;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=BIVYV0qtyNGaSj/2lKB30ddrTDpFUcAj2/3+znZ6jw0=;
	b=aShLuNSUbazvVJFkXvtNdWxdCbzcSLQf6Jtsyw+amcTy0hkxk+nDGy3MxS/n8ZDjF7dN
	 CVKpXb6OlqeSW+GR3arn9gBWw1NU8h9VcXh6m3cai7yInvf8dj9r50WDftopcYQiiI03S
	 /OjS8SqGUbXbm8au1sEyQp30WZQQHYam7Q4F2OoK/BFc6c58itWreloPjfDcp8r1cOPgw
	 hZf/1/apzF1hECc4uPpZ9k2XvO5YvCz3qYnVcIgM8ZTyQU/UZL+hDqoyAJtRvgKG17kTL
	 LTtL6G6AlXl1JuHXm1bjt/7u8/HWReoBQb48RiHPnMjKHkt+d8k2t4Q7Xh4biqo/wOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=weRqqDYK;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 406AF606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:25:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 406AF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=weRqqDYK
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-8643d4fae53so500526a34.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:25:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796999117; x=1797603917; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BIVYV0qtyNGaSj/2lKB30ddrTDpFUcAj2/3+znZ6jw0=;
        b=weRqqDYKRiVmIN58eqfs3jGOjmyY1C91jHfMPCr4SGt5tQcsPFsMnZ4xL666KMlafw
         QDQUwxv0Llo7E9hRJDSNtWCuiu70G9HH2iOhB27u99+JKZGQASkSEHMTDygnej+7vTKt
         V+JV+JilDCjzpxY+s0cAcW3SBA+EEnSlhIxf3zJnGEp2ovBWJbhubOZRsd/XRvFhpyYw
         eoQGOoOj8kffSQuAfORBqGsSWa57TbRKiV0YnWMLClf1SgEKnEZ5ybDI3RovhwxtIuv6
         0X0UXwS6h1vAztxnl/PXUAK7F+2LSiUJZ0UCeXkkoGanz512dNP+PKfO3SQv4XtNiPoY
         mXMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796999117; x=1797603917;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BIVYV0qtyNGaSj/2lKB30ddrTDpFUcAj2/3+znZ6jw0=;
        b=u3xIejA3U/EI/wFMqRPD7MZS5BVRW8ht9lr+giDJq+dl6wpKS2BZICartqL5vR2/qe
         mnvGEZBingkrWcdpYFMqRA+dPK6D+wosZidEKJ4CEuNDNyByEgaP2EMcU2ZnICCrS14M
         ADHvBGMbeZBoVwGWrDeW9GwvxjKMDwf5bS+Ts8Poa4nAkwWIDR4s+sULP468/KmcVsCY
         erzCartdQW3GGimgb3GDwXhP2FhnKqhn7lVQRgNV4oF3jSHdLx7oV0q0MPQz5++bJvTD
         apt46kZhGd0kxen/HPA8ZT/SieKVLnWGqTt2RQbIp9pWmNaGeuISxMq/RJiIb9eHYVew
         GM7w==
X-Forwarded-Encrypted: i=1; AL+hErH+23bciiljQlftZLFzeuHpxqE34JLxTESMX2y2tFfPmL4XHEh56zNFjSZMMZ6D5mqAKKRs8PV8TRk/AFs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9kyMHRuAh4qOYCMIL3nAy7SmSuci7f/YNztet5n8ql35Aopbgr
	wA4EEt/aeiRbtFnyPj14GaQWEnDocAvaYx/poo/oFUtV4Riv+RSYvb5j
X-Gm-Gg: AZFdTZcQRUwfYaVwZjfusqZhC2P7koOqhI3WMBZECIoFLGPRrj0OlpgTEfOS/1D+R0D
	8iu21TnO0gfQCMBSi4lWfv5nRP4sX7Ci7UzgeuHuxMCRkVnl56bxcjmekL6eUa5Z4vV1IRvv8Ze
	Mndl/ebIyAqjmGac4V//0SZzOwgTEudjJpZLUBV5f4psSTEFw0oEYn8o74Oqguz6NLctAWHlOv9
	TfLti+w34LI1t4ohCPOPOAvMY7SkmRMRcJg3yOCly3OeIF0wTlmWVPCIdT3+4KCVm2GNNx0giOL
	oZ9ocrC7Cbw+XzTuye2u/vtVYf6TUyLdQFiiI9G5GJou5Oar/hq9H4q226j74mY//c3e1goMsw3
	UI/2oC/tvxpml1U40inPdymGEEZcTaanQEe0JfMFfM5O0rGhDC4PGxpXIiORDDpU4+RhN0wQS65
	nV9PmgBzUGdBNcHj4KoRE1U5/nGxeU8MmhevO+ASsmtouw+lQS6DuOT1EdIYE0baWA5vVakx3m9
	e31qRnZFTGERugSCddwnKQPD+lPb1kJCCY+yQh7M6KgzpBVp9LZbXhrDDZQVQDttmo82ZsOzXYO
	bvKlskIsnIiqcUj/IQl0uzeQTUkhLTTXeFJ/0nHJIWiGEnX/zlaegKcnjZ8YfUrp7EnoeTFHH8z
	70S+PVg==
X-Received: by 2002:a05:6830:3150:b0:862:a391:3261 with SMTP id 46e09a7af769-8645bef95d7mr3520102a34.8.1796999116802;
        Fri, 11 Dec 2026 06:25:16 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:16::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86460d577a5sm1626368a34.17.2026.12.11.06.25.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:25:16 -0800 (PST)
Date: Fri, 11 Dec 2026 06:25:15 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Chris Down <chris@chrisdown.name>
Cc: Johannes Weiner <hannes@cmpxchg.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Michal Hocko <mhocko@kernel.org>, 
	Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	Kuniyuki Iwashima <kuniyu@google.com>, Harry Yoo <harry@kernel.org>, 
	David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
	Maarten Lankhorst <dev@lankhorst.se>, Maxime Ripard <mripard@kernel.org>, 
	Natalie Vock <nat@pixelcluster.dev>, Tejun Heo <tj@kernel.org>, Oscar Salvador <osalvador@suse.de>, 
	Balbir Singh <balbirs@nvidia.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v9 RESEND 5/7] mm/memcontrol: move memory stock to page
 counters
Message-ID: <20261211142453.3155944-19-joshua.hahnjy@gmail.com>
References: <20261207141943.3506310-1-joshua.hahnjy@gmail.com>
 <20261207141943.3506310-6-joshua.hahnjy@gmail.com>
 <axuImGBdCaML7BMY@chrisdown.name>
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
In-Reply-To: <axuImGBdCaML7BMY@chrisdown.name>

On Fri, Dec 11, 2026 at 12:22:32AM -0500, Chris Down wrote:
> Hi Joshua,
> 
> Joshua Hahn writes:
> >+	/*
> >+	 * With separate stocks, raw memory can exceed raw memsw, so memory can
> >+	 * fail first even when equal limits leave no room for swap. Don't swap
> >+	 * in that case, as if memsw had failed.
> >+	 */
> >+	if (READ_ONCE(memcg->memory.max) >= READ_ONCE(memcg->memsw.max))
> >+		return 0;
> 
> Not that we care much about cgroup v1 any more, but this is another user
> visible v1 change from the separate stocks, so it's probably worth
> mentioning in the commit message next to the usage_in_bytes one.

Hey Chris, that makes sense. I'll note this in the next version!

> But other than that looks good to me, so:
> 
> Reviewed-by: Chris Down <chris@chrisdown.name>

Thanks a lot for the review!! : -)

> Thanks!
> 
> Chris
