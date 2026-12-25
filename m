Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798219666;
	b=M72a6ha5Drap7wxDxufs6wp7mymbyWSKNigFsxTx13D696fk4hwqLXrG6KA9IXFXorut
	 7N1Cnb+pzSSuzaruvZ2DxtS5CdUFL276Cn9WFvdiNT05anl6TYQbnRVMO5K4S+X8IbNR8
	 ENVsb32HvXQxgTU+TGE4XmiqHL3k1gYkU5SLhgh/Nk8KNtBRg7DS2vhdkPIxm9TfnjF5L
	 8qOaYEvKEG//gKfbZoqI3q5rnTSSQ1tzGYp8jPAPre85xYleJrCqh4VuYrt3LNV+3jR+F
	 Q2NNoRXSvX224EyRlAv8iOPP5lYEfL1ldqXqO0MTwqxhdhkYT2zymuP2GQl0CtXdvcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798219666;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=1sB2u3+NWNp/edciw9rUkvT0ltT2U9LFCJITnhuCfE8=;
	b=UzFZeCCtitjhIwL4GjaXazsOVxSZw3bOa7++aDEBVpIAEVMjBOapE4c2jc9tTfq7EfB3
	 WACB1Ve4Bkwr84pd1+lGuiN2eZelqAQsl3Ach+sQKBWBvkKWj6GzkI6s3CnwvKIKCWqN8
	 0IsE+sEnADZNwapPwVlyPWY5ZJyrd/7S8yAs2NNelZLQDwD0LUaBlcORvMcufaEeqJD6s
	 MOxWfODSi2ZsHTqyaujcBH/BhM68D6bDAixeELyzK26yFZ2w44p7bHsrgFv5lhfuXOF73
	 nSDvwwcVgDF1ZPg4pqgemoOJZxu6EQrdfAZq137cQO8GJempBzEMVfJ4msFSn6dTl2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WhFKKmaE;
	arc=none smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6672B606A31F
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 17:27:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6672B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WhFKKmaE
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3c3d40272a4so19149511fa.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 09:27:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798219664; x=1798824464; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1sB2u3+NWNp/edciw9rUkvT0ltT2U9LFCJITnhuCfE8=;
        b=WhFKKmaEeNumgcL3YWqY70/d0Il+UPVUZc2QXROwUzdDfzfnuD4w2l7lAnJSgwvBF7
         UvmlFNbylAr7hjYTqq/pHucujKiGdgWy7w2hFhufLSCjUbQTRSGX2uYyBoXrJRcT6MVh
         IERNH2w19gXHIhlmMZgxizgrZGfHLbT322V5oZdW30vennKvNFhO0fYJmoZfnTPQBDQE
         8MUmMp6KYepaBfSoXum+9XLebpyTgmT54SA4Mt1uEIzHltnzVZ2HL4nKrifpFzGp6TQe
         g9C7VaoVSuKcfhu9/htGIeUaRgIlX4dS3114rkpSfWB/4iBk0/x3ccW3ajxcAS68d474
         WJpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798219664; x=1798824464;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1sB2u3+NWNp/edciw9rUkvT0ltT2U9LFCJITnhuCfE8=;
        b=2i0L2db13m+XUvQMlhUy3+XzWGoGaXYZtHXNID8hLXPvJ+EV0aB/mUeN4LxbG4Psly
         Ci/ph0bHE62L6xpdmSwGb/yf9ZhJ+OBvEYgCQ+1voyyT4PlzbiGCzO4+o+5nHzCwdmFr
         o3YS0rI/YorbyP+uFREtnUTkbBwe9E6jph3FElTgpzl2RgH+dBXh/1FpTSqovvIZZe1/
         Hkim7yfTP22lQq+PjQlFeSAh9aG6V3TJhdhx9a5PX6gMKC5Sy9zQFIWNWs07M3Clzg20
         1o1z5xAhiPiluZfyyX02WI4Si2XePDCdyGP+aaEpNAiYApqtCki0fjVvgxRIt1ptdHVN
         t17g==
