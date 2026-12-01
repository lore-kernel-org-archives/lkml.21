Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796124999;
	b=48Qi/qsyUP943L4dXIwVNoFFPKhez8KBUodjK2YPDlvT3MMZVZPnC/znn0lD97y8xIFE
	 ZbK16CjkC6DYxBW6nYy2TI+ZSxdfK0dNZ65NrnWwMhENRvDhf/UgcMT0VIaknlB7jH7rj
	 VCTM9NH80IVDsGXMs4z/IJx4NLY5xkfK748fZt3ZCxF5mwD747s5UaU0fBnktvRnquGLe
	 GhzPqz2N64xRHHMe+swBr0unpfttGrNA1/5g6OOs1udFanpPpPOwR9fLn3ele5SwsoXyk
	 AGnvteQ8R5+mueaRM5p13lZpo8BmRaWiKGYxi/mhVe4cFNPMYQLN2QmEWlqCH4AoE2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124999;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=kzb5pQgeGsYIg3xww6Uk03FIHdXAIW36OVMC/8aUd8s=;
	b=5Hj2VLWXkHLmBwpIIzrtk4AyBSUKu7ELX5MAUJQmyTwNlDYyojJ1gqCB7/pxN97zKQoX
	 ASy/WvGBvstprpyG1sRSGil3WfuMOweeioUrfIG9aiPVzR4T7BxEZt1QCwf/esoZDZFZp
	 fmnSvscUb9xXzRwTSyy4T2N59QqQwzO9KSSvOjIRKzYEn/xZo0rofvQFzmmlwXEHdVgWx
	 g7KBWzVOUYKQOLQJx+HOOJDHEFo6YIqUoEDU6r+fkqbLq/e+EHvZQbDFGcAehL8x5v9VD
	 Darv1NmH1L23G8VypLlUQuUjHaVpLmm4s8DaWjPiajKsZtwX4PNp4q4dBbydmz23w4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PKT5XqHR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04566606A33B;
	Tue,  1 Dec 2026 11:36:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PKT5XqHR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796124998;
	b=vLogSqHT9S77U7sHTY/5rZktci3DxA0a/XM8SMX/1hbMjXc5XVeklOp2jc5tpfI2PNXd
	 fRvoX6XQsJJOFVlbRokhZd9Jw0V/hcGGShrOe0sd5O7nF1b+eL6QNOmExXl8lbmUm/XV9
	 R6uPjUIBGUywCm1mm7GCcfGZkUZBay1nEpO1rsozmDe9a+TZ5iUHsovhn43T+J1Khrpus
	 32z7/Vp9uAZiFJjzsw7TTpL5xycpuNRPB7JfI2ipqtdVtHZDWW9wxts2W1e5AweSidk0t
	 y6OGdUitG8OSkPS5uLlLVtNlArLWoNVXZM8HL1pfGBFh9zPxW5YdMSC8hyR9rhgJv3g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796124998;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=kzb5pQgeGsYIg3xww6Uk03FIHdXAIW36OVMC/8aUd8s=;
	b=TlFkIXDqyKPeVgqPrnCtSv69ltCAMvXFtUooswrlN+rHdIE/OkELk4fEYmpIU6zS1rDo
	 eIM7hUmVSddGpW1FVSov+/7aGHSwnFXZN0venP6Ut2lABtgL72RudtbywvDB0cJ45GkJg
	 oJmhwVYfE2NJmpfhN/pKQknAl5NOZPCQp96G34epLA8ucWzPwEJdcApEU+VTwN3K4ilww
	 kmpGShQ6zy389953dXwMUTlNt++9wGmA1gipGZNh0Hs1EP1uTOfNyNPTbLZliu4EkSCgy
	 QixzwFK3srfcyxBt996kVO7GLHi9x8BxJzj3kpO0/gp1hIXv9Kxr+WvgvK19Ju4FHgg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3A0F31F00893;
	Tue,  1 Dec 2026 11:36:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796124998;
	bh=kzb5pQgeGsYIg3xww6Uk03FIHdXAIW36OVMC/8aUd8s=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=PKT5XqHR/fmeHb6121gBMpbbk9eM9DVXZywpYfNOUwIlONBvnVR2Cn8Omu6Iqqm+I
	 E4nsI19Urw48PGnmaF00eKYY3Zi8yRPO02LSIQigC5GKZ/dP5axxsV+75ynnHj+U/A
	 eUyIz273BKySYhNuBi4YA9YhW6GL0qeK8jiiVNGlGgioPwjZR0Y/vR7rKxAnVx6W/Y
	 rN8v7/sfyz6pv+r8UV0DNt682A3Clt9qrvbyP5bnrOSzXszM9aPA3CMs1b6S7p6VHw
	 5Z1abbD5Yluvy32g/XynXuv6sW/LonHxy+42hrZG69kFqiA+kFNXDoQQWIkdPcEYHf
	 MdgCbvJpj/b7A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B8C734ED57;
	Tue,  1 Dec 2026 11:36:37 +0000 (UTC)
