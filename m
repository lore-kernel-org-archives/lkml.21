Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798672820;
	b=D+PCfmKBhhRg2xQ3wc6iwUEMATIej65syQZWwwl0MX7k7QITn8czWxY2uFKfXiAs8eZ2
	 Y9zS0YtIiafstIbv7uh8fpjyc1Jrd1Wy6UtT+p/FoR/asHlFik/fjH/flo4RrF/xI7zRs
	 qdHafM+p/w7Y7824qWXPc/JQGvfPyCKk919hZrxljv3G721XmxYHIhvWLlzn7IC1HfYbc
	 w/74oPSLjIUnqOT6Iah8NH7BPcUzFTGvsS+BbzSBqrJ1iZ2PHX8pv+wPYk2UBT6bWU7ZV
	 1Rixymf7Fs11tFx+iM4pMIvU/SXZATyewaTul0LcpzT71i+z50BfkUrjPq+bjM/aD6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798672820;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:From:To:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:Cc;
	bh=xzZBWL0sL1qJmv02criNZeQBExfJputKBuD92D8yVms=;
	b=mNtrWhXKVS6FearN6M6JS/YBidUFKx3sMu8tXPknFwh5cTejxTRMZN/g+ZE0YfKBQczI
	 ec78Pf3/NGcUV7596QWjiF/w5nH9vdHZx7kMKOuvyx1sRvqwevanyIAlHB8wtByw6FEzn
	 mIPIog2L15Bm3oXo7wQ6u7n9K7VCDq+JM+yaFx8fBRciTWRk8XXBEe4J7DloSJHmkVdPj
	 NGn22xSgdc4Nt/+QxaWmGaL4d4occDzGJtPJt/kCfdtZ6jKn3xdIdrT6su6WNp08VSqan
	 ABgKOe87ZoAyQoC/zUWLLxRdE9oWrmMBb0oRQd2vMUYcC/rsYZHe1ZJvIaxNh6GoKwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wTi+t1jk;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1084C606A683
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 23:20:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1084C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wTi+t1jk
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdbc3dd062so53017825e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 15:20:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798672818; x=1799277618; darn=vger.kernel.org;
        h=cc:subject:content-transfer-encoding:content-type:mime-version:date
         :to:from:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xzZBWL0sL1qJmv02criNZeQBExfJputKBuD92D8yVms=;
        b=wTi+t1jkJu20FZ3pkL6R9UCjTlbmSSFq8hSGHwoZLJSIacQmHkeiGzlS3VaE1PKnAv
         q+vYMObYkfooc5nFxgsRADj/BMNkZL+2eRpnN7C7vP0U4Yp3orHZN/HxWG/W8Hqp8/cn
         2iV9hZm8VowTKr+xRWws5hE7rHMwVeQRy6Ss43iWPkU1yHK/MbwzHxstZfFVIqpK+lzn
         fLucgpzi1xBVduLVMPxcVYzz53uvqvDoYsGiWx4EIPPtOnX7BLOE94okDi6M0QWS7AH7
         BpDLcwZHwobSLWXGSSiQWSiHQW5IIJTNYzDc3MG1degtOAeIURkD5J43OSE35a6FooZY
         j5Ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798672818; x=1799277618;
        h=cc:subject:content-transfer-encoding:content-type:mime-version:date
         :to:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xzZBWL0sL1qJmv02criNZeQBExfJputKBuD92D8yVms=;
        b=KkP8kc4OedjUSM6ZMi9iqx+XKlv1C4MEsBl5nt3YzoK9tT1hEuP2obBxjbB/OLeRs4
         aa8bUDGvSO1LEIE+r6NX8ZG0AjbJ+VilXuAQhNtvrGSbGTZrwbdH26/A65/E7xH/HJ5D
         LdBysF4RHrzXLcDufo7cXCGiZwplRCwSPRQJI6bChUTlCTs/ny/ryiEu5LIOx6q1zibd
         hWmqri3LMSRbRrmTW4h4oV/St47t2Up50osUSS0nWtJaICeu89lA+pQ8+zSWQBnCaJqV
         eIFrRw4GqIe5TWO60zbPGeTn7czu98vKN35nf+gKHTcqRY4UE7znSdROUbfhQOeiii7M
         0Y1w==
X-Forwarded-Encrypted: i=1; AL+hErG4xGmNQpWFJq5Ei7K8W0Q6VFZcyTF83iNXvWep2nZc+8wHpKP2AGe3uFNw3It+Iu9EQauKtIPzixQCK4Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uHo/yrEstI9g6sC+SZIgFcrtsU22qOhqWelFvUWpJe4smgzHAa8
	uaxi5FhUMrNhTfshk3g1iJ3CuUMcEsJ41mGdr4U61XKC0l+mf3EqZPQ7
