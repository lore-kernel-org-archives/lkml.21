Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797157569;
	b=sLmkg7uvzfDbnbkrUiLlpw65bLtSgslwa1EfSGV4t4JOey7nDkx9Xv7dU4uOEUzy0Qgv
	 I1cuy0E1Azstv7d4tyMwmaZE6fXDUx+SrRpkHTsb6UHjN6tUX91eRuUFQnd/NLSJ0OMhc
	 OyN3+hk3SngXWnnCvLIBtttxztDSdnpwPW3vLeIFmKuI5cakg8iq8yQ+kY/+dmYDZgsUp
	 h771S5KA3OS8Q/VCJSxGVBh81mTn3+NCWp0q0ZFHi4I9sPKL+wLqFi/ELm0lqN86oiX5K
	 aTc5trxvFfXMgK1iDMrtxatVs3y9BXwXPHganBFr/qqBlb8X1bdtyr2vdoNlQi30YXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797157569;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JBGlUp1rQePubXTpOqn7AqrgbMZvjo76W2CYUYqxg8g=;
	b=a/O/1tL52CkneeDBnJepmRJ0N+5fEpdKwgO1BgALJ7ub2VAWBrIlFzCTVF4aqf9BF57N
	 +Gb9nwBfy0jeOhjLaeXIlFxBuMDgP+xf0dtRscTCwKZ1K8vmRuj0l3YNByTi9161bWhNG
	 Mm9EnjCLjC4H70zsMcApOEFdr6vV1QosoejdVhUZPuX8xs5U7VrluiZ2FwlhMBYyL6vlM
	 pDXkbycIk/bX7rwqunRfHByKYtt1JSGTtDzblSer0+gd/irl0ucEq5nuznBhHVxpFqrlo
	 Ait79ez4hVpt3o2zAutIQu5AOos69us8jaT/gJGWd+d+gz4RizsXdey6dRTdB0UusWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=mswin.me;
	spf=none smtp.mailfrom=mswin.me;
	dkim=pass header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=SI99MaGg;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DB7D606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 10:26:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DB7D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=mswin.me
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mswin.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=SI99MaGg
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c521de65d01so387529966b.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 02:26:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mswin-me.20260707.gappssmtp.com; s=20260707; t=1797157568; x=1797762368; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JBGlUp1rQePubXTpOqn7AqrgbMZvjo76W2CYUYqxg8g=;
        b=SI99MaGgOBqy33XDvS6B1wdc4MfkQrkLQRW9t3XEXH8qiMPUKFwZ3Y0jvVR9KCGtyg
         cnWC5gyMXEbps18OyrlPsKxcw6fqlz9aD4CeuCv1S3l1R1i0tZTSq6oKOgRPWefbLnW+
         U2GsMjMCpyuWbYicXg1XcipCnUPortGUinWeN52y01pza0YtWl8UBmV3A2vEuEHg0+K2
         1v2FIMEOSjClvEwxn4GTsWIAxbBU00Q3ObmcxK2gdd8fg5FTXJtVcKSwHlkjp8BZ9mZZ
         46qd3j+vpkHp5jpKYd0ZB3eei2co6Gh7rTreF/DaA7wePiM4mUeP78GaExMq4EMZ9Bgh
         SAyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797157568; x=1797762368;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JBGlUp1rQePubXTpOqn7AqrgbMZvjo76W2CYUYqxg8g=;
        b=rqTPuaD34NnX1uPyYl7wsaJgoBo6sAp/26TWnARMsuWDWlf2Vk+nv6LV3sEPumuHqD
         CIiBFS3cwVNjw20aCM5RMf+6hfSpRmKaBIn8eXvLCpVu/AFE0+w+Ft2/3ghY7nFylMeY
         Dacorp9DfKjpHeuh7vukw5eLaifl6cCd0bZ7bHKK2De5UqnHWdglYbZNG3tIjNvYTODU
         TjFVjqQRV1tpGl+D5UnN3Et8SG5SRdDI7treZ0mCKfjB1ZTcpT2hnuI3dwecl1tTAe6M
         729bVxTSFjOc2qN8FMfcDPjs4r1238bVRjQk6752ybWwIHCuU2/eyypSQDJQiN2vdYMR
         FAQA==
X-Forwarded-Encrypted: i=1; AL+hErEdW8yNjNtjLgbdmLQ///FuHhjfmw45PNe6RcsGxtpNrlm4NFGkwNdBSNTqVWtUaIjbl9m2z2dWIy+LjzA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHENUt4zuUK77O0CoilUYaiUbDOdvR/9kxTtCxKh6E+vw/DQhFB
	92KVSMnd6VRy6VoM77tBfewXx2m2alkboyZQjKtwwqMYdJzL61nSuYkueCm8GXV+S+s=
X-Gm-Gg: AZFdTZcDdKnfgx1kfm7BbgFrFpKv+i1jbEiv2gPKQbP3WQ670DDQeZ0oc4NgfDNvS6q
	Yc5bGNICX6LOTUUEFACo8AEc7c9zaxqG5r8oTf9JY0DD3b9lWTxZxTUSbBINGD/loUpcYdYp8TY
	z767DVFnofZAKSO+1+V+btJPbWHbLo6dFqEY7+Rb2S7CoMJmmNa4W+pIICjCZcFD+li4clm0kaB
	E8n302gKLE0TOddIDm43CYHH09aWW66Tc1DXfe2tBzoQAqFiaKWeEiWjY66T11/1U0OwkTAYkhj
	1HaQdJ7eDRTRHd3j3+B59ZZKT5UCoTsdEy06c7DsSfuGUsOqm6NLRBrjRiuTMH8/UOweQgWIJe4
	cynb6PTid6ISTMQZ6yNOk3ZSbSB3+Xfwe9LRI/1pN/6E9HMWDrR5PDlFUaKz0U2LLZvbged9bDj
	z8pUDzRRpXbHKbQKXg2dMw+ZPcEyCY+tJJN3td+ydFVAqLDMx2BQiUGJ2i0Do2fld9TwLbgE1rU
	p9rchEghWCWkauo5XixTlllcN1uIcdKhrBukCimNUKWxcsiQIRFcpyZ0Wq9fVCL3WWZV3fVjKje
	gtZv4WUFqdYDY4OKFLhBdKkrPA==
X-Received: by 2002:a17:907:d0b:b0:c51:e671:1263 with SMTP id a640c23a62f3a-c55edd67c20mr229386666b.14.1797157567587;
        Sun, 13 Dec 2026 02:26:07 -0800 (PST)
Received: from zephyr.int.serkovo.ru ([169.40.129.30])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017b6811sm53230166b.49.2026.12.13.02.26.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:26:06 -0800 (PST)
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
Subject: [PATCH 1/2] dt-bindings: display/msm: Fix SC8180X DSI PHY selection
Date: Sun, 13 Dec 2026 13:25:48 +0300
Message-ID: <20261213102549.870390-2-admin@mswin.me>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213102549.870390-1-admin@mswin.me>
References: <20261213102549.870390-1-admin@mswin.me>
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

An OpenAI coding assistant compared the sources and prepared this
change after checking the DTS correction against the parent schema.

Fixes: fd5c9b3c99da ("dt-bindings: display/msm: describe MDSS on SC8180X")
Link: https://github.com/yhnu/op7t/blob/611f5f8640441eb3a9da8409017f96d5b84443bb/blu7t/op7-r70/arch/arm64/boot/dts/qcom/sdmshrike-sde.dtsi#L545-L583
Signed-off-by: Roman Linev <admin@mswin.me>
---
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
