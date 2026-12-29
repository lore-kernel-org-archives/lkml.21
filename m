Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798554352;
	b=r8w7hRyFkLWMSZgakJno/XdtPj4gcTaeh/lxOg7+Cf/VhMFchwYJvyI1uquR70219lIr
	 rH6G/pkJxhVmWUZ20vkgnQeqix0BsVqrxCcLW1hJ8li5HgJlakC/zQeJsppf1+d8SojsC
	 U5wP2J4D+Zj3xdEtcJa2wy2C9yQtICyFoQsDnFgmTSTewT0lUti9yFyqCZL3n6Tk5vZ/v
	 0HdtuUxPh40yOEwjXugTSD/Fu93M6lFi0hkqRdmU9vXB4vxtKxJ+CLmLYwOSmkJ6UaT3e
	 HLyjV32TngW3IE6UzG6OOKFIUXsh0K6riMqOuyGlxzIo8+g4cSxV86rsfIyp+eregog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798554352;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=6UcFd38FgsNArBthueP2v3+iRcaMZzNzEvGWtfahe7o=;
	b=r+vE8NesoqHdvFJmV8VKyAAyCOz6fM9SDL4tniHL+sHGFCUGzjHy2enuiCX39kGqTO+d
	 SEruJClvtswoEhzSdlNraXJhXeu/uPl6WlMiC8azVRRQqA0oxveD1fYWVIb5agctcKSo/
	 Q9+PSnkS7xxIOMmaz7BScBPQVLaEsCHGzZnSRMA+Je66RFYXiMY8SOM9PvXuDynUkyNvB
	 4tQZL3DfITiSpij7rYBJMRLIQu23LBkPXGY7B56cOmVZ6LJoBxDSqHUrvy6MCSmCDrHBP
	 gd0jnLsMEx7qM9vIH+Wz9D41KwO+fV8HLP/9ntedGDZblPpAvPvtcRrl1JvMAmOFY8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ec7Y9Ebm;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9068606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 14:25:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9068606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ec7Y9Ebm
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38d03109f4cso703244eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 06:25:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798554351; x=1799159151; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6UcFd38FgsNArBthueP2v3+iRcaMZzNzEvGWtfahe7o=;
        b=Ec7Y9EbmLamh5HfXzIxG40sGEJyfZ3FYB1FtQCRg9EcIPP79CDCJxC2kD8Sr/47/EM
         czdr4d9k8Fh7rObjiRZb+t4Y4Cf26jAVG0zrZogC9iLgOLT6a7zXKhKe4517S5gH1hIM
         5thFKyjToH7Hv/CLazBTzsTP+ahVD2rz+ySBkGbn2DfodI9fONw66LulDmwciWPzA932
         Y62/WlKaJeavojpIVacDZm9B8o+F5gWrhpqrYEbxLKjDojNTahAJZZ8ybpyX7pgBwm7f
         psTU1/dULiHWYmdamyIP7CydXYYiOvqAzlkuEv7g7Q2wgfX/pza6fwlWvrLmb6bO8laT
         hK1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798554351; x=1799159151;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6UcFd38FgsNArBthueP2v3+iRcaMZzNzEvGWtfahe7o=;
        b=Im32eeKXyjGVU9PN7sWwoouOMGE9BjIbA4mXH965lKr/JxL50+fF14T2tJv+3FEwJg
         rpxJKCzzqQTOf73lEMV0HKyu6yhYnYV+sy3Ok+TZi6Mj84adhI11es+F8GTohEAtkKEL
         QoIpi9G354uf3r4KThZQ5A1W6FnfsnuQMHD+2nqb+54ASZmbPBEvkyyuI+IqZHT45ztQ
         avwl0bSvzpHkb9wfHQo0w1Tag2H/vCpZ6Gcgb7MueuJ67dTYlWsRQYzOS0liobShihia
         cPIR6qkR+JqFnyU7Nz5ea67mBRDpGD8pd25FfpasGQJrVbWrK8kC/we6dEi1zLZLq1Uv
         dwXw==
