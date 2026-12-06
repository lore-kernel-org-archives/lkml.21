Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796518563;
	b=jectMmo+DLzO7Ox8oi3h580KrB3WuUZ8SH8Z1ZX0NJJEBG0HjEmbV9rYn1cKPTxW2Ana
	 436CyIEk98acOud8iJnuRpneo3reYta8Hj0FCz7TIMhmhLdkS5D7yM16XByEWX4uKt+Hn
	 wG+TYIpo4pdleiORKPyTDN2++CNQHRjF9gyxBKnNyTNsHx/UQqdHydGcaHKia7rXKRY6O
	 N/DAH9I05Eu+PfCsHryKlhIFrOm4u+WG4HZRFDlrJtYic3/UlSUE3FV0x+L+O34QgFyX8
	 3gK+m9BVWnRNxr3AXjaI91hpE0kDnXzKtI4FBMTNgOgJgNmQR1bLqUvkm8CUzdaBQXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796518563;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=8TarRWSsK81KYAiQfOpd+iHAMEiJhIETsR2qY1Fumog=;
	b=Y8eaIfDY4Pt76sGD98HPEjy1TOp7MgyKSUMdK1rq3mgAOOJW3BIz7/ujjXbeAqusMiRh
	 9gaXG1+ehc2syFYiSodNA5xxvZPvZI/n6WG8pl9CapE8IpmBjNarqirhhfs9kvtjOho6i
	 kw/6Uvb0wdTYqXjVv/OzP2TlfyxLF90mqyfVdGSUroR52k+4jsTusPjI2xzqUq4vnL2uA
	 AIbQT70WAFoIe8E6yzMe0bLVrdXNfpbt7z24y7N75YAgC4N7aWmkGlOlIMnx4PQ4WykXW
	 pUZfR4sIDWmTNMJUQVV0kPbcPmF2kDDDhZfnbW15vI86plsD5Munm+v3CQtPOrZ0fqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ISTvQvA6;
	arc=none smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D120606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 00:56:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D120606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ISTvQvA6
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-6df5e315bd1so2253222eaf.2
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 16:56:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796518562; x=1797123362; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8TarRWSsK81KYAiQfOpd+iHAMEiJhIETsR2qY1Fumog=;
        b=ISTvQvA64j2/a7mSkCIm/s+/YGlBYKuTMwoFPgD9EC6HIYnSbKvxKae51VS2Ht2W6J
         p/4PrSsKLmTMJMR8FULzyPes4qk17Jj8/7zh5jDLr3KA6Ilhf3wuKDcZ3MpuZZgPJm89
         aBEJEvmnMhzvNdf5ocsGyjgqC3cfBSNBgv/AVTjg1zcoaBYPhwvDSZeVXItW/Kc8SOJ4
         JVCGCv6WY9Xy2LultsNoH5MeJD4MWb4wMSVUehHu0oxM5TG3EYOCVM70wkZSMND0q9Vv
         LIjzH0S4rBQ28GBRvesP0nLPUIsfnF5EMPJNcDQf9VW2UxnRQH3Y8f5e4tjuI3FD5vJn
         oqmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796518562; x=1797123362;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8TarRWSsK81KYAiQfOpd+iHAMEiJhIETsR2qY1Fumog=;
        b=P5JY35XAHtTHN041xUz+j42BL2vWFWF7EFYrBRHgIohULfsP4N74cleBaD6AzkdNQr
         oCrw2eYZ9R7KIKFyBA0/eYv1ApBMlcgv9caaAjQLEikWggwJB9XGIPHhU3kOMSzyy+UF
         5wd1rDFoHUjcKopee55xt2a1Onx4QqNS2m15B2YRv1h0AM86sihEAFMVShEwK4BeuD0k
         vAwbS/DPt252RoqW7VoMOD5snFq3fYmLh76wyB1IfRtLjcxrrKLeosh7R1sXzrmArh3i
         BKP2EUx4PjdZKnjasZL8Krt3ieGW2aeU0Zx7ozce43vmHJxZXN+Ylmvox30AKF7wHgQb
         ifww==
