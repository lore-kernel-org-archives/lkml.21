Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797751530;
	b=buhUzH4P5BHm+zKF8/CEbzmr/42DNJvNEkAktzduGVKJ6Eb+qrZT7yvhp7KeICyYzpo4
	 dVZuTUrr5AAW7QnUGVhFM3jZCi1r7udwwnr1MSwGwnOm7V3HeN0zyZ9YhlXn+zX0n/nz4
	 WpEF9d4qHYMUd82DRpctuMWiRYQXCwii6FlAOKEPPEHTcIRq5SakFARd2cC27MO8ChSVg
	 Keg25bgaBhLut2Ih4Z08kLBMGuJCdwy9JtpMiPitr2S2kFwTMdBeGzSlq3sfEq89LOI+O
	 ZYdDnEr9mWO9MTh9Ma2e0muEqAGq3Ls2kkWhdnVTsvz+KqNMZgdPc/oJwQcSepHErog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797751530;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=bjl7JxsKMumfXTEDrIN86jVP+5LgXe6emqFvyTLr00M=;
	b=dTPO697JtsUYHGmbm3uy7jLjTI4bRvPRpge1apIHHb/X1jVjdwMSj+BdKGDTjYGLmSMJ
	 UYOkSD+n0u2JWCZNtdMsVlW+bPauRaVWY4HYNeTckdzSFvR8MAkp9F2he++VrDdw8WzzZ
	 O8qdf/cSoQpsVQwNt1epr/3dZkJmT/tddK/ZoJ3Hw0oa7NGe7nvSuYM8naYTX8YA+hRlG
	 KVVAdbx3B0PH+UDXGQajWJ6cwOUWFGP0Mil95j2vuGIpWSEtB598bjnGw7iou22+tmVOn
	 Jt5jnRFif+ee+D8eIFXhLhe6+jYDGMtytGog8cpC2U/bz+QKD3BiBPUr5btggFu+Kmw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eSTqkycv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.131
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A057606A32F
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 07:25:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A057606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eSTqkycv
Received: by mail-yx2-f3.google.com with SMTP id 00721157ae682-8b7c62a4bcdso7994437b3.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 23:25:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797751529; cv=none;
        d=google.com; s=arc-20260327;
        b=MTgL/qwc9SbJz3uOVVs252QKa8gtu/Envgw1r4KbJ/DtDQa6ZqOz28w7JFMT9ZBnhe
         FYha3o/ac+bJK/3Bii8Y81EwsSLomKXSNbPN8xTOGtJcMUFnD0OTLLHBYk6YSD3X/0O3
         KZH6/uRPT5j8/OnTPforSWA3/MLJxrwBguCShKRuEuSOcia/bU/DZqAMg4W6MDf6LPRT
         3AfsveYy8bxR7HTg8Xl/T5r6rmxy8+mrzMEKZvETrtPvgCu9Br0rDfqIS2Dpb3sLTuHF
         BxivC4ic/QmpY/1GGuzUNKggcSAqJaV/DxEW1Y0scHX76lcHbgnLhbIOQivyhmPnTJa8
         FlhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bjl7JxsKMumfXTEDrIN86jVP+5LgXe6emqFvyTLr00M=;
        fh=YQOZYSGatFrwCglIkruoGAo0GdehJhWlrFQSOmLtqEA=;
        b=m2rI4lL2XEuHfQc4lr/BwmCw8j3lDdbLLzIAVYMHB4RJtxb7QpwZk3x95RD8CbLT1X
         hFUafXf3rs+uThwyjbYgsBXQxUVtB0P1yBPnu3Lxb2tv4yIANwYCTr9TzG9L7tLGB5Tv
         9/cB+PTKoUARM1zOIogoj9QOAwi5JPibwzGNmJMuSsU5y2/c+iDwJYQgZDcwiVtk12qk
         xewB7S6LiYCVdaskdMWmiwm6Ubd5YCYs2FeNPUDi7+KlZqdxAXdMWLhiQr/sasdCW5EN
         C5QoL5DtUXmHVSolyjwhBFOf2foJ4NLKVR80+27RYcDZwqpg8Ofj+e1PwzXTh1QL5Hl5
         IldQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797751529; x=1798356329; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bjl7JxsKMumfXTEDrIN86jVP+5LgXe6emqFvyTLr00M=;
        b=eSTqkycvMIDmmueXn+OtIaMRz8Lpqp6XcK+uwFLrK0/JDzcniBp8egmLLaVQN9OrBs
         UjQuN5lZPdFEO5/UXaW61vL5DV4zqMXHjYaTTozA+XOBYChBhMb3VpYb6ge+Gk5XGmBO
         XYdpUYo3z8PGWJAXvbx7mWwpHuzHOLvZGRVMCPoyRkN16stpRtfYruYq6wf+RYuh1EBj
         omiJTVqTYoud1udkadfX9GyT+mES0ayy2UKYtZwUjAIM9Rf6K5tjqbX2sU8HrarY+xX4
         muC61RP7PPSuTsCkM7t3ljf001wuSccFqvjAa/qbKO4hliVLq1XuozqoZn+N4k9E5ZME
         gRMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797751529; x=1798356329;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bjl7JxsKMumfXTEDrIN86jVP+5LgXe6emqFvyTLr00M=;
        b=gDWTAaxhP8tFVHTnZ1+wsiVDtDRsO72nnZAX1zyQPPdGNktvZ4XjJn+yl//QoirEnF
         dB6c2vCgWQKMERtB/TRVLhD9pkVPoH0V8kuKNJ4tigkG4uGnpofgxxOlaqxyeeIrpxHj
         QGW1zTgVrDJ9oSTbLlfKVsVIBSxZi3m1t4WDW5LR7SJOlYWorE759JlTbpoQBlMLko9X
         xxocdRnmfmoDTIlNTHysrOVPx8Zg5vmT72QsYZxf0SZG+u1dyknNbe/zyPXb0+JQe97u
         u19S27tK+e0NgRhfNa+YwGDDJC2rPOUMJRyXXWD3aZvEgpFB2JNCTBG+l1Dq3LSyI9Uc
         mhDw==
