Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798012766;
	b=dRfPr61tzVWByuGAeUMhdI5zWokM3qTBTGSS0eGfozFuQHa/gVtNc31gqRXvFx6Zp66a
	 G5ODO5lP/FSc16jGS2BqSMh7PVJbfQ0Pyzua16x5nRSDZjYTrDI7whHEh9ylB9REqnk8y
	 HdR6jkXlr8IamwKsZU8xpcXfRaH2j8WvR4C2rtwfKPa2XPqUZdxkOciSKoXcwdrPdAI1U
	 YbAAg2Kl529irqK6ZE4qZpzENvCMW0fM1EC7ji+86Fr6nafSZGI9+d2Jk4shTbr+19YG9
	 rHSH4kzc6oFn5iz3FfD9bKMiwZ8+GCZweL9zEEw+Mxx2NrY23wDfefWE6Z/5ojOdYPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=z0Mf5vLxZvGi2ja9mpdE4NBX+s55eFRxS/GtW69hzF4=;
	b=UZDhcsR5ANK/C4ugwCG2Cf3GlcevT1l0AuEQjE2Zi/lQeiCXjHivHwBk+V9AfkdOHSRZ
	 Li1uwSvMlitP4lO/9/VAB2AEvuNPbmA1l6Bvra6hNbCOoIv+ewAAY+kqFKeHnSV2B5rYU
	 a3r8qDJopN7DrJanr+DSQlS2dF98vGiIQtojHdM+lQjd50O/COTNhrZ2dt2NjtT2uIHs1
	 BtTMsWuOuZ0Ru0VrPGpqxcI67SKT1xrcAMJxUYhlgqXOdthWOPzj2KU6uGGq/xeAALnYH
	 yEfuPojXus9DVFdgM0BpzhQL2AgiZfHYNnfrWyF8LWLQ8s+MF/gX0E1kPcDsQ5j4RXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J0f+oBR0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76A1E606A336
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 07:59:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76A1E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J0f+oBR0
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1cbso3115662a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 23:59:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798012765; cv=none;
        d=google.com; s=arc-20260327;
        b=hNHw5m++FPLYlX7yafEJZL7L597s/NHFifjx3ONeW+AC3fiwFlSWi5bvyjbqCoZ93b
         JGjZkNJtKv2ceX1/mdYUYRt9Z8LymisVTz0yxm9P5ZtN4xMO8LINkvDYF+nY3lQgDbHf
         mE2jrwGWRrKPptelqWMdWd68+DiWDedI9aNTtZjJrV7me9Yw357/3C9X11zleoyBqBIy
         jP3khhNbmA7u9LxKA4KNzSgznmfByNMvE5wEZOm0JhGCohC9MV+O6RkDDBKCoUU5h/cv
         hrM7SbGCzGO5/WG5n+riofRUjUlPF6vl5L2sL1lj9EGLUs0s/jciQW7cvJ+/zOJyoGfj
         gHig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=z0Mf5vLxZvGi2ja9mpdE4NBX+s55eFRxS/GtW69hzF4=;
        fh=9E0wlmA0HdrxrjH+6xsUdLQOci32H3Sr7uoR6iT1P/o=;
        b=sJyhW1lfWBnPgtPjA+Uave8biQnKo2XCvBP7c7wg8Hyi1MFItf8s2Y5tEguIFbxhCu
         +4bnWbCwj/wQuDsljAOyNze3bb6Feyh/+gAM3p4YTRwgc3n7l0/g6KVfyzTKx0ThCA34
         O5HiEfzentD3aPqjAJ5vFVp1UpkhezjuUqjGqZyWQhk9ElJYr7F40Wju8p4eXuoV26Yp
         3FBFYNUM0NXuH92eMzSvNvFW6vQ8CCI1hi+fIVq6+BPc9dt8ujo+TVJNukegprBZQTJw
         yTLlzVmnRuXMScSUqf/YZ27Xsjn6wHE1d7dZVVhfIQXySKKAZrHZ0fCTfxd8YaTeUER0
         d2yw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798012765; x=1798617565; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z0Mf5vLxZvGi2ja9mpdE4NBX+s55eFRxS/GtW69hzF4=;
        b=J0f+oBR0LoiUMQf6sQTtC4sGh2U7fPx2PdzmRRaVXbK/sKtYvxOGFDydIKkW+x/LVZ
         pFjK1kkGbaTl7ca/pCIK1gRkhssYAlqa1YOEt633R9HXAD7pNuGEAjFyw0tquzKsbq/1
         T+Wyq0FF2bOC8sgvcZbIAbGnQL2aHPMBtO9Wb330N/ZO6DW+QZGjPoVNi/BcbCOuN/bp
         GPtqwWTdh8qSulZQX7ygwlIWGhQECM7JqaKEwrviL11ARr7lvjZ7wPkuCwKFGg81qEhe
         GL2sAFyT4AHF+URIojaESKoqtqJiwPgj5zYJCC4sPgvA3z8ioxfz9WuFu/ZTaRP+l21m
         ps9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798012765; x=1798617565;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z0Mf5vLxZvGi2ja9mpdE4NBX+s55eFRxS/GtW69hzF4=;
        b=Qf5wZYm6QVaJ0r+7zbDxE12cbQO8gWkJJ73UbXiYBTkl+ChxDx/Mp7RTvSiuAHmn4p
         ZIDTiaxLC34XuSit6vJBalAkoYHszDgNy+q8TGLS42PyENtZju9SlogeVZ63NkHWPbsL
         4dJbKP8u6gTEz+eZyU0J4U/xLsMpJeFla7PMFJpN0+0f/0sazExxPG6Uoc3p3bPUxOWP
         ErnGbc13zNcbx2v1bcdVfIv8Raj+EpHrTckFblueyxtxXdrx4rqzsY2JPnBioW9lELH5
         QcR6bPKwLV/6WHSsU/WSAZjFY1a4TTKfq2W1B2mw7VPsSuAxXWnUMHzDuZ8oaVY58scP
         sZXg==
