Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796214329;
	b=sBdSG7J2DlnIEIE2FIRpSmuHVXreqSHh7uGa7M8++D797dUXeDJop20R97pmC1gR1JMm
	 TZokgnMX0Yqx1DZH4KkNnnk3nZZn931QdmvVNaaJNgU8d0bUeEp1PFYZT8sQwTdPjv9EU
	 wyMGnAPe3uO8dokfSVrSjekxr7x3XFEHjN/M9rsSfqwwzuOqicmsndbQBVpaZC6NXQKhE
	 Yzugwd8y1z+wH8u4K10NwS3ehSuatHv9h8QxqALZkx9b3obJ8qZd0Wdd0fU88J9Rkw3w9
	 EkNWQxFnRahUnzNdM7f3JWl4VohB0XLmI8bVmp3lTjEEtwSAGl94DHQiT+Ug/gE0KDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796214329;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=XHrH+AlkAQQ8nEUvcL8liUEX7rc0bet4D3VbPNTM9sQ=;
	b=B919RLuZyY7r/M7r1+AtkuIyov8LNLB4IfAPBQ2swVf5QeT8avHghkZG4ZoVryfKmAcv
	 qAM5CERif/Jq/rscZLKEwObvAMIqxKc6hOrQuJVj5CD2yW0Kj0nWUhF829QAP+Vir/2Mq
	 ZyJAM0ctlT7uPZUvnEK2gRMOItfzum1U+vFF6oqPsefPUJvFNn1k/YLZ4Gh5l5w1CSHMf
	 5fueqaQKmfbkvg1p6M3YL4z+P4c+WUW5ukXF8KLq5HdUqkqgpVb8F8310f0HJPTPmCuKy
	 i2IzxqULWhcUr4WRk90ijruYGiSV4SAPD+Gi1seuF2gDuBCfb74T0ShBJZW8eDsvb7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OAL34w89;
	arc=none smtp.remote-ip=91.218.175.12
Received: from mta0.migadu.com (out-12.mta0.migadu.com [91.218.175.12])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A16E8606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 12:25:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A16E8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OAL34w89
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=XHrH+AlkAQQ8nEUvcL8liUEX7rc0bet4D3VbPNTM9sQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796214326; v=1; x=1796819126;
 b=OAL34w89C4b1C8BZ5aNycg0qUk2GwSRuD+agbj42uGrkkKn72WCOFf+to986A30u85+yPLAw
 D9lHJB5KXxaauRa8FSD6g2ai22YsfWWDBS0ONsSIiKBmr2ER9jSLXnHwyWV3CqH10jjvfJDn0U9
 4idLx5E3TONgkUhdhnJozHiY=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 0d82f0a17eee05bc;
	Wed, 02 Dec 2026 12:25:26 +0000
X-Mizu-Trace-ID: 0d82f0a17eee05bc
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c00d7ac49dso4279e87.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 04:25:26 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGsj62pj+S0P8Ynap4llwPht+NyoThVOTJo6BKzVmdPLk4oZuu+jaszxAHYYGbg5lXeX2RpXRvLI+RsDUM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/91ESExmIj4c5BZk1gpEU2vMwSSexiHOb8ociYwYpPCL5Z1KRc
	ZuhMbvejyS7Dtfl9ZyF/n4S7JwAk9QDIjs43zuj74t8Os2c3N0jnMRzLrJvEUbftKfVZ/OkGT/7
	z1owpaZxh4Tx40bwLaGrs80kVKMCW6mJo7w1+rXFV
X-Received: by 2002:a05:6512:3b88:b0:5c1:4bbb:487c with SMTP id
 2adb3069b0e04-5c36df3ca1fmr143723e87.1.1796214324946; Wed, 02 Dec 2026
 04:25:24 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125-host_gicv5_fixes-v4-0-0469743c47d8@arm.com> <20261125-host_gicv5_fixes-v4-7-0469743c47d8@arm.com>
In-Reply-To: <20261125-host_gicv5_fixes-v4-7-0469743c47d8@arm.com>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Wed, 2 Dec 2026 12:24:48 +0000
X-Gmail-Original-Message-ID: <CA+EHjTzOv0oEFz0TxODFOHqcRPu6HYFWeXtP6zFS0A4rcJ0s+Q@mail.gmail.com>
X-Gm-Features: Aa3M54pwhyM-kT7QSrJrR4HIEjA2Au1wlMiJngBr3eD3dJJQwNt2sA3PBlNlYOA
Message-ID: <CA+EHjTzOv0oEFz0TxODFOHqcRPu6HYFWeXtP6zFS0A4rcJ0s+Q@mail.gmail.com>
Subject: Re: [PATCH v4 07/13] irqchip/gic-v5: Use firmware node name in ITS warning
To: Sascha Bischoff <sascha.bischoff@arm.com>
Cc: Marc Zyngier <maz@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, Timothy Hayes <timothy.hayes@arm.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Jonathan Cameron <jic23@kernel.org>, 
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, 25 Nov 2026 at 14:40, Sascha Bischoff <sascha.bischoff@arm.com> wrote:
>
> The common ITS initialiser can be called with an ACPI firmware node.
> If firmware leaves the ITS enabled, the warning dereferences the DT
> node pointer, which is NULL on that path.
>
> Use the firmware node name for the warning and drop the DT-only
> pointer.
>
> Fixes: a97efa5ba5946 ("irqchip/gic-v5: Add ACPI ITS probing")
> Signed-off-by: Sascha Bischoff <sascha.bischoff@arm.com>
> Acked-by: Lorenzo Pieralisi <lpieralisi@kernel.org>

Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>

Cheers,
/fuad
