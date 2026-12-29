Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798581687;
	b=tSWTB61rNn2HEJN5/Pjkc87iJ/EqjKdpGe4S3S7Z5DJEkglHOhcRwORoPJo6eQAyiqSQ
	 sEmMVoZ8smJvI/n+mVQK67SdmjKkIreh5sdfKuYljgdEmeMEqloJOSiErpJAoHjq2cENu
	 h/L8AatEN0/2nDZGpsBjbSNoaPqj34ysT9IJkznAxWdxMTtXGrPIjveThtbXhhTkcOcS5
	 sAsWl/2tJdlvrKXRdCFWIHxAHueWyAG5+/bhooGhDuItB/2NYTI1AOmnMAOfzRBBakyhA
	 oK0wEY9K9VpyUMx/mNnkLfXaNZvuuN2TPR0CNsu2sNaIoJQDUHGrW6xM6mxDcjrXiXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798581687;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=1ORtfe9hJepIyY/ZNK9iXFHHgH1kGI763fTvs6F115o=;
	b=HI1X8LMx4y+iKcVjIBIek7mh9URkXzj5fEn6reY2EZORS/w+Ng4HRLkZrSCtwkPHQnfU
	 6NgqSkaoxXs9Gqhj0gB3jybfZa7y7vGPKwzSZULKnfsS8/MS/rMSOE3057gHr93NWJ4SE
	 kzcD+j9FvxBnOkl2Kd8bxgz+5GVrbNfLseJQg7nIQxZXO0CaC+hDcTe/qHySQaTarMcW/
	 Sb/UP5RsZhN1BLueOZpD3k5tNhj9lhMC8CnLMqKGHqpXT2EiNaWzhfgtjXG4ThEvdN2YU
	 Vh+h2dxMrXGO4X+Ncs2RqLlbawbRbfGWZyChqP8WlMWoxABvsj/kkGiGqvGE0Xu8I+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b="ggruL/JF";
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DBF6606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 22:01:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DBF6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=ggruL/JF
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c598f0c533fso934915366b.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 14:01:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798581684; x=1799186484; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1ORtfe9hJepIyY/ZNK9iXFHHgH1kGI763fTvs6F115o=;
        b=ggruL/JFcY0fUosK2adRMRqwSGQ0UtO7n5xidJGLupzNOV48XIJq/D+EB92Z/igdiA
         nW+FdnjczK586/1BDzJvufL47XYra2Y+9CzuIIWrGYMLBTniI70u2L2ZCaSl27JLLzbE
         2q89U/p6vAlBIgdDLB2BkWzLhkTM27uaGwYOFp7mGIIrlATP2nE0QsitwooRK5nsC+Ed
         l1JHJG4CgJ8xIw2oMsETl5eBlhWCmdSVYhbMF50frhtc06ppzSZGBV/PdjyHnNVy3hYA
         qOg7Ocq6Ngoq/THEVv9a19WnH8/pvdqmndyV1qjYPd0lrhZhY+eYR+7xmSMwFnokRD+h
         IDuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798581684; x=1799186484;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1ORtfe9hJepIyY/ZNK9iXFHHgH1kGI763fTvs6F115o=;
        b=Bc3JZrfGOVYZ9k3dhEoQhCPy7Gr5gepGMjgzrnxTLEUSDxBAXIijo7s+DrXbwcFEIx
         uG4X3GAUWXNhpS6jOfAqqTnJ9daMnQEo5KjhIMqcAq2GdsRoAaquQeLGU0wziMN2wCEF
         Ao6ozobVVZ7qU53qiw6vxW4v5HS7JYk9MFpwg1nISW4LQmllayJAOG8dWSTqv+EbvW8N
         GClQvnkAAVFJoLcoxGgoi5VlzL2Prj0OZ0QVS8p/0aWkwcUMKBhBYA3Rw0d/WiroxN3b
         AaDjMoyztc1GIp7SGqXz6/YEt4tLO4P7CIQnzY9QYlYK6wpr5x9ULoDZOZmxw9D4ALSC
         xWaA==
