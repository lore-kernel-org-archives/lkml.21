Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797231664;
	b=x2wswFIZHTskOxtPDv8/h8wZ0s/hKYmzZitTK5qDjjkDkxz6ljrbsbgrpg0YOR4l9i0B
	 6mresWNIqw7YUDFdo5P0X3SwNoJXv5PYuKlEhLOHo6jGC1vXlZRTflhda9qI/mo2zwDaT
	 iTkOu0HI2If1yVmsRAH7Fnxh2kdS9z1wrSjhlGErBR2WQDUzWbgCZ6L8+lcFR1LsvUOrn
	 5PK7yyNDm/+nQcilV1IAqghSjph1koOQH1AmdG5BTGwmsmdKL1Wzmn3da/8xLgiAi4I7b
	 t2M3QJcf0GLGkYXv5tBPE9bWGz+fX8zEawZ9Rglo3GUgB3ueLk2hzem95JVUrVbFNwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797231664;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=GlGxXiF83bmaSCm7MJmrBKUaxLZwsFvlVtvRebEq7jg=;
	b=fqPNARqq/D9iulbV0zni5K4IXRw9rwZELjcPsjDXY0gv74qXWldMsI8KgN2pf3NWvHCP
	 ovgAmVcaCVoiH1m0MCMy8xpW2NpZjg/sLOwSsqUoRRqcb0PkGxh/n+g2qjapOQQmpOu1P
	 bgCB+CDAiKCJXbB+5OibBLfXjfqJyR8fmDVq4Zt0yvHXUBfmpM9MvLbBHC46qf1NGsKo2
	 8TWN3m7Ziwv9jynDO3tWKDsVZYz+6QuVehuyQ0nWUXo+pehrDzqXpx7R/W/4/llzgap42
	 U62Jct/xfqUnZVSJQ2UAb/QGO14upQ8y9E5uM0lFvjRFBR5JXpZ9wfklLSYv4I0/yJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z491H25F;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04D98606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:01:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04D98606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z491H25F
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so24813185e9.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 23:01:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797231662; x=1797836462; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GlGxXiF83bmaSCm7MJmrBKUaxLZwsFvlVtvRebEq7jg=;
        b=z491H25FXcsI1tdtFfc3gw9+HIPyBZc41rrT6PzgaT7xfSyWSfXKBRHnsPlhTFVA7m
         RnznxuTlqQ11FUTXkmoCbqS2pPZL66F/wMGimUR+hHjqcAR0uqQEK6YfVp9qR9iUHGh+
         QKQcc2FO85D9xI4FnW7DeF+DP4RK3mEvlIrpCutw4+sOqA+cr+Di6rqnJQqpk6+0AebY
         cB3F9WTTY4sI9URkqGfxA9Y7PfW57Ja6PcVW5g45FR6AQzxBfIERiMfSW84gog3TDu/w
         p5zm1ovAxZ/GuV9BWF+oNnCb9z1NSewg5jMnkKrkyN4xixMwfSFn7bUGZ58Qh2BPgmaD
         e61A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797231662; x=1797836462;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GlGxXiF83bmaSCm7MJmrBKUaxLZwsFvlVtvRebEq7jg=;
        b=lB9xXrILkUXQLCf3eC6BD0At+yKoI+fvaI6oOJtfzxQ0xv6ntwHrCMCRs4JMXN7tZ/
         lNVg5qt6K5wK82C8bG7IA3nl7rPMO7m0zbUDf+sMaXvBLrZGcA+X6BR600d8qm5Z1OFq
         GziajmcI7DKOARY//RZmd0LbgI51bilboVeLl3g6PHuVTElWX1fcos1xSZm30ifEvDK+
         J05g6zpNyMctHrKERnIs84bEX+4Hod5I4K+rYewi5CqKkWHHvx9PthAkbsNLOSCe7IKI
         DZR5vCQiMMimOWVo/hzoE1pQevFNDXoexklqpkZhwvnXVodCdSjaWBX4R2/SljXclkoV
         qgFw==
X-Forwarded-Encrypted: i=1; AL+hErHMWi9vHf0FUwdJPExQ2LVj8sCPnbtTAXAQruIum5zBX7sN+1a4s6NHMB6Zp5ztsxwHH7+eyKO3leVus28=@vger.kernel.org
X-Gm-Message-State: APuU4Z+0z8drR8+H76R5u/ZAooQccRcnudEpAPJdEfq8kr5Q6t0ab9cR
	uK2XnojZsfrfDbG9CiG1+xMtxwJIKKHtv+R9iGoFrT84TsODZnOePmUx
