Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796395813;
	b=U1Ie+p47KihlKc/3hXt/4Z7eB+qqXmg1KD9h0At+eGEnogwOJL5RWPlvX4dRIdMwHBUi
	 qpiETOu3zzvfxRr5WPtN8qMHKq6jcglVP5a9z1HwMQgPfCoIzQAH5bPh6En8/QaCMFckf
	 y+IDDQULacyZwUIE1lO4o0UO0GYhwRsnXfdmo6jUswkGzp8xdQtU7n+ZAH5tv8TDLKBDh
	 ejLm7+4BnuTrgmZxJoAD4hltUPmydW2zvT8uXOqDMwZ/oOu8hXXPXnjrcQdAXqKaLMLUp
	 F4FLa4BtSo+VyaulyIBGcOMcXDXIwhMGTR9EhXWk3tzRl3Q1knpmx73dOSJsx1dq0fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796395813;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZCLJ/BxjfRWodY2RTqP+Pw0CJJmqi6GLtP47787+JYQ=;
	b=uG6k3Q45bEjeuU+Ab4YU6mYB1+Jsr3hKWiugObg9KP8L4bmHZFLjJdssjSiJuniwCaWY
	 rm3RjyAHdwfXe3CV174oijzQ5o2BDJCXcm6ozfoxGU/a4XSyNDjJzicJR0H8UzuLc0uEc
	 wEMYScUB5y+kEjuLHUVxVU/jXaYmr2Aie1GF5SqvonLYRJB+H0ajXMx8+ioloAuSJqsP0
	 24AgwAn3+uu2+f5/IQ4bZW1ZEShKu/hl7xU/BHU9/35ujqzrJEHQ9OiOs6AW8i+OCOvWs
	 r6N8SwsX+vktzpP/v1/oyibakUM15KBIBcRA0PnCKcPgthWywM3MSAXAZFybdQRwQOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ipx9hysa;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D1FA606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 14:50:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D1FA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ipx9hysa
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3866a784546so1457934eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 06:50:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796395812; x=1797000612; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZCLJ/BxjfRWodY2RTqP+Pw0CJJmqi6GLtP47787+JYQ=;
        b=Ipx9hysaHR2zZxx3NAX6IAYesTt8txcmOeStkL1hHxruBwaPZyTWhr0O+4SkW2HrA1
         5Ka9YwQQN9UW8Mx0nUu8oi8Ke8rpxEWDh+HHZ299/yHv6sG49UfwVyCcJEBz93nLPtV5
         69ttb5hPq/lbJY4R0xEJcNjO/gWBB20R5wLESDO1ml2eYY4Dm6a2/tjrRF7VkYv3W/5O
         S45/EiwG+JcHhoV/HuIi+OnNSHT3hT2zBuxde2wIMSwXxKwq77GTtg7eqRUh8q4WkvLE
         YOLnedZEiuZTqUgz7ColGzj0CaIRKBsqknaIHjdo4Z/KVBNkLlw/83NXprKZu6vuAbfF
         D78Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796395812; x=1797000612;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZCLJ/BxjfRWodY2RTqP+Pw0CJJmqi6GLtP47787+JYQ=;
        b=c0UlY1/34jkOjNCVhf0jpFqlGJ9HnbHYXlWq8RpX0JqzciJlF9nsVQI0/BnS3uwnB0
         j3MBzDCfCa8mwXb4gw6/TXRmtxR1oIwIFShToZ0SJcidpUU/OnWKrox7eB//ZOJyqKX7
         lsUcqXWFnjemkYEz/9oVQkfrBwCZa2900pmw35B7eEoaPmErncxTVBMPOkTsEGGjT9j3
         3ABLn9+fRcSR0DZo+PASLaUt6DWCuEtxeuJ03dgnVZhwjj5bGOz7+6C6tCGTH1Zb/zVO
         XIt0Ppb6ickkzhgPtCu3onHW64Pi1t/lj8GuN37n7kEgTPYYDCL15IQ1/TQIv6/Icnnv
         3Qgw==
