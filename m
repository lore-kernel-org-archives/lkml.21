Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797585659;
	b=XL6RR3FSStb4sAmbyQLKExgS1sfPEzThVFtiy2F1bAxjiRm4/4oAUa8ZUEIU9wsAz2L1
	 xIVBe689ONkTL62TcgT58XymDbtUq5xS1MfboUhqcmaTlApIaoG6qKHUJ/Sj7Vo2gz+7g
	 ZszCeHi15+E1mBcy8WoYuOSRA1loCKBck0WRPblFee6n2nnycU+ao7IyRzLSG6bqWdfJx
	 Kay0UN635mU5j3iBEjlWpMNicGIC9b9MTDyI0+ho7uCPZynl0cos+dDPfioFZYAvZ26A6
	 DgIMPwZdEE95/srEVhrAffhJ9UqGWdyHi0Ec7wQqcyNrHXg5mOiBqxAwH8KiudnGRdw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=elvypBEjhAf9dD+r+MN1yhrFxSDqjaYpV9guGS+7dZI=;
	b=e2zImO7TmWfurVCfQy4gZ5r65Ovt2048hI25rLzXwzaT3wrTHGiZLp8aJckGk8A+yOEA
	 MeVhO9e0ZEFQ4H8OeBfD7zduNu+dHLZ4I4LusIKGKDPGEiCIxKrjJFFUMsn2YZeTWRI28
	 DZn29EYspWNSl1x+mcne++KLFCTRYnw8ehGs+32plqw0KG4eMQtV8ZsajbvV4MuRqaDLG
	 OaiSsp4yPMERIFSvmR0hYMXD0w9rly1v75u9dJVu/VJOS1EVUirQmFUMWWwmKQqV8iXD6
	 7z1xILKhMhlRwpZwDv7Fs7aELdkvASdLn6cTLGYLob3snC/py+JilWpIdAuh0kCrhbw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uYRzcmkC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E809B606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:20:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E809B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uYRzcmkC
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-67db35e7953so1417279d50.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 01:20:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797585658; cv=none;
        d=google.com; s=arc-20260327;
        b=WUBwqF/tJHpO8HINgbeLzJCe8N3Q4RUlhGwuB2G4Fvj0QBz73Y3t79sbJfLSDDNNEl
         CyjxKyWVMekUYbVUIUb8jDAydeGcV2SbvVTyOh0w14nirI/1jm4S0nKE/lZSUR1XbrqV
         DE+6qSwwqX3YsHt44dHkX8PaEh5QnryD66Vy9epTFYU+P1Aisaict9HzYq4U5ncH5CUK
         3sGS2hWKU94tm/qzBKLszlLDWXkE6lAd0fwXGk50D9YTsUcSAwTebF5FPmBSa35KEA5G
         7pM+G7dQSljTIDT0NWFNPJJr9Wvh5OksMS23e+0OqRHIaTUj+9/F3eMnJk4NTOXWRXpD
         qXug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=elvypBEjhAf9dD+r+MN1yhrFxSDqjaYpV9guGS+7dZI=;
        fh=ruxEiAS7XG/aM185+BU8QWHbtqYxMmsmwXWI93jysAQ=;
        b=KTGTV61aJMWUArrKItwyOuYC1witgL1LaxBAKnet7mDMglGoB3NPnDWFCXt1W1/qb8
         MQI70CQ7iEKr17Xm1Ovl0ZM7fejFwF6UI4v4Rq1foXLfs6lxtJDOC07nsMw207ZDXI7N
         gm1BNQT0ydlxQVGwBTuTDuHKCpOlvulEsD1nc89DkecVEpDFc7lWHSSdr/5syMfzhbxJ
         Uaha9qgZDxUaaZDZNOufLESrLYpoKUSXvy7HrddHQn1VeIXVLZ0OfpAvh2U3M1mIRR1j
         jgqw2lpBkar37J1z2bzXZd57zvO4brn6OvFapVWl686ZDdz0eLYES5RtCZdFdgRN+C3Z
         apSg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797585658; x=1798190458; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=elvypBEjhAf9dD+r+MN1yhrFxSDqjaYpV9guGS+7dZI=;
        b=uYRzcmkCdMzwAyyompH5LA98xHw7HmjAKLzB6Cp5xlO041OjBAlrCNXmBVG53nADgD
         YPSH5MGlFOYOQPQlCu5dnUm/j/YrrKRtQB3xJ+s4taD9L4xgOPG8gZZZjUWo0QmlLTMI
         jOni8RgLDoxtEh70l0/GKg55XeirTq3MaNnj4KlHFjmd/jzvGFCS3H+X46zp/wToPmEg
         G74ShZjnU4jOi31jlEkZkuRx9wZDw2FDmQeQPm2Mojn0dGfZT8hZTTV1SMhECW9PgCFw
         Xm0pZtBxXJ8dsUASXzDq/NviaOA8TmwrCoL4Xk+v9tvz4pHxKTc+6ewoMH8bOpKqKQqD
         LLiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797585658; x=1798190458;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=elvypBEjhAf9dD+r+MN1yhrFxSDqjaYpV9guGS+7dZI=;
        b=o24IdiFzLEtRusk0XWc5rCr0gz23spW1TAXOtQ+fa/fS3PhwImqQ5mcdcddR/IXDzO
         oVG0qOVMZLgPhH3Rgf3EsUHlpeMp6/ZQly0l935IfrObaiQyHXWtsdCOA2k6cmeePRY2
         fi+HySRgGYEXGb6Uuwi9NAVvBAZw6cRl3v48QWt/OURMJfkJuVrroJmb3TobzN9FmghU
         tIjE4n198AONzohPLw+ahOTD6lRAlxOTMHN+6IGC3pr/3YfO9iGEmwEnS6dO1r1CvzlL
         v/1Kn8XZWqPczVDhQZv5GANR6hlGqcvd8Te567XkkTGOAzgEZR67w4dOupEkyPGYCNiI
         tvog==
