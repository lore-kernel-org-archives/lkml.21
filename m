Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.207
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798108917;
	b=asAgCTcmvRer8fn9WoBdO46JHrx7MepuT9CHZjCYrqveVO5us3vLcjc3tBw5u46WY0Wk
	 uaMiYlCI96vxmdHFVAJJHBRK5erh8Mj9tRh5eClgT8eu9U6b8/2sChKsrhaySU6ANTgPH
	 n0vYXA5W81gNQqDgK87o3JgePQlUlBs8UHjz/vigjI87blPGDJD6iYXzW2g8IUAZyFUCU
	 v0KDfiElFaGSDvjjZcIAP1mohOCF5NAf7yYFXJkMvxtjVhugz5rz05XKPwshOO62DZ2Ka
	 AQY8D0eHSAnTwHyCvFIs2ugdA77TTjtW51UKngxhrEvP4gnJpdzLMORpwxlACRDm38w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798108917;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=+aWPo+mAuleTzFd/xRpm0c5pbVeZWOrf00hn3CtFSXA=;
	b=ZE7FgEQL5h8EghWuelLALzpfTE0cVA1mFhRWu5xud0OAQaoIFU7ETOkRW1L6RijrMbrv
	 UcyO1Zz0HG+zehGPTpfQ427hRSK/ZwWshfo5tMgg3C6KQf7DXv6RGYMFGv5BqwYf7t5lf
	 kg6lckXJ5nyb43dfquCfyH14zvbaLKMCl6fpbNAj6BSiNMF1IubMXy116pZnhB8GmJudG
	 baEpn+pC6RruqxjhdLkqilGJPtDmQQHTDgXjemwKPrqpvswXFQb3QmR/yI9m0roayJOm2
	 quv4GTdSUzfHWRPEgEHeC+/6i04LI8QffGOI4UYAEg/pRT5CWcvQ4jIvi2f/USDrT4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jF1tzbkP;
	arc=none smtp.remote-ip=91.218.175.207
Received: from out-207.mta0.migadu.com (out-207.mta0.migadu.com [91.218.175.207])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9536606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 10:41:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9536606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jF1tzbkP
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=tX6WoxELkiFKUvyHHA0R2qu3ZwOXlRzTwYc0tbuJMAY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798108914; v=1; x=1798713714;
 b=jF1tzbkPCcUZuAAggNduVDTa3GphYA0kCk5C6fNjbbzaheLGW5SsgyRHXAFoMzJeIcdRx9vC
 7rcyZB6Wj7mLPicLNk72Nxhw5OEbvKLueFcDpz5RdcHgx4aXhLORoH8OrTlPOaQtrKlCc6rPFKe
 qim5737E5rQaO0cFdBZjZNTY=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c54dc25677be66ed;
	Thu, 24 Dec 2026 10:41:53 +0000
X-Mizu-Trace-ID: c54dc25677be66ed
X-Migadu-Flow: FLOW_OUT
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
Subject: Re: [PATCH v4 2/2] iio: imu: Add driver for QST QMI8658C
From: Siratul Islam <siratul.islam@linux.dev>
To: Albert Wong <nanami@yosoro.hk>
Cc: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Siratul Islam <siratul.islam@linux.dev>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261223-qmi8658-v2-v4-2-906a33f141f3@yosoro.hk>
References: <20261223-qmi8658-v2-v4-0-906a33f141f3@yosoro.hk>
 <20261223-qmi8658-v2-v4-2-906a33f141f3@yosoro.hk>
Date: Thu, 24 Dec 2026 16:41:42 +0600
Message-Id: <179810890284.2769.16108000460076446546.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1798108907; l=562;
 i=siratul.islam@linux.dev; h=from:subject:message-id;
 bh=tX6WoxELkiFKUvyHHA0R2qu3ZwOXlRzTwYc0tbuJMAY=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAg+/WbDJbmZCHSQKMbMrWYNr61BdGVW
 3NQdfyhdtvQb5IAAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QBBR0GxewTu+/ovFWXWhkHnGV6hhUCd2alE8hnPowc09xMM9OEtm2UMSZGVjVF78kOMNCM2UQQO
 0ATUctO3/hgI=
X-Developer-Key: i=siratul.islam@linux.dev; a=openssh;
 fpr=SHA256:4URYBhQs9vb0OrhRK81uLHzlUhHomCc1AVj7iJwN1OE

On Wed, 23 Dec 2026 18:28:16 +0800, Albert Wong <nanami@yosoro.hk> wrote:
> Add an I2C IIO driver for the QST QMI8658C 6-axis IMU, supporting
> 3-axis accelerometer, 3-axis gyroscope, and die temperature reads along
> with scale, shared 6DOF ODR configuration, and mount-matrix.
> 
> This initial submission covers I2C direct-mode reads and keeps both
> sensors enabled while bound; hardware FIFO buffering and runtime PM are
> left for follow-up patches.
> 
> [...]

Reviewed-by: Siratul Islam <siratul.islam@linux.dev>

-- 
Best regards,
Sirat

