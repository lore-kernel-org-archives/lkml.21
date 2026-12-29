Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798588286;
	b=EZSCk4xUj/h0z620LzftPy3JfMEamkAu+lPR/r0C7DEbIHXm8Ss+JifjYW0vN8reWbq4
	 wAQuEJ5hzv7tE1sW8OZwuC1q61xAPlkCe4BO/B2PvE50uj9GJJTNDKZXaYGy8FFmpwCTO
	 BI86DMfy+T0XvzNv2UWxhonNDVuEZ0i7k7xutIZ1C4tCYf53FttRtsqq82xiTwx5NfZn7
	 8ndWT+n6B8/ZnkauNJlyirNDGredvmbUs2Lk8NbSbfv59kB0IuQKekEuwJPyBEsguBTtW
	 b6PmEyDcn66jIaSi7DpBrljAbDh8CtPrFJw3ZojcSZdKKXmjxWj/F7CSQPCGC9A3Q2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798588286;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=JiAuEXbpA8f3bMYEPPYwJfKy5HUByl6lXAKuMPZ8X7Y=;
	b=186NtcHiYkck18C1+5b9PaREwSk1vA2GBM5Y2I5jh8TmWr7bSD39uWJUECmKjtiMCEHx
	 4GmmgXX3868ve/jpezy21OFLPxeFRs5dXt30yvfxAZDB4SgCj+MMNagYyX6BC8VFiw/ut
	 Eztg/MIk5fqQ8hTEFZuz6PDFeWT4vn6VFNz8Gpw/NqbKypJgQ6JreKDeE2mrF7L7XaUC6
	 fi/Va3b7FzFhkC8xBNbqfNrj7u/JfsPnGxYjaT0IBesu9xbL6Wrr8ZlZ5NMItCwBajniE
	 NuYVfZje8nJRNkY5X8jOgkj8kh1yL0m97Gzq1Jo7iRBZAjP9yUNp3bhOJ6ZCaUnBDug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=H+NKOUH9;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21787606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 23:51:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21787606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=H+NKOUH9
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so60139455e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:51:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798588283; x=1799193083; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:references:cc:to:from:subject:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JiAuEXbpA8f3bMYEPPYwJfKy5HUByl6lXAKuMPZ8X7Y=;
        b=H+NKOUH9LMD7K3e++UTFurFEHZPgGs+2KKZRMc7qOtpblX532v3x7KEp8ZVckgkXkq
         NXcie8+wcPkSwCygi3aZj2f7WzhKGqw11p7omRZsjX+XbItRpTS3JYpXBwKAx/i34c9I
         AW5STXvJ0ht0kSb5eJqOKgiB6FFXrzP7ozi4iB10L74X/bbAo1qt8L5LKAWy2fzgx8Lb
         RLljt60plncA03fTkOfAVdFcwpwGaCxInzhkQINe2h1vNYXvTfqRCdbWB9DMKkEzFUOJ
         Gis8zlny7Y7i8u0FeL3UBbbHhAAsdUCBpdI4iEgbN4mXnpaujy1fL3dlQx+b2nsCIfRi
         SkJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798588283; x=1799193083;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:references:cc:to:from:subject:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JiAuEXbpA8f3bMYEPPYwJfKy5HUByl6lXAKuMPZ8X7Y=;
        b=NAUVBtqOLw77IDsOHdsm6Wp0EaBR2zCdD5PXtX36huoZjhigLW32t7ZB77LMRNGq18
         iG7yag9BTBk9NUzuvKmFmbo2JkRIdDsem1FN2NJSOfkrQ3cQuWFIpAQ6SUmo8tA/GWtP
         be7+s5Jd+H/Qp+ZUb4T5hTZOkINe+YjuAmm3fE4bK8aOWcD4FXlhQgLT3excmwuvE35+
         RADl89+DUPqWHi5J9o/CsOWLijVsxSxhBhD9xQ3Sh/mc1qyRfo9my9/feU/GpZfpqaGR
         i702e5MqZEr68Un2QsB9T+v+J/Ej05HgsH7tblW6RNPUVJtBFVo7jkF2OL/Qvdl2dGGw
         qmUQ==