X-Gm-Gg: AZFdTZcfAxRrxqXfpal2iP28yLMz08tVRAq1S3rnmENLDfCwf9Leeo1LCYy/63m88rA
	3Ga3Dd3tBWmgcUJtl0zlqEU7DOLNRCYIcwz3uj/R7ucjXnZE+Zpetucweckfsb5dL9u+kn+DYYC
	nzfXw4Uw1J2IQ2ldZkG1tHCIx9Tp/nVVWKDM0G9IFXEpk8JayBVHYFkx4l0HRN410RvXyqFhENB
	hhy2RWAhPxBo2f0dDsO2rxWsG7alZc9k6Kc3iWhLDnxwI3OzhcSaSxiPVQr4SaGINbFOOjk+LqX
	ckeqXi26c8glQM8fvG9/VJlW3No/uYPLh1/HEAhsvkaW7/zlBQT3XdWe3knHtC2uzo2upgvsH/k
	9vhuZhtkh/twBAGGJSdvW5P3THgJHl2/wfGtCP633Ez5FvKDZ8/nOpBNcEkPStBzNuS4qS+2Tif
	KLZZV22auEaIitqIx8x0o/3Xh1w2/A4QScWCblBNwOvUv3/vVng15I/r1/hIAnq3xf4TVXQ81ZB
	JFjAWlz/XJIaihPIJKWSqtDpIMMOCNp75kZPrF5SvDwZJ0FAYpkAXErMTMABJNaY29/bn06dDeX
	/N7IK8RkRplw3KcLox6Kh4l1eZJTB9Ovh1L8hs9EDz3TspPJ
X-Received: by 2002:a05:600c:8b17:b0:4bd:b6f7:7adb with SMTP id 5b1f17b1804b1-4bdcf8d9d75mr470967085e9.26.1798672818315;
        Wed, 30 Dec 2026 15:20:18 -0800 (PST)
Received: from letter ([2a02:2f09:3912:2d00:dec6:f0fc:757:72ea])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4fe89esm838132585e9.15.2026.12.30.15.20.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 15:20:18 -0800 (PST)
Message-ID: <6b3591b2.c69518e2.328d78.0faa@mx.google.com>
From: Rio <caffeinelobby@gmail.com>
To: linux-pm@vger.kernel.org
Date: Thu, 31 Dec 2026 01:20:17 +0200
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Subject: [PATCH] cpufreq: intel_pstate: Reach the top P-state of chips without turbo
Cc: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>, Len Brown <lenb@kernel.org>, linux-kernel@vger.kernel.org

An i3-4030U runs at 1800 MHz at most with intel_pstate, though its
ACPI _PSS table lists 1900 MHz (control 0x1300) as the highest state.

Its turbo activation ratio is one below the ratio of the TDP, because
asking for the latter means turbo on chips that have it. This one has no
turbo, but core_get_max_pstate() still takes the activation ratio for
its maximum. The driver then shows a turbo range of one step (turbo_pct
is 9), and doesn't allow it, as no_turbo is 1.

Use the ratio of the TDP if turbo is disabled, as on HWP platforms.

On the i3-4030U, cpuinfo_max_freq is now 1900000 instead of 1800000, and
each core runs at 1895.6 MHz under load instead of 1795.7 MHz.

Fixes: 6a35fc2d6c22 ("cpufreq: intel_pstate: get P1 from TAR when available")
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Rio Abaco <caffeinelobby@gmail.com>
---
 drivers/cpufreq/intel_pstate.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/cpufreq/intel_pstate.c b/drivers/cpufreq/intel_pstate.c
index 05c0ba06e..ee75dd7db 100644
--- a/drivers/cpufreq/intel_pstate.c
+++ b/drivers/cpufreq/intel_pstate.c
@@ -2204,8 +2204,11 @@ static int core_get_max_pstate(int cpu)
 	if (tdp_ratio <= 0)
 		return max_pstate;
 
-	if (hwp_active) {
-		/* Turbo activation ratio is not used on HWP platforms */
+	if (hwp_active || turbo_is_disabled()) {
+		/*
+		 * Turbo activation ratio is not used on HWP platforms, and
+		 * where there is no turbo the ratio of the TDP is the top
+		 */
 		return tdp_ratio;
 	}
 
