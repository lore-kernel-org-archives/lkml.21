Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.196
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797852493;
	b=2At/27r8VOXYMbHk/tSEP/nEvJS8/7s1KajyPlzV3e9Vowm7aP+fHRe55KnwxB9VOHoe
	 JCdQG/ShfAJCTkzEpLcet3VoNqjepwLXD37pNcSJNYV7qXseGrVqUQTQkdfi+Sf/jte9H
	 BhUJlWwbh+JH9zEUtaMlaHhxm9Esg433AC9qu/CJBR8UqFJZi+UkvpMLzkfm3doDFS3Yx
	 gHlnk9LIoOm9DFvPrJktG3EH5G2J3159zcElONZuCTMhyL3caa9NspNG+48ruYDg7kibc
	 VeX12Zrd9iLfBTS3+tTs/Wt9zs6qO8WEHzRz4k74ReGgVS//5WxU1VpDT192uFnHbvg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797852493;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=myioAsNZSvBPGPIiUDWcWYnGeielCuFHuh/0OM86TqE=;
	b=HEQKemdJPyrxsrLQoKLsEedwODto9k2p66AdN6RqO1BAiIzCSwhoqd/kTDSQMK9eeQw5
	 yIYez6k1DL/mn5i20dLz0uQqmqqt+JCcd7mvlnmFPIkuvekvEuupTplUYrkR6lwFSt1CS
	 ljrzdijOucWw817RkizHXE4zh7fpuTuGtvCS5h27bwMCk8rhNz0iKbCn7nZOPzJtpPCyd
	 S7UPdxtGqMlnNjRGHmgGoUkyifPCHiV9etgSc0SRlBUiMhV8wfdq+H2NcAEugFy+oIrRl
	 qg04yl/A1coBt8YzD0mgIrUalCDrnuq66ulTIHtHr0lJfFvFAw3f+iuE8EmuWEY6R7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eEwUj+8W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.196
Received: from mail-yw1-f196.google.com (mail-yw1-f196.google.com [209.85.128.196])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9094C606A335
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:28:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9094C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eEwUj+8W
Received: by mail-yw1-f196.google.com with SMTP id 00721157ae682-8b7a47e4595so362067b3.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 03:28:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797852492; cv=none;
        d=google.com; s=arc-20260327;
        b=C6Dh36f4UHF3+iXC/cljZPAp8RSmsVKvdLNLUGGQU3d/lmtRvcbDM3c1AcHGrxxsfX
         AK9gnE8OgcT5MeWOW01n4j8NZdKZUMsSGYyJSMIRmIo3X9i7bb34JN8sWE2Jo3ujcd+v
         0zFCs22GDUXcJIf1R5CP52v0/1baX5PmOqufjyKKOqnlsoL8UANPW40ywXG5579oYrlf
         dbvbVYcCbioWpBjDP4wIMfgx+rqyVgX4yOZZu29mB6RD+Z2WUQ99gRuNDW35YqrKawU0
         JutXgY3MbtFnejYOS0y1ciG5B88EGTsp6fJ9v/Wd005cwINku6cQIL8ngAB0Aj2Q9JN2
         6vuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=myioAsNZSvBPGPIiUDWcWYnGeielCuFHuh/0OM86TqE=;
        fh=Pt91F8y8DZFVB9sl0Ukkz8rFfExfCK4NadOQfbmyX+o=;
        b=O3kTNbxwXN2i6S453z2uSagYYsbY6NcEX1BSHHzWDutZdtI5hX/ovcjMVy6qtDWHSd
         c0cVQc5ZMbZC4O48FzJWCDggAaPM5SbMFe5eIYvK61/LimBnsiQqSd/XrlqmEWrphgyB
         Mbc1vEO0UXawYrIeEp5g3tlNe96h7QqvP3SCSRnCIV3ixsJ1mxLRHfj4l69Tupm2jEPt
         na/Iq+aU4kdLDI6lj+TNroVMUNcc/QPSGr7cCIbT0SsS3YdaRpj37I4A83KpP0R/7qFl
         8qgnXXaRVTvPK6DIrt16a1gPhMaWpUTGvCo5xJojwoTs23C3qISLEuctDPJcyxJpoR10
         CKmg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797852492; x=1798457292; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=myioAsNZSvBPGPIiUDWcWYnGeielCuFHuh/0OM86TqE=;
        b=eEwUj+8WLO6RfTP+aIPAmGMy8i+u30e8d/Y8dQM1c722ql11DugTqTAuFZ+je+pwqA
         lxP+GCtvMCT4STMGXldWnsn/96jWVGurLdNoLNCHQ9UTTjOpKzPEgzB5OQtejiocW7Mo
         /OvmpcqkwTRlVSQ97D+EBky/DXajwsfN1MCWHbfTTrwU+FQxehlupStOjKoiIWEWZ347
         adM7NwKo+A7U2/4YrDs5sps5/O0zkItLlC/N8/Lpy9b3sHGP/hCojZdcCMrl4pDYg0Jp
         /iWClbqnPfXFoHaDZpFh4BgAuyS+jLkDLfer1F3ggjUtHXKHqFOzKMejUPFF8VN+VtdT
         2UnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797852492; x=1798457292;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=myioAsNZSvBPGPIiUDWcWYnGeielCuFHuh/0OM86TqE=;
        b=PH+rXFnFI3r0anqx/nO7XWn0BnlS+LRI1UR3udrvneK4BK3TfFAcFE76biZYEXs10n
         u0pl69Y+3y4WvuT0RSItfjap0p8+prZXdxn1xdDne+5b31sxwPkH6r30oZjzLhv06a64
         bCG8udVfpuETUrq+d7MrmxLFBbPUzcItWcae0hj4MlhorGB4wiGqFzFUQGNtrDKQheJ8
         Yzex1ajCdvD4bOQY4pAo/kxLqQ5HDr5P+tqohWvA1pQmZgm3a3dbB4ahHFLlUi2edxri
         AGWFo1ej2pcunlxTSVMY/GWEVOwH9eH69bgISz/b121ILEr34WdAyKIs9CK0P9Qa3lkx
         9dWQ==