X-Forwarded-Encrypted: i=1; AL+hErF3sT5QLT3u3VZiBH1DVQ4JJuZpkS+AQraCYV72NgdqZDYRMFZzm07WE0syQlWZ6bTRYnvamC5z/jmv6xQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCNY1dutkzQT7XkOu+Cl1mmo4Xx/xjFQ8v+Ty6m9b32Q8pxWFs
	usGdC7HLNCwr75KeBIJoD+DAN54BEXhRxR+EvdZWs6F5inS+KNiwSSb2m1iqc/j5Rzk=
X-Gm-Gg: AZFdTZfGFFRRM6Qf6FObSi/EPqul2ME+Qd9u1WQhvgn5SI9vb0zZUItD8x3xkqTCnjO
	S4/n9JmFm2Dj+WIV9NEWJ86mtHhZivjC96Fw+F3oJybL3/IBQ06wK4X9xYMp7PYNHTlMTBN5LpV
	n2PHDBID5YCkoplw8BuUxFgZjpmkvvAbq0V7DZB43iDgG3zRhE1dAuT1NhysJcJf97neVThVcNo
	Wv75fnXT/8KDUb2wu+OuOsW/A+8cSsVcGiZD7IgLCiN5m92utdfjfxpD6UABF+a8X6l7HfYsiMN
	WD3ppO48Kwty5eYNKKBJTEr0yfWfwbG+Iyj91A61f9Ij86JYLb8F0UFCeRCVZbU6Y+laJO/I01i
	+qRT4uaWthP6fCupt+WrZJtzgEGDIY5jLBKoqN2LOubVmvo1f32ND1avdswbqyJvcpMn8HlOdsj
	ftAjs327YWhtXrWw4X6WbPdILYayFZlCuFjxHhgSJlIXjYi9jA75eLfeGlKWyfNq+XIk/h31ZEB
	L40sKanDqwbgDgGOPRZL5cpPKBHIWFopGS8QFyY90I43Tq42k7s8/Ht4tU976+sxNTlOEfBDfhi
	f3RPA8fAyGjUX5FTVjchPukRVI2vLF5BDZ1BO1e0E0s=
X-Received: by 2002:a05:600c:4688:b0:4bd:b775:74f7 with SMTP id 5b1f17b1804b1-4bdcf8b94ecmr401658975e9.5.1798588283374;
        Tue, 29 Dec 2026 15:51:23 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9edd7ac03sm29084859a91.1.2026.12.29.15.51.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 15:51:21 -0800 (PST)
Message-ID: <c3b64e5a-4c46-457d-8451-82ba220e6cc8@suse.com>
Date: Wed, 30 Dec 2026 10:21:15 +1030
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
From: Qu Wenruo <wqu@suse.com>
To: Yifan Feng <evanfengff@gmail.com>, David Sterba <dsterba@suse.com>,
 Chris Mason <mason@kernel.org>
Cc: Josef Bacik <josef@toxicpanda.com>, Christian Brauner
 <brauner@kernel.org>, Johannes Thumshirn <johannes.thumshirn@wdc.com>,
 linux-btrfs@vger.kernel.org, linux-kernel@vger.kernel.org,
 Yifan Feng <yifan.feng@bytedance.com>
References: <20261229215216.53298-1-evanfengff@gmail.com>
 <15dbb408-8304-4791-9a5c-5c323bc88b32@suse.com>
