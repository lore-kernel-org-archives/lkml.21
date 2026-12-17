Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797498177;
	b=4m+8jUcyyAsGfUiV1L8ebc4KoU9idFv+zmaLFUdsQFr5Wz5Q+nhsWd81jAIs/6pgG9km
	 rGJd6AFDglRPRqhYdDe672zrkWIxlDrJH61cUpH46ugu98qw5Stktx0UwlRj0EBPq9e0J
	 00qFMfAPbiIFYYuA1TUsCWLKy4/QhExtenwxZ6IRoXJWoFojSRAgPLP5dmB1kiBDMcKev
	 ZeNgCpM6vefC9Q1MsotpjiTtdWOvm1U4hkatdGFk+mFIMNFRymebZQQ4Rneb+qUiM7ygq
	 Bf7X6luxUsR+fOfh4FJ0gDTtaSWPru5j5eyzpPGWjLkwllH2lvoZmxqv9FFhOYMl87A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498177;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ytKiR5QkUoGeOqVOhH8FlCSveiY4E27jGeSFY4E9qTs=;
	b=ZYiPFy4W/F8W+cf6WIE9esQsqKeFoOS/As3YhCaPYEVHZxriunHqixypfWmPB1oXzcEU
	 RnTR7k/9IvbRp3H6tCklnVBcQNSfZFlp2pTuCRo45IQj3tA/x6KmgoysLS3xz37Em5u90
	 GcZQx44SfVLRxinKl7JMyIwdigctRP6KDrASeUZuI4q7jjvUWcjQG2CpxW8MFI5jD9Ce5
	 EtHnQbjwX3PiKYNR6jhhh/YSvcdoIo/7aZAOJ3IM5TD49InAiwe/EEIdrQNTZ/SFZoTRE
	 LX+MaCDgn7dQIFnnN/APfS6ooEFz91bBuWnqONIEMvK+XPtnUbxBhKLV8ad078hAlMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ftxy+Unu;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 810BC606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:02:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 810BC606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ftxy+Unu
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ec69f21c42so161204f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:02:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797498176; x=1798102976; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ytKiR5QkUoGeOqVOhH8FlCSveiY4E27jGeSFY4E9qTs=;
        b=ftxy+UnuSIRWWH4QPd9jS8diGqNdJ08bUbN/FxzN8rtqvGeg416MTOUjL3sIpLxqok
         DBFlgoU8w2XeICd25GS8Acy7MtIm3Col4Wkz93Pu0k3BBNCqRvLMGSSRgODn5zF3sbmk
         OPlqAsv/XPGttXSNZSO+SqRr0UR/+Gz34lRJbmvrdtnusbuKSjZbg98vtucA8Z0Ib4Uu
         OwVxneTgoFVISoNYrmWbJ9B/FzWgY1PYwmYaeMp+1bETUzgwuHpVbepDfRN1ZK9qNeAt
         17091oWpVH2ySR+QYFpZaIu4DhroWhw5rtNSOwHi0oHUXTMUy4nMSeXAA3+dn7kpDDbh
         mQGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797498176; x=1798102976;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ytKiR5QkUoGeOqVOhH8FlCSveiY4E27jGeSFY4E9qTs=;
        b=D4FVGGuveyhQGioP0juNT2DoArEE+w8PbSFif4AJ98Lu+QqQRaFU4VrA2JyFUpFYJX
         RVvwS1/ByhE7jXBiMr1m7HUbpu0DsYp13XDXFF0EdYMpmmHmG/QWYm6mkRZrXGhUgb2O
         hSXn0jUDG3yEVQcmxwl7EZm/3if5rQwxVAb6/gGv8WvT1S8INgEVmNF7t3kUjLZ2U2ab
         a+JCKpk2lJUDt5wa+3OUo0T/7MTR+o8Bu/t2uENme1W5uEjFKHV7IlDQm1Xj6iuCXuii
         rbXr17ReQP/Mc4M1WDsSjII8sjIAjCPVBPt8KM4Csm0zqtKdbe5uqwbyFKHBmWsWxvK0
         rP1g==
