Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898423;
	b=jEWOQyFZqF6e8aEZwKyi/a1ByYEYkwP3T9HeCq//+0d7AEAyq2BFtv3+VMwKixy2/MJJ
	 LfPT7ObfFeL3CLPI+rRgTBJ+rherCv0sI/q/qGsGqMiIimFP69qeMkJC6qiQpjBBm76my
	 pBT2MRUuaeeNfue64U5OPTMWbOH6Dl9yDxDzgtckukjoHC0TdmbDxW+ZO/sPYtg+3GZxC
	 Y/QLnIJfzFl0cTF04mGUK8RFaLjeZtcTWrS7862sLI72Pyjv2hu9FaSce6gQpeD8W5XXt
	 6opvaQSrST54t72MNycjPvDmbKZnU4OufrZSzSv1XCNequLIZZMN8OLQMhZ6c8GGeiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898423;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=ZCzI+vBmybB2YrP/J1Wyjp+QI7BZiHcj9EYeo2RVaVs=;
	b=0FqE7d66smQePkGPeNlPwyHHoYcbZm1l5PYzgYeHYtQuGfOQLJ4b5guYgYfAynwqR7rV
	 0tcdcJVMR+RBZsyGi5s7kzTgiLbqRQaUD3xdHzcOlGTyCaOr2KJCRQ59X+OGEtwgvaARd
	 yXV1VtLh2wdhXCdKPRdww1arXcONdiCTuuZf6lPYJ2LNbGf5IHLVTvJayRPW72f/LRQFK
	 C/FBIxxj+qXLXfennm+qQTpcE+0GvbL1pIp4O8cf7aCLsI6Kyg69wrSAEi0ZthNpDrbiK
	 VZeexZWL1JxX4Ls4IO1ALRxiv+sE+p9vURwX3YBXQd8c9an0w23wJjBYvoD788PN9Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.217.46
