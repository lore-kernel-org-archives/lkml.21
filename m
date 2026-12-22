Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797952681;
	b=RfGJHzQzmozZsT6G3YEQF0vIriNjHQH6Dp341U7tahHcyYiJvdqTT1xPdQlzAjQsGB6K
	 UfVEN/uRwjrGrZk8NKItyHXiwUg8F/0GmBfgpdnJl9n1DelFUXN0d9PacobUO8xzDgRQy
	 zrDUB+gottqFoR6B67a8PLtiCIUJdIpwRmFhnZgpQf2A2FPFz1UJJguQZUGqQpv0l3YKx
	 /6XbblHBvwQkmSj7jHcYxBF4eCtZuJoKeWSbZPPMIq69WkI7EyB8PGh06oerbOw47Mus2
	 pTWob/XOT9zYaYPSmDhtPZ77z1NbjCfUYtw31tjJPTWN2ljvs/bFuMYl4i6UOKVkbKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797952681;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RzXaRvJyQ/f/G18/h9haca3iB27xIAV1MD8s8My7LKQ=;
	b=XgYFAj7LX/oijYpxNwfMLCwXaxU1e5jwEEB+2wSVm04o3uRtyVucIkPFtjaNRhPoyBBL
	 XyJUDsUC08+P6cGsmiEVsXl9j2hQrfjo9HSiWkwk4h+ZJbnJF106ZxU0OIShBjHt4CCYR
	 wZs4pvH0Jzx8IOnVISQFj0BquKeQ7pUNBRa3gTg7Xv+FRcMIoQVp+5QpiDhp3pwWLERr7
	 wSS0Y0DH7Ti4NEaUrYXyDuCdtVQRFfiyHK47MCAg23nzJvKZ18+7dGDGWDOGFjlXCeSLR
	 FgA7glYRi0E/YESBMHpJznPshMGNoAhJ6YiVAxhQpZYHv0hRdy+E6NoyDiXPnzO1hag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u1Nm10Ex;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73FAE606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 15:18:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73FAE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u1Nm10Ex
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c566b9e2899so152838766b.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 07:18:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797952679; x=1798557479; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RzXaRvJyQ/f/G18/h9haca3iB27xIAV1MD8s8My7LKQ=;
        b=u1Nm10ExCiCkkOrH/HSAjb5kj9+5ZDN6B5t2awBcFxNmHij8oOEH73FLvblmFVZf/3
         UUU8dzb/jixuigqRsSIfaMh7CMc5axI61q/CeGjBt1YwHbBlpe3d2fIcC0NjMaZOXH3x
         //iV/Rue2Xw42v+2FEWSRqBo1jLDtYgVwR2QEd8A+UvKU3T3rjOXQM5kej/NE7yW3nDM
         gSGe5lG+seckSIxIlDCpyetOA+nNPN2jqynmM6ghUzq3YFtgGr8NpXbps4q4Zh587eir
         AoF9O/zX5hRuTZN192TRHUJZV4glukiC0RObqzGNk2Kg99WqgHOQ60O2apjUMjYx5tHp
         xiwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797952679; x=1798557479;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RzXaRvJyQ/f/G18/h9haca3iB27xIAV1MD8s8My7LKQ=;
        b=Nr1Kj/7v5EvbJ8yiQ+/XafhLvKOU/LkzhSR0GNXh4/AalFchSNFrWxg8OC/Xf4AhtP
         uqj6+xXrhBUyvQZHJZEu2OSz8bhniNPAO+Jkdzd2kGe2+hHviBLPnypzKKBvl/QRk13B
         iVhjiWZl9Ik7dDBsmiu8dmCLbYq/QLmeGhrWRhvayPg6jOKniHZkNrrsmcPuBRO2DsYX
         vUksX2TYIdp1AQYH5Whgk0atyu3Oz6JD7OPnKQ+dhZNR4p31Rzlvapy9JeyAESquCSEL
         AmPiQHf3XW9faVUjgxJn6zzkcxa9Tsxkg99L+9qHzMVICq6jwnlUzlwzaFLoqmyoDQ93
         3RQw==