X-Forwarded-Encrypted: i=1; AL+hErG76TCJJKprwZ/Bidr7RTGGEp5TQREngU1pNTPweDY9AyE8CrCeSbHFNXFyVk7Rzt8IoLlJLHQ5n1HeP30=@vger.kernel.org
X-Gm-Message-State: APuU4Z8vAM0b93+wheEBczkrO8rDgVbIsE4hO/DF5w5DmfVwFqfDYIcU
	nd1cbhMGf67IXnqbHftIZ5AGLpFib+Np1FTaNe1to7Xxxd+sfSMuLnYR9w7yBA==
X-Gm-Gg: AZFdTZcvO06AHmRbbWwRqQleGRKmq6uvJz/1bhZ3jHLAaTNj3dHEKV7NUyvZypJGP+A
	yocJHw+Hf2/XThBRwQbf0y0wp7ZUY2WV4Jt2+IZeddDEqVgcgRFABu90TyYrzqS3TuiadADr9z3
	qwqh8KYKLzzQjHxOjj/BJlrf/RyWoAG2zzLJSB7aWQhqUHBy0DM1wAJI+/2RCusrIbgZubJCcDk
	Zp8c1Z5yS/HW0PJL+Cz2n74vxNlIUs5vrV60UF6tW8rWrOX/RYT6HH/FbW+9+yaqlvOaDm/gftm
	UdBF1qc0w/G3mCVqLhyZuYZ0cyZb3hriAnIyst767U3zk/GvYAD8aRmDPpT9Au6+ApUEIFZEK6E
	YI/t/iA/CJ/uNm6UT8xNy9fjHAFOiWno6x/S8ORjws7SHnQObTJ54fndPP/tEsx4+ALWW61JYeZ
	BawSH5bC/T37fNP9fPSHc3/LT1P6WNcwdrS4X9eewPdw1/274SrR+VAm98wtIZP41C56PfSIGF+
	75QShVMHJzAoU37KXvkmlQxq22LdTMjceT6qQzT/BMYp3Mj7XhiUOjXg/nBu4PftbHKTh1BS0SU
	aEr9IHDY2NNH0jnIImKYlDt8imNPFzIWGiayLjwfqHrS+25OFT/IBbsK9Mg4OBwNPSBNCLca3Jz
	uDW8XOrCdU1i61Ul7WAjoMA==
X-Received: by 2002:a05:6820:1354:b0:6d8:d121:a970 with SMTP id 006d021491bc7-71bf20b6a37mr5952453eaf.76.1796518562110;
        Sat, 05 Dec 2026 16:56:02 -0800 (PST)
Received: from runnervm5g69j.bijf4uddmdxu5kgpny0fkvq54f.gx.internal.cloudapp.net ([20.221.63.97])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4e39ef2b990sm4434467fac.0.2026.12.05.16.56.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 16:56:01 -0800 (PST)
From: TAKANO Mitsuhiro <takano32@gmail.com>
To: Willem de Bruijn <willemb@google.com>, Joe Damato <joe@dama.to>
Cc: Jesper Dangaard Brouer <hawk@kernel.org>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 David S. Miller <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 TAKANO Mitsuhiro <takano32@gmail.com>
Subject:
 Re: [PATCH] net: page_pool: Drop fast and slow from the params kernel-doc
Date: Sun, 06 Dec 2026 00:56:00 +0000
Message-Id: <179651856094.2056.13986224623372902619@gmail.com>
In-Reply-To:
 <179636042015.834438.17668997268021609083.git-patchwork-notify@kernel.org>
References: <20261125184640.2407270-1-takano32@gmail.com>
 <awdsddjX8STuJ4WR@devvm20253.cco0.facebook.com>
 <179565591347.2620653.10113500685531469666@gmail.com>
 <179636042015.834438.17668997268021609083.git-patchwork-notify@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Willem,

Sorry for the confusion, and thanks for picking this up -- however, as
discussed earlier in the thread with Joe Damato, this patch was
withdrawn because the right fix is in kernel-doc itself (Omokefe's
"docs: kdoc: fix struct_group_tagged() parsing regression", currently
at v4), which makes @fast and @slow valid tags again.

Could you please drop or revert commit e35fcde45de3 ("net: page_pool:
Drop fast and slow from the params kernel-doc") from net-next?

Thanks,
Mitsuhiro
