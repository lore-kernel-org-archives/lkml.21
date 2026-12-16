Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410066;
	b=F1/QHp6PEZ+1AUVNAF2eOwCODIJVuSgDOltFxxS5mha6kAcnV5vUZWTWX8ov3tjjddVC
	 lC5YZiYwoImOavp30QE7hdpkGNjaB0a6SdR/qpObh84vsv8UoYDAgMHA8xMCIXKpIAEBu
	 Mu1QX2WwEVSQQsxkpeTBK3rKK6b7UCeQkKVUcdYGLsNVRoP0KFDLvMQXhyJlz24HCYIP3
	 Tzl8XbPApeTbprlgLAS+4Z72dysPoFqt28HepntSPEHuH8D+MvmeLHHV0aOJ+KEHK0lA/
	 /n+xFyhvYwCAm0QLAz4XLovh+tTiQlwGXjMYcg+FCEoB4FPqBK+dT88TL2Fqc2w/t3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410066;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ztdnld67e1dcBh93BUvdXF68127hk0OntJ0VEN8LhIA=;
	b=JP8w+hJzN5+oqeqTyKaB0DjwPIQAW85M+gDu44V31v27xmQtnasbkAzLeqkIL374cnx0
	 O16kOOB4kWxScHVqLuOcTUA7k3e5MmroHvEqlUQ9munpar30EfxYmJYT51m6eFl2ufurR
	 q0A7XnPJGhuH8k46bGDjmQud4Y17LdpvDhcPzl6vu65V/r+7SJcCOSJsg2s0Pyi3NzE8t
	 oaizUrUBg4KmDK9fQOpUv6dUECRhK9PUsLXjWAPN/B3kxSSGr4QUgrTI9lq3qkNad3Coc
	 lA3VWuLubSKwazb9JCRSbsJH4oPcBp/X5Qu9IXV89gDwvW7oV5FWkj7i2z3LcZipd3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="F+AXHRX/";
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE29B606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:34:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE29B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F+AXHRX/
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b541ca85easo97972a91.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:34:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797410065; x=1798014865; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ztdnld67e1dcBh93BUvdXF68127hk0OntJ0VEN8LhIA=;
        b=F+AXHRX/DGIHv6M1iHTeRwO9D8uY9ZJYfzWYZK88k9qMzBV7bQcOtOMS+vfrvH0a+/
         3DPr6MiGIG5wP1aDImXjRzIcn+rh7ceWxC43TmQsupjKEX7cA3JAZed5xl2xC0dLVM67
         b1uwL6U/Bctu1MCKudum279siZMTXX3h56vufxbUHJDA94IlOP4aDVNeaLh4u8jtDu/V
         Jy1EnTKuYg03GLa6NxspOnEBEs5+9D4Kj3wKarL9FiK3NkrWxjc4KstA6QbWpbL1LgMr
         Zxb4Lvb4ossdT2QbgE4CB7/VtqB+P+cUM+L5lCAvFqRDdU67VuttRe+6sN6irMwsJGZL
         IUGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797410065; x=1798014865;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ztdnld67e1dcBh93BUvdXF68127hk0OntJ0VEN8LhIA=;
        b=qt5HH8llRIoW5o7HaE7ZSRz72shItSyQ4AZna+ZwPcZwNQML/r0LtLV2h8rAJrsFWh
         +K/VLynuzJtGy5M0oQBY7rxe4QONah3/295OW7WldOBicOt/8HOb6aVKX1DuxLCD5coC
         t1ukYozS8SSboKP5qk2n3cSDn1uLG3W/T9PoQCrqT4WK2jjuDbgBHIlJF+lYcazf8wve
         aJW1gSsRBoz6ifIVSXwHmNXjhSS3l3tAU1w76qamHucl/4vUUjsYWCRQDoD/VeBoyzNI
         8waHy3PMVFhynuSEsp28Cqfp1h7qjHFABER/YziDLSHjhNXuVMLEc7vSRDQTNXP0ywy1
         g0AQ==
X-Forwarded-Encrypted: i=1; AL+hErF/T5iIM0+8KHJScK4YpdDu8LK6LohBWyVl7keKLwamRw3f/NHXVnopDqPODYtsJ+2gaXnzdK5SjEFCgOw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHeI20mp0kiFHPU141yLqLrvbwn+XJMhKaRHAEWNGzwIxt6CkcS
	uNFf3dJdtgVWrGdj3JsDufNMHyciEohWwnCSXOVEGG1zel4Sy36Xx78v
X-Gm-Gg: AZFdTZc99Mq8B7PmzMjHecaDdUhsjhFktPU0hn6jJjtmxwM58KXNWHj8lJsSr9Nkhfy
	UBr4KngDbsDDoCg6sd936Upco52PHedm8QxtqNiNyJs5q4mb1jLdzc5/wf6NRcvlp/dOCVsZfM1
	kEbL7eDI7xH1ScBCJGv92LtdPF7pmrZA0RWTz6XM5KK2YFWHrPgw9Paeu/mbgyFELgBQ9RfWsge
	NVvf5a2jAhOenJ2kKKQnSR73WYq/i60paaRZWFjVpteQ49KHNLcDn/Cf/8h9GMY4m8aE1gS4IJ5
	MDhwdZDAHZlwrtGyLxlHw4U2KpCWwpwWUiGQqxXOSnVV9Rrz8a1G1xCl51ngxsgkhZSh6hFJQvp
	pE8olVKwyZcqzPD3fslAc+9FILnauHuIQeqeagN0FGjqSF/dVvKEozn79JXtbtdr1YaSBXUvCE5
	0KyAGeDaMleL74VQy8wB6UiwSf7X61PJSL/JXnOK7xD1KxQ9+SyUp5n7LqHJEc/qyzPq7Ld0K7B
	Du3G4ItJb0WP5PaxmYCg6fL9kLgB1YMN9oXpaHGMupXs8UJAKfgnrEbJIeG/F2KwE7PYzRcvAjm
	1pJM+HxfqLwYaCP9iLJRgjrI3cJoBNYbLWR9MBWTTrheyBw=
X-Received: by 2002:a17:90b:394b:b0:3b8:b407:300 with SMTP id 98e67ed59e1d1-3b946057994mr3402845a91.4.1797410065078;
        Wed, 16 Dec 2026 00:34:25 -0800 (PST)
Received: from WirsDesktop ([159.226.94.124])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9352ef9b5sm8922277a91.11.2026.12.16.00.34.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:34:24 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Sidong Yang <sidong.yang@furiosa.ai>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Li Sheng <wirsbf@gmail.com>
Subject: Re: [PATCH] accel/rocket: Fix iommu_map_sgtable() return value handling
Date: Wed, 16 Dec 2026 16:34:20 +0800
Message-ID: <20261216083420.2924920-1-wirsbf@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216081908.2909797-1-wirsbf@gmail.com>
References: <20261216081908.2909797-1-wirsbf@gmail.com>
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

Please disregard/drop this patch -- I just noticed Sidong Yang already
posted a fix for the same issue on Dec 4:

  https://lore.kernel.org/all/20261204174009.274509-2-sidong.yang@furiosa.ai/

Sorry for the noise!

Best regards,
Li Sheng
