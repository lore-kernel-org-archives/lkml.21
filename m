Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797742558;
	b=TPcBb1zswb3QAv/P9f26xLl9SR2zJ9/1FtK1sBU/1aY8NY3sQuMUWSUi3QrBxwpqpgeB
	 tmf265QEZcQQCPmswm+1uDOsfVcK4j55YWIwBXTG6SdA8Ieoz2D8Y/5C1YdxCo7iDU5mh
	 cW6PWsjylG6M8FqN+tvAVKTNH9rVk5t1YHf8wo9Wz/DmYDTm8pCr4JxIZhnRrOfs/gZWh
	 qX0nERscHV5YM+SQoV1Hn/pUDpd7Yo5d3rT6bBo4mF5K9PynywEXymU0c+GYLKCfRwH6y
	 0QfOKXMihYv9urAb1/9quar2v4STKSCWf2rgAuEiD9UpWeIKZXlvidwC5baJ3XXKnEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797742558;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=uYszuam0shZ3feBQu//KsU7xiyzNO0J3GenlC0G69ME=;
	b=KXXT8tnN7bzMfR2SnCO4ZLrni0QcZsbx5NnHdW2kz3Ckmekge5K5EwSH5H/4wyt2VDL3
	 eJhiVWrMZTVFhPtxLucTQMcn9GG25UttEJG2s0R3U1TtnHNT64SPN4eFyJMILDmJJnTFf
	 7P35RC9TuTC4AfC2zXPS2qB2i4Eq6hCsKXFUg2nIOepzOKE3K0dYo25A4KIK0DIe3XaEH
	 iAAVTD+x8xLtT92BXK3yFORfFyisxLqcJ95Bft/E1shd/mrJsBSR3I4lchU/4lbRxCE9s
	 eUHlHzoehJSUcEsOggY2PnPErsi2eTu7zKLjuGsmhd7sMJkJKD6jODG9jIO8fEHzmTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ufiXFr2o;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DA7A606A325
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 04:55:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DA7A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ufiXFr2o
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8e647b688a3so1081378b3a.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 20:55:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797742557; x=1798347357; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uYszuam0shZ3feBQu//KsU7xiyzNO0J3GenlC0G69ME=;
        b=ufiXFr2oBtNzjpwE+H9yK1A7b71EXdUQeZfZ04VD9GcpCDTEqVYskbXiHMFzbHcXbC
         In8mB7l7XpsTksjf3V6IF4+s1ypd3lqcCU2ZtEsjsEtknfw1nE9Ba9+cYQGKZRSmkw9k
         o6SrfKM+u/gNSPNijOOyPqbFtFsY77BPcyJOy4yu0n3Aaf0gGbuapazTiUzMX5pS5/RU
         3On3CHfzFJYOfREDxbUcdYUaolOcy7bwbUc9vNF7/Tm5ZybqhJHBlO2UqqE/1IK8t94U
         pSIZAXST2YQdFFEKcCmRh/LQIEuZ0f5zg/8h9weJH6ptA9tD/dEtZd4IoCbUyosvXWVk
         Aq9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797742557; x=1798347357;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uYszuam0shZ3feBQu//KsU7xiyzNO0J3GenlC0G69ME=;
        b=oHiVWPjwhGEa0gPnVryVxN9g+6FcoawKdDJNUBR9mAPOLTwWYNA8URCbsjhnCUThL6
         jwtGJeG80N3OhPrXKRYIrvFktioZQGphyP1YSHxdB1NElfhRZwXbDar0Igr2vZegH2Gc
         AvZOmldGi9kpH+JDiazwYTVVBjrQuivIccHubjj6Yn0OQlowrGJ0iXfVoNyrcHvuHjZM
         QAe6yUSH48kpeIwlRmdmg9UbGON9XJH7htEbU20JqWwPWOLqPLicQA8JDl/mXLi0xRXp
         g2OVfI3QrLnzHcPDU38KT73TILrhUTR9rhd+bR0WuSaxi310gWc6UyfrNSunM2ZZX2wh
         d37A==
X-Forwarded-Encrypted: i=1; AL+hErGCImJRWfJK95nM6tIPGyTyYnX5BNwUhR1L55BpHPkrzNMxjChiShQ5txVisDEGHI4NccBNZnybSfd+NwY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmL5h69JmNX9XmvVaU76UYPsNqzD+Wre44XgiX9dZ3WVajdha9
	bQH+Hvg42KTuWvCavMtscUJDUv5bf00loP2l/1AsOc2oQG+z62PulKXx
