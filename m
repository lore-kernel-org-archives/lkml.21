Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797106552;
	b=tN7KJBv2TFkcMrFxhEOxFF4l19ih6OiBIPKlKnBoFmEUB601Q7nink44pDqp/xoJZ8Dl
	 j6LyuV6bX4WdJ4IZvt9DQbmHTbSePVFDMDIJgLZIBCTRRIrUtniAlZL5e2cPkpR2QGasX
	 YTPt2+q5NH0RAASbfs3Q0+hx0EbXK7zv3ILas9b8V4fBniGfJAQrUEBL9LXQPTreovSMI
	 jqvXPWEDot1EKG32M7Q8d+AyjeHDwfzEk1iAm8RmhsFv4eRARnSkeon/SdTLNBaIrn9FF
	 SUBngzRYVaMfbfxySBDNxSk/XyMpCTnz1rxjrJYq4dptkfWQy0QhTq1CKcoRsBY21ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797106552;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wihbE7x1e1+dNkR7lzpxhUzakjz5rXweUrcFmJ9iCjQ=;
	b=LphCPDf6d8hJpUzLrDOB6DAFFgTXURiVzLPZWbufsusjNk0ohweTQ3xKu+a8lZj6VkTa
	 BTm+QJ96v6LY85ds915OYiwWgWB/PFo4jbvO8tTZ/agYxv4dEEW7RcmnuJnUOpr8dIt15
	 tkX3YPJj+9anDxVXHYH9kgOQC97FMkzAdi1tYuHF7OPV9ynrNCj1JFa3vVePq8mwZBztO
	 3lUouf52StlL1inrqzayJIdyTlIpYH9BAGHve4dO6riUR9cPVpSov97Vb31BJgtXW9iXb
	 fmiMZGeBc5n8J1CjiYO1sehCnIZGzXLyUwsBmtOyo8zkYcSw2Y/tESMawGa5nPWyjXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=frZdx+fh;
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09326606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 20:15:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09326606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=frZdx+fh
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-53664b4860bso24466171cf.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 12:15:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797106551; x=1797711351; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wihbE7x1e1+dNkR7lzpxhUzakjz5rXweUrcFmJ9iCjQ=;
        b=frZdx+fh3dvlrrWINOPCGN2kFgiE03y9aBp9q2aOwWhPH/30Suy2fnLbDwyy5ajtmY
         tTXerlCHnlqV267jycKfOZ1BXBENjCtvRIAwzoO+3uvigq93HLx5eJ7pIQXIWo7Vv1qi
         WNOu2L3uXnmEeol0K2glP4LoMTlgwk1Ei8yI4OreTZvkO6Ng3/zSvsmzf48UCGxMZ9g7
         ZkPsE4TlvmX13GQSZxPrU4oKy244y1PIXcYQxzld5P6SSliF1+Qg8E6OsJvYuPako0/n
         orY4m+GanKWso6MLYmGnX7IucNlZ8wOCZGW3LkZy6PA26VvVSsT/HuuTUTpHvCQvOpnL
         8YiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797106551; x=1797711351;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wihbE7x1e1+dNkR7lzpxhUzakjz5rXweUrcFmJ9iCjQ=;
        b=o4VPfx+q5I8VDq9ZvfaimQDtTUdP4Y0VeSFb6HPDx16LO2wuV6Ap23Db8iTT1GWK7v
         zKrMG5SW8OWtuKAhKSznlnLjWBMETgGqufQHcwhw/amOp9uxlL6HWSSuZdXH7V7rTdXN
         H6O1FvXxRFxifK2GFV3P5VAHrPzGfmmo0M9bfNVRd6hhVhxqRhB1M57GTGEE69ij+RSc
         us8ZrvX0bz5TAiCPu4ff7JAQQUiwuPr0QIgCgoc5Ux4WytaPr/TCPjd/lNQRjSN2A4We
         qmvKBfsH+cNrbfVbnOr/Rbey4c1kXKiLSDSMav4V1K1pyu6CNUni2jLZKQsFnrxDL/0v
         GJ1A==
