Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798194507;
	b=MIdt7mDok+DveVgIv3aQwproe+0+AeyJOsLNGK7x5ioYijgsgwPlizR5rVomJx8wFe/R
	 u9f1I3jq65ccAkVSF5Z5mwo7oDTlIfhDqrMHyjxxjP/8Xeaf/pDpUjcfnaaFl9/0Kvwd5
	 qq2dlOvM4TmljO4PqabGcGaIoVy5CDxyqeJAsnT/v6wQraj5VmjhU9H4mfY2HFDb75fyu
	 WJgbKnTZ5A4H0MR+yZkzHSoOvEyqwp5yAJmbXnuhdBkIQkLGOi3w30KDu9uQkVdnmcnzi
	 rDwMUFKCs5AjaJR8MB7E/HxO23bRNs3xAJhXQnFDeqW/kaQuOIa5HgkPyKiMasdyE8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798194507;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=D90m+4p9WRha0TiHzIpaQssoRn24HpsThk6ByXlZZaw=;
	b=h5Ccu6gqNEc8lzU5WP48NRCBUkJ1yBLWlKdWZCVbb5ZPX6mB58WwpVRhH3+POT8C8cS+
	 EMIQj2pVLmuOPbXNom7/LAPAdYVSxeWeorPz8k59gqG05ML75UL9rIusADyefVUnTFmxL
	 a3PhBm+LY5fq6zeLXIK/CG2l9UWkS7JGHMLzCbG6MGnt2Y02Tg8hxSRRXTwHeuDXhHCfF
	 dCviOT4/NWZHmNPSzYnY1iOrHQXZzHBATbxYhgLJqVcStq39z27/FLniQZwGRTDDCAsI3
	 ry/fTFy7kQoYu/nDyiLsybvwNRL3TPih7zhSOqW0a9WlJdHrMaUaWRsAyQwwAkYlmRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oPTvkKsb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C46D606A337;
	Fri, 25 Dec 2026 10:28:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oPTvkKsb
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798194507;
	b=knBtURBAYVFNP8bi5MwN6YM68qYu5xJsw2RouGxoma0iYhrsRTxURhojj92lvv115l6r
	 5EUEivLy5AuQKKWny2BdlpD6VPcZ+P+JUOvpQplVuX7VofuH5Uusmj/y/z0sIJ1dfZ8Yt
	 +fKaDACO+JoxhRoy8TgNyOVGmEMm9Q57omdKfoB8M9D6krM8y1CaRhXLn8JzYvY5Le20K
	 kg7I+J1uTit9D5UCtleXm/HpNqFveR7/9lF3d45qXCUp5ecvzkayebwQtly5j+9S1LfKC
	 7Q5YZD9Qd/JyFI4e+Rmi2bAd4dbRiEGN+2iKx1BY0hty2zIA8poghTdk8fJoedFRd1Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798194507;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=D90m+4p9WRha0TiHzIpaQssoRn24HpsThk6ByXlZZaw=;
	b=PIfR3IJ6ndWIoAoMBOeHPvs/KGnR26LbUBQ/anteGpMaJSSJtfLw48NrSqHK8f/HkBJQ
	 l5OLWulgi2s39W5U32csLUHRY/Kf6Jagdi+Pcn4D2vnU3PV9+9nM/7E9cipyGTW82lcPT
	 z+zKzZ1YLmAaARmnu7N3Pn5jZgBf89osaCkIICjN0OV+SL2koofNXHTYhwXnO2tVsKmss
	 VaIv6eRz3/cgS43pEyoaHzd/m5vCZIOQMYCINhltnnVh1E4iIoi7xeWD6TCKHyKGkSLBw
	 ZZo4yQOmpqce5wRl1HvWAOa9buKPOWB6jLzdbzdVz+B7+ykKaa3+PYQLF5bTC9AQlaA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AABF81F00AC4;
	Fri, 25 Dec 2026 10:28:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798194507;
	bh=D90m+4p9WRha0TiHzIpaQssoRn24HpsThk6ByXlZZaw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=oPTvkKsbE4ibD0/Aya6hJmjsXe7HhdYdb4GmxtZWhWX+s1BT+G938wA8JzG6d/UMg
	 X/SDPsG+NGDWee4icHrtFu3hg1AeWD+XAXwyYjphty6bEYlDwgUwaJK5WcRsdWP3cx
	 a2GZeamH1sFjpq6PAFjIM79G6oS58Fx6jkI0l7Z0DsFjfEZcjCVKuUvTdUfQ22pL/J
	 GENlMWXEudzbE0zRdgwcWZMzJTIwbtY3vzn8VJ1mpFqFlqM9OxGyLV4IZlDzuwo/1T
	 BB0HjFJpVHKynca9jL+9ZFeUGCsb+l62twbHfki+xHJGSqMDV3qKBVs2DMzsKpqJbw
	 9mSCbWwuE3cAg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3285E5791A;
	Fri, 25 Dec 2026 10:28:26 +0000 (UTC)
From: Nizat Mikayilli via B4 Relay <devnull+nacht.dxdmail.cc@kernel.org>
Date: Fri, 25 Dec 2026 11:28:18 +0100
Subject: [PATCH 3/3] arm64: defconfig: Enable CS35L45 amplifier driver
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
Message-Id: <20261225-gts9wifi-microphones-v1-3-eb9857ca21d5@dxdmail.cc>
References: <20261225-gts9wifi-microphones-v1-0-eb9857ca21d5@dxdmail.cc>
In-Reply-To: <20261225-gts9wifi-microphones-v1-0-eb9857ca21d5@dxdmail.cc>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Nizat Mikayilli <nacht@dxdmail.cc>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798194504; l=771;
 i=nacht@dxdmail.cc; s=20261004; h=from:subject:message-id;
 bh=VqC8Gz1oDHdLY13kt16nxHYwg7C6Myve11TP40VcdKc=;
 b=qsGsyYhafxiikQl7dOXxrmhjL24v/CWv/Pyg9XjprnSG5gFx2/a6GByHwFtwBlOeVmvw1kMoe
 dGYUnA5WPVTAkUPBOn5tpRn/QAWuoXvdjUIDumslbEMBjO7D5JEDBob
X-Developer-Key: i=nacht@dxdmail.cc; a=ed25519;
 pk=Kay3P3pOJq5klUD+0/I8QX8JGOh0CeQXEwRVv7CMm4k=
X-Endpoint-Received: by B4 Relay for nacht@dxdmail.cc/20261004 with
 auth_id=1111
X-Original-From: Nizat Mikayilli <nacht@dxdmail.cc>
Reply-To: nacht@dxdmail.cc
Content-Transfer-Encoding: 7bit

From: Nizat Mikayilli <nacht@dxdmail.cc>

The SM8550-based Samsung Galaxy Tab S9 Wi-Fi uses four CS35L45 speaker
amplifiers. Without their driver the sound card doesn't probe, so the
microphones don't work either. Build it as a module.

Signed-off-by: Nizat Mikayilli <nacht@dxdmail.cc>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 40202afc5e83..3e54bb2b1eac 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -1180,6 +1180,7 @@ CONFIG_SND_SOC_SOF_MT8186=m
 CONFIG_SND_SOC_SOF_MT8195=m
 CONFIG_SND_SOC_AK4613=m
 CONFIG_SND_SOC_AK4619=m
+CONFIG_SND_SOC_CS35L45_I2C=m
 CONFIG_SND_SOC_DA7213=m
 CONFIG_SND_SOC_ES7134=m
 CONFIG_SND_SOC_ES7241=m

-- 
2.56.1


