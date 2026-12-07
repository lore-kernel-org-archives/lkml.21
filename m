Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670391;
	b=KFme4bYL3DMQ4Y3EdjfFIzH5wg3U926Wnq0t6E4MDklNzEj21A5ByERjq9jxMxNV2bl9
	 2WvbA31RfRYxGiORPgQzyzXC55l+/MUmrQtlTCVTEfzwDieJV5QaRUkx2R/EVu52JNJkb
	 jCF9cF/+2tPFUcW13xWr54JtyxF6dlGLtzvCFFtpFqM9pnpCC+ZUJanaI0BwtIf6Rxxii
	 knqRAEEgulmF9i4+jCaq4N+uESCxcn1tteZ3pFz4aPJJHSWq49GFWzkwVHx6Mu+6I0haH
	 U8F06hgnSCLfrbfbyu41owDCCNlfCH5AYnqm7RroJzDA5AQ5CDYiYEVbK8w7yVZbkkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=0OsEWlUcUFOUrju+rV4yYjTq9jiskw21O5mL0QnkspI=;
	b=l3rrNK/Kif00Mx1I1LpA79t0sIuW4ioN3273zSFF9nhzLeYJ4ZvvTIboOHphaC5MFZaI
	 v/8eeSO9m/tse9ov3V0I2HlAb6Vjn1pPBnr2r/vYSIDBzajGzjpwZlwKwC5m08T4cotmk
	 bnF+RavS/YtyPUp0ZMVhAAlTCuxRDQ2zL2rWgscb2wYgc9KXsWyf8gcYkUjfZEOF8qUm4
	 ecL3akjdSxD+FUXN6gICN/ip7J9NyMRI9DyPKOvJtJDnTBfopNNzlkc+YwOq7Co7bvcGd
	 idv53cCUwhIjRH5tVL2VTHRheUrMsMI6AghDk7o0n90RdU3pqkShugI6W6YmB28vDXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b="X+/2tStj";
	arc=none smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AA25606A32D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 19:06:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AA25606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=X+/2tStj
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b32daac9d7so1436637b3.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 11:06:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796670390; x=1797275190; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0OsEWlUcUFOUrju+rV4yYjTq9jiskw21O5mL0QnkspI=;
        b=X+/2tStjOfeqwhlsdnDd6kDPCst//8roan59+8FC7F6uctiIYc8vy2ODTFtPXhiyIU
         wh5zQ3JF2vcvxoeEksmpYlmvUwj7/5pDEZHgW7FyOmdQmHTuC2MA5f3ccztjStt4XwId
         cHquk60f+iTSkN13El8QBr5lb38d/6rk0TEaA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796670390; x=1797275190;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0OsEWlUcUFOUrju+rV4yYjTq9jiskw21O5mL0QnkspI=;
        b=ia7vOqE3FTvv20GnFgWPDwlCfPlKgUr1Nn3Eer1y3ZBBDJNbWdFRiO7wlNu2aqjA4v
         tcEdp2Z67H9F7ASXDR2FzLnqicTmtXN7aPUnZoJ7T2FUU8vybJlY3mPBbRf1Xc+T+bti
         LtDUyX/M5euylO6GVJ2Mi4QeAoqhIU4iB1qv1/FEXVbWLDCMNOvaosO6WRE8LSVieiXw
         KxJRwE3piqmm04mvk1KlNNIsjD49vuTN8/eAoAR2n+5ivaX6lFnAR5/OLPYzlYog8dE2
         zXldp6wBonkGus5oVlqYDZH1MkR4ljaqGa0Kla6uZwxEr+Yt8aO/vbGQSILOV6yCpKfs
         TMmQ==
