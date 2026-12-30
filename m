Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798640111;
	b=wxBXK1CHcsuV1RvVpEyU1RE94VAsuo5zcqJG7r+dMxYEyfuW+nxW0GLYx458XR+9wpxZ
	 niwjKSL2FBSzEfpaMiWDg6J1hM5Fi4wq5Wei4wQ3p5eLDOPRX8we21CE7ouTh7cBOFzjg
	 0r2IhQ7So4UyGz3nUgeSIU7abTNGLXA9hCHb8YCxVnDZ8DKfkZFxeLc6Vpku3K6lTBJHh
	 ku8hgK2Rm6xr+SPaxhkNs0MfoWzZFXBsBKzOQo4hvYANIg7O07/bzdhWPIMNAP3mF4od/
	 QHDSElHFcqq0PzyC/BHQA4I5akeXMufZQR1JlbAX5Gs3FqXrKNtKThNcIj1sg7eBI7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798640111;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=QJs4UxsTeIlKyYA5sM2V2SS9O88YTbwtWvzAVoCq5lA=;
	b=FBYJMGbEjtCtHJ/hXbbEPOltdjZzeYBgDqqQeYvM1X+2ACu7mFtTHvNNXDMuhrbQTcvI
	 QsQF0wn9ZT66iQi2tn/W05sp4XLQyigDNUbtl6cgVsG399nRU0YkFb/OwNp3lCw/Av85w
	 19nIngp23DzwHRDo9A5oz5NUfn+Kj76HIjdQEkeKnnAfGmS5Y8P3t52l/c7TnQi+7Pn1z
	 FNY93vTBUL0OI3kO2P+7azlkOUTPKR81dsJgWjeq5qB6wikKzgr0xu9oLcc97JsTPP06v
	 Pq6jOWzoeSXypWbdLmS7tB1Y2NDIR+4SUu+nQ8pi32ZXIA1llbhkyvHNg+mYx5Pr1OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TiXbAije;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECFE1606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 14:15:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECFE1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TiXbAije
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-15ea896ddc8so8592960c88.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:15:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798640110; x=1799244910; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QJs4UxsTeIlKyYA5sM2V2SS9O88YTbwtWvzAVoCq5lA=;
        b=TiXbAije/2dbt9wYO2ZaFW50mA98+YSUL/5FmkzUUD3L/FB0X/8PeYZG1eF07pVxzz
         QkyAcr8Tw+2Kv2rkCp3wTq1qZ5keSZkY4pOlWQA1WiPmGDu6BBE+m1Wv6k3oIYMyIyDs
         n5gfbExl/cbTK6Gww+kqSV5EJvNX8DCQSzHd8jA7x68IzgZ2uliI6pbMdt9UVg+2oxTC
         S8iBbUSlDrzluEILDSiSgQsgYDs3aWlcojsqwQmu8M6S8u0yEckxmG2nibejtk8+qilP
         GBx/PJAA/iCUcd9PIq36svDPEpp5U+lnRz6BkGMNDULX55LYKgWGdmeqN/9+A7LgF0AY
         5OXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798640110; x=1799244910;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QJs4UxsTeIlKyYA5sM2V2SS9O88YTbwtWvzAVoCq5lA=;
        b=g08yC5Z0FPKxuVtc0BzoXkCBL/tAaODcr+dO2apLEznrfsbWI2x3nbmhywTsnVu9OB
         V/v8nEEclC8xPaERYwX4kyM43+pISHVRjdaEjTgaAE9fUb+GHrgfpBzYJ+AzPLrKgmzR
         Zmb/z15A073NC9Ak+3Ltz4hAgXNgr6u6Yj1I0Czx2l7dN88pA4HYKPjuMgdu8erB/co2
         hVctPuI9U3gQ21ju0osdRehReE8eAcZQGcrh4CC2E7B7HKu/Mox7VUGOVGZW5sRmL14W
         l5Dx+yvCVi2FhH0GZk88w7UgwolABqXQKoSc808YvJ5efzUbi0aLp33zPdgj404ljDSY
         QrGw==
X-Forwarded-Encrypted: i=1; AL+hErEKQ0HRr0oWc+RGWZ/ehU879ZtwQQ5kXg4DCwXlSYCCYt2eK5iL9/I63sSLYr0+dW+BKjmApuXKZ4p4zG4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPtfuiposdUoqjnxbEEihocnkt30cvJQX7EAiiQgL5oxQOUAma
	eKdEHx39woyZWk1RrjPqIuOJ68qpXaJHP92NACjRdk/UKHKRSiNb9qdr
