Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797020660;
	b=slx+HQrIJZWdu3xX1qQmpLfCERPZUI9Oh92jtdRlajvwVo8WNCMTkalGthV90DoGMg2y
	 AxcwTmguX37SBwFyBUWTC/nO0Sx3aZsFirYZRf81oFgolQNE4eBGnSVxZfIgt8NxVE1pq
	 wULJXXE/wYNcirHaYfob0yqTMOpdZNYl7NdEGXVQrohF4/PhN5BhFjbBzQ3sINFaxQT94
	 Yk98rIqWUKg2/WuxAcgQK5s+Gd08dT7x5R2hvm+153qpJ61uUM/8W99e36SLefx8UVmRR
	 K3OwFv8tdmNtp/btBD8DihczWyJill1HxDhQywzI6wm/9z6B8Pa0EjakOH+D67ornAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797020660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tHLM1WaqMNXn7oR2s4in1rOI85ddnnnB4gWYpev8asE=;
	b=ZBoOIlwKsEjEmYlZFXqFPfOy4W5Mi6LB/SnzgRHlmsEo4RIJBMAJoXyo+XQKV7zgt7Mv
	 Yh58g9GaKTuI70m++UiIOOEuk/+/0ejMgj4Jq9JTaotbnPmbfV4jsEgKkQ2YFdI2Gb8MW
	 UsNvmbzwKS2luzysd5D8lxRfmPT6Mwh9NPsIDazCcZBrAjXyUyhkBM/EIg09B0og1wn+2
	 Xn4yw2IcauOewoA+BT37prsF9q82YGbv032F5e7Gj9TMvcTPL+YvKrLPyu+eVlGRPJ0yh
	 yJvZ6wNIbQ/vXb0lYzBDn1RQwYgtIoUtpO9S2SPoHK4HuXoRvprXQrgRILBnZya75oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BQCn3bBt;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB67A606A334
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 20:24:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB67A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BQCn3bBt
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-386a2dc17adso146410eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:24:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797020659; x=1797625459; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tHLM1WaqMNXn7oR2s4in1rOI85ddnnnB4gWYpev8asE=;
        b=BQCn3bBtk+9kGH4zWNKEE+anEEyNkHma7ZaSu1V7ZSAxPn/JYVdyrL+12WhZTxJkj9
         7KDT/6/oAffxYCNY7o0rZmrlsmXpxVq+EjR+14ykhcNKLRRRNIv+EKDBUfwxyVFKyT2b
         RobUci7iKhKEr3Rn/4aK56rFvxNaMSFG5mpbNY7KL3pt0m2uIqVU5aVJcVzCTPGw+Mpk
         LhMCkHDYgmvkBEwS3uyV/HmvEC2NGVYG4PhjL+0QsQ4rGG1CWvEZDoKpti0n7UXXQwDV
         HIhK5yOliLpuimz7ekr3tZvF8EbuZGhK86BP56bJ9Git1LUMws4vcpDC0oMQrCWL4Wo6
         bLfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797020659; x=1797625459;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tHLM1WaqMNXn7oR2s4in1rOI85ddnnnB4gWYpev8asE=;
        b=22EbYd0rw3xRdp0UhpH3b5lzJ7ih5qTw4w40D1LAQaZfBlo8R8hCclQlqMQsf2ei3N
         gg0p9dxzF6snReOqL7G8cm7ASPacpCsmHfBlmK3DzGTLXnChDhxL/YkHIBq9YKGZxQhY
         vODnCVrOqHX4FLhQ2LrL4aYjBaUTY1xxTmVHWv+YMquq9AsJodjTeEA1wL2oWmCV7BBH
         8gkEW2vCQyoCIaCoVVzMDgXNOXOYfQlEhqJqee0aPvP7EJwA3L/NEeB4GheHXmqFIu+J
         z9yCd6zBJMxYov+OaRsVq+aC+/O8JmOQghgN0D4SdWr0FG6h7ac8E1lwBuH6Pm/fyAIj
         VEqA==
X-Forwarded-Encrypted: i=1; AL+hErH6xrDaRk8ngh9bRxCgywRAV4mm5OI3QCH336FeVLbQeSYoEiDcXaRJnPlvY6ymSsqog18E7ZeWAFKIdIA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFY56lRnpKJaV49dVBZ6f8xDVD8g7Wh8IAqgfRcuQL9MVELwFnJ
	kfcl7j8lctxgMr1BSK7VFlYmJX1EJoYkAEdqapjbftZ+A65FUOiP3OdI
