Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796784304;
	b=jAZBoMPcxoxc3Kxe8ghytHWyvmtblfyuXQsN8osSQZs4IqSJSTRZnuGen+QfBdjEhzgN
	 QULDfyOMQV/ljTdXTYEDgJcKd9z4zDpBytyNHBUkjaG8ex+5zii5mY//cfd9Pb1Tsm40/
	 AIOi6ZTkwdlTm2zQO3PXLIbWoYrh0PjPEsMnbRMeQtcpZti7YH3T9RDvc2pFQt2Zb5JOr
	 FzTtu1oTJiwqVKGiVuTgRzAeQVVYWyXuwbSNt1ikf4cegLQwKeEj/Y0bAD3mtp2uBW9KS
	 nR2N8PbiiyD41uDwBNjF9ZDWpmFM4T2yv7W+0MA5HWSwLEpCme+327wahLnQVHJLBrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796784304;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=wVyDDWRz1+2mfPKOwOTrzJhYC81b1O6KdcRv9RklqEo=;
	b=ISX6/OYCfOwtMtztkgeUwQGMfeAq8xR5x9YblUxIcjYiQL2+MeVXxGz+5Gi6z7qRlidG
	 d+JVovwdjdj2iZtLOSR/fl9UnrOELmrDvWozv4Z/HiVdwdMC7LERiLYX4otpPAgcPNZ9y
	 UT8YMgDBKGGTRPrIwJCPiYcje44mZs7KPDDzVq2k8NNMSBw9CLUWnSDLDEDjNr9s5L5EM
	 JG+ZsymLFszivFLrKuWG2j57adMwF9lnucif2Uqr07iuVWyyantczLaLTiXQ886f3KIm7
	 5L3AzK7XxCp8w39MlvZVht+Ne959bHQfqysoJXe6/UIWTrfy2mNXpobfq0TDU/a3yeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s5m1goYM;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D59A606A335
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 02:45:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D59A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s5m1goYM
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-33fb4680717so974704eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 18:45:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796784303; x=1797389103; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wVyDDWRz1+2mfPKOwOTrzJhYC81b1O6KdcRv9RklqEo=;
        b=s5m1goYMXGjD6k2LCCgNGFwSwGrPExd9PcacO3eDJbs1SxQNzICqOqCPa6jHhoNsQY
         GhGYqDvRGrUzB1enkulZ7Z43oiHOM3Mkgw+mB/lpbh8ROtUs4ZF8AR9DSgOVjaatJD5X
         Ul1j63PtMMEf78tZnDBxYi1JTy8Cnah81hcZb+uoeeCtWschW9HIRWuGusxoe16jh4SY
         AQbD+QdARacNmyl8SqugFdIkCwbJZaF/5q0Yxk3gY2RBkN9ARGf+o9jfl8ZlWoqXgnDw
         b4cYD6DI470t3kAD3NZk5NcsYnuWemuNPy0RuM1fcJJBIelxkaa1WEqzZSwcN5/zXfNk
         4JXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796784303; x=1797389103;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wVyDDWRz1+2mfPKOwOTrzJhYC81b1O6KdcRv9RklqEo=;
        b=Y96SDRsoBjKQa0nekz+Zxl7wiMDhVW+vH2wIXnQ0UMy7E5XkqN+C95JQ/qVgj+Hdug
         yFeEUVzPvObKFSzGmT+T0MpRRolcuB8uUFRi7swmiq+a9xWdFRpD2+Kshr+uTpm7yahs
         Ir+KRBHB7RNQiZBh9FFNNuuqdh17EOLVkYlbGQThsP8OwoNXbqhvnTpDYRYwkxKN0DPY
         DwQMDkCzEpsIaXot+FsZ8Zcpu3Z6+OIRMpOL5M9XJFK0uX9psznSfqDtIMNAFg/8B/r+
         yWcwfK4nRKCgAs5AMLThW+CiHYnimcv0+gbICWx/fs+GYfc4t6wHh8vR1GgcFrxyW8QD
         BaxQ==
X-Forwarded-Encrypted: i=1; AL+hErGRvRdK8ZBWcAtTskcviAqX6T296M0G4zpJqlkbAVN1uykCVbq2H80NdSSuJW51A8qrfnN9uWoe3eJGARw=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+FPwqdcBGlBlbHjqH2LEcnKUjIiSHto+9gMif5cuNyYpsiJrP
	dJ+P8uzobWSc4HNR9eYTH0o4/cOU+8mMkQAKp5qa5Y+E+8jz2fbYgfYHQO907+t3
X-Gm-Gg: AZFdTZf4aRwzeIskD7dMoMEtVsiC8/+pyKGQZtGeTvJIFKNme6fabbgVozR12Qwg2dY
	giUYXQ6zJK/x8oQlgeArC2Q6LHPmbebxoQmZQh+W83D6zGxVz2kcnvhm7NsVeC0wc8xivj15d8N
	lF8T+YuGQBG9+OlLuwIFAsM5Oe4S46HV39OBnwLDls0xhJPhknRlLAhDbdFWvxEQFKFyIZ/T3ge
	b6lS2Le4IRedy6wABKfUiJbuI1ZTZj9jXUHkf/P4ksPasn/gBDt8J9HonYYJHMptnYCZN6p4Mgi
	Gb2G5xFE0ILrPLNmC19ejqcBFuiKyPW2WrmlI7rMFmqQiQqXddWvW4kTaH27ZaPpOjJOrfDz19A
	44cN7s6FZwvbo2jTMgcmCKeBFxgymSBn62ms1uveD4HTM3+6zcIVSNmsgL0ZnkTlk+RPN3NlM1Q
	uF8pnFq4dr+em9+jXc2P6rjoJRFc7K+L20MQXrdpUaaJ3d4ZH9xmbELZhQtw0SdpllNtPmZwpnm
	HTOnXg2pm9jBLuxGEaBtuIHsB3vCmlHu65X4KyrckYvuurS6BfPEJNDdDBY41uTIukpqpWeKztR
