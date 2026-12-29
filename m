Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798562514;
	b=oyzh/S9SxILS1OQMdN57FbEeWsOS2vnmKabwNcTcHfQxDmYJuYTim5RT3dnRZruB7d0C
	 cU0Jc0SdRMmgivznnpPSvf55HNPVtAUJkq9UdmGEhMTOH+nyOoJcE7tMMk6Y7cuYkYYRG
	 p/o9Zc1WSlSaPuXRvxYAsfFiOfC7QF539eW2rMk7O8Tpmt9VABGFLZyUaiDb8YnVhqKSW
	 tUbI1j5TbxozpApPwRsAd8hnDC9fSirsd6tPdnKgNwXG45WopjDK1bA+yh9mDveEEkRwm
	 OHO/9Lyb7GQ5PTIOpBrs7SGz9gr8wbq+Bwt2jdMfevx4+nLdDR2JaK5g17LWbW+DO5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798562514;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=KcA9LJ07h1hSRy/uCSrE21pokl/oF7V0pyjIKncmc5Q=;
	b=mXV6qhsnikrod9VkkDgZE5MkHlEPzM173knB4ITgquisY9ZuAyfuL92eT9EajOa0s6Uy
	 KEiDqXVfWdpQGPZsoUvJPe6njX33WpJoBM9OOy8zdNHRjJuwhIUzhNmz0N7TjuRYst9H6
	 7XQb/rKPVZZq0NZc1MO+w6cnDOzOS2p4U9nxvEREH/3giN7U6VOWCRwXCcGqxwr9L49J4
	 GpbtcyH8KLP6qnVX3vxTRBt0ResbILZGMtbpZFG8DENzBladNjeqLOYZ0nDCT6UFvxhwR
	 zNB+f7PE+0plmJIJ6m43J5Osfg+YFi158iD2vl0eoXGcY6w/9EjauKUJOH9+G6TSnow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=sMkA30y1;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFEEA606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 16:41:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFEEA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=sMkA30y1
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso53182345e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 08:41:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798562512; x=1799167312; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=KcA9LJ07h1hSRy/uCSrE21pokl/oF7V0pyjIKncmc5Q=;
        b=sMkA30y1m15PgrEhk7smtxAs5fUWz3W8cCruztGgE6k/Xq1XE8biZ+3R9pTyDkiVtF
         9EqBdkiqBbIk2lzufCm6W60OHrny2Ve38Ac49JQQGdURMTdbf/fLiDIK50k/EmkzLnKn
         PpR99UqR5l+NI0MDSrM2UKqrfrkS2dndm92WQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798562512; x=1799167312;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KcA9LJ07h1hSRy/uCSrE21pokl/oF7V0pyjIKncmc5Q=;
        b=mgRwfOsuYaOpagprnRKJAvdNxju7ePHh0GVh63dPuGVcoRj3owqkryx3j9rjPfS+x+
         6EmMPRO0r4rP1Wf31q8nsMG/52/IRCgCPWshL5tQii6SfqZ98U79O10qGyrN65VapX0c
         414bPl6PfiZom33lvimqWGilnsJqbtFuXD1Mf3clR0fOPaVUfzn4G0vnpMXyqybpmr6a
         ldvYH8JHYf/sHIXPefE3rNreHL4yArKQlJlrAy9XPaHiI8oa84E+rpnp/27mW6IawyT2
         3BsbjPvPJx4LwGocpWoGrT2kEMS03F0iG1w22E7v/q6daXtXLUbIDusMgct212M9jw3G
         Yc/Q==
X-Forwarded-Encrypted: i=1; AL+hErE1GQn3kd2IWBuPXocKMTizp3GugLdPuXK0lxsoZhdXl5r1e2a2qcamEehX0PHCQVOJZummwpOfU9o3mnk=@vger.kernel.org
X-Gm-Message-State: AB4q+uF96PIAZwW4pLnnfycbnVva6/p/4l/zbP5KOw2Iq39ZiQKflqhh
	Myiph9MW2oxpgwIZhGMWQU/TFSQEkn37DCzgN4yZpvgXZBGRGjZPbv5ftYCLCcJBDmZO/Nkv2vr
	xqABp5pQiNg==
