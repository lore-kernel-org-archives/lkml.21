Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796571635;
	b=w6gk6kes2IPSJD5WmDlKqQj97MvGiCstBlwCh02UU4BlbN3QgiW97yiI4HIJgYftzWjv
	 9Zsblw93AKU+uiabO8Ns6SvBlJ0uL+Czl2H0dnKqjAiermXUONc92iG8yLszrYSrX4YLl
	 eQ8NJASx5T6z3PIPGQw5TaCIpJXAg6eh96T+vVZv/iYY3rjhfVQNBLvRobXVf2dydUNJh
	 dZp6Ixb/zj3VC0jgfdXCZOi+Y3tr74mu4P/djgLG4OQY5pQ6G9cAG4gPkYBP32n6HJmry
	 mna6Nae8Nsqkn5B3aBpsMxvHuaM7GJP5c+8n7g4xjMMe2fqvBqTh4oIOcfUccKQ8LxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796571635;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=iP8TadhpdJf190gtinJBfENDccGYBlyL/KVEiP/VtQY=;
	b=Tox6U7Zmdg6vT+aSnNQYPywHJ6uu52Mma1lJtrP8cJUbVbxGcrjz2okaDyPgO/nBEViz
	 wSDw6BmzzqOLdxV9YJ84LCrf1hnoVu7syM4ooBNXXcgL54qSpMzJ6drsZJBb+8LJ+D6M3
	 Q+zM+xEnVoQxwIOxdibN8cqoq1IJBMmdlLccjBEAgw46KddaaeHN1IVTbc1jpgHZyEptk
	 8U9uqf3vxc3oCpDqGlXtyUHWd9hhdy5Dq6tGQKFFs9zoL7/JWg7csxWo4iR43gP14j6xs
	 cH4EzPOXEEu6uC/QUg4BukgkKP6jQFS8pTHrAIZPuI0KFMKnOXxDGKzHJ4YjE5A6zgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmpxchg.org;
	spf=pass smtp.mailfrom=cmpxchg.org;
	dkim=pass header.d=cmpxchg.org header.i=@cmpxchg.org header.a=rsa-sha256 header.s=google header.b="kCREvz/3";
	arc=none smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E371606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 15:40:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E371606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmpxchg.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmpxchg.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cmpxchg.org header.i=@cmpxchg.org header.a=rsa-sha256 header.s=google header.b=kCREvz/3
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b5f67966adso21344327b3.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 07:40:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cmpxchg.org; s=google; t=1796571634; x=1797176434; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iP8TadhpdJf190gtinJBfENDccGYBlyL/KVEiP/VtQY=;
        b=kCREvz/36J/7mmUbuiyKZzjuCMq8MwaeuuSia9mUW5SKUN/1YGBNDyAyoaQCco6wmP
         NgZ9nlSfEMr9zhb4GrpxF+qTDX4EJvLkFzj1ZkJkLTf/uk8Mmrsbj59ycwTqn+MCydyH
         qqcL/BLSOI3RIK6W1HIazsAHtBD+VBnUFPjHmGb3a+GPHAGL4Z0S4JuDui1Yvx8cTIFl
         hHl3PbpIQQZZ/a4LyOmlx+/l0RlJqESh0rTu00h57cmqtZmrHl4PFL1dW2gcBjFvM3gP
         5f71coxiqAo5FH6A7b5QcODrKLHoMIOD3Wmw3pQmYbX6U1QyD2WQdg488U8UJwSt/SL9
         iXag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796571634; x=1797176434;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iP8TadhpdJf190gtinJBfENDccGYBlyL/KVEiP/VtQY=;
        b=Gtog8Pab8fMqOnl37beNLKZJKxjP2L+foIDB7bkkb0FFqxW8YaWnyWBcAyLQq0tMfv
         CXq1H3ToHW/JeNY+AmBIIfsb9npsWA7lxG+2tL9nSP+HPE5Afh00pHZxEz/jnYvlFpi9
         pL9Xiao/99MEhB69D1jlYA+DOIO3w4dfRUPRLDYM8TLeKnxzodB0lNxxHj7f19Xx0DDR
         2CLeocbV9XtmCZMG9otZJcOB/b4OaM0bMEw3AL6ZnQCWGAcR+JBa5eUX33EIqEaZhUln
         Yevhm/TMt82d6mynhO2YRpNlTa3lviEOlEofWtE3p7r5Fm7RD63aISSIwbX8hr2qJRhM
         4o/Q==
