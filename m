Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796575477;
	b=nc/V4swJC38lENm0oaBXoP4PNGjdqS1UAm6Cpe87eY+EHtJG7z1xHb6N53btjFx0mKnW
	 aGgnKr7VNmEv63hzr8NQxJO8RCKoG+0a/BrK+6ywLw7GsrQS70ngUWZ9xxGLIiQeALgKI
	 7b59Fm8YjiQ5R+fPJj4YgzSm9yDH0Ju1AcyeXDaieShZNqf3Ko3wNE/lkgpsOTnVKcXmc
	 mKoE0GuRVppsUbqAOD1af+2p0GyHHHwjienJvMlp7pQTgiZJ4ELUm9YYewc1DS/WLlYje
	 D2sjqMSXFGR0AzAYXIV1XXCNcOdOBogIIc2n1O1Lhsx/VS2mJLj0ZcEo7kJPM8T1hZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575477;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7O/57jAdVgcmiR/QL46QVvSwHVSKNlJ5cPjUSBHMvh0=;
	b=lGBptntPpEpp+F45RF5GF/bQmFy/2me4DSqrwc0TFvXeJHtJrxDPO+6cEIB08fbRt2TE
	 m745OasA5Ncgkkee8lhthpn2TD+ZkvMXCf96CJ/4wF0b3JSgDrWsKjvg7Wt5crBeYWymJ
	 JaAyK53g313MO3hq0xYSx2VnvHBxhgDvFAuiU6aq6CoQjIUpNcdTwdemtimHhg8Cz2gUF
	 PWNcsYxRQao00n/ksnzcIm41X7nAM+Ap0axwoHCqahgb0m5GazyJteM24VaYHOPQQCK4O
	 oPUEg8/+b60yhIUt3Gl46SJrpnTj5/mwQ+JgUlSwkBpQn9h4n1DO415L3SL1pM1Nz9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="LMcljc/X";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EF6160A5BC8;
	Sun,  6 Dec 2026 16:44:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LMcljc/X
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796575476;
	b=kq5RyqcKbUxWdOasFOxjFOAPehe+UVOKIsXVw0QhvD/XNI6CKyxYqZ6Vo8B8jFAb3jpJ
	 4XT4a93MBr+5xZ5m8OMwBn4l66oiB/LOuB21msZlL2N6Plin0uVgkH10Lik3prxExtraE
	 MI7Tkh3lChmvh0M+rotphmHQgb44NGwtElPhLKCnI2SV5ke/6iYnAC9SjNveHFJ7UhoDy
	 WkZvJVDLgVCg/GmOU17gRsT+OB6DyrNrlNrfA8gS5Bov0T1aoaBDL+OX/2Jg5PwCXreqd
	 YYai7kZJOsJEC61IHf5KupM0ABgINYpMwAwGgYfWLn3cdmiYQT/v7np0GlV+22BS48A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796575476;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7O/57jAdVgcmiR/QL46QVvSwHVSKNlJ5cPjUSBHMvh0=;
	b=HfzuZs+FYcD89PeyDof96QmTqzMTjLDk5aAK+V4FIa9V5CEB1BGKHk/faMaw3AgPEble
	 33re7S3iuPODLF/f1AnHlYIGAIXoDUV1r0A3mkoo1q0iWpoMYkRDJOTV2d5MuGi5f1m0X
	 YuM6C0hWFhU0lTZtg4Y55GU15s3ChQGmACW92nOANKDzrrgqYx/MlZHsq48n4ln3QBAkP
	 JMrub/Vnj3tcQhQwyf4aQdvtsTvQZyhRgIrfr7Swvzb59BEIZSKkSxhchkunKEP+91B65
	 J3ewuI39LmwxzHqPZ3B4Io3V5G5HUJtpzS7TTK4rC2fy172LutvGShHBoONdSn1mKXw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9F8CE1F0092B;
	Sun,  6 Dec 2026 16:44:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796575476;
	bh=7O/57jAdVgcmiR/QL46QVvSwHVSKNlJ5cPjUSBHMvh0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=LMcljc/XoA2tc2LLK4MP5zu8bliv003lpvea75ZQYbD6Jc1ds8hgLk2oIrBOZ+L/R
	 +6zbeR2p62jOklCWinM6f8SKeMbCwivSAeTEA0rzo4Nqh9Phz+Zil9ZgLdqGgPQcLN
	 opTTQsBD+YK3YQ+G7m2DvE4H615M84FAHwhe7gnLgRwIoxKdMTv9L2zt6UffQvIymJ
	 JxegFyiFzTPVrkimI4sutEwVu9fbi4ZxHNlI1b5ediEKahJdGUHjDw8UUZnoPSjP88
	 IWsMHfp7fFqHVhYhx9axO2Qm0j/HAqDGLqlhidzhO/2ECp4zt75+yX5GS4XTuKZjnO
	 lU/2GUbeG0JtA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2641C50807;
	Sun,  6 Dec 2026 16:44:35 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Mon, 07 Dec 2026 00:44:21 +0800
