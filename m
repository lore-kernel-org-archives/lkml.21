Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796609773;
	b=enLBi/0rzpU8hzqudk0EZVYOmCIrfrBiM7g/tSxSjTYZ3/GmkbuWt5uuV62bhE9TapFk
	 yeCcJWo32oMTuPAF0RAdDxMB6X9RGhxSGWs9O78aehrPjRmPI5HBRyiQm5FSp3Ogmue2q
	 z8iuMfH93yjNQAJwcMrW1evTms/l8D+SNhHVTWll2Gq1aO7n+zWDzEH72to+Egh4Y2afE
	 tSUlgiwzEurqBn2Wn+8DpiqhCM19Lkrx+UjQS4AAAMwemguA0hxvCBkyvsigTYOlg+Bn5
	 uXpCtbMeqMvaQYnS5/eLgpnjcubTaJgp433YCDJZBjc4TZeQ0SCfRCHckBbm4Lj3VyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796609773;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=/w5ChCQIZpsCtGgcmn7cpPLyjiIk8yn6oXCLjV4XnbY=;
	b=P8wHHH60OTk6SFheb0ZCzQF6xC501Y4DT1bMVuYsQw/D0dPAiTG4UQ2hu3m1qata90I0
	 HbdZpFttAnrg7N6b16xpXcC3I6a0ATvPGv9QbmKQ+z0Q7VZG7yLjnVuYwkeMJrcygy5m+
	 fEOogpx/FTuOmihmawLdZque5dff3+2ysRN0X/o3reJpO0cFWwDIk5MjxW2K99S0j9cVT
	 j/qKrtt+gNXoNKhr0ZkyJ4Nl2bsWDeQUiRxCiUW+RELQoyLmfCpwywovEs5NMN6PzNH0e
	 gWFUzyh08OqAtzoNXg/ovXdyzErtmp76e2/AhWqRkQqXhjKVX/zPpYirrm17BThEE/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f13hO+1K;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEF5F606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 02:16:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEF5F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f13hO+1K
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-3869f03af6aso3486890eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 18:16:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796609772; x=1797214572; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/w5ChCQIZpsCtGgcmn7cpPLyjiIk8yn6oXCLjV4XnbY=;
        b=f13hO+1Ktwxf47kDk/XjYD0MaCFOL2BPXTXYJMON0MObiESnmrcfK71iwz79KvypOx
         Hoyb2ZbLw1TKlDxVRc5WsqdJ8guiq1elLtHhUj91dNGni/NUbW1PSCt5XxDzTYbmGgp1
         W+nFJngBzQ8Ha+oa1cvgxvEJbdoyDhijuRBcwxxyEnnEYMbt4jFUz60JnVQmkBTRblgH
         30HvmwN1JtmCQkVlEuV+ofPYq6aGIkBlTvJldRO9jiPyMWmC+gd5oCD/BCdkhIe4WsnB
         nuWuo1+p7HRSpdvjrUSkOC3wP+TXrGue+TDyL3Tmfizxf3J1E7zZc0D4zgsa22tfR7rw
         JZYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796609772; x=1797214572;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/w5ChCQIZpsCtGgcmn7cpPLyjiIk8yn6oXCLjV4XnbY=;
        b=s/Jxv+00XSVO69usPvQ1WdKkeOzPwbKswO2thOvJWt+ozx9b2MTcYRe0ZQnjUjehG3
         pSUOxT9+rbllInvSkCtxqKQbUnxV5ZW+tSWsk8hN99KHjyYP2dWa5W2/0B4xtvm1+0CZ
         967b16UVoASGIXRMlB7bD/VWq3hx0h62wbcKDJKdpqsvYsAgfit/D6G2aJx54ykozZ+C
         wl8hKLuUQCmPzVuLb4AnvzFDZmOFK9NVoXxzTBUcykndePYBjktdPnEj1kJ+JGwmsw0e
         0pw2nD4/jIk7WaMbgTSuOsiV8LiKfEo4yAvLDy39KuDYa9cdohrPRLHzF1MuYRKH6AlP
         Uq3Q==
