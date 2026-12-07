Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796602935;
	b=rm8jQXlcFwpOhKtmWpgVPl9y4U660i/LQXbFhq77LgEOr61PaFB/DBEAWhUbEOmKf7vb
	 7K/P+NHzri8PPPc/nSM8w3Ovd8UcTdLR9ToFEOugF3mzvLFc7NFcgwNXlJwPTKFDY3dPf
	 nWXQ+aYBA/6+3epscLEW7nq40S1zFAIl0fZVo8v64NIYbLchd/Mjvn9PCiSKp7euSA8tk
	 tOh6RmHRtev5EyFqMXZH+NKwlpH4k8wCxEgcpEHnq2i4Qx8wiXlE45WLmSqMUzYy51qze
	 hJWNkZ5jR6NARA4x3tGR3dppH9qgmrn/UnApvgxTZ3/20IxVCl+sZlCLqKR5mrkkzNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796602935;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=QUf8Gve/4kmJOCoPIKPTf8ktCvaCBJbfR0a/93ApoFs=;
	b=rz7SqzpTH/0YeWTUA5dy6OPMnUE9U6mjd7l6zxSwoHGRdwhApISkzmvi44JvF7vXYGyR
	 pg+7Dl+HrHPx1KBM63IUUGOnipyi55+UeAr6dEgItY8KYe9yb7lHyzi+jP2wqgAB0yjqM
	 33mljWFRucCAfF2aWBZmqePEMQvPxuMRFdYFsUWF5NJZpGlRd14rrxiW44w3CqGWbNrvm
	 68rSOvMFXoxLc9vnYXXYtFR7QMItlQCMB13j2h7qj3vn53bwmHUwUiQ1WdMPBZqPAS6Ns
	 dZvWlRFfyY+NxQQ78XnOHVTbGZxGZiDtWB+9+IjTA168ESYK+x1RyfpMgAQYXOuXqEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=EvJIMaqf;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13013606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 00:22:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13013606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=EvJIMaqf
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c5276c2a802so179336166b.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 16:22:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1796602933; x=1797207733; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QUf8Gve/4kmJOCoPIKPTf8ktCvaCBJbfR0a/93ApoFs=;
        b=EvJIMaqfpaw/d+YIiynLkkd3PHgCuX8xDmx2PhWrvC9Sj1AwNGAWC1B4nO1VnP/b+H
         jeGAy3Nyg/WtKSpfyORIP6FlQamm2r5jyg3ugbIQ+qQpygg36pFiR2qFH9A91dVnFfsH
         0DgHUgOfi2m8CShLKF33SQHSHer8fRR66XUKU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796602933; x=1797207733;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QUf8Gve/4kmJOCoPIKPTf8ktCvaCBJbfR0a/93ApoFs=;
        b=zMOfhUWp7z22NufyMiLI0QdJPF1C74zv+nITwIOEtAnVGaXc9g4iJNVaIARsAwl9S3
         wXJbuTwgD3vsCKa9RsrlRMO9S/oeCvWIU3Jv7Lej+EH4HYqBDj7zQhJ59/Hb8TkGBZV9
         THDZBP7197/1KhDNV/tUoP9grO/ryG1vyJcuklMfbxcKIwMMDP7n4msIIe+qw5QFvRwM
         8Y3/todBE1ZJ4i/X75c5lzFEeDbuPqUI154L4o5+j47aPaXYk8EuLRfVVh6sHRpfAvZv
         UENdwOQA7POTnRvaOU0LnbNK7tgEmKBWJr3KaMbxlpAPdP6sFxxfyU9uppLN0YWVSeJu
         wDWQ==
X-Forwarded-Encrypted: i=1; AL+hErF9oFbGdcaYMPMlTgsG6zwf+P/VYFoXSpnX5QsXivb++/iSOanibOdF5BbU41Le3e/hvvQaNOv2IgQWh9M=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Hozl76zL7eXCVZFnCchuI0wRclxCttvZtaw1gntwzkb5qvygF
	FDkv35HvKLKxH3EPildW3sAK1mp3RMODEfoCjICr0r+HSL4JoZuNVKakCprRtT086aJyj8dg/Zm
	7dXd66K4=
