Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796609412;
	b=PvfVTh5HKIRrzUjt6howrV2F4gBRyECOdSoEiL4BSFajMiIQYYqODQRBqjhE8kZ6+CJz
	 ucO58drmIvEJ3jlrZYWfljaVZqTzUhKbqNlOU2B/52Alk7nChBYBCGM7hCSAZ8xALQcs4
	 76PKynx5V5ALz3uRWAtHqWMzPX+gmTIdq2Dt6tePgT/v5QS3SpG99rzQMvUp/G2EpR4WQ
	 WoKxeCuv4UXHnfONdzLFYKHWs0/k9qqToG62zP7T4uNRtOv0atocC2hpr8DwxI9qyGzaZ
	 KHqOx+y+NzSlDmJf8qpSL9IF7I6teWDlpR8UK5joU37CFJfIVY6sZZpA/ZQDewsbX8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796609412;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=73fasVNBZ/sNlPtfnSx70PDGa1X/Pj1cCU8ZlgfwUSo=;
	b=gqDS6JCBlyrOMBV7Fn+LCUFUJOytGTXuo7hPzoqmX+k+k1YAGTZkrSnDDVASqUQrsa5o
	 MuxRpg9nN3yBiuuOfgq4zmkWj2KLoHvswgSHh6lxvYTdJwUAkvNYhTqxqLV3HugD95zoI
	 IEjCIFS7wOEPQui3pTQWT2KAYaSkYhMg5FMYjyBfDnieKGe+RodKlB/puUCmRxS93fvMU
	 V8WnyMUfIr/h2c76yDNF9Fzv0nRr2rMDrjOYJLC4JB9684XEt2fTrfSgVZU7dbEOp8afJ
	 UWSFmQ5AOYaAaArB/JHnOYtjCAqunXZP8924dlrIeqXyg5RN+1kOJSBFtBBEzoz4Kwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LifScKIU;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3403606A335
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 02:10:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3403606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LifScKIU
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f0458cc9easo28039685ad.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 18:10:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796609411; x=1797214211; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=73fasVNBZ/sNlPtfnSx70PDGa1X/Pj1cCU8ZlgfwUSo=;
        b=LifScKIU9xmvjbHLhsW7M9t0l5qbPKXV9mS7qGaYS5L7R8ZYHCRHz/9k1+Q4BL5cej
         URgfPB20gwdzz/2lI2aD7VEJ4mOw7VeSwXykdHOkVW+uXSws1yIFs67TGLQlo5XC1tZ5
         goNLoT27DU6MlWWTJt1ydGOi7/Lm9RSD0pY+Vq/5NPmzfx+925ZxgNlH+QskPsNarj/w
         j/QJz+UEKzS/yU85k7ifHFnFcFyluUJ7QtBKtLzj5JINylKKVSioPt4/iwUZU9tiMhZB
         he8BCc0NAcZmeP1zy5RDqoxAZXjVx2BPVMvih7fSteFl6aFOzmBQqz/AW4KPu7YJfPo3
         oL7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796609411; x=1797214211;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=73fasVNBZ/sNlPtfnSx70PDGa1X/Pj1cCU8ZlgfwUSo=;
        b=wWpdTx8Loa/u/1JasapBHmGGDSFD5/aWvGzj8YWyicAlZc/lc1Jfu3T71YToNpEPWR
         93WT7OiuilWfCJ8ZSGJ1O2DHmDDVntJ7LeJxmSRIiRQycFLiE3F6xd/YwTLIiXYlYyDj
         qoV8YJqFDIb+TqlMXoFinr3xzzywX+OcWjrvLlPVswxx8DH0J+TavA+X4K9IZf2/U2d5
         MCfaFw0B7/o02tJ4nZE0hCzdrA6zqaGItIRoljwHR0WJ0Yk/mL3L0OSStIyguSqlxBfq
         BfUZsw5miaQ254Zl3gKxHp90Kl7FI+k29S/WJ8znb17JrPd4crwY7mQfa1oOsQzFWYZi
         YsqA==
X-Forwarded-Encrypted: i=1; AL+hErFBR/m/PcYxBEtJ6AmglBMi71iF/73VFH9/BjwBQUAXJqf90qoPinOC34Mo/9HmTzSufSdHHhstOSZTtqs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9PO6RTW9UwkOqEKnx2dqBiWGBUw7E+abO4HCDtsDipd3jUDrNM
	oyc3r4mxrE7ohLDdZaP0kRggfKqypsIrXt+W4rKpSLWjF7mX2/NOWsrk
