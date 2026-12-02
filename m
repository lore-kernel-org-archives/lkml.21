Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796224904;
	b=efL0JEhiwLjaGrRq0C+EtXsRQr4LaAhSSCLsN1ZAEEfGc0wb1puRLEqpfhv8Ck0/d8Xi
	 BQGALHBUrWTiFd4FQ5Ja2Royb74IPuJzvmouf6fjl3DsQVUjxSpGnk73xOKdv4Iz4e/16
	 Yn4kYsg05DAuBNaTLdYDEQaHoJNXB9NOzz89uiR70SA5kF+R0B0ZR99I8xcN6nRt10DU4
	 /IRuHhm5YjH3CCuwzkSup0Fx2Kms4hmqh9tSSvUirDD/PWBS7WBeX222gP8d3f69RfkiN
	 tsx9tPGIIpD/mMFs4b/0DgKxFSeHaGqO2vpd1LBxUx3lAk1qKAj1jqu4nAXRgnq8lWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224904;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WWM/XkHqroywPq1Y6qjpupk851Qi+MmSf1AGGFT1YEQ=;
	b=OJcJ7/XEOb5uqX0LsGQt4Zd9mad0Y9aolwcO3JjIhu2+yZ22WKwVtAvPGnN0zRfRxDmJ
	 fZj/xDLg+6aOPaEMAMIDDTJUO3ROTXKcMibpzXxLPmKPSaeHuYUmgTM+desSEWlNPHN7s
	 dh/3pAhnCu1TN6N3Z+/IyPcLmP1KQjiqpHivwCG9hnLgC2txcPO3Uj/EVVhtrzPdEo4yZ
	 JGnsC0CQ/0UUDftNGVcTrLpVfiaDCiXG7Hj0u3Xq05JaSFd6633HXP54YHpAaGKvh5cos
	 7XwmRlMXmw/78T9ceEybyi59ffhxHHOHy2uaBwsq33mxf8TbybQr7psWharfmD2Fb3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oCWxqPqu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A999D606A337;
	Wed,  2 Dec 2026 15:21:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oCWxqPqu
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796224904;
	b=nEioXUPh6+0VstGb/2CQ1TbTaj+3LqkNZXLkTDlqIB+B5+2aYyuLxXyVQbhUiUDGQQmA
	 HJLFbrcSVe8l/7UQZyveLxpbpX2yTUcUV/ZAiNK7T/rfIY4TBOPSTqq/fkv+64YPdFIeM
	 VcZQamsneE+wnq9zTUCg/eYgqYiG1Y8XhmBubgGvJsV00AfCl0EHNVFm5qqxYw5VWNFwI
	 62wj4gVFAmlQyTIc0FJtEkzGZPhiRxutberdLUACX25y4Zic3Y1mGtdXTxuzR0jHRu/TL
	 uvygXwGL+lA28Ens9XOLR6CLpe/YFFXF/7l/zfA1tFv+VbxInArYVfHWlrKhU40l57w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796224904;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WWM/XkHqroywPq1Y6qjpupk851Qi+MmSf1AGGFT1YEQ=;
	b=AFgO0GWB+9VGEOZkL+qPU7bjY4wBtQrUUizsl2/LLjzf3J+86DpAa72HZih23WrYIWpO
	 zX0BtuE3b3eTgStXJQvnwOLCVOHvU0Jey9oq3kLfd8VtOFNzZYFBolqQUl73/+Yp2gSg4
	 tkUrXRSM9AdkQCE5C5zyuh1oe6n79PZP4x/ptMShVQq8/EIiAu+nd95efe2fXwFz145lV
	 FT0yiYwminTr8yCJtC3sNLgujhiWSkFbs/Thc3pDvBVQemPxwIMzJgk8mR24/N7i3AL2o
	 2+sdlOL4o7nsGpjcPcDZ21lgjhTyFUWAcfXeUZ2gWh+T/uzlT4zTAho5SlUwxNLxqTw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E96211F00927;
	Wed,  2 Dec 2026 15:21:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796224904;
	bh=WWM/XkHqroywPq1Y6qjpupk851Qi+MmSf1AGGFT1YEQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=oCWxqPqu9wkLjjzKCaKOlArSuYZpm4GwjytGdZBl8HITfnVHwWEarXgxBgtNi4h0/
	 W0ZNSLRXYYzewQrmCeVga40zU0LGSBdwjZ5dbXD9MbLzY4VBtbxrEMniZ/y/SlIiTt
	 z4UW5M66XQwza6cNgaWhGy7KbFHrN+4SRKAdTX/vUNwPoUQAspembL15dP0cL1691n
	 la3uBxk9akFYZzJPo+oEWRiDHzxjQ44Otq0POaYPcncBBLAVlswFvH2pA/Ny9weIh6
	 Ec43wrED1rBAKY10lHW60E4g//Q7R4SBNfKNy+vOywq5Q34+F05Aki/IBfi2PzZR9A
	 /EwJC4DEJkI8g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7480C4F4B9;
	Wed,  2 Dec 2026 15:21:32 +0000 (UTC)
From: Aleksa Paunovic via B4 Relay <devnull+aleksa.paunovic.htecgroup.com@kernel.org>
Date: Wed, 02 Dec 2026 16:21:23 +0100
Subject: [PATCH v5 3/8] dt-bindings: interrupt-controller: Add MIPS P8700
 APLIC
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
Message-Id: <20261202-p8700-dts-v5-3-9d8829ef4841@htecgroup.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796224891; l=913;
 i=aleksa.paunovic@htecgroup.com; s=20250806; h=from:subject:message-id;
 bh=nrrwazwcP9azGUHCUTNRCM9hJiAPuvFJXrmCXH0ud7s=;
 b=TWtwZx2mp2jHR8eaDAQxaMziW2mQfYypZEuu7myJmI9+QaTuN2oIxDly2eNkThQzygZavYLA9
 VrcI7Hy6rA6DICH0pX4fEfHbkhGvazBfJUixJK1w6tXHsbL4lOSzznj
X-Developer-Key: i=aleksa.paunovic@htecgroup.com; a=ed25519;
 pk=Dn4KMnDdgyhlXJNspQQrlHJ04i7/irG29p2H27Avd+8=
X-Endpoint-Received: by B4 Relay for aleksa.paunovic@htecgroup.com/20250806
 with auth_id=476
X-Original-From: Aleksa Paunovic <aleksa.paunovic@htecgroup.com>
Reply-To: aleksa.paunovic@htecgroup.com
Content-Transfer-Encoding: 7bit

From: Aleksa Paunovic <aleksa.paunovic@htecgroup.com>

Document the aplic compatible for the MIPS P8700.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Aleksa Paunovic <aleksa.paunovic@htecgroup.com>
---
 Documentation/devicetree/bindings/interrupt-controller/riscv,aplic.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/interrupt-controller/riscv,aplic.yaml b/Documentation/devicetree/bindings/interrupt-controller/riscv,aplic.yaml
index 0718071444d29fbfa36283fc9666e8cecd6f77e7..2ab60031ac5d2379a361dfa2bb334796472cf039 100644
--- a/Documentation/devicetree/bindings/interrupt-controller/riscv,aplic.yaml
+++ b/Documentation/devicetree/bindings/interrupt-controller/riscv,aplic.yaml
@@ -27,6 +27,7 @@ properties:
   compatible:
     items:
       - enum:
+          - mips,p8700-aplic
           - qemu,aplic
           - spacemit,k3-aplic
       - const: riscv,aplic

-- 
2.43.0


