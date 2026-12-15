Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335916;
	b=PWsFKqrKqLuReuAGzNySR3pKBgpsOAqmIWccBT+XCl5jIjuHqafruhbi+Cug/uAJmAK8
	 B0d+jezGnF3O6RGzgLZGH6BYWC1gfpwIlR1wGifhkMW4jKPDkfadxk32i1rDn6qzaWqFY
	 lDOljiaoInoWioYUJjrNTxSRgqGTqZODwPdewbCustv3sLrys4qJVbTIkC4/AY0pccMR0
	 3vdSjVqI/RewgNPh9AblnoEZYYoZ3hq8mcqqYjUtsPRt5MY4uEFbabUCD64bUSe7GQuY3
	 PzxqVcSFsulo263sp3R2WBiM5hjJBnfT/Etim1ipol/a6tGdopGEUGlRL3jQq2NVHaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335916;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Da+JSzXFu3Oiezv3Ea36QIb4khVHHo4R85+WIQ24pr4=;
	b=Zns1sTPOJ5vVtDu2Wd8ki/noZvkiZdqAW+WD36PRifQ/jxu8tFy6efLxrJCvjFBIj9P/
	 P78l95zEfe/1bppol2tf2CiJMspXUVH7wcsWvlX9GdtnZVw98DvrMRmPc1shbK7ojMLOp
	 k8PzV1CGA3FI9jpofn7blWNkqi0Af2yl8xhX12i/0LGAax+0rsU4MrJvQfOgA0r37OqKu
	 4RqTFYzhAEVTRA9ZndBGDtXJvNBhGuxvjwtDJ3PVT2FgJg9dv4PvBxeQ7nlx4G7LCcn1I
	 7kurpz7aZf7HntZrhXtBO7v9RcID/piDWmCySVygW+NXtexOvi2q1DMJEX52O6avUhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=mswin.me;
	spf=none smtp.mailfrom=mswin.me;
	dkim=pass header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=f1reZlOV;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADD74606A327
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:58:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADD74606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=mswin.me
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mswin.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=f1reZlOV
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c52640e8b95so122114766b.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 03:58:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mswin-me.20260707.gappssmtp.com; s=20260707; t=1797335914; x=1797940714; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Da+JSzXFu3Oiezv3Ea36QIb4khVHHo4R85+WIQ24pr4=;
        b=f1reZlOVXJrUSFlqlmwpf/0qIb2vPZ2fvlmbbgRj5ThQIg8C40+X7Xrq6/o5el7AyT
         kOqhLC/Fg8ewbAJEuv6Sl3rtY5U45Jp+ViQgoqtmyyU3uwyiobcflm65dpsHHNihtyeY
         olCdnaSpuLMYtOl4yXVMTBvZ59nl7ms5PCk+jeOOM5ZyR2ZUJqZ7zYOGGVjjWmUoIhmt
         QHw3ybUnsSa9RH8aaFC5BY8uZrqJccqgOv45cH0H+nYDLTjf6A9Fwtc1wS+8XZUWUy0o
         eqHxjco0BmggprVGWO468ODeQQWqSkLGNpMdDAvrXZ1Z87Vm/3b7T47Vl7zl1u8Y0791
         kj5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797335914; x=1797940714;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Da+JSzXFu3Oiezv3Ea36QIb4khVHHo4R85+WIQ24pr4=;
        b=TRhlFYJIOyqi22dez04kyu9c9wjKsgoNRfUXd4uRlRi4ziL053PZqNlQC3019r8M84
         J/EOUdKlQF91K2fB8zC6HS+TxxiS6QLurCDYHjy4dtBomNUrTzsZh/HElcpBnXixsWtK
         RhivdaHbeufVptpoEw262WJ/S/plBvrkPU9egbLOVhSGaJRWMJP/1UDuKgXRIZHjGCaL
         2DBvq4xP9G7m3y6OoL/lhRedGTjJuGJtkEEdxB6HSsslQQWMChBRxPseRyQFHA5FEVvr
         mBtvj35TI3nkttzEIJMNtvEh6PjSgEmiw4t+X41vmFWQzAAxsMT/CJ+r33QBUu0wPLo3
         wxyA==
X-Forwarded-Encrypted: i=1; AL+hErFMxY+wwM5C9kaznoraG/KIWzj28WlrsKws30L8+IvJTucIZ68m+fiqDPT/evbl2MYqfLRc7MU0dr0mOHo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGElE9QGVXbC6tfB8+KOxW/a4LFGQ0nttHFgKmqfvfwfOIBS6DA
	rcruXQm7qtbn4p3hfbUZeS1nDywwanKQPomwlMY0G8K3HR6YcTWXlT+5Wi7STEvgxxf5suzWhje
	Ed9Xb5bSS/w==
