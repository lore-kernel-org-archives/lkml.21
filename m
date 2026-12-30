Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798639470;
	b=wOfxlbORW2Has7iKxKc9JgguitoWXQZkzIbIJracTMWCTi6v71fIxVfnbuPLCZNRaQXA
	 kdN+F4HueVvkR+BYtmxhGlnJ4vAvuxivWasfjuB2U3WNO/D8Eal/v1zHqTA4bJBr3jFBW
	 ULkG4D/vfCmpVj040DEfLktgOwOlNel4C/kk+DJUM8IQkUGdBKZMwypOS9La3sk+t6Xr1
	 6gTJRtWixq5IZb42uBxMYammpCozvUuk7NlJAJ/qMojkVE4NRCN4CEcTZcsOdYhhLx9xR
	 M3JDwOtbHIAZwDu3tf8JpA7ABElh8C38KkZJmGkTqnua4k1P7Ss1sB1Ab5qmE1dBytg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798639470;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vJJRBBtDoYz3TGtepudMyg2l9hMYEE0EAGZKt+w6Nko=;
	b=CuHt0Qpsj588yKyLhhLaStCRoePZVe730kFq5RmHUSJpLHbQhRVHemM6ooymI194slYv
	 X3cHQFbyI2Ufk8dUY/5xMkjl6pj55jcgjSTmn10Dw4O0tm9YzFRiPX4LQXthr4a6QFI83
	 bsva97ufHB6caSjAQXD33quG3CgOSkM5MNx6wkDdIhw4N+PvTyMj/X8GhqWLz3AKNGZgG
	 zMXXOlrkyOq48XjSjjb1VRQIme0FGkPK7kXW+kUfIx5Lm5O+sxT+LS52exSJ9a9M8Pkbx
	 azozzt/agGSZlluKY8P6ZpTnDSX+c93WpAFeSf+UZQpvMsjgk4v61Jw9CBBfk3dFEDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zjvag8Ku;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEE0C606A685
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 14:04:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEE0C606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zjvag8Ku
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so42702975e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:04:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798639468; x=1799244268; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vJJRBBtDoYz3TGtepudMyg2l9hMYEE0EAGZKt+w6Nko=;
        b=Zjvag8KuczIo3NxdxpMlcNEFRsy/sFhPwT0bll8rLddTglpD1kSo452ZcKyjnAgZyt
         00le/dCaTDBkMZQrnQOfmuIYZvBr4OtgM0oAssCrtRaEa01wzgmsldrOP31AvbcMm34s
         O2GN0d7rfIXqj9AS9MmUYfGufvUzijjIh0m6tVVYVvieEyP2ZceHACYqq91fp9FZ0oAA
         rV7EzOZsMRtHBzSEtPwgravkTPYt1Izcd3CpEJTAaVVZsagrDgtlE6EOZsB5IbeFpGVJ
         CjPLu70Xp3SxRP6F4fUp3HPTcjY7PEJh0/oIsRZDl04kCWEf1gP2EYlWgQZExVpmwJTQ
         FaKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798639468; x=1799244268;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vJJRBBtDoYz3TGtepudMyg2l9hMYEE0EAGZKt+w6Nko=;
        b=Z8UGVg4+XdjI6GL0oFLqSzzfE7Qo3fuP/YfnvXKlq+7Cb4XCuV99fipeSn9qDGWPkD
         KIzkLVbpOIClDna5DRirR03WO0vhFvxbxFVoptXkjq1VRwufV0wRmrdQXBHWdoQKHp1n
         YkFy0oYcjycZhKSsLyXrqwBLSiK5epdafHwM6wMj6s95ilHc5BMoQRdCTXLMlcjVKLWj
         8qyHQeUzAGAnznjPlq/WJA1x3qdG6a4ekWNoFd9rPUpJ09d4PxBBB8eqxSm6+hr2GjAv
         WUr3HY/xbMaDZGKL+ftARo8F2SDz7BLtdO1EpSDF/7tz9TWDnxdcCzBjmcip5tN2r35x
         aLbw==