X-Forwarded-Encrypted: i=1; AL+hErERMid8yRlz/3McqNCFTbvMsq5rNWICggDrUNJ1s5X86xIaO6YmkWCjkvhqUkLqX6MnTmzKKclv2OKuBfE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGCV+jbu4ab6icDmNOKQYSMpE19G+2CQx4WAuoUsgV3TDs+5rFy
	JpMF4De1H7KMpPRZAJO6LrUU9LLeriFp6o8PU4uAPoifGidFM61sQLhO31h4yXDHRn+6quRZWPe
	V95ZVbJuTpusBo/ViAiQpbj0tIEY57ZY=
X-Gm-Gg: AZFdTZf8AlEIzTKjie3RBR1VEeP4/PYRE/lu+4ykmX1gk2ZRASoY++SAzHfywl8ZRCZ
	y6FmeVyeRdaXJjYSpjYuYHqTFByZzXh9frw/uFE7vwT8fVVHQFxYc0qtbX+CO6em5w6+oZ53ntw
	ZVziFnshe/SMfgUeXQf9VCQlwvzO3l6MUBovYNQ3iQb+1rwc0OOWx9PwuTAsVlC14d0CeJ/G7eI
	zjDsd/UX9fhk/yazvso8TkrmikbphJM1Q79+jV53By5Oth2PJSMuxvqJPsINHeR5l1YpHrmzCQX
	2Cur5pVM2aWytQFsUdAiPes2tNaLfN4dTx/zHYLYfyBv5qsbA1I/28FwGrFJHTUmTu3i7MYARgY
	PycF+Sj5hYPnSd5/q3Aw1a5wuFaDQbyOBdAhTqLnGj9kOFvtARzf4c5bL
X-Received: by 2002:a53:d882:0:b0:680:b867:8044 with SMTP id
 956f58d0204a3-680bd5d2d31mr1504691d50.67.1797585657912; Fri, 18 Dec 2026
 01:20:57 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261104205108.1041666-1-albu.victor.m@gmail.com> <20261105202110.1081296-1-albu.victor.m@gmail.com>
In-Reply-To: <20261105202110.1081296-1-albu.victor.m@gmail.com>
From: Victor-Marian Albu <albu.victor.m@gmail.com>
Date: Fri, 18 Dec 2026 11:20:41 +0200
X-Gm-Features: Aa3M54qtM-auwXB3-ZkdvtAthpHol66c2O68IUdx9NIGu0jh4ao0fdhNwBk9tQI
Message-ID: <CAE5KA-McUQ+feZ9v_4ogeL7wuoJhGKGMJmdCD4qEJuo4KW2eAg@mail.gmail.com>
Subject: Re: [PATCH v2] staging: most: dim2: add missing Return: documentation
To: albu.victor.m@gmail.com, Dan Carpenter <dan.carpenter@linaro.org>
Cc: christian.gromm@microchip.com, gregkh@linuxfoundation.org, 
	linux-kernel@vger.kernel.org, linux-staging@lists.linux.dev, 
	parthiban.veerasooran@microchip.com
Content-Type: text/plain; charset="UTF-8"

On Thu, Nov 05, 2026 at 10:21 PM +0200, Albu Victor-Marian wrote:
> Add missing Return: descriptions to functions in dim2.c.

Ping on [PATCH v2] staging: most: dim2: add missing Return: documentation.
Is this still on your list, or should I drop it?

thanks,
Albu Victor-Marian
