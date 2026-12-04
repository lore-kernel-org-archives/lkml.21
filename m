Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796425487;
	b=goY587VIOeFRI/qIlXeBILFOtDCTRJa0sh7G4nFz6F9ijLz0yBSX26olIK/5hzQ9fCDp
	 dImBxxRzyY8wdchuMnn1h3WmBS8du+FCr4Fa4jZd+yxhlOTj3Nx2ee8ryEHr4uFEDkhpb
	 pCUZVeJ9xzhYr91698SWiZwNU4KZHia+GLM4PUnmeQzMo4frlSnfqvKFrUwQqRKO5fV1n
	 r8MmvCD4mqZtlhJMjWVNrgZYf2HRcjw1a2+JBkOTZdJ05YG7SwR/B5os7TVrWmM+b7Rjf
	 A0rTHWu773ufDNaC8Rj6l9WgXkB7iRaGDYsy0Po7+wsay2AEaQjywDMoBD5fa6IEVfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796425487;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tmSnG7JNHDDrSXkklRZWdpioC/KwRtizRt022vPA/MQ=;
	b=TX0LV/LXbokCzw3rcJOMqOl+D/6m05r/i8sXoreJG1+cWC9oY/idkBYclkepa558G1jY
	 Ajd94wEnKmCIOLq/b/4LRneAX3EEMbYnm1g+vFIperbgEIJnTb7OOTkk62vDG1fLzp7oP
	 cepUfr/o70u4jMvgpCiasbwYD+pRVrPC0uwu/jEJ9XocH8GY3ES9002+GcxlJsneC2q2l
	 kysmBAmDHJABSrLVZyhpKoIAJ/V4/OYo1iNwO4IMy2Uln1KI4VPcus8/VLFeGYU02rCnQ
	 ZWe+Y3WdiLfnRYHTHWN0nHS2nkes3XXTn4gjkK/Zi090YiyaijsXxbQykAmneekMXSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pNLw3SHB;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1982606A32D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 23:04:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1982606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pNLw3SHB
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so12443985e9.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 15:04:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796425485; x=1797030285; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tmSnG7JNHDDrSXkklRZWdpioC/KwRtizRt022vPA/MQ=;
        b=pNLw3SHB+Zcd0Hl3cPGM0IRwG1nlZfsb49U5U+b8ELFhhxJSCP5O7lOLDTahciBZJN
         mA0uU16Ow4YPEAUDA3UiJTgxJD1WH27uI9o6S152VICUSc7hzthJsBJZd8MR+tkwqH3y
         bMLgjuO0NcGoTRWAllgzHm4SWXjgEwEo37jk2o53rVLZ0HT9Ng3vCq6uJ43VGjCI4n3P
         iTRNILGfmPARtozEgfLXkztHLLLdOPyAHc+AxCX4k7d2/01v/sEFDnUXPXGmPzl2Ykkj
         hMteUBZCIpgO6NHwao60aRLtYR2xgxW9FDT71GQCcr0N0Me1TLRfM9PJRHTKS+iNKeah
         soWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796425485; x=1797030285;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tmSnG7JNHDDrSXkklRZWdpioC/KwRtizRt022vPA/MQ=;
        b=eZd8A1soHtGsCdPDtnM1uhdcdgk1bVPUs7isd4H6W6qqUcRB4gXNvv5yGcSyMJ90t0
         HdRitrp6UP/q5AhxIbOFZpZqrZWgl6HfffT55B0jEr1i0HP9VJ4y2fqJMIg0Kbl7AtuJ
         ngowhqmXo3Ao0uaxFx1O8yV6XQasCxJDUUNKQOpQknax5/vPRXXswDmYZETb7Lwcu23r
         MANg1I9ck7vd6V55UupW+Ffj9yfhSXQIcBFTEWewVIjuJKj4smH4xSw7BCV9DfJBVmdf
         ksLCuDicxt2LtSRy8BdwYWVoHtxCG0PZY2mjhi/cyRidb0vJmuvDtK+HY+/76xDTb+ay
         hgig==
X-Forwarded-Encrypted: i=1; AL+hErGoMUR0HJ0V9+VCCr3MzZut1jQp9eh47F6V7ppjL9ifjwUPIrPAucyfj1YEYTqhawORMs0LZXLuduSl9KE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ZEXAivGWChglwR19tBoiJXIPy39KTwFfNAmQWBjeduI1EXrrT
	LP598edcJQPpqKjq8LTXWElIbcwoQw62n+tc3VdRIrWLoRVYAdZwWRk5
X-Gm-Gg: AZFdTZfFN1BcgxHHtUg64C7BRDrQpLLNAcQpaKcSfwhnJJgDTiibElm3hUQjCsNX2sd
	h3mCv7TYRxb+sYyQlTfYMvA7365PwOJKacsfKK4iyWS4H5Hh7QockzYxg2aKgVjWRuML+KgbGE9
	b10qMTnwDA4Q6JDh2xVlvxMOp4Sz3h67xp99egLiqqD//xnIXdoGwROqCSf2JsJ5Pi1mgVIEwjm
	ksl99ewNu13dJwhUFQyFYMhhN2U7QpOvxIuqvZ6zkr4C2lz7a39XHRtGYVqT6fKNEcR2nPEHO0S
	njoYsQsEe8clxERSncqfKJQ5O7lcjBxs50pkSVmCA3WpnxAHsA8T5EImFJeeFECiExWrnQ/f0FM
	ydTeOIlcrNxDNa0MDkzoeWjCiUXxOmZGV7JXWronbCi56rK7iZrBdqjgqpwAhR73yq8dm69r3Kn
	mJQQTUcwU8Awu8wreTTjWE4o02pooFfDV90SiLO/0zBiJqYax0v305faXdegxcr/2Hrr6vAc9cM
	DazHTpklqkZQPp7f9Sc2bBUihKVhgLtieAc407g6SdKlX7rdLjzBoR5QPaIu7H7YsUcdQbv8kVm
	CedTW4kPAil2hKCLKDZNFdGSDhmpC9/diZ8=
X-Received: by 2002:a05:600c:354f:b0:4a1:f377:5c68 with SMTP id 5b1f17b1804b1-4bbeb8d0d7fmr63828695e9.34.1796425485014;
        Fri, 04 Dec 2026 15:04:45 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea25ce51sm85355575e9.5.2026.12.04.15.04.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 15:04:44 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	Yao Yuan <yao.yuan@freescale.com>,
	Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [PATCH v2 0/3] i2c: imx: fixes for a DMA write that is not acknowledged
Date: Sat,  5 Dec 2026 00:04:38 +0100
Message-ID: <20261204230439.3287121-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261119134225.265242-1-mehmet.fide@gmail.com>
References: 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Andi, Oleksij,

Gentle ping on this series. It still applies to current mainline and
i2c/i2c-next.

Frank, would you have time to review it?

Thanks,
Mehmet
