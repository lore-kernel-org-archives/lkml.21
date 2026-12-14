Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797248705;
	b=Kau0eQvwLM8GA6GgHbkjygzBy8tS1iT0eJBnIsM6TgJ3ApMruhBpQONfjtF4d1hbKUd3
	 vrpCJcq0cC4FAOZ+59yGWWWczLeB+ZHDKvJoFmjWhCVgSDvoVc6M9dZsrJTTtB009junU
	 Hc95Vvebq0i7eDUYvwlUUbZA6T8IdatJV5Hx0sCqGes1JPAahJVvAykiaeq9aSNHb2eH8
	 W72wduB7gS7Ssk/7QnA4Id2NbBiOECLIYOTsTj0/Rm7n1OnkGo14wTIJzLp0YiEXSfKdZ
	 2CsC0e4QV3mgtQnuvFarjPSoGivi2pN5tEMSzyS+WLVAlTR0woTDBHhRqUQ2bYXu6yw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248705;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RUO34qTptK6k/tw7f9WJ0th1U5BmVySCJQQ94vC2wWg=;
	b=00wM7aoEO3HG8GlDzHL90xCuhd3Xs8H0mBVrZDqC0A4Z+P0e+oagOxWSfHvIcueKWl5t
	 pEoaZVlZ4M+iycOHezHasDOsyMJXrP76/2PUPVOG902aSnZQ5t4Tkx43meiePxdiZgFZj
	 KuJEMp5k4NlMT8AP7c7Fw2KjD5JBi/PkZs0oYgqcNzkE1NUi+JHUrXG9WwXCzuDriym2n
	 cfat8tqCSFZpYjyhqn6NNH80pTX+rx3ValjYH0OcrbPSCbWEccXi0VOUmTypJPmnqcW/3
	 tGItTaFNOtRTLogfudGoXt8/b8uTPDF27qVUi7ApH40QpyfNrCBhA+O44+LPaF+eouA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OMxKmwMm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDD46606A31D;
	Mon, 14 Dec 2026 11:45:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OMxKmwMm
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797248705;
	b=XdRQ9ZLBEzwe2asGImSPIwOIUNSDRvXQqpCir8rx1PHpOx64t/RA+ICWKCXWzbBMKwGN
	 Z/0giQIk3V3SlPtiNdiUl1l1+w1XhIrfpw4vuG61Xxf91hQqnRFf6CJbD9i/AuTDBmQe8
	 AAFP24xjbOeLYEI4mer1fgc63u9jJcrLfTTJd1vmL6iiUZTxk1L5ilCLqSh23uzdUypX8
	 W/B7rGUjFo1uZ9RM+f5nCnlBZB3w8LU53gCuxaXdzrhmQMTFfw9b288ucDAgcOAjFHDSA
	 mQU7xVVuntZrNZE/ScrQCGbuzVUKvMgzmvvcgxSwQoZC+OJ1XBgmr+BxmWTN0lveAjg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797248705;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RUO34qTptK6k/tw7f9WJ0th1U5BmVySCJQQ94vC2wWg=;
	b=qmzp5AU/x8kngIenLi8/MFf5yKs32pmCoE1KGkea6+YJHwV+t7Vr28I60GhM8CWvxuC+
	 BwK0xQs2GcHxxCr/65tkdkTvlHRfapaj2g+PHcouM4dRCzYrDZOQQORiqZRIJ6285Uk9/
	 XvyHBpciAClSJVqyxRV/kZttIq1Sm04LCdr6D701y5Tu2B48IrxCDwAMc2GpDGc2wtXDa
	 vnR/I0vAmAgNxgD8YJfx8yE8+Fo90k2M/bTp9ilBv7iMJ8hrViNIMgzkhH25oa6rKlJ5n
	 iFfG5oF8JEFFqsLASSd63e51ilxlZG6E1yJsqrIzG8XyHEfll4oCb9VAQ1f362d/nOA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E9C8A1F01565;
	Mon, 14 Dec 2026 11:45:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797248705;
	bh=RUO34qTptK6k/tw7f9WJ0th1U5BmVySCJQQ94vC2wWg=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=OMxKmwMmCfwpNzbQZFZCERNOhj1m+MXHCvCjeU8ydGxE1IXC+RE+5KApB1H5trapG
	 rbrzD7xz16QYviJIpq76MTDqLCZ+lMJfTRPh4iA+QmJIzztycVjVUzI8T+8OGdQf5V
	 xKJ7fJF9LvcF4s1t2H2vDs6aW0mBoEZZCoqQNBv+oDSS7D1Hb4hLstPQCCO9o8kL2+
	 OUbgTpeAv0dd4Y0XHADFEgr/TWIPnqybqESDJdkCp/MsPlDoscpS1jPHQ67eFvHtvI
	 NK8AgZLlr865SpdFPtoMc/yOxC6dvJOIxlYpikiOLLkI70dW4vBFHLhIg3n4idNAmE
	 FtNm/E5VBnvfg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6B82153B3E;
	Mon, 14 Dec 2026 11:45:04 +0000 (UTC)