X-Gm-Gg: AZFdTZfirF6QptTKK/1jKLmZGDjzWnRT+Tmyvy93ZhjYuCPzQEH/RvbwPImy9KkBwYT
	TijnLVdPjxiPRF45e8Uy3ym6wZSuM60HBo266rnc9ZwCTJKxwN5/uO7+dWAOL5aijW40n5HGvtw
	N7l2HRUrOYTBPm/Tp3vTTPT9EEC4eArGCqHUIRYMXSUTv8GSYcipif0hFg1OOVG5i4hFKYnNAlB
	WVE4q+HfS5fG6arHVRTmGTn7vW8ojs+U+XmqfLSSOo9nBpCL/N59MAhn15unKAQSuY4fhL0yyAl
	ALOn3iYxysF3yx4mioTW0LXQd96uR3AyW+Swqkl1/3Waj4+/dCxA72kdmDvkA/EBmoJi4F29IaF
	EL/ps8XZ/SBkkQcuDwsHTudw9IlvSEUmViDtelrhE3z+MVPK5ChkRT8L1/iTiiW9+n5nPwCGUCs
	3ydQWc4KznwdJfmpob1H3Nne6SyzTHPeAZ0HFEwRnjMrS8h5l9wv7QqdH/qvERutg9CdokXFkFl
	At/znVZ9H4ZNFbMO4yX6vLgZulik52xupDERxOF4beVqt5Ef8KDQB4DchGln8ywwBYrcnwpXI8n
	IupOe6HKmxrIqnd3wdcQ7XziUCvZBZCAd4HEdQ8F9p3GgYGBRrKy5aTT3XLm2KiwCOlyNV0mMOJ
	XT4kg
X-Received: by 2002:a05:7300:6d23:b0:38d:290a:a201 with SMTP id 5a478bee46e88-38d290ab644mr27085956eec.5.1798640109910;
        Wed, 30 Dec 2026 06:15:09 -0800 (PST)
Received: from predatorphn1671 ([124.123.83.182])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm87911856eec.15.2026.12.30.06.15.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 06:15:09 -0800 (PST)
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
Subject: [PATCH v3 2/5] dt-bindings: media: dongwoon,dw9719: Add DW9800W
Date: Wed, 30 Dec 2026 19:44:00 +0530
Message-ID: <20261230141404.155589-3-123v.mathesh@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230141404.155589-1-123v.mathesh@gmail.com>
References: <20261230141404.155589-1-123v.mathesh@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the dongwoon,dw9800w compatible string for the DW9800W VCM driver,
which is register-compatible with the DW9800K and differs in its default
VCM switching frequency. Include it in the existing DW9800K
dongwoon,sac-mode constraint.

Signed-off-by: Mathesh Velayudan <123v.mathesh@gmail.com>
---
 .../bindings/media/i2c/dongwoon,dw9719.yaml       | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9719.yaml b/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9719.yaml
index c87eae9ae22c..27c2ff4e545f 100644
--- a/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9719.yaml
+++ b/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9719.yaml
@@ -10,10 +10,12 @@ maintainers:
   - André Apitzsch <git@apitzsch.eu>
 
 description:
-  The Dongwoon DW9718S/9719/9761 is a single 10-bit digital-to-analog converter
-  with 100 mA output current sink capability, designed for linear control of
-  voice coil motors (VCM) in camera lenses. This chip provides a Smart Actuator
-  Control (SAC) mode intended for driving voice coil lenses in camera modules.
+  The Dongwoon DW9718S/9719/9761/9800K/9800W is a single 10-bit
+  digital-to-analog converter with output current sink capability, designed for
+  linear control of voice coil motors (VCM) in camera lenses. These chips
+  provide a Smart Actuator Control (SAC) mode intended for driving voice coil
+  lenses in camera modules. The DW9800W is register-compatible with the DW9800K
+  and differs in its default VCM switching frequency.
 
 properties:
   compatible:
@@ -22,6 +24,7 @@ properties:
       - dongwoon,dw9719
       - dongwoon,dw9761
       - dongwoon,dw9800k
+      - dongwoon,dw9800w
 
   reg:
     maxItems: 1
@@ -72,7 +75,9 @@ allOf:
       properties:
         compatible:
           contains:
-            const: dongwoon,dw9800k
+            enum:
+              - dongwoon,dw9800k
+              - dongwoon,dw9800w
     then:
       properties:
         dongwoon,sac-mode:
-- 
2.56.1

