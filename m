Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798640100;
	b=R6dP3w4B88JFi0LvplADvFgIbpjLerTmRb+Nk3kfNhIjrMJF1Wb8eqXU8SJADrjepoXj
	 /W2r8t1zOdWs6Ay/CflGobjYW1WYpn/9biad3CA7GPhi5n8HHbynvtbeLPrGd/lLIcQ2b
	 JDnwJwxQ4L0l3zrpqLlcqsEjd/a7d1aDJAFWEAj5uCWv0JMx0GZd+rWAcG3H5AZJky1jw
	 CsP1ugnkOOWH6cD/wLNSm3uxqNNq878/FMm4a3+jaVKzwy/uDQ6rmd6MU4LOgP280qoq7
	 vZwb2KAv2J4p4bnDFDTpBXlJdbboS2BZImtefj4ZrpXJFLHeuBVL77w4AJF3b7Dzblw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798640100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RJGZmiT1qVU7eNuwqK20+yL0tKHqXI1AePh0MDyuGTk=;
	b=F362eL7X/V3bFcj2m6PrK9wPEjUrZwOkSpCiVqy1iYhCh50INWEGF/5XhfZO4QoFysvu
	 Qg4dleU/PYgGskhVvn30LkYHTkETVH6ja2/feNqVmZ0L9bAdyEFBenoQQKOWMINGUr05L
	 LiJ5XgIj3eyu0Fl988Z0PVv+OP9XbXL2FLv452Y0OLbJWsc0f9YwIE9CnIDYekq56C0AB
	 TJipftFL+8req4Xl6FWWqdREktjaFyPNBtzwjy43VkubeeYsmFCD+PrV7MhXVh2kwijCr
	 bnCp9utvrhwVOjhrpyo54rgWw5KpL8bbTudd9su9oDmVC1FbOiE0AS1SbY4xKtgkGPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JtgLiXTq;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9D06606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 14:14:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9D06606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JtgLiXTq
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso10956765c88.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:14:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798640099; x=1799244899; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RJGZmiT1qVU7eNuwqK20+yL0tKHqXI1AePh0MDyuGTk=;
        b=JtgLiXTqi7zo+/7MwRVfijTH8fQ2nHWj9O575ScI8IClFmMu5v8TQfG1W403q3y/FN
         U1eMB+5ZLPNqiEk5/9h+S4GVafI2JgEouWC26GxsEztNcX141A90LJfPz2bM2jzuU9oN
         IJIEwWmZSRrMY4d6CDL7W+3aBjgwSGA/z+T33+d7E/EQjPo/4nHjt6ObLLjZTa9PtWk4
         ltG/xZslmkea1em8ZMu+hSXPwArCF2QZwCX8VIMJrWL6kVJ/A3tIU0xivhS7+MhQvaRr
         5gzIA7VPoZSeI4nFuvNHyW3/6jcvMlffazqYWAx1oK0Y5fzPScsRP7w8TmBfQICrT4rq
         TINw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798640099; x=1799244899;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RJGZmiT1qVU7eNuwqK20+yL0tKHqXI1AePh0MDyuGTk=;
        b=k76PJAnmJYkw2Onk+d2XwCdNTM/BjN8/qz++NGehsp5tW7i/L3oHtVeLD0seuPyny+
         LreOuSdVt3kgPYVEmQWG975VqCMIdj4ueSNLA6gXk5hegHqU4jOhUqYXwaWr4Z3UGoWa
         iZzi5w2VvcKv039h8KhkfUvWlocwh+qbbLM2wUCJkh19lXizv7yiU37A0rEe033mV5XO
         ubIxTXyRaPfuoNlfikGRa/gL3bCoVfZjePHG0vfQFAWX/duVTVUysnIqf7Pb9gHAvYHZ
         UTEh07oWcUyaCHqETk+LC71gGQgDmQeHTsdLs8lTf2VzYd2S6wbB//SatrlGvlyYTyJv
         YWWA==
X-Forwarded-Encrypted: i=1; AL+hErGKPydEVri3+wvdDcFgyZ+PoeD8aERfCoiItWZKnkihp2+X3lzoQTYHL03WQKiIFylBkvaEws+5FNqwDDI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvNRQbnffbH6V0/h/8uXICeYqSI4emfzz2gk1mI6hj05ZpD0C8
	d/1qnSOG0gy5QYkYSKQhEEB8UX7w0petyxLPRBUsjYEuVKIZ3aWojXoj
