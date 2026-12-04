Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407588;
	b=ScsdbAAH+Snk4reML+PUcy2qoalp8l1rHTmTKPMUF/LblvQAXOH0nwlgMyN4Q66QlAWf
	 JIVsPFltb4/zYagK9s1jm/BFHX5b6LSeU+deqH6dvK/ArSumGsIfTK7WngjVHaIPQUO2+
	 ZFIF4z/8a6QZtX4JfnIK1PFbZBiuVLxlgeNGdHlkb2lIYcLAuob3AAjLHU4ie1z/sbFM3
	 r57zsXV8SwQE+wBDdE2sv/jilNNt6j2k29qoMirMxmKkwLsFbc2E2uORQ/rbRejsJc06U
	 DaU08McEXhQQKdEfGXf3RxlHQwVF/x4Y38NloNjuPzu1Van5jmnW90kLrLtcpHP9RLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=idzwUJRGg+bN5wqy4SDIv6dcmb5odI60Hqvm5xmF8Jc=;
	b=OEdBu0svbtfLTvQXicW5BQxas9pnCMBJimOSc5p/2k6cUMT8Kdw4qJdMXTzl2IGyq2dN
	 RtVt69RZ+xfAu4/BhRvo9hFhce4h01+rQ1D+ebqtkl2650LA3I4f4zSx/cQOxLwS6hECJ
	 JDZtT6hXU+FPIyDZldERzT/jDSdd+NGN22akVnxroL0Ix9DOm2a1Ys1aCCVnGkweE7Ges
	 PLH3uHJ5JHtnMNEx1zaQN9AZ5DZkyloq1LzX5vQ+bWpfpYqT1Wv5/WIdy9FsEhJCnEorP
	 aTC36rqFRxf6qRiyOCDZx5FxuZ0kjF7OX5+9gQ4sE+qF6VbF53pi5tXBAcO2VVsQiKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b="S/2qcovO";
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6A64606A33E
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 18:06:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6A64606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=S/2qcovO
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c530a7692bcso10698266b.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 10:06:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1796407586; x=1797012386; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=idzwUJRGg+bN5wqy4SDIv6dcmb5odI60Hqvm5xmF8Jc=;
        b=S/2qcovOYT0bZOLF2ovj9zs7K2jksWP/awyrhz9mFF1T0rTddN49FYHwRRdkQLR/EZ
         VA8yjjcOeXgWG7dFKJEz4yiqqJO2FYS/+N9ZBJa0zpfejqsyTVdS7bWGJNTOm5xNB86T
         ni04mEKfRVMZGbhr8DP3JFk8rHv7ty/qVvGJM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796407586; x=1797012386;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=idzwUJRGg+bN5wqy4SDIv6dcmb5odI60Hqvm5xmF8Jc=;
        b=KVI8QrTCzsa6FAkh+gUiIe5Tbyvjnsk9nb9hYz00gkFm+Ej8BmZq9QZb1//5tZGaS+
         mCrNUwsmCGqNPlnrWQOB6KXlIjUJubN4BlZtV0dcifLVuT0y+NbVXbkm11+04ArZHlLL
         Z7mUt3ZoFSX8W6FG0QX96ApKEoAX8NwpqKq+/MZaxmKJ+bFbTs4ck++a8TupuaoV53yC
         dy7S8JngmXNDrlz2vCVyK0M7diB4r3X69xI+comkmp3lMAAOYdGTs0efUNIPKsd+4S+5
         Pa4i5l67q0GnmwVt1xgArU7AgqFVFa6j1oL16THt2zTrOKzkZIWQ1eqrqUp5bjR+lGb5
         mxVA==
X-Gm-Message-State: APuU4Z+6utUclzs/KHW3g6rjqi2g/PVmYH1cvgkMDmsD51Er43ay2m2B
	fNTuphrFlgU1FAD1qBAPr5qjHnFjlchS89ncHbZh2R0zUOqtdADIVySeyZ7B7YmXUYe+rzlJDFv
	xuGLLqKc=
