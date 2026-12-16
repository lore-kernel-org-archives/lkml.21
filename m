Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436991;
	b=HEaI9jwAQHKFyF/dl5OlXwBMZMXihvbR+U4YJErkTMIyKx006l3xIB5gJGAJtfJsACOW
	 MDAkF7WKIbJBEHcmnXvqKPZAZpW83MaBg9sh8cy6a48vLR+v0FlI6JDywc8PFJNx5Wztx
	 BK34NgWWnmEt71kMVv4WOtJ80fswUj0EmsceRwKWD0MmWXVdj7Pv8XpSKcKqmvMu97rMN
	 9b9O+VOtnaRVLf+K64n7qPUcKRywbv4gGMZXsygO3MCGF4G3hN+VfRiRaBXa02lJofpAH
	 7zvVML7fPre95s9dh4SMvmirnuVozkq1LYlIIebpDKW6wjWYBUl6wKdvzBoswFjPL8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436991;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:Message-ID:To:CC:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=BuP/ItuVB4SpVgfYxlCA9YsExlicFdhMrEwOpknvQ28=;
	b=37I6ZxZPMyN+67/LGyvkXqlsa9FwAZ7wZZM1hZ+44U5awXk4lfDVQB3W7Dv0zAuyjDVU
	 dd4XZmOv7zOuy/HP+fTn1XPlA5uHKRl3aZgmvmw4ZXSiLIP+tbTj/4LY0ARMrj3SLw80S
	 DehY1wlyGiuion1qGLF06FqzSRlZupgt6RERJeRfiHNG3uIl1/hRJgH4+1VqXZ39hiVlR
	 iLCczb6Mp2MvNVqywgVWP1tK85pm8ZVFtRBE8DPUSxhI1VGK1IaOKBgUvupUbpTSnaQKi
	 2PWpnWfNlq12CoGh0H+5OZ5I34xON9MX/G/OWMieszu/gH9lxwSqkHJwsvIvRdgkhBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a2s9y8XU;
	arc=none smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37912606A69A
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:03:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37912606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a2s9y8XU
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c3a79f3793so1903535e87.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:03:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436989; x=1798041789; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:subject:cc:to
         :message-id:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BuP/ItuVB4SpVgfYxlCA9YsExlicFdhMrEwOpknvQ28=;
        b=a2s9y8XU6FxZSCJmRqoM2oGJmdBuV1Tu8BrR7b/zAJ7rFIarBVjdZH4U+sWgrq1BZW
         HSEqisMrZkYGtxuyp11S6okBSVJso6uKF0HffkbYhmnlQErthBFeLWQY0bzT8vVTMLvj
         /wBzX1DiI31VN+8RIo0btZhPDBWIS0ezENQdkziXG7c9uryAEGhonicSjI9zpwjxZmcH
         Fm/Ry4tRKiQzY8NRmdSdno2W4uA4LfptBnJyH7NKOf4gueAHnpiDtL6V9ZNTcoVF8OuW
         hl80BVqs6vGPsYzolJDDQL5YhMUMwMyRibfXlRsoWMW6g3MZFNngASTJT58EoUEqsjWJ
         Vnpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436989; x=1798041789;
        h=content-transfer-encoding:content-type:mime-version:subject:cc:to
         :message-id:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BuP/ItuVB4SpVgfYxlCA9YsExlicFdhMrEwOpknvQ28=;
        b=gWgbX5pko0NDSieILpkHZQPZap8lf5mc80aw5dkCACRqOcBFEU0owA3Dr5g6dajjMd
         uAh1eDZJ5fT0/tQe84ZK55+yidOXUFbc3APCeNlSUTQuz+WI2mQCY7qoeUNlbPSxjuDP
         RNMBnjGe+Gh8VUgyaPC25GChN3m4jbpmAJR5VA47KWcGs18OiBI2eLeZMFLGO3oZhPs6
         3AU6QW6geDACEw9uGJnQ9hB1emk5zCPXO47zFIAdGs75HXgxILQRBOVN4/62i8uISshh
         h15rHQAABv/HMso+4kJ00Tpm18OnoXtg8Mu1pXwNiQ07P53YEAJTKBKzYl1tq0vF97qi
         YXjg==
X-Forwarded-Encrypted: i=1; AL+hErHibn7L8aq6pyuOnuktSVUkZRcC8PBO05bHJihlFZ/ZLR/+8/g8J8JgFYfO3Ch1sV3WBF+2LfIIr/nYVyI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFljAWZP5w70WhKLrhyZRrSpr5dGm+CqmslST8OCZ7UgzeNSB3Z
	Cm48nx+3Vv0hS9k0afjcPDhya1plWWMkXNr12cX/TGeDj8IiUFQtw2Hw
