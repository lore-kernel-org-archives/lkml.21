Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797839295;
	b=G2Bk5iec6NT3WPgS8wtHE+n5vWnE7RuOyXacOSAuV9eWn2O20Em7bSj38L0wP/KjuGF+
	 BnOYiaTht3LfGVVU6EX7aAnaZpo97yxtN2SUBwSL9ZuO9TodYKKeO10xlCWKnmzSvW6Ro
	 RbwjfqXVUjsaLjks08sHX60+49+mYEpTcHG0qLhf2OSFrsJFlgGPrYDvFaBN/3MBeGLq7
	 Yha8ZE9Bbz0WvZ7ysJBdwohqYF8Tf1/FxpPmec44DPV3ykT4KC5N8mLiSN9+x1/t8c2Eb
	 GWl8pwHCtYr7eMDqq8nKUcGsbGb4h1rzUdUX9cak+gzaBAReXxOxuOMKYcLv/XZdR3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839295;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=LKieMSL3+5+6eVUXfhCFQ16yZqfnRwSx9zbhCHmSybw=;
	b=zfC/7934yHkm1jAeZ1HhPX5qiNTifpwgxeBAwASLElOyHKrSwLWg+iu43n0FZ/bP2Y9J
	 3H+X03aN4xGBHe9fkPkGIl+9VQ0HUawKgcy2p5gk/4Y8x3iM/R62FTG0x9ymoHe2iAcpw
	 /0pkIG2QZIZRwk/O8MHouutvB08hv5nqz2UHtzQwuYOnQ7A+M/aARNDbhYXAD/6jl1QF6
	 jcjHuN5fMKhexkP6oooDSiqIrJ2mkyZD37/9oAY9W1M3qCDl03qPnDHZudx8AN+kVTDyV
	 5QdAe143ss2+sR5mm28eebwgvF+LSgedC4EPi84DHnvDTO0J4p8MOtnlnGH0k79lT+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K4Dm7weZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64100606A31A;
	Mon, 21 Dec 2026 07:48:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K4Dm7weZ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797839295;
	b=BRu5PvYZjMzbrzuQt5CojbtLPGWMwsT0Fs1rLDLSh1ygy6nBc/0FzsPxSZeRpzXawu/0
	 vCPjifWWBSe1z8O8jxfQzl2OqAbiral5SNBkj7CEjP0zOS9Ws0/5bDAXIAF3467M/IVoG
	 j33zlONPmSBC3WDO0ZACmC9GV5euFtmxyh0liBsdwob7R5DSEt+LQqdJCF9yhkrBt0GL0
	 ZkC4dBLaILVgw8+szWpoGhkF9mCsEl+0JVNTKuKloKUaJy6zMLBMpYLONx5Q4kodTMTR3
	 gBTC1oabP5U+ssgr/JzBvl9Fe4719WVAjSNZua/8+qWDVFED0mFRgajiNx8GCQETVeg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797839295;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=LKieMSL3+5+6eVUXfhCFQ16yZqfnRwSx9zbhCHmSybw=;
	b=M0/9v77o0R7kgbEkVmZnxGdk/gxvC8g/1tjR/cvgG/gxlA9/SEmF6F1E1D22KAClV7ab
	 Ue6AR8dK7ppg8YVhmKsjdl+In5zs1CZwnnt1B+sWvXPe2qFyl6SPLZVjjKAHfG0onBPFk
	 lC0oaUFjlY5VODSaC6YnruV7nnu+UwCPNQA0+0+a3/HjWH2GrmNb22yEH1rLQ379Dmfjc
	 Mg9PHRHMy+xCYGsrQbSJzfk7pEpdw8VR/msAz01UyJrr2DPZKOkRcTIEcdwsbTjw73i/H
	 Wf1htiCKYx9n0vLg5pWTmnfNVjbDz/toGBl6iJVvpdL4cbLFv9/CBkDlwvVn0eRKFCQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C38D41F000D9;
	Mon, 21 Dec 2026 07:48:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797839295;
	bh=LKieMSL3+5+6eVUXfhCFQ16yZqfnRwSx9zbhCHmSybw=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=K4Dm7weZLlr915NCCWXre/48rD4FaXOAfWWmJD7+9aFjI/TH7UXejsvKPeJHXRHh2
	 KHxDoTlkbYOHW00sMUnbQL26oP6ZgKud5NjYZpL4Rl9R9OfDO5RVGlATZ8M7gjQoBG
	 g6g+ZcIbn+0nRKrGyXnZzKa1tis1TkW3DNUmQxAAKTqWt75zB7ciKS8r7s1KlQ6CCQ
	 5d+RTZX2EwCj+0jZqtmxw9ln0wBw1AynwXo0zBpA5hCXMJG+5Q4UThqwhwJVfQ8fb/
	 g4mc0ZJQmM3M6FthxDVYgXxadC1hYldKmzzToZEB4wzrF1hQXC/BtiHJ7zvGWbukUy
	 JEC1jl9qik50Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 58AAF56017;
	Mon, 21 Dec 2026 07:48:14 +0000 (UTC)
