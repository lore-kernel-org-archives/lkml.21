Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797480900;
	b=JauOdPD0OkVXcWM9fIRE5TMThBMHkrCJLNP/8EwHmpSN03HukMZlOZLHOaHywD3jfZsQ
	 MXA/OUTur/m5/4wjsdub6CatkClgygicJmoS9xJmrhYtZFEmwlJdwfWlLdfgFqgBlty4Z
	 UO2VDQOmTCyny/WXD8RbMIJrEQ4cwnFct/GsEITp4AU0S7f7xmAd88KcT/Rd1n+XVCfhb
	 13m2bbBZg0c+Vbmc4Y8hsiN50UpjYX3MTgGZ3GoRhpwxqLHcR+8Bo1AY9VCUOVHLLpIjy
	 Ot0fQn/Uzsr7WcVNL3vbzPMJbWsEEQNesjgtXMzHC61rTjDrDE9OkyU7Vu6FQtPgWeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797480900;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kzwQ42nMGB0k1uBsZDkRF5jjue2xYSMtgvCOQe8hdU4=;
	b=sIf/EfJ/jiA0PqKEbZtFBoLDlWE37/eWKb+R4a1uY8uvLyoPYhaGQSYFmvKnfUmg3Imc
	 6JNFIt51IH7Xxf9kZZPO5ZuHFYPKY02jiGPi9AOphm27WDxhg7VCD8fSNR8DBbumapk28
	 D8CBgvbXzj8BQoOtSbTJAXp91PBem6BcS6hFHFztn6kfZq/EWz/a7BMdI1ivxBQTaLqxr
	 xW2Yb7SMk2nGCAc+qJx0TSsELoDwpUClE5yr2sw1tyHN6znAjp1L48Mc4OI0Yh5jenm6y
	 vGAGF+5AfUaA0gyOH0JWayUWztaGGs4jpBemXgs6VBAn6H/faq2Z0I/QE+rzVK3q7dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gdYUfcWG;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED17D606A320
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:14:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED17D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gdYUfcWG
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-389abda70cbso403925eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 20:14:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797480899; x=1798085699; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kzwQ42nMGB0k1uBsZDkRF5jjue2xYSMtgvCOQe8hdU4=;
        b=gdYUfcWGojsy+E8HZ1Jbbq0D0bcHdLT4NB3hK8H7Cm73NaOFTrP51OBcnIcUulnmtc
         86a0g0mEU1YWC4AXfGSzG7Any9C0ZMe/8chIkK0R03xUjhTGfBm28y/7kcO9TSJPkWN6
         rqdCXcIqRPyGw68Abta95mwCxgGobRnAoJoNuOVZ0Y2tpeEFu45lZShVgd/6MsAcHVRl
         kiUGxK0yDoRC1IYz93nwNVqNcbL54v4OLQSUMjtXOk56jwZWFjE9eAAgTgEXWavfXanU
         vsnceKtI4LkQrzPedVI7q2VFvRC717uGbrJAgaDfpVBuyXVEMybNgd31C96OCWroSqjz
         x4mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797480899; x=1798085699;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kzwQ42nMGB0k1uBsZDkRF5jjue2xYSMtgvCOQe8hdU4=;
        b=tRkAzb3n8Jc0sF4dBGqmMJFL6/svxFHsb+jhmmGhyjLQKUaD0iblQS7Pk9KwFWLmSw
         Y1cZavfdjhpWRrwX7z9dVGKbX0CAVN+N8VbFGru9eSHVdzguh7JQDVeCPWi+GzkBjgO9
         Um9/lnS24HbByM4Rn+d+QO4TOzlhAbBQf3U7cBoDPrz+yo+WZ8FQ3tZ12v+8n4wsQjCt
         8HW4KQ2/zz6xsYukZuL2qzFJv55jQBsUzmnWPKIBpLlcOPIhVnOxqvmjh8OD6KD16vUr
         Z8CKePE+zrRQHi8bxNNF42OOQVphOUD6BhFoUvVRZSUF3r2GB3jAC2zUjmOTMe6hpW3Z
         7X1w==
X-Forwarded-Encrypted: i=1; AL+hErGebzPs6GyqasxFdw5a5CTgsnNm54n6T8shSYbgGInm3+EzTzx06Bs1wEQ69d6y/rMB1ZszWjBdsJ+4d+c=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVRsIlwoKIXBYk/1XTImV+OomtFeqxVa7vlkweUPaOoYkJld2R
	HHJCXDL/1GH1y6S5ODr+P1aZ83xUct9YDs0HfQAcmZ1+niLNgP+ieDxO
