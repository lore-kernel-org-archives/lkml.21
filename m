Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796376750;
	b=y31NXr2NW6rdXLqBLmb3ZFY2yzrtN6DKhX1XIu7BhRbj36mpdiAHE5ZncvCtPJEe8d5Z
	 g5pRt48ps38A5aVGKvXWHJC5HXE4JdGkgUQetZejHro1iM+iAjKoBqo8hM4F+0hNyOxn9
	 de2ShmXrADeZ1szsuRgg+oK0ZkrCRwyzg46qK7TKu85AhUOVXlMCcR9XF+qWpXjXRawJK
	 h2Quw17HoR+LCkWl5kIJ+F3a9INAs9vl3/YrVJKbyFGhTaTscoiZv6BMWvdxThiSrqBhm
	 qPKqgP1Jx/E3xbnZq9fVMewbPPhJhT00ciAgGPkDnFNoX2q/9Pnii7bkQ2dSrEb9CPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796376750;
	h=DMARC-Filter:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:
	 X-CM-SenderInfo;
	bh=/b4NtOmmrGsElRftRoDFBtcT242wgevX+/lpqrTA3zE=;
	b=0G0f5VaKWPpc4ZcqFhrFZQ595Iv9gzx+JDa0Et3oIzCLqSBddlSRkoTNNLomfMU6VJ3i
	 1+Q2lxvPGQ+N8GEpyBtX0CFY/j3dDnEz2Fq2KxcneL6Wtk3wU2ZuER83fE0BklpPXbnHg
	 Ni/eoZyN3ypHLkM/bfV48PGkTtNqRi6uj4B3WeZkgrPuGcs3GCxPiQkD5/df66qiWKVQn
	 VARnF/NCEIPSy0qmXFaxstCpttlJ5gvg12TU54CoMq6oWDAgsmPiZM2S4a4zjjO/0nWul
	 2uAI18SQb0W4Gcimc9GHXGzTa8sTPvxRpVEHYgjI8uKyJkEi1K3gTs+U6QjwGQlvezw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iscas.ac.cn;
	spf=pass smtp.mailfrom=iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20C28606A322;
	Fri,  4 Dec 2026 09:32:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20C28606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iscas.ac.cn
Received: from edelgard.fodlan.icenowy.me (unknown [112.94.103.171])
	by APP-03 (Coremail) with SMTP id rQCowAA3RpeViBJrc0lcAg--.676S2;
	Fri, 04 Dec 2026 17:32:07 +0800 (CST)
From: Icenowy Zheng <zhengxingda@iscas.ac.cn>
Date: Fri, 04 Dec 2026 17:32:03 +0800
Subject: [PATCH] dt-bindings: mailbox: th1520: add compatibles for other
 mboxes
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
Message-Id: <20261204-th1520-mbox-binding-other-mboxes-v1-1-4781f2658f52@iscas.ac.cn>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXNywrCMBCF4Vcps3YgEy8VX0W6SNpJM4KJZKIUS
 t/dWJffWfxnBeUirHDrVij8EZWcGujQwRhdmhllagZr7IWsOWGNdLYGnz4v6CVNkmbMNXLZJ1b
 s6dizIxeuHKBlXoWDLPvFffhb3/7BY/11Ydu+h94F2YQAAAA=
X-Change-ID: 20261204-th1520-mbox-binding-other-mboxes-7137ea1af8ef
To: Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>, 
 Fu Wei <wefu@redhat.com>, Jassi Brar <jassisinghbrar@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Michal Wilczynski <m.wilczynski@samsung.com>
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, Icenowy Zheng <uwu@icenowy.me>, 
 Han Gao <gaohan@iscas.ac.cn>, Icenowy Zheng <zhengxingda@iscas.ac.cn>
X-Mailer: b4 0.15.0
X-CM-TRANSID:rQCowAA3RpeViBJrc0lcAg--.676S2
X-Coremail-Antispam: 1UD129KBjvJXoW7Kw45WFykGw45Xry7tr48Crg_yoW8XFWkp3
	y2kFW8tF4kXFnxuwnrtF1fCF42qFZ5ZFZ0kwn8KasrJr90gFyfX3yakFn0gF95XFyFqFWa
	yanYgr15CFn2y3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9Y14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26ryj6F1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26F4j
	6r4UJwA2z4x0Y4vEx4A2jsIE14v26F4UJVW0owA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gc
	CE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E
	2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJV
	W8JwACjcxG0xvY0x0EwIxGrwACjI8F5VA0II8E6IAqYI8I648v4I1lFIxGxcIEc7CjxVA2
	Y2ka0xkIwI1lc7CjxVAaw2AFwI0_Jw0_GFyl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x
	0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2
	zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF
	4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWU
	CwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCT
	nIWIevJa73UjIFyTuYvjfUonmRUUUUU
X-CM-SenderInfo: x2kh0wp0lqwv3d6l2u1dvotugofq/

The TH1520 mailbox has a weird design: for the Nth mailbox, the overall
interrupt control registers is in the Nth 4K page, and the other 4K
pages are 3 individual channels, so mailboxes with different ID behave
differently.

As the user manual assigned names for all individual mailboxes, add
compatible strings for the previously unsupported mailbox with their
name at the end of the compatible string. The currently supported first
mailbox, called C910T, has its compatible string kept unchanged for
compatibility.

Signed-off-by: Icenowy Zheng <zhengxingda@iscas.ac.cn>
---
 Documentation/devicetree/bindings/mailbox/thead,th1520-mbox.yaml | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/mailbox/thead,th1520-mbox.yaml b/Documentation/devicetree/bindings/mailbox/thead,th1520-mbox.yaml
index 0971fb97896ef..2d548abe8fd6f 100644
--- a/Documentation/devicetree/bindings/mailbox/thead,th1520-mbox.yaml
+++ b/Documentation/devicetree/bindings/mailbox/thead,th1520-mbox.yaml
@@ -17,7 +17,11 @@ maintainers:
 
 properties:
   compatible:
-    const: thead,th1520-mbox
+    enum:
+      - thead,th1520-mbox # C910T
+      - thead,th1520-mbox-e902
+      - thead,th1520-mbox-c906
+      - thead,th1520-mbox-c910r
 
   clocks:
     items:

---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261204-th1520-mbox-binding-other-mboxes-7137ea1af8ef

Best regards,
--  
Icenowy Zheng <zhengxingda@iscas.ac.cn>