From: Erik Peterson via B4 Relay <devnull+emcp.enser.io@kernel.org>
Date: Mon, 21 Dec 2026 07:47:51 +0000
Subject: [PATCH] arm64: dts: qcom: sm8250: Add the CDSP's interconnect path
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
Message-Id: <20261221-b4-sm8250-cdsp-icc-v1-1-bbaa1006f0dc@enser.io>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/zWOTQrCMBCFr1KydrANsQavIl0k06kZwbRkolRK7
 m6juPwe729TQolJ1KXZVKIXC89xh+7QKAwu3gh43FnpVved7ix4A/Kw+tQCjrIAI4KmXptxMmd
 nJ7UHl0QTr9/S6/Bjefo7Ya5N1eGdEPjkIoYqVTxGWjP8Z6opsOQ5veu1UsoHUbrxr6oAAAA=
X-Change-ID: 20261218-b4-sm8250-cdsp-icc-2e624df47a8f
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Erik Peterson <emcp@enser.io>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797839294; l=1754;
 i=emcp@enser.io; s=ultron; h=from:subject:message-id;
 bh=k4jYs6lPvLRKWt6C/aqweegm+vI8QG7q+5xlxTmwUzk=;
 b=oTs3ernQ0GtdD8bb90AEjVtj9a9bHA3Tj87i4HvkNyjDaRBQYWMurTNbcLKLLSbFFt3s+9jpI
 N08zJzKriiNB2v0uG5G0gldYj+lYh6CU6oKLDBVKnI61IeKg5ZA/EGO
X-Developer-Key: i=emcp@enser.io; a=ed25519;
 pk=5sG48Lul+Vn7OzXu3VZrCWk5uvEFPYMXYnAV0TZR/tY=
X-Endpoint-Received: by B4 Relay for emcp@enser.io/ultron with auth_id=1598
X-Original-From: Erik Peterson <emcp@enser.io>
Reply-To: emcp@enser.io
Content-Transfer-Encoding: 7bit

From: Erik Peterson <emcp@enser.io>

The CDSP node has no interconnects property, so once the compute NoC has
synced its state, nothing votes the CDSP's path to DDR while it boots.
On a Samsung Galaxy Tab S7+ running a v7.2-based kernel, the secure
world then refused to authenticate the CDSP firmware:

  qcom_q6v5_pas 8300000.remoteproc: failed to authenticate image and release reset

The same image loads once the path is voted. The vendor kernel holds
such a vote ("pil-cdsp", the compute DSP's master to EBI) next to its
proxy clock and regulator votes.

qcom_q6v5_prepare() already votes the remoteproc's interconnect path
from start until handover. Describe the path, from the compute NoC's
NPU master (qnm_npu, which carries the CDSP's traffic on SM8250) to EBI,
as sm8350.dtsi does for its CDSP.

The code and this changelog were prepared with the help of an AI coding
assistant. The submitter has reviewed both and takes responsibility for
them.

Signed-off-by: Erik Peterson <emcp@enser.io>
---
---
 arch/arm64/boot/dts/qcom/sm8250.dtsi | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8250.dtsi b/arch/arm64/boot/dts/qcom/sm8250.dtsi
index 992284e64d38..3b73edb164b1 100644
--- a/arch/arm64/boot/dts/qcom/sm8250.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8250.dtsi
@@ -3812,6 +3812,9 @@ cdsp: remoteproc@8300000 {
 
 			power-domains = <&rpmhpd RPMHPD_CX>;
 
+			interconnects = <&compute_noc MASTER_NPU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI_CH0 QCOM_ICC_TAG_ALWAYS>;
+
 			memory-region = <&cdsp_mem>;
 
 			qcom,qmp = <&aoss_qmp>;

---
base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
change-id: 20261218-b4-sm8250-cdsp-icc-2e624df47a8f

Best regards,
--  
Erik Peterson <emcp@enser.io>