X-Gm-Gg: AZFdTZcRpnUYICH7ce2VnqUxSvYwG27gGVVAEL/LKbRTazn6ZwZnuE7/ZVdyPpw50Su
	tU+6OjB4qOGE7fn/4mJjbdICHVznVF9zJ9bKqKQm42LGrWlXDBRbqJNAZM09qpgVokTTci2XcZS
	CHZWmQkxmOYGyJ558pdVfIRAGoWJ76mBxYFMqAF7H5+RcWlMW/7nHIi+GFEuFxUeCzPY5Wi6m46
	esx9KFJLaq5DPBgeZc6VeNLxYplxeeKi3xJRAZ5k6Q6PBtERBTcz7fkuXn8F3a6USWXyX7m9+Id
	jBsvlOfjMfAtSzvBtZtOYkLzeMqwchtWATaJK39BH19WnlgFMKHLXhyhfXAF5CkWxzhl4P3cezz
	sqZG9w6wLIlwBtzErfwpg2Ov2CC1v2Xq8UeSaUTw+P7B3x0F9/YVrLF9mKyQoZ17MiaYTYh4Y5R
	wIk4gsGlogLnYWqOu1KyR+aNU9RuKFQFECFPjyPaDiFXaM+3EmWbvR34JrgX2CmTzagvV4qU0Q+
	XKvMkI7koWLkLB0oiAxexccnd7jYMVanxtjhk2tFoLW7cDwNf+HbXv2E0nuAOWZvIb1cdTS1LQ+
	lvhzKKDougs7TiSkLvOJS9siJtXGTDvxDwTRNNrZ2ZcPVKK3O5U3jeCFug==
X-Received: by 2002:a05:6512:6485:b0:5c1:445e:280a with SMTP id 2adb3069b0e04-5c54bde0a34mr894694e87.14.1797436988893;
        Wed, 16 Dec 2026 08:03:08 -0800 (PST)
Received: from ACME.lan ([178.184.250.4])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5404005b0sm1295932e87.35.2026.12.16.08.03.06
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 16 Dec 2026 08:03:08 -0800 (PST)
Date: Wed, 16 Dec 2026 23:41:04 +0800
From: Nikolay Vostrikov <anergo@gmail.com>
Message-ID: <162956978.20261216234104@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>
CC: Alexey Charkov <alchark@flipper.net>, Jonas Karlman <jonas@kwiboo.se>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org
Subject: [PATCH v2] arm64: dts: rockchip: Fix USB Type-A wiring on NanoPi NEO3 Plus
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

The NanoPi NEO3 Plus routes the USB 2.0 data lines of its USB1
Type-A connector to the OTG port of the USB2 PHY used by DWC3.
R3922 pulls the ID pin low for host operation.

The USB_HOST_5V switch supplies VBUS on USB1, but the DTS assigns
it to the separate PHY port used by EHCI and OHCI. As a result,
VBUS depends on that unrelated port being powered up.

Describe the connector with usb-a-connector and use vbus-supply
to let the onboard USB device driver enable USB_HOST_5V. Set DWC3
to fixed host mode and drop the extcon reference.

Fixes: 6782665f70d6 ("arm64: dts: rockchip: Add FriendlyElec NanoPi NEO3 Plus board")
Link: https://wiki.friendlyelec.com/wiki/images/a/ae/NanoPi_NEO3_Plus_2601_SCH.pdf#page=15
Suggested-by: Alexey Charkov <alchark@flipper.net>
Link: https://lore.kernel.org/r/CAKTNdwHmi=3jKMuZBzWEVKMOvSD=zt_3Lde2OdvgjtSTQ_RdYw@mail.gmail.com
Signed-off-by: Nikolay Vostrikov <anergo@gmail.com>
---
In v2, move VBUS control from phy-supply on usb2phy_otg to
vbus-supply on the Type-A connector, as suggested by Alexey.
DWC3 stays in host mode without extcon.

v1: https://lore.kernel.org/r/6b204aeb.f2bb4143.1bef7e.878e@mx.google.com

This patch is based on the Rockchip v7.5-armsoc/dts64 branch.
The onboard-usb-dev driver (CONFIG_USB_ONBOARD_DEV) controls VBUS.

I tested v2 on a NanoPi NEO3 Plus (RK3528A, PCB 2601) with Linux
v7.4-rc7, CONFIG_USB_ONBOARD_DEV=y and the stock USB2 PHY driver.
I kept the VO bus active with a separate workaround for an early
boot failure.

With the port empty, usb-a-connector-vbus was the only consumer of
usb_host_5v. A DN2101 enumerated at 480 Mbit/s and an RTL9201 at
5000 Mbit/s. I read 64 MiB from the SSD after hotplug and repeated
the read after both a warm reboot and a cold boot with the SSD
attached. I did not test the Type-C data path.

The DTB passed dt-validate with the Rockchip board binding from the
base commit. The existing W=1 warning about /soc in rk3528.dtsi
is unchanged.

I used OpenAI Codex to help check the schematic, prepare the DTS
change and commit message, build the test image and review UART logs.

 arch/arm64/boot/dts/rockchip/rk3528-nanopi-neo3-plus.dts | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3528-nanopi-neo3-plus.dts b/arch/arm64/boot/dts/rockchip/rk3528-nanopi-neo3-plus.dts
index 26f7aa4fe1ae..c12758832ede 100644
--- a/arch/arm64/boot/dts/rockchip/rk3528-nanopi-neo3-plus.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3528-nanopi-neo3-plus.dts
@@ -43,6 +43,12 @@
 		regulator-max-microvolt = <5000000>;
 		vin-supply = <&vcc5v0_sys>;
 	};
+
+	usb-a-connector {
+		compatible = "usb-a-connector";
+		label = "USB 3.0 Type-A";
+		vbus-supply = <&usb_host_5v>;
+	};
 };
 
 &combphy {
@@ -78,7 +84,7 @@
 };
 
 &usb_host0_xhci {
-	extcon = <&usb2phy>;
+	dr_mode = "host";
 	status = "okay";
 };
 
@@ -87,7 +93,6 @@
 };
 
 &usb2phy_host {
-	phy-supply = <&usb_host_5v>;
 	status = "okay";
 };
 

base-commit: 3130811628a9e030116ea98c9802da48f3a0ba19

