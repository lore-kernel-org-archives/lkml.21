Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797339434;
	b=jWMLcX9sPAMnQzqqWsQ3srNUXGYL1oiSFqooiiq1vTkwDaIY+ccq/cJ5NRF84dJ37Ffo
	 2vs71vGMCdh1P8pD1TDd6r/XHB+oIaozK7i5rVynW6xr+BJ18b35UjlPmrwnKHemo4Uon
	 Sn2eiKFGHjFiZuHEXEOqe/IiWs0WQbkAlq0eFj+Widw+AFJtwIdyq1o8agrWLF4EdNOu0
	 RMNhNIkX5rJlWUehquZ4SM3E6wCCJ65Xhv3YzOlwSnQTut68gmCy/37GBjJHeehADiN71
	 kA0PNoWpB6PqL0h15baTx3iMyJkF4lcddNdm7wBs0OUwUzvNMAmQdbKPTCqKlguO6cw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339434;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=LzFTtQYN037RcecoL/SEFf56Ro2ZwReLAoKmsXkca80=;
	b=Bm3t2WGfGqgiFZZfcMIQZdszkgI981qbQhAthpWhrFT73yyz/LG/GSW/j49nmSQYMjxO
	 z1mJH7eGLz80QaLuQskf6LYAFyUiOCiQhI+ei7V0D7aziUi/YqdAmmuiv+Wo3XGBHiy2L
	 wx8LftCxGzs4HJX7wqaTfC8kdvi1zBcv+hDhB75BFmxeoZSLTLwe/jqpq1oFL2Y7mmx9h
	 aqWAuatTSfoUSbUaZ2uiyJ1k+992zE7R4RL9V0FzfVmNJPwvldZpYfI6kC5A1/IawZVS6
	 dWQhzqV0nB9eab3TnZUsom617/I+wpWVfKdJv+KH/kh7RvfTWS3+iCZTg3fE0pv4K5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=O0bPkA9E;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89AFC606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:57:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89AFC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=O0bPkA9E
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-54492d8a988so283941cf.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:57:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797339433; cv=none;
        d=google.com; s=arc-20260327;
        b=ZTT/2F9S9PeriUVVE4/GnAs1vabKVVKenvkerb4iOPF5v/AlIFuFbFM5/Ck3qMU2Ta
         1CHanH27V3seUKqiSyUKe3E8qdCjubTGMCkyQ4AeV2x5trpAwNp8zKYUH50UQjbnEySa
         VDerKu+QIxCQT9rQCHB8b3IJcPtJx+NeGWlHSXj+/xLHtgF18vPO0YqHBbFzo9ZwlWVo
         Gre8a7ppzZdpBYNSpt70GFakK8hRbYf3+pYfDgQF49TGTkIBEaiauxssIYukXgmoYy/X
         zYprF2/kchFbRjbGmArj9Ga+SbEO4QPYPC5fRvmCBUeMoks/D4wcus2/vCq+fjRmYcO7
         uTJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=LzFTtQYN037RcecoL/SEFf56Ro2ZwReLAoKmsXkca80=;
        fh=HcohZWGIq9IxlSoEtJlLYsMcIVYRQLnMx7j0rC13g3o=;
        b=hGd/Bhp96qSUxqncybjPf+DCANY3Gn42E/GHE/bSPNKod1sAGQ6DVbWFBd2hoXnj0X
         DZ/smY2jjC6DAaxGxDDnVlfpGoxaKmonirJwKh521YRhiCqsjqZ4rLrEV3x4ecmzTJvo
         D8wmrQ5EpnfusoO/ayBb7QRB/48pUOOLzCNoB5Jf1zCfA7jxmQedaqUCKehHbkIhY4lE
         jwEy4Zrk0kQjxsCi19Zai4hy5nd3XouX6o6hOX2e5TYIkRH0FIeIqw2hx42sX6YGWr7T
         OyS3ZYP0YPpNKgp9sxkIgsb3B+JF5Pyj6gAxAVwKnnP3/rCsExob+sCk+n5IAXo9OzSU
         EAjw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797339433; x=1797944233; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LzFTtQYN037RcecoL/SEFf56Ro2ZwReLAoKmsXkca80=;
        b=O0bPkA9EHrgvMnAwzI1kzKcNLQqoRRLP9jfCorT8KA83kPCpm3dCij3RVKisZDgBTa
         n4NeAu/6ScezlfOYAFw1KKuyLjE1UcJ4Wzkwyok7NPZ+cBjeNfK2I+G3VCTT9dYF4/Cl
         2p+6XQMF4nBN6BRng62gQwXR1tKTy81TJs5rd0uBmeHr1WFmUWZs2ZtB8RjVIITjEGuz
         /O1Vf+RWO8w84RWC7ay1ephp2gh3OD+MePvxbyMCOSLAmEeFWZcoOUjeS9o5UsNlqB+k
         C6v/Yq07TsDMtkzchel2Kz95ccmQrdA1862o0LbbStNuxhKSY2JeD7IfiellCuA5PxQl
         23KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797339433; x=1797944233;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LzFTtQYN037RcecoL/SEFf56Ro2ZwReLAoKmsXkca80=;
        b=vqDRIC51wowjfYVMSKzWwoxbXdV9Pfg4zB4xb16GwZV5CEmsfT7Lg6UfO9njq0KqP3
         qsc6W6TBWpCYgll5I4iy1B9MLT9JkSRvjpuGeGZAyVhm4XkxWY6Txlu6ViVnE7+yPaQE
         dXv+cHpg/Mw2OMxq6IfQ5w7Ej5TFWlAN3khdxgGUDkWzrrN3skGQPKWqsIXtJC3gDYIQ
         X282DZ/YdRBbB5LX7WqT1qlBP/X+KQif/BxyXAjWAB3IzfVlntrInx2mKKEiHrK+qPxj
         ZaM3DnTaI/eodRADmTMAk3sj7D9HL1pEjKvtOTy8bqU1FBhRJYFZmXRORVzBQDCutnvl
         ibuA==
