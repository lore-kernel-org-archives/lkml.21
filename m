Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796164319;
	b=rbLrh52FTHEyKXAus1aHoa6EK5/PJC/v8w95arwoZaQ8BjTUOWclcJN7T5oTtRoYz0Ds
	 alZadHj3zDeI3VWk9TI1Tsqgu2K/tt48iw0Lb8zLtrBLcKufBCJ2+LsSbwSuRofMBbHgb
	 OPVUJ4IbC00+6he/JaGyOzz2rNnc3D+CY1lS7xEfejv8D6R14gMoh6IC+WBggkWF0oRsz
	 KJN98g+7cNg8Wg7RuHvwO13pxkjyQa+oQVB8jyMF5AEYMhma9/DkP4B/2JRSgSro+FohU
	 iUxdhfd4M//oRnJAyr/OvI3IB6t1j3Kg3/DWv7EIqnwtUaeBd7PqDWP9PPhQ4ReqVvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796164319;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 DKIM-Signature:Mime-Version:Content-Transfer-Encoding:Content-Type:
	 Date:Message-Id:Cc:To:From:Subject:X-Mailer:References:In-Reply-To:
	 X-Last-TLS-Session-Version;
	bh=hsiGTiSAb9VyXoB0dASQQ/IENqoXKARMvvNNP9HJsLk=;
	b=no/5F6Z7IqeWXYTZoY5pi6wNfN7eiR1AEI+lGw1FFBXPvJYxIsROd4uereK3BCEAuJ1j
	 iP2sH9uTY0j+5ujPtinZl30masFQNKUT5UrPQK0XsS1mjvMTqYI3FSxshJDVese2XYw5w
	 rMpGGeeQfZ0BJpvUQ0OZilJIK+tkXr6/n2RVZOORy7JUqr3yFKKuLd8C4veFJuPh4OI1C
	 82VTAtQqL8UdEGJoxQzr1aj9NzyrsBlktRLCUKhQIWJ/uk+RQ+NnRI4EzOQwBQfsaNbtn
	 pokJRgVrubVE1jhwx4dbY6RVOthWG2rTkitoQ92IOFjmXpgAFIBqWi0WECU/GQdLuGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=marliere.net;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=marliere.net header.i=@marliere.net header.a=rsa-sha256 header.s=dkim header.b=h897gsP6;
	arc=none smtp.remote-ip=209.85.160.46