Content-Language: en-US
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
In-Reply-To: <15dbb408-8304-4791-9a5c-5c323bc88b32@suse.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/30 08:31, Qu Wenruo 写道:
> 
> 
> 在 2026/12/30 08:22, Yifan Feng 写道:
>> From: Yifan Feng <yifan.feng@bytedance.com>
>>
>> The rescue options were added as a colon separated list, but a value
>> with more than one name has been refused since the switch to the new
>> mount API:
>>
>>    # mount -o ro,rescue=nologreplay:ignorebadroots /dev/vda /mnt
>>    mount: /mnt: wrong fs type, bad option, bad superblock on /dev/ 
>> vda, ...
>>    # dmesg | tail -1
>>    btrfs: Bad value for 'rescue'
>>
>> fsparam_enum() matches the whole value against the table of single
>> option names.
>>
>> btrfs_show_options() still prints the list, so a mount with several
>> rescue options cannot be remounted either, because mount(8) passes
>> every printed option back:
>>
>>    # mount -o ro,rescue=nologreplay,rescue=ignorebadroots /dev/vda /mnt
>>    # grep -o 'rescue=[^,]*' /proc/mounts
>>    rescue=nologreplay:ignorebadroots
>>    # mount -o remount,ro /mnt
>>    mount: /mnt: mount point not mounted or bad option.
>>
>> rescue=all prints six names, so the same happens to every mount made
>> with it.
>>
>> Take the value as a string and look up each name of the list, as the
>> option did before the conversion.  Set the options only when every
>> name is known, so that a refused value changes nothing.
>>
>> Fixes: ad21f15b0f79 ("btrfs: switch to the new mount API")
>> Signed-off-by: Yifan Feng <yifan.feng@bytedance.com>
>> ---
>> Tested in QEMU on x86-64 and arm64 with util-linux mount(8): the lists
>> mount, the remounts work, and a refused list leaves the options as they
>> were. Found and written with the help of an AI coding assistant.
>>
>>   fs/btrfs/super.c | 99 ++++++++++++++++++++++++++++--------------------
>>   1 file changed, 57 insertions(+), 42 deletions(-)
>>
>> diff --git a/fs/btrfs/super.c b/fs/btrfs/super.c
>> index b424cc836bd4..40736fb64e8f 100644
>> --- a/fs/btrfs/super.c
>> +++ b/fs/btrfs/super.c
>> @@ -256,7 +256,7 @@ static const struct fs_parameter_spec 
>> btrfs_fs_parameters[] = {
>>       fsparam_flag("user_subvol_rm_allowed", Opt_user_subvol_rm_allowed),
>>       /* Rescue options. */
>> -    fsparam_enum("rescue", Opt_rescue, btrfs_parameter_rescue),
>> +    fsparam_string("rescue", Opt_rescue),
>>       /* For compatibility only, alias for "rescue=nologreplay". */
>>       fsparam_flag("norecovery", Opt_norecovery),
>> @@ -590,49 +590,64 @@ static int btrfs_parse_param(struct fs_context 
>> *fc, struct fs_parameter *param)
>>           if (ctx->commit_interval == 0)
>>               ctx->commit_interval = BTRFS_DEFAULT_COMMIT_INTERVAL;
>>           break;
>> -    case Opt_rescue:
>> -        switch (result.uint_32) {
>> -        case Opt_rescue_usebackuproot:
>> -            btrfs_set_opt(ctx->mount_opt, USEBACKUPROOT);
>> -            ctx->use_backup_slot = 1;
>> -            break;
>> -        case Opt_rescue_usebackup_slot_0:
>> -        case Opt_rescue_usebackup_slot_1:
>> -        case Opt_rescue_usebackup_slot_2:
>> -        case Opt_rescue_usebackup_slot_3:
>> -            btrfs_set_opt(ctx->mount_opt, USEBACKUPROOT);
>> -            ctx->use_backup_slot = result.uint_32 - 
>> Opt_rescue_usebackup_slot_0;
>> -            break;
>> -        case Opt_rescue_nologreplay:
>> -            btrfs_set_opt(ctx->mount_opt, NOLOGREPLAY);
>> -            break;
>> -        case Opt_rescue_ignorebadroots:
>> -            btrfs_set_opt(ctx->mount_opt, IGNOREBADROOTS);
>> -            break;
>> -        case Opt_rescue_ignoredatacsums:
>> -            btrfs_set_opt(ctx->mount_opt, IGNOREDATACSUMS);
>> -            break;
>> -        case Opt_rescue_ignoremetacsums:
>> -            btrfs_set_opt(ctx->mount_opt, IGNOREMETACSUMS);
>> -            break;
>> -        case Opt_rescue_ignoresuperflags:
>> -            btrfs_set_opt(ctx->mount_opt, IGNORESUPERFLAGS);
>> -            break;
>> -        case Opt_rescue_parameter_all:
>> -            btrfs_set_opt(ctx->mount_opt, IGNOREDATACSUMS);
>> -            btrfs_set_opt(ctx->mount_opt, IGNOREMETACSUMS);
>> -            btrfs_set_opt(ctx->mount_opt, IGNORESUPERFLAGS);
>> -            btrfs_set_opt(ctx->mount_opt, IGNOREBADROOTS);
>> -            btrfs_set_opt(ctx->mount_opt, NOLOGREPLAY);
>> -            btrfs_set_opt(ctx->mount_opt, USEBACKUPROOT);
>> -            ctx->use_backup_slot = 1;
>> -            break;
>> -        default:
>> -            btrfs_info(NULL, "unrecognized rescue option '%s'",
>> -                   param->key);
>> -            return -EINVAL;
>> +    case Opt_rescue: {
>> +        unsigned long long rescue = 0;
>> +        int slot = ctx->use_backup_slot;
>> +        char *opts = param->string;
>> +        char *p;
>> +
>> +        while ((p = strsep(&opts, ":")) != NULL) {
>> +            int token;
>> +
>> +            if (!*p)
>> +                continue;
>> +            token = lookup_constant(btrfs_parameter_rescue, p, -1);
>> +            switch (token) {
>> +            case Opt_rescue_usebackuproot:
>> +                btrfs_set_opt(rescue, USEBACKUPROOT);
>> +                slot = 1;
>> +                break;
>> +            case Opt_rescue_usebackup_slot_0:
>> +            case Opt_rescue_usebackup_slot_1:
>> +            case Opt_rescue_usebackup_slot_2:
>> +            case Opt_rescue_usebackup_slot_3:
>> +                btrfs_set_opt(rescue, USEBACKUPROOT);
>> +                slot = token - Opt_rescue_usebackup_slot_0;
>> +                break;
>> +            case Opt_rescue_nologreplay:
>> +                btrfs_set_opt(rescue, NOLOGREPLAY);
>> +                break;
>> +            case Opt_rescue_ignorebadroots:
>> +                btrfs_set_opt(rescue, IGNOREBADROOTS);
>> +                break;
>> +            case Opt_rescue_ignoredatacsums:
>> +                btrfs_set_opt(rescue, IGNOREDATACSUMS);
>> +                break;
>> +            case Opt_rescue_ignoremetacsums:
>> +                btrfs_set_opt(rescue, IGNOREMETACSUMS);
>> +                break;
>> +            case Opt_rescue_ignoresuperflags:
>> +                btrfs_set_opt(rescue, IGNORESUPERFLAGS);
>> +                break;
>> +            case Opt_rescue_parameter_all:
>> +                btrfs_set_opt(rescue, IGNOREDATACSUMS);
>> +                btrfs_set_opt(rescue, IGNOREMETACSUMS);
>> +                btrfs_set_opt(rescue, IGNORESUPERFLAGS);
>> +                btrfs_set_opt(rescue, IGNOREBADROOTS);
>> +                btrfs_set_opt(rescue, NOLOGREPLAY);
>> +                btrfs_set_opt(rescue, USEBACKUPROOT);
>> +                slot = 1;
>> +                break;
>> +            default:
>> +                btrfs_info(NULL, "unrecognized rescue option '%s'",
>> +                       p);
>> +                return -EINVAL;
>> +            }
>>           }
>> +        ctx->mount_opt |= rescue;
>> +        ctx->use_backup_slot = slot;
> 
> Why we need the temporary local variables @rescue and @slot?

Although you mentioned:

 > Set the options only when every name is known, so that a refused 
value changes nothing.

That's unnecessary, as changes to ctx is not reflected immediately.
Only after a successful parse, btrfs_ctx_to_info() is going to reflect 
the changes.

So that's why we are always directly modifying the ctx members, and no 
need to bother unknown options.

> 
> IIRC we can just change ctx->mount_opt and ctx->use_backup_slot directly.
> 
> Other than that, the fix looks good to me.
> 
> Thanks,
> Qu
> 
>>           break;
>> +    }
>>   #ifdef CONFIG_BTRFS_DEBUG
>>       case Opt_fragment:
>>           switch (result.uint_32) {
>>
>> base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
> 

