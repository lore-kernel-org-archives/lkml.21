Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796224904;
	b=2s53BGAFjTvGxk0XUar4+lqCF8yOjNQKQ4dOS59BXOzz9rHMU1f0qMUKdf35AHPw1UJx
	 F24J5qoo2+7XoRXEKs9ompKztj7JRdmAiOt4DanCytUqIFaD+eJGNG37L5Hy5TEOQQhgd
	 ZeKmiXcC8sWGbJ5Ar/ux2Wlwi9iBz6UHsvBo2IhztLK1y90Jem07Gk6QDCYgKwr0fmEpZ
	 uB0FPHTBW0/cFJ+8hWqe5UlGfN8JxU1Lc1dw7tgHfnBDXQ9znNtLGnuvIx3rT7wW9VpZl
	 0DxoZn/l0Qxw8x7f5hWCWKygotlAJLLXkrqtLywp/05D1gFHNI1ELv86Y1jPk/cxhdQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224904;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=O8IElzxjqMQJ9EmBIa0/9YgZRkTTB3zoVA/QCHT2JbE=;
	b=WciS+NZ2XDvf72FoX5pe+0n+po2SOhjjZA9oWZ9A3MmOoAdXxe+2mV4JEABc+ki8GByE
	 PI+Z3NIlmVfvJlMhP4DfmZ4D39iGY0A6utrOlSVXY7FEcPDVFmAIRjZzLg5nb7+O7bsrd
	 aSDclNoMNqY+/ShcbhYGPD250Hppzf+G5zlU+qwgzxMOdCsEpAN6scoSOZmJEAxoCO8p+
	 DXMXT4PPIbnSMc7+X36QPKx+F0jPiaMaCI0vFbzoweAtIY4WDeVwgfBe2LZE4S7odwf/8
	 mYp5VeULxP7a22nL1p2oEXLzl7BsPHmg/qLTXQjHsivnww/CAXsqYrXoSOOJYiR+CFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OeOCSJKa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DB8E606A32A;
	Wed,  2 Dec 2026 15:21:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OeOCSJKa
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796224903;
	b=QKetAhKgTsZ8b7is2qea0ORdQc/Yh4BpL1weVNtlHb1aJLkzyYs134Ec0trWKvvCfI1t
	 kcuyJOl5uepTXY9eylbrgjlFQKKa3nBhAC6A/5GAEZ0V2cbtoAVtJxA4QTzlYq2k9oI5H
	 KqEimQsNzvEMEFopZkQ7+G/Kvk+6ORTzMzozMpDNhvTj9UrAdCvVX4qbzzDJWkdxrmwph
	 JF1bwS/s92+my4uDQLGJc7Ww9qPQnm87eOU++aQ11ARxhuMzBjv94FkcxesRGpjeHg12I
	 AOjRDk2STYYY8wjoj26DocbZEg/0Thl+DWgQZCKluOxppuacLJl+nmQ8Av6bYsnqAOA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796224903;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=O8IElzxjqMQJ9EmBIa0/9YgZRkTTB3zoVA/QCHT2JbE=;
	b=A2eRnIpwox5H4KM9SvKOb8K3XVsinbmqVId6HNoaOzsQLjIHB+5xWcKM2+84zqcqGE+U
	 FxlYq4xJ+/JZALIc09/Bf+btfGr5jE52BBSYQib3ZLlo2rAkk1E9nKGc3mLDhYim0DXtQ
	 SS790feHxKedAqpo2WJyVY33IvYDYNyzO0r4i50d0EuiSdLXAnmtDnFdpb5lv77iiBuxg
	 I11y0xXIg6YTKmwS4PW2UsYr5Q3RV8ZVM1QAc/qTSsyukFShgpe9VBJbTwtcK2KMJaMTZ
	 hrtloBEyQiJ1nQuOwBYJzEUOEFP0EBh5cMVVB+4dC12HiCy/pnP4RfmXTDRenq4Loqg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1939B1F0092A;
	Wed,  2 Dec 2026 15:21:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796224903;
	bh=O8IElzxjqMQJ9EmBIa0/9YgZRkTTB3zoVA/QCHT2JbE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=OeOCSJKaHo1F3aByW/myYerT0cyHKVDjsE9h4RlIc9oF9GHRkHkgN/0MumwJpQB5U
	 Q87KnyTKioZvP45nQMqgVxthJFRMg5tQ4K8+8bcsri0ijcAPp6fowVHlPRh/gErRcM
	 dHzBLJl2ANBKdF0KDtkwpJtaWi3gUTSY+YWA82B+4VBkkYQccjSWue3/Ir9u1GeB6Z
	 liGSt44EILPcr9VUN3ZCYqON3E5FP6uzHZYYraBju95+rF9BoXvamvraCOK7/ctdRu
	 iKre1XdAnTHa6VqyQT/HppbgXTjDPf6xsE91EWmoO9IYxc/jh8hMr9B68bMjw6POnu
	 XwirbvzO/n9xQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 994D54F4BD;
	Wed,  2 Dec 2026 15:21:32 +0000 (UTC)