X-Forwarded-Encrypted: i=1; AL+hErGGGjqYwFV+NgTyQ7LM/X1e4vEcpa1glW/HcdXrQJ0QOso7TBE1J526h/l2HZLvF4a7ie4nqqJOeIkICpY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOLcccfODKtDKwfZAUzTTslfzB3ZgHE0D4DwZ9Z5YZWfqwDUxm
	dJNTwA6HlNl3LKGMlB8FK+2M95trMJ7rr/WV2QkzHpmJagUZdt+cYquhLyeQrOmMaWo=
X-Gm-Gg: AZFdTZf4yKkYKte3HdMPPVpP0s5rKarT1gK3Hz/fRtvcN+DMp4jvqbktckS/BSjz78r
	rG/Rn0k25DxTYICxALkR180hhobY0Cs6lZP/LdhYbyyZSqPVZ35TqqCapLTLKlH2lP07BzMBWE8
	Un3r9EUDm35KAjeXOLQygrEDqmROa6/GX2YvTC98kzbqwMEjifxsyIu2KJZsmb+SVKlZUYqU5uw
	2wirBQLcIBEyGTexciTFLbXVpSNZaSn3YS9KBUCQxCK59uq+Uskj/CPcKOHb/JK39U1XEfCzTHK
	z+ij9DgWuGqdzgTdsKW9eJ6AhBMjtx3lMopUe49SsVGE48qUrjpHvzV20ZYcoLDgTTrluAUPkZj
	T03bJANF0v1D3gXZIQsRFt4ECOIb6h740XzxmTIl2Cb8cXOLRSUV9CtAlFGfMcy0etp+nKouNNm
	5ZzcydrshC6AnRX6aV91+Vwwb/b/NmoddNpHZxm5JN0y78QZbdMzwVr3Lk/ynFX0oJ5e1LLgwXR
	aAYWF7aTqIlpLfiK0bR01dtmUNvXsoj4URyd1bqu+7ZaM+X11PTlMQmYWJIeaVVq7t92LJyCLrH
	koai0n5UV2zWPGDJpU8XG1hDoP9F6K+EbbnOko4lZOI=
X-Received: by 2002:a17:907:940a:b0:c55:8c17:3781 with SMTP id a640c23a62f3a-c59ea5fbe80mr1396538366b.2.1798581684398;
        Tue, 29 Dec 2026 14:01:24 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623c3casm23226054b3a.16.2026.12.29.14.01.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 14:01:22 -0800 (PST)
Message-ID: <15dbb408-8304-4791-9a5c-5c323bc88b32@suse.com>
Date: Wed, 30 Dec 2026 08:31:13 +1030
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
Subject: Re: [PATCH] btrfs: accept a list of rescue options again
To: Yifan Feng <evanfengff@gmail.com>, David Sterba <dsterba@suse.com>,
 Chris Mason <mason@kernel.org>
Cc: Josef Bacik <josef@toxicpanda.com>, Christian Brauner
 <brauner@kernel.org>, Johannes Thumshirn <johannes.thumshirn@wdc.com>,
 linux-btrfs@vger.kernel.org, linux-kernel@vger.kernel.org,
 Yifan Feng <yifan.feng@bytedance.com>
