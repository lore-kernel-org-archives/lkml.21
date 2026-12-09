Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796851033;
	b=rYePbhpdg6CIza/cAc0wlR9sb7xmLfJGjfSHBSQxU5C5ZGWAgGpVPj6obGF1AdErVdJJ
	 KdXDery6MQXi/tYnajjl9hPegSJoAkGajaMdE00sRWHqhiDU2tbh+ibep0thTgiWlA9e0
	 2RoPM6MJueky8T2/xnHQsj6CYx6/YUpjpFd90lITYpuFKCzhFMjsx7ntjyCabRRVtdBm8
	 uMmtRKXkBh/55ceCGk0sZTVSAic1rViZBqL3nrZTc2x2BXL0+SOxBd1q8dvg3k+AOsuli
	 73dfcESmcx3wFxAnAygk8eU5F3WuM2hVR4FV/k1O9WxunREgYkzz2HCpcpUY+BTfY6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851033;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=HU88gUBeVW+wn5YSirxgRP4TBRX8DJ62mOyeiSAm03A=;
	b=V2kKVbPGsLxD0HFuMExZInp/GWD6e2DPShh659nEh8BWQba0b8HnS2WQIhxVE1FoJEd/
	 oVvxPqFh6XFFWQ5sCLnDQ2iffnpdOTPM5j3d+dalFxEZu3O1RBpaIXyKTouxXg9lS1ipG
	 fi1JPpLC8oaZvpDN7xnB8S0ekXGQaiLVflfBpqGGK9PcsgYh2ma7ppzhAdCgO55EunFA5
	 En01ZmuPL+Gbeyzv9P9FVlFxLkIS1w+3+sNUFsbZuJTHkR8GU4ecxkuxaXHZpEtA4Y7Zf
	 ag1f82CmHMfPqFLDCRIWfHzuQf7MCXq/Jl3XiA8s40fsYb1Ve+zxWDJtl/B/5YD/UPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V8uStKTk;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8B40606A327
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 21:17:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8B40606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V8uStKTk
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-3874e580e2cso284329eec.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 13:17:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796851032; x=1797455832; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HU88gUBeVW+wn5YSirxgRP4TBRX8DJ62mOyeiSAm03A=;
        b=V8uStKTk8rppcEjxDwrNuPoEHx90KMB6MlvWnE/7uvhmL99rojPWSH6cx8VjAXWV6a
         zdcliFXKb37EGZEAGvbEqhUtfZyIEtuMsV4JLAIlYviS/QkYfToeroRGq8Ro9nCLMnt+
         FYbt1gTCuDzfb+/OzXKEINuOaWrQok2W/Y/SFjHNNo9CSAo8r25PANZF/2pBfKO3vnhr
         pdwXpE8YXvJyL4nN390E+Vrfzh9uLzr2Q6z7KKnhXpbQ94h94aImz5I2uOSNzR3Y0AwL
         ZLVMzDIt8kdg7/QrPaFM80oIGLUoyMnEjS1TnZ5OwyeLRn+SuVz/9DOa19qmIpM6WyY1
         rStw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796851032; x=1797455832;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HU88gUBeVW+wn5YSirxgRP4TBRX8DJ62mOyeiSAm03A=;
        b=mLQt4qlLHzP/ZtAwM81rGne2DLSJyQ+jWZjFt9xpCvGJTlyEWZJHMHNtpeBcmpfUZu
         /Lm49+OXKeAzs7bB6kByzMVFYfMTXQ8KPb3FCLuyeGCH9Vrn7dIwWoXtkejvT6aC26W3
         fV7XkWsJTHmyDmciTCpor4fcqYQID2fEonbZSllo1a0nE4Es/xEUPz7IuOyW0FlLNTv+
         873wp2HHjjR+9LqUCDWnUFnZRjEfP0zQik1ItZCPwMMNgWU3ZD0aUAXCEZyt2k5tn3mF
         IfjQnZKhVyKYYirPLXF3x4byI2FkFckt6AM9Mm+B8U9K8kDZn4Fjt73FfPcIw6nH0dFC
         7LTg==
X-Forwarded-Encrypted: i=1; AL+hErG0LUdpbiEPApl6g91zmhhfQRRZ/+KQyuhiPdqnRMcaaeGgpmAnHbXc/z3TEjmT5TcR8rZcZZv8RbBxuxs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHbfhooRzmb7KZvPTwoR/MEKExm2Y17vXFN58dFjoFIxh/AgpEV
	IiyLI3pSEjPkkssL1030GWcb3FyPqUyS1Zk+RY6L0UfblkgpdpmpAnmj
