Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207683;
	b=koQlGrYE/RZCPAkIJYKFTP2jq/pZhONGkER6grwfGWJ89/O+ikarYCoSdC7t0qabnrzC
	 gf7XQ1q+r3I3WifHU4HIF6aF2L4nFt1nXNSbh1FqQ1mLJLQN92N1yy7U/Ra09vJPkmVwr
	 iTdeVLo0I4a14QOvWhTpjr37qK9qOsZButv95Isn9tul6Mp5xPZMn4falyKPjthakwL9f
	 Y18eTqZsFJME2pmsWzzb1Ecs+z1y5dXwMEtT1Jb8wT96u75B1lRxIlRqVrnqqdAVd3BLV
	 qb+zZctfxR7tfLA91zp/ligmCKr4pPrb6nlIK5wh1lOwCSrqYBL0Qko2UEYqJNsxwyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207683;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mbURze32XbvHz6UmsEQnBURhgBJzNW7JBFXuBcQARQs=;
	b=IXU0SSm7yUzB5xLqR/ONCUft5DHo43sBFoYm4kC+ddjUKpZ6FQrkxSxc1q7JxYBy2QPX
	 NQ3mIhw/omP+uZ4rRlg5BKlQGMVlhXXVJfOYaDHm2fuUszQTy46VW+jzLZBOidkwqzYHd
	 JVQFEv2jgmobEyz2FnIueLUfYp4HeKj3ji4j7hzlODNGadnkCaizL21Am0Jb2dodbhBxy
	 UIg4qgN7CbCEtOne4mO5fm79N7WxMd6y9oxNjnskcVc1V031Ux1+OomPkVHVN/hUfg9Vk
	 ewT+hE2x1YSaCxt0dHN8Wdu7c7/YmV/v1oB6G9xNenWJEDJvoI5HeNbpFuvJW/hjG6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=XRmXTyuD;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB20360A5BC0
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:34:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB20360A5BC0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=XRmXTyuD
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-491971ac844so11204555f8f.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:34:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796207681; x=1796812481; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mbURze32XbvHz6UmsEQnBURhgBJzNW7JBFXuBcQARQs=;
        b=XRmXTyuDpoDK86V6QeKNjFcBdcWEU+/+Ve3LKNgjrtLSQWOqhhrkwYrFZSnv6vHZEJ
         ql66r65jDreNKIjyNrAxAUUfMF5grLtO2q1VRhAMkPfPjbzlNYdzkZVdUZEaxjCmZzTw
         T35nld5ywxJZDr5sVVfGfKXCc2Gzu2ZJQ0dVBIswvgyqXQAPA1DaOCDaND0ShfQyY9mz
         AP+cqJAh33Lw8hQRFqM4LCEVr9rVvx0y4VQNS6somiku92Cr9v+dU3yKNwi3+7R4EnHp
         iZaHXMYcDJsIk1reGuX5MHqgvxRXpdWPtH3NHLVbkW0pc7gjFBfl7KSAlldiOQqk6Uv7
         /5pA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207681; x=1796812481;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mbURze32XbvHz6UmsEQnBURhgBJzNW7JBFXuBcQARQs=;
        b=jx3tIw7Q2mqqbIVkyMdPuqd1sjQyTmI0YSXtgiQxXKzsf9+eu842mNRCSVMBnusUJ7
         p8/g+tkPPvPpprSK5AvkFrlZRcY/UbMFJ2uLmGIoxxpwPNorXdUH+o2f6DXyDqHCQ9jI
         UVHqzlCd8kcKlRDk2TvcLUb5eO+cG9f5Jaqx49xbRW+bZRBOzOEaBLNYkD27fNVcwW5Y
         a5vNEQGuhjEJNBBU4HaOGbyye/GJksXQLQND+pQERgFmlo05AlBrgcxJ+pcznDGk7jbY
         SsxDERzDcM9LH7k39LJiQbtmwh8kW/NmQ+xEUdBDzIlZ11uG25LvRFaw6JawXQwjxkWk
         9J2A==
