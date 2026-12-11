Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005077;
	b=dJEgvYaeAGCKtEJrbKwR0s05kTu8GFd3Ln/siJCDtrGnLP0aAAtq3N/TiLR5X/f0Hsek
	 UaTOgWvuhNnxNggNF9oZLjUEDUu+y9soF/UtoypIcaM8DPouwDe9EqLai0Si/N3oKLHbH
	 jpp9+AZ0nWaPMySAtB2iBrcNzYrR4jSn+6bUefbr8Q3qzIKplaW1vFvifMwTMWaeaBMSy
	 nEkt+QpQmfLJuhm9TClWs0yGcTtyCOFliihqM3TVS12ZuHpp/UarLJSJJxQsJ7QL7p4nS
	 QntUzvPebdNOdrZkYnEPKpf6knfHDLFQqu3DOmlFnl7fqYLC7lNxa/JTI7kboEsRQZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005077;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HnCbo4frm2YO4S98JsRjhHwg5xvlwKeh/UaURqll708=;
	b=xZMabLJ9VvbAhhs3NLHqCmNrs80h1W/RMPpZLySoTlWz4HIsHb243Tj5x0KDFOeJALAm
	 XzNOHqNh79voxM5S/n9rV3z/lIIwAYK4DFflY3dSAtu4o9EmwJGH8wORK+ytwmcBZvTqY
	 KzcRDRqp4m1+A/zNegbkRbNtQ3qMyNqENZMsrhmD/iccxqPo4NZ9nDd+5wAZFP0xKAC3y
	 pd3nqRc4eyLXo8K03JmHeNHQbbn/xbX4/qj/YCCZ51xJt6iNq78nl/NEo1ACFMT1C9i3s
	 wzZFOMK0iTkPfakbVP01nJhaSwRNB9Ohe8ayZe+yY0AWjvXK8+bVvezat8asxRAXwIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="lRXD/ZKS";
	arc=none smtp.remote-ip=209.85.160.50
