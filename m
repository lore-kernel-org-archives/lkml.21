Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.101.248.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798191544;
	b=0GN4hLp2YytzMMIVSopnxFkNi+rEaLyadvUwEdfCvqbCQWcbW66TI9dueoiheCuFXuko
	 OTzNPONvp7tZLKy8MbdTlQgpw8HP6LmxCH1T+BmNGnTjhhjbxMZpz4weBuXOhqXoie6wL
	 i/P5RvRaljzWbwbNrw+NPewqBGOv+k50HU8UWp7WAZkS2hflsl5bc2CuZ7q+etH1fIgw6
	 LYTS5R5+quzs8VDBqiiejYqCFZosr6bNsnYvXTokSXwW9ALHjxBZZBHAnevclZCmV1N/u
	 bUpbBzJ2T6fEt6IX9L491kVE+RnyI84eDR4Tjpjj9InbhBZW7XldQinaGfvZJ+HA8Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798191544;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=u7wHcOEChGmSskitmMjowhq51t1lEs+hQkaLxwzFVv8=;
	b=nETXnRb+eOy/btBBb1umPuspSjx8ZLMTwz/vWkmmkfRDjzYJv/VvSkxvNs+eQOKQ7qaB
	 hmDoFRES0qvyhapIHL3LWxckFFlPVsudo3PpHTWtR1gLfyaX//Sd9Vj0Uk184ggle9E2D
	 fzRuzo659OISX0EoVC4DmXrVzApnQsQzLfYTx4p7wcENYlkBRxKIV0SUvfT4FWE2w2G1c
	 ClPwwkUPAO20W02AFXOJlxxsA+71m9USVhrA4bgbjPOwUv7NqlJLolqVo9gaa3WRo4S+a
	 nMocp8ajcdMqznuS65nvhdmp00D1lusFaxPfNM5KTSucUvFCcFQwA/I8aWSgKPi3T3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=eswincomputing.com;
	spf=pass smtp.mailfrom=eswincomputing.com;
	dkim=pass header.d=eswincomputing.com header.i=@eswincomputing.com header.a=rsa-sha256 header.s=dkim header.b=eqsgct1w;
	arc=none smtp.remote-ip=46.101.248.176
Received: from zg8tndyumtaxlji0oc4xnzya.icoremail.net (zg8tndyumtaxlji0oc4xnzya.icoremail.net [46.101.248.176])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BD1F1606A31A;
	Fri, 25 Dec 2026 09:39:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD1F1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=eswincomputing.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=eswincomputing.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=eswincomputing.com header.i=@eswincomputing.com header.a=rsa-sha256 header.s=dkim header.b=eqsgct1w
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=eswincomputing.com; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=u7wHcOEChGmSskitmMjowhq51t1lEs+hQk
	aLxwzFVv8=; b=eqsgct1w8EBrs10Xg785quyOMHnqukcponEpOWEEXxh99pbDrA
	ckzrWvlf2ucXFc+1PpYiZ0vVdHfWG3P6oQawXIEY3M6OG72AzSOR200h9SwwfTKV
	XqNu8DGtOcSJF4S+4+3sPILN42wpKsO9MkZkRLqzJWdBZ6JX5iaUKrYRY=
Received: from E0005152LT.eswin.cn (unknown [10.12.112.113])
	by app2 (Coremail) with SMTP id TQJkCgBXEBqlOS5rSCMGAA--.2459S2;
	Fri, 25 Dec 2026 17:38:47 +0800 (CST)
From: dongxuyang@eswincomputing.com
To: "Daniel Lezcano" <daniel.lezcano@kernel.org>,
	"Thomas Gleixner" <tglx@kernel.org>,
	"Rob Herring" <robh@kernel.org>,
	"Krzysztof Kozlowski" <krzk+dt@kernel.org>,
	"Conor Dooley" <conor+dt@kernel.org>,
	"Philipp Zabel" <p.zabel@pengutronix.de>,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org
Cc: ningyu@eswincomputing.com,
	linmin@eswincomputing.com,
	pinkesh.vaghela@einfochips.com,
	dongxuyang@eswincomputing.com,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v1 1/2] dt-bindings: timer: dwc: Update resets property items
Date: Fri, 25 Dec 2026 17:38:42 +0800
Message-ID: <20261225093842.212-1-dongxuyang@eswincomputing.com>
X-Mailer: git-send-email 2.55.0.windows.4
In-Reply-To: <20261225093808.192-1-dongxuyang@eswincomputing.com>
References: <20261225093808.192-1-dongxuyang@eswincomputing.com>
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
X-CM-TRANSID:TQJkCgBXEBqlOS5rSCMGAA--.2459S2
X-Coremail-Antispam: 1UD129KBjvJXoW7Ww43tF1kXF1rJr4rGFW8Xrb_yoW8Gr4rpa
	yxCFs2qF93XF13Xw4kJFn2k3W5Zas8Cr42kF1IgwsFyFW7Ja1YqF4akr1jqFW3Ar4I9FW3
	WF4xuw4Yya4jyr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBv14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4U
	JVWxJr1l84ACjcxK6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gc
	CE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E
	2Ix0cI8IcVAFwI0_JrI_JrylYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJV
	W8JwACjcxG0xvY0x0EwIxGrwACjI8F5VA0II8E6IAqYI8I648v4I1lFIxGxcIEc7CjxVA2
	Y2ka0xkIwI1lw4CEc2x0rVAKj4xxMxkF7I0En4kS14v26r1q6r43MxkIecxEwVCm-wCF04
	k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18
	MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr4
	1lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1l
	IxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4
	A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x0JUXJ5wUUUUU=
X-CM-SenderInfo: pgrqw5xx1d0w46hv4xpqfrz1xxwl0woofrz/

From: Xuyang Dong <dongxuyang@eswincomputing.com>

The DesignWare DW_apb_timers IP has two active-low reset inputs:
presetn resets the register interface logic in the pclk (bus) domain,
and timer_N_resetn resets the counter/timer logic in the timer_N_clk
domain. The existing snps,dw-apb-timer binding only describes one.

Update snps,dw-apb-timer binding to allow up to two reset lines,
matching the hardware capabilities of the DesignWare IP family.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Xuyang Dong <dongxuyang@eswincomputing.com>
---
 .../devicetree/bindings/timer/snps,dw-apb-timer.yaml         | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/timer/snps,dw-apb-timer.yaml b/Documentation/devicetree/bindings/timer/snps,dw-apb-timer.yaml
index d33c9205a9093..4d30cd01ac65f 100644
--- a/Documentation/devicetree/bindings/timer/snps,dw-apb-timer.yaml
+++ b/Documentation/devicetree/bindings/timer/snps,dw-apb-timer.yaml
@@ -25,7 +25,10 @@ properties:
     maxItems: 1
 
   resets:
-    maxItems: 1
+    minItems: 1
+    items:
+      - description: Timer ticks reference (timer_N_resetn) reset
+      - description: APB interface (presetn) reset
 
   clocks:
     minItems: 1
-- 
2.34.1

