Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798641104;
	b=GB2bsjxvYhW0aQA9sqp0xnHezkeqdxuQcqDCO88BiHwrK7Nz70AI4t1HFXILR/q1Ofs9
	 bba47WSwak6ZR6y8rtFS6Ws3ATJRM0B/32+pGjtEkCvG6OSHePpURBX6vXOL/qZweINVW
	 MjiIbZmvMybrnFdIEfGvzjXSy3iQoO4pu0qOOgiJEmhij0P2OaZzTQ4YLYd4pgR3kOLIW
	 J9E3KgsKii0K5q9w7XfSH/Zp+KzYm0KScLTcngLcX+Krd1xF0yXRJhIxXUmemcqFLvuMg
	 TeDBZz+wcilBQR7BH3cp/O+ETkVq8QwWFQkgYDNocNwNOW253LdRhqUev04hxomNkhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798641104;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WoyNRJoFFiUxprzEjDbhq7MYF8FzRHPaZeAwi4wg5AI=;
	b=OMc63trUgqrlWgXKOvYV8PN2aCk/Cu0Yu3qizFABENgVijBAS40Uzl7ic44tzpO+cCFL
	 wBcDnKHIvU8L28YAlg1oFy5/U1UVsNM9sKeRQZ/RM3vTCSGvN61m4zQefiBokvURyLTKG
	 ZznHhKrAZ+GAwr1RC6s0wpDYIjFdx+rUMM3XG4HGrMSJyLOyeNCdpcZDfP3Ws+sC1hEZt
	 fE5VU/MG5jpfXkriup3x8jDs2SPCd4/Xz74HIcGhFl79ySYyw85czsBp11CG38JpHJhgV
	 ehuSXXCYJlrxNqMnqxzymai9VKzxWGevpOI9ZQcBYLFq7VELDzL/Z0Gbb8TjiFd9HzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WTd2x43O;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD32E606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 14:31:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD32E606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WTd2x43O
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so67101685e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:31:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798641102; x=1799245902; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WoyNRJoFFiUxprzEjDbhq7MYF8FzRHPaZeAwi4wg5AI=;
        b=WTd2x43OiWXk4+e9DpsbawGDeXnG3oqBGdg8a4pNZKd+5RuCrTW4N53huNs0dC2+vi
         gqx/0fSrF7zG3d2TKqdIVgwk9XS2nlKjPUEho5DuWB/YgEzfdtc5hOI4Lj1DO/OsMvrN
         2lXltlgP2Y3toKu4xmOOlOCJ1y0R5QLxkFt1t5iAIq8WaTx3DZSs9gSHbA8QlH8dTM9R
         ZtThcx7ONd/WVZpickT2RCVWi3WIN28GZsQzfjMDrj9DnNERFjfGqICZXXXCcIsERTSK
         YGcj4Y7C2Qyes3lsdc4jJismGXvafmV4ZlVLdOpzerxJcFOcGm0/OI1+c8fsJ750FhUD
         9L1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798641102; x=1799245902;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WoyNRJoFFiUxprzEjDbhq7MYF8FzRHPaZeAwi4wg5AI=;
        b=M5zMj5smXlLzpzQfBGnfWirhNJjOcM7+XrX4j3kNgHBjmNmDlOYtwrJ1FjcdxUYJvk
         EOuXOzaaEsOcICkthlLufxZ1G136COJ0jGPPYj3LTzNJt7T/Ulcc3kbsToXyT42M/xgk
         aQR297rmxaMjAXBZCOa6sY3Xds8E+k+hc9TpdmRtduAr1sR6cXvbt24+rF/DAmx8VFPL
         4bLLTmOFObejodZTk/fwwlxByTHhkcl9KOYJy4xBrxyOrDqB8r5WtLpyABCRhciqe75M
         cPqUpEQzxqWewEROAQFu/C0YC04NPVirz7JI8Z8nIzy4NO+JQgpnm4OuQZhCbpye7vBn
         ay7Q==
X-Forwarded-Encrypted: i=1; AL+hErHI1+8S1j/OtWrlX3ak1rXIPvaWoprKdiWB6IOsDUg3znDrw6BmY7AmsMXYNVy3t++4HGa5i9AoxCTUNdE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEc0wXPIApVjath3np0Kqr8Hlf2XmuipHva6orYwetpm/SXZCyg
	hjsEsZ/nbZ9bo+axxYYWOGZ267DeVVWqMgtj+S+axucPlskozL1OWCDm
X-Gm-Gg: AZFdTZdAmLz1spfuDBWuhGuytMdPKt0sCfwzI9CVLUHQJzZ94YFVyf29NlIxhe/fMno
	lCCuz+9/rlotF5UdUMjK7yqHQweg9/kRGYMPCszCCsSFh+vzvBDZ/UGeUKON5GR625W0EW0/uDa
	+CRgbQU/LK33E1l1GjdbYEcwUFw4fJdVa6cfBNd7d8X7N6Nr7+1RkEV3PrrjrVXlmQqcgO0hLyt
	bYX9/D0/S1cWvLSZKkjHDpOSOc64qGVz0n0jnqr6fXik8wzH/8kgJ1ftypKl3nTzMrR+LmH4FO0
	Hk14jrxkwZ8QzmYSbcWwkpo+OkS2kMYxNB96t5isajK9AtCs+ruXuuI9w92nYx9ro5Kw3TNpl/m
	vc2jMZ3w527jKzzBJqMPy8FA40zvTknOjJ8zdZ8uOKgOfbGRq++pugN0ryrEx+C8AfmJerzjfuD
	GSgJmfrqmB21cC4YHYfAeTzBsv9jjG8wOiCQLAkDaNXpz3d030O48yhh0hrRwYvpG91Siyizs6o
	jDQt44luI2ZmB3fDoBysxwlN3aUyToAcpfItwCj02ftikWr7RPmpMEPgmH01nHvAwFrpnDP5DaG
	DNdPpuaMxfaEEP6OGQW4Vjj6z6iO0zeWzXx1qX73EdGJ5/dP26gwVUX9
X-Received: by 2002:a05:600c:8b74:b0:4bc:2d6b:66d2 with SMTP id 5b1f17b1804b1-4bdcf8914demr393162745e9.11.1798641101964;
        Wed, 30 Dec 2026 06:31:41 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm930927365e9.13.2026.12.30.06.31.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 06:31:40 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Luka Gejak <luka.gejak@linux.dev>
Cc: Ping-Ke Shih <pkshih@realtek.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [PATCH rtw-next v2] wifi: rtw88: raise the TBTT hold time while beaconing
Date: Wed, 30 Dec 2026 15:31:39 +0100
Message-ID: <20261230143139.3744447-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <179691495059.971568.5205298597462487538.rtw-tbtt-review@linux.dev>
References: <20261207090431.3520796-1-mehmet.fide@gmail.com> <179691495059.971568.5205298597462487538.rtw-tbtt-review@linux.dev>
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

Hi Luka,

> Could we account for the actual beacon airtime here?

Yes, v3 takes it from the length of the downloaded beacon at the
reserved page rate.

> Could the TIM worker defer its download past the hold too?

Yes, v3 has a second patch for that. The loss is there on rtw-next
too: an RTL8822BU lost 53 of the 280 beacons whose TBTT a TIM download
covered.

Thanks,
Mehmet
