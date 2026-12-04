Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796362975;
	b=rAq1wMho//vT1rho3FcFX1kjbFsc59uCc/MCpzt4nQCEvjQqaW6qO4RpKo3OsIQgv0fn
	 5UezGwhPDFlPAPysNW96cKD8n82nyVD7rtT2SOOSv6BykxD6cVqEGdq1QjCHArZBua+yu
	 c5RXGH849lF4P6BqM9lbfV58oMzk0ebUysG38Vdc+z1w25Eo7KlV3vvlM5sm+T+pMkUWw
	 kfeFBnnDQGyyuWJb+fbGfyVlsOhMxmKAkUYpkHgj2ufL7W8fVLoTPQEwcz6etTtdePiod
	 slCYl4j2nKAjRux/WHrENddb6rks/lyeMyL2a2YEh/nsTLk99eYN/fvbmRtfRFNn2qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796362975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=iUYxlDzHfnynlV+7CCjBxgXCJWi1C+i026LTkb4sTCo=;
	b=3kCHbwnRoC9EsGc9OZZfNwd5C9ztGBeVJPxiU5/5pyhI/6HOxv1f9xPj+e1nmIX+/L95
	 wPu74A0GLeHZ90G8DNcF1t21WfZqj1p/1JQdKZEHqRyG6cpB5dGlvT77ZQv3GeGRuapHw
	 XOy0MF2BWfgXXpV1+hVMCYqHMk1yXl1S7PTMZzl/Dzi0fpCRX2k8DQ4iyzIGFFoK9pIHM
	 Rdpl8iXezZxz4UKzNHlekEJKr9VdU3AfCDYKQ/VtUs6SuGDeILB0J13LGZNdh0a2jAfa/
	 cT6wPGEmIUSsf9vMyp09zA+ciHRZVTd/JLeH5NAKT3HUqYh6E4rwRuTERgn4n8P2Daw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KJFNHc3C;
	arc=none smtp.remote-ip=74.125.227.128
