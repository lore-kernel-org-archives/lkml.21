Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797009345;
	b=XIZfFGWBgKSG4vab2U3sgDC+9+FcTOLQfnNoisPrj3kiyRH+/j3V8bxYIGP5Aal3EMcK
	 +wmFinIUXyzQIYWBFgzcFcFt0agMGNsiKSVNz8X8MOzsJWGlfdzyopW6crP5WcwQN+RdF
	 5lJuLoRTJGO0VzF2YjCI/FsT7m+2wB+GtH1xZNvNqrQSs906dPxGzeCMxa5Wb95XaiG0t
	 JnZGQiVjuy7th3PskXtUl7/ZoTztkDmMtwBhB28ry39ebxmopPyFNs0TKbrBG44I62cm8
	 R3PqtUI0bz4vmbGH9Fdqd7pUypnX7V1bFN39Cp8AZnfSJbEfYnBZcPK/wYsIvoGSrjw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009345;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=VPCKfdEzEhrSAdUTmzor37TvKZjp+5etaiEvEMSa29Y=;
	b=jbHQF3rUs+zYHtjH0QumLiesB/pO3+KlL1O5Xbiev02RGHwc0H11cMC1bEFTEGWROtTo
	 3sE7al0sq3CL5qIOdF3Zb4evt9flpjAKEoJ7PxkziP0L82gGhkaNidSlZAm/Yc8fgNFFP
	 8zVV0LleuFE7fE1QPN9133Qh4HilCDTIjk7O0k8uEcXsdM1YxAQ35sMYTyRl83b6Yn+3a
	 4IZPs490EokR75aGbBUElOlrismSZMQEnJoO8yPxfriuWGUnW3X/TGjvqu5wqTUTGTP7l
	 IgnONMaIYZczvvb+Y47GV0KcqQoErZt8SsMtt9Ght2X0f4C2vMHBG3759ELGKjlrEPg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZKdpi27G;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D144B606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:15:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D144B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZKdpi27G
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c0a520df2eso785495e87.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:15:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797009343; cv=none;
        d=google.com; s=arc-20260327;
        b=C/mEV7P/xOVwP9Aws2N0GkhAFCVwlN63qzohcl4bBU9COXFh3o+BUKKogFoBdx639H
         e6TEg9CONi0QSUH77ThiC1qa12uxTRGcZ2xfLpNLr4UdLrrHSgW20uqdvFsR1Ve/9kUa
         YVeKKNi/I63t66ni7uSiRNHazXu9B5sJih51Z8Ap58PTMsERELZhGLvMgb09NlvUUjms
         WVOT8OoXX+w+SpVUhmjSauIzleQ0CH7SpGc5NJ/MgdOvZ1jpvCrMomiQmIAQDTsH+agy
         1rhtgu9tHQ34TD7YN2VucfFLRkGljXmVHg5nhWmzcGLXJ2g74COs6F+D1qGOPkHXTdgh
         EWRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VPCKfdEzEhrSAdUTmzor37TvKZjp+5etaiEvEMSa29Y=;
        fh=alcBTXI88gw0TWdcw/wU/zfmf8TAyQFgb9r/F/7sVHM=;
        b=Bucszf0ZhSF4bSSYEoMF5OI5kbiFBbNBFE0OLK/sAsuMV5fn9yui0w4yn5+aPLR8VK
         0de2ggHPSKuBCtiY9YeGGT37z53O3wg14PBQsfimbYlZDBKWWB8gXLZIeeQ7TpAl/hjt
         lCACTRtRxmJ1qqbcaQp/uQDbjzQmr2YuKKtI3JmBQJAo4Uc0PGv9y07W3xmh8cCxLmZR
         6e/94D/0wMsqqZVi9ZnVVcXfeYLkgufHiLIQxlHviqC8YElJOs+t98TJ4WCyq5z8QDs0
         //lqzXYDo5bV91srcqDMkFmGb83c3k2xY7kAHZKlLapBxCVCj87ptWDZepie0nOpdh4U
         QU4g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797009343; x=1797614143; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VPCKfdEzEhrSAdUTmzor37TvKZjp+5etaiEvEMSa29Y=;
        b=ZKdpi27GKmunVDGwPDL+Zfz3LPTQH1zIuVNQEM7VjV64dlAVt4fh76BFx8+umyc08g
         P5haGRA5FEVrcS2KXdNd3/Q/ImeqlpfRcouU2a71WOKCw1zV4gkbI4tUH8svghU9zKvS
         deHID69+YfLMPNnfvImlxNxWCLxpKg569ktzSYUf9CMOIjjmpnpsGe7B0X5zbPk4VwXy
         h9zRBcDsgFcX3kJq1Sob9FylHKW8NEL6B+/9wnInehlLzLKngzn7aWbslOcr5vK0ygNB
         +08zV3EtQYyGbMa/2H/1A3IJQymOAypuDOZLJsPtjZ/gJW5F506Bei6pVvjWB1EU3vkY
         KD9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797009343; x=1797614143;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VPCKfdEzEhrSAdUTmzor37TvKZjp+5etaiEvEMSa29Y=;
        b=v626XBcDr0fJyfZF2aTfI0JOeLhXqi85qOqdERkYYP6OoCKXi6KzK3S0mucZXxF/lO
         X7FtaHKKM5lIOmzWoh951JrhQtccVJJYkhHL4v3U3Quq69M31qkztl15k9+bSTxggZMA
         ix4+EuXnW+4aEU35YxeeN6Xi2qhdO+7TEqTth/VUBmUqeutUX6K2M/KXRxv3IrpZPN7F
         uHk9CZ5cj+w6AKUrMs9QRVGiuotsmQvSBwjfIq7wPO9k3CKCIygo2V+a9xmwnucBTgsA
         P6zCRcPL0G4nCrNukAuZi0u+tjbxgPV/kpR9oog5kDJOYLjwOiLSbawnhyZ16J5YCJVU
         ljew==