X-Forwarded-Encrypted: i=1; AL+hErGHaJ6JJ1dmVhiDKqMnDxO0GgsNfrT5qUHSrYgmMNr6ESC7UXQZ7C0+fG0pcc6RbVsSAjpWmM4uyukzWEE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDmztJyJTrzFsowwXDa9EEkf+GU1KHk2BGBKgi1ArZaaA7wGz2
	Ro2y3K8fYUjwcGIcozb27a1b4rBZibznkQeaDNx6i6SKvV/cJQ8RCJYe
X-Gm-Gg: AZFdTZfoLuw+aQ+I+XxdJqZjSo/Ni4Q70s0cJ8tenXsqeMGWnMD6ZfQ5IlZdzMPlmxm
	Xxpl99mf20N9unkhoeMizFCSMlBBPAV+2A3BndbvxkDaK/kXWpvxhk3HSbBhzZR1JIA9BqRQGhR
	Z6uaPEk1GHIKcKnXXqVqGx6LXTAZvm+Hw/e/Q5j7DNJ3Ce6WGo5fnK1oC2DczrP2yn8ylWwqOqc
	0F2WtDakp1pGGGJq09cjDvGnZY7pa3VWK+fuIDwnR0jFmsYDPMr7KriSXYxacyNQn1F0pktJEsw
	eesB9aPipnyJprW17SUmmKdoHGWlUGMMDb/5RZ5Z/4qBwBfzRXbSLtvtfbOu3WNTMEAhfEnXZtA
	/CUl6t6E8csU5V4CunNu1L8YoQnV0j+9UFjGk9h+sYGXLfKTLlYuFvKoxlw81aFW5uSkMwJu149
	7NFm4YLCcwpzaV/GOvigrXlc6KyABXx9dpQleYavFIxZyugSVFxACzuJ8ru/mwSupwNoee6DZTy
	U/hacKhMugnbxRhnUz6rv49UjPZjr6OG+LGcJQD2kjOSqG4CLlnVeFcaqeFUwEouzdSmQUVNfKc
	RWxYS9zQHuEJR2+1TYPcogSmdum9bgfDpCKAl7+GTID55REecyZQqDLmHCIC3fM=
X-Received: by 2002:a05:6000:1a8c:b0:48b:9d2:1a6a with SMTP id ffacd0b85a97d-4ec1af37f29mr1875198f8f.1.1797498175251;
        Thu, 17 Dec 2026 01:02:55 -0800 (PST)
Received: from shan-YTG-XXX.. ([64.118.158.203])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm11167958f8f.58.2026.12.17.01.02.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:02:54 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: bigeasy@linutronix.de
Cc: ulfh@kernel.org,
	martin.blumenstingl@googlemail.com,
	linux-mmc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	neil.armstrong@linaro.org,
	khilman@baylibre.com,
	jbrunet@baylibre.com,
	yinxin_1989@aliyun.com,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: Re: [PATCH v3] mmc: meson-mx-sdhc: Move IRQ handling to threaded handler
Date: Thu, 17 Dec 2026 17:02:45 +0800
Message-ID: <20261217090245.408911-1-shanshanzhang711@gmail.com>
In-Reply-To: <20261216140334.5Buc99Uy@linutronix.de>
References: <20261216094840.149097-1-shanshanzhang711@gmail.com> <20261216140334.5Buc99Uy@linutronix.de>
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

Hi Sebastian,

On Wed, Dec 16, 2026 at 03:03:34PM +0100, Sebastian Andrzej Siewior wrote:
> Where on earth is this coming from?

Sorry, I got this wrong in v3. I checked setup_irq_thread() again.
It uses kthread_create() to create a dedicated IRQ thread. I was
wrong to call it a kworker.

> No. Provide only a threaded handler.

Yes. In v4 the driver only provides a threaded handler and passes
NULL as the primary handler.

> This makes me wonder if you wrote the commit description or your static
> analyser. Because I would have put this part a little shorter into the
> changelog.

Sorry for the confusion. The static checker found the regmap access.
I mixed up the changes from v2 with the changes against the upstream
driver. I moved the note about use_raw_spinlock to the changelog.

> why not keep the cmd init?

There was no need to move it. I kept the original initialization
and left the NULL check after the interrupt status check.

> could the handler be moved one line up? From here it does not look like
> you would a 80char barrier

Yes. I kept the original name meson_mx_sdhc_irq(), so it fits on
the first line.

Thanks for the review. I will send v4 shortly.

Best regards,
ShanShanZhang
