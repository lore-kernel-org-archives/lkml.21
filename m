Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.243
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797811913;
	b=wgek/qyE06QkkT4dPp+uwxP9Xy4jFtchU+ft372rQb74H6Oo5dBScFRWvFuHqWYH1HR8
	 vkfipju2MLdPtzk2Jhp94ZKDZwadfxLm+c40f2IEJL9E075iZcTHM4sWQYtSSj1G6ZPAT
	 fTgORhx/AJwu9v3Oa+P5L7bQfnsPgy34lEK3rjXj9Oa0AYcP9hGILkD3++W+1XQ8+IgdT
	 PwNcuLpmIpp1g2FaQuiXR2UcAbeARvwkP250LOgY9GwxYjyicWCnthm7oxcoFFfn4Eymd
	 VPjMR9dMuGWkCfwE2TQl839Psd8keYXNkCslSGWXf9VmE4rqlTKPZIxPIL1YNANWucg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797811913;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Message-ID:In-Reply-To:
	 References:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Correlation-ID;
	bh=StvDqyLaBXfoQt1lZassMtOoWrQ5hvzaIAopvRXH+o0=;
	b=VJjy2CxXKptyrnoNphQ9MaZ6WW+ay+4EYFc4Db8n9U7RQ9RhH39CG18qmXfANb+dMmgr
	 LWysIwGOi9oGfIV15DhZp+NiMxnbJ8BxXpbTExZBRzRfOGteBIHvk+0aFL1e14Qe6AZs6
	 rbaCYqZhmDsrl4UukgITG9xBnBsTkNdUogZrrDceExMJM3AB+eyGUm6Z1zVORFft0j55w
	 plBxAQyUQDgUAVp8Ol+1qR7z2ldMBWkUGn84S5cpQtNebruVuSSjmWrpvZTvAIWFdo+j4
	 7c+DoSSM23NDqvHGHnxzL+BYwGiOPVw5whGv8V48Y3dsNjVMmFTAEtCTd9ryjzqOzhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PI2+c1HM;
	arc=none smtp.remote-ip=95.215.58.243
Received: from mta1.migadu.com (out-243.mta1.migadu.com [95.215.58.243])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60C6F606A32F
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 00:11:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60C6F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PI2+c1HM
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=StvDqyLaBXfoQt1lZassMtOoWrQ5hvzaIAopvRXH+o0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797811910; v=1; x=1798416710;
 b=PI2+c1HMIjk5z00Dap9OnG0zxUTkEJZRtS7VTPkPJvieIuJ2rTAtIaIRFUYnCxN6auKyVtdK
 eCD6Rayl++oPOQZ8aJ0+VJbrSbwQ2kGwSrA3IidXeZazokdq/tlo4X56Vfn+wwT1naa0p4azbyh
 tPOrTmbQ5TqVGETsbubPVp9I=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 727dfff450290766;
	Mon, 21 Dec 2026 00:11:50 +0000
X-Mizu-Trace-ID: 727dfff450290766
X-Migadu-Flow: FLOW_OUT
Date: Mon, 21 Dec 2026 01:11:42 +0100
From: Denis Benato <denis.benato@linux.dev>
To: Bartu Alev <bartualev@gmail.com>
Cc: Corentin Chary <corentin.chary@gmail.com>,
	"Luke D. Jones" <luke@ljones.dev>, Ahmed Yaseen <yaseen@ghoul.dev>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Mario Limonciello <mario.limonciello@amd.com>,
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Message-ID: <f377af23-97a6-4e15-9b43-d5f5afd51531@linux.dev>
In-Reply-To: <20261221-asus-wmi-kbd-rgb-state-fix-v1-1-3c2a02f99c7e@gmail.com>
References: <20261221-asus-wmi-kbd-rgb-state-fix-v1-1-3c2a02f99c7e@gmail.com>
Subject: Re: [PATCH] platform/asus: asus-wmi: Move TUF kbd RGB state check
 out of deprecated attrs
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Correlation-ID: <f377af23-97a6-4e15-9b43-d5f5afd51531@linux.dev>

20 dic 2026 22:55:14 Bartu Alev <bartualev@gmail.com>:

> kbd_rgb_state_available was left inside the deprecated #ifdef block,
> which causes the kbd_rgb_state and kbd_rgb_state_index sysfs attributes
> to disappear when CONFIG_ASUS_WMI_DEPRECATED_ATTRS is disabled.
>
> Move the kbd_rgb_state_available detection outside
> the #ifdef block, next to kbd_rgb_dev.
>

Reviewed-by: Denis Benato <denis.benato@linux.dev>

> Fixes: c683651b6791 ("platform/x86: asus-wmi: deprecate bios features")
> Cc: stable@vger.kernel.org
> Signed-off-by: Bartu Alev <bartualev@gmail.com>
> ---
> Hi all,
>
> A few days ago, while I was scanning the codebase with AI,
> it reported that there was an issue like this, and since it was a simple
> change, I did it without AI. I hope I didn't do anything wrong :-)


Hi,

I see I have stress ed you enough to convince you of not using LLM for movi=
ng a line XD


> ---
> drivers/platform/asus/asus-wmi.c | 3 ++-
> 1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/platform/asus/asus-wmi.c b/drivers/platform/asus/asu=
s-wmi.c
> index 8b969115c1335..20329c463b7d4 100644
> --- a/drivers/platform/asus/asus-wmi.c
> +++ b/drivers/platform/asus/asus-wmi.c
> @@ -5254,7 +5254,6 @@ static int asus_wmi_add(struct platform_device *pde=
v)
>
> =C2=A0=C2=A0=C2=A0 asus->egpu_enable_available =3D asus_wmi_dev_is_presen=
t(asus, ASUS_WMI_DEVID_EGPU);
> =C2=A0=C2=A0=C2=A0 asus->dgpu_disable_available =3D asus_wmi_dev_is_prese=
nt(asus, ASUS_WMI_DEVID_DGPU);
> -=C2=A0=C2=A0 asus->kbd_rgb_state_available =3D asus_wmi_dev_is_present(a=
sus, ASUS_WMI_DEVID_TUF_RGB_CMD);
>
> =C2=A0=C2=A0=C2=A0 if (asus_wmi_dev_is_present(asus, ASUS_WMI_DEVID_MINI_=
LED_MODE))
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 asus->mini_led_dev_id =3D ASUS=
_WMI_DEVID_MINI_LED_MODE;
> @@ -5279,6 +5278,8 @@ static int asus_wmi_add(struct platform_device *pde=
v)
> =C2=A0=C2=A0=C2=A0 else if (asus_wmi_dev_is_present(asus, ASUS_WMI_DEVID_=
TUF_RGB_MODE2))
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 asus->kbd_rgb_dev =3D ASUS_WMI=
_DEVID_TUF_RGB_MODE2;
>
> +=C2=A0=C2=A0 asus->kbd_rgb_state_available =3D asus_wmi_dev_is_present(a=
sus, ASUS_WMI_DEVID_TUF_RGB_CMD);
> +
> =C2=A0=C2=A0=C2=A0 err =3D fan_boost_mode_check_present(asus);
> =C2=A0=C2=A0=C2=A0 if (err)
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 goto fail_fan_boost_mode;
>
> ---
> base-commit: eab8db4c8fd6cf14372469c2103d80e13bb2327b
> change-id: 20261221-asus-wmi-kbd-rgb-state-fix-cbf5fb4fba3e
>
> Best regards,
> --=C2=A0
> Bartu Alev <bartualev@gmail.com>