X-Received: by 2002:a05:693c:87c5:10b0:386:ebc5:4747 with SMTP id 5a478bee46e88-389bc3195a2mr1305164eec.11.1796784303142;
        Tue, 08 Dec 2026 18:45:03 -0800 (PST)
Received: from localhost ([2a13:edc0:18:16f::a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef97905sm2400294eec.16.2026.12.08.18.45.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 18:45:02 -0800 (PST)
Date: Wed, 9 Dec 2026 10:45:00 +0800
From: Mingyou Chen <qby140326@gmail.com>
To: Bozhen Peng <bozhenpeng93@gmail.com>
Cc: Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>, 
	Ilya Gladyshev <ilya.gladyshev@linux.dev>, Hans de Goede <hansg@kernel.org>, Armin Wolf <W_Armin@gmx.de>, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v6 2/4] platform/x86: bitland-mifs-wmi: Describe optional
 controls with feature flags
Message-ID: <axi_MRwAnuspxi8H@qby-laptop>
References: <179667650883.19611.10414382341627136950.wujie-hpt-v6-0@gmail.com>
 <179667650886.19611.4088135354660396764.wujie-hpt-v6-2@gmail.com>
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
In-Reply-To: <179667650886.19611.4088135354660396764.wujie-hpt-v6-2@gmail.com>

On 26/12/07 08:00PM, Bozhen Peng wrote:
> I need to hide the GPU mode, RGB keyboard mode and fan-boost controls
> on HPT. Use a separate feature bit for each control so models can
> expose the controls they support. I enabled all three bits for the
> existing models to keep their attributes and permissions unchanged.
> 
> Signed-off-by: Bozhen Peng <bozhenpeng93@gmail.com>
> ---
>  drivers/platform/x86/bitland-mifs-wmi.c | 41 ++++++++++++++++++++++++-
>  1 file changed, 40 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/platform/x86/bitland-mifs-wmi.c b/drivers/platform/x86/bitland-mifs-wmi.c
> index 2194eaa1268219e56c47d9fb1ffb7cc475b3ce39..50369251a8c3039b2f41fece34647b8b20d646a5 100644
> --- a/drivers/platform/x86/bitland-mifs-wmi.c
> +++ b/drivers/platform/x86/bitland-mifs-wmi.c
> @@ -102,9 +102,18 @@ struct bitland_hwmon_config {
>  
>  static const struct bitland_hwmon_config default_hwmon_config;
>  
> +#define BITLAND_FEATURE_GPU_MODE BIT(0)
> +#define BITLAND_FEATURE_RGB_MODE BIT(1)
> +#define BITLAND_FEATURE_FAN_BOOST BIT(2)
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
> @@ -121,6 +130,7 @@ static const struct bitland_profile_entry default_profile_entries[] = {
>  static const struct bitland_mifs_quirks default_quirks = {
>  	.profile_entries = default_profile_entries,
>  	.num_profile_entries = ARRAY_SIZE(default_profile_entries),
> +	.supported_features = BITLAND_DEFAULT_FEATURES,
>  };
>  
>  static const struct bitland_profile_entry tm2107_profile_entries[] = {
> @@ -132,6 +142,7 @@ static const struct bitland_profile_entry tm2107_profile_entries[] = {
>  static const struct bitland_mifs_quirks tm2107_quirks = {
>  	.profile_entries = tm2107_profile_entries,
>  	.num_profile_entries = ARRAY_SIZE(tm2107_profile_entries),
> +	.supported_features = BITLAND_DEFAULT_FEATURES,
>  	.return_code_at_end = true,
>  	.skip_ac_type_check = true,
>  };
> @@ -145,6 +156,7 @@ static const struct bitland_profile_entry tm2135_profile_entries[] = {
>  static const struct bitland_mifs_quirks tm2135_quirks = {
>  	.profile_entries = tm2135_profile_entries,
>  	.num_profile_entries = ARRAY_SIZE(tm2135_profile_entries),
> +	.supported_features = BITLAND_DEFAULT_FEATURES,
>  	.skip_ac_type_check = true,
>  };
>  
> @@ -161,6 +173,7 @@ static const struct bitland_profile_entry tm2309_profile_entries[] = {
>  static const struct bitland_mifs_quirks tm2309_quirks = {
>  	.profile_entries = tm2309_profile_entries,
>  	.num_profile_entries = ARRAY_SIZE(tm2309_profile_entries),
> +	.supported_features = BITLAND_DEFAULT_FEATURES,
>  	.skip_ac_type_check = true,
>  };
>  
> @@ -175,6 +188,7 @@ static const struct bitland_profile_entry tm2424_profile_entries[] = {
>  static const struct bitland_mifs_quirks tm2424_quirks = {
>  	.profile_entries = tm2424_profile_entries,
>  	.num_profile_entries = ARRAY_SIZE(tm2424_profile_entries),
> +	.supported_features = BITLAND_DEFAULT_FEATURES,
>  	.skip_ac_type_check = true,
>  };
>  
> @@ -876,7 +890,32 @@ static const struct attribute *const laptop_attrs[] = {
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

Looks great to me.

Reviewed-by: Mingyou Chen <qby140326@gmail.com>
