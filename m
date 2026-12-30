Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798647588;
	b=Ms5L7Q2KYgU1zAg5s+fQ4nn68sEkrP608d0ACcqYB6ir0tJQCmHsFpEIcm958hFC1/Hv
	 CzFNDfsT2gB8AlQDTerYbCXHy8cl11vgj8eNJyYm3EgQobnMN8cLRT5LwZbEtyvsmEuoz
	 zlKcjkkboAIQOMqCLILaZIcvlHp87TCVtY1uKYSSvVNWpbZIqaze52MAe7SWguuAia8lc
	 cCSZC2OSnSvH7LPvXlh3+9Sh7VbTLlbBJ6jtIr8rRb/5u9wvjfP/EV/4ECAMsK6agwasc
	 s8eVVhdMJfx3kpQJz4Yjt7rec8OaQid7Y5qle3YfPPiBXgscAxuoZw69wbJxN7y7Qow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798647588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:CC:Subject:User-Agent:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=qy4Etwzn/9OfciMCHlK8qnwehi1zajBBuAO9HQWQRxY=;
	b=aowrejx9AYelYJRqS1S203f/FZqyLR63mxtYvI29zoDuKOaPHyqAKaIdAzh7CDusm/8z
	 p0fqgbTWje4Ad7gEBcAiSuvTPgYIwU8RtvvGB1MuFan69T05blp+adr8P85CTiDYuEhck
	 vyyDc+mmdnZfSHXNyzIdqoC1Ctib1/bVKim53CeIdK0FpvCvZngVe+tIbdgRSZlGMBLaZ
	 koy8exFIdiBCeHYdR6rqhsNCeYdqwJt7lk5JHdZ7njeikiu0E20ev68SXbLmJZtChSIgo
	 8Xp2isxTaZHJu+dE10rZUCdbjbJ05eeTFY8g4mEvZf7NA55l6hv90BATBfz4JYw/DkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rS8BGAzf;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D97F606A683
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:19:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D97F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rS8BGAzf
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38af265f23cso16160284eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:19:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798647587; x=1799252387; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:user-agent:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=qy4Etwzn/9OfciMCHlK8qnwehi1zajBBuAO9HQWQRxY=;
        b=rS8BGAzf88HPBzA9ypxNhZ/c1I4KwbrGcJ3V9cp80kIc8xXc+YC6O0D/vroXRgBKea
         mr2MU0O8Psxyi1tRUwLp1EYJxw+BKjz8RPVbQs5MU5xAf9gdgGpMRFWiSe9CZGCQzGxu
         1vI2mh09ibHnJ8aMoCbH2Sd8zbQBon4WCeIAsmoFKBbSULU4QzOdJrhG9j1F2XpSJcbP
         S7JYk3m+EcLXZuY4u4g/CM2X31aBQQoHhi0lvcOSBSg36XHd2EJ8JypcI+VHv87+KAxq
         f5zDWnah3vKY/9hnNS7dtDlx2XIBUjNCb5q0rfwr1i7TmP9uocZ4zvplOrg7AFL0jPGA
         XyqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798647587; x=1799252387;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:user-agent:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qy4Etwzn/9OfciMCHlK8qnwehi1zajBBuAO9HQWQRxY=;
        b=tal65hb2dxkH463dh7MhdjQHHuMMuLZqvosAyHy3n+rueSPcqZFAvZmlL+CBxVcGEo
         i77gky1ajNxOYjxChhiQFnhl9NivaXrfycTuyQGa9GTgPoQJ9iw6kemp0/CoKssqIj5n
         s67+u6GkMUO0JAX2Sqr/ahbKyVc5LNNoYArB2v5kc6omqmVn4cgek+zH8W8bGfXBGZ0K
         YE44wBj86AHvVYK+jpbfUs2nHESl99eKDG6EZU15YmSFXJe6D7Q/ds1SLXbooV57NBU2
         f2/X3tAvcflRP74wGQm5qmIU1+/OJdkfjg3MbfMWARGi2aGwv75mRhzRS6K0baMdy9dB
         BTgQ==
