Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796001629;
	b=pX+8liNLtikTntLigkagR00OHrGztgYUk3pXOn0fRxVzgtPb9Fn+QWY7fi6yuV3JFB4m
	 VaJNp/jPy+UbzK99xinO+Zgv+R4VYMXhu311rRnSL8z1oMCh0y5SaIGKSBwZhjR54ACSc
	 FydnZrbfUTKJK0dMZR6wMW2lQwCiAE+CHR/FG1f6Jr3YQd4U6h0czetjm2RGwEG0TQogh
	 /ZrxzpmUeYTYGTanvaThzMI5UICWJomaTKLH6Ji0SnHadnZKCIvaptbTMV3CMXu2Ni3o4
	 L4TJ0ADjYs1qsYxSPP7c2YZiDscXKm5w0b2PXXzEBP7rlGrRpUXuNeKrlNhXGIWcHOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796001629;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HdI6uBaamdRhMJA2PIokQYPCoAzZu5wWr6zccfgAHnA=;
	b=2/zv5de7ZDobG/gyT/NsO+i8j/FglFJfVRa5Sbw59IbRCzllqOtBnF1Q5bwj3ey35Olf
	 PG5Qvc3qm3huM7ck0sKxLYpOMgfyaZON4D2yFG0LyTQwAtKi6u2CzpuXbLkul5LXtaQVE
	 S4eBIGWLfrWe4tnQtWoOwl0YFfx4BoR3jnL4ZqPy5MTElDS9fSvujjSiC0zV5d4zDlzU6
	 A1NY3CTtFYv3dihqdXRvdTn6+h0dSCrmHvVkkth1EgMjDEuf2Eb2Ryb4OHnjD+Jqu5DaC
	 uSdZl+Oe7AnZ1qG9RUr5ReljQEd9itkBWXHSZUV+108j19tyHVu8KBvK0Xdq/AFesdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G34jNBOO;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBC9F606A68C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 01:20:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBC9F606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G34jNBOO
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb6057b333so48158945e9.3
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 17:20:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796001627; x=1796606427; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HdI6uBaamdRhMJA2PIokQYPCoAzZu5wWr6zccfgAHnA=;
        b=G34jNBOOzPjwYVLMv+2+5dhQENwonnmYE2zhjkj/AyhXPxPyQV2LV/ZWrJPXE/P41B
         Sr8T5Zjr4IjyVmWhqG5gcYyVPErZY8OuwR71hOKcDWx40AxTJ7wU+EzflQw5H6KUJuR4
         hxAvbhj5uB0VySphvgA+n3iOtpTIFpeuQ4SYgZuv8ys7xi6uumYtBQdOB21LH+BoVeHH
         wfLjksrOm7TG7krbGIne0AqZuiLwbOocxW6r/r9lR8r8qbrI+kIjAN9lE+S/74cLCDr9
         0k51437r0f8iZeRQ7TnWWe29gTy27w83fuWCpYvyh1isKVeZLbmWbaoxSdyOfCCaLuH7
         yl7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796001627; x=1796606427;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HdI6uBaamdRhMJA2PIokQYPCoAzZu5wWr6zccfgAHnA=;
        b=c3c/5cdNF48AvZNHE+vdnj2lMh3BXO6tOaGavBsWx+GmyjJyHFo2ZD2mwK+2JLk1l6
         N8yBw7MQ2XxB4pZOiV+IF+Ji/Q2T47++b1jqk4YR3URx7dfhN3fUHG61jH2uccnfgcx7
         eUQGI+LN+g3qMA+70pob7Z2tat5iX46LLQByh6Ucoltmu4utZx7GF7bf515yPtePyjMZ
         EiQ8rUdg9sEcG/NyC7UMxA0DU0lNCkM8W4y2dGif4Y2zUvuE+aypW8xhgdn3hBrCm5l0
         mWSclQpKLXmSqupNWtvrth+WmB426dOS0FZV0I+aGoGKISN3y0bjg60B+G1jqfeorLqq
         zpRg==