X-Forwarded-Encrypted: i=1; AL+hErGnRoDwRLXttlAt5u1do9v7QodtIlS1goYdBi723KogmxFnp5vbsWGUJJSoH4wcLTin73pjgiDgY7GfmN8=@vger.kernel.org
X-Gm-Message-State: AB4q+uG77nh0H5XmKbklQhpt23QBcrMGbH3SNT+JVvysOhrYRS02+hXR
	K8MZhsyphqmJs1DTxGGS8Jmd/kXvJXi2HoVv1LKhpVd7H+FuS7zkh18h
X-Gm-Gg: AZFdTZdcVp0kZMxICabLbsp8CwNyLHeuI7wQ48yT9dZj7+xDMah4YYw7LPGNS+ilLq2
	BAofjWEuwqatR5FZbFKCz2+9uLzdMyBnnR2XZmhkubw8Lwbi599NyuZMttTJ56nghekceuslcFW
	RVKzsm8WasQt7Fl9KYMpckvyImMS01GXjjIkn56gVfMOevO+nCEF71MJUeIAmpXDeU6o5gDmTHP
	PnJjBgVFdpjpTAG0E09IJQSUPESaji8xU6aBKQ7xNwM4gTCcoQEiGKT3Z7HJ+PhXcwlMK93wSTn
	aWk70+rStjq68qfmna4ulaFpIjghYD04rO+Os0pPJa2jhPzWNo9TUmLdH7QjCqBSsiAgZJPsLrk
	Qn/jom5t6xdQNIpIyUf/t2bUIvGabQtz10hPn37KuoOcm5koxJIwv7KBaY7p5oh4v9RTDCDmSPT
	VLzD7BBa6EPfid4M7L4l80cW4sG8pzG9PmXFNfJAoLuNeif+CoDuRyX6Tho2FT9RmM9Dd4Zqtv1
	sCeEgxb5YWG6czCZ9P6htZJN3Owwt3qeLUfXw6XnyOc8OIoafTlg3SvoUuiWcEc80ptttao5j6a
	f1xeeR7wgvPGipPfwR/sbFhkEnjG8/o7T2Zu/hJV8U33nkD7IsDg5L2bhok=
X-Received: by 2002:a05:7301:5f07:b0:387:4ea2:b362 with SMTP id 5a478bee46e88-38b2783ca19mr34051601eec.30.1798554350840;
        Tue, 29 Dec 2026 06:25:50 -0800 (PST)
Received: from predatorphn1671 ([124.123.83.182])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d047cd103sm74172698eec.0.2026.12.29.06.25.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:25:50 -0800 (PST)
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
	linux-kernel@vger.kernel.org,
	Mathesh Velayudan <123v.mathesh@gmail.com>
Subject: [PATCH v2 1/4] dt-bindings: media: dongwoon,dw9719: Add DW9800W
Date: Tue, 29 Dec 2026 19:55:25 +0530
Message-ID: <20261229142530.553993-1-123v.mathesh@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229091725.345469-1-123v.mathesh@gmail.com>
References: <20261229091725.345469-1-123v.mathesh@gmail.com>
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
VCM switching frequency.

Constrain dongwoon,sac-mode to values 0..3 with default 1 for both
dongwoon,dw9800k and dongwoon,dw9800w, matching the 2-bit SAC field at
bit 6 of the MODE register.

Also avoid breaking digital-to-analog across lines in the description.

Signed-off-by: Mathesh Velayudan <123v.mathesh@gmail.com>
---
 .../bindings/media/i2c/dongwoon,dw9719.yaml   | 28 ++++++++++++++++---
 1 file changed, 24 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9719.yaml b/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9719.yaml
index 8e8d62436e0d..0b1f51e5603b 100644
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
@@ -69,6 +72,23 @@ allOf:
           maximum: 15
           default: 0
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - dongwoon,dw9800k
+              - dongwoon,dw9800w
+    then:
+      properties:
+        dongwoon,sac-mode:
+          enum:
+            - 0   # Direct mode
+            - 1   # LSC mode
+            - 2   # SAC1 mode
+            - 3   # SAC2 mode
+          default: 1
+
 additionalProperties: false
 
 examples:
-- 
2.56.1