X-Forwarded-Encrypted: i=1; AL+hErG3pDgys8auAjkxg6I0F3UqgzgZR0kZfe9vdZAdcuzD2n6Ga1qQnxig7avuYgTnXFjaZP5c6ERhcRhZxEA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFNkbgg7jQTcIKrjawPl63mRs0C6bFukSMv8i2vE3+t7GwwPSkG
	oNwcPSIWwI3VqTnyBLI9zwY4SMki9Y50hKp2OzIYav+EZ+FueCUg0xg=
X-Gm-Gg: AZFdTZct1ectq40HfEb9drcJOde2gWJnd8Y9DLrj0OloF6c5a3+TM+kDE8Nov76KBtg
	yFiA/FsXBNEobzYHWRZ2N+eDzq4stoupeGWy0SJgaRJqqzqwfBc89NIfShgPjg1AsloleCBsPjt
	FDXoSZ+2SUliowzRJtI3+5X0cnH3a4PL7c4Ja/vRztDlLnmwcraVYXZSc+H74G+J06ecRUUPUkJ
	Gc3FI2Oi7C6I5h9Qz4n8D0FZtTx7lv/9KoB3e5FVOc/rplFUP/pKTgZ1Qt1/PBUX6XF1k7hxPy4
	5SvCTUpnUfe3Tu7RKXyjRqn5xt6UHJwaMnFpU8dVv2ulxKn5mNZL/bkvv2sfwjK+joNXzrzU5ZZ
	BfxbOgNIZiNCNsFWNYr1BXImxgNbGDdAweFelH8jgVHqlWK3VSWwd4tiaREdMfy+oyFAa+la1gy
	OyfSMFHsF9FjoZ3elSeGDK5QWFZXutIt40wBY5X0wnlDURq0WT6tcKskGYXdXhiHF1XlrSdyE4r
	jhHEZ+Xh4vUq1826IzHOmvkvkqQ5YVuylxAPSrBJocxy7cXnFcB2+rDjCqGSBfxVD4o47TBo1bW
	yrnNVbf0xKGFpUUrDKstynBfW+EEGn5qncLRQjBHgdrtTToxpTMcMQ==
X-Received: by 2002:a05:6512:108b:b0:5c5:d919:96a0 with SMTP id 2adb3069b0e04-5c5d91998d3mr904640e87.35.1798219664508;
        Fri, 25 Dec 2026 09:27:44 -0800 (PST)
Received: from [127.0.1.1] ([185.159.163.49])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c6a0bf3dbdsm5198371fa.25.2026.12.25.09.27.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 09:27:44 -0800 (PST)
From: Asdlerto Korry <korryasdlerto@gmail.com>
Date: Fri, 25 Dec 2026 19:26:38 +0200
Subject: [PATCH v3 1/2] dt-bindings: arm: qcom: Add Samsung Galaxy M52 5G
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
Message-Id: <20261225-m52xq-dts-v3-1-5adde9c96384@gmail.com>
References: <20261225-m52xq-dts-v3-0-5adde9c96384@gmail.com>
In-Reply-To: <20261225-m52xq-dts-v3-0-5adde9c96384@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Kees Cook <kees@kernel.org>, 
 Tony Luck <tony.luck@intel.com>, 
 "Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: Asdlerto Korry <korryasdlerto@gmail.com>, phone-devel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0

Document the Samsung Galaxy M52 5G (samsung,m52xq) smartphone, which is
based on the Qualcomm SM7325 SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Asdlerto Korry <korryasdlerto@gmail.com>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index d659fb000..dc2852bde 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -1167,6 +1167,7 @@ properties:
           - enum:
               - motorola,dubai
               - nothing,spacewar
+              - samsung,m52xq
               - xiaomi,lisa
               - xiaomi,taoyao
           - const: qcom,sm7325

-- 
2.53.0