Subject: [PATCH 2/4] dt-bindings: interrupt-controller:
 thead,c900-aclint-sswi: Add T-HEAD TH1520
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
Message-Id: <20261207-th1520-aclint-v1-2-44c738580a61@iscas.ac.cn>
References: <20261207-th1520-aclint-v1-0-44c738580a61@iscas.ac.cn>
In-Reply-To: <20261207-th1520-aclint-v1-0-44c738580a61@iscas.ac.cn>
To: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Inochi Amaoto <inochiama@outlook.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>, 
 Fu Wei <wefu@redhat.com>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>
Cc: Han Gao <rabenda.cn@gmail.com>, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-riscv@lists.infradead.org, 
 Han Gao <gaohan@iscas.ac.cn>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796575473; l=1017;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=LQjl2mj6bZk+By1NF8i9Q0ZHWzTLDWO72jrLWpM9c7A=;
 b=OkT+0OuLc3kU6sJsts7fHmnCBJscLNxRU533aiTu0TuwBublTjlbS6cIXgtiqYnwCpSiVU0t3
 ZFBmvTTrfcCCG/177oiLSCJSTRe4z6E7ZsHZj1e883KiRXVezFH/pzm
X-Developer-Key: i=gaohan@iscas.ac.cn; a=ed25519;
 pk=J8WHEK3filS86QaCaIHDGafqhxKyQ4K7+vFgRirTIiY=
X-Endpoint-Received: by B4 Relay for gaohan@iscas.ac.cn/20261021 with
 auth_id=1262
X-Original-From: Han Gao <gaohan@iscas.ac.cn>
Reply-To: gaohan@iscas.ac.cn
Content-Transfer-Encoding: 7bit

From: Han Gao <gaohan@iscas.ac.cn>

The T-HEAD TH1520 CLINT uses the C900 ACLINT layout. Its SSWI is at
offset 0xc000. The SSWI raises supervisor software interrupts when
firmware sets MXSTATUS.CLINTEE. Add a TH1520 compatible.

Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
 .../devicetree/bindings/interrupt-controller/thead,c900-aclint-sswi.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/interrupt-controller/thead,c900-aclint-sswi.yaml b/Documentation/devicetree/bindings/interrupt-controller/thead,c900-aclint-sswi.yaml
index 0b34ed5b4639..fab444437d6a 100644
--- a/Documentation/devicetree/bindings/interrupt-controller/thead,c900-aclint-sswi.yaml
+++ b/Documentation/devicetree/bindings/interrupt-controller/thead,c900-aclint-sswi.yaml
@@ -30,6 +30,7 @@ properties:
       - items:
           - enum:
               - sophgo,sg2044-aclint-sswi
+              - thead,th1520-aclint-sswi
           - const: thead,c900-aclint-sswi
       - items:
           - enum:

-- 
2.55.0


