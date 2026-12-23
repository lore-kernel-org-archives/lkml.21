Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031703;
	b=CrDmsuxsTe6lwGhSuecHoByFs+VzL42xgsJSeWX8voNIg0/xLakGC5kDbSEbWnxcFlnL
	 WMjUp46iV9JDxH/FTTIuYWgfVX3K0Dq/USgYnwNFAZqXpBz6+MlsR3i24X1CTbmbU2AeK
	 XAuLUjVvUKIDgb8E1ybR0GCLin0yoKfMIYiJGxR9uDT8w+arNAElm5uFt906ptyUShU8P
	 sDqTHZuGDtQMOjO3DE9GC40KszgPMQgooMmatz1DpjZOI3U1HVxjWObVGVMICljhXPdpN
	 apEqEY78bf3AAE+dLPHnCRtrjJfc96F4TVSIP2OV4cG0IsdbasJ/2zh4Oq8rlnudYBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031703;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=3LQPdL/qGj4GgY+LlWsSv/XYn38ePb+lIGa8hqEgGGk=;
	b=gw2JgCzbbjfhH7p67QK1wZKAcNyhSLQ2OFW6A/uTHmRb75E+cl9wNliLYDVmeMrvac/N
	 lurx74Y0zWKmsvREGOUZGMIKmbHifSSKqXaB7mVHQwn3MS0Z2b6ucwwI+OXcgxJ3+MEFR
	 /bipNMJwbxY07MWGW18+uO7ZdYrOg4Qo4ZSAhqjyl/a54zrlyiOLyeB6XxuO9REPWDhrM
	 HZ8u5G8yJ4xbT4nGEy2u2eZhjbxBUhX/ldbqWPcUdVGp5+84EWng+kVdugdlh+kpyDU5H
	 hVTATukg96LX3fnMsSrqyI4wIudF385p59LZpDvWNVEr/fXQxsz+uQpLWtpzGClhYYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YwKRp3qW;
	arc=none smtp.remote-ip=209.85.221.174
