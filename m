Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796802104;
	b=e8uSJ/te9xeol/o5+7Xdrr4VWGYPcVn9JVXnVU8wxY8xAW2r1mmBKqL/4Sry1RUk1gqo
	 436QcP3+7/u8H6fLPCTmbfXZ6ecgys7Bx4agfPPM/jCRm4l5p/KDywsT5aL8kO3JwWinS
	 e+eYU4bdr+dLgtWaTvxpryh81awH+hCs1o3FlcC58xDHX8BrQHYdSp0UZ04BUc5wFK7U1
	 3VJiJDT31ENqri40ytBXM4FWV32IJMSrWNf7KD8LdHcOkFAPNhyzl+GwQ9sLXBa9GdKYS
	 qUeopBbchueMnegguUBVoBM8r8ETW7+rZW+4I7Kljj77nGB2zTFsNZS8wNwO1ebn66Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796802104;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=LXKJWSEFb+ZDCyvtt4T3OsfR5qjkZiafEkNewPQiLJY=;
	b=xngzj4zkLwtmzk3x7oG20quUrnJZNMZAtC8W38Vtk/vwNbuCBdsgyi3i9xyIY3O3y48O
	 A5+R//aoV/WDlKsJmSXHvReuEULa9N3tx2FoJ1WG0WbzUriZ4+ZVaVH8A6XiM9FZFiUn1
	 E87GZ8AHsWO/H/TJY8qpyRfJwwIcka7pnd6eMffLTUgDoBCYraUWqinm/+OvlCrcMcOB5
	 zu6Tjvn9kLIh9gEQDA6c6J3c6AwRIhPIrDbF1t6+lASm885xHV50VpUZ24Flbrd/OzIhy
	 E/xkQBUovG+lE1K++AVL4tTHAODxvF5U8lnTxoEfQyeNr7xcsZMAGMWVWu5FSSh0tdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=T5QXYQpw;
	arc=none smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D338C606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 07:41:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D338C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=T5QXYQpw
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b4fb5d96b3so8179757b3.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 23:41:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796802103; x=1797406903; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LXKJWSEFb+ZDCyvtt4T3OsfR5qjkZiafEkNewPQiLJY=;
        b=T5QXYQpwF8AnvcmNsjILvlMjwjOwJ6Q/YzneoU+PSZrFZG1BW149mHrBj1+xokEQqL
         wnjqYplvj0xzPQLKx7TaVULQAO3Grox3TNNkdeHmu0gTUWU4o/P3zl0vSFynSgUNVX/p
         k9tMhSYtsPNSkReKdU4x45zwtM+CycGk75sZw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796802103; x=1797406903;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LXKJWSEFb+ZDCyvtt4T3OsfR5qjkZiafEkNewPQiLJY=;
        b=Rs7VCf4l42OSEBnXR9DkzusXcQ5dQaop7ii8vE1ycZR3b632ZgDuiPqRhWOkjbinPK
         tvBrhi47n+TXwY2isgzg6Ri/HtGpmHsmw24znp+ktvD1ZAVyKIBaDD/ljg0v+tnSF8Aw
         tZ5c87RaTiEKfpuVyKmS9jPkQIajrd2q2P8cDn9GNqWmczDD7ae2sIbWOhzizzbGSp3I
         lNis2dGevz3lQSGK56DalCCRIe613AFAwerKGg48phknApjIVfLBkNcwwgP46FFWgYQy
         WSWzdX3tOIDShgCgWEqe6dc3W8ELhBjyJsInB0zm/29awK/tTwgl0LC8JBRW4NCjBp/X
         79Og==
X-Forwarded-Encrypted: i=1; AL+hErGp4FH2f3HWsc8qs1d5jKBe73fcJVluCbxtMVBTcojRXkyPWIbZ66rSW16P0gVR3ybK3MD0mh1skZjzKtU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8OiZf2z7WjfKMiQcFudynsK9u2+j70rOsJvp+lfk4MJ0pL195P
	u3NT5cgyNL3laVJgeR/3sJuMziJomGRBdboMF9t5B8hsKo7nXttW6D6gba/mL3EXLOg=
