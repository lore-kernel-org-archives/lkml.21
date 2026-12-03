Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796324127;
	b=i2nPClbOOEnRdyjsYVCQ/58PP3UJ+KNwXFiL65OKQAdd1maQYlesz2OHSn6SDmTcGG9/
	 o/NEACAwg3jEu10aRk+TBBV4H/ItgWqXS1S4kDs3tbVQu0AsQ1Ev2SN+PNaw+bSKoQ/FE
	 FQmHAFeBng3MQchT4ENpFcC7ZTyDsEd2+nBqpWl+1/SeF6MDtVFtz/ibSxhQKcHs5Lr+m
	 0Y9MbGHTepnfrvj21Ne5u3tgHJ8XJe+gQthnHRx/meTZnhEBpH9G/50XcU/7TDX3vH9Nf
	 u6t3vZ3MdIreR12rW86PoTJz8S9K2pB1rqk4O1W7z6i0AHgym+yzaRMT12mCsYn6zVQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796324127;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0sDgsb4Xst5QidDE4sDdCeJUoqIPQj3V/bqxyPNwl5c=;
	b=A1nk9PlOt0TPN7VIRyO+SUK1MQAaXC6uVp+TH20aH/mP+Bw1uF7szqo0e6GW28zisVy1
	 4AX3XWVszwKuMd9kPW3NXi+GfcBL+LPTFc9PB8KHO2MsFlR3jKZxDyCRzHyPj3tol2R16
	 JauLnq/NAD1oxoE40UFQj7ipY3m8Iku7zEwZBwBm1TeqtUvfSPw7yqAVaFOJ7Xa9Jmo+B
	 XxrumpOqzslJ8lMXR2OPGqNYvVUXV4Fe7vp2EFJYc5N5Jb02Py1qyKJheqDy05wdjHQMS
	 bspTG5bTq7zAgeKSu4UFg7ShIfLMc7aMJ2r1dpjqzsASZtapFq8He2HVWVkseXeXdmw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FnTgaYkr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C59A2606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 18:55:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C59A2606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FnTgaYkr
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b5f67966adso865667b3.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 10:55:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796324126; cv=none;
        d=google.com; s=arc-20260327;
        b=Y/OAgr7rWYsApzpYSxWkl8hgmeXuv/0lB4nz1GlCaSMty3so9+Is8eMpp/U3wJSns7
         ORGARrLhtbqgbXgcHG/vjanoJA0NFFUhGRcbunwN/Z0F8jlY4KN4MOYQ68d4oQk42vFQ
         q59brn8Dbzv6DZESzAgamjATF583ieQtnG+cDdpG7bXWHDUjxzxHOu4S2rt920NpYh6W
         CGDNDSaLoKqQyE5D0YMS3pIHfv6FDJKFIywX1ogXvD0b7kC5//Vuxt9iPxE8ETWmzxSY
         AVGo5Y5HwXB5txPtm/l9YSEkEyNJlR66x9f1VQgCSEm15AS8QxAzlGEByT5xxBUFBFSS
         yD7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0sDgsb4Xst5QidDE4sDdCeJUoqIPQj3V/bqxyPNwl5c=;
        fh=ppLMjFdJX8xpZ1OaVU1hatsVL8hiwRzhZVZ0wWNOFBE=;
        b=COAixAaxDSGbc/EpDNNirgpa33ykEghpKDYG+ZwVP1BunvtEY6eBFgoT6FTQOWF7kY
         zObToB65IsGaj7+E3qre9y3Ra/zUvyCO9/h8JX8JJfMlCAWuE6tkiXsacRadbdRbawPE
         JHftO2AYly1YFxUh6SSZksyha2i6AA+Juhz4MwS3eHHTxRVi4AtUSh/h/M8N7U8gPhYF
         PcagvjUsfG8HU4tDzNdmKRmN8Lxqjwp+OdzcYhBJGLVmbDVHeD4GxOotNMesLAPwlwsr
         58Xz7nG55wD6gNqo1CY3V3brTay9qPntc58Qjxm/qb6DRv0YMzGvdJgQxR90Iyg431Dt
         n5mg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796324126; x=1796928926; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0sDgsb4Xst5QidDE4sDdCeJUoqIPQj3V/bqxyPNwl5c=;
        b=FnTgaYkr9PjORgD8Qms9StpeJAhsPMQniFqQhClzhNDSrh6SaKPe0+ygtB6tYMGi50
         SZ2JLqPgfukJdgOlW4DEjDQqgx44H3Qjykdl95cdIFxvAjvIdes3aYkf0loYPkPL/SUG
         gG9c23Y72UohcsqbBUt7WVtYdvp0SiKgJbJvKtWiyZjuYRlVNmQhxhWkuEk7x9ha1Dob
         ekUI3kRnU+Cr6xhxSqkX4h9Aj10mDPrtbiEw6ZXVBeAGRxLwPAfcGH+4R4JAPoEwQtf+
         sDVYOAMus2Fti6lLSLQjZYJtkUloz+3l657H+GwIuz69nTGdc2eUxYsDwttyupUIknft
         /hmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796324126; x=1796928926;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0sDgsb4Xst5QidDE4sDdCeJUoqIPQj3V/bqxyPNwl5c=;
        b=SxmGztgbGisHg6I9B6gglpU1mtR/8NK1iTkrW4NDQXEsszK4hs7tNVbi0x689YUTRT
         H5OsSCcylT4shqKwNLP0t+4iDhqQuCuZjO3r7MHyp4RlJBMq3TsbwN/U67bRbDGSuN1y
         hNiHunyzuXl55WTJnENyOhDwjca1xwpMr07/EEvk9x2KCAcYGjbt7/2mtJBwAdwdcsfR
         RYGTCc891sAeSHhhc2/LIn4wW5KQMuZ6jgr2yFoQKWSX60foSft7tOPcECUpxsbK9wK9
         KRgInGGzNhyN7MtgmuOFrk6eN7DNUgR3FUoAemV/uL0alreHr8ah606U3kNYXHrk+lvJ
         KQhQ==