X-Forwarded-Encrypted: i=1; AL+hErFBR97IV6NAVfEIxEBzMmnSgP5zgNnOtWhQEo7vCZSIZMy4iELvNSJux4uh/CnvY0aK+jaooEfB/gECqWU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFlqgBLp9xvxaltm9w2+qUbM0yAknm6oKnBU9xLaZxO88ruce9K
	jgAg0iDA7KT293zNPaRZjXtujQDOLMULoOx/pJMrQbD3vlnh5uNbbn5S
X-Gm-Gg: AZFdTZeD6i2WsdAx2f1NRTErxAazIfRUE/AVVxhsglSpCsbav/TnP1Qrf4Ik0S1pfzq
	Qcoc3/hk6Cc0xykxTt0kVSIBK5KpNsgacSHhodBf6OEvB9XHiqVwy9czAznHeHNNziOyzoxEm63
	Kmy5Fc+NNrXhmY73MdlAD1NJ32v7ysdUVwaw6XW/XCZzaeOG/mV0bEhvWWYSH+g08GhR+/yoc0B
	mBgxqcpJtr7EicaVq5um8+ap4HA14oJOxlcJNJ64CmFOgAydIloQnqAU1EgHwwBaT53qcMitycl
	/6cwr33GgIrmq6CgZgiegL1JP9oGfDoaDfA6dCGa2yX4TZihXlvH/VA5qTV71zNBiRVCQPfHoOQ
	1mil6K+bHMTI9i82s0wA4DrPbbphbFbm4CBJBEceZjEcNflD5h4u+GCFWDBsuu4kqz9P57jgKWL
	t7IAuQRzYnIiwdf/BNa3rqqnUzEalsTzRNHGFq9scPOsndm3xtm4xQOPXTbZW9wSdJGzlTP13TH
	nSJr4hrUT9YTggCPDBKJhXBAOlU7ASEOpTQOM6HjyrOrBwqBtinHkJ+YzOesLEOA8isggbN256W
	CdXSuk1Thvh3A56+x6iQhevAbe9zhijmnrbJ+1zqMTisZgA9vJKBLvkcGEQ8cxOxJNXjQyIIgpL
	vyKDogT3pbsN3MywAro7k3va/AsrSmSIsexycqwPcHpKs
X-Received: by 2002:a05:7300:a90c:b0:386:9f89:aa80 with SMTP id 5a478bee46e88-38b142e5dacmr40498334eec.0.1798647587457;
        Wed, 30 Dec 2026 08:19:47 -0800 (PST)
Received: from ehlo.thunderbird.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2b40ce42sm57175008eec.14.2026.12.30.08.19.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 08:19:47 -0800 (PST)
Date: Wed, 30 Dec 2026 08:19:45 -0800
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: Punnay Sharma <punnaysharma805@gmail.com>, Hans de Goede <hansg@kernel.org>,
 =?ISO-8859-1?Q?Ilpo_J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>
CC: Mark Pearson <mpearson-lenovo@squebb.ca>, Rong Zhang <i@rong.moe>,
 Armin Wolf <W_Armin@gmx.de>, platform-driver-x86@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_2/2=5D_platform/x86=3A_lenovo-wmi?=
 =?US-ASCII?Q?-gamezone=3A_Serialize_thermal_mode_updates?=
User-Agent: Thunderbird for Android
In-Reply-To: <20261230-lwmi-gz-selected-mode-v1-2-e51df87e7bf9@gmail.com>
References: <20261230-lwmi-gz-selected-mode-v1-0-e51df87e7bf9@gmail.com> <20261230-lwmi-gz-selected-mode-v1-2-e51df87e7bf9@gmail.com>
Message-ID: <1546EE07-F1FA-4C52-968B-5C29DBE10618@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable

On December 30, 2026 7:42:57 AM PST, Punnay Sharma <punnaysharma805@gmail=
=2Ecom> wrote:
>The driver first reads or sets the thermal mode in the firmware and then
>saves it in current_mode=2E If an event comes in between, the old mode ca=
n
>overwrite the new one, and then a power limit write is refused or accepte=
d
>by mistake=2E
>
>Hold a mutex over both steps=2E Keep the spinlock for current_mode, so
>lenovo-wmi-other doesn't have to wait for the firmware=2E
>
>Fixes: 22024ac5366f ("platform/x86: Add Lenovo Gamezone WMI Driver")
>Signed-off-by: Punnay Sharma <punnaysharma805@gmail=2Ecom>
>---
>I only hit this in QEMU with an added 10 ms delay=2E My laptop runs these
>WMI calls one at a time, so it's probably very hard to hit there=2E The
>Legion Pro 5 16IRX9 [1] doesn't do that, so maybe it can happen there whe=
n
>Fn+Q comes within a few ms of a profile write=2E
>
>Fn+Q while the driver is still loading gets lost, same as before=2E
>
>[1] https://github=2Ecom/hhd-dev/hwinfo/tree/master/devices/Legion_Pro_5_=
16IRX9
>
> drivers/platform/x86/lenovo/wmi-gamezone=2Ec | 13 ++++++++++++-
> 1 file changed, 12 insertions(+), 1 deletion(-)
>
>diff --git a/drivers/platform/x86/lenovo/wmi-gamezone=2Ec b/drivers/platf=
orm/x86/lenovo/wmi-gamezone=2Ec
>index 644410ce279a=2E=2E843faf017090 100644
>--- a/drivers/platform/x86/lenovo/wmi-gamezone=2Ec
>+++ b/drivers/platform/x86/lenovo/wmi-gamezone=2Ec
>@@ -13,6 +13,7 @@
> #include <linux/export=2Eh>
> #include <linux/list=2Eh>
> #include <linux/module=2Eh>
>+#include <linux/mutex=2Eh>
> #include <linux/notifier=2Eh>
> #include <linux/platform_profile=2Eh>
> #include <linux/spinlock=2Eh>
>@@ -34,6 +35,7 @@ struct lwmi_gz_priv {
> 	struct notifier_block event_nb;
> 	struct notifier_block mode_nb;
> 	spinlock_t gz_mode_lock; /* current_mode lock */
>+	struct mutex gz_wmi_lock; /* Keeps a mode call and its current_mode upd=
ate together */

This is a bit longer than the line above it, please preserve reverse Xmas =
tree order=2E=20

 - Derek

> 	struct wmi_device *wdev;
> 	int extreme_supported;
> 	struct device *ppdev;
>@@ -160,6 +162,8 @@ static int lwmi_gz_profile_get(struct device *dev,
> 	enum thermal_mode mode;
> 	int ret;
>=20
>+	guard(mutex)(&priv->gz_wmi_lock);
>+
> 	ret =3D lwmi_gz_thermal_mode_get(priv->wdev, &mode);
> 	if (ret)
> 		return ret;
>@@ -230,6 +234,8 @@ static int lwmi_gz_profile_set(struct device *dev,
>=20
> 	args=2Earg0 =3D mode;
>=20
>+	guard(mutex)(&priv->gz_wmi_lock);
>+
> 	ret =3D lwmi_dev_evaluate_int(priv->wdev, 0x0,
> 				    LWMI_GZ_METHOD_ID_SMARTFAN_SET,
> 				    (u8 *)&args, sizeof(args), NULL);
>@@ -370,12 +376,17 @@ static int lwmi_gz_probe(struct wmi_device *wdev, c=
onst void *context)
> 	dev_set_drvdata(&wdev->dev, priv);
> 	spin_lock_init(&priv->gz_mode_lock);
>=20
>+	ret =3D devm_mutex_init(&wdev->dev, &priv->gz_wmi_lock);
>+	if (ret)
>+		return ret;
>+
> 	priv->ppdev =3D devm_platform_profile_register(&wdev->dev, "lenovo-wmi-=
gamezone",
> 						     priv, &lwmi_gz_platform_profile_ops);
> 	if (IS_ERR(priv->ppdev))
> 		return -ENODEV;
>=20
>-	ret =3D lwmi_gz_thermal_mode_get(wdev, &priv->current_mode);
>+	scoped_guard(mutex, &priv->gz_wmi_lock)
>+		ret =3D lwmi_gz_thermal_mode_get(wdev, &priv->current_mode);
> 	if (ret)
> 		return ret;
>=20
>

