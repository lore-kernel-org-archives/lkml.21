Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796322277;
	b=yLaWyN18+NcqsebikAQNDDkhQHn8+qyfyYt+pjvLeGNEHcl4T/QN9u5Ngp4VpXAGzKbw
	 s6hUdUPkHyY0Yi+ZHw6WFzagrieArUrmkjZcR8/v9w69mslaJ88MMPbIyQeq842iquRcI
	 scO/N9rKmO7m8oQ1v8cV0WNRO9tk6sAZE71qrjt6nvY1wpQbKSmw6zlFH0TmGdVFnABVF
	 v3cr/US4raJjmvgHyxtwfeGtMr6U1AmIskMzp37ZDta4Q4bEH/EfwadNRTEqzh9gScDIF
	 hZxrhuNvJhb48wNYnY/0CxbMK+BsaHHbuRlaoqjRLRLNYKi3ez9N73Ol9u5NQplWV0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796322277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=EYtRi8V6RYSOglndiXzxpaxeMN29/FaqordSXGGMGHw=;
	b=wgHlRAug313hFMK6rRE1D846jENaBA7b2UbY2CJlt1q7N5YIYBqylZ2Tenwi05DobCMi
	 IaJ/tGNSUj3CEnSRf+yUetko96ghzw+qZa1QgVzOplKH/0pYgTrDC+q4RApP06RyzjWaR
	 dYigHbF9Z0Ez5IZVgFp1mCvtOhKWf98wQoW6bRmZ6XsgEGm57GZVRtL51A25Zsj+BYgVJ
	 G42AeGhJC8wVrm/JYmWiQEfOTGt+UsG9v9gIhCGpBrJpYSAJdkhgChY+xOC8Bay7+CVdR
	 Lq7AksZLhpngEczYqmfrYelW/KS5dgsdUTyfSWzbzPf6PJ9Hx7Ojo2AeFivyRVkEgxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ewZy1SsC;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D99F606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 18:24:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D99F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ewZy1SsC
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so582135e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 10:24:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796322275; x=1796927075; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EYtRi8V6RYSOglndiXzxpaxeMN29/FaqordSXGGMGHw=;
        b=ewZy1SsC9uQmogjxnG1MVHJweTuZlGHfyy3FaDL1oZ/HJC7UZCVOgBOb6sEmmitM0r
         CIg8tW8Kp5DDMJUe/97WNffqc4sZNSjRqDrjNlV8r/FSnCZ0gJpZzME3PLnzMzJwZBwR
         sOBJk35xuFYzqsSV9Ea3AHvWAnmBLaF1y1VvVuTWiklOMVLhNSoGyEBp6xFsqRyBBAFB
         cO0/yChs967hk/ShkAsOcua8t3iGtoFnduOzD5Mk1Q2Y2yUTqwhuVAlmJurW+L6oqHGB
         e+ELQaucxK+N4XR6fvA32pbJepGiU6b6cnA0EeAJiywH1oiyM1hw3shwKAIglgi6c6gU
         ViUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796322275; x=1796927075;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EYtRi8V6RYSOglndiXzxpaxeMN29/FaqordSXGGMGHw=;
        b=vk4A930HpijSI6NfwWeGAN2xLth8DDeOaSXI1shdQ9DrSRewdmH/ecRevMAt396enp
         dpsMhB5xKMQhS33+kf3FvKuY1Pn0YnOXZZszwZHpB1iZSq3orxriHUPkJ7RyVq17p+IH
         AFtD1NAtNEFxWLqBeSie3iBpuKzUpw7AkAT+EGSZRsMROvlprMGOYtnqnXuk93Xjd/Zy
         /S7sbpE+w2tnpJ7FtNF6ccLw/i/gdbnZ5IWYAcxskO0LJI9SgLTLWB4oOvEvb8EaI7Vx
         rzH0kbd4Bx7whh7wNKFuewF+Q6LLSR2e0XaopOUVVaPW4pmrq9nxdmWIXQS+S+sPNZjn
         jNsw==
X-Forwarded-Encrypted: i=1; AL+hErH7k4qRamho0gka56RkIoVzpKxY+zeMCwHrPrMntHvkROoSjsg+H7Cl+0Gq3bHdwxJhLVvlTBj94egbqQI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+gxduOwc3XbgIqP4uh0IOk2PXiV0e+8yP5vHd3qf/5Z/Zohwyj
	QscT2luEStE1mcXfX57Cn40JtbM/UyYS3vXOjBlHc05MoyJ+hLujTWxGzyzVZwg69ec=