X-Gm-Gg: AZFdTZdfBO6IInIoHvFutCq+GNtydwJaoITTiieQH/lf4kT5/LkOv2VEYTmVgSr3su1
	unS+KRok1LJ4D3Lm0y4SmBWKObcmff6FnenA2u64cg+h4wL1q+SQgWssetha4p3T8u9n7BmcMgn
	f+JAgt3Yze3FnMMyz0YKFfF8BSkal4WZTxFS6tupAqpEp3S0slhv2mziy9gSk+dGtMvVyenJAzg
	Z0ncXhVZfLgWZOFNvufH+TvRWMijQ4W29uPnZ1wdaV5AaIVJ5z0YHa4J49wLcPY3PpU/KqEcFc6
	IpCdtdeitcGAO+S91mc8M9KWliJxevgt7og0T7lLAq7IkVWUVgM7EEh2Pq/DAlRJ4HSxueqz5KQ
	cbiJ85gE5aGR/YLhakiLkZj5CCBGK5gIKl5Q6jXVgCad0N/cbMqZvHfTqBZEOEiSh0fGGfWQjw+
	L1DhRAk3Gsn5AOTl8Vnqy1IEmOSctePW9LvHrSngjo37IfreIH24D2uBJKEaFS3YEyP+DEZ0fUC
	+9FGoUAmHdlOC4qjj1V6FoqjroPy1oE/bYuEXgjmDSNs8SWeQ0JUoM5q7gjIXrVV1d8aXxghu28
	8yMOHC0XgTJB2R25
X-Received: by 2002:a17:907:1a88:b0:c51:f6:216a with SMTP id a640c23a62f3a-c55f39b0810mr603486066b.37.1797335913366;
        Tue, 15 Dec 2026 03:58:33 -0800 (PST)
Received: from zephyr.guest.lc ([169.40.129.30])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56578932e8sm50511666b.64.2026.12.15.03.58.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:58:33 -0800 (PST)
From: Roman Linev <admin@mswin.me>
To: andersson@kernel.org,
	konradybcio@kernel.org
Cc: abelvesa@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	lumag@kernel.org,
	jonathan@marek.ca,
	freedreno@lists.freedesktop.org,
	robin.clark@oss.qualcomm.com,
	dri-devel@lists.freedesktop.org,
	abhinav.kumar@linux.dev,
	jesszhan0024@gmail.com,
	sean@poorly.run,
	marijn.suijten@somainline.org,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch
Subject: [PATCH v2 1/2] dt-bindings: display/msm: Fix SC8180X DSI PHY selection
Date: Tue, 15 Dec 2026 14:58:26 +0300
Message-ID: <20261215115827.1302369-2-admin@mswin.me>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215115827.1302369-1-admin@mswin.me>
References: <20261213102549.870390-1-admin@mswin.me>
 <20261215115827.1302369-1-admin@mswin.me>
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

The SC8180X MDSS binding requires the generic 7 nm DSI PHY compatible,
which selects the v4.1 configuration. The downstream SDMshrike display
description identifies both PHYs as v4.0. Using the v4.0 configuration
restored readable scanout on the Huawei MateBook E Go LTE.

Allow the existing SM8150 v4.0 PHY compatible and use it in both
examples. Keep the old value as deprecated for existing device trees.
The generic 7 nm PHY schema already describes both compatibles.

Fixes: fd5c9b3c99da ("dt-bindings: display/msm: describe MDSS on SC8180X")
Link: https://github.com/yhnu/op7t/blob/611f5f8640441eb3a9da8409017f96d5b84443bb/blu7t/op7-r70/arch/arm64/boot/dts/qcom/sdmshrike-sde.dtsi#L545-L583
Signed-off-by: Roman Linev <admin@mswin.me>
---
An OpenAI coding assistant compared the sources and prepared this
change after checking the DTS correction against the parent schema.

 Documentation/devicetree/bindings/display/msm/qcom,sc8180x-mdss.yaml | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/display/msm/qcom,sc8180x-mdss.yaml b/Documentation/devicetree/bindings/display/msm/qcom,sc8180x-mdss.yaml
--- a/Documentation/devicetree/bindings/display/msm/qcom,sc8180x-mdss.yaml
+++ b/Documentation/devicetree/bindings/display/msm/qcom,sc8180x-mdss.yaml
@@ -78,7 +78,10 @@ patternProperties:
 
     properties:
       compatible:
-        const: qcom,dsi-phy-7nm
+        oneOf:
+          - const: qcom,dsi-phy-7nm-8150
+          - const: qcom,dsi-phy-7nm
+            deprecated: true
 
 unevaluatedProperties: false
 
@@ -267,7 +270,7 @@ examples:
         };
 
         dsi0_phy: phy@ae94400 {
-            compatible = "qcom,dsi-phy-7nm";
+            compatible = "qcom,dsi-phy-7nm-8150";
             reg = <0x0ae94400 0x200>,
                   <0x0ae94600 0x280>,
                   <0x0ae94900 0x260>;
@@ -339,7 +342,7 @@ examples:
         };
 
         dsi1_phy: phy@ae96400 {
-            compatible = "qcom,dsi-phy-7nm";
+            compatible = "qcom,dsi-phy-7nm-8150";
             reg = <0x0ae96400 0x200>,
                   <0x0ae96600 0x280>,
                   <0x0ae96900 0x260>;
