Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795942164;
	b=eqXqW89eMdU0NVAKw1IVaWPeyCfiVU0MyCQNiufg904T4JKjy/iA/Q881wOmrBNIUsle
	 4mf0u7Dhqt/SAAcMX1kBvDv/Kws9DRKZQ1fuTm3ZIMnvIkf6kdu/fwQbfOFtrxJmvvdUO
	 CaZZh7UVzPEOWNYICW7rhM6DlRp9P1yydh0gBVakjjB8jJd+aRwfS6pvpWHiSGBPb3mNx
	 LJ7IrByFuhOhWf923bEN6rhs2QXsOSTp8JVklPNCnmmLihxDOr0FJjaqus5x1SUtIekUd
	 fTgGuIgW00jUFxgOFs3xt4QQ2JXBym1aBvR6Ox+SYNAGODJYTKn2nkiJZRI8jKAZ2hQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795942164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=RXWg8BhiV8HMPIvxQTv75Vja8pLffqLkgqBwU3MVL0o=;
	b=AwYUHVGOpJAZX2ERCpp0IFofb8VmMRiwokVC2rmpUAVDQPETshe5nKr3qiQkev7ZDXQK
	 52foRYfNTkz3boyDafrqfNO+34J4BbBngTJL6exN5sp3Uft6PrjMpdGY6jnZJMWovczbg
	 4uBFtQ+O8/aRomuLoD23eMzfnJ8/SdmzB6Uo/YFeYEqSkHtRQmL0Q196yQYT4XKgi46bw
	 /YzEYU/4rQOmgTcbiMmLVb7XW4ZLmxLi23piXSa5qFcUdLFUPojofiYU+Sle1ASrNZSOL
	 7jXl8DXKPJgtsvipmDnIKJIZ2wY+6HukVZYeVVIaB0Q/L7Z8ZiMdiCXWdfcd2dFPigg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=tomeuvizoso.net;
	spf=pass smtp.mailfrom=tomeuvizoso.net;
	dkim=pass header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="Lyd/Cpwh";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC9A0606A329
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 08:49:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC9A0606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Lyd/Cpwh
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-9496577d4c4so1082519385a.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 00:49:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795942162; cv=none;
        d=google.com; s=arc-20260327;
        b=lNxFd8XDfaI2xjuRiZWkoPlpGVJRStx155suxeHxJ0jtstEsewJLyIxHSRks4Qtt0E
         iwUYeHBsGA0T1WKp22CQ6lqX2fMp/E0yy+zIdi8zV0uKaVmUB3EWNBLxyex+mwSjkUTE
         7gkGnS5d9B3o11Yx9P0X1U1eSNlirgdO02g2QyGj6drtwE+QJJqooRJGE3CYW+NmS/CL
         4jJbl1LsqRq3+Z3W4uILgJaPerz4PJ3ToD2yPwDLskABppclT2lGPOlZoDHigdQa/iRs
         uu7H05014gGyt2ncVa4udsQYAcU0qoxAaMuzmCqdGBZO7c+NmP5trj8plAHkCPg8Nuba
         E7jA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=RXWg8BhiV8HMPIvxQTv75Vja8pLffqLkgqBwU3MVL0o=;
        fh=fZjrBxJCR7wfNKWjzirftPI/VLt99+jpmzRPd94A6SI=;
        b=dPE+Qxgj0RrJ1kUWGBf4N4KhMf3n/3U917nfx6bqO0+FHP8y9z30pYX3D1R7JOX6v9
         XHOJTLuD4yHOJqzFAw8p3NdTNS9rZ6lI/1UfZFkChhEDwnqJLulKnys56k59LTszQ7X1
         dCbBjZZs6Uhwg/RCzMNeicbd7w+jeQ5WRgcLgjDZpq6IqOk1ZBlheC671+aUT6DA4GEH
         L+fUDBnGqYWlM8TAfrbq6ZGcihDp4LkyBep711SUPBgLtuY1DMw4VeGonKTxwZkixlGb
         Aje69mADpiXprrZMz8q9r4te+31gbSxIPbkmfLQY5iYI7uZHVmd2RHxqAZgHDkBqJnWE
         tLCQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tomeuvizoso-net.20260707.gappssmtp.com; s=20260707; t=1795942162; x=1796546962; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RXWg8BhiV8HMPIvxQTv75Vja8pLffqLkgqBwU3MVL0o=;
        b=Lyd/CpwhziaZqroXW4mHNbNKcri2pR3UEOLTUdH/hTeWW9m90ATVAiYVX+K2s7ziTb
         Dik+Y/M4yWBhHXZquvGyN9S8iuukn6SR8au+PSspd09Neqvys4Y5ixgpDSIrfGibwFpv
         xWCTToPGKjFJBVq1fg9A4O37Bz338U1txqqBjaXT/auzra2VcbeEV5EH3dYlAENCQRpu
         O2d3l9gwj864TOZUiJTnD6rUdTLjQbfr/mkOqrxpPJgKWgKELiwCr04pic9r+b19HXbT
         vP/DKwcRm1q+4a/bjIUhOMy9ZD+lCllu+pXRGrEAzMS94EJsIWwWsT7OWKS/6s570FTy
         wKug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795942162; x=1796546962;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RXWg8BhiV8HMPIvxQTv75Vja8pLffqLkgqBwU3MVL0o=;
        b=tYCgXwUBpxFO7w+VipryNVGvw32WMtndUbCc/xyp3KSRaM6OS1psimEZkbWBzJFm3s
         oMf42btv2lYfeW6/JmPePGSV4smklUF/dlbkzxq2eM2cCO5CYKPH7h+PVgPN15JCyLio
         juIk8OTa5kZb8pjkVGAVu/gRLwfyBkbXxhLbUkbctv00SgSZCMKyorB0AK3s/mlqmklu
         Eweywj4pUhFEl3wacSvzS6Z+XbAvP2mWvmUriU1p3Zh86CeK1iy37PPZUcTghHN6R7Wp
         FvtERw27AIcrK6Ezzum2gPPg9lbDJPR/hx8KZ8IvyS8aH9Nstc7h2GUJfBuK2cPx48M6
         3Oww==