X-Forwarded-Encrypted: i=1; AL+hErE3wp/tP6v2HfJm6KNS+fX/yIgerMsuhFtBUFWvv5c4t2fpk9jCpZ86vjGyK9Q/nv41Wa0a2Xir1VfHmGc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBwdbWVh9CVOTopNkkHTdtbvPhkqspR5eFIJ5uzqDDgCZTWe1l
	3u9oqr5SJxWBXYPkFxqTHSJbTB2v9bcZ8V8VzxO9SMmUByzXi1KkjHHo
X-Gm-Gg: AZFdTZdasfaWE9JCR8xCKtduwufVT1th41wkPFs5UGsTMBx1KtCeVJYiHCW3isSP0Ps
	6UilmB994b5lFxHDLVk5kbwGrWERGC8UscDdl/IgDwYMXdrbRvzSx6xzZZA6Qq9qulYj71dSxOu
	46o1GUeHpkU2XAJH1I44Oser7Sig7RU7EXf6XbhxhVfTrIj0bfK/Pi1pSySFYJDMaPOHbUPWzkv
	DjeRqA6Pr14kqslWjlriBYRDjGxKxfjXaVLNcSyy/kBffXXAFfFOOevNf1Z6Iony9UNgRFiBHEz
	IXkGrleBqF2fJEmivmwNbEuH/Z7JCqOTK4eqp31Qf+w9Eo9CAtf4itZRIiKkFZQjiW8+izFdOoP
	rQMIYjJNGXJrlgI7Ro5WfLmjeuRu6KjTYjc4PLcdn2GhtOg+RkVA/pBfIpgG7u9lAwPKFc9vYnM
	Gs2nq9i+BfC3qGKG/gq6kFC7e8OmPX0ajRsOwJV5KPwWVWkPth2yOonFR61Spmo/2e7ESKyFaOD
	ucoh/Qd4bdNPWiTfj4H/OuCqS9MuzmQJRpmKboM2KdJokkLWJ/FgtrNcAGWRsU8OISRNrMH6wve
	iRw2xkXr8DQKpOdvwvnJ
X-Received: by 2002:a05:7300:7c13:b0:386:9618:309c with SMTP id 5a478bee46e88-38742dc6dc8mr17086139eec.22.1796609771657;
        Sun, 06 Dec 2026 18:16:11 -0800 (PST)
Received: from localhost ([20.89.137.63])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875222ff7fsm39726752eec.25.2026.12.06.18.16.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 18:16:11 -0800 (PST)
Date: Mon, 7 Dec 2026 10:16:09 +0800
From: Mingyou Chen <qby140326@gmail.com>
To: Bozhen Peng <bozhenpeng93@gmail.com>
Cc: Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>, 
	Ilya Gladyshev <ilya.gladyshev@linux.dev>, Hans de Goede <hansg@kernel.org>, Armin Wolf <W_Armin@gmx.de>, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 1/4] platform/x86: bitland-mifs-wmi: Allow per-model
 hwmon configuration
Message-ID: <axYVq9jGc4B3MFAp@qby-laptop>
References: <1877df10-8cce-426e-942a-789de5f65f80@gmail.com>
 <69f6f76b-47b7-4414-968e-e076571ceb2e@gmail.com>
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
Content-Disposition: inline
In-Reply-To: <69f6f76b-47b7-4414-968e-e076571ceb2e@gmail.com>