X-Forwarded-Encrypted: i=1; AL+hErFJVrtvPmPnF9EAcuzsd8UWfQRILRHItPu8o7sfuqfT0vxZi0UH8jnka5sGC0exX0T9/DAtYwl1jlGto2k=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDxNfzHQOGTTVLoGQE4Eq3+KSfa4Rg3D0fCzQi133G1napl9f/
	kGonSLBCeaDXYKOtSZXgvrB89NDCDoRlhTWiWvVxa6kgwKa8/duLIzd//H6PIRBo9ue6Q0qq5a5
	ApObrUu7VOKTkY+Lc8toPV3Pgkec0Hsk=
X-Gm-Gg: AZFdTZeeRtbetVL0J0xeSr9/hLRGxNPd1Jqv/49lMNi9aoB68ABtIalQ0z7GbO+Vcr0
	axcVsaRsHNaTLBZcY7DIIUyqL+s5iilr5P2y1uiVNmcTuf8mdO6tUjgh7iu8hyBWC8HwVl2jYe1
	tZSQPyoSymeIKVQHtgfe0IUwbUwwk+m1OUqVsuJNWuM534JWqDTV4w93JbDqTQCgy9JCHjoebjn
	r+8BqdnBVtGJY6EbYI6rU0e8IoPLhHSWR4XfsWOH8jxyjZiF537No7VUomryl+YCf7XWXcs/Tae
	dbBFWE1E6NDbFgecClWoRcnCi+ZKCQIPhUxvsn1f+VgURh7kMg5Q10MylR1XUV1m8zA3U3IIu7x
	JOuAurtBDnh5xVTcb32szE8weYIKNNnG1ajhSjcPIfcjCBwopahzJQzbutmWSFftpEeOCkVq08Y
	j6HteK
X-Received: by 2002:a05:690c:38a:b0:8b4:f787:a127 with SMTP id
 00721157ae682-8b8e34022b4mr12491477b3.69.1797751529207; Sat, 19 Dec 2026
 23:25:29 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219082030.725312-1-l1za0.sec@gmail.com> <179766869808.382735.6722072224640598624@kernel.org>
 <CAAwbnpcHCFnB74P+PNK2LoxwmYRv85yPBMiPw5=2vQf-Sk2sSA@mail.gmail.com>
In-Reply-To: <CAAwbnpcHCFnB74P+PNK2LoxwmYRv85yPBMiPw5=2vQf-Sk2sSA@mail.gmail.com>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sun, 20 Dec 2026 15:25:15 +0800
X-Gm-Features: Aa3M54rOKk-qOQGvzDQiDaQ5KsVxjj-FqkAsufEQzboQooobRfi4R0AqjCJRZR8
Message-ID: <CAAwbnpecFrxY=o_kNURJ-nJnVoRLm8zQqGuOz4cTR7n0KuPcTw@mail.gmail.com>
Subject: Re: [PATCH] gve: free XSK buffer when DQO redirect fails
To: netdev-bot+sinfo@kernel.org
Cc: joshwash@google.com, hramamurthy@google.com, andrew+netdev@lunn.ch, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org, 
	john.fastabend@gmail.com, sdf@fomichev.me, jordanrhee@google.com, 
	nktgrg@google.com, kees@kernel.org, eddiephillips@google.com, 
	maolson@google.com, jeroendb@google.com, willemb@google.com, 
	pkaligineedi@google.com, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	bpf@vger.kernel.org, Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 5:16=E2=80=AFPM Li Zao <l1za0.sec@gmail.com> wrote:
>
> On Sat, Dec 19, 2026 at 4:25=E2=80=AFPM <netdev-bot+sinfo@kernel.org> wro=
te:
> >
> > Hi!
> >
> > This is an automated message. This series looks like a fix, but its
> > commit messages seem to be missing some information:
> >
> >  - How the issue was discovered, e.g. hit in production, hit during
> >    development, syzbot report, manual code inspection, LLM or static
> >    analysis tool scan.
> >
> >  - Whether the issue was actually triggered, or is only theoretical
> >    (e.g. found by LLM and not proven at runtime). If it was triggered
> >    please include the symptoms, like the stack trace or kernel messages=
.
> >
> >  - What hardware the change was tested on. For driver fixes please
> >    mention the device (and if relevant firmware version) used for
> >    testing, or say that the change was not tested on real hardware.
> >
> > Please do not repost the series just to address the above. Instead,
> > reply to this email with the missing information, so that reviewers
> > can take it into account.
> >
> > *IMPORTANT*: If you do repost (for other reasons) - please include
> > the relevant info in the cover letter or commit messages.
> > --
> > The evaluation is done by an LLM so it may be wrong, if you think
> > that is the case please reply and explain.
>
>
> Hi,
>
> The issue was identified by a tool developed by our research group.
> The tool combines static analysis with LLM-based analysis to identify
> potential bugs in Linux kernel drivers.
>
> These issues were identified through analysis only and have not been
> triggered or reproduced at runtime. Therefore, we do not have runtime
> symptoms or corresponding kernel logs to report.
>
> Best regards,
> Haocheng, Yihe

Please hold off on applying this patch for now. I need to properly reproduc=
e
and verify the issue before resending it.

Sorry for the inconvenience.
