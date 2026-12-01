Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133153;
	b=cnINUEJKf2WM9YWAxDWRk7ZHiQ6dodwpvxr92fUY7ljEMlAAjjzw+zkKzXi2Wxh0rav9
	 JPpbks5gSNRUswWdirYrc706lP2Y4S+98e+XJeRdyMXew/Nj9+sC//1aRL2lQkK9fjte8
	 PNm5zn6oHveFbSA5ZnMstGKoSkuI1s4mpzkWw0a9y6U4iJQaW9WLRpYhdo43MgVSlVpGz
	 EZzCC6spZ+7Saq1AMD3kXAbaTWHd0x+X0ZD7guvsmitp9N5PgD+FG4uZ2NQLky7hIuSiP
	 zLqNrqxNhMl4nF/bKTE+8V/YjAtqAqFTd6Jjxe+b/zrmJw24QUtgptVVkX6anpbcPkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133153;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=AZbalvr0RZKV2CHqgY8md5UEm/BcGTfETxormN4SzfQ=;
	b=2LTAcVGF9CcCNoEsvwJiEG9QPc3Mmqmn/+TPQljAf+RBder2lQcHvPVsJOWmzn/VaDdJ
	 34FdndYQvkpA5KuGIggSZBc1pX2ZoQ5kWfItSRdJxocBH/lPEO3cON3EFN3Mrks/yZIJV
	 RHxQLxaTQP2bpkaEklyH1zxXcZbDOEOOjRQebotEi+WrMM73XtEQJaDHQwPhmdMoYkyMH
	 7Axef6cIDJ2ib40svLo1ckggxyKIRXWQlfWenoZ4lpP4boDPUKxUd3dEHN2r9iAF2XT00
	 Zvvx3S1maIs5AlsDa1hES9F12NsaErgvPMB6iv1S7R1+r/YOWQwAH2bqsahWDlXSVtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vnvbp2AE;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67648606A32A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 13:52:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67648606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vnvbp2AE
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-386c71feeeaso9142284eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 05:52:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796133151; x=1796737951; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AZbalvr0RZKV2CHqgY8md5UEm/BcGTfETxormN4SzfQ=;
        b=Vnvbp2AEj6orw25hUTmJkb/STrs0UGFDiXQciSmVu/JoiDfPCtEoOtrXkJk1tanL5M
         HNRT0nUxv/7VhCV4in2zbMiXEXDiLzx6f6sFOhJAlHMQ1PLvEMkGi2v1fXqOi6oRLFRw
         HBkqx/EZ2U3dncbkpyuhzWyZ3eaUdOKTNk55PLq1Mkiio2nOtmRrZcGFC2nrVRnS9vFh
         okgjnNPdH/eYDKewLt7OjjW1OE1ibViE2Y9RnNBIjrY5m5y4RZf0tmvEW6LcxrwdXJ0T
         AxKvOJDQC7vAIoT9+r0L5RDmD7Cq7J0JP0l34RzTf2Iao1z6E7me98hdYlYoAgBzsbqf
         ke5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133151; x=1796737951;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AZbalvr0RZKV2CHqgY8md5UEm/BcGTfETxormN4SzfQ=;
        b=lDqNmlUZv0exM/Q1AJo8DnCtjRoq6NMn7Vdh28LaOzzdys5UQ9iryTPaL9QyydSNnw
         cjDG6CghQp8Rd0/+QaFsZ/IykeZJOjD6cQM9ZY9WaO8NovhorkOTHSUTvWtZHcwrKSjP
         u/3urm3CkRtoL6QVvK7XS3R8Eob0WZ85wFUS2OdfDrMr46HUsrGHbrifBrdQTOxxukB6
         ReTu1LCWakpmXMn5hgEMBzWg7Sk1qRCr9SJqriAc/a8qYJiw+gOY5HZbOg995h5QUoUJ
         gbgCuVNi6DoJ9eeipfDEr7suO9aBdkT+qQSngj6u1OciKAng1QSLoprZlSyMoD3RB28X
         c1Uw==
X-Forwarded-Encrypted: i=1; AL+hErEw/gYa/JXC+fvuH72eFwAZhmleOTbNNAad3G6CWGI16MfE0HEQDkU80QyVW/EUHcpoMZS2XlDdcZrsdW8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9wTgB8OPTl+cpvd3P21yFbsy7BE4SCbaWjigW0G12+bOQleDQ+
	ZrbsIVQZKpnuNZMwuaSRIDdIZtbz2migcCMD6Gf7mN9amfOALEGFZ8Jh
