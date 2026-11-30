Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796078011;
	b=fRV71YdhdKCXLmfeHB+/CMq8dnlVfTU7XGmyTOEDqtfSuDchq/Hj0FRn4EPBFUCgwhnv
	 0OgUw9EpPZta2ATyhG9HFAT2VsbfdF9zH/5gkaM1me1dnB5ai8k3e5WL9QYdn1YqeeZFM
	 r0Jb1WjVT78i7pStAmTG4Yej09n5cHpYf7I1g9i4Ims+FSnMHoVS1K6nVDh2TCa1QMzmD
	 EdMDGbKGOj2lagG8OqGCOOzSMObJAF7mpro7zihUZ6yFii9qGlJwNWndsHE3k5tjgFqDC
	 Th1fIzZjUJ6jjnCbqb7NeOCyuiLJtk2ni6h9E3hQzWznyng5othyJ+sffg9klBrWdhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796078011;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=dKtahzpB64VPtn51rP0Tlqan3GILSmZkK99VnDwrT8I=;
	b=NB3MMtzWqCuNRuPlh56ERXQ9hmzCRXb0o0QUA/7qJUptPumwtikOiNu9Z35tLX3TAHDx
	 hQMTb4UF4niemIZ7FvsuLcTAyhH2JTy7tg7XDj7R/3di/14JXuKfikTJoC1a0TefjAgF3
	 A7BRhWDKkR3MAeOkiM7cQxPsWYxSgaoRtwwVOdgVyM8o0evkE72eQZUSFOxg8SmFgPIKF
	 X9N0vcp/gG/f5f6TazjVwU2Nux+SNlJvXx5vXQMdKTwMqtsGWHPYSw7l2eXT0Nq7O3MOr
	 1VkYt8yeTlN85yFcQ2MPD28zh0iTUYN7GMm19qjXXmBWhtxBib1919SrUAUnUT7eLhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=DpDw+ptB;
	arc=none smtp.remote-ip=209.85.215.226
