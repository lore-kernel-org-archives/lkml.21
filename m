Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980865;
	b=OyNw325Mnawcb+MYgfOcFeqRxAQY2Fu7v1UtOq9S8+zX6nT8Zo1ODrWm8qAktUdjIZbU
	 NcF88vJzPJ7XQa9ktAiRwolnUSbwvzs5wsayJtx3fkYZr391JI/EY/5XpsfwJd/YZ28te
	 ND4iXnBFWuQh/3S3xlwhUM7tb4xvPH4D8lRdTMJpJyHv1Zn7H22JfZUhPn7JvMtAF2B7r
	 7P7FpIhq+LYrqEGQ3xnjd/AqYQds/oSjHVCzUdNO/YpvuhBUZVLoK/nOPA6SV4/AU/zSk
	 hXzJR0+P2ud+OWRlWp/CDXCoiMfgShEI852QKZK7aCz8U3fpwc8oGVIwpedKP4VeXvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980865;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LS/aIIob6h2AmPD6AvSoH3SDA3X2QIGe9YVJhX4F1+c=;
	b=ky8fZs8gUvOp6/9fQnWSk2s+9QYpqxh4VsliHPEcGgTVc/NbFCb1g5ZCDEgb8foYYMVZ
	 o2XLDa+zdUhGW9bNO11AEKlzONXeSSzBHy35TQakhjQArtvuh1NBxa5YkgeCior8rVIFy
	 xSWmPtOSJL8AE6779CT9N1+Hp4WT5nREAd8zP3IDDLqaxUDvi0Pknecb6Zjzc8we8x5nx
	 O8KyWjuckTF1p7LqXpBhcFWMtjFOf8SS0ekOJozm/zf+xQPtdOhgnWXQD1DXF3CPyPt8U
	 h6vAuqnSJkyjujzCLJdTeGlTfYIPCggN/lg3h8d5g/lRDjoN+TjGsQYxtNYFAeOXiTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Re62uiLb;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72619606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:21:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72619606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Re62uiLb
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc1b81f073so242175e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:21:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796980864; x=1797585664; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LS/aIIob6h2AmPD6AvSoH3SDA3X2QIGe9YVJhX4F1+c=;
        b=Re62uiLbauXNjI/oRAGkE9KrD5byGQ28P1P8ZUE7/GUz3fpcQzKAogctH2Z9iuAh0R
         6qv/KfACig1cQr45x/cm3BSoX5ytP3PJLguS32qiBZ5J2+7zatIdyZ2vYOXQKC6Rrdvo
         VFwtPej/R4CQXLY+6JTA7Y1nrE8hYIrj4W4kW1/DVUft0CFuZ7dh5obtumA0Xcuq6hKH
         yM/lydH7uXZzyKTLPn6y7QYvj7WxesWfRpetHI6l9Gp3l5MkoNLXS4uQFHITZihr/JvN
         Xhi9BtWnmMFyIXxscLBYF3ctyADaBs7IjBjKoU4KJ5gWbj2KN29O2EGIwMpEpDmC1Qhc
         YFyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980864; x=1797585664;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LS/aIIob6h2AmPD6AvSoH3SDA3X2QIGe9YVJhX4F1+c=;
        b=EwNKMDU++PZviuQsgxFa6wlYB7nq4pN38VguN3lC2B5ZgjQMHyZnvZZP8F2/psTC0U
         xMNAy/1PfhQM5Uj1nj38TWDAcN7Ah9Zd07Xe101BjjQj02NTGuCvZ2ydkKUQO6XxoZDj
         vknE2sp/9RP0mSL6dH2Eo6VLh76OpXgJ2GNdXFRge3+oafDBJz5jOqX+28cQB4jlsV8p
         fgQygtiCMjht6GwFAfMEDz0ULg9JBQOezdfOp+0MCbV7JpmO+KoPWJA4B9O/3jgZF6kh
         qjLLKHnoF5Bl70IGdeRIR1MfRSzXpxz32fLOSy0dvBYl2A2q2rmy7uZN6KyY3ZzXpQO7
         9PtA==
