Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796052126;
	b=sJQ5V2NdCEB0S0ACB+hyshyuyScP2DkauKdwlvA7T+AVQxCW0ae+M3+O0RgM2bCxPvYt
	 sJbgt79GbjD750vNUU91/ENRcZUwqVk42XG0zvE+4BVl8J/Co6Ste2P4vtvPv53W4Y6Tb
	 gvUvwwghIEX/SKI0X5fW051Mtu/WEU5arIQBPLDiU+PktVmly+A3t56CHTfINve6PfLxz
	 HiDBg7JRg80XGqi52e5Basb4dJJ23pUAnCd9Grp2u19CnfZsXpLRomkz9Rs1nMyasoG05
	 L35JkOM2qVi50SdhrQtyMg7rmdJDMnacFqYSCi0bdBFd4QUO0qx4lkcbLUvGOJ4j7MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052126;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GXrX4Pjlyn7d9Hwm9BeDEwYvxTzmp9qXRVS7qs1m0ec=;
	b=dNeMIs5LlCppe6tFxYfbDSlQQWeWT6nwmf8W0NqyoEQd2IOL+KpFQds7RomWQcIowkOS
	 kNarBt0OO1hhCm9YATLL40uOVKYSPc0OkgENa9+bxQGZpP526vUJ/IyyWRtJxe4+nruI5
	 3VwqPbu9TIGlj+gTC9zMa3STtXONDNIpY0hYE7Gysi/bH0ZfwqseLL2vAlfl5iRgvVNf8
	 NewSzRvFjOnD/XYsabm2rjEpT3u7wlRFh1SGQHX+K2qbVR3lkUAalA8ob68F4zMhQudwI
	 McfqPdDWbT5+VgOsYT1zmlI+H6LI+hDklhVlvK8CbN0WkAP2hDDlyEJLoXp4KUBxVnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hx47CPH8;
	arc=none smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BC4E606A6AB
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 15:22:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BC4E606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hx47CPH8
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5be53e5fce1so10249249e87.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:22:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796052124; x=1796656924; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GXrX4Pjlyn7d9Hwm9BeDEwYvxTzmp9qXRVS7qs1m0ec=;
        b=hx47CPH8tywz+i2N6ucZRLDlORkzFGXUNgrYh38xafnUP5gpc5sJc+v6zlS0rM59vF
         9EU7zyUd9P1rxDGtPUE8K/SWfKRdefYZchwtH7BXqDvEtwIGFlDWaJllkoLeo2M83o2p
         plPawixPfssxWpSw6hbr8cgP7AjwWdqALGIT17V9+WI1LQF9rxWeSbEMOtvpajM4vYvp
         dn93ylW3lL6BBcJotfMiGLUMyOIWERTHbPL/ePgvZwjJ71ljsoxwqm1Q0jR9GBBOqhKG
         7WfJKDmHkzleML70sVzme/Nf5YC/Pez5rr9c7p05i7kiKPT2s9SPCVXy1e2s1n3z2H41
         HTOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052124; x=1796656924;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GXrX4Pjlyn7d9Hwm9BeDEwYvxTzmp9qXRVS7qs1m0ec=;
        b=k9cpqzI+Whm8m/agB0arf/UqGK3DrQYVEyGOOzBEebeRLqwi9o/S5E6wmxfdOQig03
         2EYSy0Lag1wUj9kNQFbE9mN7d2OELbUsVLrLl5u9YcY+aD/m6tGowR84lx/UnGEY7g0j
         jn+qVcfmgO4b4YaLwqjaq/+pTF7uWU47FS7oYluDp98rVAQKOU0eriygXuWKXUjzNzqg
         TVTioqsA4PFbwmtv73HGu+XWneAKF9a6QqQ6trYNSKzIs2oga0gjShvPO/MKeKzUnKLG
         SmGOW21KXPEalRmJZ6HER8j0Yy2JKIL5Af6xE+coABwrE7U9ss40nN7SsXJrxOSpkdYS
         IxWw==
