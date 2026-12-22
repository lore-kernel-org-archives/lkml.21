Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797952638;
	b=eleZ9hZt+0bPdE1cb7nH6WQoRiGmKI1T+SQp5B8pBNkJsfQobnzSRKDcuR8h0FEi0XeE
	 6E5rF1CY1K3peb3ERXP0PHOq6M1STG8ZoTXoMBdFwnuNBSI51QW671TthEdRBRa6L24uI
	 gg8/79RM6Pgs4zQ3uUZ/PdDzxEdiF/iaBT5tdOkO11CR1AEeYgcjQvWFVo77doAFroaM/
	 RlhY2R1pVRBYdtyhlWes/IP26A7aab/IAB68+WJc9ZRUeQ/n2nXKLB4HFcHycgD1oeNHd
	 0qgOrJHCNswzWSzCAcPjBERc0/CwyIdX5LzR7wH7m6Mby5Foi6lXrSUfeS1jd9m86qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797952638;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Subject:From:To:Cc:X-Mailer:References:In-Reply-To;
	bh=eHfBm1aoMDjwXJWEZoer/sJ2oDyz2U6dNbh2TMa1Qp4=;
	b=T2TmyMPoJhkd8+EF6TDtP63TyW7c3DNKSb5h1l3IRr/+Y8R7JRzkExOSqKYE3d+8ZUmb
	 Vrxye8QSzuGBq1q3Szjzp7Vw4EG+C1tH9M1GUo6et7vF3kCE2FehhHApUeRysmIWHqDGJ
	 MGmDlFLgrGjurdL4lyZibFzDDFMKV4A42wYRyMH9x4A2vW2pzUhScQFDRY4c0wEInmhQB
	 dIP6xobAT+X5HFJiKzFw7VgkdQfKQWLK+wrBWRvyH0mVRm2dyRFA7HHMdOzr4cuKcuG1X
	 fNM2923HsSpJ8MB8hYuXIhEf62qsctW4r453dZUbf0fCX4b4CzLH7skqJoFy5H+0zIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=Pw1wUThg;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D2D8606A336
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 15:17:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D2D8606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=Pw1wUThg
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c59a1620ef2so155460766b.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 07:17:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797952636; x=1798557436; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=eHfBm1aoMDjwXJWEZoer/sJ2oDyz2U6dNbh2TMa1Qp4=;
        b=Pw1wUThgcohgelq6UYNeV2aXPqKO6PDKsq70wpNQ9qUKfvaOoBL+DeSplriw6LqQjI
         CuqWTJar2FXWCq8VJP3ii7Afp4ynFTNGZoLzhefFVGQPHjhbn5NiEShQRzdBzjehe18s
         x9gMJH34SAvlHgkVbbn+lqvvrMxxFK2no7Q+mkHUA3hGOLClIH3WXv72deyJb8swdP5r
         Yne/IjKSoqZPKiE4MUSrwx1BviHqepjiTaisuutkbvfN9DtsuVBgfB1LIV30rVHpqzfR
         auJKoBOQ+8eTEfpWGbn0EECHJlJzO4nYDT8QGtCiX1c6R30g3Xk4tpCBSGZYsbgxQzju
         bVLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797952636; x=1798557436;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eHfBm1aoMDjwXJWEZoer/sJ2oDyz2U6dNbh2TMa1Qp4=;
        b=ZfULL1VC9FSMcEJvILVhp90KLL0U8fLzT2ZphlYyEvo5LzETx2iEEs9J7/s4Bcfds7
         H7fnXOCK6ANbXFi1b89m0RXHJZy1m44k+UmzfuPHkXBal0V8jPSgQWUKwqN+kH8BEB4b
         iZnSae7+P+sv68fBOdqwGPbW4zTAfrf9aOtKM0LjiMjR/COjkoS7Cc0S5moW80xRZece
         ykdatV8WbHw+S+u9vBpG2+C1ZbH/b2Qvd4goeHZgpRJ6gwnobxkOascofuK49WoB0v58
         Sa/JhTOGZOaqMf/KDIbq6lvfUwn9TUanZsP/Lk1qq1IKqe/FQPHTvvPFLTnAk6/2s5/j
         Btsg==
X-Forwarded-Encrypted: i=1; AL+hErG9DFSXbm4B4cYuJPNxENCHTjb8qCqeHPA714+bVASMJtb6I9z/o419Qf/e+T3D8DeNwuZheK6Y3vb8XoY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGBit62gcsYghFSqcLZEGNCgTAaRbbJJ9AKwzYqU+7pkHB8t7O
	p3fcG41/G6ge4gTkOSSNoaNKuQ7y3CrSIRC9H9V4dhZzY1iaHFqP5WgmTcFzdu0smOY=