X-Gm-Gg: AZFdTZd8yneIDTqFA/kzaQVloAMoUO3bQcj+Gygu+kmXxja4IUinxXQFKtI7Hs7YFXI
	yi0qoO+vM1zz7AcRDpSGbsV8SyOx4fOlOdRXdc/Gjv+0CFm7orZQe+Do8Pexu2nSIxN1uaj2LFt
	9f6YFCDgrGHYk6JFSqEyP2onsHJN7imlSDe9NOwk9RduWVuUFSQC7MDz9lsJNP65S48mWQeSkFO
	cThJRW8zDX2VibZ8/bWyyWWsCEsCHwnRLZRO3YDTfAnrAt396RPk05ii5+j6PlKk+zrw3k3wv0n
	vApnKaeL+kjOeYxOf6QkjCwiXMk4HkaPVhQGVTQO9SFtuIoKLvN/tY1tGfBR/53Tdxqs91iIcAC
	qGt4hSI0c2+Lid3lfj0px6XtOKijRZiPPHPP0eAAlVFDLwibwqrWxMzq4XOjhimR+1EOGPCaP1a
	iZs/0NskqrXYYrpD8EdJ5HbtGbEoM09GiJL1gQnOLPHEaUSO/1bMQkezFg/qmy/OjnGwqiYkXWu
	OiDfGz/iXF+Pw6uIPceH6L0XEtOkDv+06ZyDpKK0m+j3i4QSv9bO9ZOiJk1PQgNwZ8Jmrf8ZOYL
	1YnZO5KL2mf6MuU1FcXnci1W6CjP9Zye31+kdwmze/TXeWCJUBHsEZFWYM9BjIID5hSqBqwK/uh
	XVNiFqkaR8IM2iw==
X-Received: by 2002:a05:7300:2306:b0:38a:654:a30d with SMTP id 5a478bee46e88-38a725a51bamr545473eec.6.1797480898848;
        Wed, 16 Dec 2026 20:14:58 -0800 (PST)
Received: from aaron-m75q ([188.253.120.162])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a682d0sm18143399eec.27.2026.12.16.20.14.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 20:14:58 -0800 (PST)
From: Yaozhong Li <yaozhonguwl@gmail.com>
To: Lee Jones <lee@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joseph Chen <chenjh@rock-chips.com>,
	Chris Zhong <zyw@rock-chips.com>,
	Zhang Qing <zhangqing@rock-chips.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7 3/3] arm64: dts: rockchip: fix power-off on Firefly-RK3399
Date: Thu, 17 Dec 2026 12:14:26 +0800
Message-ID: <20261217041427.926-4-yaozhonguwl@gmail.com>
In-Reply-To: <20261217041427.926-1-yaozhonguwl@gmail.com>
References: <20261217041427.926-1-yaozhonguwl@gmail.com>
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

poweroff on this board drops the rails and immediately brings them back
up, so it reboots instead of staying off and U-Boot reports a power-on
reset.

Firefly's BSP drives GPIO1_D0 high while the system runs and low during
shutdown, before writing the RK808's shutdown bit. Mainline does not
describe GPIO1_D0 at all, so nothing drives it and the shutdown does not
stick. Describe it in the PMIC node, with the settle time the vendor
uses.

The BSP releases GPIO1_B5 in the same sequence, and in testing the board
came back up when that pin was still high as the shutdown bit was
written. Mainline describes GPIO1_B5 as the backlight enable GPIO.
pwm-backlight drives its enable GPIO low whenever it turns the backlight
off, including from its shutdown callback in device_shutdown(), which
runs before the PMIC's power-off prepare handler. When pwm-backlight is
not bound, nothing claims the pin; on this board it is then an input
reading low, which also lets the shutdown stick, although that is not
guaranteed on every board. The pin is therefore left to the backlight.

Claude Code and OpenAI Codex assisted with this patch.

Fixes: 171582e00db1 ("arm64: dts: rockchip: add support for firefly-rk3399 board")
Signed-off-by: Yaozhong Li <yaozhonguwl@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3399-firefly.dts | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3399-firefly.dts b/arch/arm64/boot/dts/rockchip/rk3399-firefly.dts
index 3d22ae64..4de9adad 100644
--- a/arch/arm64/boot/dts/rockchip/rk3399-firefly.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3399-firefly.dts
@@ -343,6 +343,8 @@ rk808: pmic@1b {
 		pinctrl-names = "default";
 		pinctrl-0 = <&pmic_int_l>;
 		system-power-controller;
+		power-hold-gpios = <&gpio1 RK_PD0 GPIO_ACTIVE_HIGH>;
+		power-hold-delay-ms = <200>;
 		wakeup-source;
 
 		vcc1-supply = <&vcc_sys>;
