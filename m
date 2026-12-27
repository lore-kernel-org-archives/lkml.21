Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798355756;
	b=X/c38oLcr++3v0TGKHArk3mViwcVbpclRR+Df/3mV+aHWtAKTH4HzUHHfp82xb/MLpWS
	 CUUkeVPee7iaH68JumQEU207VVGasyDzOdJ2h/kOk83FyU4MFa8OLsMgKP5Srtgkb63ex
	 Tl9a+x6SxmzVdBOl3R3OUhUB7obxdFd4acS/AQwlTr45OLG8kW5J4Reqrl51/J4gNttk5
	 JGPLz5Y86DHmSnLkzVEyxHMgEDvqKnGgZGco4NjF52C7kQxFxGQWOEReOMvafddiKhVYy
	 suAqPrBLuKbsfm+S8OOmEgRfD2UKTLybMZpcmymCLC43hV0YaNw00t0ZVnCHz8OKuNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798355756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+Ls1457LNV584tU9gOiMnaujKXfxEj3McTVRONa2LoA=;
	b=Pcsv/sZ1ShxQkgCFZlvy9ou75yqY52JCYhnbTbU8LqDBMMWUDoZPzv6fVt9PAdc4l2Tt
	 n/m3q/1tcvZ+Z61lisyvce4lbVlT0QMK42mTWpnaAGY+bIdbyiq61aAoFu1lcBz5++DIr
	 YuIfrWKzG49EB7PdjFgAUNhbeWgZVedLZtUg6zzcgtNA57WDNH8i7KhRowLdx9hvXKHUV
	 197cq3FCyaRV8a5biRk4iNCNutLK2TEyNMmw9sEs1noEMBoAU8tGLD7tamjIxwQt8i+vC
	 bWa1lku/7QcgR38sulAcxT0FzAtRDD8p3hTCjak5k3WNhzg0ls23wTNjM1uRkLLojhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="A/tyx+Ez";
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2199606A6AA
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 07:15:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2199606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A/tyx+Ez
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdd71a0288so25233615e9.1
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 23:15:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798355754; x=1798960554; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+Ls1457LNV584tU9gOiMnaujKXfxEj3McTVRONa2LoA=;
        b=A/tyx+EzsiCItI+mnMMuoTw/68KYuutt9EwZvoeZdh2qnUc8JmNIX+D2NCZAVAL7LR
         jOHk105fjA93G68X651rfMkmAt+mK2AyCWoXfUxc4jz/Pzmi7Dm+Jp8nULfRA7uwK1dZ
         mCGqQ+2f62Zf2PEyHqlzJbO9w0AwopXYEffM+XfDrvbDdKBmHqjegCqUp7cNecBpWUup
         ZUfYLNJAV8HbyINUfup/1+cwXgzrN5n6zjZkNlKen7m2NjlrJ6t4o18XtyC+w0O8l1Jl
         Dj52D6x+cWqCVzzhPid46rqZLha4Dl5HQrWZ19rw/1mjmS3FqQejKvlhuS7ikcoYv4l9
         85eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798355754; x=1798960554;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+Ls1457LNV584tU9gOiMnaujKXfxEj3McTVRONa2LoA=;
        b=vkZoqcV18UKy7QnfBkYOEoxSVGXLP2RQzm0EACf5IEpOwjQvKlDWrBJksYAMfDtzrQ
         4DjOA0fE3p9X6YlW8Uw/CuB5ky7Cebstf3rVCX6vvQJsgOnaqn9RDslOoXJZ5UAbMYm8
         l+tD9nje5MAnCsoCq6aQrSrxQCcEEj695ZogRFmqvky2SvPHD9NGLv4AsW3JxkV9VNgY
         dzNAivxLogSwg/BsEkPsra8S4DMd78mEunS5g96MrL7e4mIi9LybF/xw5FJW6LsEklwo
         vzIIIqbRm27i45c7AqLeTd32wxuqrZGkt63ZZVZP6kcsa+xN/aaCKpnLSlIlUdOffqCZ
         LDDw==
X-Forwarded-Encrypted: i=1; AL+hErEBEPYQ6EIEiEhcCbpIsYulcLzCpt/5xmEI47KnZKo6c+ZgdfNp5BbEedVE7F3TaedSgUQ/95WmgXWffrw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvFjD7TzPvwbUoQYJcMpzm9OWkNWO5dezI3TI+HWysComIEJYd
	eEdKC7LiffmnUYfuFMzp9/peM08LyFwgSAczx/8BpvvyOBRhVOf8U0ih