References: <20261229215216.53298-1-evanfengff@gmail.com>
Content-Language: en-US
From: Qu Wenruo <wqu@suse.com>
Autocrypt: addr=wqu@suse.com; keydata=
 xsBNBFnVga8BCACyhFP3ExcTIuB73jDIBA/vSoYcTyysFQzPvez64TUSCv1SgXEByR7fju3o
 8RfaWuHCnkkea5luuTZMqfgTXrun2dqNVYDNOV6RIVrc4YuG20yhC1epnV55fJCThqij0MRL
 1NxPKXIlEdHvN0Kov3CtWA+R1iNN0RCeVun7rmOrrjBK573aWC5sgP7YsBOLK79H3tmUtz6b
 9Imuj0ZyEsa76Xg9PX9Hn2myKj1hfWGS+5og9Va4hrwQC8ipjXik6NKR5GDV+hOZkktU81G5
 gkQtGB9jOAYRs86QG/b7PtIlbd3+pppT0gaS+wvwMs8cuNG+Pu6KO1oC4jgdseFLu7NpABEB
 AAHNGFF1IFdlbnJ1byA8d3F1QHN1c2UuY29tPsLAlAQTAQgAPgIbAwULCQgHAgYVCAkKCwIE
 FgIDAQIeAQIXgBYhBC3fcuWlpVuonapC4cI9kfOhJf6oBQJq3ujyBQkUpLw5AAoJEMI9kfOh
 Jf6o8OIH/0mqW+TQM4m2x3hCsnK+oB4yJH1qnGvIhFF/Lhs48wI02sGh6/4aA0hkCDfd9LHQ
 +ci4FUepZ9y4VS01+oIExbg/8ytzGYTzLtb44jK2GBOBVSJkMiha6jp22XFt7WUkT/tvbreu
 WWdGsaJIRQaZChy7xsMI8lqQ2WdmluZJ4LT0wD3l/l6QU1ZseMGySebdY9sVOQEOJNV7Qj92
 /KOAFNmeZshV/qDI8Iw1RTs6TvLqCcqmlZLCmJkYSVhT1RonWRren8xIRcFEgMe004IDnt7V
 qdQhk/nhTS9x9MBAhMRl0TTE1VKDLvVALsud3iZLrmmtYvwPApzGJk052f0m28vOwE0EWdWB
 rwEIAKpT62HgSzL9zwGe+WIUCMB+nOEjXAfvoUPUwk+YCEDcOdfkkM5FyBoJs8TCEuPXGXBO
 Cl5P5B8OYYnkHkGWutAVlUTV8KESOIm/KJIA7jJA+Ss9VhMjtePfgWexw+P8itFRSRrrwyUf
 E+0WcAevblUi45LjWWZgpg3A80tHP0iToOZ5MbdYk7YFBE29cDSleskfV80ZKxFv6koQocq0
 vXzTfHvXNDELAuH7Ms/WJcdUzmPyBf3Oq6mKBBH8J6XZc9LjjNZwNbyvsHSrV5bgmu/THX2n
 g/3be+iqf6OggCiy3I1NSMJ5KtR0q2H2Nx2Vqb1fYPOID8McMV9Ll6rh8S8AEQEAAcLAfAQY
 AQgAJgIbDBYhBC3fcuWlpVuonapC4cI9kfOhJf6oBQJq3ukKBQkUzDspAAoJEMI9kfOhJf6o
 SNsH/1ysUWOKmzY0rGS3ZdS61QgqMGhSWD/EJ4UiPw+xO4l4+GtX0fOAqxqsmBKqje3vyhBa
 Z5o/1Y+gNiN+E6RBcSz4b1TAd78sQ2bvT5DWOvBjeeVxHdiuQMIn4S8xk5ZpySBw5ifjoiuL
 0M33UVtJOzM8yfAeL+d/Rp4leJw72SutjkLyZTG/gJIp4pJGD/kFHn24OLL0IxEcO0gOekNZ
 os5e1R6jAJ2ILk7+MDnvU8wXHcCiVzuDhJLI1tih1uUIE50muHQJWbYuVBbdJeu8WlIDDssx
 UOCxLylNG3gDXV5MhLubPTOpp9OiFc/XC37nvkgEcrlmlOFBv4/NJCbECpo=
