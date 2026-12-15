Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797340986;
	b=5k7ThI9lpQzv1Tg5jSxw0KuOXeV6elWIpFGHY14+DF8Zh77ipEnkybDOFWvz51WkWsDg
	 1wiLHuYqPdyKRtr8EeDk/27j0juERf4WqWuwgW9FdGEcNWRHOnviqbTEc+mB/eIS6yVBv
	 9TyD9P2d4Jh5LSG5sXXXEXtJSwiIuOJ55MwbIIe+8Tp/9OSxW6z/AFH51/klHGUuJqOh6
	 7aRJz6IVrEMbNYJVn6lEAZO64MBgBaeRRjQzha9i1YNJusF9Xmn3rrZmAO+JqoVPSLG3y
	 LXmSHPwpVEZQ6I1wB7Ee+IuhHyaYbqvKSlK5s8B03cHj6XOw5X8eqW2LfNly1u1XcOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=L7mp1l30365YywVwH6FS0nbaIszAuud1fuBSM8tv34k=;
	b=tmk1XjPbghmfGNVoDIO28RLfWfGlg+J9UVnjbUHfDUZ+SORVEExyYfBWP9UdiPTKKii9
	 nJh7/XSJDq7YJ2e2+BVPwgXRcusNr9bALRQRInwMdRe2U22jb6hnGhUD3E5G2exobRDrw
	 72U8bQ3alrdj5P69K9sRFBz24ChGkM3IBmUjDO4WqU2oFPPW//IoB5T72vJsl07eyaXTJ
	 WRpkWlqyhd4GmqXOmux3gieZcdTcGm7N94SU4tTqkNozHhMFqUwTY0MOd9ou9OsMihJMP
	 uvgtdcOBiruml1mp4soWNsv7cOPzcM+7VjNiJdtAnfsisKUqOmpQpu5NGMcLH/L6NGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=g3n5cqjT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8984606A324
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:23:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8984606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=g3n5cqjT
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b86fcbd647so1081503a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:23:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797340984; cv=none;
        d=google.com; s=arc-20260327;
        b=CxTapJeM+teAjcMyyxtO8BUBcgIMQYJlM9IiYsSz9OIYSo25GhKQapnPAVfvmccUQo
         lknnbxE37gB/npz3pgjHYDpbIjyBYKsXLuzx4EzjmcshF2VScQFGWlEGgIi+Vi7K1fSA
         4ImX9cYJfisyWgw84FExGrvAMO5Llbut/0kEuEtvpO7lEfU2A8K/HJF4mMuMpzXx2FRl
         S520vyQXBIloTjLpeUoJCRO+eL9SoCpNGA8oD0DZTLx3Qwx00t+fGe50o1MdsbALd4Bl
         M0R9230nbCqybO40N4bDyghYed/a/lKYKJqOCJZdR0vDjUE2r82uVYGUW3Ht4hvQwCRq
         /CsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=L7mp1l30365YywVwH6FS0nbaIszAuud1fuBSM8tv34k=;
        fh=T2NuObeQwJsm5kwiQ188iBtsP9oQq37OC14ZqFcRIbE=;
        b=ndoOFHOVlgTfDdJJ/kHkd1OiM1q85Rofc+xt9A1Swbkqgfv5pYc16yquW7icIIeCN1
         sK3REGjQc/n/bW4yP49JTM35JrY7Y73BosbRuO58t9OQsnw1b9NNaKdmiLo6P99jTBu4
         5juYI0zQfbAlaTWLAvPUROR5KZKjI0SnmAZdWj2IBsbLDC9mMBHbxgPrionIFBI3Rnau
         0CPflMFiUj56o2bng1kvd34IIlyBqGS9dDGucKQQd1yBozDDwwI5/C2xPTc74eMxgOnA
         ER/25keCsbZypp5Pbb8Z61ypvhTDobeHQVMbgm/oQ4QjBjG4p0/8Vkkp0AF9rhvdq0p4
         F/bg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797340984; x=1797945784; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L7mp1l30365YywVwH6FS0nbaIszAuud1fuBSM8tv34k=;
        b=g3n5cqjTSl+g2VT7kChrpCbX8+kFuINO+rui7mDPYVox5pyehZTbBZHUPTkCN3vwPr
         20/OrWDNyNvAz7A/Ar9z8BeBdnsUYeRJJHzwe8BhsK8+f9HUECpx+RjtqaLDITe8SORk
         D+UxdUPjwaGEmyd7IgIGGy0O7v1eDuOPvCf4q2lNcanKe9gP13/Npt3LY19AnWLOG3He
         aKBBA1BAiObacV/hp87w8kc7Z3DDa5/TVYHlDaX7M+sB/xv23M69a+JW3ZJK8tAHgH+t
         T8P34zWpdpECow/l68MxckhuNI4kVQOmlCHhiyRubGOx4NmTQy2R0jk1T+TeZ/NOjuFZ
         ZjHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797340984; x=1797945784;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=L7mp1l30365YywVwH6FS0nbaIszAuud1fuBSM8tv34k=;
        b=aU/q3FHua3BnF3FXB791QblJjffnO9SbNgJZLdw69slrk0aDiSqn6VtRgE3FUi4s5p
         LUKjC1fV2jjkzNJHdX5FrN/5YIOkCj0YipDyKRYaF0c74sIA94UcPRwV0GjAN85+YXxB
         18BN/wLPyZrH68+QzYdxQd/EsQlMcdZecFzA69rvlcKlF5oqCd5HArUx079Xy4sTG1UN
         pVMDDxWoTm4IJ8m5mI9sQzpYrtTXd1nICNzvW+2owsMPAkNM1hgAsVfxklob3SMVOvX6
         JdDzF18XZuRdisdzMbh4dg9fPaTpNgZyRviRVQMAYmQdXJ7HBAgUI8XIIp2Pc377h3AH
         wXgg==
