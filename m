Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796390855;
	b=B4Fhw7DwXgFYQf0B49NgpjGCmxgV+E1YiO1eERctw2DBhjGGocvX1roPxaGLCEnlJ1fs
	 oLIPJ5To/Cw+WiAt7fZ4cUPu57qZ+zwVvdiEi4CMMpx9iqUS7O/4mYFM0KQS7rmysQ+Ac
	 Pl4UsLtOIhPJdX2h5CRsV+VCYLv4jYkQiwFXW5Pw/5hQt+44QHkKfz4pJIPAuLik/1s7x
	 DS/FaeM2t4LR0K+O+XGZLbWGsrMgs4ViqCKtqAOQeQNtM224b+UYENwr41lbi008qg3J+
	 ezQW0kibeVrBSLSDmN1k0ZtJfIxuTSF1GFtcy8vl7dZ3sRysVCIYkPZTZIoav3jzY4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390855;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:From:To:
	 Subject:References:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Ba8ezA97EsuuLbKsX+LdZ37dl9OwbWKfDbggl9fPm+c=;
	b=tqWsSUM5V2V0sJeWlTtU+uRJn+tVcbMKF21qakASz0sQ0d4SJvL/PYWMj1L+OoyBpWQH
	 YhS4Gg9/pOfOXhNc5wKoTSaogZdwoS+d3m1D8jPKeX3pAU0F+iZkjMq4YS/hO47jMuCpy
	 xZPYa2mpq/957e4TrEFAOyUeR1KbbzAVqKy0sewpFEGBtAKO0PxEXKV1vEnjzumXd9P3f
	 NMrBX87uJMzJQ6Uor4ZllcRaKFESziuQ+PEvz9czKOhuDf9pVsEDi7AiUO67RdetxhXC2
	 v/olOWcHXO3IVz1CbJw7nY4pwY2Cz72+Wm7BARR2++YUhR5PNTmJDzq4s8MbEuoR0+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DoPzDIZf;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=K1sm66Hq;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84A8B606A32F
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 13:27:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84A8B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DoPzDIZf;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=K1sm66Hq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796390853;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Ba8ezA97EsuuLbKsX+LdZ37dl9OwbWKfDbggl9fPm+c=;
	b=DoPzDIZfnp3p4PrcBp26mmbdHcEFFFg+6dycxb3K/c1wqeBo4HwYFGd7ghRNCLpEICxcVC
	hKNY3pfhUTp/1gPexwttqNxfL0/Dpw5HvtHms6cftDvGkC5OPQSzZBk+4CCredmWKY0gIX
	etFg/lhyM87ayX2Pr5xO+rUJm9D+aWY=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-538-noWJwVuXN0OUpHGSgWdAkA-1; Fri, 4 Dec 2026 13:27:31 +0000
X-MC-Unique: noWJwVuXN0OUpHGSgWdAkA-1
X-Mimecast-MFC-AGG-ID: noWJwVuXN0OUpHGSgWdAkA_1796390851
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bb6bbc025aso9312875e9.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 05:27:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796390850; x=1796995650; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:references
         :subject:to:from:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Ba8ezA97EsuuLbKsX+LdZ37dl9OwbWKfDbggl9fPm+c=;
        b=K1sm66HqRcOM4Rmk8s4f8pEFuIu8wQrMBhyBgxW/BQfiYI4FBsfX+2Xk7wZGCg9XXX
         Lojswm3DFntWq5OylKfllg2hSLZELgg2VoBs+dW8hxtbvubNMcgZWiDla/eAQBITI3LE
         gRIpNL+rZtoKAtgGsGt0fj5lMgMsIt2vF9jgd0DlzhKnqCScj6Gf+P0/hVaC5+rNNjiy
         aAK2TfWbcxzQYDwo2/aAc91ADhpBF3fTk6sGn4LmzhbSsZc8FV6E/A97QYV741quBjIg
         /T3M06yXwbfJ7rzt1qBCMvsf6hAFRlpqxnm5+hadNoFfNccP8dUf3yLrkO4zuxzQ3URW
         GjKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796390850; x=1796995650;
        h=content-transfer-encoding:content-type:in-reply-to:references
         :subject:to:from:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ba8ezA97EsuuLbKsX+LdZ37dl9OwbWKfDbggl9fPm+c=;
        b=veTwO1G3JdeOz4web3lI6mP9FE8frnFXg1+EEohDxFr2Boef/MkEwH6DSqXRabRxpx
         ZqX5abSllEmIzYYZ0jsYaGvpulKwuE2420a/xRizTPzx28X5rNc7+/4Lha/LMSgHMPAU
         ail0/Qw6rMEjxAxwSMed7x2U5dhvBKGaVhmEQojnXD0JyYEftEmTO/Twmkaw+d+r42Vz
         Dk6v44fDgpurjO4pbiYU1iGuKeD7qFGXkJgHvWluUKXWFMhsSfsuBWoiPE6bJT09mF+r
         w88ednGBI5uid/TliAD74SYj1UqJiorPLTm454/IgopzNzwgcr/mzarwgTQucN41CcNq
         kZzA==