Received: from mail-pg1-f226.google.com (mail-pg1-f226.google.com [209.85.215.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 339A9606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 22:33:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 339A9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=DpDw+ptB
Received: by mail-pg1-f226.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so5308693a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:33:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796078010; x=1796682810;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dKtahzpB64VPtn51rP0Tlqan3GILSmZkK99VnDwrT8I=;
        b=Un9cIjA8WBS0sW0O+27S4MafNQQUj6M/Z4ANvoo+Y9a4x4wMgzc/CvABkOnCx9rx7V
         2yFyRMm5MWasNln13mSj9ovvt8fsA0FyWAYGYjs832zSnJVzj/J4kICdAY/mhrVo5U9V
         2UXdOiByBB+bw6+MEhKsxeS4IdN16pwZGuZJLZFdUP1qGBijQkq1ULPSnBCgSstsM7rY
         0mQQp7TxcrF2E2rasxSNUBBb0iH+vwIUF5cdcTQwNLiZnYbB0PHFgPOpt/uTLY9R8QzS
         hnyiuSvcM2UZMiVfk7XORtdmCd/OeQ9nLD25JPc3wy9jkAulCNjQPJG18f4Cet8t04kn
         o48w==
X-Gm-Message-State: APuU4Z+NtpIWpj0cCG/nPfiEO23plDj5BfW2ohMArYxH0DQ/vjYfVFHN
	L//wGsVZTxGHn9EuVTRFM7c1YauqvxFuI58sHjrBzr2H4um6gQuoRR0wBXhUtbiAe2UhxzorBoE
	tvW4PmXAx+vrodqW90hkpCFeMhBs6nJrno974hkbc/kA9z1XLfqAOjjtg1IFoEWhjok2/CpLera
	PS4I5qoH9DesYcJdvVBDPpSACXi3CSf+WsfBv8jngtWSTkM1CscHz6odtZAzX2mNWZLmXoA8d/p
	L7W8erf4MYEOYL5qgxef7TD
X-Gm-Gg: AZFdTZejlRjCQKszwyqI6BLpNi7p/mFEpyEbYdjklT996qwAwBB+nNaVPZtbuwRwGPh
	aOWkHqYt5yPoKIUponkGkABgDA9SrByFRA7Cnx5XpQWb9kb/ElTDCdr8Fm5g0ISOOIUHBIkji1k
	nnsTl9bm6ylpkpgw8iGRnmBqu6++MhWEWeOJeiG2Det3jOzFK8Ry0iiyZoKdj2O/8/05oUsVaDc
	BEGdG2Z1NSlTqB+Y2Bd6wHsGwCP+UWtNhL1mjdMiesl9Htns+QP1PdyDAraZ5bEWiv4l4kY9vsO
	mrQSE8YIgkt5ogmMSz9ahXg7f4DL4lEVvOMer5vD7+FhXgTKkhFuhYDZY1UIwYbIdHcTSp3r0Il
	ltkhMKeqYcUNhYxlS3PCH5+fSUOTB+M5nB1adjUqwb7dLsmf3N2OLwM9aab5aiyBDVoqvK2BKrc
	E9UaYNvfXQ+kci5PEaovHnqKTCEc10tU18P469Mj2+2hU=
X-Received: by 2002:a17:90b:5109:b0:3ac:aa8d:19eb with SMTP id 98e67ed59e1d1-3b41c7d18b5mr31606853a91.3.1796078010535;
        Mon, 30 Nov 2026 14:33:30 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b4062e6c29sm23382084a91.7.2026.11.30.14.33.30
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 30 Nov 2026 14:33:30 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-33713e5e6daso16446311eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:33:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796078009; x=1796682809; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dKtahzpB64VPtn51rP0Tlqan3GILSmZkK99VnDwrT8I=;
        b=DpDw+ptB38o3OOMifOzMBtDzplqRRW8NOuG9iOPQZD5zhvJedW/PUrL6vIQ6zyfUDu
         U5brvNRsIejTCA3FSWntITivP0JeM4TVIqgom9sBeLdFvdoFMIxbOQHgmcvn/M7s+L2N
         T/OYZdvKKvXb/Z/4C9bk+vxYdnJ3Cm/coprQI=
X-Received: by 2002:a05:7300:ce8f:b0:369:f035:661 with SMTP id 5a478bee46e88-38570450918mr27778880eec.15.1796078008704;
        Mon, 30 Nov 2026 14:33:28 -0800 (PST)
X-Received: by 2002:a05:7300:ce8f:b0:369:f035:661 with SMTP id 5a478bee46e88-38570450918mr27778847eec.15.1796078007760;
        Mon, 30 Nov 2026 14:33:27 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566fdce48sm110023215eec.14.2026.11.30.14.33.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 14:33:27 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: linux-kernel@vger.kernel.org
Cc: Yuval Raviv <yuval.raviv@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-hwmon@vger.kernel.org (open list:HARDWARE MONITORING),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS),
	bcm-kernel-feedback-list@broadcom.com
Subject: [PATCH 1/2] dt-bindings: hwmon: ina2xx: add ti,ina236 compatible
Date: Mon, 30 Nov 2026 14:33:09 -0800
Message-Id: <20261130223310.2979752-2-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130223310.2979752-1-florian.fainelli@broadcom.com>
References: <20261130223310.2979752-1-florian.fainelli@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

From: Yuval Raviv <yuval.raviv@broadcom.com>

The INA236 is electrically identical to the already-supported INA232
(same calibration/shunt/bus-voltage/power-LSB characteristics, no
configurable shunt-gain). Add it to the compatible enum and to the
same ti,shunt-gain/ti,maximum-expected-current-microamp exclusion
lists as INA232.

Signed-off-by: Yuval Raviv <yuval.raviv@broadcom.com>
[florian: commit message, description]
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
 Documentation/devicetree/bindings/hwmon/ti,ina2xx.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/hwmon/ti,ina2xx.yaml b/Documentation/devicetree/bindings/hwmon/ti,ina2xx.yaml
index a79ade3142fa..410d2deddcae 100644
--- a/Documentation/devicetree/bindings/hwmon/ti,ina2xx.yaml
+++ b/Documentation/devicetree/bindings/hwmon/ti,ina2xx.yaml
@@ -31,6 +31,7 @@ properties:
       - ti,ina232
       - ti,ina233
       - ti,ina234
+      - ti,ina236
       - ti,ina237
       - ti,ina238
       - ti,ina260
@@ -117,6 +118,7 @@ allOf:
               - ti,ina231
               - ti,ina232
               - ti,ina234
+              - ti,ina236
               - ti,ina237
               - ti,ina238
               - ti,ina260
@@ -140,6 +142,7 @@ allOf:
               - ti,ina231
               - ti,ina232
               - ti,ina234
+              - ti,ina236
               - ti,ina260
               - ti,ina700
               - ti,ina780
-- 
2.34.1

