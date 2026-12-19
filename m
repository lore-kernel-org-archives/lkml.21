Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797697315;
	b=k9G0dT9AXGks7ub/REmTUWfr13fqrNLaGwTrGndtmdptyKM/1QZONeeb0En29tXreYeD
	 Qoi6nWpOAJt9ANNahngbmgyk5lppfnkJ6i0J4SqWCp1amq0sfxT+ll0ppOSoszhmnM45Q
	 vHDCghwOpE/QccDhHp846nk2B8czILv1InOQTjzBMd/Xs4pdO/SNO6/CyKKfYOKqqjw4k
	 S54lG3KEZ7o4Lu+yqBwl/irMwYDCxd7h7NDvfMwTKSHaDc5YswHgqhJ/YFIu9sa8knOg6
	 eN2tbl2VocS1STALdj2AUGmB8LBPsytjLcLQgdgkOxSOjcnMvNjYavw/qN1uVX+ejXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797697315;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XF2qu41LKTUmyjf7572cov9s4JPpizpVS/pggKQ51ek=;
	b=ACFo3u0HCqQxaCE89+xLX0PECB5LgsEwrfBmxiIGR7QxsoaTrPuE9f3IGKKkC6/TX7NT
	 YhR/MQI4898BHA1TQx8ji4LI+KDXFgD5kqP4EAWRM1S/PznEViKBMLlAH2LNBhQAVNSqz
	 W+IS3oHeDQdBew+WwVyxsBQIuTtlAmjt0Y3xq98bFcvbt3XHLCIYKQj/FcH046aPJN5RN
	 YmODR9WXQ/3F2xu7fJjNEwSdzPpj2v2O5GffTP7dk+BddFp7NRUdLFqM03Z/wdHWOsZj9
	 +wVorGTt6yg5BprceRrW6wHdhEDfzkqbz51CIE9I+wSGalY7HPvZTRPl0YobAryRGXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=phvMO5rq;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB20F606A332
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 16:21:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB20F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=phvMO5rq
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-93f20b304c0so257337285a.3
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 08:21:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797697314; x=1798302114; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XF2qu41LKTUmyjf7572cov9s4JPpizpVS/pggKQ51ek=;
        b=phvMO5rq3SyMEYR+J6HfusKyiCOz/htj79GKhrkPJZ/7mSyvF22368hzMSgKI0Xvb5
         I3ENIdeHlY2YJPebrldcSA4bJ7m8i9GAkw4bO8fh9qk3idU/pIoeCmyaN3Wt9adX3DTs
         8AJ9sQuxYp84o4VzcysRS0dm3mb9O6QwyR8i3H3R9o4DVAusAbS+cq/EizAhHyy9t3rk
         5dRZHqFDz0GS/Jno4GDeLuHEt7WCljVXKvlkFkMUnllxwtQ7yGjU1goiCx/xreHlexu1
         FadDdWFQsi9eHs8Uq5vK32Wc+47+vAHGKiKZtLtAmu92gmhqbmP3/7bA7y9pwq2km+Mc
         UtDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797697314; x=1798302114;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XF2qu41LKTUmyjf7572cov9s4JPpizpVS/pggKQ51ek=;
        b=UdCmJdJo91ZmNCKY7lPCIE4Zw8gRjEFO1s7aGWNYM2biAimze4uHcarO8bYPE8tWa4
         ImBw21XRa+TyIDZO4fYyP8y9yuzpEFNOYBqFIEwOzswN4kLVFb9nC/7IzYUxAnTD8sev
         Z1cNrMpjVLup2MxFVdESl/kf0iKEkk/LSFqrNs5z+gunrn9iVrJRj3ZTVz3ZWs1RWpV7
         kHmv73LfU4x3eOssw3UF4LlWVspYEjkfgIcesli+D8lfHNpRogSALVM0uwiJNl1MkHpM
         iWDkYKsvG+cJ2bmglbuWTUwSAU8mZx8LnlGQr2bJUlpJ0SGheb0JvCAaQMjxLl1wiQUT
         cBLg==
