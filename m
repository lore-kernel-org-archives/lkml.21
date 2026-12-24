Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798082556;
	b=SkN2cJ5Gu6lDrrmxExTm/KCENTNoePg4pwfQyViYPbHzMUVk2aLr+1gFIwfitAdFVVfy
	 Uu2/ZjrnfIPMJrtN3si0XUbaqzv+6fmh4QvD/HxvjYMGnTSZSIbXr6f5mTgBTremNdxuI
	 xwsi0Bw8nmKe+9LH2SX/GYFkslPyWCOtle1moGI1hb67inUpCAWc8EaTh5J2mORR5w7mu
	 F3p+g47VjujWu13XJPxNCWGLnSS7aniksldFnrjkY53RLtx3SCKCRka56uwQAyyKXrgBy
	 w7pyn4+ktreRFtbW3sGu1w+XMb8mmo3gKgHlOKTI1uDccwGizrT6NSTfYhOFVpby3Vg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798082556;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MR5/0+myCjvyd69Mf80L1M912o8iTcSwZd8uFe5zhpQ=;
	b=CFehHqG/0ARhuS7phcT9GfOs8VWWkdnJ3nOEaNfiE4Foov54ndk/mBh3NuANujadnONO
	 tu9x/j+wrXeNBb14gvl4goW5gWdOJZGSEhiT2jzkIQZ7R9XLOqnl1pRZ0HGcRuKfOeClE
	 QZa8ZwjI5wNeTNnG0v4o72AxWeEopQAzGcNp3vFBvXibqi2iTAH+2/HN+NyFfhQmdVHOj
	 hdKAWk0BjBMnqvdgqn3d6FmZKTiWI8QFZpG4v9KGQH5E9bnIiarnVMeaYijt+RwjDl54V
	 tbjah7aZmDlY8vSqFjBjOBuNVo5VEXSahoBSlS2a7gsvGQOoZ3NRe/0Y1bYK6zRDC0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QPcJEIee;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75E1B606A68B;
	Thu, 24 Dec 2026 03:22:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QPcJEIee
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798082556;
	b=1YexPQ5k1niz8f/nL5AmzxftC6ZSIX0sgfi88W/qCLj9VHJJ48eZqUkPJ4Gb8xmiwgGo
	 LZCewBdlbHBGYByX+XuI70Kv3VPAlYvJPykNh90MdSZrjmgkwS8TzdseR4eJq1xsY0Lpn
	 qaBNb9Kx0G/3CJxwjPeDhvXCSa/qwWszVNV18WGkIaHAKKMgE6lkEvSCWkE0832BTA033
	 edEw/C3hZf8JNozv+T8yQFyX6blnvbdeaoqJT3NVNeju0764v2eJGcoE/JxtsnVuxApDR
	 Pov6LxW5OIxn8myzLsq50jc7kmQ0ARtV60zVedbN4rtNWp3A5aVBmd4Uj+LC94S4jkw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798082556;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MR5/0+myCjvyd69Mf80L1M912o8iTcSwZd8uFe5zhpQ=;
	b=G1YylYpxORrGsQAKWKbnSWVsSch3mL8WyJTtPNzwl8ANhExr7j3ljlXoOgDOnIx15ZJq
	 au58F5yxnOTH1tZ/dvHx23qKTghMTuYqKMwsmMfanwDcAKhyswysYyaAxVhrt/tixaKpr
	 1Gx5Lem1hV4/3REuGAOYVqTcrsUKwPjHXQuhxK/jvgwngj4P3XIMClmrqW9vqfZ3KEGzx
	 CE0/2B6PaAG8jXBFY5y4+JdUYiX8f2lBNKDOSrwn87Wm7lXZ7WSvdSC0duVZClCps2Yc8
	 CGcLm3WCLolTW6QRT3FBE/QjPk639DbiyEQ0NUeMv0DksXoKtMfmZMvBCLr7R9Jy+6Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A61B21F008B5;
	Thu, 24 Dec 2026 03:22:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798082556;
	bh=MR5/0+myCjvyd69Mf80L1M912o8iTcSwZd8uFe5zhpQ=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=QPcJEIeeT49QeHA2gLNyESoAEWYfck/R5O1GilfuoP/QD9V7Gc0Rp+JPHpsU52NUn
	 olyOem3MDERdvbSU9+imZpCr0rwJ43XIeijnrhhL0pYa0nXal134stokMYujsjKCsd
	 D7bO2DbpLyBOcjjBgiPJoEEfNUNHqnHIX+JD9Oe2WWhFDyARJDQfueb2zB/f/IOmcq
	 bv2QVUUpoWKUTUt/+E0M865CNMq7wAWBDMKMsjx0Kqa8Mp/eg8A66nIkvfY3w4GsAE
	 UXmAR9XTBYXBm8Jjvr1lGRM9UHqMIqFVVaUpSSzs7JjaLlA/MCCQyP2LdeZpYPam4/
	 R7x4hJ77/pbcQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 37CE2572E9;
	Thu, 24 Dec 2026 03:22:35 +0000 (UTC)
