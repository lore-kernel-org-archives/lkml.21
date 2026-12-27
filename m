Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798376088;
	b=1sftXt9vZckkuC9guzYthW+TYcf5HI8QwRwc6DvkGFOX91bwb7tsixWCwErn1AE49qOh
	 FsbBEyrc6dbf66qIL5Fq/EOD9LyCZ+Jbsm5ZCFra3BxG/MsQes1FvoKlIMaBbg5Sn+kpX
	 4EbmdGp/7tzHTQiQ7LamVl5XNqJ7NJlAbNsbO/7PuSXqQwdWYIe5vULLLqWfmyWdObJXU
	 /GuU4Tk+f307tyOLTHR47Mxd6+3YKK1Xd1P0t2sd7zdB+lChh89L5YBRmlB+R4m2mRnYf
	 da2/lFTPKsUfnzdzcw82EZ8bcApozYEs3Meyn36y9pIF1hXXVnIxjfViUEHJjRC1FIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798376088;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kqt/ojJeaEM3cDJPXpKbfMn0j3wQ4mm/8nddD/kuE6w=;
	b=ufvTXdP64t64OfGUPfd+cW1SdCcOkoPDgg6ADDuwnFSugapohJKBQs7IPmcozWQBWUlt
	 lTUgHmDydSG19bPjsCthPIwImcpW2/ejyOS1JJK+XxJlzOZ7S4Ener1tLiJx4x/kVMWCm
	 ZpFVx6iFWUm2jKACxmNNGyEDncLH6L6lwSMb+Sx9ft8yRj3iph1Drl7MLJsBLZk6pdVBZ
	 LsXhjyeu/60lAa00QVuO2NM+/szzWZP5JlZ+PO+6mvvuwoTCGV5/qjiJoJahN7n3LgDUL
	 /IW3uSv4SE1mzXxJBMM57BjLk0eW+ckvhhaKPzo6QlbUAt8pggflU5a60fwNRcLdBiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cxRlakWx;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D325C606A323
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 12:54:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D325C606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cxRlakWx
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38abd922fc3so6998820eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 04:54:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798376087; x=1798980887; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kqt/ojJeaEM3cDJPXpKbfMn0j3wQ4mm/8nddD/kuE6w=;
        b=cxRlakWx6+K34bg7Y3p0muOG6C5YSEDGFkTaIaHxCxR1MIMdqtDcMRHsGrB7sQX/Px
         a4lDUnGxq/trjaMtvYFZGL6pIJ0or+iU2lxGefWsv96UGtTwzFqgSRmn6a3XZD4FtMcO
         1SDkZbZhdIcHq6vdej19NuvRJdCon8tiLIAxW2uI221SOscAUVJVieHH/ZmlxghKS9mn
         /ABcwRPwrs566eBidtmS91sXOVsT6rxiholkP5ZzIm4h5woruTm8eaCCW/BbkzqZLHMN
         uHz4C+GbO+kWe+Nnbdf0AtU6z35wpW5Ng0tLdzBqwLMV0EvXOL4nWmb+uCdzHR6+LZ+o
         AaWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798376087; x=1798980887;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kqt/ojJeaEM3cDJPXpKbfMn0j3wQ4mm/8nddD/kuE6w=;
        b=l1ZuuYCQk5QSLubLl32AWHt3yJGXYK1hkyWTrVBawGtYJoAhyXmwMk6o+kO9qrpnAJ
         l24XTUp4xZ/2/H3rht1c8SveHjJDEsAkM8/jGb/L3XBfgOoFLRISTR3awaT/MQ+WRwRW
         EyDKxCxm6HI/fpz7Ea7ryPgODFer1iAF2GQ374ITJBh7zc7xVtCFQzORifp+WxlzKErx
         xf/N/WJGD3yd3K4KIGhCRSDZO98TVKRnrQYw6WCDLDOb5aP+tHWrEhnZSbWIVMzOR5ju
         SjKquSffZwJZp6Jfg8/QKogNQ7JNj1lehYqUJE93YR2oAzdwgPKz8S5Z2dVs+tXtmCxF
         hMiw==
