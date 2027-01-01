Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798803315;
	b=zNoevSMRv6vFkuxPGD21VuEMxN5j2+tsKpMSm58R/CRtwpFntfXZhUxFXVKqVT0HH/P0
	 L7ooGYre0BVQ6DhxmrGWnJivRpkno9WUHx45x3PbAlGJDituR3rCxIfXjoFHahSxiygPp
	 S3Q2CnD8WcdbxcoT03xeM2IjYIPT2NC9V9K/D84I62gayuATNX2z1f2STyFdae4d32Vhf
	 U5vCZzza1/C0zWpwFTbEwuGHmzq+Gjo7f3PpCv71eAzWyZIWvw1bR39pUWEzWaalxLCII
	 WCtcfcifsumLhzUoWRqlU5PvmR4rUgG7hPN7UdoIL0qug6hKHW1/j5Wys18LladUKxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798803315;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=8sFBp1+f/FpEmvb/keo0z9hDpj7bjmDh238JWOWnx9Y=;
	b=s848o7lovI7wji1exJOCkJ1LwEuAy5BHHsmmxS1HVUUzaxHE99ZO5FNir+aBIifdU28q
	 cOnokrV2Az5FtMvHv7YcYMoJWCe1N7zZ2UuOUzEhFFy+OTsUj3DfDKBXA+iXmC1xYZUyY
	 oiTeYPW90gtY4zG6SmORrCamDT4MYM7OVZh4k+CEMWTp/+Ryie5E46j+e3qAb0384xzLD
	 oMQ7T/zenMW/ojzIwqj61mNZsY0h3qLZbSwwkezrs3okUmtLXDU2Pwi2zjEVOmJbe75yN
	 AC4xq2zhhhwGqPSNLR++iyFrfzZk2tjw65QylUDkEsQ711zBmA/I3BrflQhjD+Y1vyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gnhbm912;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BBDB606A683
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 11:35:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BBDB606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gnhbm912
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce4b60621f4so1079994a12.2
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 03:35:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798803314; x=1799408114; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8sFBp1+f/FpEmvb/keo0z9hDpj7bjmDh238JWOWnx9Y=;
        b=gnhbm912Qpn7/E7h1NE0PrxtInC82UzxNrTXut/UwiUJjPdOleeodm1JfsWLiGZJQE
         YiGjaChmJizQRSQPu3kicPZfhAWiHTDsOZMD/OaQb6s6ZyTcdXr6tvOrfgJ8xB/cWiJY
         mEcVNDMwT2qhWacyQ1wPXpu5OHfBSn1SUnX+I1avGXaq3ie3IXL1oAiFBhqwlZNwoTuj
         olXtB3Eol6osFUog2hd1BH7/zBlzNL5oVaeHDZEcArcKxif02acWGq2MFB6n+cbrD2Ud
         Htj9ZnshsHsgr+LvALR7peaGMCr1moSQG33k6c96huDOID1vTm4q+PQNTFrzkjCDDvqu
         KYzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798803314; x=1799408114;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8sFBp1+f/FpEmvb/keo0z9hDpj7bjmDh238JWOWnx9Y=;
        b=e5xsRlXACBZEB7ckJsasxpp33X+PgZETyWrEApk5O8LuRFq60d7WaQ1IIF22R05c9m
         cH2DfX4BaWpY/jcypmVXILORqSTWX0GbroHyjb2cBEyvbpmEi1ze7yi/gWuNh7dU81nU
         y5VnqDEffE+5in+CT1ieru1nX/4fSm0W5IzLQcybezTgZowZVs24tHly13aFcfWshdBq
         6hpk6xCyFDJpcB2/+YnpD+2Ys59twDOHagbGRkF/adZ54tDPkxIjvkfap1d4kWBv8dMs
         j/PTqobsAWdj09Ga2ebG7e3/ddGXVbiZDWldFouV7CfrND/gHkjJ1V4UKPxAcJuOlJTw
         XHDw==