X-Gm-Gg: AZFdTZdSKn/KT6VQACPt3+1rLROg6OHH7+xIlSkPe5vg5ui/LGbISGR57bEu8fqdsPU
	BfDi+V2Lx/qJyZg4HpnRZMVIThwGczcTEX/w1ZuSIBXKmLzoOoMVl3warXIZtJUxjkIMusG4ZJg
	ORFKcBKcPqplcWEDrCrTQU6JTAjsLTOAtm5HfCy4LagFW4zIdv5GHgYfs8CIqNX/NXTLfuVkTS8
	UOmO8EZ8IGYoakJdXu4TCfff13JWAZBCu4TrxyijxF+5tOzmbuY+wy8GTgWa02Xy3i5m63qc3En
	wopJ3+qTKPSfqKctC0qHhSy/+XK4t83rag3tjwidDWcgmyjeoddqhE5XxOD6weFyV/YxwJDsyNK
	iQwIcALp5zVw2bzo+bTe6A7NghsbK9yWJL8X5lUVCWz1avsM70zW5D/NIlZ4x6gajuHm4Xe6NYX
	F7zZjBllyWHkCX4hkbqaC/y7AKNt3CzcautchgzWhnxWAW1tDJEZG/UYlXCI6INhZInFoakHbK3
	4/Ft7FKu1WOMI/YxMnyNijgGlio9LAnJ4MDRVc/dXjXdL+8dWKvo1p6qKgJAeaD2y+WGxpjzANx
	vr9/jriHuCNuP84gJF6+9rEip2llXggvvFSYITpvkp8Mj06uo1DHpTs1hU/Qj8ffn3DP1Uuea4W
	LcHg8YJ8l3qNUnP5LF9mfMFUYTQIXQKakiLY7r91gK/F7KrTz81uCQsdvIwHwTzwhMS+j3FpZ+O
	8VZ21HnmfpAuvEtny23B2tOiGWZpZ40V7ev9RFyKZf7yRBdgwiUNM3YBUzyyKLjadmc2qs3L2Em
	M7Kst8Vp5tiJVFWd+8=
X-Received: by 2002:a05:690c:fca:b0:8b5:3360:f29f with SMTP id 00721157ae682-8b724e0397fmr26221957b3.14.1796802102849;
        Tue, 08 Dec 2026 23:41:42 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366ed8b1sm6704347b3.38.2026.12.08.23.41.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:41:41 -0800 (PST)
Date: Wed, 09 Dec 2026 02:41:37 -0500
From: Chris Down <chris@chrisdown.name>
To: Andrea Righi <arighi@nvidia.com>
Cc: Jonathan Corbet <corbet@lwn.net>, workflows@vger.kernel.org,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, w@1wt.eu,
 sashal@kernel.org, rostedt@goodmis.org, tj@kernel.org,
 konstantin@linuxfoundation.org, ljs@kernel.org,
 laurent.pinchart@ideasonboard.com, kernel-team@meta.com
Subject: Re: [PATCH v2 2/2] docs: coding-assistants: Tell assistants to search
 the lists for an earlier fix
In-Reply-To: <axj6dhTYcwJt1NvX@gpd4>
References: <cover.1796791543.git.chris@chrisdown.name>
 <cbfafb59e6bbc9a272cf03df5d227502f929ea0a.1796791543.git.chris@chrisdown.name>
 <axj6dhTYcwJt1NvX@gpd4>
Message-ID: <axkGMTSEjFALAj1i@chrisdown.name>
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

Hi Andrea,

Andrea Righi writes:
>> +   If an earlier report or fix exists, stop here and tell the user about it.
>> +   If the archives could not be searched, say so explicitly.
>
>This seems to tell the agent to stop from writing a fix even when the
>earlier report has no pending fix. How about rephrasing it this way?
>
> If an earlier report exists, share it with the user. Check whether a
> pending or merged patch addresses the bug in the affected tree. If so,
> link to the patch, explain what was verified, and skip writing a
> duplicate. Otherwise, write a fix and verify it. If the archives could
> not be searched, say so explicitly.

It temporarily stops it, but that's on purpose, no? Or that is, it stops
and tells the user, so the user is the one who decides whether to go ahead.

My worry with the rewording is that "share it with the user" followed by
"Otherwise, write a fix" reads as that the agent should leave a note in the
output on the way to the next step. But more than likely the user will not
see that in the vast swathes of text flying by.