X-Forwarded-Encrypted: i=1; AL+hErFt/D0g3HeO94uUkC8F8lLpBTr5VLv+szoSRRUhY/k8oqe16yvxkg/hQBtpT5SWDwehcCsghQ6dOkkjdmE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFc60PbFFrcm12rozaJuz9UQl1e6reJCo8ej4ZhcT99geUWfE4q
	lkdPpDP6iT/s3sAHrHt3Vrw3GHSs9t6HBsVCGXU2Z1DInp4YdXlziIND
X-Gm-Gg: AZFdTZeEFKJuyH8y+1RPkcHORA+WRdVoBh6+/oz9VTmRuwE0LU3aaOQFOQGn7yAIYQO
	FuS+wM75gv2F7AlfKk7JlAkA65mhNuo5r8P3tINlBkewucdtZm8FyGiVN8sFJMDAOcvmWcugbcC
	1OUQzcRyR6Zy4IQ8TBjS/ik47QVrRFh8Ld1+DgfVkSZajPLJ8Cr6cGNTDkoYkQ4+kguyWE7FDys
	bIIzDOH8uQSBJrWXeQ01LkQGTRTDTR857eODz/UZBNHdcXrN4xiClUOetArpuVHjecXq7ejRKJq
	Ho3C0QvLglKdBK5n6gkcfWkw6yWkJhDk9sj+8WMQxEVH6rO6eCITpizMIo4HJ5Oz8neRwdZ6IQT
	YmoANT9GqBvXCmU+OMwuwDTT7f5A9njVv9UfiS4ChUdlFC5S+p/NxpE/hl+cBXslaf22Ymsjm9Y
	2GVYLBder2UZ9XA863Z0vVCS0FA3qX+umwSm82D9Y5ARsVwgr4ZfLRSnRvwOkhRLQXd1VvVtoT4
	FlJrxM68f5qEFLHWDz639ZoYuoPOVBIyvZ9FQAgxk+Z7gITETZi7xhLs/R2hKU2L2DxP7nQagX5
	EvLR3uclh0LXlWFj/Scd+yLCRZ+UWg/Ukih3aeiSCw==
X-Received: by 2002:a05:600c:1d97:b0:4bd:ae52:3308 with SMTP id 5b1f17b1804b1-4bdcf8d69edmr408194755e9.20.1798639468070;
        Wed, 30 Dec 2026 06:04:28 -0800 (PST)
Received: from pipa ([109.166.136.56])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aee05fsm598063475e9.4.2026.12.30.06.04.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 06:04:27 -0800 (PST)
From: Illia Novikov <illania22@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Arec Kao <arec.kao@intel.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Abel Vesa <abelvesa@kernel.org>,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Illia Novikov <illania22@gmail.com>
Subject: [PATCH 0/3] media: ov13b10: Add DT support and enable on Xiaomi Pad 6
Date: Wed, 30 Dec 2026 14:04:04 +0000
Message-ID: <20261230140407.72041-1-illania22@gmail.com>
X-Mailer: git-send-email 2.98.0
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

This series adds DT bindings and OF match support for the OmniVision
OV13B10 sensor and enables it on the Xiaomi Pad 6 (sm8250-xiaomi-pipa).

Based on earlier downstream pipa DTS work by Armandas Kvietkus (rmux).
Tested on Xiaomi Pad 6.

Illia Novikov (3):
  media: dt-bindings: Add OmniVision OV13B10 sensor
  media: i2c: ov13b10: add OF match support
  arm64: dts: qcom: sm8250-xiaomi-pipa: add ov13b10 camera node

 .../bindings/media/i2c/ovti,ov13b10.yaml      | 125 ++++++++++++++++++
 .../boot/dts/qcom/sm8250-xiaomi-pipa.dts      |  86 +++++++++++-
 drivers/media/i2c/ov13b10.c                   |   9 ++
 3 files changed, 219 insertions(+), 1 deletion(-)
 create mode 100644 Documentation/devicetree/bindings/media/i2c/ovti,ov13b10.yaml

-- 
2.98.0

