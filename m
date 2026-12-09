Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823647;
	b=lc+l1I88zyHIz5FhZNMt3pmzTnHE7zKMCwPE9x4gbmBXfeN/tn/aV2OARNgBHnCFkx+a
	 BgsszmMXPOHORMSvjRCGpjGRSNrc2GBDLauQIOMXRVMbACmmOTLxVRWdz/WQrGnAlw9P3
	 BgCbrhfQ7HRClBn1Ceub5vIMaNrQF/C3ah23vVkpPx/moCOG1Ht0B2uA2XzABQI6n8sLp
	 KDVPYWM+bJlAAl0RLmOJ2kPlwPSWRLkXe6invCVkWkUz6+pXF0pgxvCIB6C/Z2MmnYhjG
	 0SHqDXeJZmCV2FiHqkyzN2TP+yaDcfW/S7y7t1InJ3sYy0rT9zkeswbPWV/THQ95jSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823647;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JRI7PBduOdBBGATM2vIxoSG11EYpGJbkcQ5i+EEH+F8=;
	b=A11NnVKO3AO/J3VZKpxwTBh1kAm7RTuehhr1el31qyG5qQhIHOj91KJ823BiQZYK+E7b
	 bEJp89DpMVPme3wVkZn+8zmj4SmeukBmrsVLTDaMhGdS4FaFkf06eaXH5xmw5Lq+DEXsO
	 DVNKsO99Bz3+syvf0eXOzqBBe0aNVIhMSMBaSsIP1Lwg55DwW7p4qGdWorspWihIE3EsX
	 IkAXhAAUaYw4Cy8Wjt75+ysToeA+KQLOzHzXQJhzuxriOEf0RC9F+uuKi9u0rDUXEvdmh
	 x9HrEAg8y9UDgbda8qJLHNl+ZhEuEVHLGVLhcIl1MWO3YnHbqnMjWk0IhkPPoRdZzJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yp8KVDdh;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17084606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 13:40:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17084606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yp8KVDdh
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-386bd881d39so1759324eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 05:40:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796823645; x=1797428445; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JRI7PBduOdBBGATM2vIxoSG11EYpGJbkcQ5i+EEH+F8=;
        b=Yp8KVDdhdtVSqBCumv2oZXAhiAoKMOPIKhef7c4XNFwbwszRLT+Rq0EFyAnqy9nhuA
         uX84cz9hcuqFj1y8VdZbDEfYV35yh1tVQlXj72v+oOGfomUt1dq3Z0jk2+2ozMrkZjst
         4y5XDF/bvRGGbH1agKjxwBAGXn7nCu8SLNMRGScfhn3+7+WLyE0VRMtpWGplDgDlYaGd
         Cp+IMsyLqS840T0MaL29QPDIvMzW3H82XNA2uEqwiNO4rk9Fsgbarj4pbbD+KXRwmsic
         wMjJFwhhbqTnQ+vJDb+3VKa229T2ZOrMWmeZDAyexGT9mqDjA5NKuohdHnqmGk7dNMNX
         r38Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823645; x=1797428445;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JRI7PBduOdBBGATM2vIxoSG11EYpGJbkcQ5i+EEH+F8=;
        b=UlZB0S6/qESj6bRGC9ZUEQYD1aG3my10/zI2rkb3wDefEndCw7J9N4eiLU6EYCB9dp
         q0+5jTDF1GwhpILgDZVmKlzGDkSexM4NyByETmIVQKcRBISEVPE95yrgikkW6grXhPmp
         ZNk8uE1fld3UNnZJFz72Ibk6YbEQcW+kJsgCi1u3cs7+7Ruyn6z5GJVRltx1yvHsQGM+
         vJO7GRHdBY9+6ovb0ol7Q8+RI+S6/RbPh9SsgnOflr5aPnGgps/VnfiloSHHV9JqbhRx
         BWMImUWrQUWnMkRHg8R3IzUQaipC4dq+DplU1diRl7wavPyRJwfNYtRWTkYFFnNpl41o
         iBdQ==
X-Forwarded-Encrypted: i=1; AL+hErGX54iHJKf7iz4rwsT4g911fFMfPH42U23pmjTENSH9DUmeCcaDWXhtIrjz5NM/yYwQ1iPbeuKQ2GQFsL8=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/LmtWdZlxr23OUwPjRPgLXj9ihpa+6CQ8g2RFN/ca8C7eUsvG
	qLZfmwZwBvATI/1RHKYYPf5mTj5Gt25k0vo+sPvQ2zHeqiyL2OhWogMS
