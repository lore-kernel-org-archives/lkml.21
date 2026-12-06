Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796585444;
	b=ArD5rNVV8oLS2Mj/vga3SRhKEU74rWKjEO03OVLardIYe4Kvwkt2SIs0MmBUXk+x3CjJ
	 +mlc/cMMBSXPXR7u5z6mjjZRYNz8kwHGN/+wHHouqlL4nWSAib3JDLQPGvxCjZSsqQ0MB
	 curikGxj2bLECR4l4HQtwt3PtrZ19fLA6N9dveR5fRWeguT8n9dXlRY4Fv6h5usZwE9Qg
	 wQIF7TKpvud8ak4px36/F5/FritjrZCc2P8sw7dd/XR4NGO+0BSUO1iZ/RY+3cUuXhWSA
	 PN8TTf/FVZ7kWToD0cEIgF+0C2H1IzL0aMZR6O8uJxvxgWXkJMXbJkDX73FOGk6NroQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796585444;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ruhPxUwHrZ5Nj6mQ1KJtGL/MwYXZs3myTkSI/61446M=;
	b=dcj+BQKeovbUsZ5Us6fUTnDfU/xXP+hoVjimATI0FtItkPhgTDSzCwNIftI3Q20vb8CV
	 KLIuwaRipUU8HBM1Sffv44W9rypLqWbUH00Wvk5am/JIGN8UiOqSmiRjquDI9s78xzvla
	 Qt2uzBvrRxvzrvmiZlM9ZzthZD0hSq8svDwU5ypynplsJ7GB2Kd+Q9M/kEqj50fA6mNYm
	 ZcReW0DlWYxETBzLQ4z85ldkV6cuoa4lnF1fnZpxMin53ih684jfcxt8jFYl8xy7kAkap
	 yYZSqgfEMh3soJkm5uecfGrlIL/zj5C++uQZGsSL9JpzPHJFURjgmvLqxJft8/otGog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EijZLKNB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9611B606A333;
	Sun,  6 Dec 2026 19:30:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EijZLKNB
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796585444;
	b=rt2ixOiGkWdNUBGz2T2/b9P74/mA1x02xoFzkEWFp0hqAYUaDsunUgbjFu/dZ7UnqWbp
	 QqjQjMrPCpj+KATr8g7BWUvzC45m/W9bjrMIY2BdwhPURT+jdJIrd80OAQyS6BmYH6c1k
	 Ca4FxU+/GduYt1H4u+f9PM9QscGMf+QGmZ/x5I0Uo+obYGbNCbtMSROjJAlbGQjc1IMOt
	 5E3HJ4GB/r+WpaoP8PrA++2JkbpHtiaLaaxxVgV5mQDORUxF8tPBzyZeSzUtho5TDmqBQ
	 P2jf4AYwauAUCKIYviHqQASsRJrRJvNq+sHDIEKJz9kOEtI+FJnPFnNBqUy7iVoflOw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796585444;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ruhPxUwHrZ5Nj6mQ1KJtGL/MwYXZs3myTkSI/61446M=;
	b=nObNUAx+kH/eJmEiSjAzKB2alaNSEv0/To097WLeYnxPX2lqq2L9NwtkRhb1YzqUtGSk
	 b2N9aRECHNft6HHQzZjFLZs7/TsGVAAk3ckWPcRCTu3yy1UPuRmI+/QDVuMpv/QxFLqeG
	 IK9nh4Z3z4FO+QqfSzuxGUX0xXYEOkGquBxmwW1XX3MrFsxuAhVPxQjTXJteU2jc/1ZKf
	 0bTyZVjsMxbCR/DVn+0T/uqD1UURvt0sGk9pskXGT1IUU7cyo39dhQ26lTCGitrjMODL2
	 rhtkZ6+LjxH3NZjIjFkQ1Qzawsz0Eo8vz0Qt+UjtUtfmOQuB4saOYYm2zuGY2UMwgig==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A4ED81F0093B;
	Sun,  6 Dec 2026 19:30:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796585444;
	bh=ruhPxUwHrZ5Nj6mQ1KJtGL/MwYXZs3myTkSI/61446M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=EijZLKNBQHIz9haRoijnzxEz33TktsClryRbJimcemAOjHXMfKOxRGKqD7vrIp2pH
	 V5D1IG5tz8YaV/Q8TjHXnS8P3XMnW2NI8WgaR8krUa3PwX01urOgrfDkxYRhZuVIMJ
	 uc6m+oBtDhR199hvKBRi/ge1odA+laRje9l/KGyd17O+cgiH9ds74Kp6mBFQo366am
	 p+L1X1zjC3TPps9096uOQlu1Kwfbd6kAE8qpuwBmf5m7o8JFholxE5YxEc64vp8XuN
	 gIybyBMJ9WIVS4xdrxa8xkXJdngsCKxXRp2w+C9zq2yQGW6UNOT+gIC+UXM/qqGASU
	 DYsdy6hRbWV2g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3A273508B3;
	Sun,  6 Dec 2026 19:30:43 +0000 (UTC)
From: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 20:30:41 +0100
Subject: [PATCH v4 1/3] dt-bindings: sram: document qcom,sc8180x-imem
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
Message-Id: <20261206-sc8180x-dts-ipa-v4-1-ec706490b5bc@gmail.com>
References: <20261206-sc8180x-dts-ipa-v4-0-ec706490b5bc@gmail.com>
In-Reply-To: <20261206-sc8180x-dts-ipa-v4-0-ec706490b5bc@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Abel Vesa <abelvesa@kernel.org>
Cc: Alex Elder <elder@kernel.org>, devicetree@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Robert Ijtsma <robertijtsma@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796585442; l=818;
 i=robertijtsma@gmail.com; s=20261122; h=from:subject:message-id;
 bh=3jnwYkwiw59tjzmjfU/Jr8Zjlc/rNlVli/RAqw571lQ=;
 b=gmqUo40Clp57krOB+ycbk/hM98FLH3js/fyINSry7z4C1QHZhevgSsYTG2hW8/jvkxBA1xsxT
 Nt8+M83XOCyDbKpyJ8E3797hoVVYOOyiEhU8qnP7LcImKsGoNdQKkwB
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
2.56.1


