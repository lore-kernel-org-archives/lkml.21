Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528258;
	b=jFjDvlaztMz9qOyQZIaKR5d8g1YhzWhYMSZajn/OnMrCs/fkZ69CrwAtRvG4Rv/g9WZM
	 b40YUGS6rhLO70xxAH5W/LQelQo5FbZv65bJ9oNVxQnU+KARPi2OwURtPJkKZ0W9v7PPB
	 IAEsTqkJqfjdzBkTo5cNgiGne7f7ekujs4kQwtZ9u87lKARO57OIGT8Px37lRk37UKDf+
	 FycABdwLJ6YzwGdKEmZSLjlUw+XpVgulBmhG2/H4ah3ISqOaKUGK3jRbiZhO0NcHgwk0V
	 hoS1K1AKnB8d66pkdRucNN/x4tx9FJ8k+LrHv8hF+4oYO+/X3k5uylBfbbzP1n/2RVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528258;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=AtXBQRL+pLzV4c1zy3tJ37M8yVkm+nXGWzAokHNjGQE=;
	b=AHvRdx+TjOVP85Aj2HjZE6wWmPEbaTwVacUC3uTrA9Y0KX0pUcu7ha7GWkH2sfxgmlNN
	 PuE0X4Rk19EuItftZNcULRfUAUtaJe7N9iRXQVHvMtDIY1EHMtFA9fR8+cuLluV8WRS7A
	 S/UdyuwW9EUAAy3EEa/rC0Z9b0T4bEIwZpDE3F4qpmlu+CBn4XeW2XwTxp8Gr3TRsLl7T
	 vxBNVpNAaCc7T60D3hU6iogDc+euVu90PS42ZWNoAj2Of27i0xuf8jNMMq5ge/bN6LW4E
	 0yDb24oq7/R8a+5FrrIE9blWhQKhwezJqDWta3jZyQ0QNuGREgogwzycxun6EsID/Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=YfKPMAhZ;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96952606A6B3
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:24:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96952606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=YfKPMAhZ
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so10284015e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:24:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797528254; x=1798133054; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AtXBQRL+pLzV4c1zy3tJ37M8yVkm+nXGWzAokHNjGQE=;
        b=YfKPMAhZSh5j/2e7QkTYi0cl/s9bgClUG0K5xKKNY1Sq1eV/rh+sNW1qOCeoB4w+NM
         /wPo+rj/N79+6rnTpSdL1/oujUN1xrM2nAbrM4mxTOi1eHZnGXYcepZR81PQ0QqIwl/d
         qXnUfpRmG8lZNlbUKhFnvF4fCwXjynoVYnOte68zTLvb7cArzl+f+oeR8OIMZT6eeLnY
         TFPizLPdymOltoPxqr1mjBFAJCRjNeQvTmes+fEWh0opaoXND0BDbVH6TEhupVFHcvEK
         L7iQEsNTQWYtu+q6A/C7bqNH+RYOrKbG1cgmGk2uiealz7A3IYvSQUPLnMWJr+gbl/+5
         3clw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528254; x=1798133054;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AtXBQRL+pLzV4c1zy3tJ37M8yVkm+nXGWzAokHNjGQE=;
        b=vgfxe7mC/Cp0GjyCNzlgV6pNhHKIZiSPCglzfk80mlGG1nl95fOyWY8YbplqBKAAbf
         CkyrAnNQFoDwHaO4ZFhZKzTfn2jooJ84qC6GaxL6HUY+vDL4K3LmgNabCjb3fQrO8p8r
         ssLSHaNUYyEZvAT3VA9dn+rQZ9WwQOvSlyDdQGvq1Mh9xGON7lecWrXvd/7NjuItqJ7I
         iEYGpkkLqQWDCcqdkodgJMCgs+nirH6sSbBRq9c3D2tfwlQzMFMVMBYp2ax40D8M4eX0
         CYgHFfOalGmgv9cLqv/AiXEEdlwSweeShEWxos9d4MhO2nKTIn8RZZISDeLX4WMSrVIS
         Wt9Q==
X-Forwarded-Encrypted: i=1; AL+hErHnlkA0yhuywYUlBH2q63P7CBXuqMFgQa5GXgJrxQh+tCZ4NotijfaFCyp+GRSI72Q+kmfVpz4fgDEsLB4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfc11WTTu9ukJRF7LG3mYxjQAJLvoDv/gRXADpR8gf64B/tCRA
	KMDdfWdZZ4cmIuk3hRtz68AhaW8koMuSHDmyQ/WADuBTMa8gn9FN8vL06VW4w/gjaw==
X-Gm-Gg: AZFdTZeClZvgJdxLZQcwb0FVaNZOMFQig8QttwdjlOvOWt4XSOomn689yV/3BNpGvjE
	BIqYaUIEP7hPn9qt5EGQVJ2wW/3weJTWyanTSj72lUVAWrq0fohj4oXfEmHbGHWk7eBm6tPsdvl
	CeCCSlTd1I2dAfEhE1QqUO4jY18MUENDFAgvwiG5pU3oy7RCcn/nKaWG3kFCHJWjnQkUaJGKYBa
	YmByvuAHPUQhuB8+/KLJun8SwLKNot1isGsiUxVgcjmJ3QcRN1U6xC18pEhtKSUj4fOj/wZcv2i
	CrHTzevVdH/E24twA/zur8G1g3W3YGu7DcFsxalCIICz0EYc/5RJPXUxsfdTY0ZhHqIKykUdmdp
	jB9YLONn5LO+5E00sUylyXmN0xoJCyG7WFmd3SyvUR4lvRa7xLwHZPaHAsDCigbK0D/nnwJao3j
	+xFJUbfMHkG0ZgfEYnf3bgjy1pC8hXprLak9hMu4+y0nv94NeWkVstlU0jjtljEWNby95CFaI+q
	TZtkeioKSO2stnEUSsTkqBFn6minMp5Qs0nrlT0Ua3bdibyARCOuq0Iyn0DcpbhBZDByMH/GvYJ
	vkNf/fhTrjIfLamAMLDffYbZ9v+88/kqgErpzpGlgMI7TpTUvpKaqA9G273l