X-Gm-Gg: AZFdTZenFvJBLL+myG9TQfoV1+EGG05RJf3JYEXJGHfkYpps+eVIcA1o7xsnjMX14Js
	CnAZMQbILb6I4caCncoZlYBfIbhT4737CQd1E7eNglW/VFYFEddic8na5rWQr0w/QtUU8NCXa8e
	ZI7Qfrpt2KNUp52On1l7epvXhTNqWHoUoV87tRh5CUmJtPapxj3uMMSk1qmpvKrrs0n3cKD1mZz
	xNw5BuJfWbXRS/Nb06/XVgqR2E/Q2fHM0T6jtu+RuX1ZpRI97rQO4RzLx6SF6fpNJnVMtmUKbLx
	Vte92Y/Jd8PRq7LHkwJa/HCw9RZiVxDeGt/YqWl9CdAbhqw6eNnW6e83zzvGBBoh1IyZaUsH6yI
	qa9/2tKdA0vsKKU2hq8fGhaATAAmnijP6nNjfd4KwT9bSM/IZuYSLxs6NW924nsWRXuc2zZtDLu
	cb1d6exbi/SbVLNCjKmutnchMIvwVjvG6BLPGWcC1SrO+/bG4b8Tg4HDKf0mMIj02SsfSn3AMKa
	d7RQiev4eZYxDtaxDFEE+oa0gB1PhDMFpZxN23d+nIcX3eAKb612Qt5lDtLtcIMm2eLzr6gqyKz
	BFzVddTJoOVU5olsIUIJUD4BGVuTcMJZ9zVduuD49Q==
X-Received: by 2002:a05:693c:88c4:20b0:381:6297:8f99 with SMTP id 5a478bee46e88-389bcc30bc6mr4854248eec.2.1796851031778;
        Wed, 09 Dec 2026 13:17:11 -0800 (PST)
Received: from [10.176.29.252] ([2409:40c2:5058:c651:76df:dddf:593f:7c65])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6ada5sm11624282eec.10.2026.12.09.13.17.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 13:17:11 -0800 (PST)
From: Bhargav Joshi <j.bhargav.u@gmail.com>
Date: Thu, 10 Dec 2026 02:45:13 +0530
Subject: [PATCH v2 6/8] ARM: dts: ti: omap: am335x: add board compatibles
 for nano and pdu001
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
Message-Id: <20261210-ti-omap-dts-fix-v2-6-4b0904c4688b@gmail.com>
References: <20261210-ti-omap-dts-fix-v2-0-4b0904c4688b@gmail.com>
In-Reply-To: <20261210-ti-omap-dts-fix-v2-0-4b0904c4688b@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, 
 Mark Jackson <mpfj@newflow.co.uk>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-omap@vger.kernel.org, Bhargav Joshi <j.bhargav.u@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796850955; l=1356;
 i=j.bhargav.u@gmail.com; h=from:subject:message-id;
 bh=i8VojoSxL2qf9hPVcdW5wLHn4pKr+zMXUbh66VgA7l8=;
 b=yc5paXhyezHT8xo898MKhUcZQX4XMwMg9mr8qU7tEiGv2V8tIStWM6TU0oD5/H7RIVhHsST7L
 TX3tlttI8veC9exbPQxM9XSw75q1nUeRHyCNwdxZ0vXmH7NsuY4/3mw
X-Developer-Key: i=j.bhargav.u@gmail.com; a=ed25519;
 pk=IqNDwUZKECEA+n8wXctFLBbYL9NhFstZNbOznm/nX1k=

am335x-nano.dts (Newflow NanoBone) and am335x-pdu001.dts (EETS PDU001)
only list the SoC compatible "ti,am33xx", so the root compatible does
not identify the board Add board specific "newflow,am335x-nanobone" for
the Newflow NanoBone and "eets,pdu001" for the EETS PDU001.

Signed-off-by: Bhargav Joshi <j.bhargav.u@gmail.com>
---
 arch/arm/boot/dts/ti/omap/am335x-nano.dts   | 2 +-
 arch/arm/boot/dts/ti/omap/am335x-pdu001.dts | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm/boot/dts/ti/omap/am335x-nano.dts b/arch/arm/boot/dts/ti/omap/am335x-nano.dts
index d51cdd6e1ab40..40e60e0abaa87 100644
--- a/arch/arm/boot/dts/ti/omap/am335x-nano.dts
+++ b/arch/arm/boot/dts/ti/omap/am335x-nano.dts
@@ -8,7 +8,7 @@
 
 / {
 	model = "Newflow AM335x NanoBone";
-	compatible = "ti,am33xx";
+	compatible = "newflow,am335x-nanobone", "ti,am33xx";
 
 	cpus {
 		cpu@0 {
diff --git a/arch/arm/boot/dts/ti/omap/am335x-pdu001.dts b/arch/arm/boot/dts/ti/omap/am335x-pdu001.dts
index 9f611debc2090..c36e1b7922c9c 100644
--- a/arch/arm/boot/dts/ti/omap/am335x-pdu001.dts
+++ b/arch/arm/boot/dts/ti/omap/am335x-pdu001.dts
@@ -18,7 +18,7 @@
 
 / {
 	model = "EETS,PDU001";
-	compatible = "ti,am33xx";
+	compatible = "eets,pdu001", "ti,am33xx";
 
 	chosen {
 		stdout-path = "serial3:115200n8";

-- 
2.56.1