X-Forwarded-Encrypted: i=1; AL+hErEN3n6a6eKbpj+hKAsOLez7WopeZalrJ1cTIDHmDhvl3krxc3qTFH6xozKTSi543dWEmEguflIMWje0K0U=@vger.kernel.org
X-Gm-Message-State: AB4q+uFYcuCoxU6IGx/fI5NduzY3UZSKe2T+suhv72saqSJj3MfGoL99
	kcfRq9GHtXe8DXg+RIkU3eSAntbAwSQLoiZfIzSqfjyF/VHg57ye4TgLUcXISw==
X-Gm-Gg: AZFdTZcanpylSlbsPA08bXuIXLvr0WktshaxSsyl2fIg+zwFrCnh4lYs+yBpt/gso2a
	MtxjeKrUCCrZJq4xpTN0GQnIos9gNkdSF4zh8EORdxAV3qXSeuizK1inhQ5TT5Q5lcjDjjm3Ova
	7OS+THdp0ge+atb8FkJCqOfQJsVw4AyGlgC3fDiBlmpZSXUq3VABw/0o5dB0GXNpH8nkqsUUglw
	6KBreEmhE6aXMMG5hLAibYjMiycmGiQmcjwEAZemJe2NTVRmUhpOi1kT8G+48ZCaqFyi7KYAspp
	aR+ShfJT0kasJxpfTgreQWhrYFn0et9Q9ttEar+6SRgrgySdF8kiL+BfzLmzbjTy2UHzxqQp+wq
	aabeQV8d2hK/JQj7AwUfU0KgMwEp60zm0RNSuz97OJ2YBDlKWA8czce8r9jSEysSPuQizTy2HBl
	DwEzM8x4Vq3rz91J5Hdetrb63Yi5n3cDnbFO6NjVJ2TbnKn2zUxxAwI9g43yYDEuaroRR99InVL
	H/8xaNCPpGdJu/NOmkdARAWmgNWON9nqRqjpDIafP03/8wKwfEmb6WivzVqyK3wDIYghox5beUX
	9gfeoZHCoM9Wy+0/vZOaz+pwe8VlB5jAOGlyWhIGbzQQ6aN6X4Xc5yLRP4Vi8TbK10tUFwa0eP3
	ofllfIpTFHpPnDKB4mVFLOmho
X-Received: by 2002:a17:90b:3811:b0:3bb:72b1:2444 with SMTP id 98e67ed59e1d1-3bbbbbce227mr21794851a91.62.1798803314193;
        Fri, 01 Jan 2027 03:35:14 -0800 (PST)
Received: from localhost ([211.173.3.137])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c41db686sm66477689a91.10.2027.01.01.03.35.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 03:35:13 -0800 (PST)
Date: Fri, 1 Jan 2027 20:35:10 +0900
From: Hyunchul Lee <hyc.lee@gmail.com>
To: dontbalabala@gmail.com
Cc: Namjae Jeon <linkinjeon@kernel.org>, ntfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] ntfs: refuse to change REPARSE_POINT via
 system.ntfs_attrib
Message-ID: <azePbt8Lq3Qndgcn@hyunchul-PC01>
References: <6b366992.afee3263.5784d.7508@mx.google.com>
 <6b37398f.2d239900.2fb1b2.70a0@mx.google.com>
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
In-Reply-To: <6b37398f.2d239900.2fb1b2.70a0@mx.google.com>

Hi,

> +	/*
> +	 * The driver cannot create or destroy a $REPARSE_POINT attribute,
> +	 * so the flag may only be set on an inode that already is a
> +	 * reparse point and may not be cleared on one that is.  Setting it
> +	 * without the attribute makes ntfs_read_locked_inode() treat the
> +	 * inode as corrupt from the next mount on; clearing it on a real
> +	 * reparse point leaves the attribute and its index entry behind,
> +	 * and the inode is then classified as a plain file or directory
> +	 * with i_mode taken from those leftovers.
> +	 */

As Sashiko pointed out, some of the details are inaccurate. Could you
update and simplify it?

Other than that, looks good to me.

Reviewed-by: Hyunchul Lee <hyc.lee@gmail.com>

--
Thanks,
Hyunchul Lee