X-Gm-Gg: AZFdTZdML3yy5MlvTipqNn2o1mycZwG0I5glNlQPy3q/XcRk7rbgwoLH62Qq11L1qLv
	jb0oQ/Dj3yuPGVT8FZwBLfFw3E+4WQ71kG0rPoMDIRh/h4CCL/mArn1WHFTuJCgjG3Kfd19vseR
	fEC+foiK6R5o1bRmFdwe/qgDdS9bX589nswy0GVU1yFYslyE0x4qOEzcci9gJYhOonEkCu48fMj
	LrMvN4YtZAHqC5DfkG688Zmd3A451AM0qeBgh9TkmlLx3kWfkMV5AmLsHj3OXud+WM0QAmjc5W7
	lNjF6IWVpt7SV7f4Q8P4zl476+V0Q++n/U0ocAS3rzkIBE5+PfO08CQMM2aERvDYIldIF1T9fd8
	V7iVCzxQmW+ad7YpTYdeSxEz96NBlvOJtrsKMN0vm0nc08azjwB3V4qelCEwE29PzHsmmU1JPch
	7HCCRgUeG+fHb6cf79L/kndTeG73j3Lsh33oKlxpbteundXMNdtmY5v5PIs9IuWPPwZA3U6JeqW
	lEJaR+CscsHy0Xn6ICQgAy0oVo5hcKvDxlowT1toIQ9WkfGMLmrvmZSXLb5zAyUVXsuDw++lSmp
	d6uDna0MehX50rQ6mJWFyQ2xMYhpvUP+3qp5v03Cy6J2/OsK1uCQr7eilvMjSZLt5KALtS5kte0
	fOwSUJW0fmGxnL1BKoHg=
X-Received: by 2002:a17:907:ea8:b0:c56:710c:8d3e with SMTP id a640c23a62f3a-c59ea80ec85mr168447766b.30.1797952635663;
        Tue, 22 Dec 2026 07:17:15 -0800 (PST)
