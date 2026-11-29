Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.222.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1795943351;
	b=0h/eqn/2QFyngGIInEvdEy1GgOOGBDRq3RhdJogKetD4COIzb6h9RElpX0Hr4SNlpWUP
	 m9ho8tXNK/thtbj8ascoQXdrkrkmd/yXgbYOS4EpHesGaAaDLyfggYcWmnYnI9LxCzNyY
	 2HNVJnWDPdkQhzY5h+FT0Of5hacBjvvvmHJXQa7rJ980+Xl8jxcLAx8l/5ajCi+SXwzGg
	 8c5kYmuCZ7ShrSeE/HvOE3tJhaWop8m+PM2SqEeXlBPFaH321R9GxFSGJnbSdvC7stPKs
	 5fxfVUK7+UonpZS8dXYAiBSQLskqmKlQeGAfJlYg8egXDDxE0JO2bWCRY/Pkydn7aeA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795943351;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FnDTrockLKqNzEDmdBZfACImqZFEcFoKc7MkH2iGm+o=;
	b=bo5S9jWG6UCTzlkqtZcqKXdOvTlpB/+x8rtrAUFDY3OoqRq1MRSB06kL7vvPLL1KXpVc
	 2EwjyrOfrYfpa3WE6vyHbzGrM8+hsJCqa4ssCWSgZz7G7x9+lSc8omW6bLp18BznHEylW
	 UpF8ohD7R8/6qcjttGYjR6AZh7TKVbWkkoOe6r7rRREDl9VGsYggfJtbaDK0x1LgEu9N3
	 MsDHiz2h/bF0cAKwcRDFzQAPFBfyUYu+eSr0WK9nkgNs2b3Q1R+kdtrQu9uqumPXzu2Mm
	 RBYxABOTsBPF8W+SRjkZ3c9uGnGUJOCeclLljQ0mo1KQEfEFTaiNhZEnmfIqdZoSKsQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=tomeuvizoso.net;
	spf=pass smtp.mailfrom=tomeuvizoso.net;
	dkim=pass header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TWGjHOjk;
	arc=fail smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5452606A329
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 09:09:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5452606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TWGjHOjk
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-930c0f9c1b1so1009225385a.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 01:09:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795943349; cv=none;
        d=google.com; s=arc-20260327;
        b=mUQ/VzxzuhZkVcve02/W5aGXCjodfsqDUnft5c7+lk6n74kU+IcasWv/5OZFkYFfgf
         8CnQRmjWmbACNnNimfaAu0GoSoZHsKE07Ujh467243iJ+6OMmK5yjQ11ywhTqa121DHi
         X7K0R4VyRNnVY4y9eKreDSRx3fox+OIF0hZFEXFgBvpMjP/O1C8e/uz5DhS3Tir7m/92
         r2JZ2G+km43qxXnlLaS72kGhtes9RbH/xP6TGz7bneA+CtA7omA/oGMChw2lJlF17dxy
         QDs0r2u6ZpN59aZfLbfCEKEcvOcbVN2nmRae83bmc7ehCbdQ2GdqsoG2b1N5bCjKqr4c
         rscg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FnDTrockLKqNzEDmdBZfACImqZFEcFoKc7MkH2iGm+o=;
        fh=ZWanFrI4QxVeLui+M6atx5ceH3rMrmPhJqLmFCMAyYk=;
        b=Ci9Z+5/99EiCskuruk/HXZuisZtWbJsyiVr0YZEYbrJofmVMNUX1MqKVMbfInswxAg
         c8iG159OAp5a41ihsrmYPxpopi7CE2xX0w1QU7n8Jygj5fQ8mHF1F0MyoEwYwz+/eBnp
         63r3Pn2uEdwaMo9HsCJzMPsdMA3nUjVGdh1CTPPOD1iARumnn2OxfBqgA2I7EjQpfO3I
         SgaeEdz84qsu/yxgDBlPqNAd0JV3HNzit/FzKOMI+tpELr+QH4nnqdIx9p+NMiiGLho4
         OX1oelpb7iM/UL+k2cByPkBaGh74OwQkKux74Sne2Ug/dHSecetdEFn+pQYJYUpQMKnk
         FbGQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tomeuvizoso-net.20260707.gappssmtp.com; s=20260707; t=1795943349; x=1796548149; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FnDTrockLKqNzEDmdBZfACImqZFEcFoKc7MkH2iGm+o=;
        b=TWGjHOjkCyh8i1LC9v2HrvjXDrVe8PeuAUXDz58x9noe2aBv7IssmWCGYT9rV4eMDw
         tynZD8QR3vYRGJACr64LfbBn0YHCQfJQ2ErprG0QxbifAs/zho8w49s5P1ewmUKSblB5
         23KmD1XtFnA9mndzmFBcN7855CEMpgOfu87xcouIUeQ/ceCt4irzFCdHXTHCbXbH/xNu
         dwFnBnqrMTEQQnLp/kAElZb3z6YeWahNo3b3xg/+YSx7N4G5WjnfdgVKewhr5oZhkK8Z
         ZXq8LKUcuNtAX/eJ7RFUz/70Eq7v7M0fKnvy6QJxl1k9dRnOXBdyRIMFSMLz5SHKvqmY
         FbkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795943349; x=1796548149;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FnDTrockLKqNzEDmdBZfACImqZFEcFoKc7MkH2iGm+o=;
        b=2woc3gJIk4EkxcEnSm6hO7HNKpo+wzaekR47qgp3FZ0JRZvP0g/bDKnRYK6r73cnai
         6JRPMGeJys0ZKryjhhNYu/2TCg2bu6UCponK21EKlvryAYPTWvK2ymKytB26z12QavQZ
         1RRnTCUVRungwkHSFVA3f23sw/gBtzSzuRlhHe8Sx2INMILr1fU6snQfNZJ9/F8flmXB
         t70e2orRv1EetdXLW6FEkz0ZggRqECdfp1Vz//5YxLnLZRbhSc4zL6FbhtOQ7MMjeCfo
         Zd53CktdtCGFmi2NJqqvMhJcaev3qswAY4yQKgDWn2AtXG+RKRBRUFXjOIxAbG2TOhTJ
         mMhA==
