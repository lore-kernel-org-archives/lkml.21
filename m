Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798355750;
	b=w+aHmIX5+gKopVzKkZNLPIigejIkx/7/bmuq8jstDMzKmwyFrlrSnb/W2UdvE+RfQRql
	 qHORFSTB8tQTgwjGq2DEisk61CF9DgyNWq81LHcxEZdO1t13UQ2jM1d9/T95GFxyachCo
	 uPO7Rx8PF5Z5T6VmVknFXs6V5v7UCSIpBNIY5wIvfYLCv06UygCKEEcTTFDt59XU2C2fp
	 pxGbeXNHU/kX641nC0BBE/zmk7wZSWflk30vPtHF5sh8r0uBgEy10HB2o0wqB6tnaWOfs
	 thkTGkGNIAEOuUGQI8QziOl5WR25g5y5cRZJGnT3gptSOCCuP4PjtiwZ1gB2uJYV2bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798355750;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Lq5GK581V8x7ovO5oAhOTbEGADqrrK51A5iNkY/jsEw=;
	b=PHgkpm2qG8Gt+TM2Ia05sylBEnX8Gw4WevBJg8iV73eLhgugtJ+k9n8SPxwhr3CQDSpx
	 wtQ1vBCFeW9gZzEuqqjBCkZv7Sds66KU8IsqCLo6ZoYC7uTjiG5adaz40uj/ymQfOSEZ6
	 SvEcui04eySLTkz/xcFYq+76JuH0r7KuCIwY+DTbxq7RRrvtaJqK9SdUvcAa4oX13e4dZ
	 /A9Av0MuPJwzo019vgcTk2UHSKAO4r3TMKSz5zv/boz/BmFCxjmNXXR9XUmRvSa3o4RqH
	 N1g/o75Fg7WzN3bIOvMf5lg4+pt88OtuB++A+eon067mu4+X1MnVL0JYTe/9bVhqDog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xJoMUAYu;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFD80606A32A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 07:15:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFD80606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xJoMUAYu
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bdc862b885so40675245e9.2
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 23:15:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798355748; x=1798960548; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lq5GK581V8x7ovO5oAhOTbEGADqrrK51A5iNkY/jsEw=;
        b=xJoMUAYuI2X5IVzZGX8mQmqhig3L9Kz42g9MkujrtYGeD/iybwNXRJTsza0oMTL9JZ
         kQZeZzgLsWzgw+H3ScARMZ29NPRZi+l2NWQAM6tHblBlvK12333rW5B6E99n++haiyTW
         Q+SZOqpSRIvB2vs5N0oAtMpBo6vv8jE7RCbcnL2udxC1orSptPG34IdJiLCuSmRMR6Fj
         rastg/tv9PK4gCKWI+FF65ku0LR+4E3MtIUgbxChshFfZUXoJR20/goVnUQnVBomHNs4
         d845LhqY7+TFKuX2IPIw6kO2xx3ocXSXG4gx/C5Az+coX3X0luvTuTaDpBipEVJskxbv
         43eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798355748; x=1798960548;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lq5GK581V8x7ovO5oAhOTbEGADqrrK51A5iNkY/jsEw=;
        b=lsrb+42LD7lVJixsjCYHKx6XhSRcVB5kbak1Ps+rEhCtWPVeU7q9IYHHiH7f2oyuOO
         zhKEPXDqAtEtJPSry+4iG1TDvcQ71fHtWOBtmMpevFtizmJhhy+/rRsXixCkNPpPAJnp
         5lWWro91ATEsMXDo1CjVAHXRpBUKYRVzJObNK9R0oxRUzjVipfkLjz0NxAlibLq88L8/
         9VXJINpAFUZjTbXhqJSrdpiKV13StxouTc9eWMfhFEdKiAF12PflncVvJs2rK8wFLp+v
         cVVaiBWqRCmB0y26PIrBMBsTqGbgtbPR8uekLjzkUGi6wJrpX8XG5JkBx5YMTEfKDBtP
         oxKQ==