Received: from mail-vs1-f46.google.com (mail-vs1-f46.google.com [209.85.217.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63668606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:27:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63668606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vs1-f46.google.com with SMTP id ada2fe7eead31-7db23484485so642974137.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:27:02 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796898421; x=1797503221;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZCzI+vBmybB2YrP/J1Wyjp+QI7BZiHcj9EYeo2RVaVs=;
        b=ktGo7jHb8aO26aEtMyOSDPlbSP8Be+CQUn/kMo7OV8bC0AHtDRj6yWMnWvVZO9UEsN
         KINyVPOwfLY+b4W4QcbHTYrGBnYYzlZxpycqZ+tTfuM9R6J85Bt0t3Oga/2IWOKuFU/K
         xFrc0t2svlqoh3sEcJ/jloGteCCFnffaTpR86P6Z2CV6mo6smXAApGaPJH99RJzFHUej
         V9V37nP0RC+P3L2XFHvruFH/FwRN5mjyqJQ00cAvkhmHr9PB5sA2HGyUapXbrTXGYL+V
         yBp7gN8yOdMEO0yAAe3etk1O7Jcw0Yli1OVbLy+Dbqld7GGRCuVlZQ9kvs/PAezBp1LE
         t/4Q==
X-Forwarded-Encrypted: i=1; AL+hErFpGSs8Azi1GXOx8zohDqS/z2mesyfkuG+2QV9UsmVSh0mfwsx3ZirpxoOmukxHZGGP+/QCdM+epMPmDns=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQilkURbaTsBBa1rcPUhSL/kw2Lvkb0emwJo+qqzWRhd/yKTDE
	R0CLItiwKik3HHg1fkcXxF4oAHQWtJQqBzM43715HvvYstjDhBImWNBECn6XHVGc
X-Gm-Gg: AZFdTZenicMhtnzVCzcYm0eLpfJR6mcVCuNgvJ5Z0jNPLC0HROmXcwstoXCKduYGPjO
	37Ffc7tEY6Zn6J9B9OYr2/Pjc77fEMdweiiMPrHRK8WJglSUut70TfhWO/z4WgiEuRVRErHdDdY
	xs5O1BQw1ITWdv1cDPmIqg48KFiFd82rY5n+y9Bx+2WFRsj2fjWT6nRid2hlNZABa29XXkKkyOf
	+mN4fptvqZYvth/3B03g0hj0xTCJzWBeBHQI5WOPQ6mo7KAPtGXe3Cqx94h2WYz5p+w/ljYSOIx
	N5tX2xtZ4DsDAOCmMXPNNSK4IvMl0J1ZRv4wwjBRZbxZxGDZl6aXYkRDKXe9RHWLbzK0Y2XOh6q
	fv7n0Kx5E2BsugRnEtZpT429MXGYXRvy9Vla8B10QJ2PMkI2r+pDACwNf0cFfAF3l0TfYiw4Op+
	4vkw1SWmN+S+P3wYbEsc3QL/ghYxieeygTTzekn7Nm9EHkUfrUeXSvK+Mb+ATgXG0ptLnAoJg6x
	x9bTDOXHB/yxWW7fvueKq3+ozWl3w+ZDy2WGR6tWqdvz5YGPQwinBS20hA23hYMJcpBSzvjMiq1
	uEHHPoOXacORzOGKolYglpqnXlNGuWpkBONgQAfdY0Wr8wH0Gk+weII6vYhEGe9DpH7oJS9oglM
	fNno5gDSvufiI
X-Received: by 2002:a05:6102:390a:b0:7cc:b162:ea33 with SMTP id ada2fe7eead31-7db48f7e0e3mr2929072137.27.1796898421321;
        Thu, 10 Dec 2026 02:27:01 -0800 (PST)
Received: from mail-vs1-f45.google.com (mail-vs1-f45.google.com. [209.85.217.45])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db485d6a7bsm2076301137.11.2026.12.10.02.27.00
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 02:27:00 -0800 (PST)
Received: by mail-vs1-f45.google.com with SMTP id ada2fe7eead31-7db23484485so642970137.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:27:00 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHXBUx6pldDP4RAPVadrHf0uzrQEPJK6oQA3FREz8HNnORzoEQo0EZ9o9e8PVSXzf8t04/nuaFxmNcofb8=@vger.kernel.org
X-Received: by 2002:a05:6102:943:b0:7cc:2daa:90ee with SMTP id
 ada2fe7eead31-7db48ee0944mr3708124137.15.1796898420737; Thu, 10 Dec 2026
 02:27:00 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210101755.2043272-1-johan@kernel.org>
In-Reply-To: <20261210101755.2043272-1-johan@kernel.org>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Thu, 10 Dec 2026 11:26:48 +0100
X-Gmail-Original-Message-ID: <CAMuHMdX-8SQqgJd-dM6C2H1qJsDHgek=JNWMkbfxPimi2QcnuQ@mail.gmail.com>
X-Gm-Features: Aa3M54qbvGzhBtuXMYY9xNJzvqhwMeCuYFxt3ie0ZdyJ7v0kAIu4qu8reiSOxjo
Message-ID: <CAMuHMdX-8SQqgJd-dM6C2H1qJsDHgek=JNWMkbfxPimi2QcnuQ@mail.gmail.com>
Subject: Re: [PATCH] docs: security-bugs: add key points section
To: Johan Hovold <johan@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>, security@kernel.org, Willy Tarreau <w@1wt.eu>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, workflows@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Johan,

On Thu, 10 Dec 2026 at 11:19, Johan Hovold <johan@kernel.org> wrote:
> Add an introductory key points (tl;dr) section to highlight some
> important but commonly overlooked instructions when reporting potential
> security issues.
>
> Acked-by: Willy Tarreau <w@1wt.eu>
> Signed-off-by: Johan Hovold <johan@kernel.org>

Thanks for your patch!

> --- a/Documentation/process/security-bugs.rst
> +++ b/Documentation/process/security-bugs.rst
> @@ -8,6 +8,17 @@ like to know when a security bug is found so that it can be fixed and
>  disclosed as quickly as possible. If you are a maintainer and received
>  a report, there is a section dedicated to you below.
>
> +Key points (tl;dr)

Upper-case "TL;DR" is more common.

> +------------------
> +* Always verify findings against Documentation/process/threat-model.rst
> +* Always verify findings against mainline (or latest kernel.org stable)
> +* Always include a properly formatted patch with LLM-assisted reports

Shouldn't LLM-assisted reports be optional?

> +* Always send reports in plain text
> +* Always CC maintainers
> +* Never send exploit information to a public list
> +* Never CC the security team when sending messages to a public list
> +* Make sure to read the rest of this document
> +
>  What qualifies as a security bug
>  --------------------------------

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
