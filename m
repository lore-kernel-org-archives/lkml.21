Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.74
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796460836;
	b=nObJu4cSpgyrBP11yXNCHxUMxb1iNdusnf87o7ezIUow9Lwc3Wx9L5L8G2oNQnTckpxU
	 xRZwlakdzKI6pBGnTefIOdjt9uLdUGM41wGMVq2dCAeIYYOWYtaNyUAZnCNQZjNOxHR/r
	 tYOPYWGnE9LVcQqg/WZK55EgTrr8ZOUizXsl3kMgA6UB0ctOym2uVPAd6qJ01mifJRm1X
	 +E2thxz8NE6045sAPbjvLKifUSlauEWUq9B1vQkFi0wStE2olDkEvyep2ZBV1AAyUW+io
	 9F1zeHBj+MH13qmHqW9oceFP8U481VGgwoIHUfULzY5fxrN9aZzJxpxTelCgLccx1yQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796460836;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=kNUHvVwdZlej5OcBLzt1k6R2VqaoiLHjiQ5V5+3zi2U=;
	b=DzY5Lb5Lb44kKwjqDD2+5mNO8NFhypvRbQVtQeYKj1ZTYvcML3WklB6vYeCJtjwNOm0Y
	 hFD0F6aXxi9x6ufyoARiZ3Z152kCT7cr5g0DatK87uuU5K994oCTpwY0r5HarMjDwMkv0
	 xcgTLVfwHFkx/Fn01+cG+/tnuoFycUZCntalm/agyjQDJOPeDOXlVm06pxhMiRDvjVzLW
	 EEwJfuzSgkN/9TP9bGuBbMaLUTMBKvhz9UDL4ATAhNr/6fqu7JsHmWrch9MxZpdUygvAi
	 WQZlSw/Y07oBjQM+YiEuwmSC4QHxiqhP33F6uR3TGuwH4yoSfCCxLb42wrN1/YATG+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NSmHDLLK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.74
Received: from mail-oa2-f10.google.com (mail-oa2-f10.google.com [74.125.231.74])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDF3E606A32F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 08:53:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDF3E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NSmHDLLK
Received: by mail-oa2-f10.google.com with SMTP id 586e51a60fabf-4ae5a7c2df9so1346131fac.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 00:53:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796460835; cv=none;
        d=google.com; s=arc-20260327;
        b=YfEpefTCUo7ztY3JrCPy5Ow/XaAhaJeI+PqOGu1ubCYiLdogrQ9FJNwWKCXnqepJ4K
         Eboetq/i1Dsi6Go+5SjA36hraylWkmALzQiiHaKWs+a8K9Z7ShnyTbKLTikBzasI7Z3V
         EGVOXobhTBB5TvzLRoJHXeKHnfn8w8q1bUSArMjStLDC9BGhp8Y3EJsQUctFZ66Tx6fo
         LEYXRV8CUpN0zhrTUyAVA7BAkrszV21InE8TzX218BHOmvntfn7WuJNd5VFXOE7Zscra
         G1y/m6xtLjDw+/hYWR9kJv63E8Ss1D0Nj9tVZQc8p/pDvy/WLwOS+3oz3Jz0EMAEZjOZ
         jJdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=kNUHvVwdZlej5OcBLzt1k6R2VqaoiLHjiQ5V5+3zi2U=;
        fh=Hb4g39RkbzVtHFdo1yJziQ9i46R45k2t4P0vxkvfhQE=;
        b=SeNA53ERc1wyICRgMI3GcbSZj3EPg1XsDd+nod/0aMpe6sCOAtroxhzQ+tzt3Nwtpo
         J6uC7rAQIDm+1HUW373KafUw6XMhM7qOWD/uTlgr/4sRQQVScvSxboyK8vzlo9QUQlwR
         SnG3rV1TyJmzeX/VnTIUXyYnQhFfL0fU0AeiBzU6+xqjPABM5Zh5RNI/6/AZa6fEjin1
         5eMlDnMmaME/M6wP+Od3uxITxEDc3W0CDtj0ZfUZzcXv++A3PN8iRSR0yhi7KzsaLdZH
         wOuxI+Ayf90VDIbhUgavRaK9zAObhl8QHweryfTyQVvVoPJC6zWoLvvSpmiIfwkrg0Xr
         hYcA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796460835; x=1797065635; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kNUHvVwdZlej5OcBLzt1k6R2VqaoiLHjiQ5V5+3zi2U=;
        b=NSmHDLLKNMp1ponK+o9XPbxy3+YaFoJ9IDFXxlFlcJPpItyyuFbheDWsyyQqe4vLad
         XKW6fACOCf00kG4p/1AAwyEKDVEbdjFs6boWFSDSdk89igh28Z86MrjRzcL3t5Vw4ssO
         BZ8gjsP53Z0q0sRMi013vHvP/aJR3QoX9YKKods48pJpkRWhBz+XuOx0/MXER3AszC25
         342VIemswmLqSt/HCUW3qoMVdr9NGSPG631czBQi62Uwg7NwSaSpVjShcKttuIziGNzX
         nOeDRRJzoZuYVBchyFYjSwHKIiHpkcnGOFflk7pA/eMqzrrM5z7IgyJ+qLaBk3Vs9jyS
         WsSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796460835; x=1797065635;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kNUHvVwdZlej5OcBLzt1k6R2VqaoiLHjiQ5V5+3zi2U=;
        b=xt204bAwcc8jZX27Oy1qVmSsiiW4zZVIlv/zSt5htIw5p1WAyb5VgKgr7+IxvedId4
         VhQOMqJlDIB/Cv3IndAJrdGrrKjyEXKfgqZuJQnNeJUggLuXDbrS4W3tFyycOitDtuPU
         W8mQLTWq7NTc9i5XHiJIC+ZmHq4wzqds5DXmgXPiGrFowaSWqB37k2ie5NMroG7h6WhL
         a7C0c0XU82lg6M7PJDim3Qi9cT0tcvwUuFEBr3mbWF5KvVl0jOWWQWTakqZdT2hD9Ids
         LJS/m7y8x1SgbKi22XmYGfDx/4xd2gvnhHexT/QU3RrVSVeEdbcdCmH4dRLfLcOtBDRx
         RMpg==
