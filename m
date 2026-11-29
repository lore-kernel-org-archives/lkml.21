Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795989717;
	b=ugJdhC+b3HP1AXY5lvlL++VlWxTwcXb3fOQVZDS9LIUI27YBCscppzUhgkrenpN++eJT
	 iKuKClWUuJ1TkSdghyOGxTkpUyGqvsyk00frNWoU9Bqlr32WyEycy95AdH/uDsUgE7WkC
	 w6fl+W+q+7BRnYyMXjWEtjsyPYKBx6gXnDTRsH1K3rgxVStxrlP7mskpalzoT8WwtQ35w
	 I8TTpBDTPD6SJMcn9w49+UnjpO51Pohl1ScbPXxB9D33tKhUZQbuEUt9K3rf6FZUBQVv3
	 C4bnJAZKV8sjppisf88pMCqe/acS7YJuj2Chu6amTrz+sPivR88y7YmdTcKyacQO9kA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795989717;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=i9FAaMAzpWB3uwKo6XUO4HSW+JIvtRjei0zlJ0vcDv4=;
	b=1ART4m/t+qYRl614wqnJuezwK0mprSC5sRXy33YWW9KejgnuPs8nn9Mhd8NnqZW0z40t
	 t7gSrOYIca9txZlfWskTbuC3rznecGS1a6sIngvP7IAUn9MI2aAWYKnh+6hwGERs59wl3
	 NEWrH2X8MBsYLewu6s7caLTu6yJV8w2kTGf15zPAN/0TGIwMR/gO6mIiQSeSKZ+5WDh54
	 bivTzJIrLOTOp6VADWO6Hd3uoB6EheZh8Yy5p1YiaXwh1T7dxMWQ9iJ+zwOeAw6QnVMsY
	 35JsKOR/Iw29M/iIHeSURemMiwV7dekZUd8mkiqmJlj63yppfBJZLJOPs99AH8XUkAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ERo4OaOF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F02D606A31C;
	Sun, 29 Nov 2026 22:01:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ERo4OaOF
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795989716;
	b=uaCOksOOhvToaaDJEK3H6pEXAvIGOdnFiYb9YdI5hzfbdIMzq0Jt1wAPq4xKvWrm9/NU
	 jp7U7RhvhlaAcncOh3xxTEBoAvABAx/1U2n1hR+o2ev1MEJn2APb4Oe3lgWsCM4YgB71T
	 RkDtbYhWcKelNe1x8jBF83GJUCMVsII0hMT6/tSkaqreiCNJ5ACCrNj4E06raX2MwtZa6
	 QSZmcRtYhINSN2I2bb9tAPXFaWMSFij9UXdyajTPpgITV8rdpUlLbqSe6deTllu35/YXY
	 fS9MCQPIf6o4xGgeRG0iEAI7PeBfbycQmYWoMCBIXQFnHnwO0CPF/5K80dqtbe/fHYA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795989716;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=i9FAaMAzpWB3uwKo6XUO4HSW+JIvtRjei0zlJ0vcDv4=;
	b=KooaYlXcOjpw+EMXO2ex2oqMMsSnS6JFmnmXRN5ciV8VWeH54KRm01YmXuENPEwUzkZz
	 4UOzv0/af3AAq3y+Y4BVTqbJ9RW4r5JZLrm1jBe6ZKmXN4TqEp10YhwNc+p9tcqpSGgrQ
	 cUfT6QpG6/9JqHu/h6xfo0PNcc63cfxUaWkXXlGEVD0uMcutfstMW5tssw3LsVsiOexEf
	 zuPk1zIqXCivFh75UL7UF9xAtynnr1oNVpFHFhfzLVgraAsA1r/MBQV1nV/7PjD5mSTu4
	 NK21NQg5VSpKuE/5io7pio6B3+ARdeDZ9mHrQ5vHH4sIusm0zQnnkLC+92ZCWP/phag==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D1E051F00898;
	Sun, 29 Nov 2026 22:01:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795989716;
	bh=i9FAaMAzpWB3uwKo6XUO4HSW+JIvtRjei0zlJ0vcDv4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ERo4OaOFlL/qCnwWx2ZA4bJE8mx8k9ZTb2rS1kx5btDGsAbxeeFA6043AKqciwZP+
	 55OUBMbRjt8GOZENUG8jKRK8jwh5sLgZLcQ/NLfl40b5ZaKbn8o4StuG77J4V8gWF3
	 lmc/abng5nWA47V+XYyM28TJHibivE+mbTMc61gv1uZBni6XN75C6gN/1fFjKbUX/h
	 OU8XsLFcfLBj1hLp9Vq2ZgqlX9DAyCbxqbcM/dT3FV2Ki16ukdsko3nb+5PFssOKGv
	 9HX4/hs4BMK+fczW7e6qsbpzrxtzbgMubAWRjV8EpIgIbh98En/QgdwcWaeQk8IqTx
	 JwT32FlIsr52w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5DBF94E5B7;
	Sun, 29 Nov 2026 22:01:53 +0000 (UTC)