X-Forwarded-Encrypted: i=1; AL+hErF3xXlV4uHjTZDJafYUDwejdkk9VLXgVA8cJTKpySRja6ynPu/fEYdvSJidfJuxaRy09uDZw2ttXVifH7M=@vger.kernel.org
X-Gm-Message-State: APuU4Z+zBDswrTbsH8D9qGo7bpPGk4XNuMvozaVRAgn0vApkkNlJhgU1
	RD7OILxpIx/zIsfJrKAtw9U8EgtUX4sGVhKo5SE42SXRxyYlDZSXO4d+RigM1on0FNdXi0IGEyH
	1F8ykAU6kEgNVFSJt5qi8XEh1tJBuyun9v3e02F4egg==
X-Gm-Gg: AZFdTZcrm/k05KKUgKMQ4SXfhLSWK+vQcRjUbQeTWa+NNzpIvRhIgYpedNgBtGLOlHb
	KOVL8lqoh4qLXSnWMAIkDZ9jL99Jnbo5DuZS1QH80c7hOBjlOfW1H4VD4jssK+7o0BQW5Y2QgQ0
	urO4h/E2fmNgb3Chxn0ijc9L0Gw4oavi7xAGAO3zj3HeAri/qTuiDilKD25grZ+G7921DtH/1Ae
	MnGd+qz4KI5ry/w7kBVb/rWYu7o9qi/HQBhlYA/u6deTIE6sH1dGLIm0RRs9TReJRA1NmhPxDU5
	CDC4Dl6COZI2H9IA9+CE/VJ+G3w3HTBylgqcWpHrjISp6IuqYUiAFj2+Jm44OMkIynAxXJ5cNKh
	XAjx6KHS8TrYdRT3uqGYCiRIwF4P6HwyudaVY/FzIQTwcqGgR1sCZT00J//NomOFeEGpxFr3LAg
	vCBW2DUcQDlVub74wJbUk=
X-Received: by 2002:a05:620a:2856:b0:949:873d:3dbf with SMTP id
 af79cd13be357-949bab58cebmr5607247885a.59.1795943349594; Sun, 29 Nov 2026
 01:09:09 -0800 (PST)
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
 <20261023-thames-v3-3-3ab40aa17157@tomeuvizoso.net> <20261026-encouraging-musical-piculet-debfeb@quoll>
In-Reply-To: <20261026-encouraging-musical-piculet-debfeb@quoll>
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Sun, 29 Nov 2026 10:08:57 +0100
X-Gm-Features: Aa3M54p088p2E6A7GgcpyVfXAcHpn3uSf2z8DN35tS-j3XUAwdabl24tI07yYyU
Message-ID: <CAPsqS2Rapsi407Eop8D+SqujFvc=8H1207r_B5=0G8skdMFs8A@mail.gmail.com>
Subject: Re: [PATCH v3 03/16] dt-bindings: remoteproc: k3-dsp: Allow
 referencing the timers' power domains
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

On Mon, Oct 26, 2026 at 8:51=E2=80=AFAM Krzysztof Kozlowski <krzk@kernel.or=
g> wrote:
>
> On Fri, Oct 23, 2026 at 08:39:28AM +0200, Tomeu Vizoso wrote:
> > A firmware may drive the core's timers, which need their power domains
> > held; the remoteproc driver does not hold them, so let the DSP node
> > reference them for a driver that attaches to the running core to hold.
> >
> > Assisted-by: LLM
> > Signed-off-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>
> >
> > ---
> >
> > v3:
> > - Initial version
> > ---
> >  .../devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml | 17 +++++++++=
++++++++
> >  1 file changed, 17 insertions(+)
> >
> > diff --git a/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rpr=
oc.yaml b/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
> > index d6319c8e96f8..80eaef0a19b8 100644
> > --- a/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
> > +++ b/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
> > @@ -76,6 +76,23 @@ properties:
> >  # Optional properties:
> >  # --------------------
> >
> > +  power-domains:
> > +    description: |
> > +      Power domains of the SoC timers the running firmware ticks on an=
d
> > +      times its work out with. The firmware programs these timers itse=
lf
> > +      and makes no power request for them, and the timers' own nodes a=
re
> > +      reserved for it, so nothing else requests their power; a client
> > +      driver of the firmware holds them on while it drives the process=
or.
> > +      The processor's own power is managed through ti,sci-dev-id, not =
here.
> > +    items:
> > +      - description: power domain of the first timer
>
> first timer
>
> > +      - description: power domain of the second timer
>
> second timer
>
> No need to say that power domain is a power domain.
>
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Thanks, but I decided to have the firmware request the timers via
TI-SCI, so this patch isn't needed and I will be dropping it from v4.

Regards,

Tomeu
