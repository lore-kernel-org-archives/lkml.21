Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798604897;
	b=n/ooBIzXdITT3aNL4iTOM4R9EgNaE/juo/IqsO56v85efIK0vhORbtQb6JQc4xhHMd1Z
	 wQ2wivENiqOwN4evEYJM5XJutcUIi52EIkwxIbzIVEPiYS2jX7LeHa0C5YM30hi2WoLVm
	 JGHgUUjpLlfeiDYNbZvitxBY6Bc9o8zXWYLoDTXU7zYZ0xRAB55laDg2zqcIRQ4EVxaRo
	 afzdfnYDGZVLDvzqLyWek5TD6mMc1qFCv1G2llSrADMKDpnZXZC297NojSVsbKzpEhPD1
	 nTLvm00Bi+Jl4aIVEAq5sAx/Kal2wEQSF7SUOI40XCI4N6y6+gqnRLj7/xApZotv3Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798604897;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=i3ZFeQZ290gubUnEmrr1f5avPQqkD9Z3Bj4dM09xjCc=;
	b=xXwytcyOLuXssPtHaeYPOQ+bo1YfzNGfY8dSKsISW1C+A8EMqdSARXcaYmUBrGzBChr0
	 KAGcHdkrnYWKm/6m5kerOXZSTyUqJkV4QqC9WJinJ7z/msW/ex1n/3TOu6TXtPVs4dz/n
	 +KA9BrBxmH30zTnXEy+3adR6XnCi0UadiuO/GH7QNwDRV8nSj7y0w3IJyjB/TcXq2ayos
	 TASopy76UdQAdf7ltR5liyul6LURUW4JSnodDj9H901dCOU++31vFiJo72W1t+p7v6JEa
	 3aqPlPJqxgH52Nm/ASBwDPKBEqMLU4qbskPkUpi69UeoV+nSXNOt7+Yzb8hEGx7eSfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=ET4K45oA;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26028606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 04:28:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26028606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=ET4K45oA
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso48553825e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 20:28:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798604894; x=1799209694; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i3ZFeQZ290gubUnEmrr1f5avPQqkD9Z3Bj4dM09xjCc=;
        b=ET4K45oAmaE1Jv04zAM/1rWA6cQWTe7O8kiby5K//BDQEaDH2VGLkHLHOvfYcxzlLb
         G8CSzRCyOM2Gn8PXDheFKqFVLKijs+/g9GTZ8I68SEd8Zkgf2QjqYKD1r2ung4A/K1S4
         iJptAEX/YvAY2fosl0A9ptX8Mw5aJ4XeAcBD2IHUDJesCdRERyjT88lKWZCbxSZ5NlKh
         WkAAR9KrsjvBvONecFKWp3xSnNfcnyGoI8jfO5pmL3f31j3TZibNZK2Y5+QgJ616fjzt
         zrSH3LxpB4jzHRhZgZhOhagBB1Yf/TUgC78LldD5NIbMPult6KXmkmBTRtfZ9ELnzjQo
         YSpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798604894; x=1799209694;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i3ZFeQZ290gubUnEmrr1f5avPQqkD9Z3Bj4dM09xjCc=;
        b=xaIJP0brMBKqo0Hf2QOu5p2KpW/ITwZdT8RypipoOgpmnkBULdyhxBhzLpwV6kSqjk
         PLDBR/I5LpA3k8hOImAXgtc5dtUY/29aNs1Pa4satbgX+x70C9k08bYJsq7xbte51BGE
         nSiapZ1jMk4dejT9Q6vXdyYrq6/4vpaLcisycUKRxOP8NfhdJ8CMc6Vv33MKKrUtW77q
         L7Smq33m5Ty7kz21f/1QGV3c2NC91Z6QCFdzdmJpFplYCv9pHmfFgyKO9dzHbC8jiatc
         +AU9TsNvzn8MDKaRWR2O0VdUZD8HxVWd+bGlz1H3OanqdrqunhOOPwiPUOK34YOvFuww
         khgQ==
X-Forwarded-Encrypted: i=1; AL+hErEExZHckqwrs/YEpsgtlBEzZcw/btsXmdzDmk2Ettc+gEw13is0o2nByifNk/ab1PCPPFnsHXPiTnCX69c=@vger.kernel.org
X-Gm-Message-State: AB4q+uEIkMfaVRrQzy+RjfRQgg3n7pFqs3L89Gva+jtG+I4E8cfviaxH
	fUIhIXXYk85luHR2PDTr+RiooF4HD3tNWmjFIYotfkQ8C0Ckjyr2nLFWSVZDWoxvs3c=
X-Gm-Gg: AZFdTZdDAg14Lahl+kscQWggykQ3SGGtrwrmGJt3qKa7CLiCeoeTvspSwAEB1tkXckk
	6E4YJDMzRIMh53/400h3bK9KVVOYhsz1b8D+pspR3LYbJSMTTwUMNO3eymFiM7Ae3cEWwgJGj9S
	Htiv0CtyX+6NDi8PLkp/VVFMqux2Ojm1bQGGFlO0FPZ1aHwsAOBOv97k98bhVfa59vLz/2ZC0sV
	UVDMPRu2tAxigiHyP7eGNqpB3btQ3f8leXOq/twnNZjFVxyeWeu1RgRIImVgvr9qYqvaS0//HMV
	oHQyusWteI4AJPBOErSVd0La6DXSlf4RsubP8NTePycV/yuPvcR94rdN3BvblJCMVCjRvadGOS1
	/8df2OKTLd49AN/YT/Kyx9arctOVIjAvGNwqSzxAf5SRHqKFAqEHhmDG6PjzRk6NcZLZrXx6JY1
	oZhUapcDKTV/cu3GqhTcpTVQZ66lY1ZMkyyYdaTIFxc+xpFIC4AjvMVRTUeMDEyNOXuj0A9mX2a
	DcMIlCN8Zdd9HfBRUX7SOOqr06KM+NucH5q3ErvriYadhTlIyDHAcaVPzrh0qYsLZ4KHJ7iX6sk
	be5kY76jWWvV/cyX5JU9N7SQJQ67mmzElOSWIOgkZg4=