On 26/12/06 02:35PM, Bozhen Peng wrote:
> My WUJIE15 PRO HPT has two fans and no CPU temperature reading.
> I moved the hwmon layout and fan labels into a per-model configuration
> so I can describe its sensors separately. Existing models keep their
> current sensor layout.
> 
> Signed-off-by: Bozhen Peng <bozhenpeng93@gmail.com>
> ---
>  drivers/platform/x86/bitland-mifs-wmi.c | 43 +++++++++++++++++++------
>  1 file changed, 34 insertions(+), 9 deletions(-)
> 
> diff --git a/drivers/platform/x86/bitland-mifs-wmi.c b/drivers/platform/x86/bitland-mifs-wmi.c
> index e0f7911faadd10c52e21cc4e19d362c2c2c0aa41..417574b39bb66119678c2eb322bc19bd0dff0878 100644
> --- a/drivers/platform/x86/bitland-mifs-wmi.c
> +++ b/drivers/platform/x86/bitland-mifs-wmi.c
> @@ -94,9 +94,18 @@ struct bitland_profile_entry {
>  	bool battery;	/* Set in place of the AC entry while on battery */
>  };
>  
> +struct bitland_hwmon_config {
> +	const struct hwmon_chip_info *chip_info;
> +	const char * const *fan_labels;
Drop the extra space after the first `*`:

	const char *const *fan_labels;
> +	size_t num_fans;
> +};
> +
> +static const struct bitland_hwmon_config default_hwmon_config;
> +
>  struct bitland_mifs_quirks {
>  	const struct bitland_profile_entry *profile_entries;
>  	size_t num_profile_entries;
> +	const struct bitland_hwmon_config *hwmon;
>  
>  	bool return_code_at_end;
>  	bool skip_ac_type_check;
> @@ -596,12 +605,18 @@ static const struct platform_profile_ops laptop_profile_ops = {
>  	.profile_set = laptop_profile_set,
>  };
>  
> -static const char *const fan_labels[] = {
> +static const char * const default_fan_labels[] = {
Drop the extra space.
>  	"CPU", /* 0 */
>  	"GPU", /* 1 */
>  	"SYS", /* 2 */
>  };
>  
> +static const struct bitland_hwmon_config *
> +bitland_hwmon_config(const struct bitland_mifs_wmi_data *data)
> +{
> +	return data->quirks->hwmon ?: &default_hwmon_config;
> +}
> +
>  static int laptop_hwmon_read(struct device *dev, enum hwmon_sensor_types type,
>  			     u32 attr, int channel, long *val)
>  {
> @@ -647,13 +662,15 @@ static int laptop_hwmon_read_string(struct device *dev,
>  				    enum hwmon_sensor_types type, u32 attr,
>  				    int channel, const char **str)
>  {
> -	if (type == hwmon_fan && attr == hwmon_fan_label) {
> -		if (channel >= 0 && channel < ARRAY_SIZE(fan_labels)) {
> -			*str = fan_labels[channel];
> -			return 0;
> -		}
> -	}
> -	return -EINVAL;
> +	struct bitland_mifs_wmi_data *data = dev_get_drvdata(dev);
> +	const struct bitland_hwmon_config *config = bitland_hwmon_config(data);
> +
> +	if (type != hwmon_fan || attr != hwmon_fan_label ||
> +	    channel < 0 || channel >= config->num_fans)
> +		return -EINVAL;
> +
> +	*str = config->fan_labels[channel];
> +	return 0;
>  }
>  
>  static const struct hwmon_channel_info *laptop_hwmon_info[] = {
> @@ -675,6 +692,12 @@ static const struct hwmon_chip_info laptop_chip_info = {
>  	.info = laptop_hwmon_info,
>  };
>  
> +static const struct bitland_hwmon_config default_hwmon_config = {
> +	.chip_info = &laptop_chip_info,
> +	.fan_labels = default_fan_labels,
> +	.num_fans = ARRAY_SIZE(default_fan_labels),
> +};
> +
>  static int laptop_kbd_led_set(struct led_classdev *led_cdev,
>  			      enum led_brightness value)
>  {
> @@ -944,6 +967,7 @@ static int bitland_notifier_callback(struct notifier_block *nb,
>  
>  static int bitland_mifs_wmi_probe(struct wmi_device *wdev, const void *context)
>  {
> +	const struct bitland_hwmon_config *hwmon;
>  	struct bitland_mifs_wmi_data *drv_data;
>  	enum bitland_wmi_device_type dev_type =
>  		(enum bitland_wmi_device_type)(unsigned long)context;
> @@ -1015,10 +1039,11 @@ static int bitland_mifs_wmi_probe(struct wmi_device *wdev, const void *context)
>  	}
>  
>  	/* Register hwmon */
> +	hwmon = bitland_hwmon_config(drv_data);
>  	drv_data->hwmon_dev = devm_hwmon_device_register_with_info(&wdev->dev,
>  								   "bitland_mifs",
>  								   drv_data,
> -								   &laptop_chip_info,
> +								   hwmon->chip_info,
>  								   NULL);
>  	if (IS_ERR(drv_data->hwmon_dev))
>  		return PTR_ERR(drv_data->hwmon_dev);