Received: from mail-oa1-f46.google.com (mail-oa1-f46.google.com [209.85.160.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E046606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 22:31:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E046606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=marliere.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=marliere.net header.i=@marliere.net header.a=rsa-sha256 header.s=dkim header.b=h897gsP6
Received: by mail-oa1-f46.google.com with SMTP id 586e51a60fabf-451a49abd8aso11533249fac.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 14:31:58 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796164317; x=1796769117;
        h=in-reply-to:references:subject:from:to:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:dkim-signature
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hsiGTiSAb9VyXoB0dASQQ/IENqoXKARMvvNNP9HJsLk=;
        b=YqTElQa3Jm4CUu118rb1PnvRCzDbJRf+ABmOm9qRdfPfK1olM/ykypkgFvthb35p84
         +7CbbJyk//C5ek3CEBIKORKLWCnSlPllg1JEAAF2ggkh9mbI4mD2o8aAMS+3iCT76k2i
         Fw1gha3b1aO29a7H98O7WIj5H6YywIDxobXu0pS5EOsR1ldJtZWl2b4fa4kyDl1HaaFS
         kfMaVWRb2Hk+Lu8bPYGGvAHJcwQghsn4UFi+OxQ4STuEXsjyf7+TWQFmttxfabb2oS40
         1ctL7sO3oanW3evjbit0Ks9bxA5nu7eMKVsLT0aS/nrPQyfZzUofR15Xz0hEtzbwa2TD
         ESlA==
X-Forwarded-Encrypted: i=1; AL+hErE3a+XxW/iyijLmqXtFO6f5tsmBwxKuIBuOCsP6JxglQEIdVrt3D5zlbTizfg9p0DHddnocntxW/8mOM+w=@vger.kernel.org
X-Gm-Message-State: APuU4Z/giCwrmvmw1t26+vXSBfqJmjNFbGM5HQQ6k+119lFLmNqyq0GT
	6OOkiJXOypnR6WnEOKGnEh8kgHsMNqAzBN68E4rK4gVF5H7X7yXD+JuDGrnrJ2ji
X-Gm-Gg: AZFdTZc+pvUcBJkn0gfJCnfqRI/WO3dvV2W9HVFnj3vUGExG775hfVTMgpXkTNgsALX
	5v/4Z0mYGNacAvDqGo3yXKuRi4/+8LUwTElgosTX8/88FUcA1ASXSryBWLjIUXWkcZZypM24p3a
	L6snIgEwba3OerIey2frKYkG8Vy2cniZwzcqfxFLKNgQkkGz9LSUhxgjEMlG5nOCI+oPS/Kmmdq
	XThIwDPTYRQTPJi7Rol8VyZ86BSJdzV3clR5gzmhu1nt7oQWqDBHbDuS1QGY2ZwVD10rvIQrBaa
	B/HJmVAzuyum2ncaVlvfLM4mbNwbojA+RlJKf8xdOzT5+FCcfT4qU1JkKdZ+gUaCl1GKSsuO75t
	5P74DYfHA036xsH4C0Uz4pm1zeKqQkDcQxwoRsaBGNwY6uOJjyJ1np+pTwbSsPM/HNjqlMkuQ1T
	2u5mz16S9Niq2PdEk4lVxXNXUORPl4wA31xzrtvLVIk2EMXKsdFFmngQvOoullaVtQT35ma2Fqi
	3GvVsxRXUL1kTdItJFQfFsRxV8E8jV26kPLEVWkPffa4yd9OmdoJyiHodA7KKDTqskUap+GTyG6
	xD+a0moqxYnFqCDwfMXcTHV89S7GnG4dEqD5yqg11sMknTWpH5K5ilmf6SbHDRlGbcdaXV0madt
	yA8FUsSwW2dPP6kF9mJjkIIMc8kSaSxTYI0aZCDoLyLE9667nBsAQ
X-Received: by 2002:a05:6808:50a6:b0:4b9:e65b:8c2c with SMTP id 5614622812f47-57a09006951mr46430857b6e.26.1796164317204;
        Tue, 01 Dec 2026 14:31:57 -0800 (PST)
Received: from mail.marliere.net (137.65.66.34.bc.googleusercontent.com. [34.66.65.137])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc61659cb8sm35208331fac.17.2026.12.01.14.31.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 14:31:56 -0800 (PST)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 0657A60C95;
	Tue, 01 Dec 2026 22:31:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marliere.net;
	s=dkim; t=1796164314;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=hsiGTiSAb9VyXoB0dASQQ/IENqoXKARMvvNNP9HJsLk=;
	b=h897gsP6UkhFj1xJCn0qpsGZgorH3L2eNo4F7hye8iuXfApkx8zY5SinTf/XIbF2Ztp4LP
	rfUIr0fNHKh+4BOuElXsYeW0NPifK9XjcuEYzyWM1G+R9Bjz59iTV9f6wLVHXwWCmCcYko
	2WdAlUqavLPtH7WMEUY9GOTX/zZOD84pvZ4KLBijCXmfsGWoR23JXeuXlmqk/0MxPkSQPK
	tguN8QfQ94CTJJVvpzTxiEVRmvvpkOLE3RtFqchc+nlfJl9U6rIAocXPN0UnsbCq7pWIzn
	w+8VryhhCsjFQLcrk9D0ZJu5ekNJQnwBc/d1xU6fGmsrrtqVgMqdybnNTOz2vw==
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 19:31:49 -0300
Message-Id: <DN9R3WLBPNIM.3L8LP9B4LJD4R@marliere.net>
Cc: <linux-kselftest@vger.kernel.org>, <linux-kernel@vger.kernel.org>
To: "Jori Koolstra (CIQ)" <jkoolstra@xs4all.nl>, "Shuah Khan"
 <shuah@kernel.org>, "David Ahern" <dsahern@kernel.org>, "David S. Miller"
 <davem@davemloft.net>, "Hangbin Liu" <hangbin.liu@linux.dev>,
 =?utf-8?b?UmljYXJkbyBCLiBNYXJsacOocmU=?= <ricardo@marliere.net>
From: =?utf-8?b?UmljYXJkbyBCLiBNYXJsacOocmU=?= <ricardo@marliere.net>
Subject: Re: [PATCH v2 0/2] selftests: add option to print the time spent
 per test
X-Mailer: aerc 0.22.0-54-g53c95c98ab7f
References: <20261120-kselftest-run-timer-v2-0-9802690a370b@xs4all.nl>
In-Reply-To: <20261120-kselftest-run-timer-v2-0-9802690a370b@xs4all.nl>
X-Last-TLS-Session-Version: TLSv1.3

On Fri Nov 20, 2026 at 8:25 AM -03, Jori Koolstra (CIQ) wrote:
> For CI/CD purposes it is useful to know how much time each selftest
> took to complete, for instance, to know which suites to run for a
> quick-fail diagnostic, or what percentage of tests you can expect to
> complete on a paricular --override-timeout value.
>
> Add a -T/--timed option to run_kselftest.sh. When it is set, run_one()
> prints a KTAP diagnostic line with the elapsed wall-clock time just
> before the result line of each test that is actually run, e.g.:
>
>       # selftests: timers: nanosleep
>       # time: 12.34s
>       ok 3 selftests: timers: nanosleep
>
> The other patch of runner.sh fixes a bug when using --netns in
> run_kselftest.sh.
>
> Signed-off-by: Jori Koolstra (CIQ) <jkoolstra@xs4all.nl>
> ---
> Changes in v2:
> - Dropped convention change from the series (as Shuah requested)
> - Link to v1: https://lore.kernel.org/r/20261118-kselftest-run-timer-v1-0=
-53a838b2d62b@xs4all.nl
>
> ---
> Jori Koolstra (CIQ) (2):
>       selftests: pass the timeout override to tests run in a netns
>       selftests: add option to print the time spent per test
>
>  tools/testing/selftests/kselftest/runner.sh | 21 +++++++++++++++++++++
>  tools/testing/selftests/run_kselftest.sh    |  8 ++++++++
>  2 files changed, 29 insertions(+)

For the series,

Reviewed-by: Ricardo B. Marli=C3=A8re (SUSE) <ricardo@marliere.net>

Thanks!


> ---
> base-commit: 65e4fd942f72a9dba0e4e257290c4fa1aa756854
> change-id: 20261117-kselftest-run-timer-df3ac531652e
>
> Best regards,


