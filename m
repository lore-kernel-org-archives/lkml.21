Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200116;
	b=VQKCV/OvDm6puZv8r5kPWjyMavKmaadUflerWs60weaGVdJrm5Y8bGx8HL/2dKG8Emwx
	 5PbovS0VhQPcNttck9ZHc+eOzUaSWi1r9K4bTQENPe790F7rRDSGCa7XwUE+LuZ+UagK8
	 umQnh8yamLCyYAyjFxGlMUDMubYG0w0wlKcv3t1V1ou0LqNncIvSD58nKtiFPC2eUlccZ
	 e6UEhRnio/sm7F2B7KGFt2sq+xiNZACW9EmrYDWVro605kAwLe3FVD2pf5z64GXd7zawn
	 Birnw8y16nyyegu6ToRfHLZdKDc/zmB96XoglHRDvzYmEVIrtx0C/D8taK+T+6mnOoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=31zPv5AiZEBECp06D8Qc76nA+WB9Yx0GCyZMlb5MX/U=;
	b=TCtQGlhZWdaOboK57M8Aqsyv+OovTyZcaGBH/OITPXQtw7ms0Ao1hK0KdduY85ofXHYa
	 RLZiKrUmcf7VM0wah8PUyblC3hyexsFtUybX56DqfJLdowVinfXnCriBzDqiZtkC9EP2Y
	 I9yKoupkUXHYLkPvC/VbgXmJxJsngoUaeSMpomLRX8Xqre5ofPbXyq2zSoE0JbVdHn3gK
	 rOoiOHQ5s/AXA7n1bSw3FyXsFI6haRK4I1hwJSxFEdX9NtYcpZ/keVAFYns0wmDObsaYc
	 XvxRsz8RojOCueZGWAqbLpvCzZBesXeIE29Ydp+r1LPOGWeKcH1QPhiEkO/ExETS3jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GYiOZD4d;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9035E606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 08:28:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9035E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GYiOZD4d
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5bbedcdbeso2778284c88.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 00:28:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796200115; x=1796804915; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=31zPv5AiZEBECp06D8Qc76nA+WB9Yx0GCyZMlb5MX/U=;
        b=GYiOZD4dJ1jnb8a5q05wJYd3bUZZ3+EXL0ySEXxDWfBQbkga6Gy9gqOFaXKYaO/Njp
         4LZxEqLo4g5c92330sVMYS6R70tutF1egZFMRZdC65DNt5DNELXxTGGQfz7RyVTXbNSv
         f3NLoUDr2ENlQIzsGj4rrXnu/nnI1tmM1Uxa3ef5aJZo0V6ykMzXxpwCv0UhEPfTELGb
         4AEqSrblht09Kjhbn9XHevuiyVN4T5RFkTwhSBEYqfm8AKpl5onRC+SavRu5yZn4Wa29
         1zRJVsMZkrSwcZBqj72hYOyYOLLZwa/TZrL1vCfZpOg7/NJrPELPuClJMjsvOAD2DXq1
         p7nQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796200115; x=1796804915;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=31zPv5AiZEBECp06D8Qc76nA+WB9Yx0GCyZMlb5MX/U=;
        b=c4RHszSoLZNcKArDRjQpHIQAQ+2IO3YrSUSw/3n12OSEp4sDhk5QlVp85Ie+zWMXJm
         fnuJGrDqtlkYWY/exOOb7vYr//HtGOg5MFhGTKANLbGLO0qOV6uuls9fy/+MOUZZ/EMd
         ZcOEWn0m63iGZxqhqzOAz1zveLGYR6CbsgW7fGugUnZKOF+uQ9uQX09wyedsjMucKl/K
         h92GYGjvHAqUvvZ8aesQrz2z+ZogfpFuMlTIG87TjYZyWBmn9PDL53NKkm8T5v2q5c05
         0jEmcLxNNfrkowsVe0tM4OxNebwk5JYxroZeuvVIOSskNcgRm4LWVZD0dk4RhSm2P7W/
         ohFg==
X-Forwarded-Encrypted: i=1; AL+hErGHINRSxpjHQ14PJiLTOurQ1zN4kpqgYjWDt771g82e51aAsFlRGOgQUqLEXgexm7av803Fpw0QaemgzIQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8jEAPcThOWuZtWspThYCHjiZY0vnHf3bvIY1zqpSfcykNmjVLI
	e3OtwydvjpDiFOMoumAB1EDaatGaIuqxFFlF25vVfS7IFmRyt+K8LkMim6VgCgp1