Received: from mail-vk1-f174.google.com (mail-vk1-f174.google.com [209.85.221.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBAFB606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 13:15:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBAFB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YwKRp3qW
Received: by mail-vk1-f174.google.com with SMTP id 71dfb90a1353d-5f1cbd04987so524999e0c.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 05:15:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798031702; x=1798636502; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3LQPdL/qGj4GgY+LlWsSv/XYn38ePb+lIGa8hqEgGGk=;
        b=YwKRp3qWU8ixrpUQ8uWQDPm3DMXFpvsHcL1q3wGpwl7RTC4QmaNmiSlbJ4d0p7rVwl
         XArpjhxXEq+2xVwSCJNhm0Y6WYy7Xy3Jyv8KgX87i3FgfT+LPUb7Wb3xvNDvsqwNzQb7
         ySQ9n62AB5lONa9yV6ZQJ/sJzg2aLW/cXJyHa0QjsHgxuUplMhBbTbG5qgu9z/AZ9yVO
         v7idlScB6UIOyeOQCyO9f6ctlbeavX+bHAql7sSl8fSHXNHdqh1nOOlSUqyeNKzNa0Ez
         PeSob5GqWXP/Ngfmjkd/zUkpBFGLxDQnuXLhEdsVVmDXpqFkhBMN858Ha+8jUCXxY89F
         Jm4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798031702; x=1798636502;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3LQPdL/qGj4GgY+LlWsSv/XYn38ePb+lIGa8hqEgGGk=;
        b=pbdwZtxXj2JC+BFtWe2bxGBArqaow+umtNafXM56Ja3ykPFwi5x8AbZMkUD4YI8xPD
         F00n9zWhvfOJUc4FwPY0E7MH05dIQ1JhYqRBJrZLRPAissnzSKS31vGoijZCwEIPR3xy
         XdJs1rU9/DOxnkdDM9QkZgR1OsGn+m6U19mUhrImS6Typ9NYBqZp259lMYWWRpkJD8MX
         2Oj1+Rc9RYKt/qrlnPVu0Dbdt9QKozurxxQGfroipCwHgZ2+4tTLnUpkSS7bVfpvDElz
         2db6uH/4+gHW+pVsICkHkET8D9MGTHlTyaBQhPhlQtGK1XwesZu16fV+Gi4kS1MuoVuU
         RocQ==
X-Forwarded-Encrypted: i=1; AL+hErEH7PufO3hX4cWYl6wnxW+otoEpCmEjNPsVO+tl02zl9bDhqlOIChFS+u3J54zA57X+h3ZpcGMgm0BdPMs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFH3w+CvhcYnj4mR0cboQUxrWzt9Q4IZ4llhwgn9u3DylniaaQI
	kFLI2rbGePFniFQwg2ZQIA/4dsHtSp6Q4SO3RZPs2QhMFxrUSeIrlvM9
X-Gm-Gg: AZFdTZd/xzFbO+JRDv7VGVzgkPUR2K2JoJ+sQU3Ge4RuRD80gPN0CIKy8RcU4wx+3ls
	wj2KGe+90Y0tarqWFl65XcuUtujC2Y7X+wwUDgzxN8JTrkR3YZhGyEQGorVJfc7+bd5zH5bZ/hm
	cYM2V7OQ9JmcMd5SgY4glqZdwE8WlBZQEwXNnxwEpR3cHeFKI3Tm+qPX0xPid5Xc9WbbNHZc0rf
	KnOcaKa9TAuoPl+NjSjI0OiSNDnx7mhbXO5ogiLEHvsic+Kw71Lvrx+2aTDhOwcQl6009CPD6Ln
	Iq0YamBIZaMHv1HyFaRJfIVmY4zvpM3qJtzUjGC8tispABXyHib9sGozV1XXH8MhEUQ7KptxyMg
	XTUB5LSW/gJiaJmJySnzF0oRPmBfie0lS4kdrt494Ya1k+xZQrjBI61O0dX7bmoCVa1lnD0JoVQ
	IwL2S0ZsHLDINQRyD72f8Obfz3MUjXtRL7J+duOfDY9yJjq99g5Ak0mntzDm+6z1a4uMhbZ7NyD
	1jydb4V4+D3FSCgtJY5NNlfj78aDg32VL8dNqnioIxSOqq6NnP0FMLoekt8a4COhhlMcvKyFBQ/
	rAHt0Pbf4nusF9EuJY2/hIiIZxmZnyWzF5IDSRhS3EbBN1qIt1GQmZgDv/v5xc9qBNajxPSUOsX
	ags61xRQVbi7Dnc+r9PBNbRNSLLJ34W+PIqIw7SzVlVZa6e+5PiiF371tn4eITaTW95U4+4WGug
	ybCdCEM1SimCX0fA==
X-Received: by 2002:a05:6122:4907:b0:5ea:91d2:32f8 with SMTP id 71dfb90a1353d-5f1f4b78b50mr1713960e0c.8.1798031701723;
        Wed, 23 Dec 2026 05:15:01 -0800 (PST)
Received: from localhost (2a01cb20411d7100bdb7ed5f58fe8dbd.ipv6.abo.wanadoo.fr. [2a01:cb20:411d:7100:bdb7:ed5f:58fe:8dbd])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d902913esm3872744e0c.10.2026.12.23.05.15.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:15:01 -0800 (PST)
From: Jerome Tollet <jerome.tollet@gmail.com>
To: Vegard Hagen <veghag@gmail.com>
Cc: linux@roeck-us.net, jdelvare@suse.com, linux-hwmon@vger.kernel.org,
 linux-kernel@vger.kernel.org, yahoo@perenite.com, brian@bmak.me,
 vegard@stonegarden.dev, stable@vger.kernel.org
Subject: Re: [PATCH v2 2/2] hwmon: (it87) Select register bank 0 on IT8613E
Date: Wed, 23 Dec 2026 09:14:09 -0400
Message-ID: <179803164996.8367.8201755523464244673.it87-v2@gmail.com>
In-Reply-To: <20261223112410.48011-2-veghag@gmail.com>
References: <20261223112410.48011-1-veghag@gmail.com>
 <20261223112410.48011-2-veghag@gmail.com>
Content-Type: text/plain; charset="us-ascii"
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

On Wed, Dec 23, 2026, Vegard Hagen wrote:
> Select bank 0 before accessing the chip, and restore the previous bank
> afterwards in case the firmware depends on it.

I tested both v2 patches on the same Intel N100 system with an IT8613E,
running Linux 7.4. The chip probed successfully, and all three
temp*_type attributes remained visible and reported the same types as
before. Repeated concurrent reads of those attributes and fan2_input
all succeeded.

I used OpenAI Codex to build the module and run the checks. Patch 2
needed a context-only adjustment to apply to 7.4.

Thanks,
Jerome