X-Forwarded-Encrypted: i=1; AL+hErEgjVACq63fPv+f0NtvYbEyIWIkBETr5tWMT3fbr6bvrn2Qt5mTsEhNQapMXJwJ4cN1wO57okQ95XDG8L0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmraQzAbcmaEMWueX68RsAImY6n1B0eNOgB4c7b7XlGgTJa/H/
	iZXJPO5A/cHbuUHnadJLM3aTPUybAegD2au+L+OZsPkvTCT6lH66lt6wm3ELdYtV3VStsdFSwzc
	0xluzl+nFpzKGZckHFoInuEFSJ7S9jvufkQEfBLwQKA==
X-Gm-Gg: AZFdTZeZH9nkFGkg0ZODm78I9B8F+2pI9kSYM7vjYPEO1cnikYLUlvgoGXnEOWP9fkZ
	YbNaUrsDfFdWDHUdMwUMe4+7FXFa5Jz0BQEJkqrN62h744SHNsE0Fl20huHikffKYIFy3wWnR5U
	7jMUEz6PeXkuNNwLP9qWOP7R1vbbttJeh9S21VSdo9Ex3ezNTLrVm1WQpYEpbQB8g+IIKb7IM/i
	EMifDzDt/vx+/t7QX7vaw9WaZe+yu6eMYMWZZEw4PVIkzUG55hXFNanwuOqDKT1Qvpr8Q7qGF8l
	wVDgP/Hit+VHH6sCn9mPNEDzzZLUVWuj2Q+2OaAh08ELNuVr5HUhygqj4osvrPGZZakpYMl2nTE
	xW9KG4Ai/vEEmV2yd3/mr2O52CDE2/rjeM9ir9Vnz8ZWcf6OKXIm3bFqG4+z+QY2/YqH+KIz7bU
	H+EzKkr3osm+c9PA==
X-Received: by 2002:a05:6402:1f15:b0:6b7:f00e:5e56 with SMTP id
 4fb4d7f45d1cf-6c7c5a0807emr1652119a12.1.1797340984217; Tue, 15 Dec 2026
 05:23:04 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-16-vincent.guittot@linaro.org> <20261215112909.GI1925483@noisy.programming.kicks-ass.net>
In-Reply-To: <20261215112909.GI1925483@noisy.programming.kicks-ass.net>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Tue, 15 Dec 2026 14:22:51 +0100
X-Gm-Features: Aa3M54ruKGkwGrw-kyKgx9cMhnpwZ02MO90Xk_lXNa5VY9xp9cAnAeA6sJe9cJw
Message-ID: <CAKfTPtCZUDTY2-yE=hA_s=ouecNApfgSVP9NfkDx3qvWTmM99A@mail.gmail.com>
Subject: Re: [PATCH 15/20 v4] sched/fair: Add force push task mechanism for fair
To: Peter Zijlstra <peterz@infradead.org>
Cc: mingo@redhat.com, juri.lelli@redhat.com, dietmar.eggemann@arm.com, 
	rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, 
	kprateek.nayak@amd.com, linux-kernel@vger.kernel.org, lukasz.luba@arm.com, 
	rafael@kernel.org, linux-pm@vger.kernel.org, tj@kernel.org, 
	void@manifault.com, arighi@nvidia.com, changwoo@igalia.com, 
	sched-ext@lists.linux.dev, qyousef@layalina.io, christian.loehle@arm.com, 
	pierre.gondois@arm.com, sshegde@linux.ibm.com, kayracizmeci@gmail.com, 
	tim.c.chen@linux.intel.com, elif.topuz@arm.com, qiliang.yuan@linux.dev
Content-Type: text/plain; charset="UTF-8"

On Tue, 15 Dec 2026 at 12:29, Peter Zijlstra <peterz@infradead.org> wrote:
>
> On Fri, Dec 11, 2026 at 03:11:13PM +0100, Vincent Guittot wrote:
> > When a task is alone on the CPU, it stays on CPU and can't be pushed to
> > a better CPU. In this special case, we use the tick to check and push
> > the running task on a better CPU.
>
> If it is alone; what is a 'better' CPU?

A bigger CPU in case of EAS as an example. But we can image extending
it to cache awarness
