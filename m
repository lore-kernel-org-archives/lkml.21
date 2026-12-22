Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797982982;
	b=VSn71gTj593FtjCU/+tOPr3Fwbd/O+6DuhIFcHGNRHIj5Zea8L3VnWt1eqIgV+JG2ot6
	 v/Nob2ElWqEz4coOhUcaaLX2FnMBVtvwyL9x73Hu37d/LxQfBHVN8WKXppdYDPPiqQLX6
	 Xf77KKmaIZICrd/RaW8Sfv5qk7sYJr8veFJW8GUzzKyE3PJDhdQKhLhIcTkf1e30tv0bb
	 JY9cn8AMGWbDQ2vANP602J12bGpR4pC6mr2Sv+kJVPZDEAOPD+XYXfJF12xXZArVH9p5W
	 h4IDHdWYj0x1yedsBdRnsltpGx3DW7nCQLm6bkCjjSNYraSTJgbdKQxdppRN7q15gsg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797982982;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jB5QhvqJMKyaCwB2zOrHzdLsV9SOP4Ciq57ZnawgM9k=;
	b=PfRF8WsRyJuUcDHup9fKqUNEtrBof+kbiBe35TlKlEWIzIvEsbxbXmU8+4jh+CT8eyHo
	 qh/HN9Nu1Of3U+0vRzFcqWnZJzQuyqpx3+aBCFz5bfx64iaDJNmJxsVJQPDBaXk/tWW+E
	 esmcao62cU4DlpDIMA8j/3kzFahFAgmIyhu8Wz7yYRs/3ne9qj6WZ0C5M9MzXn1weq6xR
	 h2OUi0LqwbIrsZq4so0f3wsuWYVNbLocjJrgBBEk0fpUPgzimiM3XTtSfSMiJ0WXlx1Nz
	 Uo5J/ufYbcBCJTzW9zgtviHCBw1jsEApDRrbh+97zKSLUL5NaL4t8Qk9MteIMShj2bw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=flAiTZSt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9077A606A69C;
	Tue, 22 Dec 2026 23:43:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=flAiTZSt
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797982982;
	b=RTs2FsvvOPmcY1Gr7DtiVthCCuWCEN2KM07SrxRMMAOJWVO8KOUTyuTV0pG0k0d+hHxh
	 3QoYQNO33S/Jzz6o9ocjx+c0juvgFfz+juEZJwff+PN4snizMvjEemOI0HlCFZC1hvKbr
	 GwmRqsSA/24s7WMnvHJ8uQZKrDLwxZuC7GnGXWrU+kNzbuGofpvkrXSE/7mgrZe26P/Yr
	 sxXZ9DpPj/KFw8+GQezORf9F35YUWtufso3F+vKQUDJ8nvyORP/9WRi1imQBlrW2F/9cE
	 QCzOUFMoV3pxAq2aYztBWttxwGMo4Q33KIt6X1L7nCDyEHbflKz/gwerxutn245ZIyQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797982982;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jB5QhvqJMKyaCwB2zOrHzdLsV9SOP4Ciq57ZnawgM9k=;
	b=AkaRrBC88rGW97bSmVpNxSz8h2hoqc/1MwiFJRert7YDmPuM8BcbbixYiIRrcF/tDBAt
	 PRDFIojkSS9Hc5neteJGQFuoVZOCXlrsewlxTAwZ7KsTywO4O6bY/yp4qMJ7hR/F6oR0S
	 TR4w+mY82Qb+pxr7bRDErTJ09WGquC5r1VH3aGxzYu7gC150fcXU7mwN1eetXtb88+/St
	 cq4IVwT5k2sKeXglk9BcZnWBCJatnVC4CnE47P1Wfk837jhIL7ledjY6QzsfmRSL7B3MZ
	 iKNcMm+lj7eY5qH7/yPOSYNoMc0XLL2Xu0nyfn25zuJlARra4zZCI+zt3AThIUj8IFQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D53BA1F00ACA;
	Tue, 22 Dec 2026 23:43:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797982982;
	bh=jB5QhvqJMKyaCwB2zOrHzdLsV9SOP4Ciq57ZnawgM9k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=flAiTZStDUn6jH8RqZFI71VTmoANpkfIavG5h78Jn9KNPeSIJyKlWohy95MqCQlOs
	 2axFBPomPzGRpTcQgG5gNNB1euhUnSqrZbbblAKS/ejB3V+1LCPfRR2WRJtNn43jmi
	 vA3fDVCGtphSmKM1zb6kt7HnWYPsu5ZHzykGquQvNU3G1TJU/ZuI9zBpPNRSCvhf96
	 ud+Ft47U359tQLWsad2HrS6jxpWsEJFaL18AwgoiCHxzVV6Z/Jq+YkasIkt24PywFU
	 eaWOy7hLYEcIKj3k4FrZ1nlZ7TkG7KME0aR+fOjQ5o4bClpNWRLzOCIWCy+smFvQB7
	 SnvEyY7ZfZriA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6364256C0D;
	Tue, 22 Dec 2026 23:43:01 +0000 (UTC)