X-Forwarded-Encrypted: i=1; AL+hErE0EHmrtDXSc8v6mLX1yP2IdWOx7wioBQEiW5HEblp80VJR7m/qwJcV9sBwjNn6D5/gveVaFhhBtqlYxZQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/3tf1KEsZC3VU6y2tV7pRjahZWvhIG5Ku4mwC92mH+JmDusW9T
	INygcgj/u+bjyW5zZEhyLfZxXuHAueArTZy9dYLyMQy2Fxnu8TcZcQmCJ+abi1f1vqV5ulAxe2g
	97rwnLZHEK3xvoy9UE1lN+hcKkh3IPA6tNp7Nl3QctA==
X-Gm-Gg: AZFdTZfQOwyvJSoDHZtVtibZnuZPox66p4gNUWeYC577ItBvNOxeNJM6hmOqnSXQJfx
	kIsNbUzrVROxSExtAMnhknWixQfw3dYWC1iKXdsR+fc76uFOylMrsXOE+mYOuAnIpzSOYCmd4pV
	gji7NW5j4pFc4ripWGcWsfIIc9rx0E2AxjVr3i8TF4K9I0kEp6r327/BWZ2dVRRVG+l4p/2aW7A
	S+K7PzJXj+QgBvM7quLy/QB1fEdrWV+obvTmYYtZPsP6YeXNhYBCHAAKUfQRmq/HbI6dJteGmRW
	wXmpmbzvjriCdcS6FmBFcTQ/g9nTptQXeNpuhz8s14z9wf6OuwkzyOdfg/iYi7bIKBh3B6AMI3q
	+v7dBKbRX/K+4VRkw4TzpmWrpjHWbb8mOYQYL9IohXNldTESTVy0ryYEVNR7VNEyehqCVX/TzZ2
	0xPCZyOkOnedVbX4GiHDE=
