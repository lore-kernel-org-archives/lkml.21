Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797229907;
	b=kMFnGYSi73M84bZOu5Qtn30C2uTDghVy5MqaGUqVhLOpExqKrYkDOGIRFZ3YxOSF6A/9
	 QAO9s9WCR0oMSOAmT2KzthR/Kh3CubOzRhoOBvPLspao0v9naNFSiIw/fNucckb5+1Vz1
	 5vxcT/UgHjx1Gc8uOohHmDYQDPO2QvSynKxm2pvb8b3JKt2TVgj4mdOSaV2nXzmxzUjt8
	 phSfZStptj0q6GmOtabj5/x9K+8NgXeD79Via1SKSOFfs508w6XeIn1QWQIflFMQ/RsjK
	 kFpXtyg3AIVKTAICot3On4F74elR/dvRHjmJDEpGEjSy7goYvddf330sr4jBaMeTO4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797229907;
	h=DMARC-Filter:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:
	 X-CM-SenderInfo;
	bh=sqJaF3aDq6xgY7O/1cSuH0iZyY5ew2LgPoMHEQS3YP0=;
	b=Kf+F1plhY310javpvi+xbpjvW0jEuxUvBOksUkebh4Bte3+0sSiOuBJtGlRVqGmmYtW1
	 3r1BePAmpnCr1cKz0bomqiJ4/Yy3NMSsd8GiWCocsVKTvzl+ehL55ToZnUPJBJAzCG594
	 4Mgb16z47wZLw6/yCEb0q4NowUuMReCL3+IgBSBCjx4NxnBesYgDrYp76xUXxIoqR47/w
	 FqTL4M3Qx+Awjd0crCshLUg6T+EL3cyTyuQ8NFdhyrfstDuzwwT9ocW+8k5BMm6yO0Qce
	 WE97USUJ80p5Ar17e/+QvXg42KVwd7xGCXtBXlQWrtHbiMdGHEweoftP1tdkonamT/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iscas.ac.cn;
	spf=pass smtp.mailfrom=iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C707606A32F;
	Mon, 14 Dec 2026 06:31:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C707606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iscas.ac.cn
Received: from edelgard.fodlan.icenowy.me (unknown [112.94.100.186])
	by APP-05 (Coremail) with SMTP id zQCowAAXsrc3jR9rv409Aw--.1685S4;
	Mon, 14 Dec 2026 14:31:23 +0800 (CST)
From: Icenowy Zheng <zhengxingda@iscas.ac.cn>
Date: Mon, 14 Dec 2026 14:31:14 +0800
Subject: [PATCH 02/12] dt-bindings: mailbox: th1520: add a cell for channel
 flags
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
Message-Id: <20261214-mailbox-th1520-add-a210-v1-2-248d1d2eb083@iscas.ac.cn>
References: <20261214-mailbox-th1520-add-a210-v1-0-248d1d2eb083@iscas.ac.cn>
In-Reply-To: <20261214-mailbox-th1520-add-a210-v1-0-248d1d2eb083@iscas.ac.cn>
To: Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>, 
 Fu Wei <wefu@redhat.com>, Jassi Brar <jassisinghbrar@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Michal Wilczynski <m.wilczynski@samsung.com>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Han Gao <gaohan@iscas.ac.cn>
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, Icenowy Zheng <uwu@icenowy.me>, 
 Icenowy Zheng <zhengxingda@iscas.ac.cn>
X-Mailer: b4 0.15.0
X-CM-TRANSID:zQCowAAXsrc3jR9rv409Aw--.1685S4
X-Coremail-Antispam: 1UD129KBjvJXoW7AF45tF18tFy8ZFyfGr15urg_yoW8GF4kpa
	y3Ary0qF4kJFnxuw42qr18CFZ0gas5XF90kwnxtas7X3s8KFy5tr4ay34Yq3s8JF4IvFW2
	vanY9r1UJF1qyFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmF14x267AKxVWrJVCq3wAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2048vs2IY020E87I2jVAFwI0_Jryl82xGYIkIc2
	x26xkF7I0E14v26ryj6s0DM28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8wA2z4x0
	Y4vE2Ix0cI8IcVAFwI0_tr0E3s1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI0_Gr1j6F4UJw
	A2z4x0Y4vEx4A2jsIE14v26F4UJVW0owA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1l
	e2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI
	8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwAC
	jcxG0xvY0x0EwIxGrwACjI8F5VA0II8E6IAqYI8I648v4I1lFIxGxcIEc7CjxVA2Y2ka0x
	kIwI1lc7CjxVAaw2AFwI0_GFv_Wryl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_
	Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1V
	AY17CE14v26r4a6rW5MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAI
	cVC0I7IYx2IY6xkF7I0E14v26F4j6r4UJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIx
	AIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2
	KfnxnUUI43ZEXa7sRipB-tUUUUU==
X-CM-SenderInfo: x2kh0wp0lqwv3d6l2u1dvotugofq/

Currently the ACK polling behavior of channels are hardcoded in the
driver as the same with the vendor driver/firmware. However, some
alternative firmware would expect different ACK polling behavior.

Add a new cell for specifying flags for the mailbox channel.

Signed-off-by: Icenowy Zheng <zhengxingda@iscas.ac.cn>
---
 .../devicetree/bindings/mailbox/thead,th1520-mbox.yaml        | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/mailbox/thead,th1520-mbox.yaml b/Documentation/devicetree/bindings/mailbox/thead,th1520-mbox.yaml
index 2d548abe8fd6f..3e160c9ace499 100644
--- a/Documentation/devicetree/bindings/mailbox/thead,th1520-mbox.yaml
+++ b/Documentation/devicetree/bindings/mailbox/thead,th1520-mbox.yaml
@@ -55,9 +55,12 @@ properties:
     maxItems: 1
 
   '#mbox-cells':
-    const: 1
-    description:
-      The one and only cell describes destination CPU ID.
+    oneOf:
+      - const: 1
+        deprecated: true
+        description: The one and only cell describes destination channel ID.
+      - const: 2
+        description: The destination channel ID and flags for the channel.
 
 required:
   - compatible
@@ -88,6 +91,6 @@ examples:
         clock-names = "clk-local", "clk-remote-icu0", "clk-remote-icu1",
                       "clk-remote-icu2";
         interrupts = <28>;
-        #mbox-cells = <1>;
+        #mbox-cells = <2>;
       };
     };

-- 
2.56.1