X-Forwarded-Encrypted: i=1; AL+hErF93lUF3VCaU/1c7v+6Z5iM1rDwqa8wuif7m3GVZhhlUDNUO9XsuG4RKv/mB9GG0ahlrFfbgcaPSdxG63Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z9DSR6/j+HsRARzPX9dyz276EX9eRbw8GUVRJvVxSbSvEEJAztg
	S268DMbkcOZxD0uwSXbxWb0ohWmAAYnMkJg9sQkDBx1oysgNw6i1/0Ek
X-Gm-Gg: AZFdTZc9TSEQsNnwwqBSGn8iXcRKQzPNqdurABSsf++SEvj9CJSaJi5D5k5IbnRZiTn
	pNEiIM9vyrxMd6rVaaQ/MOnb5ThC0CCx2znuczeiFY5Up3HBRpkxT8Z/WGjFUzjE+1m6RF9I9xN
	FEGiR7DMKEwejROI1qDSJvn3pxIW7VtkdgOGJfXDPxomulSI+EZMBYeSl08sTAqK1V6FzteZNbR
	uyz9A10r1t+o0CCKStiTNmZKza8t02wQyNlCWNYP/0T/qJv7/cCe9Q1GVBSDN5Fpc/25JVV3j7q
	0nwK/MDMYFKWkNZ5qID1f6ygmdyGZIeZADxkwX+ggZhGiPBhlta947g3WDUCxW5W4t08aKiWoHb
	QJ1GdS5G58omrTCcCNoLe8N9xque76fNQ+KRz4wuGa7M65KY/3uATCQr11GVw6CvXB2HcM9zdGx
	sBs5+JfExZXszrzhT5KPGcpl32FXe/jI2EjieLUlscbbvSxsfEIXAA+5xTINjO1lsiFrYNPCN0/
	nHJj+VXK1cB0cU1cb7gJk/vBvw/vMz897rCrAo58Vg+SVaY1gaSieK0L4BWF2rWnqNFfUGk2mL/
	DYTIIt3O5nRiuph3ibMqC8KeBYcodaqRv4PNdjnyLieiu+tVFbo4Grm7nyRzURl8HKs7gsFrRfZ
	7f+JYlcm01KwnBCgDivdN24oB3iIYg9J59Vo4AXJ7qj7GbECTlBdWvrpMlTnOwi7JEMCGXIxOnL
	IWt0OPVWuSUmU=
X-Received: by 2002:a7b:c001:0:b0:4bb:b884:7ec6 with SMTP id 5b1f17b1804b1-4bc2e51d8camr7700915e9.0.1796980863810;
        Fri, 11 Dec 2026 01:21:03 -0800 (PST)
Received: from esteban.lan ([2001:861:8c93:c8c0:2cc8:b7b3:c821:c746])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a774a88sm39583165e9.5.2026.12.11.01.21.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:21:03 -0800 (PST)
From: Antoine Pichot <antoine.pichot@gmail.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: linux-media@vger.kernel.org,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans de Goede <hansg@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Daniel Scally <dan.scally@ideasonboard.com>,
	Daniel Scally <djrscally@gmail.com>,
	dmanresa@gmail.com,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/9] media: i2c: ov7251: fixes and infrared strobe for Surface Book 2
Date: Fri, 11 Dec 2026 18:21:01 +0900
Message-ID: <20261211092101.525651-1-antoine.pichot@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261113024059.1087031-1-antoine.pichot@gmail.com>
References: <20261113024059.1087031-1-antoine.pichot@gmail.com>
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

Hi Sakari,

Since v3, Firas Sharary (Surface Pro 7+), Tony Garcia (Surface Pro 7)
and Robert Ijtsma (Surface Pro X) have sent Tested-by tags. A Surface
Pro 7 owner also reported on GitHub that its IR sensor needs the same
rotation quirk as patch 9 (SKU Surface_Pro_7_1866).

Could you please let me know whether you'd like a v4 with these, or
prefer to review v3 as it is?

Kind regards,
Antoine