From: Jens Glathe via B4 Relay <devnull+jens.glathe.oldschoolsolutions.biz@kernel.org>
Date: Sun, 29 Nov 2026 23:01:45 +0100
Subject: [PATCH v2 1/3] dt-bindings: arm: qcom: Add Lenovo IdeaPad Slim 5
 variants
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
Message-Id: <20261129-x1-ideapad-slim5x-v2-1-2afd9ddee194@oldschoolsolutions.biz>
References: <20261129-x1-ideapad-slim5x-v2-0-2afd9ddee194@oldschoolsolutions.biz>
In-Reply-To: <20261129-x1-ideapad-slim5x-v2-0-2afd9ddee194@oldschoolsolutions.biz>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Jens Glathe <jens.glathe@oldschoolsolutions.biz>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795989712; l=1300;
 i=jens.glathe@oldschoolsolutions.biz; s=20240919;
 h=from:subject:message-id;
 bh=QsTVRKL91rgHjW4ewAqv8HcKo6Ba0V7eOD1ndj8Cd0k=;
 b=ba907KfjWBmIdStvh+MEKiFn3TdQEHHXI/YAr+HT078atWgP3y4ghUfBwY7dBHNDTnRqYoRS4
 inj0v6yKfGwCIwibNX/GF072iNAt1Cuy9RVguIpm9oenWU4ThGvsLSi
X-Developer-Key: i=jens.glathe@oldschoolsolutions.biz; a=ed25519;
 pk=JcRJqJc/y8LsxOlPakALD3juGfOKmFBWtO+GfELMJVg=
X-Endpoint-Received: by B4 Relay for
 jens.glathe@oldschoolsolutions.biz/20240919 with auth_id=216
X-Original-From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
Reply-To: jens.glathe@oldschoolsolutions.biz
Content-Transfer-Encoding: 7bit

From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>

Document the Lenovo IdeaPad Slim 5x 14Q8X9 (machine type 83HL),
a Snapdragon X Plus X1P42100 (Purwa) clamshell.

The chassis is sold with either an LCD panel that needs a PWM
backlight or an OLED panel that does not, so give each SKU its
own compatible. Also add a generic "lenovo,ideapad-5" fallback
for drivers that match a whole family, such as the QSEECOM
allowlist.

Signed-off-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index a7157795870cd..04e5448d5e0ed 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -1348,6 +1348,13 @@ properties:
           - const: asus,zenbook-a14-ux3407qa
           - const: qcom,x1p42100
 
+      - items:
+          - enum:
+              - lenovo,ideapad-slim5x-lcd
+              - lenovo,ideapad-slim5x-oled
+          - const: lenovo,ideapad-5
+          - const: qcom,x1p42100
+
       - items:
           - enum:
               - asus,vivobook-s15-x1p4

-- 
2.53.0