X-Gm-Gg: AZFdTZe6zPZi7sznPaYjZx8yMj41xdrORgHXPwXKYIBHB1QCd2QBFSJ44pjSDlxWGeC
	s0JGORWs6IxTKgKVrbbPEtOgXMgAm2+2+x37T7wSpclNIUBNVTkRVeHs8bgH6+uKAJIP1JJj6Z2
	BqE/eujD/7xGqTZhxwXiHAuxKT/IaPy7MIJyjpyMim0tH7rAjKZcBTk5HzF4nYVMQlElT3T+te2
	MSN7sjwZFDDIQUXSEBjzWbe03c63J6puJ4acrHp7OH618FOvVxoGZbOUjvDG5CWQ+c+nl4CCopy
	vMmbMYM8sj/IynuRzsHRXAOGgPyfsF8UnIz79h2aoPhDpBpJ3cgKzPknvMvKBeXZim9M9fgOWtK
	9wAe9cWk1ATHRIuAHiUuaZBHVjBXWDVEdXQnDWqQCm7AUGLLHPp3zW56NTA82ScykwIvDhft6f/
	Fw7G6b7Pj+WFZror/LLokMhb3zmiceko3j8bveI59u7A3GHFiDHJO4510BAG882iAqH6IsU7pjv
	HYxDaB8xpVTe2OhKEA5nNkzNNsoEtgFUBbX/pg5aiSrAr3+Ky/j+8xD+y+xE3uJq4c5aNySclyH
	+AA1FNynx/fBJZicoOVibg78nfkAkdpeCh+bAtcv6Y5v1LohxwafquYfW8U=
X-Received: by 2002:a05:7300:d70b:b0:38a:6aa7:1523 with SMTP id 5a478bee46e88-38b278d06afmr40136706eec.8.1798640098616;
        Wed, 30 Dec 2026 06:14:58 -0800 (PST)
Received: from predatorphn1671 ([124.123.83.182])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm87911856eec.15.2026.12.30.06.14.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 06:14:58 -0800 (PST)
From: Mathesh Velayudan <123v.mathesh@gmail.com>
To: mchehab@kernel.org,
	sakari.ailus@linux.intel.com,
	dan.scally@ideasonboard.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: git@apitzsch.eu,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	phone-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mathesh Velayudan <123v.mathesh@gmail.com>
Subject: [PATCH v3 0/5] media: Add DW9800W VCM and OV13855/OV13358 sensor support
Date: Wed, 30 Dec 2026 19:43:58 +0530
Message-ID: <20261230141404.155589-1-123v.mathesh@gmail.com>
X-Mailer: git-send-email 2.56.1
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

This series adds support for the Dongwoon DW9800W VCM controller and
the OmniVision OV13855 (color Bayer) and OV13358 (monochrome) CMOS
image sensors.

Tested on the 10or G (Qualcomm MSM8953).

Changes in v3:
- Split the dongwoon,dw9800k dongwoon,sac-mode constraint into its own
  patch and move default: 4 into the else branch (Krzysztof Kozlowski,
  Sashiko).
- Pick up Reviewed-by from Krzysztof Kozlowski for ovti,ov13855.yaml.
- ov13855: default register 0x3820 to unflipped (0xa8).
- ov13855: preserve bits [6:2] in ov13855_enable_test_pattern().
- ov13855: use OV13855_EXPOSURE_DEFAULT in __v4l2_ctrl_modify_range().
- ov13855: check pm_runtime_get_if_in_use() == 0 for !CONFIG_PM.
- ov13855: return 0 from ov13855_disable_streams() after
  pm_runtime_put().

Changes in v2:
- Merge OV13358 into ovti,ov13855.yaml and ov13855.c using OF match data.
- Factor common sensor init registers and drop unverified secondary modes.
- Migrate ov13855 to V4L2 CCI, active state, enable/disable_streams,
  4-arg set_fmt, DEFINE_RUNTIME_DEV_PM_OPS, and endpoint validation.
- Fix ovti,ov13855.yaml binding check issues (drop clock-frequency,
  use powerdown-gpios, fix example bus node and 1-based data-lanes).
- Update DW9800W description/comment and mask dongwoon,sac-mode to 2 bits.

Link: https://lore.kernel.org/all/20261229142530.553993-1-123v.mathesh@gmail.com/ [v2]
Link: https://lore.kernel.org/all/20261229091725.345469-1-123v.mathesh@gmail.com/ [v1]

Mathesh Velayudan (5):
  dt-bindings: media: dongwoon,dw9719: Constrain sac-mode for DW9800K
  dt-bindings: media: dongwoon,dw9719: Add DW9800W
  media: i2c: dw9719: Add support for DW9800W
  dt-bindings: media: Add OmniVision OV13855 and OV13358 sensors
  media: i2c: ov13855: Add OmniVision OV13855 and OV13358 sensor driver

 .../bindings/media/i2c/dongwoon,dw9719.yaml   |   33 +-
 .../bindings/media/i2c/ovti,ov13855.yaml      |  127 ++
 drivers/media/i2c/Kconfig                     |   11 +
 drivers/media/i2c/Makefile                    |    1 +
 drivers/media/i2c/dw9719.c                    |   17 +
 drivers/media/i2c/ov13855.c                   | 1049 +++++++++++++++++
 6 files changed, 1233 insertions(+), 5 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/media/i2c/ovti,ov13855.yaml
 create mode 100644 drivers/media/i2c/ov13855.c

-- 
2.56.1