X-Gm-Gg: AZFdTZfAcVWOpURBxK2YcIqGxcUv2Y6vJ1VU0Uj626iit/rdn4lSArbkV6wqqyKi3wN
	dq4z+YtNfHkDo1M2bx5w/tb0Q0tmQweNvHx1WPDpoRZeCZawX57lHEcGiKlNcgeUNG/hnF9amoL
	HlRPNaTvHqq3wDyx80Sr99+XdogtSLzVFsILir8+b0BFbXPeGyeCUCn6s+QHLKKZbqxuRk8LwQ1
	Ypm+R3i92qC+fE0uTP/D1KrqTjrrd+8NYV/UYGPYRrDPGm8pDKh6Vh1tKKjl9azbw2nh9TmcsLH
	ZT8XaKpsJaqGPPCI7w8CP6D1BKP/7iCpyDQ9tpGq2OVzsh4Fcpm5QRB42Tye/XaSM99/nd78VeS
	VWWarfAlexaSQe+llYtOwqeE4lzi6TGaISEO0mVloD+ZzGt/qt1h9grtLoyM2vANJ8rw4nLZS/Q
	RwIvXxAzkrI9/i4CFhRndbZvjZ7b2sIK13u9yz2xcSgGcX/PR9LesU9duWJ+sKn0/Sip8j4wjwz
	6gVBDkvOEPkxvVBOXxsbAHJz+fhKd78cMxctv9MOQn91pCm8mvlGunZdqGaB9P691/p1t+Lhjig
	b0wKvwAUm1m1bnJH2HeRgDQL6pB2nTz2kZTEPYOzrUEmdzvjmtCU8LQvTFG7WzOJFk3c0KU7IK0
	qZw==
X-Received: by 2002:a17:907:1905:b0:c41:e0c0:e6b7 with SMTP id a640c23a62f3a-c52621cad02mr522388466b.12.1796602933531;
        Sun, 06 Dec 2026 16:22:13 -0800 (PST)
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com. [209.85.218.44])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c554b8b7d2asm105904166b.65.2026.12.06.16.22.12
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 16:22:12 -0800 (PST)
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c5276c2a802so179333866b.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 16:22:12 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHVpfVuow5M10wk8DidK2pm6dgKrXwZ3TJVjWLZai9A3ur6DgM8i56SI7xM6Ww4KjRgK3GbwEGoHJ9ZY+A=@vger.kernel.org
X-Received: by 2002:a17:907:2d22:b0:c51:3cf8:7d07 with SMTP id
 a640c23a62f3a-c526246ad39mr511933466b.29.1796602931945; Sun, 06 Dec 2026
 16:22:11 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204093507.424049cf@gandalf.local.home> <20261206072525.GA1047183@killaraus.ideasonboard.com>
 <20261206184055.541468d0@robin>
In-Reply-To: <20261206184055.541468d0@robin>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Sun, 6 Dec 2026 16:21:54 -0800
X-Gmail-Original-Message-ID: <CAHk-=wjVEgu5eSZh0oiu8VT0hQmxSBth0=6KAYa9+sphcRX+HQ@mail.gmail.com>
X-Gm-Features: Aa3M54pVOLH0N_D3hhY_02qt1nHrqgYf8XVopefp965A9vJAoQNK0n5Ye5ilIFA
Message-ID: <CAHk-=wjVEgu5eSZh0oiu8VT0hQmxSBth0=6KAYa9+sphcRX+HQ@mail.gmail.com>
Subject: Re: [RANT][PATCH] sched_ext: Fix stale fair load weight after renice
 under SCX
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Laurent Pinchart <laurent.pinchart@ideasonboard.com>, LKML <linux-kernel@vger.kernel.org>, 
	sched-ext@lists.linux.dev, Tejun Heo <tj@kernel.org>, 
	David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, 
	Changwoo Min <changwoo@igalia.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@kernel.org>, Thomas Gleixner <tglx@linutronix.de>, Jonathan Corbet <corbet@lwn.net>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Sasha Levin <sashal@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Sun, 6 Dec 2026 at 15:41, Steven Rostedt <rostedt@goodmis.org> wrote:
>
> I don't find it negative. What bothers me is that I do not feel that I
> am the author of code created from AI. It really did all the thinking
> for me. I was just mentoring it. It found the bug, it created the test
> case, it verified the bug was legit, it created the patch, it made the
> change log, it made the commit. All this while I just watched the token
> counter go up. I did have it make a different change than its original
> one, but that's what I do with junior developers too.

I really think people need to just accept that this is the new reality.

I realize that some people are still in denial, and think that LLM's
are hallucinating and making stuff up based on random pattern
matching, and think that they are just doing predictive text entry on
steroids.

But those days are gone.  Sure, you can use weak models, and you can
give even good models bad input and bad prompts: garbage in, garbage
out.

And nobody claims they are perfect, but neither are humans.

And yes - those LLM's are still technically doing pattern matching.
And you can argue that the steroids have just gotten much stronger and
bigger.

As do you. Every day.

So the important thing wasn't that "the LLM did all the work".

The important thing was that you reacted to the problem and asked it
to do so and got the result.

And yes, that's different from even just a year ago.

Welcome to reality.

                 Linus
