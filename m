Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796182312;
	b=xuqTwPrwQd35G5rzU1sVE1LMCC7sMs2DEfj5sHlX+WKkHwUZx2bNpeBQDVYuCIxCV+Vb
	 zBf6sQI66m3sHgv4mAhL3/euiRNgqoqDcKY44yh/VoZyeL20WdEOxSV5cVfQE1S1w0tfB
	 zb7HmQt8JbWHXJbJMd4tsDqeQ7n1l76MGshpolVLLvoCoXUi5GdrNperg6P6wrZPLvQKX
	 MmSgdL2YNPezGbkDyHhX+tqC/Xp5FzWWUPuLWbNiEAHSa2b+4aT9QA7SnjvBub/79Vjcj
	 3c6PsAmpSu7d1vmJHGnQYcuriu7np5NOI4TmyRrXBrHOZIhhvC2tZ03k1OoArzaQ3lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796182312;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=MDJQt8z4TlSUSZYUTA82Lth3OEZyUfzTKryjSZQph2Y=;
	b=z8CB809hbbHo1h0gy9GEoo3BPt4tTLNNeeDMouas4FxbH3KhJas3QWBkJ+i/yzh4Psfb
	 KWW3rVg0fsmLpAa1tKLRZtvudF0U9pxHN8awyHGR5UWAwY/QU/e1YHwj/0Ii1zI/gxiYt
	 9zLza/RObVIV48gL9xQnhYorJCu3bnY2RL2Rq1CUEl0OuFJOuaN7l92Wm5fHlN97LrlgA
	 C8RJMhZ/Ln+SjCZqpaKoaduJDTexnhUDq6BWZaF0BcXOB2qgrXaD06PD3nDjlFJU0KcBe
	 Wltza4/VZeqe7yJvmRq5akEK/Nmz7usmEi4GVp3q4fkDux02BYuX4JCBRGMkvttj9HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Cv9sf0ZE;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32CB4606A323
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 03:31:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32CB4606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Cv9sf0ZE
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c50d3ac6b51so2231553866b.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 19:31:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796182310; x=1796787110; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MDJQt8z4TlSUSZYUTA82Lth3OEZyUfzTKryjSZQph2Y=;
        b=Cv9sf0ZEQgvjehb02whxxD+koAj+oZeQ0d9Rjt84Zo8JkoVb/9k86/9f7+eKmVgKWa
         HnprSejhxdQDeZk92KKzZBtFbofNE+AXsxRY8kRz1gYqjqlPgGBXBbVv2B/qdSyvlnga
         5D147w2wrH7y9rApmzvf4hvAQjsAg1SVlzK2yxBjaJo/Skub8TjRM5LkbV2LcPWl0Wj5
         BmHtywCtfr5L+SjVvnZ/0xqGQy4v32OtnAqzXWJy7s6PCdQscAfHvTckaoU7dqnjtdZv
         RhSMp8hsJpwef008+KG62OzlXNaGPP2+8uFGZob8/c3sTWSwjrfcbSRChZuCisl4nK/c
         GUMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796182310; x=1796787110;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MDJQt8z4TlSUSZYUTA82Lth3OEZyUfzTKryjSZQph2Y=;
        b=iTSkLV6l2+hJvBy/RX6SDNE/q2UvW+AUA0/dX2CB+Ntr6wHViygMENIZ52mOvhw7sV
         6Yy5Xb9PxAaW/Ligxjp0oJsqNiE6Rqh9H03trBMJG5bMD7TX0d2Xt6oMRmDBQSHD/D4J
         s6vQZeetHovlIHEalYupPNCD1TTDX7kA8HHMraC80fL6AXGP85h0JUh9k7ToFULY47dn
         1Q3k8+SUScXOQPowNVrgmHKi3AGeORMs0Xwrg7h7vGAUSpsls1VpddFfk9P3IPzYva8V
         nads/tCKqYR+70tlIQYh/D4X72iwfcExI2jtKF7DpMx6XiUFhy2DLa+AQH7oM0ZKZ7aU
         ZKaQ==
X-Forwarded-Encrypted: i=1; AL+hErGnu9SAFR2GipjtlpaupgQ0DFcew2U/0+iQ5UB0iGrONicdyyU5HhvvnbpqF/8zF47aNtem20+k9f9pifY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8GnNH21TsZuxCPspISSxGKg/Y1jc65yv089IFr5y+QTX6Az07L
	DlU/1HLFaisHMcI/iVc4hPQZzh7oBsgTrRuNEMkbiuwfPCg5Sy+8XUYQPvJduswB87g=
