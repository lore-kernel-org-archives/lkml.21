Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795989720;
	b=5fuC2JPSAlDfCkVAMjmmybmQgZNc43bAq04QwnX4icrj1w7Hj02xmpWadctyLo1pJHIZ
	 4+z6zEg0GAK/oUjouaGy3QqQnxDT/YkhRbeRugE1t1L8G+R5POcHuhHLPEaDAcqPkPuhN
	 /qfaQ8tIamlLF68q1IZJUNAlZ7fkUlZ1xcDceI7F3NeaqIeXRtiqaIo4y9sol+xBMWgVX
	 aTBekMJMJb+ygPapkHMW22Fg6UvQMNJ23sDdsoaSR3dfH7+qbwj2zLEwXlxrJBMw6eLJb
	 5VXm7uCq3Vq6DsCBRM7zMxKge9rjc+Qcc+HoaUBRZdKrRBIO87j/upWK2PNzm6l0BUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795989720;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mpwseUV+uYDLiOfU5K+bJNDYGQUymnIJqG8c0CX82Q0=;
	b=4u/qvvFqWAOfNcmpXV5RAqkfa/Jwxq9yS0nrw9P/PWF4zHC0EHqZX1/YWufHTUXNhQ2b
	 imsbD2FFlgMSNkQVFOQI8V0QJ2tgMFAFG83eo7ndJr9okTFX7Qz0FfQy4B7D/JBuatLoz
	 qoYB/ROjo4Ixi/JbCu2P3ff/GNdZka3aafutrxcipDwzs+uPUdrz3Ic8+Yjzoa9TDpHK1
	 k2zl+6flt6PiHu1QK5hSWAF5qvdN0BDoIt+jc7P2tAQDLTxrYS7TES0N56KhEw9zVDd7n
	 x6aesaSHHLnA1gWOF5NHTatdcsVbUGpe+PTQTkZerQWXBaruX/hd0nqahNWdT1oo7Rg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NiZDJuL7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFFAA606A32A;
	Sun, 29 Nov 2026 22:02:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NiZDJuL7
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795989720;
	b=i+goBntTKzoOH034OrAm99TMfN13e/zfFijQLptSHJZym7ASsd6lERZFPl5ERCzhp+tQ
	 2MUZpTf+wO0i+UHoLHEPiHB8oLUXNxr81yp9FtHzlsV9A/66FYPVFCGE1qW5QlVfHcBvu
	 uqdwR0OYL+aIHzZDFd2EV2R1fDX2jiE2PIG0gohYg8pFDzIf6ILdgmHsajiIC0BeN9gvY
	 evQLLMVOJwSQ+2aL1FsS3wUTz/+GnVkl/tAkOR5Ir8vlfh9OViUw0AL8eonFx1Bd5BHgh
	 m1icIi5a/4WQzbuyPNx/Qj13tnUUVTHj5ks5thDxBQARNy5pzA1HPeKer0uNfCsSVAw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795989720;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mpwseUV+uYDLiOfU5K+bJNDYGQUymnIJqG8c0CX82Q0=;
	b=OSJN84YM6XlbU75fQSzjFO+YHLbm/nOjF6YtkjhbIhlhU5hBmXEzwdJbUHmHr5MQ4wlt
	 eontg4FSTMoTx+vpdM0wN1UUeuvEch7FUDEvUIfL5X8wLkW6lZXpWzJAWiQSskr1hTOIS
	 8F8P0b7WSuJvEodNPZYbKIsBFWp81uwmSSzvuNM1j4y1ClmnGQgrFvTkg2jVTwTkV+4Ht
	 Brfor0yRlioUVFNKeeBgoaTjlKf2oG/EBjZNafeiFsiX4DsC/rbqFaz/X+qlBXFFRt0l1
	 rZcMYxhkB8XYidujCguMLsipl4WZiVN91J8EmmMPz/eNpS2UnGJqyvak9J1jmMhUMtg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0066D1F0089A;
	Sun, 29 Nov 2026 22:01:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795989720;
	bh=mpwseUV+uYDLiOfU5K+bJNDYGQUymnIJqG8c0CX82Q0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=NiZDJuL7lq3lRwpsOjUPlwu7NFfejPsI7EkyA27IXHC/CbPU9ABLKf60do2cFtfuR
	 RCOIvMvzHAcxI40IKotllbykWL4jxvuHPGswv8LZmtfJKZQnGTfK9QUUvgJAAccnu6
	 u+9utXk5Ire5pA8ySePSsfQYsymCp+ZBcBv6A8u5Fp+wTVckazPnwO3P/Cz8DP9YN7
	 0hX6ZHE0hWmusAUjvlrJAL95YhK/IQocedS1jBprjjfWGl4IeaG/XY/dLCQCRTOcgy
	 Vl721LEDAdWdCiVeLpuP8M7tlAopR36SD33RrfTcwRTJS8Mg+s16hE/qNo9PiOVC+q
	 fs+FphiVpu2ag==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8149F4E5CC;
	Sun, 29 Nov 2026 22:01:53 +0000 (UTC)