X-Gm-Gg: AZFdTZezTuYbPI6r5kyli+2mbUuFd15AbgeebkPjZr0HKusMQbF3Fsxt0SnwnMZlLbw
	weUrWZQqSXGeiIsbRfznlvHy60RNx/WPcJOYexDZuWx+L/Ps7B6jbrVJKB3sbQh6fyChsg88qWZ
	7KnO9SyHSW9Ux/7QEWdHam5stGPYPlQrJYLi+xu9B3dUpYERU1P6JJLMeKedCTMts30X68x1q2b
	0mkresHXVDM0CoAZUoSNc40xFOUYap8nBg5zHiJbZKTsKtYUuGiP7Xw5S3SK8aVDR1SHh9Zl3v8
	FJWv4ORp3SS5R3F7surY+BVJeU+wQ3IDRAfJFFAdnwnPKi1536/qnTvnZQwj2ge425r0RBFREpJ
	kwko4bluHeAFLy0mv0xh5hcDVjzsE40QPbTVG8K6OW3K6ZCoRFsKXrR64xKAHviEOcWBiaPTLXL
	0nIrvij3Y3wL1XHIcrpfmewv8J7mqTjflS7TfZ/v7p3s82mXMlqILqga7DRx+0IHEy272YILwrY
	kHQ1k29Qnz5UfXkoE5HYuByetOgi6OeqDrzcikQKEiKYkpSatgI8T6u9sofekVTXgcGgNFzOwW6
	H2gTIBqZY0o6T3FQN9abx5ic8gBGAPm7nDZhqpYTu5YWbCSc/AWAZlH8Ohosj4AWAkjiTA4tgqK
	AS3Ix6Z/zTZW0OoBYGztraSX3wJ31+WoHUqOTNe0lLatE
X-Received: by 2002:a05:600c:620b:b0:4bd:895e:519d with SMTP id 5b1f17b1804b1-4bdcf8b5e12mr245048395e9.17.1798355754266;
        Sat, 26 Dec 2026 23:15:54 -0800 (PST)
Received: from DESKTOP-BJ3EVC4.lan (85-67-246-30.pool.digikabel.hu. [85.67.246.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdccbcc642sm346374725e9.0.2026.12.26.23.15.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 23:15:54 -0800 (PST)
From: Abdur Rofik <rofikcoga@gmail.com>
To: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org,
	linux-input@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Abdur Rofik <rofikcoga@gmail.com>
Subject: [PATCH v10 6/7] arm64: dts: qcom: sm8250: move usb-role-switch to usb_1_dwc3
Date: Sun, 27 Dec 2026 08:15:43 +0100
Message-Id: <20261227071544.11513-7-rofikcoga@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261227071544.11513-1-rofikcoga@gmail.com>
References: <20261227071544.11513-1-rofikcoga@gmail.com>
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

Move usb-role-switch from board files (sm8250-xiaomi-elish-common.dtsi)
to the SM8250 SoC devicetree, matching newer Qualcomm SoC dtsi files
such as sm8450.dtsi and sm8550.dtsi so boards using the default OTG
dr_mode with a Type-C connector do not need to duplicate it.

All other existing SM8250 boards override dr_mode to a fixed role
("host" or "peripheral"), and dwc3 only uses usb-role-switch when
dr_mode is "otg".

Signed-off-by: Abdur Rofik <rofikcoga@gmail.com>
---
 arch/arm64/boot/dts/qcom/sm8250-xiaomi-elish-common.dtsi | 1 -
 arch/arm64/boot/dts/qcom/sm8250.dtsi                     | 1 +
 2 files changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8250-xiaomi-elish-common.dtsi b/arch/arm64/boot/dts/qcom/sm8250-xiaomi-elish-common.dtsi
index 945127dacc822..98326f5a1dd6c 100644
--- a/arch/arm64/boot/dts/qcom/sm8250-xiaomi-elish-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8250-xiaomi-elish-common.dtsi
@@ -990,7 +990,6 @@ &usb_1_dwc3 {
 	/* Remove USB3 phy */
 	phys = <&usb_1_hsphy>;
 	phy-names = "usb2-phy";
-	usb-role-switch;
 };
 
 &usb_1_hsphy {
diff --git a/arch/arm64/boot/dts/qcom/sm8250.dtsi b/arch/arm64/boot/dts/qcom/sm8250.dtsi
index f975c2183269a..51899cb144516 100644
--- a/arch/arm64/boot/dts/qcom/sm8250.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8250.dtsi
@@ -4231,6 +4231,7 @@ usb_1_dwc3: usb@a600000 {
 				snps,dis-u2-entry-quirk;
 				phys = <&usb_1_hsphy>, <&usb_1_qmpphy QMP_USB43DP_USB3_PHY>;
 				phy-names = "usb2-phy", "usb3-phy";
+				usb-role-switch;
 
 				ports {
 					#address-cells = <1>;
-- 
2.39.5