X-Gm-Gg: AZFdTZcj9Wezky2Mnipc1tlZYBqx3QtiGpZFDHA13HwErOHzf8YfaEZMtWDF9FWEmnw
	OdMln0NOIw9lwHA34q1mQTKUjIGHrpDWkpAlB+FHOzzXcumMfuT0cKfe7Lx+HnCccF9XoRcoZLV
	X6Ps3vn4LluddRG7Ysxwjw+6vDupnxE3zMQXEl9sI9EQ90L+LDn4DO+4Pv6dC6BMJlS7yB91TEp
	P4PFHNJubFjJTpvQ7nzh0MEbynVPGfsBqw+ZMKnTJECi06vRzGH4iHELP2wOoeWhjx2ShBtMNI0
	m6vvSf7eWyGVBdNRldICdTschOo1HOXT9+2eGGV1Jpo1efei7kGrqeug5ena+L0K0gKqoc1sH7+
	nZi0WMsC7MS7zOCa1fksUsKf1y+j/dX1tF+F1hRMzpXGOi4LijVynsLFY0uBOHzRLwXwT9ewxHq
	g/8oaWNpBWf0JDKVUBbvbRW7mglTotXvrEseDaQB1Xz269gvOdbluVa1fcc1HKTF2e8a+HitwBo
	YsTDKLqJ0/ckqmgBseft3W4UWTpc3mkV3LvWBJlcv0gqt1kKF9QY2ttzWQ5hOa77cHQc0TIiMng
	PYX4XpinxorannsZ3E8=
X-Received: by 2002:a17:903:37cf:b0:2ed:c9bf:9570 with SMTP id d9443c01a7336-2f1ba174bf7mr88949285ad.26.1796609411217;
        Sun, 06 Dec 2026 18:10:11 -0800 (PST)
Received: from localhost ([20.89.137.63])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791d29dsm40167935ad.37.2026.12.06.18.10.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 18:10:10 -0800 (PST)
Date: Mon, 7 Dec 2026 10:10:07 +0800
From: Mingyou Chen <qby140326@gmail.com>
To: Bozhen Peng <bozhenpeng93@gmail.com>
Cc: Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>, 
	Ilya Gladyshev <ilya.gladyshev@linux.dev>, Hans de Goede <hansg@kernel.org>, Armin Wolf <W_Armin@gmx.de>, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 2/4] platform/x86: bitland-mifs-wmi: Describe optional
 controls with feature flags
Message-ID: <axYVFqVj-hVQenTQ@qby-laptop>
References: <1877df10-8cce-426e-942a-789de5f65f80@gmail.com>
 <21917de9-b641-43ba-aa49-5bb0e66d0792@gmail.com>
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
In-Reply-To: <21917de9-b641-43ba-aa49-5bb0e66d0792@gmail.com>