X-Forwarded-Encrypted: i=1; AL+hErFH/vlBYNJWGZ/IXIY4RMjPGdB4TTzcjCyKjgx2hd2dHQP5kADzOrxbD6g80hj9PB2LhOgzjky7s1o0Dnw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+J3opCkqSB2emgds+xILdYnLPrlvyzhbiEQimqkAZpC2KuBGwO
	LA/JMrYf5sFpbPnyzGruiq6HHfo6b9jR6k8S4+SQq2ZH2eLop7qEm6aUFSPr0grg4b9PIHfxhgK
	K+Q96uX5DjZEyBhKtitiVHCoiVJbf7+s=
X-Gm-Gg: AZFdTZewErRVqntoB2P3Afbm6GMFscDkNFBuPfVtsOYaXy18ol0GxT6+xFOyUhxfevV
	vE0kN4Xi9pw9zDTA6k2Trv8AlVL7PmTMs8iqdgbBzbBVo1IsVMth4RsqNtf/gJvl00e8kfJCR8Y
	ykdh6Z0kPpSqeV2GYlOklbjdoeDT9eeElCIbBUDTpDXJMtt7J4a3g0PQSuqIfMW1W5+xF46+QKc
	o4uLkdbwzqCPYWcIA1hFnhBrcHpyWV/pD8ntWg/jmdBWoP6rC39Cnu/81143jsnAArwUkRPMQn2
	PJP1SY0PY6lturDXpvmVSD22iS9GNsLkgC2LWFBgu6rg5yvKz0gDDq5W+HhyW8qFp7bu6a/C9gv
	7+rcBGROcKkWJluwnNt24YNOrR6tOsYR+QaFBeE5dxFIv0If/T+3GbpFoG+gbhhEqV1O0YJChH4
	P4X/GEsw92HXVyoW1P+b/aM0MvuRijukiXuQPmJ0wAHUVYDBHAh6XcI7FDvz4=
X-Received: by 2002:a05:690c:6f91:b0:8b3:1390:fc1a with SMTP id
 00721157ae682-8b520319601mr194175347b3.2.1796324125733; Thu, 03 Dec 2026
 10:55:25 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203105952.3324247-1-sashal@kernel.org> <CABBYNZKQc-YzY+q+dhT4+PuN-bbFtCKObwnB=SHD0SD0dy3KhA@mail.gmail.com>
 <20261203175322.4123696-1-sashal@kernel.org> <CABBYNZJmLOs-kt8AfjwXisxGGnD89b0=p-DLNkKg=_eiuiGLjA@mail.gmail.com>
 <acb768544cbba05a6e97134d3b70756e1a7f1719.camel@iki.fi>
In-Reply-To: <acb768544cbba05a6e97134d3b70756e1a7f1719.camel@iki.fi>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Thu, 3 Dec 2026 13:55:12 -0500
X-Gm-Features: Aa3M54oBhZS8V32IbNK0RDRV4t7N6f_txxjuarYDzic6dhGCu4fDnPGXST7oyUk
Message-ID: <CABBYNZ+LeyRQSiVR4EbLvqtMbH6OMPp-ZCaMPY5w8ygWP0gFtg@mail.gmail.com>
Subject: Re: [PATCH] Bluetooth: btintel_pcie: Fix context analysis errors on req_lock
To: Pauli Virtanen <pav@iki.fi>
Cc: Sasha Levin <sashal@kernel.org>, linux-bluetooth@vger.kernel.org, 
	llvm@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Pauli,

On Thu, Dec 3, 2026 at 1:52=E2=80=AFPM Pauli Virtanen <pav@iki.fi> wrote:
>
> Hi Luiz,
>
> to, 2026-12-03 kello 13:01 -0500, Luiz Augusto von Dentz kirjoitti:
> > Hi Sasha,
> >
> > On Thu, Dec 3, 2026 at 12:53=E2=80=AFPM Sasha Levin <sashal@kernel.org>=
 wrote:
> > >
> > > On Thu, Dec 03, 2026 at 11:16:40AM -0500, Luiz Augusto von Dentz wrot=
e:
> > > > Can you give some more context so I can try enabling it in our CI t=
o
> > > > avoid committing new code with this problem. (No need to respin jus=
t
> > > > want a lead to enable this sort of errors in our CI).
> > >
> > > It just needs clang 23 or newer. CONFIG_WARN_CONTEXT_ANALYSIS depends=
 on
> > > that and defaults to y, and drivers/bluetooth and net/bluetooth alrea=
dy
> > > have CONTEXT_ANALYSIS :=3D y in their Makefiles. They're warnings unl=
ess
> > > CONFIG_WERROR is set.
> >
> > By clang 23 you mean LLVM=3D1 as well? There is a ton of other errors i=
f
> > I enable CONFIG_WERROR so I assume this is just checking for new
> > errors in which case we need some sort of history to compare to.
>
> There is LLVM build test (CheckKernelLLVM) with context analysis +
> Werror enabled in the bluez CI.

Is that using clang 23? Or do we need to update the container to use
that version?

> CONFIG_BT_INTEL_PCIE=3Dy seems missing from bluez/doc/ci.config that the
> kernel CI build tests use, so the build tests are probably not running
> for this driver.

I guess action-ci needs to be updated then.

>
> --
> Pauli Virtanen



--=20
Luiz Augusto von Dentz
