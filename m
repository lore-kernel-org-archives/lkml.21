Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798012233;
	b=Jy1Rr+56DbBUvA4VKnWKI1G8YThC7GswElavqOpd21pfhZVw/VOP8eCry7xb/uTpxqe6
	 I9MFzwg6o1CFMguZkewhqdstFdqdqVpNMqkFwUUh48jheNxx0eTNZzlqMTg+WgUgz8Fci
	 8R7iF+9Ssx8K7xUCFDRDo5+pgD+tCcA77Mxeq5/2Q/FZ/176vQXAM45LlqNfAgtaBg8f+
	 T6sCofNL4DFAPBCG80qEdHB0TynWWvDUrywVQKKgogHZjgUqTcOgB3xVBK8flN7vOX/Vt
	 UBmytDNNszTxOYpD5wLWwJ+7BT+QdEBFh6C5JK0VvMG68V4BhZemdZXYJSmb3nhytPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012233;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Subject:From:To:Cc:
	 Date:Message-ID;
	bh=tGpShVTcmdRGzj3EAov5E1akWUg06oxl8tWDV6B7OU8=;
	b=z8ctYKDZZLh48RZGmKcb+UiVbUIOb40YdTF/IyfET/2QiN1MNzW8jo7nRw7zaxIqW+7d
	 wz+JQ9Sq/pqzCzRpa+Eb5R2xC/cXTt9FTLLC6jdv1d4WLA3cXL6kI4WEGChrnBW5MnBBo
	 V3g20ouEuw8ZKJ9qbuBYkZ8xxuCfDSiP9BT7+eVpQjUq2wjE8vJ6TzJRuSlkCi635vCn8
	 lt7QC8CrPa4Q2/InxsETId7qVzCUayU5OPeTaE7cNeZP0rBcLSqvn8Bo6aU/lhOXdpffi
	 Ku5sukVcIaprLLGsL5kUhZXSiS7idmp2yXuk8DksDtF/qYS7LQG9uRIMu/RSCE0o03Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rI6PW+MU;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35FB2606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 07:50:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35FB2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rI6PW+MU
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3bb73409ab1so1094226a91.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 23:50:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798012233; x=1798617033; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tGpShVTcmdRGzj3EAov5E1akWUg06oxl8tWDV6B7OU8=;
        b=rI6PW+MUDbx04kL7DUlenQCObZF3B7OTGHV43plhOSaI4uBI7GyaYYrh1kLHl/ON9m
         2dNBu83aUlYN2HJrQbRieNt8dFCiAcyqde3Xtf/EtVQn1UF8jg2AFwTsu27Pro2XuLq/
         qNfOJe3sAKYT8hbxlh65IZoOlJKZugezmgWPh7km5HnpbCP8/wwtxrMf4kcTPRZQ41y0
         nzxJMCA6yOc5QnTCTYttTUsCIEGYeG3lxPzqGDICo/adzxrfzx4KyQ+gacTFaxyulj/n
         nPSAK29K7ewNtptKO4pHJDvkH6MuHxout5QRkecdVb2L0tiqFNg/RZxdv/ht08VpuoBT
         g4rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798012233; x=1798617033;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tGpShVTcmdRGzj3EAov5E1akWUg06oxl8tWDV6B7OU8=;
        b=RBXbkxhSl85JfVgQNMYFESBNRjLPuQupmHjSHqwnJOPhZFyoM9ScBcpyX66GC6evls
         dj41opORUaqwe/b08LmihvaEO4uBGzIXndJyzru1tXYzfnMPOkr01ZnYC9SZp9xF29y8
         7O+HkZRR228/aoFxDfAVutOhUaoijyiTpuSmz5gtNrxDOeWg9xTl6YDQwGX5IpaBsDvJ
         Fq0XFW6kanHysCAKnz40y45O5mKlm6eTbRUozeY4+o/xzQNX11W4VEbEd+VRCh1xfQM1
         UEUlAGOkMq05qRw3bUQxmNETZuX9RHgWYNLgo17aGoprbI4buOd5LWgJ/bx2vYj7e65+
         qFJw==
X-Gm-Message-State: AB4q+uEkJNuy6Ah+q6nOV5oN8fqaftVs833UDvfXmARMrISosbxdiYRR
	tXVgj1KBKXVW933spC7VYHGuKzWOWLV16AQMrvO+C2iHNBnjy0hD3aGW
