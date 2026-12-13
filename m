Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797180628;
	b=xRAOFj97Yrqakq18baFN+t0l70E+C/P3tmDj3WyCHFRAdb2gBP9gcnnaICeagaVpVtn1
	 1252HrbEsGr+oPT0xDP/P+Zg8dIn/nD6hopg0SsJ1pGbdtE6fR4/tZdnMvy2cdnf7pSIf
	 3xahNsxvPtl2sLSHnSAp2U7nS9TMw6T2GUj/O8nykCKFjBqEPnxMYPb0xk9nPqRzL/AGi
	 qIQF7Fb9KzJ2oeJfnWvUi+7xofpSkvAZNqiJysPusumNl1hyLBV9TRdRMAyZ6OnJwyPW/
	 I/M7omoyc+nH4nlxQuVM0TUrrZXB46kv7QQNISm4ZzPaf1rWCf7d1GMj+oZhW7JNQIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797180628;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=4hGrBaYfQf1HchY/cMpAL1UJz+iKvXsVoFc2AVfBgDQ=;
	b=4p4CAyGgj763NXXgZjkgTb5dwZD4LbL49Hyd7B3FzbRjd0qB2MPnDH+ElBaQR12bKKr7
	 xEj7PYg6c/5L5Oe8DU8bwwAa/Ih2fRgCuAJp/jqtk+UU6y2QaK6HuVJa5cqliNSQiDWz6
	 u/hgEbz40I2zP/FMSnGkqhNr9wTy0hKqoTYgu+0t9Ob2DMoBJQ9YFwQIQaV9jRJQ53Gqw
	 7qh40OO/eWV0MZvRNJOxqwOdUzumzD/+ig0coK1wokJ/ZZDbNqwpAd/rrKkcqs/7OhbZR
	 oXdMCebP3Mxoe/kV0NNLU+y0NOy4oxqjiDCyvs3AB/IPrOcS466bPFCaw2MwttTbVxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Of65eIJM;
	arc=none smtp.remote-ip=95.215.58.22
Received: from mta1.migadu.com (out-22.mta1.migadu.com [95.215.58.22])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC3A5606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 16:50:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC3A5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Of65eIJM
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=TCEmY9WBhFRSKWoy7QGA06IZcQi9AK1+G0vCzgeVR1A=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797180624; v=1; x=1797785424;
 b=Of65eIJM4YPDZS957rdsQuny/+ztHWDha95o96CV8lr5tbN0ZnC3yLi6GCet7r9T5jkFyCh5
 RBjgXcUxuLP1Dh513p752BV+xNH5PkGzV+lvsafp86lSW0+HnMZ5eXIlS+5ycAHn0AOJ0Nccpoj
 /qdTWurr/Ey8zf1JHtRqq4/Y=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c229b699ba206a1e;
	Sun, 13 Dec 2026 16:50:23 +0000
X-Mizu-Trace-ID: c229b699ba206a1e
X-Migadu-Flow: FLOW_OUT
Message-ID: <22f92e99-b4a1-4d15-88ab-cc9557784a44@linux.dev>
Date: Sun, 13 Dec 2026 17:50:23 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/2] platform/asus: asus-wmi: Rename asus_hotk_* PM
 callbacks to asus_wmi_*
To: slavabirin1@yandex.ru, Corentin Chary <corentin.chary@gmail.com>,
 "Luke D. Jones" <luke@ljones.dev>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261213-asus-wmi-restore-charge-threshold-v2-0-0d87da032862@yandex.ru>
 <20261213-asus-wmi-restore-charge-threshold-v2-1-0d87da032862@yandex.ru>
Content-Language: en-US
From: Denis Benato <denis.benato@linux.dev>
In-Reply-To: <20261213-asus-wmi-restore-charge-threshold-v2-1-0d87da032862@yandex.ru>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit


On 12/13/26 17:49, Slava Birin via B4 Relay wrote:
> From: Slava Birin <slavabirin1@yandex.ru>
>
> The dev_pm_ops callbacks in asus-wmi (asus_hotk_thaw(), asus_hotk_resume(),
> asus_hotk_restore(), and asus_hotk_prepare()) still carry the legacy
> "hotk" prefix, even though they manage power management for the entire
> asus-wmi platform driver (rfkill devices, keyboard backlight, OOBE state,
> tablet mode, Ally MCU hack, etc.) and have little to do with hotkeys.
>
> Rename them to asus_wmi_{thaw,resume,restore,prepare}() to match the rest
> of the driver. No functional change intended.

Reviewed-by: Denis Benato <denis.benato@linux.dev>

> Suggested-by: Denis Benato <denis.benato@linux.dev>
> Signed-off-by: Slava Birin <slavabirin1@yandex.ru>
> ---
>  drivers/platform/asus/asus-wmi.c | 16 ++++++++--------
>  1 file changed, 8 insertions(+), 8 deletions(-)
>
> diff --git a/drivers/platform/asus/asus-wmi.c b/drivers/platform/asus/asus-wmi.c
> index c57908e6c..f5b6d4927 100644
> --- a/drivers/platform/asus/asus-wmi.c
> +++ b/drivers/platform/asus/asus-wmi.c
> @@ -5405,7 +5405,7 @@ static void asus_wmi_remove(struct platform_device *device)
>  
>  /* Platform driver - hibernate/resume callbacks *******************************/
>  
> -static int asus_hotk_thaw(struct device *device)
> +static int asus_wmi_thaw(struct device *device)
>  {
>  	struct asus_wmi *asus = dev_get_drvdata(device);
>  
> @@ -5424,7 +5424,7 @@ static int asus_hotk_thaw(struct device *device)
>  	return 0;
>  }
>  
> -static int asus_hotk_resume(struct device *device)
> +static int asus_wmi_resume(struct device *device)
>  {
>  	struct asus_wmi *asus = dev_get_drvdata(device);
>  
> @@ -5439,7 +5439,7 @@ static int asus_hotk_resume(struct device *device)
>  	return 0;
>  }
>  
> -static int asus_hotk_restore(struct device *device)
> +static int asus_wmi_restore(struct device *device)
>  {
>  	struct asus_wmi *asus = dev_get_drvdata(device);
>  	int bl;
> @@ -5486,7 +5486,7 @@ static int asus_hotk_restore(struct device *device)
>  	return 0;
>  }
>  
> -static int asus_hotk_prepare(struct device *device)
> +static int asus_wmi_prepare(struct device *device)
>  {
>  	if (use_ally_mcu_hack == ASUS_WMI_ALLY_MCU_HACK_ENABLED) {
>  		acpi_execute_simple_method(NULL, ASUS_USB0_PWR_EC0_CSEE,
> @@ -5530,10 +5530,10 @@ static void asus_s2idle_check_unregister(void) {}
>  #endif /* CONFIG_SUSPEND */
>  
>  static const struct dev_pm_ops asus_pm_ops = {
> -	.thaw = asus_hotk_thaw,
> -	.restore = asus_hotk_restore,
> -	.resume = asus_hotk_resume,
> -	.prepare = asus_hotk_prepare,
> +	.thaw = asus_wmi_thaw,
> +	.restore = asus_wmi_restore,
> +	.resume = asus_wmi_resume,
> +	.prepare = asus_wmi_prepare,
>  };
>  
>  /* Registration ***************************************************************/
>
