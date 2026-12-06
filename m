Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796573258;
	b=QLIF/XYQ2ZXWbxwh/vWQb936ooKXryzOdPHhnXx/2c++hYPWupdpAnA0+w0vX3qZXu4Y
	 D8njfrdyioeHs0PZHW380aKxcbnshxqX1ayL8Vi0zyTGNTzGmW2bKiOOKdNVlG4eQ9XRb
	 aEKSxyzLmOlIyAmF+OqYkitFDtkdLPo26RGGOeWDiP/c6akgDQhy9s0tLH+wnvfVxESeY
	 YMEaOwKtAc1Y3JOaEXWnz3YW4gR+y8VkYCagEfET3bbmO7SHKnH8lI4LQC+7CxVCKFWZZ
	 EsMrKFQrfnL6U7C5mjKedqH/1BTEPS0y9v9e2B5fu47HjB5IaxUWW3h3sEThnoAGfww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796573258;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=05RTy2jGWEDOc8T5CUnf9+I283lQKeV8h0K+Z+1Zcjk=;
	b=zDM8bkos52UMk47iFa9sckPVsbEAD7E9wW4e/AKb4nV71fVi+8OLco/MoyinOS5/i5fO
	 OWWZTodC3fGT19zKq+nb50nsTNrtGxoZn8N+LuyHN5Y9r9zBOFfwOZAOv3cCgt3De7+KW
	 VmnBJoAIZ4VDZDNKZ1L12ojM6612VH8OqLUntey2C6Bj3hO71H+WRLzmvUsMXOLqmWCjH
	 TdY9LKvmo9h1nEyLxJ6ONZuxMGIs6eOlkrSJ6nZMx1kUFkWSyVyFeZT7V6q/44gkkbAkg
	 GF3C1ZtBAiDcChjv1mTbhLsqx89aaMMZZE/cvHBepa9r6+sIAw16lVZJiTbmwvsjZFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xmjX9gDg;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A770606A335
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 16:07:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A770606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xmjX9gDg
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b546061d58so5817524c88.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 08:07:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796573257; x=1797178057; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=05RTy2jGWEDOc8T5CUnf9+I283lQKeV8h0K+Z+1Zcjk=;
        b=xmjX9gDg7d2Le7ChMdpSlCRyvdqVYQ5q0iT3VK+/T/mdIpjTJeifHl9Iobrlc7MnlU
         md9pvadfTqlqjQbmtfybJqI1VucihKl85AZJAgwUywk5JXJ9zX9GP98tvVYu1QykQIb+
         +0ea/RZ2meXdLncFRpJi0X/R+V9fYe8jggARSgv+gLCtLWyquQHfA3u1amp1GZt8P4ID
         3SHqY91HA21Zsb6bau2v+bAdwm+TXyaRkNgBAUi2a+8TUa8orMsAh9Aktpymx+AFBEBu
         URi9EfeymJynzi030koq2c3EI1pBGAxL/1k9t/zZNIkxZFZepzazOlxsSfJlArOZkXPy
         Ud1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796573257; x=1797178057;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=05RTy2jGWEDOc8T5CUnf9+I283lQKeV8h0K+Z+1Zcjk=;
        b=CwdJOmR3V033pmgWWTYFwu8kbn08oZ5floWlImIQGNkgKcazZYYlo0zanDNuvi06Na
         AZthE4UFDi4QJ48OEJXFbdmQv8Mmg6mtQxISKYHkCKnmQub79iFNCka2j2KvuclfkFZ6
         45+txz3NZVpUIowBGez3O4Nc1p3A8hliqzyb8HWbK6Ub4r6JkjpMO2V4WwHAcu8NsK1a
         DaAK/tOJV1z1/SjYHT0wjefciubB7nljIZV6GRGqjC5xZm6L4hFoqqoO6lNNdRhBqWOU
         pcTnkolmSlbR99UokI/IOcP0uRdd8uvpZkgWopq/o2FjdpNczm3XZR3AigpZeu1USZrL
         LrZg==
X-Forwarded-Encrypted: i=1; AL+hErGB7uohTATYLBstoK0Cq+qwKj/miGlEiKDOC5xLpQIcvq18+ph+CQ9IDqwdaW2/HRZW8FZuMQkmJGFTac8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8G41AcHucTr5JtIssPx8kSUwaHjCpJNJGqosN8eZBMaUqgsLK/
	hAotzJF0/alTvxOHxcueQalygUdPPu0EqhjcwSfAgfKr7MDWo8lSoE9Y