From: Ishu Brar via B4 Relay <devnull+patches.brar.si@kernel.org>
Date: Mon, 14 Dec 2026 17:15:03 +0530
Subject: [PATCH v2] dt-bindings: nvmem: qfprom: Add SM7250 compatible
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
Message-Id: <20261214-qfprom-sm7250-v2-1-012810710ca3@brar.si>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNSw6CQBAFr0J67ZjpYQaNK+9hWAzQSJvwsRuJh
 nB3AdcuK6lXbwYlYVK4JDMITazcdyu4QwJlE7s7Ga5WBmddhhaDedaD9K3R9uSCNWefZojWEsY
 K1s0gVPN7793yH+ureFA5bpHNaFjHXj774YSb9689oUHjvEUK3oU0VtdCohyVIV+W5QurAmIiu
 gAAAA==
X-Change-ID: 20261015-qfprom-sm7250-84361100e1ad
To: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Ishu Brar <patches@brar.si>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797248703; l=1534;
 i=patches@brar.si; h=from:subject:message-id;
 bh=o0EcYgpV9xGdUpWQETEN97VNXTKZoJ1/bzk4wTCxGO4=;
 b=C4CEjf63JxZWtDlqd9m5tsdDPfHZUbMYWjyRJNLIOiT+nqrnpfv+E+Go/G3DnUUBvnETgKKY4
 f3cgAFdKfQJCnFOtb9mNdQQe2EsOB1F3/MzJFgp5QoGEhia8dj0kVa6
X-Developer-Key: i=patches@brar.si; a=ed25519;
 pk=Ds+E23E3ntzjPzuBDyVRkOouclcNI5k75R+N42yJtCk=
X-Endpoint-Received: by B4 Relay for patches@brar.si/default with
 auth_id=1189
X-Original-From: Ishu Brar <patches@brar.si>
Reply-To: patches@brar.si
Content-Transfer-Encoding: 7bit

From: Ishu Brar <patches@brar.si>

Document the qcom,sm7250-qfprom compatible for the fuse block on the
Qualcomm SM7250 SoC. The Adreno 620 GPU speed bin is read from it, so
the DT needs this compatible to describe the fuses.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Ishu Brar <patches@brar.si>
---
Changes in v2:
- Rebase, Added Acked-by from Krzysztof Kozlowski.
- Link to v1: https://patch.msgid.link/20261015-qfprom-sm7250-v1-1-2401e54253ad@brar.si

To: Srinivas Kandagatla <srini@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org
---
 Documentation/devicetree/bindings/nvmem/qcom,qfprom.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/nvmem/qcom,qfprom.yaml b/Documentation/devicetree/bindings/nvmem/qcom,qfprom.yaml
index 864291025564..1a31979b6a26 100644
--- a/Documentation/devicetree/bindings/nvmem/qcom,qfprom.yaml
+++ b/Documentation/devicetree/bindings/nvmem/qcom,qfprom.yaml
@@ -59,6 +59,7 @@ properties:
           - qcom,sm6115-qfprom
           - qcom,sm6350-qfprom
           - qcom,sm6375-qfprom
+          - qcom,sm7250-qfprom
           - qcom,sm8150-qfprom
           - qcom,sm8250-qfprom
           - qcom,sm8350-qfprom

---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261015-qfprom-sm7250-84361100e1ad

Best regards,
--  
Ishu Brar <patches@brar.si>