X-Gm-Gg: AZFdTZcipLHw15thS5+gPsicmv7ek+TFjX1JnFB5zSoh/dWPGncx9bB5Q+LbeJXHxQV
	b/rDFiREAJbf6E03xmkSgcx+GYJ82XtDXQZAOKIxoh/fiDB5bVAII0IQ0xCB6vG3W/iyVHZotJy
	/c44itp3Gnbp2d/Y9W6W9NPFbJSNN5Iv3dGYfxlkCKmi50zZ6JNfhz4kCRd3cV5YYAaQ0prztKP
	H6ev+CFUH3FWnZy6F302G4t8Y64KFHm5w23ZUL6X01OMtyUB5tHVk/zR+CmCdc9lRL9GMacPO3t
	hzOvdJZd6c0VaWQEVLcejwqMPntJ6ivvOgfp9FXF7x931/Ty3uw0uA5WgzeepXMhZRA0g05eRQe
	tZ/5hdhMrMJpguwdk6rdpluATlt6U2MpDlBabKko0vz2YfTUB4hTq7U+nLnhkTMkDBXv3L6vBcA
	mE1XMvO0/J2Pnm2KP2a4iO1NHXhaGPoGOXTyJBahiFZgg+axwTjKTNg4p5kBNy3WQOPLUtdAVXA
	PE5wkF7Sgn4gAjILE9CKyHdt8/EsSIVppF6J8M1I7P7Q/C2EKrQhhLRYGVyemPzylopUR6vppSd
	/dspvFx4qh6t37tdjuQ/us/wR6Bv3N20QgB4xl12a3qkcrzZm/I6qoVotttueMJcDtHdRE9emtZ
	VwGfU4YVKNapfvXDateV1sBLAngKjk/6yph0TwVeI7HdpZwKXdd6+5e2SadhEk4H+e4QH0x+iBA
	S6VOHilv+zUUd7lEJn4j7bpdzGUVDGJy2ngp0i+i2GyY7d2BO4kwQw5kWeNcvuFDxABS5O1LAeD
	3aJ5yiq
X-Received: by 2002:a05:600c:6995:b0:4bd:a1a5:4503 with SMTP id 5b1f17b1804b1-4bdcf80943bmr369250545e9.0.1798562512205;
        Tue, 29 Dec 2026 08:41:52 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a06::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdd83888d2sm452776235e9.4.2026.12.29.08.41.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:41:51 -0800 (PST)
Date: Tue, 29 Dec 2026 16:41:44 +0000
From: Chris Down <chris@chrisdown.name>
To: Barry Song <baohua@kernel.org>
Cc: Matthias Goergens <matthias.goergens@gmail.com>,
	akpm@linux-foundation.org, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
	Lance Yang <lance.yang@linux.dev>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Kairui Song <kasong@tencent.com>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Minchan Kim <minchan@kernel.org>,
	Oleksandr Natalenko <oleksandr@natalenko.name>,
	Brian Geffon <bgeffon@google.com>,
	Steven Barrett <steven@liquorix.net>,
	Suleiman Souhlal <suleiman@google.com>, Yu Zhao <yuzhao@google.com>
Subject: Re: [PATCH 3/3] mm/mglru: wait for a memcg that is changing its
 generation
Message-ID: <azPiyPY3JBbt9Kwk@chrisdown.name>
References: <20261227122107.169580-1-matthias.goergens@gmail.com>
 <20261227122107.169580-4-matthias.goergens@gmail.com>
 <CAGsJ_4wh-n6Yx=wYu5zHZWp3YwiYV1sQsSOoNpd64-fHOz0Mhw@mail.gmail.com>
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
In-Reply-To: <CAGsJ_4wh-n6Yx=wYu5zHZWp3YwiYV1sQsSOoNpd64-fHOz0Mhw@mail.gmail.com>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Barry,

Barry Song writes:
>Hi Chris, do you think this could also explain the remaining OOM
>issue you were seeing?

To some degree, it certainly helps.

Matthias, re what you mentioned, doing both makes sense to me. The number
of cgroups might explain our different results.

In v2 any memcg sets and if the one we want is then taken off its list, we
can miss it on both walks. Maybe just take the lock if the first walk
reclaimed nothing?

What memcg_full_walk needs for memory.low is a separate question.

Thanks,

Chris
