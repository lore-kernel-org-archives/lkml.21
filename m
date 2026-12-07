Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679596;
	b=stQzkWnn75kpEBfdGN2gl4JQLO9njorxHoLneuuUKYypbrQrufj6N6ueMZ0bJwCBlBXp
	 MhhjOo765U4oElmTx2PVw6wXqtcvnwU7lUwmLJ3N8LbIUCVwm/XFfxcW6ZTHaVh/3ekuU
	 dQCaqIj57Xbloo/pv2+c5aYS9ArVgaNxqAcNmrP4mBqFJQShLLXjbUBsLCbBPrloPDPJK
	 c+24MWj+4bkDdvrKoitEMzu64C83yL3qDvZe3e4bmRL29b0DWnW02nXPu83BrEptuX79z
	 BgINHV8sLe38ShT24iN4sPNNUXsty/sKcqwnxK9cxr25tt0iq2lSvt5Z4qF5egftwzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=HqJKh+cGHNGhTTLx/oAB49UyLBl8hFC8KcjvsgVs0uE=;
	b=DnR7Rdu9xwAb9H0rZOtpGOueyhLxs5sIou3AzagFaHI+5xWyUTLMK+vUplE14LyaASNs
	 rpMzIoUIkKyFPE71YhSDJC2/J9oQjGzs6aMdaVp7fYsQwi2gGkfH2dT0Yq0ZwcN8DQErj
	 Ymsn0fn3mo7x6SMyIQIKqBAhbFvBDP9RolocHyZURgSaau/zTUpcdTo8JZTdX2HZWeWgI
	 bT6uFvEUr4JkFntKocTtr9n7QV3911J3M0b6EBGuABwZ1uu13sxB5rzPELbtz9bKm0sw+
	 wabE4JfnizoZ9AbBSMS6ZSER7BXjFQAIlFqSrXuTGNPHjfEkVBB7jGd48xiQ2jmndHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b="lTM/FwJZ";
	arc=none smtp.remote-ip=74.125.224.131
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CC94606A32F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 21:39:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CC94606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=lTM/FwJZ
Received: by mail-yx2-f3.google.com with SMTP id 956f58d0204a3-67de22b31edso43696d50.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 13:39:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796679595; x=1797284395; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HqJKh+cGHNGhTTLx/oAB49UyLBl8hFC8KcjvsgVs0uE=;
        b=lTM/FwJZlklNtiG9slk7d1TKzHSlULmm+YaUfitoFbzGVVQ0a23qdlhc+xL3t5ExuL
         FIkfwKrpQ9c74IASLWEcpKvDoCRBjQE5+0G1gAt7ZHBCNHgaqF3iPJQD2iv3u5LlySOH
         M16ae8gEeIPCCTK6s2Vb6WxjQKZG9ShOExQsE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679595; x=1797284395;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HqJKh+cGHNGhTTLx/oAB49UyLBl8hFC8KcjvsgVs0uE=;
        b=kBa9mTOFkfgYRZjdvXjfTtb+LTmwp12xht5QHFN8GKQijmxjvmKXYl95Q5cnERxxK6
         KQ/t7dD4iW9Lt7n7iVHfM3pTpRAG8afR49QFg8x1v412DIUJZm0se2kX37O4s3Vo1wvo
         vb7p1Lj7sjnRNiUKJEJQKV4yTVe86tPZlnqb0DP5pe9vyVwRkFqdtbu3SYpdvU8vDEWC
         uTGUqNyGEiNmcK51CG10NV8tOHJVLkH3B19nw7Gu+ojvO5Nmi44oVAq8OuZsh3g3m2pl
         UM2HEPdO6cefOEJUHxrnUGvMlqtD1wWvJZodzgaAjciDzPaC/5iUIaX9QbjcUgQdOJT+
         MxYA==
X-Forwarded-Encrypted: i=1; AL+hErEpki68P7Sb7rHzG13ghJZb+Gdc1rgB1/daAgYep8rFa+0u6kVWRNTsyixuptFriCei7ouGfssX8F3YUVs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHSf0zCWjiHpUnyvL1nTo47riFUbD5tPEv4ayynoYZ5gBHVKGVm
	nBhN1mu2+I/LEsyQuXAOvCcYNXJMvVE2S9OAoGNgb82PGISANWKSL/y22mQ1PiK7J9E=
