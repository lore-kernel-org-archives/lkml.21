Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050871;
	b=bsvuV4nnE4c9ISlt9pW7i4G36PJyddmF1lacN7axtn6wjnG/VB16evBkMCxY+7ggS/aN
	 Hfnj7LBt9blUZedzpAmoH0QujRq6JqoXZfHfI9noitH9S7hT08OgON7Uv2GOX81yw3KzA
	 tZ57qxR9JMK3Jzy6+GwgO3k76di9J1HcYLs3kH9oaAcctuDa64VaktDwMqRkyokT+jkkU
	 AI7ZRHuz1Dqd64bVOaDVOISHE034cuaMvM3BPBhqMjyJutoIPMuqDPE2Ql841o9ZdQKUF
	 5qJQlfPBdWr6XhH9WMBN68IgkWIsQe5VZE0ReB2ooum8RurQtfW8uY5/ZnmU1H6LtwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PKB5r+dbfoH47bELWTMEQjG6dWfT8vWPov3A5ngDYDU=;
	b=V3WNigzoujqCZhRNxC5L0mQZ25olImc0BRKaWhsGtKe/M+E6l0qJlQ7KivaO6CNoz4H9
	 zYT0hnBi3gJNw6Gc05qKqaPVSO2IQFsZ+JxYW1Q5Vr/uX0tK8BOoAiUZtMo4ofH6ho+V/
	 N6Ec/ZEor1SAzM5H2+cVL6143bvQuT9CQWSLnucbNPPf15X18ETQGiy0jNEJAom8ZcDy0
	 Ot5uWlBNktk7X4IYZtLPkAYwJAgdU4RnBHDm9ukpo9VAcY7MNL7LjiJTxrF23xVR7d7Ew
	 lxnix748NSCjhYGWagaIV5MHYpYzN6ZxE0HWw0k3drTxH3ABAAJ4cld4speOi6Xrf9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=whnwScII;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75F99606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 15:01:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75F99606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=whnwScII
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b546061d58so4266685c88.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:01:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796050871; x=1796655671; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PKB5r+dbfoH47bELWTMEQjG6dWfT8vWPov3A5ngDYDU=;
        b=whnwScIIvfAdG0JZK8mmMyOiJnZzdabZMElvflf+m3jxhDeqY1ukkJ+nOkSvPtGzjh
         +atCpvKlaGUtS5cvCjhf7GAE5N7KEQURe7p1NYH3NPBjDFpOinGGso19gn7GsDdobD7L
         ueXm4WTtEYZ6CBXyj/msXEFYZLl6jtwTXM59cxolkhixg/5vUvGS+y+SmuTTrscFKtWJ
         PHHbPIjTNTjKCe/j/6q78OiuXfyf6hterzVqLvpDohQy5qY2PVpzPs50gpmIyeXs7lhN
         ORP5WJ06WvnHSjbMS/wywQ/f9e/ll6zh9xYTXD+yxaHLYRkfR/Hhxk8G58ok7TJFKelU
         r8KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796050871; x=1796655671;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PKB5r+dbfoH47bELWTMEQjG6dWfT8vWPov3A5ngDYDU=;
        b=wl1TOjI2BGBoPnGa6KjLrCYNpr4uLbRharJBHtu0WkrvVNIUnWpG1V0K+idfDwt8mu
         J7b5xwhJxdW98Fv2EsmKBwwSwcRyDVyIkoy6g+kDiB3/EhBSq4KUh36xvQjjJYb4qcm9
         xsarZmAelx/f98c7iR4Fb1h2sjcd3rVehHos9zojBPXZVWVrdMOK8Z9McIw8ZjUDJrKb
         9arI0Epbv0gWYbe8wmo9BY5/OqxUFoml2DSx1F+p/WvYCsHlEMYkXf8rv2FnR9xOVNcG
         JAcWwrKIm5lUOBjBQ+WDpFqtudjKt89eqvvaRfkmlGPPqUigx26NQHaOFCisEpIv4KbD
         yRkg==