X-Gm-Gg: AZFdTZdCapWlB/pP4084zghYKNav4jqVeBUd+5MCjlq/XTKW0uGi927xquctWKbNQ5N
	B5SYelf8L1g+wbubrKBXcU4yXNkVOWsA+oKnu8yN6E4GLZ6zE21s345+npjLFHw/FV0jVhXEURR
	QT0dMWlcqhrcOXPReYmfdW2Wf+jaTX72enq1xcUApbnXxDt5dBeS1s7l33VShO/o4HZUVO4pjOa
	JFn65MqsK39380gQr8FWdF3SPTz4cSUQHQ51Sua+L8e0CSURlWHm2E47gGAnrZtpkNkHEV/A+xc
	q9M9/7ntmLLJydRcFA8UlKRWz4vFTDhimJoUEl4XxQfAkrsWrEFxmKW3JGgJU015RdEXxy0EObw
	taQLkbozJfnVx3zCMeOsKWApnX42eX83bQS2ijxIjEpqXLw4d47hi2ONeQ54dhTsiGvvIJHH+Ew
	82jkJrzOCxvPkZISZabzXrqrltpx/04wej1iLrwDc/hgCmGzV7TC7fpm83CF7EGNP1OmID1ZsR+
	M6SFRug6qz1v1D/C9U3rMUw12dtGSh8g5MRPGAKdj8hQsxliu/AV7lwhN/DIONkyN1emHmUDE0d
	PQTWJ8YBR/lcIfYRLXdO0BB2/waJfmwUg+MLjOAJsknbMc5gzMzf3LOuGY1JC2JwS0V4z6+G8KR
	Tdye0USxI2aMDAFpq/jFbEw7429C4vSgNYv+dyiFecHSVuZZB/VIYpfn94tPhAPmlw8nhSeKUXs
	YfuaXpL0IXZg==
X-Received: by 2002:a05:693c:8804:20b0:386:a698:6755 with SMTP id 5a478bee46e88-389f455a065mr160116eec.0.1797020658641;
        Fri, 11 Dec 2026 12:24:18 -0800 (PST)
Received: from localhost.localdomain ([2409:40c4:5c:8fde:4ca4:e194:67b3:5556])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f39137a0sm678826eec.11.2026.12.11.12.24.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 12:24:18 -0800 (PST)
From: Ayush Kumar <ayushkumar2.0ds@gmail.com>
To: jic23@kernel.org
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ayush Kumar <ayushkumar2.0ds@gmail.com>
Subject: [PATCH 2/2] iio: temperature: tmp007: fix out-of-bounds read of sampling_frequency
Date: Sat, 12 Dec 2026 01:53:27 +0530
Message-ID: <20261211202328.70660-2-ayushkumar2.0ds@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261211202328.70660-1-ayushkumar2.0ds@gmail.com>
References: <20261211202328.70660-1-ayushkumar2.0ds@gmail.com>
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

tmp007_read_raw() takes the conversion-rate field (bits 11:9 of the
configuration register, which probe reads from the chip) and uses it to
index tmp007_avgs[], a table of five rows. The field is three bits wide,
so a chip that holds 5, 6 or 7 there sends a read of sampling_frequency
past the end of the table, and sysfs reports whatever follows it.

Return -EINVAL for a rate the table does not describe.

Found by running the driver against random register contents with
UBSAN enabled.

Tested on Linux 6.8 with a simulated chip, with and without the fix: the
file now fails with -EINVAL and UBSAN stays quiet. Not tested on hardware.

The patch was written with the help of an AI coding assistant (Claude),
which also found the bug with a test harness that runs the driver's
own source against simulated chips.

Fixes: 948b707df8d2 ("iio:temperature: Add support for TI TMP007 sensor")
Signed-off-by: Ayush Kumar <ayushkumar2.0ds@gmail.com>
---
 drivers/iio/temperature/tmp007.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/iio/temperature/tmp007.c b/drivers/iio/temperature/tmp007.c
index 4e743424f..32a399875 100644
--- a/drivers/iio/temperature/tmp007.c
+++ b/drivers/iio/temperature/tmp007.c
@@ -133,6 +133,8 @@ static int tmp007_read_raw(struct iio_dev *indio_dev,
 	case IIO_CHAN_INFO_SAMP_FREQ:
 		conv_rate = (data->config & TMP007_CONFIG_CR_MASK)
 				>> TMP007_CONFIG_CR_SHIFT;
+		if (conv_rate >= ARRAY_SIZE(tmp007_avgs))
+			return -EINVAL;
 		*val = tmp007_avgs[conv_rate][0];
 		*val2 = tmp007_avgs[conv_rate][1];
 
-- 
2.55.0