X-Forwarded-Encrypted: i=1; AL+hErG/bjwU4LNnn9f4eE0xvNEhU711txlFHmuwp3uo0KUYDkb4lY87R7VibYxByWkDTqW0eHwsVpO/puCao+Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z8JFVWxjHx7srxLbpUeu7MaQa5razNmE+VyyklpxGYaQwHHatKg
	VWr6ir6oYnjwCb3G1wY0nbFTVWUMzJANLUkXAUfTSm6anno49dj2QOUy
X-Gm-Gg: AZFdTZfDYH+fZM0JpB7bsl2QXlGuc9fXdLHi4U9DwozR2AWdXU9tywEQAQYNSyYCYLm
	tYOgvPwEFh3d6ZkP98wuQTSavkx7l7LuUnskYDkDWl4NYJMbAabS0U/r2PZKmX7Z6pFv1yrcYhY
	ay132OW0uCREATukQqN8yMWBaFI1old0tbftJDJPNEQ6nJ+/ZPIETY4F+MHbVWr+rpBIKhlaI5A
	e4Gey7FiZRnm+8jPqhlqlUkxD4EzVXZJ1lBVuZ2sA7ELrjwLsSkb4mdnHwrF8lcky+cB0GjbkFw
	KRmOy+LTBw1xMQtx+Xf0D4VDll7jGmTH/DppoAJ/Pi4OnaJwbrnxZcrnP1qpD+2JPqfMvTbQQRf
	7EJ0a62/PnW7q2WAOi7yGvzoNRhsboAiUo+afCGXrWpqWUdehvSrEnkiyCKUOFA96I6Yz31E/Xi
	RE6yOagaTqh4rq+2Ld6tTtN3cohH71vdNZwBtHtvzmihgvbjI+9Nw4k+DDmM7NekWn6ENwKQsL3
	cTFWopSOND/2VWmaxLesnllFJs8A5h4VzkSzNl2Q9P0MhtUfDI9kuX8z0thE/9OC5mlDQrXYqYc
	vL6h6GGfkpP9NXddnRVjwsnsixa9iXC16Z+HcxcIBBgSg0jKYT08bqSdIY7n6FSMWjsgd9yuu4T
	ossVFeicpzD5qfpPOIXnAxdkkcMJeEUOvP0xGdH63LZnImvY8Y5rDoVDMADSVvVV9e4r5dfLFdB
	1Gs1zoxHwVH0zO0bgtCebuXwHsj50qegtH34QWYTnnUic2NNk+rEqa
X-Received: by 2002:a05:6512:31c8:b0:5c3:3ec5:8edf with SMTP id 2adb3069b0e04-5c33ec5910dmr4202843e87.56.1796052123758;
        Mon, 30 Nov 2026 07:22:03 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bcff86c4sm8221636e87.22.2026.11.30.07.22.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:22:03 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: David Heidelberg <david@ixit.cz>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
	Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
	Fenglin Wu <fenglin.wu@oss.qualcomm.com>,
	Casey Connolly <casey@connolly.tech>,
	linux-arm-msm@vger.kernel.org,
	linux-input@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH v8 8/9] arm64: dts: qcom: pm660: Add haptics node
Date: Mon, 30 Nov 2026 17:21:57 +0200
Message-ID: <20261130152157.1120287-2-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130-qcom-pmi8998-haptics-v8-8-a64ecd72d3bb@ixit.cz>
References: <20261130-qcom-pmi8998-haptics-v8-0-a64ecd72d3bb@ixit.cz> <20261130-qcom-pmi8998-haptics-v8-8-a64ecd72d3bb@ixit.cz>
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

On Mon, 30 Nov 2026 01:13:55 +0100, David Heidelberg wrote:
> Add the haptics module of the PM660 PMIC at 0xc000 on USID 1. It stays
> disabled until a board configures its actuator.

Works with this node enabled on a Lenovo S5 Pro (ERM motor).

Tested-by: Andrey Derkach <gabin278@gmail.com> # on PM660 (Lenovo S5 Pro, ERM)