X-Received: by 2002:a05:600c:4ed1:b0:4bc:309e:7353 with SMTP id 5b1f17b1804b1-4bd9e0a5cddmr48378975e9.8.1797528253965;
        Thu, 17 Dec 2026 09:24:13 -0800 (PST)
Received: from [127.0.0.2] ([151.241.171.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3712e39sm3531625e9.5.2026.12.17.09.24.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:24:13 -0800 (PST)
From: Michal Gorlas <michal.gorlas@9elements.com>
Date: Thu, 17 Dec 2026 18:23:41 +0100
Subject: [PATCH net-next v4 6/6] MAINTAINERS: Add HPE GXP UMAC entry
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
Message-Id: <20261217-umac-v4-6-5b09ed224277@9elements.com>
References: <20261217-umac-v4-0-5b09ed224277@9elements.com>
In-Reply-To: <20261217-umac-v4-0-5b09ed224277@9elements.com>
To: Jean-Marie Verdun <verdun@hpe.com>, Nick Hawkins <nick.hawkins@hpe.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 Po-Yu Chuang <ratbert@faraday-tech.com>, 
 Marcello Sylvester Bauer <marcello.bauer@9elements.com>, 
 Russell King <linux@armlinux.org.uk>
Cc: Tan Siewert <tan.siewert@9elements.com>, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=860;
 i=michal.gorlas@9elements.com; h=from:subject:message-id;
 bh=sMQkoFWZJpOX+kLFn+/TOsS7Xo8xu33+2Tf2vGa2jn8=;
 b=owEBbQKS/ZANAwAKAWKaksyA3pPLAcsmYgBrJBqtOUm3DkiWpNg14nK9ZRlFTwoHoHqASKz81
 Go8O5+ui1yJAjMEAAEKAB0WIQTgoC0bQQLz7jVH2W9impLMgN6TywUCayQarQAKCRBimpLMgN6T
 y3OdD/49jZrpnk5OiXgSdv+jxLRLTDLzdEcDXxGJBNrfKNxxN31o+KobkrAqSDdEpZYrUrjNfGJ
 XYzK4bkY5p5b84mabSFW3MAIrmJ7xYLMARAXD7mQPSGG5boeRt+Jbgc2H7+jD2tCFhhtFRHR/BC
 vT1ZoIp51aG/1mycSrQska2HpxilX0zj7l6N4tOfWvobfX34e5FjS64/H62eYGD8haa0rtL80/r
 kr3I4fJDrTkgGpZlzMrmPuCSFa0Ijd227PCcDkRMHN6RTuG179wM2JhY5ci3Th41a8tguwESlPB
 TeVxQkafoDBEGOxf3JjbIts+QpPeKiS9XZY/SwKYvHxdux5OPH9nVlkxSAsP4NHA2WjqGVbIkm8
 mK2ufijG+xFgACMQ4qJBBaRj5UthHUUkFrhBKLjhlwH/1jgopUmB5iefeIcqq/F55/EHbNZ2zSU
 LbXqhd/upBZLug1uVJaTsDpcXN/Md213/SIOxN2Dq1hswFMiMNNP93v04qCvRj72IfeFCAF+BLp
 Rxe0kPnqcENZXVFA0JrWtN09akKBbpUiPNhf+TCY4Htza+76FHs6RE9iGmzHq/kVjU0Z8z3kGCy
 ARutTB9ZRxERqgyHz69E1xRWXDQRIUES4Qvwf8z+CWdMZULP1VhMIE+URZrpIVF+VqrexRAcyGC
 mjrmOUXkp18orCg==
X-Developer-Key: i=michal.gorlas@9elements.com; a=openpgp;
 fpr=B4EB74EA41969D1140A4D1791596726986433F8C

Create a section for HPE GXP UMAC.

Signed-off-by: Michal Gorlas <michal.gorlas@9elements.com>
---
 MAINTAINERS | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index cdbc1350ce8c..46062862e37b 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -12290,6 +12290,15 @@ S:	Maintained
 F:	Documentation/hwmon/hp-wmi-sensors.rst
 F:	drivers/hwmon/hp-wmi-sensors.c
 
+HPE GXP UMAC DRIVER
+M:	Michal Gorlas <michal.gorlas@9elements.com>
+M:	Marcello Sylvester Bauer <marcello.bauer@9elements.com>
+L:	netdev@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/net/hpe,gxp-umac.yaml
+F:	Documentation/devicetree/bindings/reset/hpe,gxp-reset.yaml
+F:	drivers/net/ethernet/hpe/
+
 HPET:	High Precision Event Timers driver
 M:	Clemens Ladisch <clemens@ladisch.de>
 S:	Maintained

-- 
2.56.1