X-Forwarded-Encrypted: i=1; AL+hErH8APVkCFiBd6zxnOUonu+GlXCmfDG0ZQC1gFfs204p5O+SYEaDMcTKJRkbjLZGqXhTNaeFrbeL4B+RBAE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8BO+O8Xr1k8PP0VGYc+dgDyCEko5Z5yMwAwCORSDWI7kln8h1M
	I6eMaN9wFRu/TJXLu4bjaK670SvD1BfZMka0HU5S5LQsLMbsGLMfostB
X-Gm-Gg: AZFdTZdWSZx3+OXadoMjpaSaQ9u9WrLWIGTnDrD+Cxzs/ROnjvLg8oiu4ZA4LivXREo
	okT+0e7ZpoCPNGXhUO3h1aYm6X9jcCfUAxB99bOiocHixJxX1GvEsWJK07QcMv9nm+wZMN92nnL
	YfJPBVsbHIGNC0xg5v/9Qcq8F+n25+HNEGKHM1RmL+Ea+ixeUaq4M25cC0U6kAKw7WZRLk5bsHP
	ordIUNw+ANFVgxdkqKBrUQYTnwjDQll0Do5mfIOGZkaxMp24BbDj6OQGwhGL/rYYEb9gUlb3LkN
	y84nJ+tLBxWNXSljhTKEmtnUzc5JDy9cIMCVBMSJWXe4qjJJoZ7c25nTgydU7Chz97Yrg2eO0bV
	aoU3u6EDHYvHRsK7rjFyvUd/bebS7hRbJ98Jc0amY/NFfL3mSVsrFGpfgJJlf5Lk4XgCOW9ZOz2
	jOmRxii4/ppXYJZwB/hXKzVrG9zex2e0tI4NqRDgxt8UlHGCYJnJ+0mltdXzeuUxKZ2+L+iZifv
	cqWXXULNv5oUyajW00trU9P6K3DoSQgc46sTXMDuT5AKlCHVgulO7kYEL/TCHfV/ZQa1+wmuVsQ
	ylK4K5gwwU6M8LTDURLm01QcHA+cvLpzzd37TxB04nZ11b4IhMxn0vJPj7TgwYU4euqEpO4g/bn
	9UjCmx93d6NTD/Y/J3ZTjPmwzxNNFPWP9cAyI1x0cNch3exUFvknZI3Dh4mxoe14ir4fXK+Xfbi
	oXfvkgIBy7FIOhfxbgv1/jUmllsgMVBkdBeInm2DpjROtOxb22WMzfhT7k5eNLZQI=
X-Received: by 2002:a05:701b:428a:20b0:1b5:1a0d:b544 with SMTP id a92af1059eb24-1b5568a145bmr35400189c88.7.1796050869739;
        Mon, 30 Nov 2026 07:01:09 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55684c85fsm119381397c88.14.2026.11.30.07.01.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:01:09 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	linux-iio@vger.kernel.org,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Michal Simek <michal.simek@amd.com>,
	Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>,
	Prasanna Kumar T S M <ptsm@linux.microsoft.com>,
	linux-kernel@vger.kernel.org,
	git@amd.com,
	amitrkcian2002@gmail.com
Subject: Re: [PATCH v2 2/3] iio: adc: versal-sysmon: validate temperature hysteresis
Date: Mon, 30 Nov 2026 20:30:59 +0530
Message-ID: <20261130150059.168916-1-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130101937.1022383-3-amit.kumar-mahapatra@amd.com>
References: <20261130101937.1022383-1-amit.kumar-mahapatra@amd.com> <20261130101937.1022383-3-amit.kumar-mahapatra@amd.com>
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

On Mon, Nov 30, 2026 at 03:49:36PM +0530, Amit Kumar Mahapatra wrote:
> The hysteresis written through sysfs is only checked for being negative.
> A large value makes upper_mc - hysteresis in sysmon_update_temp_lower()
> overflow before it is clamped.

Reviewed-by: Arnav Kapoor <kapoorarnav43@gmail.com>

Not for this series: write_event_value() ignores val2, so with the
default IIO_VAL_INT_PLUS_MICRO format a hysteresis of -0.5 is accepted
as 0. Might be worth a separate follow-up rejecting val2 != 0, as
Jonathan suggested for sx9324 [1].

[1] https://lore.kernel.org/linux-iio/20261130003945.0afa767e@jic23-hlaptop/