X-Forwarded-Encrypted: i=1; AL+hErGO5pJTTLCqbvo6nZQwRBzZii2JCf2AP4WrC9ltosxPwmhnvf0lCr78hOnAH6PY1zyLNlJmyAEap6IHCSQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8qto86v/Che4gir7eNQwh6xsLjblENyWgjQ9BShAht/fVcCKt
	OODpXPDccp16/HZajQHZG64uUfJWI0zVsoat1mjNg2ZF3+yBjFH5MTCJ4tHJ94ZhCCj9jb0geU+
	dF5DRpVu7nxIJIqVZ/9QSqdGqOfYn/L8=
X-Gm-Gg: AZFdTZd/STTgC7a/QZIj8JMg1lJjj2exovORHXcBC17R81cJ7StRu80J8ROzqKJKaE/
	uyTM+mTepNk2s15fp2zY3lUsVw1sCLgjs1D1YbmY1FVIdww5FdymCeczZ7XjkT/mkMkFFiPXk4z
	oYAPlM6AU5BPZPooFnaoCwLpbDZvjVH+qrGiR4d6oBjHxuky5MZxXWmLQjyVrxnhv/vAXZkurdX
	jv0LXR0oCsXvXwGf36qlnxOPU+iM9IPK2JU9jbWTa7pHukBQXvGhwnN717PrbAe7dlmUTJh1xOs
	5y1g9yP+I7hJZCn8oNSZWI4ldG1J0/ntjtb/InPvyPhMCCkm/06rbn4wLVyRl+27N2tCzZoNQMF
	6E+ZNLm6yp5dtNxXQkrat7TpbxaTSvMqLThd4mwLvGnRB1bZbPnIE0rp2KEU=
X-Received: by 2002:a05:690c:9c0a:b0:8b0:a01e:2ce2 with SMTP id
 00721157ae682-8b8dcdc48f2mr29840437b3.15.1797852492528; Mon, 21 Dec 2026
 03:28:12 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219043310.3857143-1-l1za0.sec@gmail.com> <179765524472.382735.10746955999223823198@kernel.org>
 <CAAwbnpcmHS35tdbWNTPv1Gde=7R1nXMe3JOQZ1HrefLgwxLaoQ@mail.gmail.com>
 <CAAwbnpds-iL92051dNibgr_DXpobiumbQ78yR7Qr+w3h2tqzNw@mail.gmail.com> <87tsk8hvga.fsf@bytheb.org>