On 26/12/06 02:35PM, Bozhen Peng wrote:
> I need to hide the GPU mode, RGB keyboard mode and fan-boost controls
> on HPT. Use a separate feature bit for each control so models can
> expose the controls they support. I enabled all three bits for the
> existing models to keep their attributes and permissions unchanged.
> 
> Signed-off-by: Bozhen Peng <bozhenpeng93@gmail.com>
> ---
>  drivers/platform/x86/bitland-mifs-wmi.c | 43 ++++++++++++++++++++++++-
>  1 file changed, 42 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/platform/x86/bitland-mifs-wmi.c b/drivers/platform/x86/bitland-mifs-wmi.c
> index 417574b39bb66119678c2eb322bc19bd0dff0878..a0665b6b224725f9400b7c2847f33dcf564b78da 100644
> --- a/drivers/platform/x86/bitland-mifs-wmi.c
> +++ b/drivers/platform/x86/bitland-mifs-wmi.c
> @@ -102,9 +102,20 @@ struct bitland_hwmon_config {
>  
>  static const struct bitland_hwmon_config default_hwmon_config;
>  
> +enum bitland_feature {
> +	BITLAND_FEATURE_GPU_MODE = BIT(0),
> +	BITLAND_FEATURE_RGB_MODE = BIT(1),
> +	BITLAND_FEATURE_FAN_BOOST = BIT(2),
> +};
Please define with macro instead:

#define BITLAND_FEATURE_GPU_MODE  BIT(0)
#define BITLAND_FEATURE_RGB_MODE  BIT(1)
#define BITLAND_FEATURE_FAN_BOOST BIT(2)
> +
> +#define BITLAND_DEFAULT_FEATURES (BITLAND_FEATURE_GPU_MODE | \
> +				  BITLAND_FEATURE_RGB_MODE | \
> +				  BITLAND_FEATURE_FAN_BOOST)
> +
>  struct bitland_mifs_quirks {
>  	const struct bitland_profile_entry *profile_entries;
>  	size_t num_profile_entries;
> +	u32 supported_features;
>  	const struct bitland_hwmon_config *hwmon;
>  
>  	bool return_code_at_end;
> @@ -121,6 +132,7 @@ static const struct bitland_profile_entry default_profile_entries[] = {
>  static const struct bitland_mifs_quirks default_quirks = {
>  	.profile_entries = default_profile_entries,
>  	.num_profile_entries = ARRAY_SIZE(default_profile_entries),
> +	.supported_features = BITLAND_DEFAULT_FEATURES,
>  };
>  
>  static const struct bitland_profile_entry tm2107_profile_entries[] = {
> @@ -132,6 +144,7 @@ static const struct bitland_profile_entry tm2107_profile_entries[] = {
>  static const struct bitland_mifs_quirks tm2107_quirks = {
>  	.profile_entries = tm2107_profile_entries,
>  	.num_profile_entries = ARRAY_SIZE(tm2107_profile_entries),
> +	.supported_features = BITLAND_DEFAULT_FEATURES,
>  	.return_code_at_end = true,
>  	.skip_ac_type_check = true,
>  };
> @@ -145,6 +158,7 @@ static const struct bitland_profile_entry tm2135_profile_entries[] = {
>  static const struct bitland_mifs_quirks tm2135_quirks = {
>  	.profile_entries = tm2135_profile_entries,
>  	.num_profile_entries = ARRAY_SIZE(tm2135_profile_entries),
> +	.supported_features = BITLAND_DEFAULT_FEATURES,
>  	.skip_ac_type_check = true,
>  };
>  
> @@ -161,6 +175,7 @@ static const struct bitland_profile_entry tm2309_profile_entries[] = {
>  static const struct bitland_mifs_quirks tm2309_quirks = {
>  	.profile_entries = tm2309_profile_entries,
>  	.num_profile_entries = ARRAY_SIZE(tm2309_profile_entries),
> +	.supported_features = BITLAND_DEFAULT_FEATURES,
>  	.skip_ac_type_check = true,
>  };
>  
> @@ -175,6 +190,7 @@ static const struct bitland_profile_entry tm2424_profile_entries[] = {
>  static const struct bitland_mifs_quirks tm2424_quirks = {
>  	.profile_entries = tm2424_profile_entries,
>  	.num_profile_entries = ARRAY_SIZE(tm2424_profile_entries),
> +	.supported_features = BITLAND_DEFAULT_FEATURES,
>  	.skip_ac_type_check = true,
>  };
>  
> @@ -876,7 +892,32 @@ static const struct attribute *const laptop_attrs[] = {
>  	&dev_attr_fan_boost.attr,
>  	NULL,
>  };
> -ATTRIBUTE_GROUPS(laptop);
> +
> +static umode_t laptop_attr_is_visible(struct kobject *kobj,
> +				      const struct attribute *attr, int n)
> +{
> +	struct bitland_mifs_wmi_data *data = dev_get_drvdata(kobj_to_dev(kobj));
> +	u32 features = data->quirks->supported_features;
> +
> +	if (attr == &dev_attr_gpu_mode.attr && !(features & BITLAND_FEATURE_GPU_MODE))
> +		return 0;
> +	if (attr == &dev_attr_kb_mode.attr && !(features & BITLAND_FEATURE_RGB_MODE))
> +		return 0;
> +	if (attr == &dev_attr_fan_boost.attr && !(features & BITLAND_FEATURE_FAN_BOOST))
> +		return 0;
> +
> +	return attr->mode;
> +}
> +
> +static const struct attribute_group laptop_group = {
> +	.attrs_const = laptop_attrs,
> +	.is_visible_const = laptop_attr_is_visible,
> +};
> +
> +static const struct attribute_group *laptop_groups[] = {
> +	&laptop_group,
> +	NULL
> +};
>  
>  static const struct key_entry bitland_mifs_wmi_keymap[] = {
>  	{ KE_KEY, BI_HOTKEY_CODE(WMI_EVENT_OPEN_APP, 1, 0), { KEY_PROG1 } },