Received: from mail-pj2-f0.google.com (mail-pj2-f0.google.com [74.125.227.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C3A9606A33A
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 05:42:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C3A9606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KJFNHc3C
Received: by mail-pj2-f0.google.com with SMTP id d9443c01a7336-2f15523ca79so980395ad.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 21:42:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796362974; x=1796967774; darn=vger.kernel.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iUYxlDzHfnynlV+7CCjBxgXCJWi1C+i026LTkb4sTCo=;
        b=KJFNHc3C9CHpy/3lJGP2RQ76iQJPotN73lheekJmHgIzKR7CS76nqhnGtIDNLp71nL
         ErsgQKCUrJeKKaiSnkX4Vit0d9d3BH5Af45HXXmD0Rbw3EUxsH54oq0LbqyTQvpO7Ybb
         4XUNZ17QrSCZ5QY4wMUnwTSN+kcCH5+/GUQGMgCJpDLWbpq8nCDKVkgmq0R6it7K1VEc
         mOuc8E9Z2ignMqSzABiAYJ03D6KlVatdZLjKyIOCFSgb48Q+IC18Ys1sIRQIhiQSXkRn
         rxFspISdmwhTN1SvLNJQee3ssQYcHMkxL17aF9Js8mXoVDcduQyNg29GtWP7qgfuVzYC
         Mjfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796362974; x=1796967774;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iUYxlDzHfnynlV+7CCjBxgXCJWi1C+i026LTkb4sTCo=;
        b=Lj/TffqTp86v3+pjCzaWWtFfMnKTVs/mKRGj0kCRzUyc027vYdR6kDEwHESdav+hL3
         jGyGsEfWEFu1oLFazQAyoaERTXFPmPUCE03rlxrxvHjxoE0nhKgcyT1qYVSnJ3kHltEx
         X8SaRsjp5MCUMt0/LvncQT+TKAHBBn9CDluzpisz7YUjaqExr00YM3KTQo4nT+pgZ2Tm
         Jvq8oGXblJTyJ4+zuFZKXD3IXBF4oxqNuUL3znLaM77ZU629JhDI3gRbpyXW4tHbeDW8
         ZZJUlK3lJgA/52Z0XXsxaPB2UFwgHSZA82d7i2sX1kTucHoWkSjn/hVH6Hrl+ABu3q0y
         U2rA==
X-Forwarded-Encrypted: i=1; AL+hErF0Fz1TcVhrv5Z5WFlVwj7PMcC0lnScJuBbuVb9Imrkd7tR5qwAAmM1t1tfJbeeHEDw8GDPnhO2tlbC2Q4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ifMda1L0gezSS/tiuCGVfw/8l0uGmTlDcJgkrLYiS8dTr1ujX
	YBKkFsWbJeR8sIXukLPWAFkkETQBV0jHPZljQCYAblFz6PAi4gpRIDBP
X-Gm-Gg: AZFdTZcOk7gk9f7N1QlBfEP6oYz+3SE0PkzobwHIbgyTupDc8YgFP0y2sUtH8QC4nnw
	6Sdn2Z4JKz4VyH3jvqUBmJCUkIP3UEmsLGIc0NV90aezgqth3+XXO0/JuUL3M73I2UkqGdXwx5b
	53d9xv04HQxn44uNDJu96ERPHBSN2IhGAxSAVR0uXQLpk8QTj/JZ+likj05Fl5v11JoYd5WUv4p
	bfOyrzN7c9HkmNx6KqZgPMDxXUuWCxMH84AdRiIO/jeNQ9h9WJW2vqq/Dj3SlRnEaBMEuZTCvGz
	AV+jU8ezsvzaxhxOHl6821UTaECGY8931vGAXwLRdyiQKokHRGMJwqMz93BVBF6sHy4zEXYPo2B
	BBA1/vUv5ipXr9YUzGuEeBmaBNDU0fNbSbu3otvGhZKPmRYQxTkznavp1plUmzWFZ9Qz6FIesFi
	ASQ2RETUP5tOzliRVqsfcNAiLNjL49FSED0iVBecmvNP6MI1lTwUjOLIXhVPjhluR0b75pYF1nl
	Tb/aPWmZLJlfnOEUx0IEdTor8Fyll6JMqIVIzOQvSb6EOOoW9CM6XvbUodI8d1ymMRtQ6KvvsTJ
	kncfgQNHa2NmbD/X8T017jXRzYzWHd8OlpwDXOd/I5r3d01LvPingmZDA34wBkBFAVKJymyKvAp
	bP9ikGzQNE5fIBUwAS24nyzccq1rQ6dD51fGBZ56pthtfZAm2Uircbqw3cFJ5Mg==
X-Received: by 2002:a17:902:db06:b0:2f0:d98e:b8cd with SMTP id d9443c01a7336-2f1ba24e707mr6784705ad.7.1796362974269;
        Thu, 03 Dec 2026 21:42:54 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78fac23sm5103865ad.18.2026.12.03.21.42.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 21:42:54 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 2/3] kunit: fix NULL pointer dereference when filtering
 on module
From: Aveline Noir <jm5905938@gmail.com>
Date: Fri, 04 Dec 2026 16:22:13 +1100
Message-Id: <179636173387.93735.2443520067818924578.b4-reply@b4>
To: Miao Tianzhong <3514767322@qq.com>
Cc: brendan.higgins@linux.dev, david@davidgow.net, 
 kunit-dev@googlegroups.com, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, raemoar63@gmail.com, 
 stable@vger.kernel.org
In-Reply-To: <tencent_20FF1E9282C0868E226A309E50F70F61D908@qq.com>
References: <cover.1796351229.git.3514767322@qq.com>
 <tencent_20FF1E9282C0868E226A309E50F70F61D908@qq.com>
X-Mailer: b4 0.16.0

Hi Tianzhong,

On Fri, 04 Dec 2026 10:57:21 +0800 Miao Tianzhong wrote:

> A test case that has no module_name (or a suite whose first test case
> has none) produces a NULL attribute value, and attr_string_filter()
> passes it to strcmp(), which dereferences NULL and panics the kernel.

The handshake tests and Rust KUnit tests both leave module_name NULL, so
booting with kunit.filter=module=<name> panics when they are built in.
Maybe worth mentioning in the commit message.

Tests passed on UML with both. Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>
Tested-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