X-Forwarded-Encrypted: i=1; AL+hErFLTp90ToE5s5RdOrcdDsSMh6OFMizpnrANwExEpwFeo/sBsUTOKACr+++bWIPdCZ328WHRuz9JIOQmSpA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGi+F/t28j/MlWpecqu7sud2j2uS/J44ReO6hl05lACU/yoAi5B
	1AZI+AGOoNFOEcziVvvI81bEeTue1kd6/eIq5Qc/Hu4wrqopm2A1g8iD6RFUCSZkqHkXWrFc5OD
	WONEh
X-Gm-Gg: AZFdTZcpNXr0zA6MK9Sq9L3tsoE2CtPmJlnW1Hspf/KXPMmBKEVP13QbJ1Imxa9eg84
	vz8vnkXGe0LxdoMlWl/792qCztECjjvDmpik74WEW6hr4KFCmgHRd7KUZ+dArw948wVdfwIABqg
	nRe4qBQxppl5DuNNW7mJuEeSBc3BNiWh1MVvB68XshbTIdUPJYYxrEL90vN3Sp8p0ZAca81kWVa
	5b1x/W3xfGwqAse57cuh9Shpg+0CvYgUAkXSTWniy0pBOUKQop5a7OW+y5a1F1LMr2/Z4rMJoCK
	uX03pnVbB8I75xg+tCA+Gb2foTuXEKx06TbapqHp0inc5h80gdVVYojsdf51WqixJ9PqOs6vKNN
	9XykG243A+f4pjCpSf8LHE+f9lINWZ09HTW0SeVNXSeGZdk4aXD2pL/u5IqIb3jg9JUdPdmmPQK
	BJzfvu/dOAg3irtO9qZMKBos9KwS+s7LCsAj7TkaiKiNP+rRts8y+r2v4TckvlVUWrKt7Td13Js
	OlvlcqvmhWStEDk/kHZrhgYo73S3V2zaS4IBsLZeI8H8g2UFvLfcdfrhYtwTM/fU1mg/fcGOnY8
	DLHZoQ9HVobIN0KAoJ/YMZDcvg==
X-Received: by 2002:a05:690c:650e:b0:8b4:d6ad:563e with SMTP id 00721157ae682-8b660d963dfmr36823357b3.52.1796571634299;
        Sun, 06 Dec 2026 07:40:34 -0800 (PST)
Received: from localhost ([2605:8600:200:dc6:365a:60ff:fe62:ff29])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660d5c3desm34121597b3.23.2026.12.06.07.40.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 07:40:33 -0800 (PST)
Date: Sun, 6 Dec 2026 10:40:32 -0500
From: Johannes Weiner <hannes@cmpxchg.org>
To: "Harry Yoo (Meta)" <harry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Suren Baghdasaryan <surenb@google.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Zi Yan <ziy@nvidia.com>, Muchun Song <muchun.song@linux.dev>,
	linux-mm@kvack.org, cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH 2/2] MAINTAINERS: add myself as reviewer for memcg
Message-ID: <axWB8KvF1Ym1Mp5_@cmpxchg.org>
References: <20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-0-afaab853ab3a@kernel.org>
 <20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-2-afaab853ab3a@kernel.org>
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
In-Reply-To: <20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-2-afaab853ab3a@kernel.org>

On Tue, Dec 01, 2026 at 04:04:19PM +0000, Harry Yoo (Meta) wrote:
> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>

Acked-by: Johannes Weiner <hannes@cmpxchg.org>