In-Reply-To: <87tsk8hvga.fsf@bytheb.org>
From: Li Zao <l1za0.sec@gmail.com>
Date: Mon, 21 Dec 2026 19:28:00 +0800
X-Gm-Features: Aa3M54q7TzLQRyUr6iVELUwVoKD0jmU9SlQ7zeXX6OZcutIACtkTHIA1lPxZnJ4
Message-ID: <CAAwbnpeBD=WF3gc9REZTLjYW-sg8Rheh2rAVOxx7QTtY0GAU9g@mail.gmail.com>
Subject: Re: [ovs-dev] [PATCH] net: openvswitch: only export ND data for zero
 ICMPv6 code
To: Aaron Conole <aconole@ovn.org>
Cc: Li Zao via dev <ovs-dev@openvswitch.org>, netdev-bot+sinfo@kernel.org, 
	aconole@redhat.com, echaudro@redhat.com, i.maximets@ovn.org, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	horms@kernel.org, netdev@vger.kernel.org, dev@openvswitch.org, 
	linux-kernel@vger.kernel.org, Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 20, 2026 at 10:34=E2=80=AFPM Aaron Conole <aconole@ovn.org> wro=
te:
>
> Li Zao via dev <ovs-dev@openvswitch.org> writes:
>
> > On Sat, Dec 19, 2026 at 5:17=E2=80=AFPM Li Zao <l1za0.sec@gmail.com> wr=
ote:
> >>
> >> On Sat, Dec 19, 2026 at 12:40=E2=80=AFPM <netdev-bot+sinfo@kernel.org>=
 wrote:
> >> >
> >> > Hi!
> >> >
> >> > This is an automated message. This series looks like a fix, but its
> >> > commit messages seem to be missing some information:
> >> >
> >> >  - How the issue was discovered, e.g. hit in production, hit during
> >> >    development, syzbot report, manual code inspection, LLM or static
> >> >    analysis tool scan.
> >> >
> >> >  - Whether the issue was actually triggered, or is only theoretical
> >> >    (e.g. found by LLM and not proven at runtime). If it was triggere=
d
> >> >    please include the symptoms, like the stack trace or kernel messa=
ges.
> >> >
> >> > Please do not repost the series just to address the above. Instead,
> >> > reply to this email with the missing information, so that reviewers
> >> > can take it into account.
> >> >
> >> > *IMPORTANT*: If you do repost (for other reasons) - please include
> >> > the relevant info in the cover letter or commit messages.
> >> > --
> >> > The evaluation is done by an LLM so it may be wrong, if you think
> >> > that is the case please reply and explain.
> >>
> >> Hi,
> >>
> >> The issue was identified by a tool developed by our research group.
> >> The tool combines static analysis with LLM-based analysis to identify
> >> potential bugs in Linux kernel drivers.
> >>
> >> These issues were identified through analysis only and have not been
> >> triggered or reproduced at runtime. Therefore, we do not have runtime
> >> symptoms or corresponding kernel logs to report.
> >>
> >> Best regards,
> >> Haocheng, Yihe
> >
> > Please hold off on applying this patch for now. I need to properly repr=
oduce
> > and verify the issue before resending it.
>
> I rolled a quick test using scapy and ovs-dpctl.py listening and was
> able to upcall a code=3D1 packet, but on my system I wasn't able to get
> any kind of primed stack bytes back.  Maybe that's the same issue you're
> running into.  I'll spend time tomorrow looking over the patch again.


Thanks for testing and for taking another look.

I have since completed runtime testing. My results agree with yours on
receiving
an upcall for a code=3D1 packet. On my unpatched test kernel, I also observ=
ed an
ND attribute containing nonzero data that varied across boots in all
five runs. I
did not establish the provenance of those bytes or demonstrate recovery of
deliberately primed stack contents, so that part is not directly comparable=
 to
your test.

With the patch applied, the code=3D1 upcall still arrived in all ten
runs, but the ND
attribute was absent each time.

I have prepared v2 with the runtime test results and a reproducer; the code
change is unchanged from v1.

Thanks again for your review.