X-Gm-Gg: AZFdTZcbK5CRs5QKeF/MstnjSQrhvXjaKLaGMSs8muTPHJIPMVCxOFemgvMJfiWI6Mn
	vYs4F7ogI5qXcOwV6L2TFkwtZovJs14/8COgf1/Srj47IolAqd45pG0XgjDo6a250tRFIn9hkMn
	EDg3bXBikWWPjvxm6JjcELeDwkJz5S2uh/eKK4L2AD43rrvSnRPdHxuZteAYALQb/Gm1uWjzfb4
	7OHEu3K1qXGIFypgm69HYRhAPMM78B3gP3EwygpgmmoffMX63XottT+6xONTdkAvci/OSHJrHBQ
	L210hbPREOddBj9gM8F+1tfL2Cp5CBGah0ZfX9b/0Iaz9rEmug5T0JJkcELxMHhArKIRjOU5HL3
	jHybmCgMxD0pa40WGn1ptzZRTdZ1DoDLReNpYieK3x4IYTRBsxKzW6f+ejP/1zLnJoSNDpZTS0V
	FyBYdNnvVwWP7o7CLerVI23oBR6KY2N4ZgVhsgweqvKr3wGDnNmLo+eBiroNKX0Hh+LXbQyx5+U
	fxEoiVwWHQBNOhDd46hTwdWlwQITRikGopJlxVVZUllx1YZLnvmBXSqcwraqC0hS3NpqAQqHZmy
	XI3aqGVCg8Hr92vC9khZX168lTnO7G8A0tnW/R1Dn4cDkz8e2wj9hP2RMXKfl4FAScDP2I/mBt1
	852xcLLMm1JVYrqgv3qSXLMiHmEihVaQvOxazce8Mv4mAHnpvY6AOopBgN6iBL9fL5YUqmHwGe9
	7+
X-Received: by 2002:a05:7300:d20f:b0:36c:a321:9fbc with SMTP id 5a478bee46e88-389bc42a0f5mr2529590eec.1.1796823644910;
        Wed, 09 Dec 2026 05:40:44 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:ac50:3303:1047:e03c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc5d03sm8341897eec.25.2026.12.09.05.40.36
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 05:40:44 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Oder Chiou <oder_chiou@realtek.com>,
	Shengjiu Wang <shengjiu.wang@nxp.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Support Opensource <support.opensource@diasemi.com>,
	Linus Walleij <linusw@kernel.org>,
	Cezary Rojewski <cezary.rojewski@intel.com>,
	Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
	u.kleine-koenig@baylibre.com,
	Arnd Bergmann <arnd@arndb.de>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	Sebastian Krzyszkowiak <sebastian.krzyszkowiak@puri.sm>,
	amade@asmblr.net,
	Hemanth Selam <hemanth.selam@gmail.com>,
	Chancel Liu <chancel.liu@nxp.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	Myeonghun Pak <mhun512@gmail.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Wentao Liang <vulab@iscas.ac.cn>,
	Tristan Madani <tristan@talencesecurity.com>,
	patches@opensource.cirrus.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v3 0/4] ASoC: codecs: Use devm_pm_runtime_enable() for I2C codecs
Date: Wed,  9 Dec 2026 20:40:21 +0700
Message-Id: <20261209134025.1269-1-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.37.1 (Apple Git-137.1)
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

From: bui duc phuc <phucduc.bui@gmail.com>

Hi all,

Use devm_pm_runtime_enable() in I2C codec drivers to
automatically disable runtime PM when the devices are removed.

This allows removing their remove callbacks.

Link v2: 
https://lore.kernel.org/all/20261208111315.58981-1-phucduc.bui@gmail.com/
Changes since v2:
 - Check the return value of pm_runtime_set_active() and 
   disable the regulators if it fails.

Link v1:
https://lore.kernel.org/all/20261207113926.491450-1-phucduc.bui@gmail.com/
Changes since v1:
 - Added Charles Keepax's Reviewed-by tag.
 - Updated the da7213_power_off() handling based on Sashiko's review.
 - Dropped the wm8962 patch from this series, as its refactoring may 
   require more review iterations.

Compile-tested only.

Best regards,
Phuc

bui duc phuc (4):
  ASoC: codecs: wm8994: Use devm_pm_runtime_enable()
  ASoC: codecs: cx2072x: Use devm_pm_runtime_enable()
  ASoC: codecs: da7213: Use devm_pm_runtime_enable()
  ASoC: codecs: rt5670: Use devm_pm_runtime_enable()

 sound/soc/codecs/cx2072x.c | 22 +++++++---------------
 sound/soc/codecs/da7213.c  | 36 +++++++++++++++++-------------------
 sound/soc/codecs/rt5670.c  | 23 +++++------------------
 sound/soc/codecs/wm8994.c  | 18 +++++-------------
 4 files changed, 34 insertions(+), 65 deletions(-)

-- 
2.43.0