X-Gm-Gg: AZFdTZdXC8ILZzem7Z5MLgJnjPAn4RT1n8O9lXwA3/CyKAjdcNet/IxodAWuFw7FVcN
	nFdxA+/2ItKH2/3fptHXfC2KExvWUYH2thzQWTeGqQGf2hCJBKiEfBP6bdIz+Sq5KAmi7MW60uO
	LRomlGsd4Nwivdq2jkHtZa4I3/5Wg52pl+EpqhB8f75DlptX1Qlb9bgNwjZ0L0bY7WEdN0lC/8d
	bCZjAjHY/1UrDFdChnbraSRogipXXqRLLq7E5imrqqi1C99KzkItA8Z0wbTW+MSS0BeKQo5MSqi
	C2C8kxQ9trI5YdRsBofcAxg4IpTxuzERHVJ68GMphZ4I9ON/ii9ePI/dzVdFPkvyeHu8xM1Amvq
	yhLKI5Fw/Wp1lezwBDagtt4/8NLTljmZ/z2NezA4QGY9pHMi5oJwsjt/yvGwWf0UWdyYiNP4Z51
	1IFuD2usbssdHcx1mN0hcwi+Id36l8ftNUUjmS8t7OTDfGIEQnD1fSfcmdOV+JJzNoHRt8o8prd
	AjS3dYav9pyV4iK7GEaKgs0cJFx8Ib1PpF3mfx1jZA3b6HM1BqgwldqSwbpuSuhuk0v/KrdEdow
	Z0kUNW2OxmOUKN9ILtAW3hpEwiqfxlGzWf9gcrcivLXtjG6gd68TEGrWr7eYUpCHYzi6N/BDh3L
	ZSO9E1ZhaXY0G56qalF6bl9Y=
X-Received: by 2002:a17:907:3f9a:b0:c52:5646:aea2 with SMTP id a640c23a62f3a-c5261a3b3d3mr179447966b.7.1796407585783;
        Fri, 04 Dec 2026 10:06:25 -0800 (PST)
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com. [209.85.218.48])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3ff9b2sm146881566b.48.2026.12.04.10.06.24
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 10:06:25 -0800 (PST)
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c4cac7a7d3cso207855366b.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 10:06:24 -0800 (PST)
X-Received: by 2002:a17:907:3e82:b0:c50:d92b:783b with SMTP id
 a640c23a62f3a-c52621bfbb1mr207648866b.10.1796407584545; Fri, 04 Dec 2026
 10:06:24 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204093507.424049cf@gandalf.local.home>
In-Reply-To: <20261204093507.424049cf@gandalf.local.home>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Fri, 4 Dec 2026 10:06:07 -0800
X-Gmail-Original-Message-ID: <CAHk-=whBjwnL5VtQHQaS3t9B4=zH0To1S=rG3jwOzz7FVHYwTA@mail.gmail.com>
X-Gm-Features: Aa3M54pPd1HCMXcxH0_EkZW_nKV04R1_K2FnTIlA_SK5FjcLlllDPONn79PCYTs
Message-ID: <CAHk-=whBjwnL5VtQHQaS3t9B4=zH0To1S=rG3jwOzz7FVHYwTA@mail.gmail.com>
Subject: Re: [RANT][PATCH] sched_ext: Fix stale fair load weight after renice
 under SCX
To: Steven Rostedt <rostedt@goodmis.org>
Cc: LKML <linux-kernel@vger.kernel.org>, sched-ext@lists.linux.dev, 
	Tejun Heo <tj@kernel.org>, David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, 
	Changwoo Min <changwoo@igalia.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@kernel.org>, Thomas Gleixner <tglx@linutronix.de>, Jonathan Corbet <corbet@lwn.net>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Sasha Levin <sashal@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Fri, 4 Dec 2026 at 06:35, Steven Rostedt <rostedt@goodmis.org> wrote:
>
> I didn't write this patch. Putting my name on it is exactly the same as
> going to ChatGPT and having it create a picture and say that I drew it.

Not exactly. I think the real issue is: "who takes responsibility"

When you paint a picture, there's no "responsibility" involved. It is
what it is. It has no other function than being pretty, and there's no
"maintenance" of the end result.

That's very different with kernel patches.

When you send out a patch, I think the important part is not how you
generated it, but whether you take responsibility for it.

Maybe you generated it with claude. Maybe you used 'sed' or
'coccinelle'. Or maybe you craftyed it carefully by hand and it's an
all-natural and organic human-made patch. But regardless, it's your
work.

And yes, I can find patches from you that were generated with either
sed and coccinelle, and you verified the end result, and you sent them
out as you.

There was no 'Steven Rostedt (Coccinelle)' on those patches. You took
ownership of them, and responsibility for them.

And that's exactly how it should be.

Saying so in the commit message is obviously fine - particularly if
you don't necessarily know the code and cannot vouch for the patch as
much as if it was code you actually know intimately.

But I don't think you should try to foist off authorship on a tool.

Tool-assisted or not, you are the author, and you hopefully take
responsibility for the patches you send out (or commit directly).

[ Or - like I quite often do - maybe you generate patches that are
*not* meant to be actually applied, you then say "This is untested
garbage and I'm throwing it out as an idea in the hopes that somebody
else will take responsibility".

  That's my way to explicitly *not* take responsiiility for a patch,
and make it clear that it's an idea, not a final polished product.

  And that's also entirely independent of whether any tools were
involved: typically those patches of mine are all very much
hand-generated all-natural organic ones and did *not* go through any
tools that checked them for correctness. It would probably be better
if I did... ]

                  Linus