X-Forwarded-Encrypted: i=1; AL+hErHYY5AGb3/uCMUf2Qtrhs7pdjyMLlDLxVQv4sLPMmZD6o81JcH3ooPzuW0RzXgU/ULuZi+KPbf1cDeTgiA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9sFUemPT1c/wPurwGtpiRF6wBCL/aSB97uYokCn2yTgJaBx5WO
	RWaF+LD+2GdZ0+fTQSXtPT4d3V1ewxt31tVEHLSAp/6c+NHwXVSwBzXYkDIR4BOCGCgqZw==
X-Gm-Gg: AZFdTZfwz0/XFwmmKG0+58OZOq0Jc7znJtpdt9Rjusq6fhgpCfrtTu9iDoEnJJPDfJX
	/ZyLYN/3lpwsJNrIhBXbflbmcO9GZelwzYz/GyzvoA8mLc9Mm8vieJ7Fi9QIVNwjq72iob4MmJS
	JBH2AzjifhU9jINRUzBQv8JSVbM3Ft74TkgzRLgTeKXDLvpnWJebrZSGkxiwm1loUEMj+AD14tT
	KEjQqkGI3Xghe+hiYt0OSIiE1c7b9tqOtmWN3xLZ+Au4CyLv/qA1OVE9JW9b68lK1oTAQew94A6
	ZG4hgGZnMmN2leHYI/4KnCx47yxYS5WBgoBlaakTKdMlsi8hqwIxTrp3QOqc0evFZ3Qr1ftnPAw
	Bgbp2tzVnKNR+EMZN2pZiafbIISVq5TFKbDntDF0PnFgeHpySVgvCNHkjap3WZR+p6Mn6c7HonW
	Ke++GISFI5O6iMeNqp7vV+ctN/yZgthGmCh6seg539I2d4zC6xS3AGpEb6UJ7Gs7pHkFhuNPbHT
	tgG/+sJ1+ZtjL8Oyi0GObze1XsUrFlq8QQz0I8pHEkr0Lv0FDiCtAAU7PC1ZoVN+boEBPKkz8/B
	ZwQHqhif2n9J8bhCTu/igtjCLzPOpGjfQgITwVfBvtWL2E8lQDYHihR91GLLczl6TdS1a8jChAA
	ekIvX
X-Received: by 2002:ac8:5d4e:0:b0:533:9381:7603 with SMTP id d75a77b69052e-55eab58ac3fmr33083741cf.12.1797106550924;
        Sat, 12 Dec 2026 12:15:50 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92405a34d79sm634856d6.18.2026.12.12.12.15.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 12:15:50 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Dennis Zhou <dennis@kernel.org>,
	Tejun Heo <tj@kernel.org>
Cc: Christoph Lameter <cl@gentwo.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] percpu: add kernel-doc summary for pcpu_block_refresh_hint()
Date: Sat, 12 Dec 2026 23:15:47 +0300
Message-ID: <20261212201547.38-1-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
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

kernel-doc -Wall reports a missing initial short description for
pcpu_block_refresh_hint() (mm/percpu.c:765): the comment starts with
the bare function name and has no "function - description" summary.
Add one so the generated MM API documentation has a summary for the
function.

Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 mm/percpu.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/percpu.c b/mm/percpu.c
index d7883507dc15..1747adfae33d 100644
--- a/mm/percpu.c
+++ b/mm/percpu.c
@@ -763,7 +763,7 @@ static void pcpu_chunk_refresh_hint(struct pcpu_chunk *chunk, bool full_scan)
 }
 
 /**
- * pcpu_block_refresh_hint
+ * pcpu_block_refresh_hint - refresh a block's free-space hints
  * @chunk: chunk of interest
  * @index: index of the metadata block
  *
-- 
2.43.0