X-Gm-Gg: AZFdTZcHwlQnNCSYXuYN+gqm3a3S9wefX06HQ9wez6aqG6tTI5j3R0xa0EUBW5yOWe0
	OwCtJByWTdt62vaNjagOz0XXn2qKoLBng0/2hBxbtheIjmjqdYi/BM/eCiMOo5qb+y3BLhq+Ewb
	Yed4zMd6nZpcN9xsTJVq0ilRSBCrM11FW/VvND4dKhiFfy+o5xX0nD7nS9gMcot5vwah4NqErzc
	RGZvASrRZLgPhkiFBQLBxQtcTAviWSwENq23usdfRecPrnUrhjGheYRhhu8MH1vaJwplIImI4tR
	7chPdEmZ/RZCZjO9t/lg9eLAS7gLeFtLudonsbUkNDNN7ZdEzREyjix+oe2tRwPSe7J5/owdfP1
	oToM3W3qg2Uc0jWszAdboGlyKpqcMMMPkNTCobr/znlK5PFcIyy35k+mdkqdR6vHmDN7B9N1NbT
	CTOUzctj72ADROMTpBkG0iRQ8O3frwjLTk5edglSsK8RbX4w3w25qX1ukKuaVxTlDDv/RrWniQG
	2UYyUr0UsGvR46CbwY+mf22LmU9OpaYXdfoOsZGitJpV/0musS3XiY6aUdEBgFtDbOvjgOzlq9Y
	PA5l2kaeeqA83YQBuvQwvokgT+i9gvnBKitVvf7ZgWmygybL6XWWLVuNVOboNLDa4Q==
X-Received: by 2002:a05:600c:3f0c:b0:4bc:2433:5213 with SMTP id 5b1f17b1804b1-4bc36784daamr99464705e9.0.1797231662177;
        Sun, 13 Dec 2026 23:01:02 -0800 (PST)
Received: from localhost.localdomain ([130.61.107.245])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a3f92aasm245685605e9.2.2026.12.13.23.01.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:01:01 -0800 (PST)
From: =?UTF-8?q?Adil=20H=C3=BCsrev=20Tepe?= <tadilhusrev@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: =?UTF-8?q?Adil=20H=C3=BCsrev=20Tepe?= <tadilhusrev@gmail.com>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	phone-devel@vger.kernel.org,
	crofts@kernel.org
Subject: Re: [PATCH v4 2/2] iio: proximity: add Imagis ISG5320A SAR sensor driver
Date: Mon, 14 Dec 2026 10:00:59 +0300
Message-ID: <20261214070059.1261562-1-tadilhusrev@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261213233226.61bf353d@jic23-hlaptop>
References: <20261213233226.61bf353d@jic23-hlaptop>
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

On Sun, 13 Dec 2026 23:32:26 +0000
Jonathan Cameron <jic23@kernel.org> wrote:

> The comment about still open rather suggests that we aren't
> really ready to move on to v5. We are at point in the cycle where
> nothing new is going upstream anyway until 7.6 and merge window for
> that is about 3 months away. So plenty of time to discuss any feedback
> before moving on.

Fair, and understood. I jumped the gun. I'll hold the next respin until
the open points are actually resolved rather than carrying them forward
as TODOs in the cover letter.

> I think that was a reference to stuff that sashiko tends to focus
> on where it points out a sequence leaves us out of sync or similar.

Understood. I'll let those error paths just propagate the regmap error
and rely on the reset + initialize + mode_normal bring-up to resync,
rather than adding compensating code to paper over a transient bus
failure.

> What's the purpose of having the marking? These flows are not complex
> so it seems unlikely we are going to get obscure bugs slipping in. For
> me that means the lockdep markings bring limited extra value.

Agreed. I'll drop the lockdep_assert_held() checks in
isg5320a_read_sample() and isg5320a_read_irq_status(); the locking in
those two callers is local and obvious.

> Given you plan to make that change I'd have much preferred you did
> so before sending a new version out.

Noted, and sorry for the churn. For v6, events_on()/events_off() will
take a single manual pm_runtime_resume_and_get() /
pm_runtime_put_autosuspend() reference (dropping the
PM_RUNTIME_ACQUIRE_AUTOSUSPEND() + pm_runtime_get_noresume() pair), with
manual unlock on the error paths. That also lets me enable/disable the
host IRQ together with the events (IRQF_NO_AUTOEN), which cleans up a
couple of the Sashiko points at the same time.

Thanks,
Adil