X-Forwarded-Encrypted: i=1; AL+hErFTynKwlTeaAbj4RqdLZoBTAJ5+Hmn2bPeeUHlxa9wWnNDdGabSWN4OXLw5uOw7LkzoyO2koAMAGmmWA5k=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCYCWOVfiAMqWTaMMTMR+UAjF/W4UNI3Jp46jwZNyI5Yfw+Fy6
	SVNS9Jpz8o75NGBuT4xae9n082narJcEteiauv/f5TJtU5F3mre96DUm
X-Gm-Gg: AZFdTZeGnYX6ziNgG6evZYY+GoIplcxi9rBcc6m9IUjHuIssajWgWApyVtLw7DcjJd+
	brvczhW13fNF+LBxIVzx2CLo3z1J22Rtg+obSMzl4mmWc4yzec/QZ/K9GAldfNNpTHLluAG43JS
	vVze2AMjXGpIuBCUs/2J1FWuwXQiP0wBjgnzDsK4R4bg/u0dr3Mxbk1zuREcz/QEVvjxAFBH2kY
	S+CqIQuLsqGqAp0+s61xjJPyKO8GYIgnQuLL5ypPrNcYQeXKp0/WZieDutwhgaTmBpkJE9QG1RD
	+RwG0719mbg/6NPBE2SiPIB+4mUPmQC73Z9sLdkDEo//BfvzRAzWb53EG5z2DrIt5K3oggsbuG8
	zGWnMkuxAF3lpmMbRTisP3HYhBPf0N+xDylhBVK9Mjy4BgW1le75mcV4EuVwtPacziAA8nWigZ1
	VH/faTEnBimliEGFFMtkpJXCkTWKVwoRH6SiXk3uPM/jxllS1TDk/2UWyUSTINAXHm00bPvYmZ1
	Vb4iQkAYWEKNqPb9LD7bbsu9e/DNXM2HNYAHwADRhnQX4+CaFU+RYFrFnarII2n4nzXFcCXrmgI
	sD50nIJmb2h22l1k+eepeTCWLw9iKd0sCzAcky6lFHMzaIZJpuWbMOD5CBO3bSeYKHkz96N4v8J
	g
X-Received: by 2002:a05:620a:40c7:b0:93f:34b0:4880 with SMTP id af79cd13be357-951dd4bd992mr386884485a.22.1797697313589;
        Sat, 19 Dec 2026 08:21:53 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c091:400::4:1ffe])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dc350e64sm156636885a.5.2026.12.19.08.21.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:21:53 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>,
	Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Lee Jones <lee@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>,
	Andreas Kemnade <andreas@kemnade.info>,
	Alistair Francis <alistair@alistair23.me>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 3/3] dt-bindings: regulator: silergy,sy7636a: add #io-channel-cells
Date: Sat, 19 Dec 2026 16:21:02 +0000
Message-ID: <20261219162102.25791-4-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219162102.25791-1-pmazzini@gmail.com>
References: <20261219162102.25791-1-pmazzini@gmail.com>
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

The SY7636A measures the panel temperature, which a display driver
needs to pick its waveforms. Let it reference the sensor as an IIO
channel.

Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
---
For the regulator tree, on top of patch 1.

 .../devicetree/bindings/regulator/silergy,sy7636a.yaml        | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/regulator/silergy,sy7636a.yaml b/Documentation/devicetree/bindings/regulator/silergy,sy7636a.yaml
index 06164d6191cd..a2e386e74907 100644
--- a/Documentation/devicetree/bindings/regulator/silergy,sy7636a.yaml
+++ b/Documentation/devicetree/bindings/regulator/silergy,sy7636a.yaml
@@ -27,6 +27,9 @@ properties:
   '#thermal-sensor-cells':
     const: 0
 
+  '#io-channel-cells':
+    const: 0
+
   epd-pwr-good-gpios:
     description:
       Specifying the power good GPIOs.
@@ -82,6 +85,7 @@ examples:
         pinctrl-names = "default";
         pinctrl-0 = <&pinctrl_epdpmic>;
         #thermal-sensor-cells = <0>;
+        #io-channel-cells = <0>;
 
         regulators {
           reg_epdpmic: vcom {
-- 
2.53.1