From: Erik Peterson via B4 Relay <devnull+emcp.enser.io@kernel.org>
Date: Thu, 24 Dec 2026 03:22:31 +0000
Subject: [PATCH v2] arm64: dts: qcom: sdm845-oneplus-fajita: Route the
 microphones to MCLK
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
Message-Id: <20261224-b4-fajita-codec-mclk-v2-1-ea85fb076a64@enser.io>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WPQRKCMAxFr8J0bZRUZNSV93BYtCVIUFunrQwOw
 91t8QAuX+bn5WcWgTxTEOdiFp5GDuxsArkphOmVvRFwm1jIUtaIUoKuoFMDRwXGtWTgaR53wD1
 2qjrpri4PIq2+PHU8rdpr8+Pw1gOZmF05oVUg0F5Z0+dRxp2lKcJ6SErMoZ5DdP6zlhsxy/70G
 BEQiCptlMT2qNWFbHpwy040y7J8AdQuEuzuAAAA
X-Change-ID: 20261122-b4-fajita-codec-mclk-131fa49bf605
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Dylan Van Assche <me@dylanvanassche.be>, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Erik Peterson <emcp@enser.io>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798082554; l=2321;
 i=emcp@enser.io; s=ultron; h=from:subject:message-id;
 bh=TUA0CbmkHM1JB9Kq8fx4NVdHYn1sXY1xLTp4XrDW9XM=;
 b=okJFIhbjr22n37evR6xhQrkVQJaOgGzHQEAgAgo5rqJjXHIewwdXp+cSsaTCXbamz0mQMMdoq
 vsBvCzO1gbqCVKTvy6QGGbnmpPaGW9T6pC+OMqFqkHcQwbyTahaR1Iy
X-Developer-Key: i=emcp@enser.io; a=ed25519;
 pk=5sG48Lul+Vn7OzXu3VZrCWk5uvEFPYMXYnAV0TZR/tY=
X-Endpoint-Received: by B4 Relay for emcp@enser.io/ultron with auth_id=1598
X-Original-From: Erik Peterson <emcp@enser.io>
Reply-To: emcp@enser.io
Content-Transfer-Encoding: 7bit

From: Erik Peterson <emcp@enser.io>

The WCD934x MCLK is a DAPM supply widget that the codec driver connects
to nothing, so boards route to it whatever needs it. fajita routes only
RX_BIAS, which only the playback paths use. A capture-only stream
therefore powers the microphone input, ADC, decimator and SLIMbus TX
path, but not the clock they run from, and records digital silence
until a playback stream has been started.

Route each analog microphone input to MCLK, as starqltechn and
matebook-e-2019 already do for their digital microphone inputs.

The OnePlus 6 (enchilada) has the same routing and probably the same
problem; it is left alone because it could not be tested.

Fixes: b7b734286856 ("arm64: dts: qcom: sdm845-oneplus-*: add audio devices")
Signed-off-by: Erik Peterson <emcp@enser.io>
---
Tested on a OnePlus 6T on v7.4-rc3: with no playback stream open, the
MCLK widget powers up while RX_BIAS stays off, and the bottom
microphone records signal instead of all zeros.
---
Changes in v2:
- Each MCLK route before its bias route, as starqltechn and matebook-e-2019 order them;
  the routes themselves are unchanged
- Test results below the --- line, not in the commit message
- Changelog: those boards route digital microphones to MCLK, not analog ones
- Sent under my real name; v1 went out as EMCP333
- Link to v1: https://lore.kernel.org/r/20261122-b4-fajita-codec-mclk-v1-1-ee4bca21d8ba@enser.io
---
 arch/arm64/boot/dts/qcom/sdm845-oneplus-fajita.dts | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sdm845-oneplus-fajita.dts b/arch/arm64/boot/dts/qcom/sdm845-oneplus-fajita.dts
index e9d1a1c6ac59..7c5a1575e278 100644
--- a/arch/arm64/boot/dts/qcom/sdm845-oneplus-fajita.dts
+++ b/arch/arm64/boot/dts/qcom/sdm845-oneplus-fajita.dts
@@ -50,10 +50,15 @@ &bq27441_fg {
 &sound {
 	model = "OnePlus 6T";
 	audio-routing = "RX_BIAS", "MCLK",
+			"AMIC1", "MCLK",
 			"AMIC1", "MIC BIAS3",
+			"AMIC2", "MCLK",
 			"AMIC2", "MIC BIAS2",
+			"AMIC3", "MCLK",
 			"AMIC3", "MIC BIAS4",
+			"AMIC4", "MCLK",
 			"AMIC4", "MIC BIAS1",
+			"AMIC5", "MCLK",
 			"AMIC5", "MIC BIAS3";
 };
 

---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261122-b4-fajita-codec-mclk-131fa49bf605

Best regards,
--  
Erik Peterson <emcp@enser.io>