X-Gm-Gg: AZFdTZekmg1TV45VmRPUEP4NY9n/7+yAS7h4jKlFFxQxwOrbLA5yzNO+s3uH1YMvxoy
	C59iudSbg1oIs8/0OifYRaQVc/US3cIHJRDHwo+vnBfgsg05Vmmrtu/iqjKLoWZxB2+iWIO/5aM
	3RDa+3217Jmfxi2qIh1wF7DU5kcE9AkE+RuB2XlPslWJgDX7UyWzr155AZZps0Kepn/8dUDyQ0y
	VD8ge/w0prUDc+ZxT+DxWfysjPqIhA0ZZDFapKh9jpDwri6eaDWZ7iMMrCyEmil/Gilh7jzagov
	hCIv+YtpjXscvV0/6esJ+D3m2c6krfWEjf7eBUX1Pm4gyDiocQdxmk+0w9i8elZbs9/eV/8ndrP
	hYLFWPDgMV3i6FbZylQfdtIv1gxrLpUy4oWoOrYkQwL4wn232E0Lyb1OmTo+KPlnZKCRaPtIUc6
	dJ7/3++FyVbIY+IkLp9dgaXxEGRT6Dt+lKlgrDT2LflWy+9qV74AW52h7kRw9cVPOFWzt/nq9tp
	vaxbEC/Ywn/O3LO8y2i5+1b7S1TRZ/tTYZQFkDSm/n53R5OdoKuzkJCiQUsqVS8ukAgvxg1PFGP
	wflQZErCSXPnPB8EEKJVsRINfNWglt6RAK8LRFIa4BfA6qAa1rICppBqqJohpCL5kAHpZXVhZhv
	3wFwUzj0AxgRrFEbr+CkIaWkOqQFRVYU+1JzWNmfhKOLYqyjXN3yYwsfORol8sldvS1l59PkjPy
	0QHm9+6I89t6YyA1k6AE0KoxHDQMa5viw9chRomRlrYg==
X-Received: by 2002:a05:7022:b191:20b0:1b3:b8a2:825d with SMTP id a92af1059eb24-1b5d705bd90mr8362613c88.3.1796573257097;
        Sun, 06 Dec 2026 08:07:37 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d644109esm30491798c88.8.2026.12.06.08.07.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:07:36 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Gwendal Grignou <gwendal@chromium.org>,
	Stephen Boyd <swboyd@chromium.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 3/3] iio: proximity: sx9360: reject fractional event values
Date: Sun,  6 Dec 2026 21:37:18 +0530
Message-ID: <20261206160718.219937-4-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206160718.219937-1-kapoorarnav43@gmail.com>
References: <20261206160718.219937-1-kapoorarnav43@gmail.com>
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

sx9360_write_event_val() ignores val2. The threshold, period and hysteresis
are all integers and are read back as IIO_VAL_INT, but the core parses
writes as IIO_VAL_INT_PLUS_MICRO, so a write like 1.5 is silently stored
as 1 and -0.999999 is taken as 0.

Return -ERANGE when val2 is not zero.

Suggested-by: Jonathan Cameron <jic23@kernel.org>
Fixes: 1cdb4c47f7f5 ("iio:proximity:sx9360: Add sx9360 support")
Signed-off-by: Arnav Kapoor <kapoorarnav43@gmail.com>
---
 drivers/iio/proximity/sx9360.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/iio/proximity/sx9360.c b/drivers/iio/proximity/sx9360.c
index b50bdc293934..c2bbb9d0599d 100644
--- a/drivers/iio/proximity/sx9360.c
+++ b/drivers/iio/proximity/sx9360.c
@@ -599,6 +599,10 @@ static int sx9360_write_event_val(struct iio_dev *indio_dev,
 	if (chan->type != IIO_PROXIMITY)
 		return -EINVAL;
 
+	/* All event values are integers */
+	if (val2 != 0)
+		return -ERANGE;
+
 	switch (info) {
 	case IIO_EV_INFO_VALUE:
 		return sx9360_write_thresh(data, val);
-- 
2.53.0

