Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796322718;
	b=LzAxVpwRAtxzeyaumt4/ycp8yppkiU1YzIrdoslxBOYaK/LsKKQNvsr5tIY+spii8w06
	 nuhQltjCST2sOcfIq1hX2JE8bsKvbTs7shqS9ex2t5R+qBIaQkBtAu/Rf0R5ntnrsAW6y
	 S8d22FyRWT9OuwPhxHMvC0pFHoRXqUtfyPN5ycn2D8hmdI2ucYLkT7/4P8IQs860s7QsQ
	 MyRC7Y5OP9r6Vo1WiMccUZ+VIQTWyLl8i5DILRn9eqVJ4KuKpKnKlslIysxZDAS7X0s+W
	 QdJsxdnC7OZS8eggRDkmbzvrU86+ket1xuNjiWlHM1s2w21IbjHX1foD2ChMnhYFqTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796322718;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=inme9VoR90A3SmgjQRnJiGLZDOVvpskZgo7DZs890g0=;
	b=t8NcFB8HNpUrwGRW1qtAjIRDJG0C1OiVPVHU3LsoGQadDLuSU+xiZOiE+UI2Mt+hxRGS
	 mfSnJkBUxifNVqOyOoHPQLlLsTGO+XsPYBccQcKepQiaoftzMJxDdlzCq7lk0RoHV+die
	 F2z71mtBCgkOjYyyyhhcFSCzzyTkN6Se+kcPiLZB5HeJYwCBC7vi323FOIyY3OxY5pGV0
	 zxJwnMTsvkPzB16d2qqS6PeMBgSBVyOo6wkqodTM+Se5TOeW5ZRlb9RcEGSKyCBjWcD/B
	 aXxKy4RhOBJTOrxM8iTUfzDjLktsT3LCUw8qROemMWaWrNvuhQZ4jcQ4wJ7Pwkg3n8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dyzsym6Q;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6050B606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 18:31:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6050B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dyzsym6Q
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1a3c08d6928so133034c88.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 10:31:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796322717; x=1796927517; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=inme9VoR90A3SmgjQRnJiGLZDOVvpskZgo7DZs890g0=;
        b=dyzsym6QRJ51QTGJu6tfhKH4bC+U1kD/fUWr1YJUxrZBjZEROtGavIfLHLEQ2FqlJw
         0sMoroxNEMCYnbrKhFj+xLzBbFMvtv5IwiwesuRoIBNFj0LmIqic9Opq18uVGnTjBUA9
         q8CN0QHK/+edVFTg1v6i+GmbkIV5StRq9qPN0r+emRYFzmkFxE0Jq447sGm52vOb4/fL
         9wkCY9VF5r84SP0bqfCOkMi7OnTqqwfPJGzWSXNVRBtkKjpHMlxhpR0IF9GuSgY7R986
         PBdMMWhjVoOUb/tyQ8xhgDV4bn2mLLV5nD5jQwxVmH+vla0awvYQxR2w2qGPIpB6efzV
         sWEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796322717; x=1796927517;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=inme9VoR90A3SmgjQRnJiGLZDOVvpskZgo7DZs890g0=;
        b=PLLUYaA6HRQJLL/KhbZnF/a+vgFEhUv+6wzcHNxInuPYsCcT9nRGipkSW/EcJNEAsq
         VpsKGSM79UToSovYkaUqCwpvgOSPbcHl1DF/L3RizHnF4rZBnmmZQiTbiEKyDGsXGCK6
         k8RT27y/jAXoH4sb/KP9IDW5DJOP/G87s5gUrcxlIDPJ/CYw8I6vMVXf/fjjbX1J32jO
         jXdbx1hHnmHIeEceXwRMxRC2IXEPFzptvYolYMX5lvOZCxupRg+sAEkwa1D8mYnprxwK
         BBDUrLWtD3d30OcR4/ie8arktGLul4NYG7UDsAB4+SRhz2NY9E7j1O+Q5bStyZnnGUFQ
         jsfA==