X-Gm-Gg: AZFdTZdS2Fk8cm1bh+Fql4WTMuBXoqSBwjkfXCPtddcecKnzp64334w04Mm00vxziYD
	JX/DOBhLOAjNUE0nyU7WJzdu7wZ2f9bqEdaWR3KqkYK6w1cCsVR23eIB5NzGQtPZ8ruW0yqxtYx
	hEuD0JKr8desENs0qAFy8Jb9OPpfbnopQE+eWL4o11OMbaakCX4WUn0XBoZsWj1HSQSYnYuRoaf
	gxKEKts15UxwuaJFMpye+4DW0qycaFYgyWnwkiMpyrpiCKk55nXmZoJENVJbsBsN/oJCoJo0wOg
	lGx0/xIadAls5TwQzXGS1d1+Syi5R0p1Aw64K7ZjSh7Il9+ocj39KxtWnzUebuECXF28l9ckFLn
	aLHt07l4S5DrxPw0wnbQUDSgOIItLWGgC7xxAnomsEI4H7vqUq3IBw/gYaBC1gIwT0ctPQdTbwS
	kFweq049JgsPQlGOqilLGDXlzq+iLHVha6hIRrQG3QBxpMTWHO5/uwbIVJFiwdXxq/W/X4ux5ed
	IkJqUEVw7Ewagp5QJf+sjWPDqCajIDgdvz2GWPFwidWFrcxim55PyrmqxU0OnW83FMcmoMdRVoQ
	1gL4NTN+xfgDPT2926hw+w7ZHHGvssu3o6Ig7T7CMC6JX0gQ6Wd22gYcWhIstclC
X-Received: by 2002:a05:701b:42d4:20b0:15c:1679:1cc7 with SMTP id a92af1059eb24-1b556903393mr41283480c88.37.1796200114499;
        Wed, 02 Dec 2026 00:28:34 -0800 (PST)
Received: from prasanth.alps.lineo.co.jp (vpn1.lineo.co.jp. [203.141.200.204])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55681301asm91558185c88.8.2026.12.02.00.28.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 00:28:34 -0800 (PST)
From: Prasanth R <ragaprasanth@gmail.com>
To: Peter Chen <peter.chen@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	linux-usb@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Prasanth R <ragaprasanth@gmail.com>
Subject: [PATCH] usb: chipidea: ci_hdrc_imx: link to usbmisc to fix NULL deref on unbind
Date: Wed,  2 Dec 2026 17:28:20 +0900
Message-Id: <20261202082820.3764321-1-ragaprasanth@gmail.com>
X-Mailer: git-send-email 2.34.1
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

ci_hdrc_imx uses the usbmisc driver data in suspend and resume, but
nothing keeps usbmisc bound. After usbmisc is unbound, its driver data
is NULL and the next resume crashes. On the i.MX6Q SABRE-SD, with the
USB host port runtime suspended:

  echo 2184800.usbmisc > /sys/bus/platform/drivers/usbmisc_imx/unbind
  echo 2184200.usb > /sys/bus/platform/drivers/imx_usb/unbind

  BUG: KASAN: null-ptr-deref in imx_usbmisc_resume+0x34/0x2b4
  Read of size 4 at addr 0000000c

Add a device link from the controller to usbmisc, so unbinding usbmisc
unbinds the controller first.

Fixes: e14db48dfcf3 ("usb: chipidea: imx: add runtime power management support")

Signed-off-by: Prasanth R <prasanth.r@lineo.co.jp>
---
Tested on the i.MX6Q SABRE-SD with KASAN: no crash after the fix,
and both USB ports bind again after usbmisc is bound again.
Suspend to RAM and resume still work.

I used an AI assistant (Claude) to find this and write the change.

 drivers/usb/chipidea/ci_hdrc_imx.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/usb/chipidea/ci_hdrc_imx.c b/drivers/usb/chipidea/ci_hdrc_imx.c
index 282314eea..af5485e1d 100644
--- a/drivers/usb/chipidea/ci_hdrc_imx.c
+++ b/drivers/usb/chipidea/ci_hdrc_imx.c
@@ -170,6 +170,12 @@ static struct imx_usbmisc_data *usbmisc_get_init_data(struct device *dev)
 	}
 	data->dev = &misc_pdev->dev;
 
+	/* Keep usbmisc bound while this controller uses it */
+	if (!device_link_add(dev, &misc_pdev->dev, DL_FLAG_AUTOREMOVE_CONSUMER)) {
+		put_device(&misc_pdev->dev);
+		return ERR_PTR(-EINVAL);
+	}
+
 	/*
 	 * Check the various over current related properties. If over current
 	 * detection is disabled we're not interested in the polarity.
-- 
2.34.1