From: Erik Peterson via B4 Relay <devnull+emcp.enser.io@kernel.org>
Date: Tue, 22 Dec 2026 23:42:59 +0000
Subject: [PATCH v3 4/4] ARM: dts: qcom: msm8974-hammerhead: Keep the Wi-Fi
 card powered in suspend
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
Message-Id: <20261222-b4-hammerhead-imu-mount-matrix-v3-4-46aa9bf73c9d@enser.io>
References: <20261222-b4-hammerhead-imu-mount-matrix-v3-0-46aa9bf73c9d@enser.io>
In-Reply-To: <20261222-b4-hammerhead-imu-mount-matrix-v3-0-46aa9bf73c9d@enser.io>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Brian Masney <masneyb@onstation.org>, 
 Luca Weiss <luca@lucaweiss.eu>, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Erik Peterson <emcp@enser.io>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797982979; l=1086;
 i=emcp@enser.io; s=ultron; h=from:subject:message-id;
 bh=Xk+Cw4kzvKvbCoTNmwtWevaJCllaa8/gfkKgD5QcAYA=;
 b=fcBit6YSue3KICfm4AT1ZjIYm+p60wwCZXn2QR7D3Iem63Bm2VaRz42VBdMlzFJng+u2gx4Ji
 WYSil6ayvaxDmy7XhA2D9oUfoEF3IUgYIq5AwNYEX/tnInbuBR5HryP
X-Developer-Key: i=emcp@enser.io; a=ed25519;
 pk=5sG48Lul+Vn7OzXu3VZrCWk5uvEFPYMXYnAV0TZR/tY=
X-Endpoint-Received: by B4 Relay for emcp@enser.io/ultron with auth_id=1598
X-Original-From: Erik Peterson <emcp@enser.io>
Reply-To: emcp@enser.io
Content-Transfer-Encoding: 7bit

From: Erik Peterson <emcp@enser.io>

Wi-Fi does not survive system suspend. brcmfmac asks the MMC host to keep
the card powered, but the host does not advertise that it can, so the
card loses power and every access after resume fails until a reboot:

  brcmfmac: brcmf_ops_sdio_suspend: Failed to set pm_flags 1
  brcmfmac: brcmf_sdio_bus_sleep: error while changing bus sleep state -110

Add keep-power-in-suspend.

Signed-off-by: Erik Peterson <emcp@enser.io>
---
 arch/arm/boot/dts/qcom/qcom-msm8974-lge-nexus5-hammerhead.dts | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm/boot/dts/qcom/qcom-msm8974-lge-nexus5-hammerhead.dts b/arch/arm/boot/dts/qcom/qcom-msm8974-lge-nexus5-hammerhead.dts
index 06f26b604225..babbadf420a7 100644
--- a/arch/arm/boot/dts/qcom/qcom-msm8974-lge-nexus5-hammerhead.dts
+++ b/arch/arm/boot/dts/qcom/qcom-msm8974-lge-nexus5-hammerhead.dts
@@ -584,6 +584,7 @@ &sdhc_2 {
 	vmmc-supply = <&vreg_wlan>;
 	vqmmc-supply = <&pm8941_s3>;
 	non-removable;
+	keep-power-in-suspend;
 
 	pinctrl-names = "default", "sleep";
 	pinctrl-0 = <&sdc2_on>;

-- 
2.56.1