X-Forwarded-Encrypted: i=1; AL+hErEn6ngiEcGBzmHH3bhtKQsdrZTwq8vg3a2vifDP7/Q6uv3dx0bv8RvTXAo+3SafEDJUiGPfOSInCs3wdeo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHyus9FSWwtyPhFrMBljpHiwNM3cmz0D4SiaJ3A3GAOCKucjf1E
	a36mUyDrxVvkVFVoQv+yWMJ9L7oBCSZi4Mg+yHtHfTjHvYv8qt9eOI/7Q5MEIxeyphaiHqX2jzu
	l+/7mxNnG6TKsMOzfCqtcja9xHfliDMv0aFi8eQ==
X-Gm-Gg: AZFdTZdv5dQwTcBM0HOyknC97ytgca3QOz3CzbZCl73Bi67cqRlNpN2WBb5ZLG0MyiZ
	78PLSWbWdRHKLUJd5aEUvQa2Sxdi2lmKoGnmPzmk0lXwyTU50RJoP+TGmPHTv+oQWdUU7NugG64
	Mrf+Rbh0MlO8QM0jLin0NXOqJQLMxaUByPBBHfpqcf/x+H95zcxeBJjoo4A4IHLmu/TbeuUI4gy
	rFkCVoQGmi7aRuf8MwIFQST9ZyEcuEidJ/F0X8IT/jgcyHFLS1yPkg5kobV9LZ8a5KDxGs2bNAM
	kJfjB2UFD1tT3c545DisCh/TA15DrXuATZmA4o23pQp11N5Qu5lNygjpdXChjG6DkXbLnOzXzc2
	+kUvS0hhvR3U1T3un1kTpaFZivbYh0ulcgAnuCI2griI5fLQ7eL7zDseC9oX3buUWPnD0Pd9AcL
	gSMLmJTRzdFCk9WcTUte+VmD+mUOYQPca/2Ne1jO9eEcdrsahT
X-Received: by 2002:a05:6512:a92:b0:5c3:ad49:b8cc with SMTP id
 2adb3069b0e04-5c505531eabmr837757e87.27.1797009342979; Fri, 11 Dec 2026
 09:15:42 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210184549.20798-1-mfthesun@vivaldi.net>
In-Reply-To: <20261210184549.20798-1-mfthesun@vivaldi.net>
From: Ayman Bagabas <ayman.bagabas@gmail.com>
Date: Fri, 11 Dec 2026 12:15:31 -0500
X-Gm-Features: Aa3M54qyl8J5Ca8aQ_O8MvvbafSLGsM2vIsSXVc7Nbn43aZpLbdJ4fDXsueIuUY
Message-ID: <CAB3uXr4_=TzvhM+XEtAf+-YdOG0e6T_z1nHjYwULXd1sK5nV+g@mail.gmail.com>
Subject: Re: [PATCH 0/5] platform/x86: huawei-wmi: HONOR MagicBook Pro 16
 (DRA-XX) support
To: Denis Yakovlev <mfthesun@vivaldi.net>
Cc: Hans de Goede <hansg@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Guenter Roeck <linux@roeck-us.net>, platform-driver-x86@vger.kernel.org, 
	linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Denis,

Thank you for introducing these changes. Could you port them to the
out-of-tree module?
https://github.com/aymanbagabas/Huawei-WMI

Best regards,
Ayman


On Thu, Dec 10, 2026 at 1:46=E2=80=AFPM Denis Yakovlev <mfthesun@vivaldi.ne=
t> wrote:
>
> This series adds support for the HONOR MagicBook Pro 16 (2024, DRA-XX)
> WMI/ACPI features in huawei-wmi:
>
> 1. Map EC touchpad toggle events (0x283 / 0x2a3) to KEY_TOUCHPAD_ON
>    and KEY_TOUCHPAD_OFF.
> 2. Register the platform::kbd_backlight LED class device (\GKBM/\SKBM)
>    with hardware-change notifications (0x2b1-0x2b4), suspend/resume
>    handling, and the stop_timeout sysfs attribute (\GKBT/\SKBT) with
>    ABI documentation.
> 3. Map Fn+R refresh-rate toggle event (0x2a7) to KEY_REFRESH_RATE_TOGGLE.
> 4. Expose read-only hwmon fan speed sensors (fan1_input, fan2_input)
>    via \GFNS (0x0802).
> 5. Register platform_profile ("huawei-wmi") via \STUB (0x0E04 / 0x0F04)
>    and handle Fn+P EC events (0x2a0 / 0x2a1) via platform_profile_notify(=
).
>
> All patches were tested on HONOR MagicBook Pro 16 (2024, DRA-XX) and
> compile-tested against pdx86/for-next.
>
> Denis Yakovlev (5):
>   platform/x86: huawei-wmi: add touchpad toggle keys
>   platform/x86: huawei-wmi: add keyboard backlight LED and timeout
>   platform/x86: huawei-wmi: add refresh rate toggle key
>   platform/x86: huawei-wmi: add hwmon fan speed sensors
>   platform/x86: huawei-wmi: add platform_profile support
>
>  .../testing/sysfs-class-led-driver-huawei-wmi |   8 +
>  drivers/platform/x86/Kconfig                  |   2 +
>  drivers/platform/x86/huawei-wmi.c             | 386 ++++++++++++++++++
>  3 files changed, 396 insertions(+)
>  create mode 100644 Documentation/ABI/testing/sysfs-class-led-driver-huaw=
ei-wmi
>
> --
> 2.53.0
>
