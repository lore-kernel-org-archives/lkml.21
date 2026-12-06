Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796548323;
	b=3C2X1O5BJYzP/kW719dlItZY3P5c+iUncwuGTypXmVlJAlfxJPGPzmudz+JqGn7YehEx
	 7KFNjisvbHSGEiYFbO/K+zpUq1RUgVsuLMyVuGEpmW+fC0RtuuMVSD+YtatGn8rNlhG+Q
	 H0cmyXB53JqLQbkHpRXtlYX4/PyBFPasjeGN/nXD2JcnQR67fdAsgxBbeZcCsIPOIdb0s
	 iIY9KEo+K1EtWDXh1mec1T0Zlt6uj2Xmovogh9iXUe6UZ6B6AOcVfBuY0SH0LpspBtuWQ
	 iRbMjnQ/D7qLpPjw9EzvAR6+K+q2D/licCagdXKLB1qNdb8NnqFBRi3gy9u11tK/hQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796548323;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=uJTkqckeabMJn+3RuAk/81QvKOXSO3lXaqsEzT2u/hw=;
	b=VC8L8adCc7h1DECLJmg4p24Unq9tt8bTAuMRpZixxYhg7qLZqYAsP/0bkhDq1nJYZ0Tv
	 onduSYoha4WmuqGcoR013HkUm6lcc5VjBMupDCuHG5rXQKICD7TgjGRFb+BNDzox20Zys
	 s9ia+kzzv928fjhlmWbY47zUq9J4TXghdOytFy1GTCXb48/vq8waW2JIcKhevh9o9G+ko
	 KGOFcNyUSRtUSWh0elMWpVZdOyEId+VFJ1sklGDzSuXqs3rBbfgWE+7PzdOrQ69vxQXjy
	 CxnxO7VJfvPqD6cRwjXjDA4EOvjZg4+0yl4Y2R9/tz0VWkXHPNyysbUGHwSiLgd0jjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iscas.ac.cn;
	spf=pass smtp.mailfrom=iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.21
Received: from cstnet.cn (smtp21.cstnet.cn [159.226.251.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9DD5606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 09:12:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9DD5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iscas.ac.cn
Received: from edelgard.fodlan.icenowy.me (unknown [112.94.103.171])
	by APP-01 (Coremail) with SMTP id qwCowAAHMvzUJhVrSXVkAg--.17314S2;
	Sun, 06 Dec 2026 17:11:49 +0800 (CST)
From: Icenowy Zheng <zhengxingda@iscas.ac.cn>
To: Andrew Morton <akpm@linux-foundation.org>,
	Jakub Kicinski <kuba@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	Icenowy Zheng <uwu@icenowy.me>,
	Icenowy Zheng <zhengxingda@iscas.ac.cn>
Subject: [PATCH v8] mailmap: map all Icenowy Zheng's mail addresses
Date: Sun,  6 Dec 2026 17:11:28 +0800
Message-ID: <20261206091128.1650809-1-zhengxingda@iscas.ac.cn>
X-Mailer: git-send-email 2.56.1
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
X-CM-TRANSID:qwCowAAHMvzUJhVrSXVkAg--.17314S2
X-Coremail-Antispam: 1UD129KBjvJXoW7Kr1DJr1UuFWfXw4Dury8Xwb_yoW8XF13pr
	4xKF4rtFykCwnruF4qgryYqF18Xa95Xr4qga4Yv348ZF93Jr1rWrs7Ka98Xr17JFWfurW7
	XFnFvrZa9as7Aa7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUkK14x267AKxVWUJVW8JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26r1I6r4UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j
	6F4UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gr
	1j6F4UJwAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv
	7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r
	1j6r4UM4x0Y48IcxkI7VAKI48JM4x0x7Aq67IIx4CEVc8vx2IErcIFxwCY1x0262kKe7AK
	xVWUAVWUtwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F4
	0E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_JF0_Jw1l
	IxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxV
	AFwI0_Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j
	6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Jr0_GrUvcSsGvfC2KfnxnUUI43ZEXa7VUjuHq7
	UUUUU==
X-CM-SenderInfo: x2kh0wp0lqwv3d6l2u1dvotugofq/

From: Icenowy Zheng <uwu@icenowy.me>

Map all mail addresses Icenowy Zheng had used to the personal mailbox
prefixed "uwu".

All these mailboxes, except the one of Sipeed (which was only used
during a summer vacation internship), can accept mails now.

Signed-off-by: Icenowy Zheng <uwu@icenowy.me>
Signed-off-by: Icenowy Zheng <zhengxingda@iscas.ac.cn>
---
This patch was originall part of the "Verisilicon DC8200 driver (and
adaption to TH1520)" series. All other patches from that series were
applied months ago except for this one.

Changes in v8:
- Rebased on v7.4-rc5.

Patch introduced in v3 and no changes in v4-v7.

 .mailmap | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/.mailmap b/.mailmap
index 21af998382714..ca79f93df8cbc 100644
--- a/.mailmap
+++ b/.mailmap
@@ -397,6 +397,10 @@ Herbert Xu <herbert@gondor.apana.org.au>
 Huacai Chen <chenhuacai@kernel.org> <chenhc@lemote.com>
 Huacai Chen <chenhuacai@kernel.org> <chenhuacai@loongson.cn>
 Ian Ray <ian.ray@gehealthcare.com> <ian.ray@ge.com>
+Icenowy Zheng <uwu@icenowy.me> <zhengxingda@iscas.ac.cn>
+Icenowy Zheng <uwu@icenowy.me> <icenowy@aosc.io>
+Icenowy Zheng <uwu@icenowy.me> <icenowy@aosc.xyz>
+Icenowy Zheng <uwu@icenowy.me> <icenowy@sipeed.com>
 Ignat Korchagin <ignat@linux.win> <ignat@cloudflare.com>
 Igor Korotin <igor.korotin@linux.dev> <igor.korotin.linux@gmail.com>
 Ike Panhc <ikepanhc@gmail.com> <ike.pan@canonical.com>
-- 
2.56.1