From: Aleksa Paunovic via B4 Relay <devnull+aleksa.paunovic.htecgroup.com@kernel.org>
Date: Wed, 02 Dec 2026 16:21:24 +0100
Subject: [PATCH v5 4/8] dt-bindings: interrupt-controller: Add MIPS P8700
 ACLINT MSWI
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
Message-Id: <20261202-p8700-dts-v5-4-9d8829ef4841@htecgroup.com>
References: <20261202-p8700-dts-v5-0-9d8829ef4841@htecgroup.com>
In-Reply-To: <20261202-p8700-dts-v5-0-9d8829ef4841@htecgroup.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, 
 Djordje Todorovic <djordje.todorovic@htecgroup.com>, 
 Anup Patel <anup@brainfault.org>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Inochi Amaoto <inochiama@outlook.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Conor Dooley <conor@kernel.org>, linux-riscv@lists.infradead.org, 
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
 Paul Walmsley <paul.walmsley@sifive.com>, 
 Palmer Dabbelt <palmer@sifive.com>, 
 Chao-Ying Fu <chao-ying.fu@globalfoundries.com>, 
 Aleksa Paunovic <aleksa.paunovic@htecgroup.com>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796224891; l=1430;
 i=aleksa.paunovic@htecgroup.com; s=20250806; h=from:subject:message-id;
 bh=zFOUG0JTBN6Duoy/8XI+grpvovTujt3/U4G1NG7BFIQ=;
 b=9Y1HanDKw0H16raCDFLGIFCCqmKfD67tUzUm1znQ7BTJgqcpxEXA1p21y3cwIBExvhzBehjsS
 MBsIkEAEuL4DbceSC9aALdMhLZ08zaQJSJ6UEDKXb7y0rBlF6wxx9QW
X-Developer-Key: i=aleksa.paunovic@htecgroup.com; a=ed25519;
 pk=Dn4KMnDdgyhlXJNspQQrlHJ04i7/irG29p2H27Avd+8=
X-Endpoint-Received: by B4 Relay for aleksa.paunovic@htecgroup.com/20250806
 with auth_id=476
X-Original-From: Aleksa Paunovic <aleksa.paunovic@htecgroup.com>
Reply-To: aleksa.paunovic@htecgroup.com
Content-Transfer-Encoding: 7bit

From: Aleksa Paunovic <aleksa.paunovic@htecgroup.com>

Document the aclint mswi compatible for the MIPS P8700.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Aleksa Paunovic <aleksa.paunovic@htecgroup.com>
---
 .../bindings/interrupt-controller/thead,c900-aclint-mswi.yaml | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/Documentation/devicetree/bindings/interrupt-controller/thead,c900-aclint-mswi.yaml b/Documentation/devicetree/bindings/interrupt-controller/thead,c900-aclint-mswi.yaml
index 62fd220e126e650e3800d8eee2a749fdbbde6108..3255ea666e1560ccca239264786fa49d444e8101 100644
--- a/Documentation/devicetree/bindings/interrupt-controller/thead,c900-aclint-mswi.yaml
+++ b/Documentation/devicetree/bindings/interrupt-controller/thead,c900-aclint-mswi.yaml
@@ -21,6 +21,7 @@ properties:
           - enum:
               - anlogic,dr1v90-aclint-mswi
           - const: nuclei,ux900-aclint-mswi
+      - const: mips,p8700-aclint-mswi
 
   reg:
     maxItems: 1
@@ -46,4 +47,14 @@ examples:
                             <&cpu4intc 3>;
       reg = <0x94000000 0x00010000>;
     };
+
+  - |
+    mswi@16150000 {
+        compatible = "mips,p8700-aclint-mswi";
+        reg = <0x16150000 0x4000>;
+        interrupts-extended = <&cpu1intc 3>,
+                              <&cpu2intc 3>,
+                              <&cpu3intc 3>,
+                              <&cpu4intc 3>;
+    };
 ...

-- 
2.43.0