X-Forwarded-Encrypted: i=1; AL+hErHOUSeqmWkmPhMlbQYz8shVWrnK5YzJsx0Iky2gtl0B6VmRGiR/fS0bpkaj6bFZjkAgXVM4mf/mfiHmjMc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFMgAN7meAWPutJIOaC29pnsPh+LgUGw6rxrHCbdhttF0nsqm0d
	6+plzU8Bk4r9fmQv5aBL3sysPQbiAAh5Csefb6knpK+2mDnEokE9LD/odttFdIBguQQ=
X-Gm-Gg: AZFdTZdLOIuPrSciMQi7BAAMCRU9Vqlytdupn0VNEs72IkB3DWfi7T7/Wn0c4WZ/8gL
	lHucBQJViWCG/1mEi3fHU8PnSfCWsdRrY3gL1SqNtV124njgUWCf7TjoqvH+qqfgiDatQnNtiYG
	y3L77/AjheUd2TjgZakTfvabvwrhdbeDJ6TiHZT/A3cfSNuz2fmJMqx14SrWD3BTGjIsooZShbA
	kDbYkp+YfVP8Ikj0TqdO5Mgvmp+srKhebQCSyR3mqyZ1G2JMG/OOE/wJsJchw30qOnr1g2Z21KT
	OkJsugt2gcC1ZhcPNhhQyQ6dOcDMYKsWYOjSqrojY5z/WIZFzWDLWLusUfWkj5KARl07xWZOSbL
	cbgpbRd8IrmhZYouqUor/JVV/6V78VDeQisis8BT0wLUfN33UQW00Y97/RbmI/gsL5czT7c5xjk
	mDodtFWu6qbetOvCrHre6z+sxnAWRIdUiq1IXznp3gmjHTRJa/SPX+UjmHEHsT3AjAbodhbvKSG
	WnhW6aLfyApYg3a6lTk9IyuHDnUhXTXhxD4iD34mmx1MECmiiTl3PcD00VgII4V2lTbAw3YZe0a
	2mtVBKnpgC+HhT/M1LDLe1fzs0ZpiNKj+6NIEaiAeXacStyJs2Xm0awoKRIGw7S92P1L9n474+N
	qFjdWfSLiePypn/hLJ2QyqgJ7G4RpiZOObNOfeYIjXeDy+0zIr1MJ4WOUqdWyXB/DNCeQibHOmx
	4xoDRf/a5E2HYFCVOi6bP5PyWOLsiSDlMtLqiaGsIAa3rJJi6p8zsBztHmwfhUobyE1d/my2Mwh
	KKBB+BQ1PqZBdj4MiW0Vt50mXsdWRspistqUJ/nboeK
X-Received: by 2002:a05:690c:c4e5:b0:8b4:e4b5:485 with SMTP id 00721157ae682-8b724f169d3mr2029747b3.32.1796670390374;
        Mon, 07 Dec 2026 11:06:30 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660868dacsm49872287b3.8.2026.12.07.11.06.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:06:29 -0800 (PST)
Date: Mon, 07 Dec 2026 11:06:28 -0800
From: Chris Down <chris@chrisdown.name>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	Chris Mason <mason@kernel.org>, Paul Moore <paul@paul-moore.com>,
	Kees Cook <kees@kernel.org>, Willy Tarreau <w@1wt.eu>, audit@vger.kernel.org,
	sashiko-bot@kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v2 3/3] mm/util: make get_cmdline() and /proc/pid/cmdline
	share one reader
In-Reply-To: <9dfb81c6-530e-43b2-b42f-08106cb8c293@kernel.org>
References: <cover.1796349991.git.chris@chrisdown.name>
	<4e25716adf168f4c59dc0ef1d2caa889f1b4e1a2.1796349991.git.chris@chrisdown.name>
	<9dfb81c6-530e-43b2-b42f-08106cb8c293@kernel.org>
Message-ID: <axcDtICQv-P57oKY@chrisdown.name>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Thanks for picking up 1 and 2, much appreciated. That sounds good to me,
I'm happy for patch 3 to wait until it has had more review. Would you like
me to resend it as standalone then?

Thanks!

Chris
