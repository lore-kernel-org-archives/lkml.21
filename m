Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798010483;
	b=IiLlgIBNO6/oMrccrEIqKFzgOwKlYwKZ4ztlgeRFWAQ14aVYxgptGvgFDfs7flajFNnV
	 kDryD8PpCe0J4OYtXbqirvqVD+3wQ/lyKfYuZRu7zXRMb8F7NYozCnQevRBUwsdyB03t2
	 q8PdzziiFuiup4nPP3pEMM1mhsmZXWwpREqdKUCB1rJIsaT/j2mROv6LLiA7lrgxVv+go
	 bRoJSVXWmjSasSqTI1R2ju2uZjWubWEcaqQJnScgF1UGFZA8bIxAZ9/pCsB7d27gEnyvV
	 H8uotwizs3xUeiQ1rLwirU+g3dMMTEgD/NDJUIRYRSoL+W0A/ZDfFZoeOwzHbnhRsVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798010483;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=z0Mf5vLxZvGi2ja9mpdE4NBX+s55eFRxS/GtW69hzF4=;
	b=NdYl3cYP1mNpmeth6Ox59t3SXLI9gS/hx57+AWQobYvumS70HMhYljQWRouUENL0GQzK
	 pWanulgAnFWsmc5iI3URd8U9IjyQeHGe8WmmWpFiefZ4iPxNEGT121Co7Dg0P61kWU/dW
	 WI0FHIA5uDqF8oi4M+flnoVw58tLm5h/wXBzCA+yEllzyhXrzpnuqJMmBwax3viC92g3S
	 vT/t7O6aFWdnRlIhhuceF5rUJnWvph68YZMKP2LHSRoxD4zytD1gliLro27ClS6MdTyjW
	 ospBZ9gFTeLaS4E3p/KwOG36bEhO33gQtlpEwSOxrnfLmqaz0f3MuCeCEoBLkB4Qa0w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qVzTVCGx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 200C1606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 07:21:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 200C1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qVzTVCGx
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6ba12b00c76so1654725a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 23:21:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798010481; cv=none;
        d=google.com; s=arc-20260327;
        b=rS5cdtLEFXW/Zlj08l6UTR/Up9AkVjDMXr8NdqKCoc9gVEnv6Vuzfb8qunPUkcdwl5
         zR4rIhhVbv5RjPpSGlD80COmx1BIH6L1ZqDojhARQk7fJrb3YpL6g6YscgSJ2L6pu/LC
         ZpdLcFoJV0AiVUsdnHBsYF8ZCR8YS3IizN2mRUNFfr/hIES5dKjPXAb8yBl0ChVllQU1
         B7NnbdVD5dZT+NufD+BluanmihHJvn+pJc5+z3E8UoYhnfNQjATiVFRvUkAzEvtegNHQ
         hQjbPPm+BtLJd9aadVh4dy5KBkrtTXchnJdUPs8liafKsZo7pJ0XivBigVvmnIT46lsI
         gfmw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=z0Mf5vLxZvGi2ja9mpdE4NBX+s55eFRxS/GtW69hzF4=;
        fh=KR7yop6LnjqX4Nufs07/wfGmxix1DF359ELSMIxCwDw=;
        b=gKloJMZmFPTqL9T3atnrRlSQKXyXFrgbK131bqXD7k2buO8gjI6HsLeT1bCkkCTpUk
         OIommOaO+ET2pKWPQwgxGGPlHHf5FEK7h30XMR90eP/P1/XEVQK2r2AbO8IWUPcrUQPY
         +aMQsI75OEPi5WXPoWyU6grZ3Li67GV+IPpC7SoS9QI7Ky/fuHOj7u1ZlXUezRc4YilQ
         bhLGMApYPQ79rybpjhqm35hssJIocexgBQoAA9bPtpY/Wgz7IemQDYTiFve3g++34WKm
         0Ize9NcE1M1A4jxfECPkW5Bjd5aaIApftNh2FtNTLiHFSYOt0+m8dKhs30xy0j4jLEQ3
         Vj0w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798010481; x=1798615281; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z0Mf5vLxZvGi2ja9mpdE4NBX+s55eFRxS/GtW69hzF4=;
        b=qVzTVCGx5B+Hed6o4S9IklXRZJfML6llTvaQ51Vv987LwJpTMMCT+g06Exg0JpYCFZ
         YZahunxeAfDF1tUD9o0nLxfckz2g26+8GYUvpiPz9HKw80EyqptxjSXOAkmh2S41PpMP
         HlL22XFy/98XkDeZTGKJcPd2zoyMV4inhP4w4nqQntbZ4A25j4jwRtncqUQulzRZRsBe
         nw7HffAcSsAYAS9YQAi9KgCiu4QXM2+3uPC3SxiHGbRrqvQ41wVlhJTjLTRQi42v8TBl
         PdKOSEx0cQJhkUNWXvOG1K6sQyEWRe9KEDJ8bxuzzf6K3D/AGUDwVq+2BTQkdt9bkiIO
         j5LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798010481; x=1798615281;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=z0Mf5vLxZvGi2ja9mpdE4NBX+s55eFRxS/GtW69hzF4=;
        b=Yk+V84DjiBvkmKrfcmXRdvR8JyEgF5BF+fbEX3TXzby4MQOd/pfQQWF1Rd3Mv0nGA6
         twtIiM/NyS9R/IteM06JULbUGPJUm7+taHdYZJLVvIOGkQXUhhbxIy6l0YMYZL2jtHWx
         IFfhzBNrHM7YD/BzkmipYon7WcmHMgQm2GStux0izkkMOvAcViSkO2zsjGfsmaeCaP4T
         gLJcV2F1qdn1kc1UaMCA9ZjAYdTBKlBZjf9YDpO2TPoU5X9RQvtBQcInmVjb50mckQQe
         Vwk7FhWrCy9aF2Z7dxKkinDQiAg2Z3nid8MQucXscorZegDR7U+IrFEX831vhs/mO4oz
         exbw==