X-Forwarded-Encrypted: i=1; AL+hErH/geSy037mJmxccIpaXvoXACv5+WEz7ygIeMXdVGLa1A+svoZgqasR9w+1ykJM2SxugpugWrGnsHSxMtU=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6bUQRAN6b3RnMAv5zuMLqFHTvyVEh0/KVTlGkWdJT1bx5BLxd
	dkvQe9SyK4chb4TAvxvJmzW7ZwypDkRRUwdYngZy0OHEJRvZtfBs938l
X-Gm-Gg: AZFdTZcALnjWN5RUgzbEvcLNznnGcN5uzTjuL39StACgrY1cy/WBnubipaQxHxTy/ee
	cxxcZAQ4BagfJYNjKzjXBiVplYtqRpgvJz40QNHO0imYtZh30+b+idXlSWy5OK3L8YZoiVD1Bx1
	mtjCsJuZ/Vrqiz5MyYRJK5iyzsL6u1zsuP2OO4rclIByeG/LkpuShqhMlzS4DbKTWfP+sBt5c/4
	GwOI8VQVVTJVfTUceekhjXHuP8edaKoKwVN7Er0SMC/Q0iTfNX12aH4k4MukBPg77vz+DTxigNF
	r4qMd8EE81KXniHfi93EcJOSOtELJIBx+AU1GJbKxl/I4jryqOPt2IzbpyAzP337cn7TzeypeTc
	qqAhGsf8TXYSu/w3uQz6hI54djbHeOw+SMuw43PbgGxDrR4WeJMh+rFY6ZmQDhI93m5oooF7DPz
	qGwn+TDLVMgqMs4QeA15ybVvu6y0fXQdjs8GfPLrhhgZfddD+i/W3Uzb0idJR6K/mevbmT9tja6
	aT7UscVPjvD3UHO//OyMIAEx+xF7h1FYMsHTWJjnFOCiOx1CpjPqd2rNf1krJgbph67oiHuiZT0
	N7fws0f+YecPmTr7Y+hmHrGnpE1Wyx7FM5KE4er8Qkl4yBLFaU00s3ELhfRT2yzi8mv8J2VK5dS
	ZYMb6szc61EPI0Zle8YiQTmAlW2QbWS8M1L12I36SPQRZ
X-Received: by 2002:a05:600c:6387:b0:4bd:ca55:718c with SMTP id 5b1f17b1804b1-4bdcf8b637bmr243423245e9.25.1798355748167;
        Sat, 26 Dec 2026 23:15:48 -0800 (PST)
Received: from DESKTOP-BJ3EVC4.lan (85-67-246-30.pool.digikabel.hu. [85.67.246.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdccbcc642sm346374725e9.0.2026.12.26.23.15.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 23:15:47 -0800 (PST)
From: Abdur Rofik <rofikcoga@gmail.com>
To: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org,
	linux-input@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Abdur Rofik <rofikcoga@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v10 1/7] dt-bindings: arm: qcom: add LG V60 ThinQ 5G (timelm)
Date: Sun, 27 Dec 2026 08:15:38 +0100
Message-Id: <20261227071544.11513-2-rofikcoga@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261227071544.11513-1-rofikcoga@gmail.com>
References: <20261227071544.11513-1-rofikcoga@gmail.com>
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

Document the compatible for the LG V60 ThinQ 5G (timelm), based on
the Qualcomm SM8250 platform.

Signed-off-by: Abdur Rofik <rofikcoga@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index 121ca557ce1ef..85635a871e7f3 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -1139,6 +1139,7 @@ properties:
 
       - items:
           - enum:
+              - lg,timelm
               - qcom,qrb5165-rb5
               - qcom,sm8250-hdk
               - qcom,sm8250-mtp
-- 
2.39.5