X-Forwarded-Encrypted: i=1; AL+hErHsyr5mCDx4peDsMfeoMm9EGvqkuS7D6RGNkmBnaQPGDWBYQVvNsvxZAyM1YIFMwSdxEwyTL5iHUlkckL0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9HIc2d0TaOEqRftgRK7oqMnBJQc5AXmEPbmq1WTCcFlwaCecQ2
	XLyx/07AIjffaoABbygz7zjlu/KLb3LkfbtPm8uNUXdn0fcdrn7SZJ5Okk0kgNOavgvNWLWo9A0
	5YZpbb2byuex7lK6s3+8uBahhCekdMeD603gqCd0eQtzzVPikRWRMlGhkGYz7ApNVqQ==
X-Gm-Gg: AZFdTZdM5y9V5fv4qApcVsndspPiZQWCEzFmkXl7cyiGNYGX3pPaSJHBsCYamQq/cFP
	a6MzLdI4aEnlrCCk4kgM0mXPQnZDDdzEOJKsULfH3IN01ss6hJbMPpu4F4Zhax49dz6D/DRGxWi
	JqMRdIcUR4AihkzPjNU1OHIhR2i56egkAcoI52Ag9drBfwg7dw7s9P1sbnU6xbgWIITfjrezRib
	YyoUsNei2MCez6o7aBnXBBuKqrRpJZaEDaAJN8EfyIsgOjqKWbAr2HcNU19KMT5HQBJ1MlnVmFO
	BznNTSzwOKZeAna/9Kf4xa1GZGcsWdjfC7fHAqJghEBl39acmS/2Q0k96976hEEw16XfnGwQhQ9
	HgRVcbzv+GAXxMlXhwiXd9plJbW+IzRCILh8NlPbBEhEwY6sHNYfYnRzngTKC+dQq7Y6YdgmXVL
	rz+W5oDdmqQ9Qyodc7/yBjT1zNwf+U8KFDdIEqsPP15VdImgUXqAivVkxsktdjtRINMUX1vY/JD
	rSMptvkfNBU+4U+0F8ocvr10gxauFvlgnJLFfyGFEo2gjOYj2Mgaw==
X-Received: by 2002:a05:600d:1c:b0:4bb:e561:dda2 with SMTP id 5b1f17b1804b1-4bbeb8dda5emr30318435e9.23.1796390850551;
        Fri, 04 Dec 2026 05:27:30 -0800 (PST)
X-Received: by 2002:a05:600d:1c:b0:4bb:e561:dda2 with SMTP id 5b1f17b1804b1-4bbeb8dda5emr30317965e9.23.1796390850155;
        Fri, 04 Dec 2026 05:27:30 -0800 (PST)
Received: from [192.168.1.99] ([67.218.237.198])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302b0d4sm5617290f8f.29.2026.12.04.05.27.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 05:27:29 -0800 (PST)
Message-ID: <2d47882e-8139-4b4e-a0a1-cec3ea949b3b@redhat.com>
Date: Fri, 4 Dec 2026 14:27:28 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: ipedrosa@redhat.com
To: Jiayu Du <duge1256@gmail.com>, srini@kernel.org, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, dlan@kernel.org,
 troy.mitchell@linux.spacemit.com, me@ziyao.cc, aurelien@aurel32.net,
 pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr,
 p.zabel@pengutronix.de, devicetree@vger.kernel.org,
 linux-riscv@lists.infradead.org, spacemit@lists.linux.dev,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 0/3] Add read-only SpacemiT K3 eFuse support
References: <20261129144250.3212056-1-duge1256@gmail.com>
 <619edf4b-b708-4f11-b5e9-03668e3a0c54@redhat.com>
 <5mpfpf72pgxpouinr2y77npdkudok3tdpdwtrsnq73fdi4hlg2@j5esbwqralqb>
In-Reply-To: <5mpfpf72pgxpouinr2y77npdkudok3tdpdwtrsnq73fdi4hlg2@j5esbwqralqb>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Jiayu,

On 12/4/26 1:38 PM, Jiayu Du <duge1256@gmail.com> wrote:
> In the meantime, I'd be happy to send the current patches as an RFC,
> with that open question noted, so you can test them alongside the
> eFuse series. It would be great to work on this together.

Sounds great! An RFC works well for me, and please CC me when you post
it. I'll test it on the K3 Pico-ITX alongside the eFuse series and
share the results on the thread.

Thanks for the pointer to the downstream driver and the CFG bits
question as well. I'll take a look at that in the meantime.