X-Gm-Gg: AZFdTZdf5SpeSqcL/8t/vEZgXAyURK6DZJ+SUqa+d1G7g9h2KFVtH+clXVj9Em5d6xW
	+VHws3y/c1+6sPp8NB8MuqdbLhQdCtwTZ2Reeg2b0JbVDwYCUD2FY5uPtmxx0nhy34i6nLcnLFt
	ZLmp8IFAyUWls3BQ6KE6tX6BSaIMsO8Zd8RLePg7e+IIO9cOaXTvJQ56ve7I3CihwoRgs4XklcG
	Nt7Sd/Mo9XAeJpWKzQ+lm8A+AOcxIio51PFTKaxkwAZn+LeP5Zp/8xWj5mh+id0ueXunirsQ8Ij
	+kZ4BEgN+5ZNIm2eu7bmrxpPGYazUolnacC3hgjMInBnzzL7q+DtDQj+16XAq7GUP+IPYLIVFZW
	uS/o3YJVeGO5RiEa7tjGvV1RpjKhJmj515jr3budbTKSRlIA5KT6IDl8y7fjxr/KFpypWXTTmwM
	l1yhOhYehc+hF0uj2pgg5kGnMppWJIGCnc7JE0Mi9nDnTQC1YnmV4wUPLAMCi3TZJh09mteZeWA
	pFcJyYz8g71wPQKu/WCavVFUx3MJwWJgDE4hoj5G3+G9Bu6s4eo1EhohxwdgWa6vyxFWI+JjzJ+
	yvtGFyjIzc3xtU+shTVbm9T+j/f5n5wzRzzH3jGXFaRIWw2juULgmeplPeK/8kmNBWZvCtL00Wl
	aPwSAn1M=
X-Received: by 2002:a05:7300:dd08:b0:386:ce6a:b256 with SMTP id 5a478bee46e88-386ce6ab415mr20902168eec.7.1796133151283;
        Tue, 01 Dec 2026 05:52:31 -0800 (PST)
Received: from Sobhana.localdomain ([157.51.214.229])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm187307359eec.3.2026.12.01.05.52.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:52:30 -0800 (PST)
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Tue, 01 Dec 2026 13:51:40 +0000
Subject: [PATCH v17 4/8] dt-bindings: thermal: lmh: Document SM7250 LMh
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
Message-Id: <20261201-sm7250-v17-4-1477c54422e1@gmail.com>
References: <20261201-sm7250-v17-0-1477c54422e1@gmail.com>
In-Reply-To: <20261201-sm7250-v17-0-1477c54422e1@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
 Amit Kucheria <amitk@kernel.org>, Thara Gopinath <thara.gopinath@gmail.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Robert Marko <robimarko@gmail.com>, 
 Guru Das Srinagesh <linux@gurudas.dev>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org, Sreeshankar K <sreeshankar0910@gmail.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796133099; l=791;
 i=sreeshankar0910@gmail.com; s=20261029; h=from:subject:message-id;
 bh=VBYR2sSJ7gPSfZ1zDIlxykyMXb9GohC2X09rRKZ3wIw=;
 b=0Q7Q646gETKT01ILzcWM2Uge+HHw6MVA0SEzOzwwljFKhLXzUl99Vk/56gXtBk36f5/5Cz5VX
 TCGx6/wHJBbD/DmNfxzIPdUmWtygMAc8GHQeNOqKC/3e1gtF83oHvkY
X-Developer-Key: i=sreeshankar0910@gmail.com; a=ed25519;
 pk=CGSHduvtn2hwLCNRXRc9s/fh6X8PH/zNdp08zC8hOuQ=

Document the LMh compatible for Qualcomm SM7250 SoC.

Acked-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Sreeshankar K <sreeshankar0910@gmail.com>
---
 Documentation/devicetree/bindings/thermal/qcom-lmh.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/thermal/qcom-lmh.yaml b/Documentation/devicetree/bindings/thermal/qcom-lmh.yaml
index ce72347e2..e1d5cb871 100644
--- a/Documentation/devicetree/bindings/thermal/qcom-lmh.yaml
+++ b/Documentation/devicetree/bindings/thermal/qcom-lmh.yaml
@@ -21,6 +21,7 @@ properties:
       - enum:
           - qcom,sc8180x-lmh
           - qcom,sdm845-lmh
+          - qcom,sm7250-lmh
           - qcom,sm8150-lmh
       - items:
           - const: qcom,sdm670-lmh

-- 
2.43.0

