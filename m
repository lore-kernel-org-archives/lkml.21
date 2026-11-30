Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796069484;
	b=5rdytfgpmuJJuN4vrhLNXjCMYvQ9CdQJm1/jVOlh3RH+OZiHuftS+1ZeD7qeDkepWnWz
	 121ctQoHJPlQ0ArL1CCkYzSLhA1aFT3Jdik6IBz+cI1687DMuzHKW66RsQ3//oXkQQkPU
	 TtF14GC+SzcvaLjl0tofDqwptpaivmd7QcTfTuDuvtmaJ6pkY1gdO/nxwFFAKvy37CDly
	 7sOS81aapGNLYz5Z1zpyoP9gl7cytKREDpUB02t1kbbdlK9bLAR9PtvHfDLKUh1TgO1re
	 CTbMmeVAshasoBRx8tNJ7QsAuaq6SomtXefaYZL3XjrVsUkpyZNZ8Oo1+oVnpbPXpYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796069484;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kS3tz8ZaCazFrTbPD4o4VB/XWYcJ7pbf96Ko2MSFN3s=;
	b=FWHgZu8cmDJqEF3RXABMMgHl0/2RdohiNb4wgUJ1E5/TNCNJXNJmh7BW58W7eLI/ZWLP
	 Cy8NSzIqt6rqxuauDmAyRcRdsAIQwUJqYEq+LZGsRWtmp4LOMUmc/lQka0p7bJw3mnt47
	 3N3qOcpdRefSZc3J/SDpIJ/X/djonfliSWJFh1St8/q/3YurtUURpDS4T5MGYebLxKgIR
	 O1nA17A4uRn8Nf/kesETxWF0yv89/cFnDuA9QQZPvCFvHls8D2n9/ay+BYm95z18HXBYj
	 fdrIMPQldf/1+IT6wSskj37a5B1TECxlVUq9sLCBBa3yejcdOA9X9GcxilaTz28xgKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wq202zaC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6A93606A31A;
	Mon, 30 Nov 2026 20:11:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wq202zaC
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796069483;
	b=xeywDojhL4cCFy0Z8LiwvntvgukYPGnz8hFyLoJnV38fJEqAyPaw/uNO49yc4sb99idH
	 ZawAfBUC3O89Qihay1TL+7h82G5TgROYTVOHuzVIo61UvfufkpNixG/K17WlDxCM0Ic4q
	 /Pi+x31kAgmnZCB8gfvwgP+H1gsL86STJDbNq0dA4HHllO4eff/7sHivl06W5bltrme6q
	 8NZDmd17TO2T7SQ7/BNjePXIMcdteUFFPStb8ZGxnwm9tJYRZL/G7+UfDHY7mQLwSk5qc
	 bnztBR6VsGpyyOacTpMLoDRBM9DM1DqO5r8tPZ2aryOlTk/+/Lyb4T9XmgMQzVvSgxA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796069483;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kS3tz8ZaCazFrTbPD4o4VB/XWYcJ7pbf96Ko2MSFN3s=;
	b=SujButz6Hr1h0wOETYJtspFjexb4GQjAWCB2gzNR32eqqb6KMvajoVO20Pysp1JrDJYa
	 RZhls/tHB/qUCbxq+VVhq+yhYQjKyJofzkezTDojUQTUN5N4a0cZJZfZAZDIM3gifKzpL
	 Z+ml9sacc3X0MrT6xPxPabt7vbrDWgSibY62t4I8JFEjCFsow2zwJN5pxVvKWxWzkx05f
	 ij8iRMTi3Ba9cAuu2lOQa8qiO6xuAAMPRdxeQeuHglTnvEM/RxH+M+LrZrFnh0pAnG7Ho
	 9s9x2n0i7LIroMIeeHdXHxdwvgkI/reRs4q9SeHn7JtaqscNQR+JvLnWh95GMVkel4g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 24A111F00923;
	Mon, 30 Nov 2026 20:11:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796069483;
	bh=kS3tz8ZaCazFrTbPD4o4VB/XWYcJ7pbf96Ko2MSFN3s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Wq202zaCGZlumQfBfGPlXh44WSd7Mvd2IWI+rSZ6iphmopbxU6n0WU0L4whkNt5ya
	 a4vGDxUcSPJu/stBjnsgoFQpHtpRBnNToPrN9ZZIyiK28bMB213p9OXvVvkEXTB/qW
	 MXYMHoLM0zSmRWSyFridfBbJsVlXGSe50cEDO9PbNubI3aE5FT0VEhM8IeFGybwPnN
	 c7y1yXXllmhpfwCKIuBJiKpEVZQKSYXxLHwcIYKH8YuwYWe/TvN0S9L16ifVO5Hju6
	 oKa/ecAqtFQmfifICsCm6I4eSPBzL5JzZcMevCdMJkU/FK0ULL2UNa6VpvMUs1Nzg8
	 fXR219wbbkoPg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B09114E9BB;
	Mon, 30 Nov 2026 20:11:17 +0000 (UTC)
From: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>
Date: Mon, 30 Nov 2026 21:11:16 +0100
Subject: [PATCH v3 1/2] dt-bindings: sram: document qcom,sc8180x-imem
 compatible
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
Message-Id: <20261130-sc8180x-dts-ipa-v3-1-141ff9b0d2ef@gmail.com>
References: <20261130-sc8180x-dts-ipa-v3-0-141ff9b0d2ef@gmail.com>
In-Reply-To: <20261130-sc8180x-dts-ipa-v3-0-141ff9b0d2ef@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Abel Vesa <abelvesa@kernel.org>
Cc: devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Robert Ijtsma <robertijtsma@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796069477; l=818;
 i=robertijtsma@gmail.com; s=20261122; h=from:subject:message-id;
 bh=jnoBU4a+5q0gZ3bxPtxDuYhclBkThPmMIJkC3N2Qjz4=;
 b=owZ3nQFYvUlqj5fP8sC8DHg/GZDgrkT0OER0c5BCUd4ZD+PTNoqvIhLEFtfoQ07w8PK4pTV7o
 On38fqnHVL2C6E/UersFB1n7FSsY5oOg8VgAqaKBD8dqai8jbuO6Odi
X-Developer-Key: i=robertijtsma@gmail.com; a=ed25519;
 pk=qiDyKVqFicxFIR5sB5m+p9SWPKL2/+mMoiQnUx0C9P0=
X-Endpoint-Received: by B4 Relay for robertijtsma@gmail.com/20261122 with
 auth_id=1604
X-Original-From: Robert Ijtsma <robertijtsma@gmail.com>
Reply-To: robertijtsma@gmail.com
Content-Transfer-Encoding: 7bit

From: Robert Ijtsma <robertijtsma@gmail.com>

Document the compatible string for the on-chip SRAM (IMEM) region on
Qualcomm SC8180X SoCs under the generic mmio-sram binding.

Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
---
 Documentation/devicetree/bindings/sram/sram.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/sram/sram.yaml b/Documentation/devicetree/bindings/sram/sram.yaml
index 6ee0b1464722..a6353abcc17f 100644
--- a/Documentation/devicetree/bindings/sram/sram.yaml
+++ b/Documentation/devicetree/bindings/sram/sram.yaml
@@ -42,6 +42,7 @@ properties:
         - qcom,maili-imem
         - qcom,milos-imem
         - qcom,rpm-msg-ram
+        - qcom,sc8180x-imem
         - qcom,shikra-imem
         - rockchip,rk3288-pmu-sram
         - samsung,exynos850-acpm-sram

-- 
2.56.0