Received: from mail-oa1-f50.google.com (mail-oa1-f50.google.com [209.85.160.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7014606A329
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:04:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7014606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lRXD/ZKS
Received: by mail-oa1-f50.google.com with SMTP id 586e51a60fabf-48ed0b68895so593528fac.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:04:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005075; x=1797609875; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HnCbo4frm2YO4S98JsRjhHwg5xvlwKeh/UaURqll708=;
        b=lRXD/ZKSBSNDqwby0AI0VopYJVsUrXaOnXl1d4ZCoJXgNG8szUUAX5fLNin/QPI4jg
         R0N62lwr+h8Ui+aYHSd9/CPDzuMC6a/pY2/IinmRhZV0d5oQcfouMiZB7D2r84u72B8C
         V3dYbM0tUdVtAdyXc1/uMWPt5kk/eE1v2XL630Kzc7MCOnDWn/AADYke0/cMHPfeYVUc
         3Z2RyINyTKtBVaY7p9SuFU32LlqGW652b4Rlkx+sYG3XQwSd4NwHh0S3hETBPKyWBdwE
         cXNvG/JcVxyyGGDc5Q72ec5y1R2zVY3fxXpYvycuQCqt5+6jr1m5n+Hh+g/H3SXL+x4t
         Zc1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005075; x=1797609875;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HnCbo4frm2YO4S98JsRjhHwg5xvlwKeh/UaURqll708=;
        b=T7APpqNEQjIlzRjBVSSISxD+CXllIB8ZKOCZSEotFmYSGj3gNOH0o+K7U5XjH9hQvg
         tgFP106ePR6/Lwxh69s5R7ZWukhIlUXJW7Z0Rzj9RCUPCFyi6tA/Yl+0eLciDtQ9AJ4a
         54vdOgL8AQk1rPlSLe+e2fp3Zw4jE63TLH33m2ZX5fcWYQpKT/t7PhqVOqfpSKfcB/uI
         VeYYwleumFmftsb9BhvwhiC6KbX+gillWNqvRq4Ifp45V9CkbjeT5jYIFNd7bTebpAQt
         bXOSKUthZsPul/FoNuNyRAm7Gh84uatAFwFP7q7oWtGdBH4B/3Ssi83PmBsbMBp8MXwN
         sjNA==
X-Forwarded-Encrypted: i=1; AL+hErGgw1+KGO5Zly5/Z4zfsfoXixk009/FOacwXt1NAu6ZLstmbhEVVsuHmikupHIwX/aG2J+jEbEt6ZAGp1Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHaHJS74/AhnRCicQj/Y7e0/wI43uGHfj/SCkcbsGKr/Cv9V9c
	wwNbyy2CKOTm5cDwz5HYVoOeMQnngzUq4TtcfaKfbYDEYpTp5vTOET8j9GFW3A==
X-Gm-Gg: AZFdTZfGM/DrrmVOPUlUq9LezH3wpyiVppeX4Tj9ez9xy/3//TgVoch1+z/U01NkABr
	Sg+AtoBjVg7YhrKJLzhZKry/eEmYgGwrUd7OA0lhhYOLQGd1rEjIB80WAt/j+FEBW2YoyHZzOn+
	JMeJU03iClxPcZvp8uRIoCY75Yi2Ibl94svZ6jEtq6CJ4uZZrrjw9RBScwRhyPDz2PM9wB5Y9km
	afZrBDkQ4MQDOCKgS9crKkmRz+xnET/NUp/U6GUkIvgeXCzCXez0pKXdQH2JUkqx9/zfhr5KLwT
	/ymF3qiZ6EQYpJsKo1/jGXd8S9gW3GR9et8fQXQyAT3FKjHVTtDJDU4O2+dRfajcf4NpNcWeNmj
	5qkWri1PRxBeVWUsaDUTS+xdlwpp9kl8PcGCMTGyh24B8O546e8C5q+Eqbw8WnFxOrEADoH7Ezp
	brfsyDtfkymns4EGNQnTk7eDOwkweCzLWcqmfRVsswPE0WhbxYQRTZLjkHGJlvfPL+oyUJF6wyC
	2AzvvPysvZmQWnmEjA5ov32jwuezQWxs47JaxpOmoLuWaq+eEzRzn8iYKpZ/4NUzW1OzDFJQjHa
	+xeeWZua38ruAQOw+plM+RqTpeCfeuuFVXGHtLdkHf2oiM3bRV1mFkKHvd6i4b9YvaVsNmkMfAb
	Nu9a+cME88pV8uDv+OjjYt/IvsYMneeLM8QapbT5fBPm5kowaOi+r+wPh2hzPDy62u1pGFRUP4u
	8cpNzS
X-Received: by 2002:a05:6871:8a6:b0:439:a524:a29d with SMTP id 586e51a60fabf-4fabe463663mr2602317fac.1.1797005075489;
        Fri, 11 Dec 2026 08:04:35 -0800 (PST)
Received: from localhost.localdomain ([68.38.193.185])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4fad331c452sm2183446fac.0.2026.12.11.08.04.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 08:04:34 -0800 (PST)
From: Chinmay Singhania <chinmay.singhania@gmail.com>
To: Oliver Neukum <oneukum@suse.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3] USB: cdc-acm: do not delay TTY write wakeups behind RX error cooldown
Date: Fri, 11 Dec 2026 11:04:32 -0500
Message-Id: <20261211160432.89872-1-chinmay.singhania@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <dc60ce79-976f-49f7-8e96-288df8296b27@suse.com>
References: <20261210164524.16269-1-chinmay.singhania@gmail.com> <dc60ce79-976f-49f7-8e96-288df8296b27@suse.com>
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

Hi Oliver,

Thanks for the review.  Holding the PM reference was for correctness
rather than efficiency (from a Sashiko report on v2 [1] you were not
Cc'd on):

1. With autosuspend_delay_ms == 0, returning -EBUSY alone wedges runtime
   PM: rpm_suspend() sees pm_runtime_autosuspend_expiration() == 0 and
   cancels retries, and without a held reference nothing re-idles the
   device once the wakeup worker runs.  Holding the reference also keeps
   acm->control RPM_ACTIVE across S3 (otherwise acm_write_done() puts
   no_callbacks acm->control straight into RPM_SUSPENDED, allowing
   direct_complete to leave runtime PM disabled and fail woken
   line-discipline writes with -EACCES -- which also affects leaving
   wakeup_work uncancelled across suspend).

2. Checking test_bit(EVENT_TTY_WAKEUP, &acm->flags) in acm_suspend()
   mirrors acm->transmitting for the window between autosuspend_check()
   and acm_suspend().  Because RPM_REQ_RESUME is already queued on
   acm->control in that race, removing that check from acm_suspend() and
   relying solely on the PM reference works too.

Would you prefer a v4 that drops the EVENT_TTY_WAKEUP check from
acm_suspend(), or keeping v3 as-is?

[1] https://lore.kernel.org/r/20261210154209.78149-1-chinmay.singhania@gmail.com

Regards,
Chinmay