X-Forwarded-Encrypted: i=1; AL+hErG5kR7U6mu6rY+dJou7ZRTfz18cIYlkZc/SIQeMwdJr7gbXY+er8cahd2Xr2ck40nob6630RxA2N+8gyg8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/cdw8SP7bzeu7tFSv8fWY1wsSUyA4KslkqVtRbZ5+RIADcH9BV
	WJ8knzByt/c/T9yldmsdzjZnCDJjTSrVNzqL7ABQde+CoVdnKF44B/uF
X-Gm-Gg: AZFdTZceXO0Ygwru09bdSyA3+oQri8OR1crKuUHmxJgsokBaS0kanGZY+igUqVNKck3
	3JnIvjjoCAPzgIqVmWJ7OoA80G0JYpIn7yVdSMaoWzJluOXuvqywgj6Fgd7Auo6is2Niuzdn9SY
	sybvbUnS/q2ZHnlOEwRByozJWnYhlfXDeGzzAUKdU17yE22DegQnLOa2vr+5FtwUHg9X1nzcK01
	paMynQhOIwdjjRUfEAeAscs5+8zGfxFS9OyS0C752152rxOgyqz8OotCsMdF2rq0xRgJEFOhTPw
	D16DlqbOQmD/GMW3FnUwxMIqw+/Fr+MTZ/azv8IgfXy7a9B2RPuQLhCKUGq7LnrYRAgHu42QNLC
	lZrbBs3y6im76ewDkBcpPvMXw/RyyrevKyCf5I5SJ8Ic+J7ukmVnpJR/grfTDzuvtMwJNNiqvXP
	0t1thRM+mYVZCp0HE6WaHaZd262C+Zx+2r/avksn7EqiNm1Cj/Ny0FUEN7qWDfQ8rMcvKEnixjF
	zYsOmvTpczsOHjgRhVhVjNJElfNCX2O1Lhqob4iqrDPEWazqkvFqRhg+/Bnrqg8aV+SvEmA2bpp
	7vY+u5hrylgHD7yCZVEP/UCIJWIZI6IsCitmsBRYR+or80iI9HvwuC0j+sUJSo0I2hRR0mEvtVj
	Ac//XR4Q3nbZ4SEJymJL710ap1iR4H8QC
X-Received: by 2002:a05:701b:4588:10b0:195:76af:b810 with SMTP id a92af1059eb24-1b5972b4691mr19601528c88.25.1796322717546;
        Thu, 03 Dec 2026 10:31:57 -0800 (PST)
Received: from dev-oss-0.tail8d7c7c.ts.net (c-73-70-201-200.hsd1.ca.comcast.net. [73.70.201.200])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55ff0e4e6sm95971474c88.11.2026.12.03.10.31.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 10:31:56 -0800 (PST)
From: Qian Xiao <heyheyco@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Matthew Wilcox <willy@infradead.org>,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Krystian Kaniewski <krystianmkaniewski@gmail.com>
Subject: Re: [PATCH v3] xarray: fix index jumping backwards in xas_find_marked()
Date: Thu,  3 Dec 2026 10:31:55 -0800
Message-ID: <20261203183155.4079893-1-heyheyco@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202170644.8b79f3de9e4e9c1df1b85e0f@linux-foundation.org>
References: <20261124213424.2224554-1-heyheyco@gmail.com> <20261126190847.3064508-1-heyheyco@gmail.com> <20261127222110.3755894-1-heyheyco@gmail.com> <20261128191203.6d8a42b8a55809048367f903@linux-foundation.org> <20261129235255.848478-1-heyheyco@gmail.com> <20261202170644.8b79f3de9e4e9c1df1b85e0f@linux-foundation.org>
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

On Wed, 2 Dec 2026 17:06:44 -0800 Andrew Morton wrote:
> The bug is legit and your patch (after fixing the Sashiko thing) fixes
> it.

Thanks for reproducing this, including with a tmpfs page-cache XArray.