From: Birk Skyum via B4 Relay <devnull+birk.skyum.pm.me@kernel.org>
Subject: [PATCH 0/4] arm64: dts: qcom: Audio fixes for Snapdragon X laptops
Date: Tue, 01 Dec 2026 12:36:36 +0100
Message-Id: <20261201-qcom-x1-laptop-audio-v1-0-d0b2b8b3a38d@pm.me>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBA0avIrB1wgsbSqxQXMZnqFDVpokUQ7
 960Lt/i/wMSR+EE9+KAyB9J4pcMKguwo1kGRnHZoCqlSVWEb+tn3AknE1Yf0GxOPJK7NaZuda8
 bCzkNkZ+y/7eP7nLa+hfb9feC8/wCkauLHHgAAAA=
X-Change-ID: 20261201-qcom-x1-laptop-audio-1d85a476b65c
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Birk Skyum <birk.skyum@pm.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796124997; l=1400;
 i=birk.skyum@pm.me; s=20261201; h=from:subject:message-id;
 bh=15uxMxyISKwxoSztCzkLnuoRBcPR0ZWXO1ky+lgZy04=;
 b=6eiRsY9yAumfpMpCdTyKWEfauaouyU52bdpP6cPEs3JcSvt3DKhVM5P4azyhOpmcyeB46qGuR
 jzmWRNpiUZFBVEMK5MHdPiIut1l8ZGFOYH/aWt3vVnRxmIjic5ij1ai
X-Developer-Key: i=birk.skyum@pm.me; a=ed25519;
 pk=larBsKApouuUWo4r/sm8B5rrJR9lnlpxuR0Cc29nYu8=
X-Endpoint-Received: by B4 Relay for birk.skyum@pm.me/20261201 with
 auth_id=1710
X-Original-From: Birk Skyum <birk.skyum@pm.me>
Reply-To: birk.skyum@pm.me

This series fixes two audio issues across already-upstream Snapdragon X
laptops:

1. Route HP OmniBook X 14 internal microphones (VA DMIC0/1) to MIC BIAS1
   instead of MIC BIAS3 so they are powered during capture.
2. Add DisplayPort audio playback DAI links on the HP OmniBook X 14,
   ASUS Zenbook A14, and Microsoft Surface Laptop 7 (Romulus), matching
   their upstream topologies in linux-firmware.

All six affected DTBs (x1e80100/x1p42100 OmniBook X 14, Zenbook A14,
and Romulus 13/15) build cleanly with W=1 and pass dtbs_check with zero
warnings.

Signed-off-by: Birk Skyum <birk.skyum@pm.me>
---
Birk Skyum (4):
      arm64: dts: qcom: x1-hp-omnibook-x14: Power the DMICs from MIC BIAS1
      arm64: dts: qcom: x1-hp-omnibook-x14: Add the DisplayPort audio links
      arm64: dts: qcom: x1-asus-zenbook-a14: Add the DisplayPort audio links
      arm64: dts: qcom: x1e80100-romulus: Add the DisplayPort audio links

 arch/arm64/boot/dts/qcom/x1-asus-zenbook-a14.dtsi  | 48 ++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/x1-hp-omnibook-x14.dtsi   | 40 ++++++++++++++++--
 .../boot/dts/qcom/x1e80100-microsoft-romulus.dtsi  | 32 +++++++++++++++
 3 files changed, 116 insertions(+), 4 deletions(-)
---
base-commit: ef922b721a5e99348fc1f5801fdeb427ee14ee9f
change-id: 20261201-qcom-x1-laptop-audio-1d85a476b65c

Best regards,
--  
Birk Skyum <birk.skyum@pm.me>