X-Forwarded-Encrypted: i=1; AL+hErGZT3iLxjjFmcrRBNxryfkzAtJ5BslhP0m2ZzejKlvXYkOWvhiTWiKLu4PXmAYtjjDTfqp2KEE29NqpVpY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/67ffXFqhnHg0FhQkVaIRJaA4JLlEvxiq4OCjM0RkBewyn2Eny
	DW6SxxROtGylv3gwbHqupvn5838PKkJa9bDnNu1wosQg4T704Vt9vbfAx/M+OQH/MwfFja+v0uZ
	nZHNLOy9Y+SKu4uGQWRj20kBbFt4kboE=
X-Gm-Gg: AZFdTZeTOunZUK+Ih2dFeh4Qdb7D2T2JTMEhxqjeXf0LDUxVkCcrHbEwJ73yBXsXg9p
	e97jzr4oKZkOGC8pLkBTgcHa2O8NgFt5ZQBBUe5bOQmDrFt6HP4/lxfTn0QFxRLCP34bto1EYov
	OOqhRH9EgrVpbdbzuTS901T2Kp9YxJ0yoUo94Pi2Q3yBal03GXh0Uq5Yw7G/BkSLSHrhjG1EpCL
	+k64aVLseksKx65NvsNBh7sV7HQFYWbaot0JaRXlk2/DqQeQ7edh4UxecTC76Sj+LzH5ACCf9TA
	BV01TEUPG0vp81o/nSg+82Bo9u6+Fc4un+RcRt1RO//7MFyrv7ufSWTRdvul3xdBoYtr6ccbLGk
	Ilo5FOxv6bBXbdjzPONmNeOZd4hh4wZeyGrz32tQcqyWs+oowsL6RhI74EXvYQQG1Ql+xOAO4ES
	KHE6hnb5uGvVaXrjb6FW3ey61dPAW3zbvisTrU0McM6fOCLnxyOxA=
X-Received: by 2002:a05:6820:80f:b0:6f7:7a4a:9d6f with SMTP id
 006d021491bc7-71bf209cbcbmr4009474eaf.47.1796460834890; Sat, 05 Dec 2026
 00:53:54 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204024948.26010-1-dennylin0707@gmail.com> <c17e09734126f114317e0dcab9b94597769c7876.camel@kernel.org>
In-Reply-To: <c17e09734126f114317e0dcab9b94597769c7876.camel@kernel.org>
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Sat, 5 Dec 2026 00:53:44 -0800
X-Gm-Features: Aa3M54pv-Aue4gj-FgRg7lIf7MknySlknJ4ngp0N034EyqvGo3Hwwz6pIFDzN6E
Message-ID: <CAGEkeHcbOrQ6bqFmgyY8NcH5z-gSPN2rnxWzcCeeQ3cz6AzCHg@mail.gmail.com>
Subject: Re: [PATCH v2] filelock: don't hand out a delegation that is being recalled
To: Jeff Layton <jlayton@kernel.org>
Cc: cel@kernel.org, alex.aring@gmail.com, viro@zeniv.linux.org.uk, 
	brauner@kernel.org, jack@suse.cz, dai.ngo@oracle.com, mjguzik@gmail.com, 
	zhaogongyi@bytedance.com, rostedt@goodmis.org, mhiramat@kernel.org, 
	mathieu.desnoyers@efficios.com, linux-fsdevel@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> I'll ponder this, but for the moment I don't see a compelling reason to
> do this here.

I think it may not need to go in the common code. F_SETDELEG could get
its own lease_manager_operations, like nfsd: lm_break remembers the
inode in a bloom filter like nfsd's, and lm_open_conflict refuses a new
delegation on it for a while.

Two things I'm not sure about:

1. The filter is shared, so many recalls could make F_SETDELEG fail
   for everyone for a bit. nfsd seems to have the same problem.

2. How long to block. For now it is 5 to 10 lease break times, since
   vfs_rename() can wait on 4 delegations in turn and each holder can
   let its delegation time out and take it again, so the block has to
   outlast all 4. That's probably too long for holders that return it
   right away. Maybe only a timed-out delegation needs the long block.

I have a version of this working here. Does that sound reasonable, or
am I missing something?

Thanks,
Hungyu