X-Forwarded-Encrypted: i=1; AL+hErFWU58e7s4mGwX1OFOPJhD+Wtiwnso07MKeLtSBE2YisruBGXROwsKCMlOnNI31wowfcPQafRXQza5QoU8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8smtL268yDGqjlqYSAT+0gqzeW0uJDfJ/MzSFuRy/kw/oAevey
	uIDfaSAA3b1PX+oqNodgWOPJ8xKYnS7Cw7dqh7amqam8+LSvqt+RR3OLlID9w3gwOkI=
X-Gm-Gg: AZFdTZeyAbKAn7FcLOzahPFkEHoa4+KLbvB/SwAHcUwZj91g1Gwq77bovNiCLoHWzuT
	ShDu2r8+zBW93oYntUAt7KrmC5GOxkWEUel8LFJ8+h6SZEG2veCLfvYjvGXjUqZIsSeAoEm5/6V
	0cZ7AfMa5WsxHz6epWXMyDZkc6m7qREEn3tI7nUkTEOpYsH/eNGvv5r/IGvOv3juFuagCOcYbyY
	3vy+MeOMhi5HHHCslXytjKfWW133OhfcZAS7felOgu1n3yN7zelMcNy6k/ugqTgylp8+z262A+R
	dpVe10VgE2Qq6P0tHWRxWMCHEU7LV62YVvVWj9yD/MDE5PX5h8L7r7byx4nGI8ehdaKVtlL6hK2
	s+VmqypZmUr/oR4lPsOJ8xCTPrMj2ncp0V6c2krTvlwQiek5FRWz/NLe6DYIYHsKvFDuyOCWQdC
	369VqAHjnmDgxeNEFngoEE3UsPEoHR5FX0QbNQLCeqN/P4D6fDXeOQRPUfUhWO+6kcBsx0f4Sr4
	eQ31uqWSrblJe3iqxDj2fHC7uElA5yG/oDCXwxl2FpKKuXj4k7Ah9woy5kc7C3cicySfOdJXuDi
	ThWywW4HZikHO9qnZSlRRvLno6hBFkj1y1btpM5voqxxNhLg1NyG1fgitfTCmxCoXZ76PjX1JkS
	1SAHHvQIkGa8JvdwUaUUzACDgGJL/YxPF75mi6wzhGsUtPeCXZp/8CPu0H0ktakpKLGF8q/1BTd
	ftxG8VGqig5rD87g7f06m73ElI19UJI9FF8INCY12AzN2njhacflavfwnjpLR5TI2ubA==
X-Received: by 2002:a05:6000:2507:b0:4b7:66fb:b092 with SMTP id ffacd0b85a97d-4b766fbb479mr57631304f8f.48.1796207681042;
        Wed, 02 Dec 2026 02:34:41 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-cd2f-cdf9-6b2a-3429.ip6.access.telenet.be. [2a02:1810:b422:d400:cd2f:cdf9:6b2a:3429])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm63682947f8f.19.2026.12.02.02.34.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:34:40 -0800 (PST)
From: Arthur Heymans <arthur@aheymans.xyz>
To: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Solomon Peachy <pizza@shaftnet.org>,
	Pablo Mazzini <pmazzini@gmail.com>,
	linux-kernel@vger.kernel.org,
	Arthur Heymans <arthur@aheymans.xyz>
Subject: [PATCH wireless-next v3 12/12] MAINTAINERS: add myself for the cw1200 driver
Date: Wed,  2 Dec 2026 11:34:31 +0100
Message-ID: <20261202103431.3727508-13-arthur@aheymans.xyz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202103431.3727508-1-arthur@aheymans.xyz>
References: <20261202103431.3727508-1-arthur@aheymans.xyz>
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

The driver has been orphaned. I am adding XR819 support to it and can
look after fixes, so take it over as Odd Fixes.

Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>
---
 MAINTAINERS | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 6e7b5f6beba4..3ee6e717bfc2 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -7209,8 +7209,9 @@ S:	Maintained
 F:	Documentation/process/cve.rst
 
 CW1200 WLAN driver
-S:	Orphan
+M:	Arthur Heymans <arthur@aheymans.xyz>
 L:	linux-wireless@vger.kernel.org
+S:	Odd Fixes
 F:	Documentation/devicetree/bindings/net/wireless/xradio,xr819.yaml
 F:	drivers/net/wireless/st/
 F:	include/linux/platform_data/net-cw1200.h
-- 
2.56.1

