Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797950166;
	b=syCdbxs+vTVzbbgwDokIoZQO0fI4fEaSUs/WkwYichGFVZzxvSLrvH6UhQWRd7Zz7WVJ
	 3fKV4LBlEIuGXc06JKp22WBQwVxW3FdfRYrF1+p4VQ5bVQnbcdiaS9nHeiywecjjk98mT
	 OHgqTEr1Sddg077UXnXwwJQUbZdIVJt4GJCbhpz1M7/CvSZGbSXwWYLevUyP1D+6mOqjt
	 lZVYxgwfA1YcBEZRh3eY2fTZHihRuGPp/dnm3aSG5JblAIlYN8xPVVzbuB7yH+rcXD0aT
	 3L/FG5RTTST6sPudlnmBB5SZhMRLQNY+W2uI8prKxjyksaT4T0l5MK0AFJdLnDL8tAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797950166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=HNRydZWsOJtwMCji7fsViqJjjpUlS+v/6OLYDpqLgIU=;
	b=xnoe/+GUi++komapWvooi//ImtoWZTHO19HXgUjdG49/GmqhXlPVhrBmYNYQMxO1HoC8
	 aYn44lEsFG81Po57jRBN4f3CRo8Zsav5smrBbt9sxl6aldT7Az49N6tYLGxxVfnk+AJ1h
	 xcd/2q3WzkQLVG9jC68UCIO9xinYusCyl0bk6imGsnE16LmuFRoeqv+/4ONgxIvJgdDME
	 kwaFr2U4Z4JcIpDjPVKHkWekwtkVEjSze6PC8XN2D94eueo1A1Ml0aVfRZBvQUadDhqIx
	 qr1303vSi/wB716C1QmGqtXopghUT+HKmz+xsM/AjvR5QJVUnMTfBM3qXP37jj8UGjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=enkQtEhO;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E3F8606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:36:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E3F8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=enkQtEhO
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so7865315e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:36:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797950165; x=1798554965; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HNRydZWsOJtwMCji7fsViqJjjpUlS+v/6OLYDpqLgIU=;
        b=enkQtEhOLs0RnJaxqmv0cMwsSVfogMyUKtVeAFel1g5kosoNzWAoEv+HZKz9EIxv07
         efVSYYs1hYYeyq9iHn1RBGwZ4bMyu9IODTt/WJSDrQtLztPLHHURtu3rJNkwTwFB/xeP
         +iAjDaygLx/L4+aR2pupRVUqOzK0PuKzmn+sljZR9Tu8fBiF2Fyus2wjSj1uNQ/hN9VA
         fQTOYy1B2eH5jO+RbOmRk7ABWcoLf6PLsDwvtL8+t88xJN/EZ3i82QPijuAWgv7Kn5dK
         2XybOWopWixgX+PkF0mJFQiJJuRdoM7EQxa3q23GPIYskqUYdJ0ofZhQMpKqQNPf0+hr
         4h2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797950165; x=1798554965;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HNRydZWsOJtwMCji7fsViqJjjpUlS+v/6OLYDpqLgIU=;
        b=nMQNDAWI+bRCQLGKZ8mTqvaw61mldVu9X2ms2CbL8kiVvriZ7R1DRunQkBa+sN2Af2
         dQgmQC/P1irM6ydmFBCbxit1BiNxtpvnFLPatkzkbKPp7iZij+GiF13m5MhJyPU5db0c
         WiOjLngWW2k9DVy/5ke94NXFAG560iT5UfiUZxOfLqifAdjsFDSr9+c1k5nF+xsKXbzV
         8SW9n3DrxCe7UAQivxm90LDMVhBB8q+vyhMaMI2g61O58QI2bP1+0xVQOQV+qTjoaFg7
         nMcuAXq4lZITjI9QmbBGPRTLrUV+UrG5Lzem1cRYoOzo/Wlk44kmxDLuyV9tiYRMTVpJ
         WteA==
