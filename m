Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797940879;
	b=MFaZli7bDc3e5aXSJZjDN1hPkEBvpJS4N7xkE2sF/Uy8JG8njYfU77xnJ1+cYy4hnjEV
	 kckmT3YSpFs/dPB+DpvxSrxjvWJJW8s98HmBCZnh67VLumUBOolVqgiwgTn4u2E3CAUCr
	 F286jX1ETgLETp1voSdoyodImfB9FrqtA1e12l7WQkNlCaO02KrT6/DFXBn9aKi98/llN
	 4yqqZbj4tyEz2Y/ThDYjng9KT9kPPgmEXver2Q2nBPrHIiC4hQoxktluW9afjnb5dPFoA
	 zu0h9cRx1dFFxuKQLZPayJ2eU3nzs/BJ7jYy0qZSMZw+cp4w+RFUZ4o/LxLBLzO4FSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797940879;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-CM-SenderInfo:
	 X-Coremail-Antispam;
	bh=aP4mnE4Lp8C9w/Do+2WEcCLYXXzDhB0l4g/ikHL0qyU=;
	b=Vam9MbX8ZHS2BtmaBUvx0wpWwSMh213r9O8/5fD94xciYhMJur9WyjiX6dnylIaqC6C6
	 ECWCTrZj2YzZX551o96EAWktuqwh8PibH1NwiscwgIPZHLGCddOR4UypwxE5MOTrqCfah
	 eyCw/iotT686IVL+ELnrztDwCaoOww0Mb1Mm6fot/HFmb61H1ystrHkiuFFx8nXRIjvgm
	 8Nk/VXtHcySdXmef3Fv9YZ8DYUvJsVprylCcp+MUmFJWYbZJq5N3ogZhIzvZuI0WQ+1nq
	 LaM/BNuHxsIUvC03HSu9z7SoXq3iPvvVvsSviu8vsbE2rca9FsiDnt7uqGk9OUCoxxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C95BB606A680
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:01:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C95BB606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [10.2.5.213])
	by gateway (Coremail) with SMTP id _____8DxztCMZipr1jcrAA--.11649S3;
	Tue, 22 Dec 2026 20:01:16 +0800 (CST)
Received: from localhost.localdomain (unknown [127.0.0.1])
	by front1 (Coremail) with SMTP id qMiowJBx6c2JZiprk1FAAA--.59190S3;
	Tue, 22 Dec 2026 20:01:15 +0800 (CST)
From: Bibo Mao <maobibo@loongson.cn>
To: Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Huacai Chen <chenhuacai@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	iommu@lists.linux.dev,
	loongarch@lists.linux.dev
Subject: [PATCH 5/5] MAINTAINERS: Add loongArch IOMMU driver entry
Date: Tue, 22 Dec 2026 20:00:57 +0800
Message-Id: <20261222120057.2134283-6-maobibo@loongson.cn>
X-Mailer: git-send-email 2.39.3
In-Reply-To: <20261222120057.2134283-1-maobibo@loongson.cn>
References: <20261222120057.2134283-1-maobibo@loongson.cn>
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
X-CM-TRANSID:qMiowJBx6c2JZiprk1FAAA--.59190S3
X-CM-SenderInfo: xpdruxter6z05rqj20fqof0/
X-Coremail-Antispam: 1Uk129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7
	ZEXasCq-sGcSsGvfJ3UbIjqfuFe4nvWSU5nxnvy29KBjDU0xBIdaVrnUUvcSsGvfC2Kfnx
	nUUI43ZEXa7xR_UUUUUUUUU==

Add loongArch IOMMU driver entry information in MAINTAINERS.

Signed-off-by: Bibo Mao <maobibo@loongson.cn>
---
 MAINTAINERS | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 1656342c3780..9512a6f645a7 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -15741,6 +15741,13 @@ F:	arch/loongarch/
 F:	drivers/*/*loongarch*
 F:	drivers/cpufreq/loongson3_cpufreq.c
 
+LOONGARCH IOMMU
+M:	Bibo Mao <maobibo@loongson.cn>
+M:	Huacai Chen <chenhuacai@kernel.org>
+L:	loongarch@lists.linux.dev
+S:	Maintained
+F:	drivers/iommu/loongarch/
+
 LOONGSON AUDIO (ASoC) DRIVERS
 M:	Binbin Zhou <zhoubinbin@loongson.cn>
 L:	linux-sound@vger.kernel.org
-- 
2.39.3

