Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796472920;
	b=x+bo+gFJ4EmH2I8EaSglt81R5Bj+1YwsCTpRbm1rOowUplGzKb4HLHmUQl5yRlEqcnLS
	 zuoiYLCsIdkA3VoXXCLBT19EYw4k8JDLjSxb1u7TAFmiDZwGY4j1F5mphqGUERdMWSaO0
	 OQb7WNpi6aM/cj5eVYjO631PUBYCMt9m6dCa6CUlAnrEzlf8sCLpvShT0b8hEkCVmSTbo
	 5LYFX16iYIyo+1yMZ873rmGJgASMgZEWviZilRzU4jXlNS8kXJKUMnWbEntnQRDOZEag7
	 B+IAkiVFIj6hCjSrWMJa1582bBWFutApO3eHRb1xcBjlGVLBbsXrGCkOZQH/CW2L5aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796472920;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=saoAUUQpHLp+SCffssH7s5XmY+AeM9OWdZEDD47sKUg=;
	b=ddQhb8hNzKqHUUAw17p+Ub6CgzZvmRAJsvVS442oUKwurvOUFOolOrKPOfTLuuy7F2K8
	 CzPYJ7/acmoSSvvgyKabfb+N14fHJfl8qG23NB6wIEaIivW7/30pEd4NcZL60z15cUh4o
	 O4JUZxr2e3HXw5SymkrxdiVAORm971ytFKkuaPWOirN9qm8rhmm7AYfckbQn7oQHukOpI
	 qbK9s9drPP9z7apyvFyt6eOKDr0JFIn+iekaAxr9KuiQsT/cLeIF4w+icBSj8eEdit+/R
	 2pFtR1yQqBu2HzbaZ1T3q41+41YeENPywtjTPn8HZo/H+gOP8jU0cWro7acbitP98gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GxvHWHvW;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABC77606A333
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 12:15:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABC77606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GxvHWHvW
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce12f7fb764so317856a12.2
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 04:15:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796472919; x=1797077719; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=saoAUUQpHLp+SCffssH7s5XmY+AeM9OWdZEDD47sKUg=;
        b=GxvHWHvWx06xz9FmeWHA2cbcz1aTKK8Zd443TSKw9dY0Ecq7TPr5gf1ikgbzQqvwGl
         BRicgTjH0wzXtuDRaPzxpeeZPmXKxc7lXmioJ5IjjTsveCOgtggTOdYBN6aX3i1CIxNm
         h/JSsCg9EeJRK95h3Cr2xMxpk5V/gbiceuizBdiID0eVnwc8YpPPqzhxXpTGLm5rbfkD
         45+8wLtX6JIbLgCLD1aFMSAz9l0OJHyBL94/QFlpS1bJaK9Kw9lYbgXHSTATgI7pGuzh
         LJtvsXg+xpldmXod+jUkzf0p/RrK+HtMDvjyuky50OFEfKWjXz4qsVbXFNNRVAIXMBwm
         uaWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796472919; x=1797077719;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=saoAUUQpHLp+SCffssH7s5XmY+AeM9OWdZEDD47sKUg=;
        b=0T+VD/0l/yFJYIw3tGoN8zitxOnN1N+CXdt8n2A1F9+b5kPn/4VcH5IhW/DWptOUhe
         Q/UQXLMe8zclnnjA9qUQLOJRxLGaj2rASZu9p36MS0GDdNCrhJf4APCwOjLSJ2h4gYfu
         s+1lN4KYJQ6lWqyUw6LXoA+uUpguIHs0JyigXpSVdMxBF+qc0d+/wUCcDXDBtWtTHgAm
         tTOeKZS0kTxjlamNYeOQFKPOdVLs/vRUhIw0dbtUzbEnR09b3vJbMec3ZRoEGHZjimXM
         xN2uMm8JuCTZKwWXK4BzmNdTVddaYCymyGyqdi5AQLmjt/bCroFqaB53A5eAvy7bcaKS
         iVjw==
X-Forwarded-Encrypted: i=1; AL+hErH9/fd5uQ9KUcQDZbrn5bDBFhh5YvaQ+RRl4J+m0UGe2ZU40ZkZXhTHzNO0/nXQ+jG7QtjbWT/NBpuqxVw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Fa3dDNYn07Aai0N//W+LLvvhtWQHR3rg5OtGBl88OzMHC4cmk
	ACuAFx/zhowoTeFJDNI54oIK5mSLcDg5iah1YiWfvUp+5P9ngG9PfzxQ
X-Gm-Gg: AZFdTZeFB9xLlAY+UAOJjXzmK2nmtz0hWZGQ2pJL4CKNRmi19Zsxx3vS3HUVF0qqhtE
	IBVl7ItpVkL2oRzg/wz/W0Hw6JHV6oYQwmag0lJiSEQw2i1rVdJfWrCeTToN0Q04Xyzz2hAiJW8
	X1cmeRQeXmeLP/iE6ExAoEg625TaC1t8UBXPIIYgZoBf7c8ZGRKpsPAUjX8WqCH2lzfk9vkrQuK
	vwh50cN7RazWAAKhiox96qRMV2WuWJOGsVU/kP39EeV9dbDhWk/2gUyHu3nRluWRUFOKz5Dx1+H
	WJXx2gs2MANYBN/fzNfRLxvkxusbZuPQ89exYY7+KD8KqP41n/x7dyN3Vgtszj/ZQVHEM1ZJ0is
	9bYS2jWBCEKu37PyQmDnmEe4tvB9Q1LoL3Iq1fmjpYAtpZVNzm7lHb1GHMg+vZTi/YvjFmoHluk
	VeXzej0RpALziHL88haY754e5ZWVDvALJZKqzeXOECki8FpUY5A6TyrXA1HfpoiFBrOADhEgg8S
	3pUppRuH7avLgSjGX0OMFc+DxE8pahCI35vVtI8ylqdP7+US3LT1lTflf6VWWFbIhENN5NdIhwf
	IK+KzZp0Z0XG7xYiyNzuefJRorsJRH8qHrKJ/Pk=
X-Received: by 2002:a05:6a20:a12b:b0:3fb:b38:38ad with SMTP id adf61e73a8af0-41561938e95mr4684013637.30.1796472919102;
        Sat, 05 Dec 2026 04:15:19 -0800 (PST)
Received: from arch.localdomain ([152.175.35.13])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1237e81c0sm2769609a12.26.2026.12.05.04.15.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 04:15:18 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH 1/3] dt-bindings: vendor-prefixes: Add Meibeike
Date: Sat,  5 Dec 2026 20:15:05 +0800
Message-ID: <20261205121507.52434-2-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205121507.52434-1-jerrysteve1101@gmail.com>
References: <20261205121507.52434-1-jerrysteve1101@gmail.com>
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

Add the "meibeike" vendor prefix for Shenzhen Meibeike Technology
Co., Ltd., a company that develops and trades electronic, smart home
and cloud computing hardware and software.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 20a3b24319c4..c27ebf581947 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1069,6 +1069,8 @@ patternProperties:
     description: Medion AG
   "^megachips,.*":
     description: MegaChips
+  "^meibeike,.*":
+    description: Shenzhen Meibeike Technology Co., Ltd.
   "^mele,.*":
     description: Shenzhen MeLE Digital Technology Ltd.
   "^melexis,.*":