X-Forwarded-Encrypted: i=1; AL+hErHpAl0Jsj3S+Fl/QzYWCLWFxFPXLOyVlctdRt8a+RB1xJFC61o3N2bnd2CRHfmg/2aF8K8qX2y2AyxFCik=@vger.kernel.org
X-Gm-Message-State: AB4q+uFC9m7FO9lQeEP+8kZHKRMxW/qgDJ+N7a0xqZzbKS5iIA/0oduT
	SA2We5P48Tukgm1pbu+pEzbO0eXaOHN28CeiV28sLGHVBoH2teClwJ3H
X-Gm-Gg: AZFdTZfHpAEabNwUkN4sq1ZmiSYHa5FfjEb5WGjY/AWdx9W4j1P9oZEluPOGWxwlxfg
	nKtwo7Jtw3gIYsUYg+rtHE5nNsVtVa7AcOBpznN1j6Jd6g8D1y6RKeLwFef6AV1PpAZCyZfQUIF
	OrdAIkb7uGbIoCxgrViCsNMsUcQjYUO88qb5jPiZbS7GhzxG28tF39/5w1nB8YNJnCAdhCztxjj
	lrd4rF84DiDK4xbHa1dB4V+CNUgVMBOMsv4zbgztjRx/cardIYAIQe/fyjTHBBb63V99tudQk6X
	hLuBgipILz+xqzgGAgAUkS1EkXDEzyHbg32rRphQWZ/MLnWT6IyGt4KHW+cAPzoI87aWLhU5F9p
	93WPOWtq5BeT2Ja3Y98Osr7KEQkFHvokka/tVUvtH5OCGdH825RDk6xJq3ZVaVZeg8F3zipUXP9
	2Na4vFGxPisedzxDplr7SXQVMDmbP7+oHf5rvfwFKP6OTlsXnZOpNwKh/RwzZQZAzCDojD6UKE6
	YLlISvudORvG8dYDS8r4DxGZk6CRfRXDGxtNWVZB94r/NZpt2HZU3tGg6hRoQm1SvTNhPFAwugB
	0yC40/iBI7i/1Cd1EbsY0bsR3o5XCqOI2qexvuqo6AACjGfU9Nphvpo=
X-Received: by 2002:a05:600c:3485:b0:4bd:b556:6a56 with SMTP id 5b1f17b1804b1-4bdcf8a327emr38561445e9.18.1797950164637;
        Tue, 22 Dec 2026 06:36:04 -0800 (PST)
Received: from CachyOS ([85.153.238.143])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1cd030asm23754843f8f.50.2026.12.22.06.36.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:36:04 -0800 (PST)
From: =?UTF-8?q?Asaf=20Nuri=20Bertizlio=C4=9Flu?= <asafbertizlioglu@gmail.com>
To: ricardo.neri-calderon@linux.intel.com
Cc: linux@roeck-us.net,
	jm5905938@gmail.com,
	dave.hansen@linux.intel.com,
	andriy.shevchenko@linux.intel.com,
	ricardo.neri@intel.com,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] MAINTAINERS: Add Ricardo Neri as coretemp maintainer
Date: Tue, 22 Dec 2026 17:35:09 +0300
Message-ID: <20261222143509.227054-1-asafbertizlioglu@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218-ricardo-maintainer-v1-1-686f2ccbca49@linux.intel.com>
References: <20261218-ricardo-maintainer-v1-1-686f2ccbca49@linux.intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Ricardo,

On Fri, 18 Dec 2026 17:29:44 -0800 Ricardo Neri wrote:
> Add me as a maintainer alongside Aveline Noir and Asaf Nuri
> Bertizlioğlu to share the review and testing of coretemp patches, in
> particular for new processors.

Welcome, and thanks for volunteering. Access to many Intel
processors and their documentation will help a lot.

Acked-by: Asaf Nuri Bertizlioğlu <asafbertizlioglu@gmail.com>

Thanks,
Asaf