In-Reply-To: <20261229215216.53298-1-evanfengff@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/30 08:22, Yifan Feng 写道:
> From: Yifan Feng <yifan.feng@bytedance.com>
> 
> The rescue options were added as a colon separated list, but a value
> with more than one name has been refused since the switch to the new
> mount API:
> 
>    # mount -o ro,rescue=nologreplay:ignorebadroots /dev/vda /mnt
>    mount: /mnt: wrong fs type, bad option, bad superblock on /dev/vda, ...
>    # dmesg | tail -1
>    btrfs: Bad value for 'rescue'
> 
> fsparam_enum() matches the whole value against the table of single
> option names.
> 
> btrfs_show_options() still prints the list, so a mount with several
> rescue options cannot be remounted either, because mount(8) passes
> every printed option back:
> 
>    # mount -o ro,rescue=nologreplay,rescue=ignorebadroots /dev/vda /mnt
>    # grep -o 'rescue=[^,]*' /proc/mounts
>    rescue=nologreplay:ignorebadroots
>    # mount -o remount,ro /mnt
>    mount: /mnt: mount point not mounted or bad option.
> 
> rescue=all prints six names, so the same happens to every mount made
> with it.
> 
> Take the value as a string and look up each name of the list, as the
> option did before the conversion.  Set the options only when every
> name is known, so that a refused value changes nothing.
> 
> Fixes: ad21f15b0f79 ("btrfs: switch to the new mount API")
> Signed-off-by: Yifan Feng <yifan.feng@bytedance.com>
> ---
> Tested in QEMU on x86-64 and arm64 with util-linux mount(8): the lists
> mount, the remounts work, and a refused list leaves the options as they
> were. Found and written with the help of an AI coding assistant.
> 
>   fs/btrfs/super.c | 99 ++++++++++++++++++++++++++++--------------------
>   1 file changed, 57 insertions(+), 42 deletions(-)
> 
> diff --git a/fs/btrfs/super.c b/fs/btrfs/super.c
> index b424cc836bd4..40736fb64e8f 100644
> --- a/fs/btrfs/super.c
> +++ b/fs/btrfs/super.c
> @@ -256,7 +256,7 @@ static const struct fs_parameter_spec btrfs_fs_parameters[] = {
>   	fsparam_flag("user_subvol_rm_allowed", Opt_user_subvol_rm_allowed),
>   
>   	/* Rescue options. */
> -	fsparam_enum("rescue", Opt_rescue, btrfs_parameter_rescue),
> +	fsparam_string("rescue", Opt_rescue),
>   	/* For compatibility only, alias for "rescue=nologreplay". */
>   	fsparam_flag("norecovery", Opt_norecovery),
>   
> @@ -590,49 +590,64 @@ static int btrfs_parse_param(struct fs_context *fc, struct fs_parameter *param)
>   		if (ctx->commit_interval == 0)
>   			ctx->commit_interval = BTRFS_DEFAULT_COMMIT_INTERVAL;
>   		break;
> -	case Opt_rescue:
> -		switch (result.uint_32) {
> -		case Opt_rescue_usebackuproot:
> -			btrfs_set_opt(ctx->mount_opt, USEBACKUPROOT);
> -			ctx->use_backup_slot = 1;
> -			break;
> -		case Opt_rescue_usebackup_slot_0:
> -		case Opt_rescue_usebackup_slot_1:
> -		case Opt_rescue_usebackup_slot_2:
> -		case Opt_rescue_usebackup_slot_3:
> -			btrfs_set_opt(ctx->mount_opt, USEBACKUPROOT);
> -			ctx->use_backup_slot = result.uint_32 - Opt_rescue_usebackup_slot_0;
> -			break;
> -		case Opt_rescue_nologreplay:
> -			btrfs_set_opt(ctx->mount_opt, NOLOGREPLAY);
> -			break;
> -		case Opt_rescue_ignorebadroots:
> -			btrfs_set_opt(ctx->mount_opt, IGNOREBADROOTS);
> -			break;
> -		case Opt_rescue_ignoredatacsums:
> -			btrfs_set_opt(ctx->mount_opt, IGNOREDATACSUMS);
> -			break;
> -		case Opt_rescue_ignoremetacsums:
> -			btrfs_set_opt(ctx->mount_opt, IGNOREMETACSUMS);
> -			break;
> -		case Opt_rescue_ignoresuperflags:
> -			btrfs_set_opt(ctx->mount_opt, IGNORESUPERFLAGS);
> -			break;
> -		case Opt_rescue_parameter_all:
> -			btrfs_set_opt(ctx->mount_opt, IGNOREDATACSUMS);
> -			btrfs_set_opt(ctx->mount_opt, IGNOREMETACSUMS);
> -			btrfs_set_opt(ctx->mount_opt, IGNORESUPERFLAGS);
> -			btrfs_set_opt(ctx->mount_opt, IGNOREBADROOTS);
> -			btrfs_set_opt(ctx->mount_opt, NOLOGREPLAY);
> -			btrfs_set_opt(ctx->mount_opt, USEBACKUPROOT);
> -			ctx->use_backup_slot = 1;
> -			break;
> -		default:
> -			btrfs_info(NULL, "unrecognized rescue option '%s'",
> -				   param->key);
> -			return -EINVAL;
> +	case Opt_rescue: {
> +		unsigned long long rescue = 0;
> +		int slot = ctx->use_backup_slot;
> +		char *opts = param->string;
> +		char *p;
> +
> +		while ((p = strsep(&opts, ":")) != NULL) {
> +			int token;
> +
> +			if (!*p)
> +				continue;
> +			token = lookup_constant(btrfs_parameter_rescue, p, -1);
> +			switch (token) {
> +			case Opt_rescue_usebackuproot:
> +				btrfs_set_opt(rescue, USEBACKUPROOT);
> +				slot = 1;
> +				break;
> +			case Opt_rescue_usebackup_slot_0:
> +			case Opt_rescue_usebackup_slot_1:
> +			case Opt_rescue_usebackup_slot_2:
> +			case Opt_rescue_usebackup_slot_3:
> +				btrfs_set_opt(rescue, USEBACKUPROOT);
> +				slot = token - Opt_rescue_usebackup_slot_0;
> +				break;
> +			case Opt_rescue_nologreplay:
> +				btrfs_set_opt(rescue, NOLOGREPLAY);
> +				break;
> +			case Opt_rescue_ignorebadroots:
> +				btrfs_set_opt(rescue, IGNOREBADROOTS);
> +				break;
> +			case Opt_rescue_ignoredatacsums:
> +				btrfs_set_opt(rescue, IGNOREDATACSUMS);
> +				break;
> +			case Opt_rescue_ignoremetacsums:
> +				btrfs_set_opt(rescue, IGNOREMETACSUMS);
> +				break;
> +			case Opt_rescue_ignoresuperflags:
> +				btrfs_set_opt(rescue, IGNORESUPERFLAGS);
> +				break;
> +			case Opt_rescue_parameter_all:
> +				btrfs_set_opt(rescue, IGNOREDATACSUMS);
> +				btrfs_set_opt(rescue, IGNOREMETACSUMS);
> +				btrfs_set_opt(rescue, IGNORESUPERFLAGS);
> +				btrfs_set_opt(rescue, IGNOREBADROOTS);
> +				btrfs_set_opt(rescue, NOLOGREPLAY);
> +				btrfs_set_opt(rescue, USEBACKUPROOT);
> +				slot = 1;
> +				break;
> +			default:
> +				btrfs_info(NULL, "unrecognized rescue option '%s'",
> +					   p);
> +				return -EINVAL;
> +			}
>   		}
> +		ctx->mount_opt |= rescue;
> +		ctx->use_backup_slot = slot;

Why we need the temporary local variables @rescue and @slot?

IIRC we can just change ctx->mount_opt and ctx->use_backup_slot directly.

Other than that, the fix looks good to me.

Thanks,
Qu

>   		break;
> +	}
>   #ifdef CONFIG_BTRFS_DEBUG
>   	case Opt_fragment:
>   		switch (result.uint_32) {
> 
> base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24

