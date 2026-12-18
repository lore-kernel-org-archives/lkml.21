Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593521;
	b=vtODpFTzKrozt/ZU9u08obgXvNgHsMNJ0L+bH3o1U8Q75FOKGIRlqJBwvqiDWALv485T
	 GhgQ5egSUZ7V0YrPT+7yKGJQhywUOEWfDWTBDYLGIKw9tmlarEzxZAN8QPh78J7Q0n/7b
	 udU9jqljB+R0Nddb2cL7pksXOBU7CtW4YNwuQFCJtYX0VABKdtpkSZLuZKXZ9zs5zlKYW
	 ePDxoecveaFr6TtgRk51uLaW8oQ1cvI79ght8FtfWcqLqWN8mWbJlwh72A2U+aopOv1Id
	 1J0rYQM/Mr/0mP/cz5UQj439RlN/UlEP78e8Wajq7Q7NBAyf3NvDS/Isn9DGOm1YDCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593521;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=WaBG0ue8o1VoOsPCbKizpZzh6UIPAZnsh+it1xIUo4U=;
	b=YHUr3A6LGcFPSty0Ow6Ao7FrHqAZ0KxaQwSxNaZQgma/pcmr0OOgMgRY1HFGfcIX1wqR
	 hFBw2uLO4RLH1mcYe9ws9b7v7cUaYfi428fardIWhv8ME3P07tbOB+dkQpgnn/RWpdBo7
	 kLaBjOqFzADaZQqVtWZC87go/av4gJObyumDckWn//I+tc+/V4lcSNHTl7uJwkCO0J3S7
	 W9+JsS7t//9GNr/Pt+tQ9VvINm/YWQke60lTC9YccTtDeSlusI8IonPZ0mejMXVJPMrvA
	 qBYY5sZXPlsvAhoM0TgBqa7ZZcF/Gk5mZyK7IFATLKInvYCB4ZkX1J2Zv2OeCa3RUHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xNmPDQst;
	arc=none smtp.remote-ip=91.218.175.19
Received: from mta0.migadu.com (out-19.mta0.migadu.com [91.218.175.19])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3B74606A681
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:32:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3B74606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xNmPDQst
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=7iRZebmBOeON6pMq6Kmpnu6rIFfaA+opr18r4o0+TGQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797593518; v=1; x=1798198318;
 b=xNmPDQst2XO9JYKySiPKrKGfzaOMzHLzCEIsDrmFdJz75NcIG0M4vH9puDRf7P67Xk6gbYhw
 4eS44Vd334UNdiOkY6RZQXwYS57HZ1WxYwTW/4NITPWd2PIPjXaPCTXlml2yIXNgvAHCsuiVgIH
 G/VgBg6Y13YusP9bqohQ7LLs=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c4567c1de11f956e;
	Fri, 18 Dec 2026 11:31:58 +0000
X-Mizu-Trace-ID: c4567c1de11f956e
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
Subject: Re: [PATCH v2 0/2] iio: accel: Add Bosch BMA530 and BMA580 support
From: Siratul Islam <siratul.islam@linux.dev>
To: Haipeng Lin <jimmie.lin@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, linux-iio@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261214-b4-bma530-v2-0-b309a8948973@gmail.com>
References: <20261214-b4-bma530-v2-0-b309a8948973@gmail.com>
Date: Fri, 18 Dec 2026 17:31:48 +0600
Message-Id: <179759350857.19068.15295058434488870589.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1797593515; l=1355;
 i=siratul.islam@linux.dev; h=from:subject:message-id;
 bh=7iRZebmBOeON6pMq6Kmpnu6rIFfaA+opr18r4o0+TGQ=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAg+/WbDJbmZCHSQKMbMrWYNr61BdGVW
 3NQdfyhdtvQb5IAAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QMEEX+vbOGA/6GjwOFSSCpJMbGdQwPcOcMHBjybs7gFInc5mC4trFt29MFMuxL1NgXE/epJ4Us3
 qJ5v4BeVhqQg=
X-Developer-Key: i=siratul.islam@linux.dev; a=openssh;
 fpr=SHA256:4URYBhQs9vb0OrhRK81uLHzlUhHomCc1AVj7iJwN1OE

> Add a devicetree binding and an I2C IIO driver for Bosch BMA530/BMA580
> accelerometer. The driver currently supports acceleration, temperature,
> a mount matrix, and selectable range and output data rate via direct
> reads.
> 
> I considered implementing BMA5 in one of the other existing drivers but
> none of them seemed a good fit. BMA400 samples are 12-bit and the data
> and configuration registers differ (BMA5 samples are 16-bit).
> BMA5 also suspends through a separate command register.
> 
> BMA088's accelerometer is closest but the data, configuration, and
> power registers are also at different addresses (0x12, 0x40, 0x7c/0x7d).
> 
> Folding BMA5 into one of the existing drivers would need separate read,
> configuration, and power paths, which wouldn't share much with the
> existing code.
> 
> Feature tested on a Motorola Moto Pad 2026 (XT2575) with BMA530 via
> iio-sensor-proxy and screen rotation.
> 
> LLM was used to draft the initial version of the driver which was later
> cross-checked against datasheets, and for testing on-device.
You sent v2 too fast. Generally for a big change, or a new driver like
yours, you should wait about an week before sending a new version. That
way more reviewers get the time to look at your code and (hopefully)
provide reviews.
> 
...

-- 
Best regards,
Sirat