X-Received: by 2002:a05:620a:29c8:b0:93f:2bca:2cf0 with SMTP id
 af79cd13be357-949baa09d3cmr5138971285a.35.1795942161665; Sun, 29 Nov 2026
 00:49:21 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261023-thames-v3-0-3ab40aa17157@tomeuvizoso.net>
 <20261023-thames-v3-2-3ab40aa17157@tomeuvizoso.net> <20261026-illegal-gifted-rooster-047a1a@quoll>
In-Reply-To: <20261026-illegal-gifted-rooster-047a1a@quoll>
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Sun, 29 Nov 2026 09:49:10 +0100
X-Gm-Features: Aa3M54p7GJ5Ss2cjXAcaMR3h4-G0ruol84bIbd8RXtmKmjpssIV0-_V6Q9_Kr50
Message-ID: <CAPsqS2Q=ykF35p-W0QQQYKqt6VoZYtux2QEZU78Ys7gb-1iEbg@mail.gmail.com>
Subject: Re: [PATCH v3 02/16] dt-bindings: remoteproc: k3-dsp: Allow a second sub-mailbox
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Tomeu Vizoso <tomeu.vizoso@gmail.com>, Nishanth Menon <nm@ti.com>, "Andrew F. Davis" <afd@ti.com>, 
	Randolph Sapp <rs@ti.com>, Jonathan Humphreys <j-humphreys@ti.com>, Andrei Aldea <a-aldea@ti.com>, 
	Chirag Shilwant <c-shilwant@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>, Beleswar Padhi <b-padhi@ti.com>, 
	Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Oded Gabbay <ogabbay@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Sumit Semwal <sumit.semwal@linaro.org>, =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Robert Nelson <robertcnelson@gmail.com>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
	Jani Nikula <jani.nikula@linux.intel.com>, Tvrtko Ursulin <tursulin@ursulin.net>, 
	Markus Elfring <Markus.Elfring@web.de>, Bjorn Andersson <andersson@kernel.org>, 
	Mathieu Poirier <mathieu.poirier@linaro.org>, Suman Anna <s-anna@ti.com>, Kees Cook <kees@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, linux-arm-kernel@lists.infradead.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, linux-doc@vger.kernel.org, 
	linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
	linux-remoteproc@vger.kernel.org, linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Oct 26, 2026 at 8:49=E2=80=AFAM Krzysztof Kozlowski <krzk@kernel.or=
g> wrote:
>
> On Fri, Oct 23, 2026 at 08:39:27AM +0200, Tomeu Vizoso wrote:
> > Allow specifying a second sub-mailbox that could be used by the firmwar=
e
> > in addition to the first one, which is taken by remoteproc.
> >
> > This is required by firmware that doesn't use rpmsg for their
> > communication with the Linux kernel.
> >
> > Assisted-by: LLM
>
> Drop
>
> > Signed-off-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>
>
> DCO mismatch.
>
> >
> > ---
> >
> > v3:
> > - Initial version
> > ---
> >  .../devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml        | 10 ++=
++++----
> >  1 file changed, 6 insertions(+), 4 deletions(-)
> >
> > diff --git a/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rpr=
oc.yaml b/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
> > index 278b88b7f906..d6319c8e96f8 100644
> > --- a/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
> > +++ b/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
> > @@ -51,10 +51,12 @@ properties:
> >
> >    mboxes:
> >      description: |
> > -      OMAP Mailbox specifier denoting the sub-mailbox, to be used for
> > -      communication with the remote processor. This property should ma=
tch
> > -      with the sub-mailbox node used in the firmware image.
> > -    maxItems: 1
> > +      OMAP Mailbox specifiers denoting the sub-mailboxes allotted to
> > +      communication with the remote processor. The first is the one th=
e
> > +      remoteproc core uses and should match the sub-mailbox node used =
in the
> > +      firmware image. The second is optional.
>
> Instead list the items with description and minItems: 1. Don't repeat
> constraints in free form text.

All feedback taken in v4, thanks.

Tomeu

> > +    minItems: 1
>
> Best regards,
> Krzysztof
>