X-Forwarded-Encrypted: i=1; AL+hErEqdq5LA7ZqPJ6LVBeP2Z00v/ObDHRVmAyeye4eakeI9vKwuMZAwjyOhg9On8rpGhWiap7LIMTW2/tJK4k=@vger.kernel.org
X-Gm-Message-State: APuU4Z/i6aV2JGSJTpQcKppQbGxS2+dWmhLnHd4t/Zt8pDRuU//2hPYM
	MyKTUKSc0xi1hDr/DUSuJ3gesuyPpewGqQVGod7a9db4uY2GkabPU90=
X-Gm-Gg: AZFdTZeVjR+J13IokPr49/YJQyYkBCi+/kbkBHeStsmiRiz1JnjZ2WW9MbdmU8X/H26
	7RgUyinW9KWq+fCLdXSfhhmIwarBSk+ZxAGg14OkVMg4jIlWTvF013K1RdH4IqWG7czEzEQBDvt
	LVIFzDQY2X6GK3J5U99dpL6EPHWWO8whZnq5TTICOH2dcBs9P2iShUjtUcSCS3SV1KJ/m1TQgi0
	AagnpQ2Atv6SLi7R32KmE2snwFGb94hHDqCt2qyjVgu5XUIoROfq088XwqBJzyaW8bpwJARktvZ
	LDuVxw3dRy1qiCtepU1SVNYuW8r9fIZMaszaoyblDrimH7TXqCvK+0eY6mzXupWVfSr+rmPh9z/
	aed8arLvfcDztE7HkSQo5KVe/A6sZEeNpUeAhHq/cjkXmowC8cGTU5SB7G4hZMsfiDV4Sp+3Hld
	4WpF2eC4T0Ctf5wEMK69Eao/GlPfKYJO9h0VnYuZOMsXvdgufHu7xSHVj4XuIhwFH81LjQL5Eei
	KnK67k9Fc9aNQk4vdkyZHeZ8My8KYbSBkBPe+GWow87f8D75401fFtohUmPK5YqwyVVeRvxrq7+
	5qI6yK+SYZ/rwh7P2AQVvm+m1dEoGc0XsLtpf7IAd8q10mHAKYWv+utnZ2U1Ua1ptvO7kHDNsxg
	=
X-Received: by 2002:a05:600c:64c7:b0:4bb:872a:f500 with SMTP id 5b1f17b1804b1-4bb887c2697mr633558805e9.3.1796001627219;
        Sun, 29 Nov 2026 17:20:27 -0800 (PST)
Received: from h7015t.. ([193.207.232.28])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853368d3sm860513975e9.1.2026.11.29.17.20.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 17:20:26 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>,
	Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
	Abel Vesa <abelvesa@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH 3/3] arm64: dts: qcom: monaco-arduino-monza: use arduino,monza-sndcard compatible
Date: Mon, 30 Nov 2026 02:20:14 +0100
Message-Id: <20261130012014.181326-4-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130012014.181326-1-gianfranco.mariotti94@gmail.com>
References: <20261130012014.181326-1-gianfranco.mariotti94@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Use the dedicated "arduino,monza-sndcard" compatible with
"qcom,qcs8275-sndcard" as fallback so Arduino VENTUNO Q (Monza) matches
its board-specific sound card configuration without relying on the
generic QCS8275 sound card data.

Fixes: 70e3a6120ef7 ("arm64: dts: qcom: Add Arduino Monza (VENTUNO Q) board support")
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts b/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
index 940a03732eef..004b847e8571 100644
--- a/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
+++ b/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
@@ -62,7 +62,7 @@ hdmi_connector_in: endpoint {
 	};
 
 	sound {
-		compatible = "qcom,qcs8275-sndcard";
+		compatible = "arduino,monza-sndcard", "qcom,qcs8275-sndcard";
 		model = "arduino-monza";
 		audio-routing = "IN12",  "Headset Mic12",
 				"Headset Mic12",  "MICBIAS",
-- 
2.34.1

