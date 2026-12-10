Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910846;
	b=aIIPlHsODP42NwUNEannF8QCkqVog/SpMvT42GAEUIb4sWnbfniLpnvs7egZyrT9Bn9p
	 vYyG0w6GDJNR//ZyefmhWfAs3W++yUZgSAWwYjvfsS2H4wtwtYHO6WQ5ej5SJjwkj+9Lk
	 RDuqz95aqrsRkDua3TiB71zT6BNCSE2n6rkOxlMY1HDLI0Bo+GtcJwEm24nDegGaVMm4j
	 zFYOS02O8YImtQ9GaDcPOQRHskNiNerjT7VE8OJIv1hBvG6aBIA/jdQV0USvumaV9HYJ9
	 vYRBseLCmzUDi8MMjtkEdRUNdUpG0zskXy5Am7uT+jNdewmq1mpf+7cBUsKZNRMR6YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910846;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Uu2RK/XE1EcIQxtCrGAnJx5Vjx0K3/GREHFHTbNNphA=;
	b=glPmc2a8Zy4CLFz411BOHRk6ZaLw8ASl8pLFNeOf4OhTLShp/Fm7gY2KuSVJM+11Pa7m
	 Rwqks5FIT98Yi9B0AQloz5jz84Q7ziMe6Mo7Rmlz3pLXrZmu4hMfo3cPbZh8ArlprYEDb
	 m8izyx5r2OvIhmU1ldR0SxbtHp/8MF1SAfEnYyGpp48h6z4uCzzf76LvqNx2VdHnJnO76
	 Glm/KmWny/k67zBD0BfK2aUvemKgFPT8Upau7mlnc1LX6jayTsHDoZQtauHdc40f9UO/G
	 R3m48z6vQwrbd5uNfXDE3beNe0zxOKy8IJdmJDwF5D8lz9nNe4dzxNEnV5BL7I7RlLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="Z5B/AnhC";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=JMP9XWDa;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84863606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:54:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84863606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Z5B/AnhC;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=JMP9XWDa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796910844;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Uu2RK/XE1EcIQxtCrGAnJx5Vjx0K3/GREHFHTbNNphA=;
	b=Z5B/AnhC1sDaofjTirB9KQGktmRQ/upy6HpeqkVUtM/5Z2Qc+NjH5NV3Je/PV63qIu7bUT
	EL7znrk79OQ93rMZWddqsZgPP93ODvEICe1Kxc5w2YW6kGV8iuSrBbbU3Y2k8pfFh9gJYF
	dOqa6aKrFmOuM2sTXule7y3TCVN41Jc=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-465-KqmyuDQiOKui3R8UtphFUg-1; Thu, 10 Dec 2026 13:54:02 +0000
X-MC-Unique: KqmyuDQiOKui3R8UtphFUg-1
X-Mimecast-MFC-AGG-ID: KqmyuDQiOKui3R8UtphFUg_1796910842
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4deca7972c7so1845167f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 05:54:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796910842; x=1797515642; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Uu2RK/XE1EcIQxtCrGAnJx5Vjx0K3/GREHFHTbNNphA=;
        b=JMP9XWDauX93awOOTBi12wedFg9hPAydvQjCq+RLFgPYJQbwJeNGK/bGuCuqJyEapM
         OUiYhhzEvotFcZWSk17cyBHtAPvf2xziKNlogbDe0uUwhFopZ7yG9aHQSPQDIulhRb59
         J0gJzwk+kSuzwMeraHiqvFBkSto+2YHQC/UO722j9SIKMGXDjNZ3zfWL13P6Suj0Pym9
         zNyhmPTdDq6ROn9XFpswEH1befSrUNlw9I29KSt7rWUadGybJyQcYX2tua29/VXbMw4b
         J1km69H4+dKwJXtYabh8lbcdiUYePIeDkr1ZG8UwCY4vpHgPj4nNAGNa0NyPz/pG1Z4k
         j8Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796910842; x=1797515642;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Uu2RK/XE1EcIQxtCrGAnJx5Vjx0K3/GREHFHTbNNphA=;
        b=RquuP0OhFgjv8XMU+lAyxtx1s8Q9x/ZXhWLhiukpk0eSis0MIj90qRm7olkEJjtzMC
         hGlUYITHqsHw5g5OMos76esVRRK/lYmvE62wGLgpFxiaakl2aMJIKJzcNLpcnWmuPYW6
         40jQK7HoYDHgCKJ7ajYkUlfVv+JrjoXWTeMxAAfCdXWzBSTSFvgEvRoMqBlx3TOjoVkq
         pexjJZ4J4miCpd2DeyBo+aXdoouW5vQzRfU7IqnmlPfsGn4HRNotjT6W+gu6eDciW9jS
         a7gKZlIRMtDx1c+sibo5s3YeiPPt5/yvCIaa+OdvTVrk90d9ZJFtyHDELOy4oQbGj79b
         eP+Q==
