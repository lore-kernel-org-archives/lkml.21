Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798463963;
	b=RFW/xnFNoVIidyzAZ5YmFO1mnRfWsAdIb3CVcyVqsS4pXhQ8Ne7gsVoyWFw4Xrwb+7tb
	 guryl9NAnj7YT8QROgkQxUlwToDmiGV6rOSZ8nSX+0s+CZZUD0SLSL0I3SwitsBIWEr+M
	 wlbAckwDCE2bzThNYzWY6uFqkA52WzSkVdEgU3ptAlasMGb7iige7HGQnLcSx4SklPIfY
	 GZ/TfOybbb6xZn66Ux9nlTQCassB4YZDksAiDNtYr1lpeL+8ChSiMh1OYi5Hd2LXkbBzv
	 6Rx33K7abScwVk4BSG8glXiLlZWIBL6yj3nRyErCpJgF9MzeS2BvC6pGJEaTkoehCVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463963;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=ThEXeWgI6MnFX5r1kYItZ0y+skLRtuexzEyNj0jSIh4=;
	b=Og0pCSYMaCsLiJ3e3O+OVPeJaFPvpZRjRVEh+0pYkpB8xE/0XyId7cvLv3Kg2Dto7qnX
	 V/LjCRrf8X1fMUeDGqenqSgiE8qkSnrCckPu5Xbejn5IaBKhdsE1hRISCkKRK3Vnu/Mgr
	 VRPlxu3XPr0xOcWM6LaKxjG48WDqwL8qBYjk/OzxwVu32Neuh3AfzLNOz1mmJgIp2Aio7
	 +GXiupFnXqW30ZgNUTANAixSwmYuYqVPpdIiqOZ6fL1mdDJZvs3GQYYTjxkRV8iJ0ntyc
	 y3z/IxzWct+5g2Kh98hfje4ZRQ4TXvJb62iiZ5VK7qpakJC+MHhuJ8iywhhfqLoTh/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=adinetech.com;
	spf=pass smtp.mailfrom=adinetech.com;
	dkim=pass header.d=adinetech.com header.i=@adinetech.com header.a=rsa-sha256 header.s=zmail header.b=iTrZYIak;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
Received: from sender-of-o51.zoho.in (sender-of-o51.zoho.in [103.117.158.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39E39606A31F;
	Mon, 28 Dec 2026 13:19:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39E39606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=adinetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=adinetech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=adinetech.com header.i=@adinetech.com header.a=rsa-sha256 header.s=zmail header.b=iTrZYIak
ARC-Seal: i=1; a=rsa-sha256; t=1798463911; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=VdXeWNp1CiWM7uMcUHK47Pj4wF3Ulcj6feoDKIKqNlQc4W+fL6SwNi0CZ5K2lbLU0P4t6Y2f1ydwm37OctdmA3gKo/Qle29b6pwM+juU1MQUrR6rLLkHt4iFAFJ2IaknfqDIEh75kZTr9U+5RQIn0fAmcisJscPzSnLXy+NWKXE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1798463911; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=ThEXeWgI6MnFX5r1kYItZ0y+skLRtuexzEyNj0jSIh4=; 
	b=W4wfoJTBDnH8clyiqtBfBWZ5Rii9MLz3YYRsJY3x+xXnzFfauspVLijFMJkawSogd0K6w+Al93bI3bjBFW766HIyZconYzVTqki3r9YfM2kWPPvsgy9afioiJc2DFVPonEoOv9S6+E25v9wglxSxBwRMFlR4LQoUpmV654D6wWk=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=adinetech.com;
	spf=pass  smtp.mailfrom=hello@adinetech.com;
	dmarc=pass header.from=<hello@adinetech.com>
DKIM-Signature: a=rsa-sha256; b=iTrZYIakxngeo5IQb4NHUMPii0xF5RClyI1UQZcQzQ3NTDmr/hmHBYVwugftqF31VcyG419055Amy40dKuTgNNyR4Vg8yQvsaNLROJJsMikvVq7TG7wa9SyBCPSfUxXgbOpXYdNVZIYApkE9yTQhvb0l+apkH1a2AacxpRCN/y4=; c=relaxed/relaxed; s=zmail; d=adinetech.com; v=1; bh=ThEXeWgI6MnFX5r1kYItZ0y+skLRtuexzEyNj0jSIh4=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1798463909122326.5977637526739;
	Mon, 28 Dec 2026 18:48:29 +0530 (IST)
From: Adine Vikash <hello@adinetech.com>
To: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Lee Jones <lee@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Guru Das Srinagesh <linux@gurudas.dev>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Dhruvin Rajpura <drajpura@qti.qualcomm.com>,
	Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
	Burke Cates <burke.cates@gmail.com>,
	Christian Cortner <ccortner@gmail.com>,
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v9 7/7] mfd: qcom-pm8008: Tolerate missing interrupt
Date: Mon, 28 Dec 2026 18:48:25 +0530
Message-ID: <20261228131825.26162-1-hello@adinetech.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261218-pm8010_i2c_support-v9-7-d2559081e265@oss.qualcomm.com>
References: <20261218-pm8010_i2c_support-v9-7-d2559081e265@oss.qualcomm.com>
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
X-ZohoMailClient: External

On Fri, Dec 18, 2026 at 05:14:06PM +0530, Kamal Wadhwa wrote:
> From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
>
> PM8010 is often wired up with the interrupt pin tied to ground. Only
> register the IRQ infrastructure if we have a parent irq.
>
> When there is no parent IRQ, also skip adding the qpnp-temp-alarm MFD
> cell and its IRQ resource, since that cell depends on the IRQ domain
> created by pm8008_irq_config().

Just adding a data point from PM8008 hardware as well: the Realme 8 Pro
(RMX3081 / SM7125) wires a PM8008 solely for its camera sensor LDOs with
no interrupt line connected, and hits the exact same probe failure
without this change.

I have been running an equivalent regulator-only no-IRQ fallback on
6.14.7 on RMX3081 (registering only the pm8008-regulator cell when no
IRQ is present), and this patch handles the TYPE_PM8008 path cleanly as
well via pm8008_no_irq_cells and regmap_irq_get_domain(NULL) returning
NULL.

(Minor note for completeness: on TYPE_PM8008, pm8008_no_irq_cells also
omits pm8008-gpio in addition to qpnp-temp-alarm, which matches skipping
the IRQ domain.)

Reviewed-by: Adine Vikash <hello@adinetech.com>