Received: from localhost (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb4bcsm254190166b.25.2026.12.22.07.17.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 07:17:15 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 16:17:14 +0100
Message-Id: <DNRD0LNYYSRC.3A2JH6OFHGVWS@fairphone.com>
Subject: Re: [PATCH v2 5/8] drm/bridge: Add Pixelworks PX8618 bridge driver
From: "Luca Weiss" <luca.weiss@fairphone.com>
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>, "Luca Weiss"
 <luca.weiss@fairphone.com>
Cc: "Lee Jones" <lee@kernel.org>, "Rob Herring" <robh@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley"
 <conor+dt@kernel.org>, "Stephen Boyd" <sboyd@kernel.org>, "Bjorn Andersson"
 <andersson@kernel.org>, "Konrad Dybcio" <konradybcio@kernel.org>, "Abel
 Vesa" <abelvesa@kernel.org>, "Neil Armstrong" <neil.armstrong@linaro.org>,
 "Dmitry Baryshkov" <lumag@kernel.org>, "Luca Ceresoli"
 <luca.ceresoli@bootlin.com>, "Robert Foss" <rfoss@kernel.org>, "Laurent
 Pinchart" <Laurent.pinchart@ideasonboard.com>, "Jernej Skrabec"
 <jernej.skrabec@gmail.com>, "Maarten Lankhorst"
 <maarten.lankhorst@linux.intel.com>, "Maxime Ripard" <mripard@kernel.org>,
 "Thomas Zimmermann" <tzimmermann@suse.de>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>,
 <~postmarketos/upstreaming@lists.sr.ht>, <phone-devel@vger.kernel.org>,
 <linux-arm-msm@vger.kernel.org>, <mfd@lists.linux.dev>,
 <devicetree@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3-dirty
References: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
 <20261222-px8618-v2-5-5b8052d07339@fairphone.com>
 <iahijfcpvnsszhovbcptezwluxd6w3eyo4rpmejbfin7oshw6w@4lxl5ksvnehe>
 <DNRCQ5Q4MMKY.38LNYYTQSFFY@fairphone.com>
 <pok3spiklgcyp6j7wrenzhzelnnujmtlthmt3pb25hkr2h7kv3@7eabs3mb427q>
In-Reply-To: <pok3spiklgcyp6j7wrenzhzelnnujmtlthmt3pb25hkr2h7kv3@7eabs3mb427q>

On Tue Dec 22, 2026 at 4:12 PM CET, Dmitry Baryshkov wrote:
> On Tue, Dec 22, 2026 at 04:03:36PM +0100, Luca Weiss wrote:
>> On Tue Dec 22, 2026 at 3:51 PM CET, Dmitry Baryshkov wrote:
>> > On Tue, Dec 22, 2026 at 03:32:20PM +0100, Luca Weiss wrote:
>> >> Add a driver for the Pixelworks PX8618 IC, which sits between the SoC
>> >> and the display panel. It can support lots of functionality for vario=
us
>> >> kinds of 'display enhancements' and can be controlled via a one-wire
>> >> protocol (via the 'wakeup' GPIO) and via I2C for different
>> >> functionality.
>> >>=20
>> >> The basic version of the driver makes sure the resources are managed =
and
>> >> the chip gets enabled and disabled properly when the display panel is
>> >> turned on and off, to make sure the IC doesn't use power unnecessaril=
y
>> >> while the panel is off. The chip gets kept in Analog Bypass (ABYP) mo=
de
>> >> without further configuration.
>> >>=20
>> >> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
>> >> ---
>> >>  drivers/gpu/drm/bridge/Kconfig             |   8 +
>> >>  drivers/gpu/drm/bridge/Makefile            |   1 +
>> >>  drivers/gpu/drm/bridge/pixelworks-px8618.c | 227 +++++++++++++++++++=
++++++++++
>> >>  3 files changed, 236 insertions(+)
>> >>=20
>> >> diff --git a/drivers/gpu/drm/bridge/Kconfig b/drivers/gpu/drm/bridge/=
Kconfig
>> >> index 43f4e0cc9bd2..e970614e523f 100644
>> >> --- a/drivers/gpu/drm/bridge/Kconfig
>> >> +++ b/drivers/gpu/drm/bridge/Kconfig
>> >> @@ -297,6 +297,14 @@ config DRM_PARADE_PS8640
>> >>  	  The PS8640 is a high-performance and low-power
>> >>  	  MIPI DSI to eDP converter
>> >> =20
>> >> +config DRM_PIXELWORKS_PX8618
>> >> +	tristate "Pixelworks PX8618 DSI bridge"
>> >> +	depends on I2C
>> >> +	depends on OF
>> >> +	select DRM_KMS_HELPER
>> >> +	help
>> >> +	  Pixelworks PX8618 DSI bridge chip driver.
>> >> +
>> >>  config DRM_SAMSUNG_DSIM
>> >>  	tristate "Samsung MIPI DSIM bridge driver"
>> >>  	depends on COMMON_CLK
>> >> diff --git a/drivers/gpu/drm/bridge/Makefile b/drivers/gpu/drm/bridge=
/Makefile
>> >> index 15cc821d85b7..597c443da235 100644
>> >> --- a/drivers/gpu/drm/bridge/Makefile
>> >> +++ b/drivers/gpu/drm/bridge/Makefile
>> >> @@ -25,6 +25,7 @@ obj-$(CONFIG_DRM_NXP_PTN3460) +=3D nxp-ptn3460.o
>> >>  obj-$(CONFIG_DRM_OF_DISPLAY_MODE_BRIDGE) +=3D of-display-mode-bridge=
.o
>> >>  obj-$(CONFIG_DRM_PARADE_PS8622) +=3D parade-ps8622.o
>> >>  obj-$(CONFIG_DRM_PARADE_PS8640) +=3D parade-ps8640.o
>> >> +obj-$(CONFIG_DRM_PIXELWORKS_PX8618) +=3D pixelworks-px8618.o
>> >>  obj-$(CONFIG_DRM_SAMSUNG_DSIM) +=3D samsung-dsim.o
>> >>  obj-$(CONFIG_DRM_SIL_SII8620) +=3D sil-sii8620.o
>> >>  obj-$(CONFIG_DRM_SII902X) +=3D sii902x.o
>> >> diff --git a/drivers/gpu/drm/bridge/pixelworks-px8618.c b/drivers/gpu=
/drm/bridge/pixelworks-px8618.c
>> >> new file mode 100644
>> >> index 000000000000..eb0ca8941a83
>> >> --- /dev/null
>> >> +++ b/drivers/gpu/drm/bridge/pixelworks-px8618.c
>> >> @@ -0,0 +1,227 @@
>> >> +// SPDX-License-Identifier: GPL-2.0
>> >> +/*
>> >> + * Copyright (c) 2026, Luca Weiss <luca.weiss@fairphone.com>
>> >> + */
>> >> +
>> >> +#include <linux/cleanup.h>
>> >> +#include <linux/clk.h>
>> >> +#include <linux/delay.h>
>> >> +#include <linux/err.h>
>> >> +#include <linux/gpio/consumer.h>
>> >> +#include <linux/i2c.h>
>> >> +#include <linux/iopoll.h>
>> >> +#include <linux/module.h>
>> >> +#include <linux/of.h>
>> >> +#include <linux/regulator/consumer.h>
>> >> +
>> >> +#include <drm/drm_atomic_state_helper.h>
>> >> +#include <drm/drm_bridge.h>
>> >> +
>> >> +struct px8618_bridge {
>> >> +	struct drm_bridge bridge;
>> >> +	struct device *dev;
>> >> +	struct gpio_desc *reset_gpio;
>> >> +	struct gpio_desc *wakeup_gpio; /* For 1-wire GPIO control */
>> >> +	struct gpio_desc *ready_gpio;
>> >> +	struct regulator *vdd;
>> >> +	struct clk *xin_clk;
>> >> +	bool enabled;
>> >> +};
>> >> +
>> >> +static struct px8618_bridge *bridge_to_px8618_bridge(struct drm_brid=
ge *bridge)
>> >> +{
>> >> +	return container_of(bridge, struct px8618_bridge, bridge);
>> >> +}
>> >> +
>> >> +static int px8618_bridge_attach(struct drm_bridge *bridge,
>> >> +				struct drm_encoder *encoder,
>> >> +				enum drm_bridge_attach_flags flags)
>> >> +{
>> >> +	if (!(flags & DRM_BRIDGE_ATTACH_NO_CONNECTOR))
>> >> +		return -EINVAL;
>> >> +
>> >> +	struct drm_bridge *next_bridge __free(drm_bridge_put) =3D
>> >> +		of_drm_get_bridge_by_endpoint(bridge->of_node, 1, 0);
>> >> +	if (IS_ERR(next_bridge))
>> >> +		return PTR_ERR(next_bridge);
>> >
>> > Should it be using bridge->next_bridge for storing the bridge?
>>=20
>> I'm really not sure what would be better.
>> This at least doesn't seem to be a requirement from the DRM core since
>> this works totally fine.
>>=20
>> I also used this initially, but my clanker said the following:
>>=20
>> > There is one refcounting subtlety to watch with storing the result in
>> > px->bridge.next_bridge inside .attach(): drm_bridge only calls
>> > drm_bridge_put(bridge->next_bridge) once in __drm_bridge_free() when
>> > px->bridge itself is destroyed, whereas drm_bridge_attach() already
>> > takes its own reference on the downstream bridge while attached. If
>> > .attach() runs more than once during the lifetime of px->bridge=E2=80=
=94for
>> > instance, if a later MDSS component returns -EPROBE_DEFER during bind
>> > and unwinds the encoder chain, or across component
>> > unbind/rebind=E2=80=94assigning px->bridge.next_bridge again overwrite=
s the
>> > previous pointer and leaks that reference.
>
> That was my second question, why can't it be resolved in probe()? I
> think current code would leak references to the next bridge.

On FP5 this does work fine indeed, but on FP4 it got stuck in
-EPROBE_DEFER. Seems because FP5 also has mdss_dp enabled, some piece of
code is letting this probe and resolving the cycle.

Moving this to bridge_attach resolved this deadlock and made it probe on
both devices.

(In case it's useful, again, clanker output from debugging this, I
honestly haven't verified this)

> Why It Deadlocks on FP4 (and Worked on FP5) Here is the cycle
> occurring during probe:
>=20
> * px8618 defers before registering its bridge: px8618_bridge_probe()
> calls devm_drm_of_get_bridge() for port@1 before calling
> devm_drm_bridge_add(), so if the panel hasn't probed yet, 5-0026
> defers with "Failed to acquire drm_bridge" while leaving px->bridge
> unregistered.
>=20
> * hx83112a registers its panel, then attaches to DSI: hx83112a_probe()
> calls drm_panel_add(&ctx->panel) and immediately calls
> mipi_dsi_attach() (or devm_mipi_dsi_attach()), which invokes
> dsi_host_attach() -> dsi_dev_attach() -> component_add().
>=20
> * component_add() synchronously triggers MDSS bind on FP4: On FP5
> (QCM6490), another MDSS sub-component (likely DisplayPort or DPU)
> hasn't registered yet when the panel attaches, so component_add()
> returns 0 immediately and leaves the panel registered for px8618's
> next retry. On FP4 (SM7225), the other MDSS components have likely
> already probed, making ae94000.dsi the final component;
> component_add() then synchronously calls
> try_to_bring_up_aggregate_device() -> msm_drm_bind() ->
> msm_dsi_manager_ext_bridge_init(), which looks up mdss_dsi0's remote
> bridge (px8618) and fails with -EPROBE_DEFER because px->bridge still
> isn't registered.
>=20
> * hx83112a unregisters its panel on failure: That -EPROBE_DEFER
> propagates back out of mipi_dsi_attach() ("Failed to attach to DSI
> host"), causing hx83112a_probe()'s error path to call
> drm_panel_remove(&ctx->panel) before returning -EPROBE_DEFER=E2=80=94so t=
he
> panel is gone again when px8618 retries
