Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161118;
	b=orowUVeHRJVDkuE8WgRQ6h9GXRlBsctRZT+VogmU0pniga+BvAHfYDjAW4CXGN22nqvM
	 eyQt/za81hERdM/nE5wxlM4rTmM4/DK2UnjZKgKKVQahYzmeRVXGBbais9EiWQyEj4+iW
	 LDDXITMQybtebkxXsVrC5OqNHK3exNXWtngYtYOo4vIDs1EJIvI5xFt0IYbekgRLrDQIj
	 m1TPJt/rs5VdjDZ2UpnlSS3b8F6ndVQscD7oix2dC2nBRq+yZQAnrcjbIS9o3Qqa96bg9
	 pyureLEn4f0z4SmpwrmCxWE+pg+tLN6lHPB6Z4uHc/J+tuf4kflQSBvnu9bN3aXCeww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161118;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vXvClA53BsHS52Mp+MFIac8a2/eddMfA5VWCEb/IIq0=;
	b=vBHSsqFDek2Kmy9BgU3UEMfl4iIcLafI1H0K4FaPAxR0pOcN9IMY9t5elk0+CcBXckFJ
	 sDF+cS1m3YHb1jWfIpiQky/tjznPIdstmORFQrW+2TGW8gTEZoEAvilnOdldZIbZi5aQe
	 ASFCii/jmbtHdfmZuCV6hU2RWBunDqsIRvOguNkGQ7G6JvHWopLJ3f6ZL1+OjjFyO+2Dw
	 Dxu+kUiglNYCycpCqmwZD9bk2UX8FDn6LS/lL7l0tXvNgUVyucSO3GxzcFhbuRKM9n0od
	 q3z1YecLYjhcfZyX1Y+pibfAoV9c7Qgd6CH1yOaBsbEfSSUDfuxFLZBFOZLjNxTxjjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0B3260A261C
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 11:25:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0B3260A261C
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so1172743f8f.2
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 03:25:17 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161116; x=1797765916;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vXvClA53BsHS52Mp+MFIac8a2/eddMfA5VWCEb/IIq0=;
        b=zn7MNMS9kvz9Kg9J7xdh5Qo0We7tnzU9fglYej2pfONTnYGzlHDOm69UqONZfpJlBt
         kqt/FIDYi+sSvJb+rwjBQktewOrIQBWeSeOzMtjySqJdPgHKQ7KcsGG7E8boLGPBvwU1
         ovyxMqp2+QIQwkAf7XdX/+ZGijnA1W5NZU2IiS43KXrZRWLpjZolLs6m7esTpr7J6GSn
         p7jLJkGJijOt6cHzDcnhCbovZnbbHL0Hw0VnINcY2F6bCpa5dUeY9XGyosJynP/RtMlw
         d88GV+PRmkGBwi6+tEGv9OQW0anFXCM0CG+cR7uR8lW7ZlbdcrwT4PBwpvmCt/Pe63tN
         /JIg==
X-Forwarded-Encrypted: i=1; AL+hErHxml+ILGa1i2+hYuIRvuuVbh5aBgSjLBw9yymzC0e6VcTGVpnqAjEYnxmnWHXZNm6ZM7tZBWgyjrtKRwU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGP1WcONa4pr1V96rrKEiCNTXbLaMvQrMAbeBs5tUWT0uGOIhJt
	+8iAOvlsw6NkxFLampknHTAA+/Q6pa16gH2fJoW1Y+Y9pOlfhle1RAbG
X-Gm-Gg: AZFdTZd5iFBtXUzQQINgUi0QCsi9bdwdS3LLjHCP0ogqODltWU2bZfpKQAnae5eo5i2
	BLgrwmplRTGsZcoWt2g3qUWuQys/tOUggu1E4B8q4j+lZVE1vmwjkTctDp07Ayu8kN9YgLvgRV0
	LfNGVzRGOsM1CewxyMLMgPEzK5PCZHMpq1KcqyDTVHmbL9HNeJgCT1b1z+Td3DyviNxPW4sa6lp
	Ke/ZZOWRTPOUsK/kyljMH7yZC5l5lMytoSvG7PUOEhhr4EoRkp5Mxtxs2GpiVQY583RBs0BP/Z1
	mQFa5Ahwly1GG1o+P8U9vCarPlADzD1rFN9vSY0PUqOvqgVhA7FiabcZAo3Pn7wfuliv+RWn3YM
	eAXfdjsAqEJ8wPf83TlDVzrYebYodZqEkn020W1Cm5AHVIr+44On1E6ohr1bwayPHX5d4tPKKFF
	vNsTgKgUZtt4ZF0M1ikinoby5XaXjH5TNy6/7i+qno9t7FGgIsvJchKDF24jJLS9NQZAwuJXDrh
	H07RwXSTmBZONKTz51iUHDaF7EcHwKvUBRDrZMMuRCaUFL+bQFxOW4QIEzGY/ji/eXcqnD44GbL
	kN0rRWuRAXIcVSU1Qa2O8gLNimGMq1I/0NnPj2rSkRKVijFgsslvgFGHxdHfaUFJoBMhGdRT+tn
	D5w271MBYz690APz0KHNCuq9C
X-Received: by 2002:a05:6000:290c:b0:4dc:c684:7e4c with SMTP id ffacd0b85a97d-4e4e81936femr6224660f8f.45.1797161116273;
        Sun, 13 Dec 2026 03:25:16 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2093d2sm3651464f8f.14.2026.12.13.03.25.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:25:15 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>,
	Stephen Boyd <sboyd@kernel.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 06/10] arm64: dts: amlogic: khadas-vim4: enable the USB ports
Date: Sun, 13 Dec 2026 11:25:05 +0000
Message-ID: <20261213112510.961141-7-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213112510.961141-1-tanure@linux.com>
References: <20261213112510.961141-1-tanure@linux.com>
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

None of the USB ports of the Khadas VIM4 work. The USB controllers are
not enabled on this board, and the switch that feeds 5V to the two
type-A sockets is never turned on, so a plugged device gets no power.

The type-A sockets are on usb0 (USB 2 PHY 0), behind an on-board hub,
and can only be host. The USB-C port is usb1 (USB 2 PHY 1). It can also
be a device, which is not supported yet. The board takes its power from
that port and does not supply 5V on it, so a device there needs a
powered hub.

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts  | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
index 91f81f7949bf..31868a1b4d4f 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
@@ -475,6 +475,20 @@ &uart_a {
 	clock-names = "xtal", "pclk", "baud";
 };
 
+&usb0 {
+	dr_mode = "host";
+	status = "okay";
+};
+
+&usb1 {
+	dr_mode = "host";
+	status = "okay";
+};
+
+&usb2_phy0 {
+	phy-supply = <&vcc5v0_usb>;
+};
+
 &vpu_thermal {
 	trips {
 		vpu_active: vpu-active {
-- 
2.56.1