X-Forwarded-Encrypted: i=1; AL+hErGr6dx2Z8VDR/oxkPBZ8wqJkPB+NYbIePWI/cTesIyvMPnTXuvOKXWlqCF7jAC/NwMIXNcgjFNmK3rH5+8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmH5FH5vLMWQ4xvFSxEjy4u0GU061lH3qitSoGTwcIaJuB7XbN
	1KaJb1HvW3ptHoBC1JoDqF3EaqTbmmMGQwNFffTfIKJ6fB3KeV5POFIEUbwH/KicpUxj8h7XIEz
	/o4jbyw5i1dFQ9FSp3AX85z050UrlMwcU0llhxP4aTDB0LyF/XtIZ2vkH8uun1KTPfA==
X-Gm-Gg: AZFdTZeVrDJWxQ4V8hLPLGiK/JAEUO4B6JTHmYbFj9o1R8k4Mjb+YiyTcBmfY2SE43O
	RE56rY+w1zwRPv4TLzXbKeCB6fOnbS5D5HQS54wkVgpoU1gKnTMn2hBtVXCpvWhl91k4tjl+PzN
	MvnBcepnlBlBvuI+rcW7Vra9HIBBcNWsiYSFgQm+7NulXw2cFIpMH3a4i8pF9JJGwgjMzK7VINn
	Hnu9kSf5as6hCNh+5F3nr2zpFcn11FuGB+Ldp5qOmMjk/TMaOQ/xoUM9tMSqt/Yo7ZqxztMA87h
	gQndEe+dFlOkudNyXVF3IGGb73A2h80XlZrg0Fa7cc+uCd3L1jYbMOg5DOZNDuvI9axto1qLqkv
	vRY5R+dojl+6GTbdy1St2w7Oh7gcWE5H1AyYG7KOraLSe5WanMQYi81wCGAAt+VPuyD55EYfN7C
	LDKAh1/+w4tRnlCYZ4BhzGXmUuCTguWafk3gxYwcH3J1NzJDX1XaJ9DCFgSz/kahIWPrcmTEM8L
	HWBc69zuT6rKPmHyPqDhBDTxmeVyR7/Jup5uIRMPFe5RTq0RXDF/bc=
X-Received: by 2002:a05:6000:2798:b0:4ab:97ca:c110 with SMTP id ffacd0b85a97d-4e04b7820a1mr7638206f8f.27.1796910841763;
        Thu, 10 Dec 2026 05:54:01 -0800 (PST)
X-Received: by 2002:a05:6000:2798:b0:4ab:97ca:c110 with SMTP id ffacd0b85a97d-4e04b7820a1mr7638166f8f.27.1796910841308;
        Thu, 10 Dec 2026 05:54:01 -0800 (PST)
Received: from [192.168.1.10] ([67.218.232.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e167dce64dsm8121938f8f.15.2026.12.10.05.54.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 05:54:00 -0800 (PST)
Message-ID: <c4c8e7bc-e682-409d-a041-f2a491feb340@redhat.com>
Date: Thu, 10 Dec 2026 14:53:59 +0100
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
Subject: Re: [PATCH v4 2/3] nvmem: Add read-only SpacemiT K3 eFuse support
To: Jiayu Du <duge1256@gmail.com>, srini@kernel.org
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 dlan@kernel.org, troy.mitchell@linux.spacemit.com, me@ziyao.cc,
 aurelien@aurel32.net, pjw@kernel.org, palmer@dabbelt.com,
 aou@eecs.berkeley.edu, alex@ghiti.fr, p.zabel@pengutronix.de,
 devicetree@vger.kernel.org, linux-riscv@lists.infradead.org,
 spacemit@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261129144250.3212056-1-duge1256@gmail.com>
 <20261129144250.3212056-3-duge1256@gmail.com>
Content-Language: en-GB
From: Iker Pedrosa <ipedrosa@redhat.com>
In-Reply-To: <20261129144250.3212056-3-duge1256@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 29/11/26 15:42, Jiayu Du wrote:
> Add read-only NVMEM access to bank 0 and bank 7 of the SpacemiT K3 eFuse
> controller. These banks contain temperature calibration parameters and
> other configuration data.
> 
> Banks 1 and 2 contain the root key and SSK. Keep them outside the
> readable NVMEM ranges.

Tested on a SpacemiT K3 Pico-ITX.

The board is an early (likely preproduction) unit and both exposed banks
read back as all zeroes, including the temperature trim cells, consistent
with the uncalibrated early-silicon reports. The readout is identical after
an unbind/rebind cycle.

Tested-by: Iker Pedrosa <ipedrosa@redhat.com> # SpacemiT K3 Pico-ITX
Reviewed-by: Iker Pedrosa <ipedrosa@redhat.com>

-- 
Best regards,
Iker Pedrosa