X-Forwarded-Encrypted: i=1; AL+hErHuCDRRWOtpQJ6adxeJIC2PJ1xYvsg1MXKBh1Txtn8QBJng7HfAVH78RiL5+cE6Dch1o2naS2UOEjHftHM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbiFWYESOAi3YkJHWRvtUwhnlw8POvNthxMV/8I0cM/iBc8OVb
	bGQL+GvMouICgAh2h/kbKn8s94TPeUS5Yd26miFm3SED/wfPdKk7BbiL
X-Gm-Gg: AZFdTZcmBMgnL3JjKOs/5qVNMpjRkuZd773nPRf7dIvsEUCt94GepdJuPKHdHKcZnVP
	aOxcQQDCAHgDUjj9xOigxvOGJjQ1Z8sUYZZA8y1JkqdRsCGyLe6kd3sNa+3gIuhbXzkuXYzYYw8
	OTvouvQIqh4CaByhnLg/OP5Aub6UziYGM2+eFDIPbt0V3XAFj2sst31jMsvY/T7m8TGKyaY1JrN
	FvKXZC0iplQzvXBy36VVgY8XupZ15UVKkFljV03MzrUKgu3F9ktwjNnBW+2AIWpCDdLIw+47M0z
	r86NxFKf/Z6BYO+/5rPzRM8yJZnJKAKFfJh5noV0rkv1/PyFb5U6HujSupqfU+TWw/ggWKXPf2v
	nQzAPt5C1co9ozHW4ifxKXcO99WZ+0ykNH+ezb9HQvyS8ulYWldJURo4Jsj+zZgxzbjh4rR1zJs
	95jA5tHILOb7Ih+lQthd6cAL0rIziQeX4iKCy5XiRx4QmTjUKsVt+9f0nqzgvkE+uK0ZPRwEIJS
	lDqjjQd2sBdnSdZicZWcSn48dxGGjBqsGlPg8c1ZOye43kevQfnMIR2pTauTiRMEGE9Ymuy+Auz
	Ckw84KwiKwnpECg2biMhJ7XDudeNoFqyoiCzz/frW+DzOD5tI/LGdZIwbtFFhsz8KpUWCyDlV90
	ZCwARsQ5Ps+mg2d3SFEMqODBT68rkoNgDR/Z7J+Q9vo0IQkbPGItIj2f/UBMehAU/LlVU2xIKP+
	LxCllVg2l3AGl/GYmwckxG7HF/d5Qz+Lc=
X-Received: by 2002:a05:7300:2d07:b0:38d:1698:8bd7 with SMTP id 5a478bee46e88-38d16989053mr18633345eec.23.1798376086828;
        Sun, 27 Dec 2026 04:54:46 -0800 (PST)
Received: from rahuls-x2elite ([117.250.205.36])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2c04302asm26284273eec.13.2026.12.27.04.54.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 04:54:46 -0800 (PST)
From: Rahul Pon <theflyingrahul@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Douglas Anderson <dianders@chromium.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/4] dt-bindings: arm: qcom: Add HP OmniBook 5 16
Date: Sun, 27 Dec 2026 18:24:29 +0530
Message-ID: <20261227125433.396-2-theflyingrahul@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261227125433.396-1-theflyingrahul@gmail.com>
References: <20261227125433.396-1-theflyingrahul@gmail.com>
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

Document the HP OmniBook 5 Laptop 16-bf1xxx, a laptop with the
Snapdragon X2 Elite X2E84100 (Mahua) SoC.

Signed-off-by: Rahul Pon <theflyingrahul@gmail.com>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index d659fb00003..df6f046a38f 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -213,6 +213,7 @@ properties:
 
       - items:
           - enum:
+              - hp,omnibook-5-16-bf1xxx
               - microsoft,surface-laptop-8-13p8
               - qcom,mahua-crd
               - qcom,mahua-qcb
-- 
2.53.0