X-Forwarded-Encrypted: i=1; AL+hErG1+JrQg/FYhLxoetXWI1OCAPxvGSV7X4v6i07+27Kt8GK+1LXV/SaK6UHQylr65xvnWBD5ERwNfDW05CI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtn5JpRnDTkCQ8TBHX22UHcdu2P3nlWodQOae2pyNE4PYoVg96
	fb9oyX8X5CHQbyZ3+NDTU4Le3dstUm/HgEIfzV2DhXqJxnUtWZWxlyD5AcDB2O649OX0m9LYzh6
	MxcgFEjuBUfsAnZ1iWB8nHPXKvGV+wC0=
X-Gm-Gg: AZFdTZcGOcnj88tzESmUC9p6W854ik5FjY1XrIZnOz8cu9+rjji865wcZomEoud23DA
	CRnPDVhXVYCU3wrgc10qppMQxPCW5PkBfnsBfqvbu01bb1iSEPlRLuCn5e4FilAt/XjufXV9xp6
	pDiYu0Nc492emrSW42JIlIsFftTEi0Wc4dZ6dqEKNedxhU5Fvtw5bg63/sOqmApy5jpTXK0F/Gq
	NtyBK/SU+GW7GdedgJYMtEH/wyGymKRvuM6jpj3zZmyfDbMT7KmcFRBWA5NWbScpu8SENIgfKml
	aXoFnc/aqNA+ruRObmTvjZgUyMoCbaFe7QbDkXG7giKi+A3K4Pjr4npZZ0TsQeA8eMLxk1m+DLp
	8ZkalwyApYT1LZWTeVJHM13D0ymMuHzef2zs30qNYM41ZBtoonQtbJMUkb8f0BtOKqh3U2UJ3Ry
	57TkW+2+3a7glPjMyKgJXNCvKEDP0MGPOvH4VS5r1WhL1wbgQ1ixEzVHrX3V077Haz45TMryMBv
	3D0LdaPFwgQojw4FZYoDTouKxVfGWIdXcXVnQWxRosOLCN5+cIrRwY/olrEbBvqAUAiZ93ujAgw
	0tgD/g==
X-Received: by 2002:a17:906:9c93:b0:c51:34ae:dd7 with SMTP id
 a640c23a62f3a-c59e12c0d32mr401373066b.17.1798012764801; Tue, 22 Dec 2026
 23:59:24 -0800 (PST)
Received: from 407408718192 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 23 Dec 2026 16:59:23 +0900
From: Coldboot48 <fpestudios48@gmail.com>
In-Reply-To: <CAKtGcbngxnS2k73hFMZHUgFivpVanCuvx8+680tQrdMogqEkCQ@mail.gmail.com>
References: <CAKtGcbngxnS2k73hFMZHUgFivpVanCuvx8+680tQrdMogqEkCQ@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 16:59:23 +0900
X-Gm-Features: Aa3M54rop9fwlkYiw2uarICdM1sozkjB0anuRTGFdDXbocYXnqPCgwgXDqkWbeo
Message-ID: <CAKtGcbmKm4DYM48uySXtKws_LEYzSQsgRoDYZ6VGrCj6aBff+g@mail.gmail.com>
Subject: [PATCH v3 1/2] dt-bindings: soc: qcom: pmic-glink: add OnePlus salami compatible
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