X-Gm-Gg: AZFdTZcOQ0zIcVvWLPtu9ashYAltA6H9mDfF/IGHAD+nE7iHkF3OFvdsrKJ/cirlWq1
	PAqaeMeELyhIudicHahOxizbnlhXVzu48tyydJw9bXmus8Q4pXHraIscI2vcmMJ/dlGV7DiZq4/
	M1Zx9YZNqX+eakOPlA/4VBSCtu0Wr0jIoeLutIjDfg765T5CafTwq4siEfsxGOpGn1rjT1Dwxox
	E7gseodwOPVkbWFyuQrj4ASZE0OrfmiT6H6f7hTbbXfMvhcNKuSEDF2ypQbNj7Mby2mYJQ1ddHn
	Knq2IwwWxssNlKJJCRCbqQe8+EGRzATKJeMJw4meewY76LZ8GQUxeB1otNzPE8xO+S/sXLRVmqM
	Tudwpf6VDN/BfNfzB+5apKvL2Gr7ZXYM8RLaN99Hwcj/vH/Xd+oK2UkKifJ04OkOV1qAqSH2O/L
	uMg0wCiyAdne9k8sgUtN/rnrOt3fsdtX9B9N/PFP2QrjJ1+RzPjPogEugxVZu/yGzpccqSVs6jN
	Q+9J1zjMXxVIlWf8hAoxzJjEd3xKaf6xmAOO7nsvwLGyU/GcboRtNxYv5o3k90fFQHuEJ//ADi3
	sAu69YRqVtjbcGd7MXeV
X-Received: by 2002:a17:907:3d4e:b0:c4c:e91f:e1db with SMTP id a640c23a62f3a-c51319a7850mr3389765166b.25.1796182310582;
        Tue, 01 Dec 2026 19:31:50 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0c1a8asm191077085ad.24.2026.12.01.19.31.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 19:31:49 -0800 (PST)
Message-ID: <0694a7cc-cf2e-41f1-bd5e-4dbbda284178@suse.com>
Date: Wed, 2 Dec 2026 14:01:44 +1030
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
Subject: Re: [PATCH] btrfs: don't drop noacl on a remount without acl or noacl
To: Yifan Feng <evanfengff@gmail.com>, David Sterba <dsterba@suse.com>
Cc: Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>,
 Johannes Thumshirn <johannes.thumshirn@wdc.com>,
 Christian Brauner <brauner@kernel.org>, linux-btrfs@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261202002243.72027-1-evanfengff@gmail.com>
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
In-Reply-To: <20261202002243.72027-1-evanfengff@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/2 10:52, Yifan Feng 写道:
> btrfs_init_fs_context() sets SB_POSIXACL in every new context, and
> btrfs_reconfigure() applies the flag when it differs from the mounted
> one.  So a remount that names neither acl nor noacl switches a noacl
> mount back to ACLs, and the ACLs stored on the files are enforced
> again:
> 
>    # mount -o noacl /dev/vda /mnt
>    # findmnt -no OPTIONS /mnt
>    rw,relatime,discard=async,noacl,space_cache=v2,subvolid=5,subvol=/
>    # mount -o remount,noatime /dev/vda /mnt
>    # findmnt -no OPTIONS /mnt
>    rw,noatime,discard=async,space_cache=v2,subvolid=5,subvol=/
> 
> mount(8) hides this when it is given the mount point only, because it
> then passes the current options again.  Before the conversion to the
> mount API the flag changed only when one of the two options was given.
> 
> For a remount, set the flag only if the mounted filesystem has it.
> 
> Fixes: ad21f15b0f79 ("btrfs: switch to the new mount API")
> Signed-off-by: Yifan Feng <evanfengff@gmail.com>

Reviewed-by: Qu Wenruo <wqu@suse.com>

Will push to for-next soon.

> ---
> Tested in QEMU with mount(2), mount(8) from util-linux 2.38.1 and fspick()/fsconfig(). fstests -g quick plus 71 acl and remount tests give the same results with and without the patch (BTRFS_DEBUG, btrfs-progs 6.2).
> Found and written with the help of an AI coding assistant.
> 
>   fs/btrfs/super.c | 5 ++++-
>   1 file changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/btrfs/super.c b/fs/btrfs/super.c
> index b424cc836bd4..2770ad797a21 100644
> --- a/fs/btrfs/super.c
> +++ b/fs/btrfs/super.c
> @@ -2204,7 +2204,10 @@ static int btrfs_init_fs_context(struct fs_context *fc)
>   	}
>   
>   #ifdef CONFIG_BTRFS_FS_POSIX_ACL
> -	fc->sb_flags |= SB_POSIXACL;
> +	/* A remount without acl or noacl keeps what is in use. */
> +	if (fc->purpose != FS_CONTEXT_FOR_RECONFIGURE ||
> +	    (fc->root->d_sb->s_flags & SB_POSIXACL))
> +		fc->sb_flags |= SB_POSIXACL;
>   #endif
>   	fc->sb_flags |= SB_I_VERSION;
>   
> 
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