X-Forwarded-Encrypted: i=1; AL+hErF/hX8OKGSYrfgmIDOZjHuTyzzPkKtPwU35lhQllNoXjZipIAkF+81TgnAj8l2HCo8mw7zIAF+eLn5M/7A=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWKk/OEovOt9fov85NVjjY6n2f+Wn1czfdyN9PvZyuPD861iVY
	NMN1ItMKJu7ePB0hqBpeL5yNlpliDWOBpCh8Uii5whnI1pKeE1S3Wto9ZT3f7K9B7nxMefBqqKi
	24ClHxI9v7BIO8CNwi63uD7yLARP8h8Y=
X-Gm-Gg: AZFdTZeGEoNDdOlm61sRkbkcCyvnRV0icBPApE2St/dm2vpsD3PvOaSXc1LYql0IgaU
	VLQDC/fWYT5oFweX05WTXv2ZEzbsXrWKpXd7JU6HN+lj81h54rKfNTmXUt2gQ/mNzOA1HXFhG5Q
	Kf8Rnz0X+IViffIGWZiPqj19sxhnQnc1cgcobjtwxOyZEbkRzvF5ZvU6fU4XQ+CtcCTTfwfxjK6
	1W+qleqAcvMhuxc5TncX6XrQUlvpkYtiqL/uv0NglsX/i+ArNCjNNo8OFN2fF2Dv+eaO9v/m594
	GldhXWW+QxSUCuWsznmkYKbcKWuEZ3yfem67XD295FVUJ6q+1dbLCCyePBZFkauiYKRM9UDyao1
	ZpJK8MlS3DPsyuwDFAPS+TT90mrfLAnaLYESzbc8WlzDDDwdPezderdVS9c4oFRBZxZ6hmIrBJG
	m17P94+EHq+cTnRl+2LHelDWkasXrOuoQZpCUo6ht0vL4O7KEKmI/VGHUYO/JMFDdn3mwqtnuaw
	woOFOCy3hlkUML46vR/EJKQnDquX+TrRQRwH+yDVPyCh512evjQpqUELNYPtFzPRhm0+U7kqveI
	s15cQQ==
X-Received: by 2002:a05:6402:c4d5:20b0:6d2:bbaa:a75e with SMTP id
 4fb4d7f45d1cf-6d2fef259c9mr1936370a12.13.1798010481386; Tue, 22 Dec 2026
 23:21:21 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAKtGcbmYRfRSFY=AFrnkiVU11tgRM1DZBz8FzHz5Z7-1BEJjBQ@mail.gmail.com>
In-Reply-To: <CAKtGcbmYRfRSFY=AFrnkiVU11tgRM1DZBz8FzHz5Z7-1BEJjBQ@mail.gmail.com>
From: Coldboot48 <fpestudios48@gmail.com>
Date: Wed, 23 Dec 2026 08:21:08 +0100
X-Gm-Features: Aa3M54pKsoWZxJH0HzIvMU3WVfECqV-z0zSYjf5y6QfTUDSNl3KIs4P-f-Zt-F4
Message-ID: <CAKtGcbnKB6QhkfOtwdnwqa6=TNjb3X--wDSJZg-Qtg3VpBUOwg@mail.gmail.com>
Subject: [PATCH v2 1/2] dt-bindings: soc: qcom: pmic-glink: add OnePlus salami compatible
To: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Sebastian Reichel <sre@kernel.org>
Cc: Aditya Choudhury <mail@inferno0230.in>, Abel Vesa <abelvesa@kernel.org>, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Document the board-specific PMIC GLINK compatible for the OnePlus 11
(SM8550, salami). It selects the OPLUS OTG VBUS quirk in qcom_battmgr.

Signed-off-by: Coldboot48 <fpestudios48@gmail.com>
---
 Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml
b/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml
index 8ca057c..6e17c48 100644
--- a/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml
+++ b/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml
@@ -46,6 +46,7 @@ properties:
           - const: qcom,pmic-glink
       - items:
           - enum:
+              - oneplus,salami-pmic-glink
               - qcom,eliza-pmic-glink
               - qcom,milos-pmic-glink
               - qcom,sm8650-pmic-glink
-- 
2.56.1
