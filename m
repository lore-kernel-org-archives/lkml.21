Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797915158;
	b=zjyqoIuCwAL0GcaOIZi3EwV4CUwhvyx04sT43DOhxEpL31bU0VZhMtUsQWLHv7cb+hYK
	 6XNBh1vXxD6m9qxk9vRyBiHvzqJwwbTI4t/GsVnU0wFSEt4G/PkrZruzbd7/bUcJR0pXl
	 Oc69JP/xuN+yj3ytawK4yAQhoW6ebsJwms3iP1op7vrDfJw/iB+QJ6ug4u2SNU1P604pX
	 6xnRh1defjMZ//EH4uCQVF2qytDqSOZ/PNsflY6dToPNVV+sEegk6Ev6a17AQTZQ2CkHN
	 hhE7sdFiyNtlG5R6+qSapBQ63p+Ear5fA7jv6edGL/levV7qzt190ZA7muL9UdH4KRg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797915158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=gNeOE5iZsxvPuHjN/kcvjAuTbPBUwlkQ9+wr1gPMBK4=;
	b=BuUyN7Z2ohUy6J9Ipyh3aixcDL3jAsdFhwBKyi1Cpe9sHCpUnoXlANg83mHNHvEyigEl
	 YoisylZ3mfyeaHlDlFgoeoxAWv7cT1n1GTLt/WUNXvGASbJKQRPM6jH3bAUKO4funTTPG
	 oQuwGSzLMcRlvZ6XzBb4KWIO7dam8tHSHE9yiEKLGS0YdIZijaVVzqCvy3LfnP8lYP+mU
	 efill7CxiuOGc6+hs+wwj1VZV22u58SSIWShHMwiMdkuTJOT0g2vzt64iQ1gg4HQIyFOG
	 yhTqWjVvEHXVkYzD+5BpRSdg+int2RG+5lUWMCaJ9mhwQaYvwgcD7/VYemuWXdznUHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XKlCR5y2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D6C8606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 04:52:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D6C8606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XKlCR5y2
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6bcbb79c939so401945a12.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 20:52:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797915157; cv=none;
        d=google.com; s=arc-20260327;
        b=Uvn8NCiAvOK8ewEkrOB6d0i71/77Igd8MogCywwb2wGOhkDsEj/IyrCSAYbTRR4TC4
         C4APmorrMjT7ntk+ET/dJqe6zlKE57nwCpnc+bwr3yOcJh0J9G86VYCnkld38h/6t4IM
         /x89JU+NrK2YPBDNUcS/hpD+wNNGdHpuePBBl71c6j+kGSzZOMqK0QqxPtsO59jSKlx7
         zYco0DCAR8VfxvDmv50FDWYCbdJ59LB93Gx3Qz3Mr1jZ2YfifqCGqNhdMRcIolotUMIC
         TvuGBsQKU9ZC1qCY6CVeMdQDLNIoXna4l3wLFA2zpkD7I7FD0x6hVCBq85EdHRidF2r5
         xSQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:mime-version
         :from:dkim-signature;
        bh=gNeOE5iZsxvPuHjN/kcvjAuTbPBUwlkQ9+wr1gPMBK4=;
        fh=deTZC8PEaQnHyHO+otmWz8qrPzF8nZaZyvmcFd36ZEE=;
        b=UGj5Ea3D7Gk4v2WCB9I9LiblNYX4MH8QiwnMPkRyQ+uTdxSIUCX01EIQoFSXF6c82E
         vdQJ+xfgFhsu4AwA4nbWmriFig0SGbPoz6frHk7lZulDsvhjVdSDIUyaMSQ42pmd3g6v
         +Lc4c1bAsSIJqFekvpuRKz+FXlBWquxFRMBUYZPJqVYFnpKxpInANwW0W0e1b/8DPCuv
         xcu1Gfg56qVM/CvZE7Yf5+dw3Lmgfs/SmoNZwZYj7wz7Z7UM7RlWW+Nq/8YXdX9MLTWQ
         EUgn3CFLsHprZo5BoNOtQkIeQsQBQn5Y5R9FrxHcFcW41VRuQQ5GH5l3PYnPqZpC3O14
         +VOQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797915157; x=1798519957; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :mime-version:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gNeOE5iZsxvPuHjN/kcvjAuTbPBUwlkQ9+wr1gPMBK4=;
        b=XKlCR5y2QVgBNkk2Sf0FhjY7TQiE4YyL+W/1GQoQr+CgETljixo2wtJZ4oYaunIVZm
         eMl9pEyO8I+cvwAQXKKJY7TJoQQH8Kh0LbLSwncPlYTIw68I/cmzSKcIadndVbwsBrXv
         DeA+1UggATIZ3uKTmn76sLFRmk8mwreNCnFEve7kq315E6pmHxQ/ArLBdL0sLtCw5vfT
         qCDHfgTnNgRGdGp0k5IPia2CL/Cc9RzEoAH5wrori4ZctTjYzbaQ1VKsTO1yG3SMMv3N
         +tojlhHqMQKYRQOR9hKjNMmVk8OZFyC5MiYfPrLMeUiOnF+izpnM5oMxD7bnQGjsJCAQ
         fBYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797915157; x=1798519957;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :mime-version:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gNeOE5iZsxvPuHjN/kcvjAuTbPBUwlkQ9+wr1gPMBK4=;
        b=P47Bk9ev+hWcgI0EabRmac+WIQPX6L0u3wbkiJkI6E6PmLSdErSgS095upeTmzs1CD
         Iu4L1Uu/zP8Ps98qb3Q6A4ky3rmYfj214MzbKplLTI6MW1nOOvBoY1AKHhCxj5609xtD
         JTmq32b5pxJUJzDO60hewAUWUbw1dbQRaX45Xl/bvLxzc65FNmMmeBoPzPzH1+3LGdnA
         fyYIZE04aOdNLx5VKmzxoumulndumnfjn3EjTrWYu4yUiV1Ff3M6qNSnqdr6R3cUsdfH
         Q5tQFq59v3G/xH7CxCaLm1Vp1C/EaqSvJT0WK74i/OSYlNMxiBhwyu85zvHm35NzF5tI
         veXA==