X-Forwarded-Encrypted: i=1; AL+hErFCR8e+OZ2oRI5tuzMJSm5DNAfsC25mCqZ9zmVM7orj92lME1EeAxXIDroJgJXZ6BILaYFTMM1A2G3aIZ0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEwjXpbuzsr9UE5NXsUanfOJLpnAQZ30mxY1K/XVh3Ck7r5hhpB
	1ewFY41UsdIz2+3cQ8IJ2uHqf1jsIiA/jc9pDzXCnX8M2ex+szmHtsjc2QaTIg==
X-Gm-Gg: AZFdTZfOvFCZTbiZgUixF5i10ha6he5QJinECb4rjmwQToZsrhC4meyB/B7MaWPomID
	N95SChJ3Y/JoEF6IBnIyoY4XS1fQU/2A+y2iV9GDkj7kwxSynVG0TKv4jVfMbRD7/PgUh0mKcbF
	5LD58R39REXe/rYc0fKFdNXkkQd6zRDUN98IQw7JOlLgpE38LOzPTDGLjMi/9Krq+7aFv9j26hZ
	D0ftgFcHjQ76YvyqnTn8ENtSYP3fOwmCb4CPVLwftApMayC2r4B8y+st3pGBu3Y4LOimzqhPq4w
	4nKKcsSpgUIlog2fhH+udeGSsBBWa6y4KzCA3lrJPW3Hh4RuixVHbqflq4BEIs8vyjhnEwIhz0R
	QMpgoI1MZnbo8/3g2ivTK5+nqjTlcrYlopqjiFuEdN7soiqNbYXhnvBG1vZbYjcsmZI9g6wUR+H
	0TagrwBj1nxkVCvrOqOT5X/mZjbBuolzIt8EMM6doOVjD2xE7YjVM3HiyEWFwTv2Kcpigh+e3KF
	UgTOWl6i0Jsl8VlgWxEEaWE2r93Yl+HpocOityaNa2uWxmgqtCEp6IBads5XwbZxRAKJcXisp+5
	1iXO1KD6L4apsS24JTgWOtkRMCD65Nq91uulo1ZEaGQ34uxRrdTirb8lEaX1jBkF+7P3iaFKFw=
	=
X-Received: by 2002:a05:7300:ac90:b0:387:4916:5f47 with SMTP id 5a478bee46e88-387521443ddmr2396503eec.30.1796395811894;
        Fri, 04 Dec 2026 06:50:11 -0800 (PST)
Received: from ubuntu ([110.9.142.4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38751f0f658sm9873282eec.0.2026.12.04.06.50.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:50:11 -0800 (PST)
From: Sang-Heon Jeon <ekffu200098@gmail.com>
To: Hao Li <hao.li@linux.dev>
Cc: vbabka@kernel.org,
	harry@kernel.org,
	akpm@linux-foundation.org,
	cl@gentwo.org,
	rientjes@google.com,
	roman.gushchin@linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] slub: avoid duplicate trace_kmalloc() in __do_kmalloc_node()
Date: Fri,  4 Dec 2026 23:50:04 +0900
Message-ID: <20261204145006.1996350-1-ekffu200098@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204042323.94164-1-hao.li@linux.dev>
References: <20261204042323.94164-1-hao.li@linux.dev>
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

On Fri, Dec 04, 2026 at 04:18:16AM +0000, Hao Li wrote:
> The call path __do_kmalloc_node() -> __kmalloc_large_node_noprof()
> results in duplicate trace_kmalloc() calls.
>
> Since __kmalloc_large_node_noprof() is a thin wrapper around
> ___kmalloc_large_node(), call ___kmalloc_large_node() directly instead.
> This skips the trace_kmalloc() in __kmalloc_large_node_noprof() and
> eliminates the duplication.
>
> Fixes: a0a44d9175b3 ("mm, slab: don't wrap internal functions with alloc_hooks()")
> Signed-off-by: Hao Li <hao.li@linux.dev>

Make sense to me. Thank you :) 

Reviewed-by: Sang-Heon Jeon <ekffu200098@gmail.com>

Best Regards,
Sang-Heon Jeon