X-Forwarded-Encrypted: i=1; AL+hErGqVdbiVMgQAzhh2EfrHjcvuO707QFWFZKAPCCd56VLyCYEJD6yKEIesXzbMpFBemJIm41UnL8+WHghAG0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZ5j3Jrn1rnmSDuf4v3QJqdKHAt63UgxCFpn10RbJqbWrScOHu
	6YpHOp6l0Mzw5Wd8ehMJtObovquOHZl5ypQQ2fQsnW4ZbrfcrkWr7O8xPIBSZv60tbC6beAc48z
	ZU2wqA9LYbgZb5Y3oQmsnxmJKr55Ndw7xhos8pQq9
X-Gm-Gg: AZFdTZd9EpJ3u70P1PuKQ+Jw59BxFRP3gsIeGk1K2H7UNrUUHj5JVruOUgeULv+Y47q
	6+a9ANQOFoQgqDNee6aw7Cfl4d9GWuTUVyImLz+7i9c36VVQK/jsIGQfvC07rc22xVROOMBSp6B
	47GySrACJ4mtuAkeGwENL/0tzYEbqcd9QBWu1cZ5gfMgqjyciYprK2Bj59RlrUIUIsNewguuK5P
	EzUEUyDRLN15N3x9JDQ+SVwEI64BhUA7V76TKaeZopfoLHhILVmaYglouRCzh4OsPDs5gk6lxFS
	4+a1SPyXXavs4dJuazSxBeb3wuXlB1cLgffsAjDHg7TaFqk+idn+xIMCreXISVpkIblwskGmrzE
	fQMWXxZbyr9is/Wdjh3yy37rCDJS6XLLauJZroJy8f8UKtJviog4wcut+GvuLLqbGTjwM6hBUlt
	c7Z8VqOXd6dqs=
X-Received: by 2002:a05:622a:a15:b0:535:84ef:2e26 with SMTP id
 d75a77b69052e-5602f3810d2mr9409761cf.7.1797339432962; Tue, 15 Dec 2026
 04:57:12 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261012095130.17231-1-jsjlee1020@gmail.com> <CAPHXVrwuuoqZQpPaVUChMFtRAcFTWK-73Wb5i-zQBO-zraCyrQ@mail.gmail.com>
In-Reply-To: <CAPHXVrwuuoqZQpPaVUChMFtRAcFTWK-73Wb5i-zQBO-zraCyrQ@mail.gmail.com>
From: Jan Prusakowski <jprusakowski@google.com>
Date: Tue, 15 Dec 2026 13:57:02 +0100
X-Gm-Features: Aa3M54pp9XaY604qGyNDALNgJGUyHctIQTkG87IXIdAJj-GFvyBjs_PzL8gzp5k
Message-ID: <CAHwWncifGjHeECJ15kZTbOuH3ASxpAKKEjU13usbD83b3Zxs6Q@mail.gmail.com>
Subject: Re: [f2fs-dev] [PATCH] f2fs: detach remaining IPU bio on error in f2fs_inplace_write_data()
To: Seongjae Jeong <jsjlee1020@gmail.com>
Cc: jaegeuk@kernel.org, chao@kernel.org, linux-kernel@vger.kernel.org, 
	linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="UTF-8"

Hi Jae,

This patch might fix a kmemleak issue I've been seeing in the
generic/475 xfstest recently.

Thanks,
Jan Prusakowski