X-Forwarded-Encrypted: i=1; AL+hErGXg1w1yls39EPaHx6cosqvzfElKWi0sQ8WVIzOLDrHyNzIzKBQI3V15JAb5AZJO4D2O3pWBu0fVYKNW+g=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJ2iuilj/PugfSxZ9azHKdBtrtxfgkHvSeeieQaBIsehCoQZFl
	PAIMDMLc3ty6+Rsv99fyP7Xnj/Z/IgEZvoz62pQ1xS1SkmOSEsAGQsFBBZp5wRUc
X-Gm-Gg: AZFdTZfgoy7N80WMTG7wM+ZYOHsEScDXEsYfCK5+Gax/X87loKNuOSyTH66iez5W4EM
	pjalABiL0GZUyicjZ1518T4yWr5bzDDmAZdScfEgmqmRsbmFpdqTRyIBX5Y6SicbkZTs+qC3e4m
	cD8ltlp9g4myFSl2ebskmXJrX4FiXN/DdXYERdc6jpdD6ROELZBXUZxpfq8MR5MQocoedjWjTOc
	5Y80tEMZ4sYFDN+htMSsoU9jwoXTaOGBtAgn1NNh13tOImiJPlUAw87NzaceECvC9qJKwIS76pM
	TzvLsLArqqwau2DfOSYx4PEhVarpAUqv630BuL2vnfPhhPq/vTGc8kRFHl+Ra6MNGIskUy3i8/w
	lvZJEc0HRxRIsNrBSHhJpaz5jHUwX0ZJasOpk3ldCgLBW+Jz7zi0DHZ7+db1eB8NQn+oorOUiml
	NWJ0/3bypNf5v+o/9ReW5bhMhQJE+K/HhFskkr/ETn0haRCHmcaAdKhAcQezRI/wxCKdsNQRrMu
	GAZ0D+PJ1byJVdiiIiulzXG9rEMAtJOdnUAiThulaVm4SU1ivWxNtBflUTMMDLDFXCFjDyjba0p
	Zwpaa28vDiNjeyvpG7Zt0H3i19E6Dung6/nMG9wZRx+ZQakLmyjSTs+QeaaSVA==
X-Received: by 2002:a17:907:b41d:b0:c55:f461:21f0 with SMTP id a640c23a62f3a-c59ea82c01emr171225566b.30.1797952678486;
        Tue, 22 Dec 2026 07:17:58 -0800 (PST)
Received: from dev.Default ([2a0c:5a86:4d07:5000:3c0f:a5ff:fe86:2946])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f60ebsm254196166b.48.2026.12.22.07.17.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:17:57 -0800 (PST)
From: Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>
Cc: =?UTF-8?q?Stefan=20D=C3=B6singer?= <stefandoesinger@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Rob Herring <robh@kernel.org>,
	Navid Ghahremani <ghahramani.navid@gmail.com>,
	Krzysztof Kozlowski <krzk@kernel.org>
Subject: Re: [PATCH v3] ARM: l2c: honour status = "disabled" on the L2 cache node
Date: Tue, 22 Dec 2026 16:17:55 +0100
Message-Id: <20261222151755.1124225-1-isasmendi.agus@gmail.com>
X-Mailer: git-send-email 2.30.2
In-Reply-To: <d5b589f6-3f2d-4ba4-adf1-e90e3c0e6204@app.fastmail.com>
References: <20261119100922.2722103-1-isasmendi.agus@gmail.com> <WL7WQU0STBiX270NzP56bw@gmail.com> <d5b589f6-3f2d-4ba4-adf1-e90e3c0e6204@app.fastmail.com>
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

Hi Arnd,

On Mon, Nov 30, 2026, Arnd Bergmann wrote:
> Agustin, please follow the instructions at
> https://www.arm.linux.org.uk/developer/patches/info.php to add your
> patch to Russell's patch tracker for 7.5.

Done, it is patch 9533/1.  Russell applied it to his misc branch on
December 20.

Thanks to all for the reviews and tests.

Agustin
