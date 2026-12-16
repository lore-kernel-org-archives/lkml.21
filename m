Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797392553;
	b=S478uk/tNnEGnDRiUNHVtdxoimEv6zK/WXWEM6HqsntGnbVB9B7dUy/gtwmxoW4kRaP1
	 U+lVFYD8XJEAL5fZ0ugcV7W0JGcNvMvbm0Qy3dA6McdeRfYT/NYzRwH/Iptn7KJcXn0tX
	 Dh+g2L7f5VManTFeHfefssAU9oeNSW7VT9dnB8K0epp2tnImOXV1m3vZgriRX+j7R5eEg
	 e7uqRI6XFhsurpL770nLtFV4E5jrD+BVfT1mIA4FFHWx+7APsQcWYlMk53eZE2j+931xp
	 G84UD/7XqW8fVtB6BxcW25h+J9GNEs3XX3M2ydCGArUJ3xKwAl7S1bCljhFzShzaqsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797392553;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=FnZV79w+npzVFrxSb6ZiEGxALYg8I+P6YUdxcj4LDf4=;
	b=qlNkaa19CJnFG50vF/Dk7I7tuQE8S4/tLyjU2yD4AjeMXcyo7P0jE1UhwYIwCkg0EJB0
	 9+4b89XxjXg/OMXBnkGXZr4l/QHllpeK2Yer6BIQ3hxAQnfXQsFo0Y83NKSEF1rHeJJJI
	 yL7uOZZ3gPLD6JlJvTE9RENIZYoDzS4CzXpD6ZDwhaMa7lfTITJqy8GAAqxT+3sU5ka+w
	 sElVD7a1vtg19AoOOotHIAnAp/32Ns7JFvMzI1kXSbwH3HA+50YVI13LlfKK6+MBNyZ3d
	 FLsigboG+imT0WbH6Dx3LPWX2fb7noxUClENWW36d1n4qGvix4pTyfj8y+whKywKSmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OWN7gcTJ;
	arc=none smtp.remote-ip=209.85.219.69
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5A58606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:42:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5A58606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OWN7gcTJ
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-9241fd763feso29549106d6.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:42:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797392552; x=1797997352; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FnZV79w+npzVFrxSb6ZiEGxALYg8I+P6YUdxcj4LDf4=;
        b=OWN7gcTJ9iITJ61LB1jB+bNiGz1H4fXaD+5FM1Kny6/esLzbbOhlxHlqlyteTeh+Dc
         2O5tgmzUYuRjYwA+4sG6TxTCZuBAbIe1CYgs2aBtGbOmvIwA8miH6e9zHcYJe6geqrnz
         DM5U/EuafLKaBqsjPlWuvla+Yo4XB+73roM9/hoQ+5ljflLy12hRIYCxQkAug1Ks+gvH
         sMV6UnyMYiPwPeLP0BZXA0kOLUt21S/BEjUvAjLZqbWYexAaSAjZmRU1wn+IQzjDf+UE
         jkVKXfznZmkGZUbu+QKqMACTKQF6Z3Z/vIBmMhKYG/pI/R9EsFNBiJIZRxD7N6SunhFD
         oyaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797392552; x=1797997352;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FnZV79w+npzVFrxSb6ZiEGxALYg8I+P6YUdxcj4LDf4=;
        b=IGRF/4PcPtz/XV0O8Mm6N7s+tdJ7fRzfx0HYHqGHQ6WPpD/jPBGrAFfKEIHgRDPRBT
         oLP3G4vjj18Rnz4q5ytF92PhLicpuoOBI0w0ZkjKyl4y18T8/GqM0eHRg/P8Y676SLDQ
         NqEHm0lHTvLhIr4BcWxVe6XxMUU17+hR5sio+DmQiJcvQ+Fn+G216KePNHyzCWtmGwcq
         j98OgQ/EK4ZHHQPI7xamTN5JpiA8XmzEymz40rjDMFypqPjVk+6/GdRuMIge8/w6y+RK
         hTmKK38RtRFxsas4+NJ+dB2f8sjrsEferlPPkQ8HEqSqsCnJx8V88/uPEKOfZkruMEIN
         dBPQ==
X-Forwarded-Encrypted: i=1; AL+hErEpR8Dcb74o3MI1IMqnSHsCwLXDcLq/g7TuQgVmHR+r/iZpLrqxo1rcGLTcIVD9qd38eEbJBIK0HQVm/H0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdiqnC6dDA2dzIAeFljuwphWb92A5cyYGom0/qi02przxBQ3lD
	nG4h+LhtPEkshHPP82T5Dk/HjAyZ5y66S3pRL50lVLOPIz8GhZXpf372u2avxzDqKQVS2JAOI/K
	mi2gJV1z/LQ==
X-Received: from qtww14-n1.prod.google.com ([2002:a05:622a:684e:10b0:55e:b0d2:26f0])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:8595:b0:533:2feb:9fe0
 with SMTP id d75a77b69052e-5603dd14ee1mr23894091cf.31.1797392551612; Tue, 15
 Dec 2026 19:42:31 -0800 (PST)
Date: Tue, 15 Dec 2026 22:42:30 -0500
In-Reply-To: <20261214145758.46713-1-muralikrishna2444b@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261210114029.32352-1-muralikrishna2444b@gmail.com>
 <179725916162.3136.2291633406072185535@kernel.org> <20261214145758.46713-1-muralikrishna2444b@gmail.com>
Message-ID: <willemb.3679170a7194d@google.com>
Subject: Re: [PATCH net-next v6] selftests: net: add tests for the QRTR socket family
From: Willem de Bruijn <willemb@google.com>
To: Murali Krishna <muralikrishna2444b@gmail.com>, netdev-bot+sashiko@kernel.org
Cc: Murali Krishna <muralikrishna2444b@gmail.com>, Manivannan Sadhasivam <mani@kernel.org>, 
	Shuah Khan <shuah@kernel.org>, Hangbin Liu <hangbin.liu@linux.dev>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Murali Krishna wrote:
> On Mon, Dec 14, 2026 at 02:39:21PM +0000, netdev-bot+sashiko@kernel.org w=
rote:
> > - [Medium] Running the new qrtr_endpoint selftest on a board with an IP=
A
> >   modem resets IPA's record of the modem's QMI state, and the patch put=
s=E2=80=A6
>=20
> This depends on the ipa_qmi.c fix [1]; please apply it after that.
>=20
> [1] https://lore.kernel.org/r/20261209095540.13069-1-muralikrishna2444b@g=
mail.com

> Applying this net-next patch after PW #1236797 does not resolve the IPA
> QMI reset hazard: that series targets net (not net-next), is unreviewed,
> and still has unanswered Sashiko Medium bugs (dropped early modem BYE and
> an unlocked modem_sq race) needing a respin. Please fix and land
> ipa_qmi.c first and repost v7.

pw-bot: cr