X-Gm-Gg: AZFdTZeZAQ8hqu7YH2moDIrkTl+oHAV/TjTW7Jef9dZCH6SP3rzV+hEhXxxpVCBni/0
	yMYzRA29w1SN5opIIktM2j8Pc21zNpNEGuzwdjnMbotIQNnC2zcuIJaya+MUUmuv6hsb3DvlKHF
	uIETyddWocUBt7GuD6uOhidOalUmsSB78HJegBvhXNpYLTT7lpiaiupGC/vLLuAM6COiC9Xh58v
	fQkAs1JiteJM+FGNmzdOKWWXZ6azLXnLWW7E410BxIQ+DvA9/1XpKn4jt4xf9LGeo4UBzc+hxUc
	1NLLLKh+g6kgcZcRjmqvf3pSQCE7x52yCYJRczFJ1sxdFzzbtM26XgiBAU+cduw1Kx4VWRucxlS
	GpdThQPeHg1Fhrd3AlfuikFILKKiRaPRzxXGNXH6meXzzkD7U9FAVwuRRAYJvvlbjditAY+wzH5
	VhsvEa7U1flW+vuNsM4xGe1oAal0QMW61XwtEvjrvEClz9n+HwZqi+KVOwYESC/O50Mx+iSoNmJ
	HODlqLVN7XUD7D/G3VLRY3rHEmQFqpe9BrwS5BWmkB+IVLxjdCmvQqXm3qEegLpnnka1FYIZ/TD
	W64ig86zRZhrTYfzR+YEIsKPd0u3ZFYE7BpWp3LeuK84PSUfu7nBFmzZnepokkyV2f2xLSkKvk0
	qGirM2XcKGDR0usx63E7E2sF+S1G/NtzQQahx+dRwGB493O+82iI8G9KZTUnZrZF4RcgYTJaIir
	lr0yqNjDyaMK4Q6KqhTrVlJQXfWFPKCuIHmjCwxcNl02npOeagVDeFsc/1D0STaQ8VE8PSNptqN
	X7ZMirRbqOu6NO+7l0imVODHpcg8U20d3teIHl7
X-Received: by 2002:a17:90b:4b0d:b0:3ac:7b9e:a545 with SMTP id 98e67ed59e1d1-3b9a5402024mr3179574a91.3.1797742556851;
        Sat, 19 Dec 2026 20:55:56 -0800 (PST)
Received: from localhost.localdomain ([101.251.7.10])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623a8b5sm2398386b3a.9.2026.12.19.20.55.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 20:55:56 -0800 (PST)
From: Laxman Acharya Padhya <acharyalaxman8848@gmail.com>
To: kees@kernel.org
Cc: tony.luck@intel.com,
	gpiccoli@igalia.com,
	rafael@kernel.org,
	bp@alien8.de,
	guohanjun@huawei.com,
	lenb@kernel.org,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/2] ACPI: APEI: Validate ERST record bounds before reading
Date: Sun, 20 Dec 2026 10:40:44 +0545
Message-ID: <20261220045545.71297-1-acharyalaxman8848@gmail.com>
X-Mailer: git-send-email 2.51.2
In-Reply-To: <1797489673.498421efe49fed87@kernel.org>
References: <1797489673.498421efe49fed87@kernel.org>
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

Check that the entire CPER header fits in the Error Log Address Range
before reading record_length. Then check that the advertised record fits
in the remaining range before copying it or returning its length.

Fixes: f6f828513290 ("pstore: pass allocated memory region back to caller")
Cc: stable@vger.kernel.org
Signed-off-by: Laxman Acharya Padhya <acharyalaxman8848@gmail.com>
---
Changes in v2 following Kees Cook’s review:
- Check the full header before reading record_length.

OpenAI Codex helped revise the code and commit message based on the
review. No kernel build or hardware test was performed.

 drivers/acpi/apei/erst.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/acpi/apei/erst.c b/drivers/acpi/apei/erst.c
index 50c98db57e4a..b186f9de75c6 100644
--- a/drivers/acpi/apei/erst.c
+++ b/drivers/acpi/apei/erst.c
@@ -859,8 +859,16 @@ static ssize_t __erst_read(u64 record_id, struct cper_record_header *record,
 	rc = __erst_read_to_erange(record_id, &offset);
 	if (rc)
 		return rc;
+
+	if (offset > erst_erange.size ||
+	    erst_erange.size - offset < sizeof(*rcd_tmp))
+		return -EIO;
+
 	rcd_tmp = erst_erange.vaddr + offset;
 	len = rcd_tmp->record_length;
+	if (len > erst_erange.size - offset)
+		return -EIO;
+
 	if (len <= buflen)
 		memcpy(record, rcd_tmp, len);
 

base-commit: 01501348095533e86c662735e2b45e32950f77a6
-- 
2.51.2