X-Gm-Gg: AZFdTZd6tU/rqVZllyl83Jgxc1a1GmMkyKN1zDfgVQPTb0Zyg1UEFaPDpEaxxaijj1Z
	yPAmWGz5kpwBRWO20e5XPyzyUelXVHmf6nuCOHpqwYzOYcHxefkThJYSYXd6f5rP8txqtNl4agq
	jVRtw0WtaXD+RH11AKB5A3FnhFc1lgt/dIqCft1nOGXxEACYXghL/7cLpshNio8xwBriJn3fJT1
	QSvLfc59aWH9Iv9CPzdwdeZlgIKla48GLyqQu9T3Tj+5Qk3T8PlJVyU1e9anQlp3YG07REz06q9
	pfBadKks9N2s2vbTabt5q6KmcGmfYUpIaMfFdjBaFVDKZvqWd42FlSqf+WQ9cd/2I7KGXjrSwDK
	BKx0LSwZEfRvDBKMPU2N9OoCepFi9OIA2vD/0VyQpGnlh+Mvmmx+d1aOibpWpgfzVt9w4frPBBz
	xo6mSkP2hakO3XU3YvZ5csFwFfhbyC6TTm26QvLtyOt20/rcdl8lI0ObTxQUjqYaGhZ7mUbCsly
	LgHaR51K6d/Ha5mXta4c8P+quepNFQafiLBouxvTjzFZptFNbqiDJIgpMQq/Bj/jIVMROeLVTeD
	QdKUEeDy0igKGKdAsKBe74dpOMLopknZsbP92xaF/PkfqaF78ccxDOB8JSxgBVcKm/PC8LECC0y
	mqVa42+UfkewcYgvoEUmPWKLB1s+/vEARz+1ka4+h9z9+FTg9acNLjap+rQDEcw2AFThoi1+7IS
	4SggqGHJEnsJzXK6JPfrkdalB2owZIBh8ZrElzOYEkznDvrEziwyskp+AorJaUnh9st/SF2LLvR
	dQzzigTH6j6O+YDOZ0boKk=
X-Received: by 2002:a05:690e:12cd:b0:67d:b7ed:26cb with SMTP id 956f58d0204a3-67f724bf500mr6650998d50.84.1796679595410;
        Mon, 07 Dec 2026 13:39:55 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd06396sm5259163d50.11.2026.12.07.13.39.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:39:54 -0800 (PST)
Date: Mon, 07 Dec 2026 13:39:53 -0800
From: Chris Down <chris@chrisdown.name>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Steven Rostedt <rostedt@goodmis.org>, LKML <linux-kernel@vger.kernel.org>,
	sched-ext@lists.linux.dev, Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>,
	Changwoo Min <changwoo@igalia.com>, Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@kernel.org>, Thomas Gleixner <tglx@linutronix.de>,
	Jonathan Corbet <corbet@lwn.net>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: Re: [RANT][PATCH] sched_ext: Fix stale fair load weight after renice
	under SCX
In-Reply-To: <CAHk-=whBjwnL5VtQHQaS3t9B4=zH0To1S=rG3jwOzz7FVHYwTA@mail.gmail.com>
References: <20261204093507.424049cf@gandalf.local.home>
	<CAHk-=whBjwnL5VtQHQaS3t9B4=zH0To1S=rG3jwOzz7FVHYwTA@mail.gmail.com>
Message-ID: <axcnqVv8DIFubBnG@chrisdown.name>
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

Linus Torvalds writes:
>But I don't think you should try to foist off authorship on a tool.

Hmm, but we do have some history of that, no? I mean, 375 commits have the
0-day robot as their author, like as a random example 0b86f02d91c8 ("usb:
xhci: fix minmax.cocci warnings"). Although it looks like that got stopped
after some shenanigans [0].

In that case it runs sparse or some Coccinelle script, wrpte the changelog,
sends the patch, and for about a third of them the only person to sign off
at all was the maintainer who applied it.

This is of course slightly different because the changes are in some sense
mechanical, but I do think there's a general question to answer about
authorship, AI boogeyman or not.

>Tool-assisted or not, you are the author, and you hopefully take
>responsibility for the patches you send out (or commit directly).

Just to give a little data. Going by Fixes: tags, when a commit gets
another commit with Fixes: on it within a year, the fix comes from that
commit's author about ~40% of the time. That has hardly moved since 2015
(although it's 36% so far this year). Somewhat tellingly when the commit
was one of its author's first three to be committed, this drops to about
20%.

So in that sense I would say that who writes the fix is only a rough
measure of who took responsibility.

Chris

[0]: https://lore.kernel.org/lkml/YqAcYYydYqMef%2Bwi@rli9-dbox/