X-Received: by 2002:a05:600c:e546:b0:4bd:84dc:6b53 with SMTP id 5b1f17b1804b1-4bdcf8b7745mr283840155e9.10.1798604894463;
        Tue, 29 Dec 2026 20:28:14 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm68516276eec.28.2026.12.29.20.28.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 20:28:13 -0800 (PST)
Message-ID: <f93e767a-ae01-458f-8c16-79cc66f1c6bf@suse.com>
Date: Wed, 30 Dec 2026 14:58:07 +1030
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
Subject: Re: [PATCH v2] btrfs: accept a list of rescue options again
To: Yifan Feng <evanfengff@gmail.com>, David Sterba <dsterba@suse.com>,
 Chris Mason <mason@kernel.org>
Cc: Josef Bacik <josef@toxicpanda.com>, Christian Brauner
 <brauner@kernel.org>, Johannes Thumshirn <johannes.thumshirn@wdc.com>,
 linux-btrfs@vger.kernel.org, linux-kernel@vger.kernel.org,
 Yifan Feng <yifan.feng@bytedance.com>
References: <20261230041623.8100-1-evanfengff@gmail.com>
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
In-Reply-To: <20261230041623.8100-1-evanfengff@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/30 14:46, Yifan Feng 写道:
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
> option did before the conversion.
> 
> Fixes: ad21f15b0f79 ("btrfs: switch to the new mount API")
> Signed-off-by: Yifan Feng <yifan.feng@bytedance.com>

Reviewed-by: Qu Wenruo <wqu@suse.com>

Although sashiko has a low level complain about handling of "rescue=:", 
I think allowing the empty rescue string is fine.

Will push to for-next soon.

Thanks,
Qu
> ---
> v2: set the options directly in ctx; the two local variables of v1 are
>      gone (Qu Wenruo). A caller of fsconfig() that ignores the error of a
>      refused list keeps the names in front of the unknown one, as
>      discussed under v1.
> v1: https://lore.kernel.org/r/20261229215216.53298-1-evanfengff@gmail.com
> 
> Tested in QEMU on x86-64 and arm64 with util-linux mount(8): the lists
> mount and the remounts work. Found and written with the help of an AI
> coding assistant.
> 
>   fs/btrfs/super.c | 95 +++++++++++++++++++++++++++---------------------
>   1 file changed, 53 insertions(+), 42 deletions(-)
> 
> diff --git a/fs/btrfs/super.c b/fs/btrfs/super.c
> index b424cc836bd4..3bbb42ee76b3 100644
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
> @@ -590,49 +590,60 @@ static int btrfs_parse_param(struct fs_context *fc, struct fs_parameter *param)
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
> +				btrfs_set_opt(ctx->mount_opt, USEBACKUPROOT);
> +				ctx->use_backup_slot = 1;
> +				break;
> +			case Opt_rescue_usebackup_slot_0:
> +			case Opt_rescue_usebackup_slot_1:
> +			case Opt_rescue_usebackup_slot_2:
> +			case Opt_rescue_usebackup_slot_3:
> +				btrfs_set_opt(ctx->mount_opt, USEBACKUPROOT);
> +				ctx->use_backup_slot = token - Opt_rescue_usebackup_slot_0;
> +				break;
> +			case Opt_rescue_nologreplay:
> +				btrfs_set_opt(ctx->mount_opt, NOLOGREPLAY);
> +				break;
> +			case Opt_rescue_ignorebadroots:
> +				btrfs_set_opt(ctx->mount_opt, IGNOREBADROOTS);
> +				break;
> +			case Opt_rescue_ignoredatacsums:
> +				btrfs_set_opt(ctx->mount_opt, IGNOREDATACSUMS);
> +				break;
> +			case Opt_rescue_ignoremetacsums:
> +				btrfs_set_opt(ctx->mount_opt, IGNOREMETACSUMS);
> +				break;
> +			case Opt_rescue_ignoresuperflags:
> +				btrfs_set_opt(ctx->mount_opt, IGNORESUPERFLAGS);
> +				break;
> +			case Opt_rescue_parameter_all:
> +				btrfs_set_opt(ctx->mount_opt, IGNOREDATACSUMS);
> +				btrfs_set_opt(ctx->mount_opt, IGNOREMETACSUMS);
> +				btrfs_set_opt(ctx->mount_opt, IGNORESUPERFLAGS);
> +				btrfs_set_opt(ctx->mount_opt, IGNOREBADROOTS);
> +				btrfs_set_opt(ctx->mount_opt, NOLOGREPLAY);
> +				btrfs_set_opt(ctx->mount_opt, USEBACKUPROOT);
> +				ctx->use_backup_slot = 1;
> +				break;
> +			default:
> +				btrfs_info(NULL, "unrecognized rescue option '%s'",
> +					   p);
> +				return -EINVAL;
> +			}
>   		}
>   		break;
> +	}
>   #ifdef CONFIG_BTRFS_DEBUG
>   	case Opt_fragment:
>   		switch (result.uint_32) {
> 
> base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24