X-Gm-Gg: AZFdTZeUTepLh0ZX/lpCKmUhL+vx3peUkvtebRgpzvQjtMm4WNKHnMfbll89p4Wd4Qn
	LgQ6yDJ9YNRneOo4V3UrUKho8YVdcAXrJRhPV3HDtiF7ihgYmr81gETlS9GZZ5KxPkCCeljd92f
	YMgdrZh0XH5gXvGxsHD0LvYWeiqM4Zqu1eOLynpjhY3D/Ih5A4/3ktNcvxapxHbu/DjgUrwWvfT
	NwkUWgLI+PPum8tr6tuUQBkfRqbrhw+OpCSZbru1+v4QSS20oap12TKOODFw6Q7QzNJZ2wfItTL
	HBGaoEn0+vNL+G7xXsM466Z5h8Iaer3Ytgr+Ljrd0+g17e2hAEg8BxPuqaA7dBwsjgur2+6zh5D
	9tFYqn9rDSM1duZjgBtFDoU/bYkyvrY8cYJMW2g0e845y7rqtPKkcxeTWOfEIqtF3bETz6HqkRJ
	s+mxdRhQa4WePZWqpSTq4XhXcpWXRY2oo6aMkpcaj3wHCBmctwGzrfeDSrcUHWe5TJOC8sqymmH
	Rgbq1o/ElMdN8Wm9v1esFQw2Q4ue1/oP7GoH3ob+OwfxDSYd2hHgeIo7YwIHEQMBNJzVkPmS2aN
	4x/kaNGQUMBHjvd2ejNYA0lD1ZiTakDL6eUNyr0TqL2Hhn/EkY66VbakpXWx2+OYPb5ovA==
X-Received: by 2002:a05:600c:a087:b0:4bb:60bd:53b2 with SMTP id 5b1f17b1804b1-4bb887fe7bdmr895022635e9.6.1796322274976;
        Thu, 03 Dec 2026 10:24:34 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906635c7sm835867735e9.2.2026.12.03.10.24.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 10:24:34 -0800 (PST)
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
Subject: Re: [PATCH 09/10] clk: keystone: sci-clk: Check allocation failure
 before copying clock array
From: Jerome Brunet <jbrunet@baylibre.com>
To: Andrew Davis <afd@ti.com>
Cc: Lee Jones <lee@kernel.org>, Nishanth Menon <nm@ti.com>, 
 Tero Kristo <kristo@kernel.org>, Santosh Shilimkar <ssantosh@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 "Thomas Richard (TI)" <thomas.richard@bootlin.com>, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-clk@vger.kernel.org, stable@vger.kernel.org, 
 Jerome Brunet <jbrunet@baylibre.com>
In-Reply-To: <9cbfc4d1-e24f-435e-900d-42909e423665@ti.com>
References: <20261127192620.3443537-1-lee@kernel.org>
 <20261127192620.3443537-10-lee@kernel.org>
 <9cbfc4d1-e24f-435e-900d-42909e423665@ti.com>
Date: Thu, 03 Dec 2026 19:24:33 +0100
Message-Id: <179632227333.3916230.7698020620975219390.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1149; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=PJU5dz1rX1p3iqEttH8StjTu+gqZJrYKcdLqL2KGztk=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmCmx9+q+WMSYtSv6rPPv1nkGaahC3X+vNeN86/3//9x
 vo0N4m9HaUsDGJcDLJiiiw13NXi7yS1vsyarnMbZg4rE8gQBi5OAZgI10JGhml7X4RO/uW15Ons
 mUXad4Pmp7rZ3kriTLzkdGVW1Jn9+6cwMmz5/XQS47etG0U/h7R9f/DomKzPhSPvrk94c1htguC
 fIl9eAA==
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

On 2026-12-03 10:21 -0600, Andrew Davis wrote:
> On 11/27/26 1:25 PM, Lee Jones wrote:
> > ti_sci_scan_clocks_from_fw() calls devm_kmalloc_objs() without checking
> > for NULL before passing tmp_clks into memcpy(), and invokes memcpy()
> > with a NULL source pointer on the initial iteration when max_clks is
> > zero.
> > 
> > Return -ENOMEM if devm_kmalloc_objs() fails, and only copy and free the
> > previous array when max_clks is non-zero.
> > 
> > Fixes: 3c13933c6033 ("clk: keystone: sci-clk: add support for dynamically probing clocks")
> > Closes: https://sashiko.dev/#/bug/linux-4e2ecf16-17f1-4188-880c-c714a1bf588c
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Lee Jones <lee@kernel.org>
> > ---
> 
> LGTM,
> 
> Acked-by: Andrew Davis <afd@ti.com>
> 
> Side note though, this function `ti_sci_scan_clocks_from_fw()` is an unused
> legacy function that was kept around for possible debugging. Now that AI
> is finding bugs in it and causing churn, might be time to just delete the
> whole function..

Please submit this change. This is something we can't figure out without your
help. Thanks

-- 
Jerome