From: Jens Glathe via B4 Relay <devnull+jens.glathe.oldschoolsolutions.biz@kernel.org>
Date: Sun, 29 Nov 2026 23:01:46 +0100
Subject: [PATCH v2 2/3] firmware: qcom: scm: Allow QSEECOM on Lenovo
 IdeaPad 5 models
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
Message-Id: <20261129-x1-ideapad-slim5x-v2-2-2afd9ddee194@oldschoolsolutions.biz>
References: <20261129-x1-ideapad-slim5x-v2-0-2afd9ddee194@oldschoolsolutions.biz>
In-Reply-To: <20261129-x1-ideapad-slim5x-v2-0-2afd9ddee194@oldschoolsolutions.biz>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Jens Glathe <jens.glathe@oldschoolsolutions.biz>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795989712; l=1004;
 i=jens.glathe@oldschoolsolutions.biz; s=20240919;
 h=from:subject:message-id;
 bh=C008LvBo+2Pze2i7OiVJslwsKhFN0AJg+8LZJlPHB4Q=;
 b=JciW57KNVzYj4nEBD51GUNpESyopq3QBa2QO8fpOfd840yqX0HSHMGIYu5ozzVLoyZcK7RMp1
 RQd8iE4c4H4AB1iJFJR12i1JBpkV/HR4vQlDd0iB4w8b+o0kkBLXB7a
X-Developer-Key: i=jens.glathe@oldschoolsolutions.biz; a=ed25519;
 pk=JcRJqJc/y8LsxOlPakALD3juGfOKmFBWtO+GfELMJVg=
X-Endpoint-Received: by B4 Relay for
 jens.glathe@oldschoolsolutions.biz/20240919 with auth_id=216
X-Original-From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
Reply-To: jens.glathe@oldschoolsolutions.biz
Content-Transfer-Encoding: 7bit

From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>

QSEECOM is required for EFI variables on these machines. Match
the generic "lenovo,ideapad-5" fallback so both the LCD and
OLED IdeaPad Slim 5x 14Q8X9 device trees are covered without
duplicating allowlist entries.

Signed-off-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
---
 drivers/firmware/qcom/qcom_scm.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/firmware/qcom/qcom_scm.c b/drivers/firmware/qcom/qcom_scm.c
index fa94eaa020c3e..2f60d360240a0 100644
--- a/drivers/firmware/qcom/qcom_scm.c
+++ b/drivers/firmware/qcom/qcom_scm.c
@@ -2245,6 +2245,7 @@ static const struct of_device_id qcom_scm_qseecom_allowlist[] __maybe_unused = {
 	{ .compatible = "huawei,gaokun3" },
 	{ .compatible = "lenovo,flex-5g" },
 	{ .compatible = "lenovo,ideacentre-mini-01q8x10" },
+	{ .compatible = "lenovo,ideapad-5" },
 	{ .compatible = "lenovo,thinkbook-16" },
 	{ .compatible = "lenovo,thinkpad-t14s" },
 	{ .compatible = "lenovo,thinkpad-t14s-gen7" },

-- 
2.53.0