X-Gm-Gg: AZFdTZcm1SHiPP187tFwF6VP7jzX1380Qvg9Yb2fA1VfXtJ4wbT4LVfslRTGM1an78i
	t1lAl6cPUNaKuBa1959FfgWh09XVBe+rh9Xbx3URvjxx8yPRwLCBFpJh1yzHmCncr3hOceUZKIj
	p0+v5z/Hs5edk1hKpdXVunniustYGsYStN9yl5QoHq/5MRzckVWXMRqqgN4w34ykizoQuJ9fz+z
	Y+gsXDQ9A1nI3LfXYSIpzf3B2qwivNq56hrdhc3YMirj+vCeBrrzavePKoIX37VVwkDPhNGWCbS
	D7YOBg1cEqMtIctXauRK0MSJwC6wrIg5Ftz2qe+68YZjybb3X1HmOWuC2M0j+lN3RSVFMCHa67Q
	hN6Z2vg5b93w4IQ4Xyl8rBEUTP/xvl7CyxQWCvsD5LvvVr8DH70CHd8DYa/tOGNIJpmNzFfyWI0
	WlcYQU2oZFfsscRwzhJlf3+NkC1xHCSpZ+azacr1ebhuvaljshKexFRM44partnKCvl9NS0aTHq
	xrNFT/ciJPLqsNXFF6P69LfbtJw00Bf+JCtJAcyX6xcteIEU+/kI3jh1GskHgi6FOgl6ED6R5Jq
	/KRMnSvmSJAtcb/FZwQ/FqydJ7PhRe7xUFUA8Q77863tsN6zyM5ceSAwN518PQ==
X-Received: by 2002:a17:90b:4a47:b0:3bb:f479:e26c with SMTP id 98e67ed59e1d1-3bbf479e358mr215996a91.61.1798012232296;
        Tue, 22 Dec 2026 23:50:32 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b372sm10134604b3a.13.2026.12.22.23.50.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:50:31 -0800 (PST)
Subject: [PATCH net] net: dsa: sja1105: unregister the PTP clock if the PTP
 reset fails
From: Alex Guo <alexguo1023@gmail.com>
To: Vladimir Oltean <olteanv@gmail.com>, Andrew Lunn <andrew@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: linux-kernel@vger.kernel.org, netdev@vger.kernel.org
Date: Wed, 23 Dec 2026 07:50:25 +0000
Message-ID: <179801222589.3130495.14977763803577291865@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

sja1105_ptp_clock_register() registers the PHC with ptp_clock_register()
and then returns the result of sja1105_ptp_reset(), which writes to the
switch over SPI and can fail. In that case the clock stays registered, but
sja1105_setup() treats the failure as 'not registered' and unwinds from
out_flower_teardown, skipping sja1105_ptp_clock_unregister().

The PHC and its aux worker are then left live while the driver's private
data is torn down, and the ptp_clock object is leaked.

Unregister the clock in sja1105_ptp_clock_register() when
sja1105_ptp_reset() fails. sja1105_ptp_clock_unregister() is a no-op once
ptp_data->clock is NULL, so the later unwind remains safe.

Fixes: bb77f36ac21d ("net: dsa: sja1105: Add support for the PTP clock")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Evidence that the bug can trigger:
    sja1105_setup() -> sja1105_ptp_clock_register() (sja1105_main.c:3062) -> ptp_clock_register() at sja1105_ptp.c:908 succeeds, then sja1105_ptp_reset() -> sja1105_ptp_commit() SPI write fails; sja1105_setup() jumps to out_flower_teardown (main.c:3066), which skips out_ptp_clock_unregister (main.c:3109).
    
    Similar fixes:
    - dc596e3fe63f net: dsa: sja1105: call dsa_unregister_switch when allocating memory fails (error-unwind fix in the same driver)
    - 022522aca430 net: dsa: sja1105: reorganize probe, remove, setup and teardown ordering (defines the unwind order used in sja1105_setup())
    
    Not done: no reproducer; not run on hardware.

    Build: Compile-tested with x86_64 allmodconfig: drivers/net/dsa/sja1105/sja1105_ptp.c.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime.

 drivers/net/dsa/sja1105/sja1105_ptp.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/net/dsa/sja1105/sja1105_ptp.c b/drivers/net/dsa/sja1105/sja1105_ptp.c
index 350f958dcb2a..9c8b68fbbc4d 100644
--- a/drivers/net/dsa/sja1105/sja1105_ptp.c
+++ b/drivers/net/dsa/sja1105/sja1105_ptp.c
@@ -879,6 +879,7 @@ int sja1105_ptp_clock_register(struct dsa_switch *ds)
 {
 	struct sja1105_private *priv = ds->priv;
 	struct sja1105_ptp_data *ptp_data = &priv->ptp_data;
+	int rc;
 
 	ptp_data->caps = (struct ptp_clock_info) {
 		.owner		= THIS_MODULE,
@@ -914,7 +915,11 @@ int sja1105_ptp_clock_register(struct dsa_switch *ds)
 
 	timer_setup(&ptp_data->extts_timer, sja1105_ptp_extts_timer, 0);
 
-	return sja1105_ptp_reset(ds);
+	rc = sja1105_ptp_reset(ds);
+	if (rc)
+		sja1105_ptp_clock_unregister(ds);
+
+	return rc;
 }
 
 void sja1105_ptp_clock_unregister(struct dsa_switch *ds)
-- 
2.43.0