X-Forwarded-Encrypted: i=1; AL+hErFkO7GxxGik7XS9me6QiOZxN1Sb5jzQmW4mJljWP/pOOu/vOeWaegD1U0I0/edpAHXgNeXodIjlrm5zIBk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGhs/zCTk/V9AJN/ZeBVZ0bcClnIQdSHPyDxwFSq6+0z3YJXRSo
	BaKCcRHlh6F+ISLqSFYQPEt0Rq5BB5sOgvMx6WR463U1uBFEopJKGaxBFXcisVxju4uhZHMuPRL
	ftMLis7qeij22FVzX4TQpPEYn4XkjqcA=
X-Gm-Gg: AZFdTZd4luWKT4+ff99xZId1GzC0Leu/X2/OCWQhu2FH9ckHag/+TUGyI2swuReeMPG
	IA5awIkPUVcrordV5qIemCO/yrNR7E8B5OXZolPyBbLn8HSSZA3Ww3gTdizqKQAmydvurSdzUtW
	ASfLRI3jSZcoldgTx8TF8eDWQYdhiDkO35EeZIRrdk0xnsH4utNZN31+hCHdjsUmXFY7ypPd7hG
	QzO4EflboBFTU9RmC7yaj7lWI1QHRmy29IskOWdnk+IDMDfzKGhNCHdrZktbgiuFuxm//xXSOdF
	+jkP0iSVgjBXkIkks7XGGA93xOXXS15KYHPUy92tSMyDOnXDf83erFZ0YhztHafIs0a/lth3F3u
	rk7KpZ6xgAn7IJShmmAw/kdEp8K5nTS7HwLZOFyT1laqlau1yqIHFsrAq6nUGA/bWTasngu1Q1p
	WIvrObnPmdRjXT6nBUjupUFMZD9pBxl50yXX3nhSYS7YzJDv3VSbwTr45fIRq6RhvRHjcfj/Fwo
	twqkMstaLGD4dwdcek94REj8vilwKWQb8YecLdyyx5mAd3x+bhnSBSvCVMbmL7EgVr7rITJMBHT
	3YmFnw==
X-Received: by 2002:a05:6402:2b88:b0:6bc:ab23:9489 with SMTP id
 4fb4d7f45d1cf-6d2ff4efab6mr434804a12.15.1797915156723; Mon, 21 Dec 2026
 20:52:36 -0800 (PST)
Received: from 407408718192 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 21 Dec 2026 20:52:36 -0800
From: Coldboot48 <fpestudios48@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <CAKtGcbnYUDf-4CTXs--XD-bOLEf_Rfszgg1kHAN27LXOYn+tJg@mail.gmail.com>
References: <CAKtGcbnYUDf-4CTXs--XD-bOLEf_Rfszgg1kHAN27LXOYn+tJg@mail.gmail.com>
Date: Mon, 21 Dec 2026 20:52:36 -0800
X-Gm-Features: Aa3M54puqFGQt2ZwIEFkIbQDdF73UnDZgk3iwjxur2lJxXyTUnWEnc1E5SVhTKA
Message-ID: <CAKtGcbmRC-HKXRbcCF8PnZAbXy8i-RhB6=UZPsFAK1thTeGK6w@mail.gmail.com>
Subject: [PATCH 1/2] dt-bindings: soc: qcom: pmic-glink: document OPLUS OTG quirk
To: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Sebastian Reichel <sre@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-pm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Document the OPLUS-specific boolean property used by the charger
firmware to require vendor USB properties 17 and 24 before OTG host
mode works. Only boards that set this property are affected.

Signed-off-by: Coldboot48 <fpestudios48@gmail.com>
---
 .../devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml       | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml
b/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml
index 16ad4f5..60187a0 100644
--- a/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml
+++ b/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml
@@ -65,6 +65,12 @@ properties:
       The array should contain a gpio entry for each PMIC Glink
connector, in reg order.
       It is defined that GPIO active level means "CC2" or
Reversed/Flipped orientation.

+  qcom,oplus-otg-properties:
+    type: boolean
+    description:
+      OnePlus/OPLUS boards need the AP to set vendor USB properties 17 and 24
+      through the charger firmware before OTG host mode (VBUS output) works.
+
   nvmem-cells:
     minItems: 3
     maxItems: 3
-- 
2.56.1
