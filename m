Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.136
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796381648;
	b=ZwVytGWtm2drpunzMhOqpQZgybvLGdYGcni3C9cG2bF9CSw4SSsDOmjaQbHU4qLk3Tff
	 pU3vH7nmnMuDNrFa82PVIcBXczlAWavR7lXjj1Gs2dx+IyNsKgbxBmJfmq+VxlE7LLHiG
	 butbpAW2va0gJWAVCGWhjLI7TrhJt4Cu00a9M63cSN548aaY4GfHuLTnwvPYYFhe2Shdp
	 k6ARQAxdnj3rP+6GtM2cdDsL9s2O+p+a37pCPoq5WUnGeO7xUzEW6T+j73PRKcKXZ9SQW
	 gKer2tudDrDruqfOvwHDWjGYQanpodbIavIkeclju/dqCFwzflOacAVgR+2GOwqvANQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381648;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=IWKu1DSFSLa0Z3TTePfVJp3wWVrJ6ljxiAOlV4ppCB8=;
	b=xML/dcD1bak998t102p62XIZ7PWs3ZiNYCidD4L6Wuhpwkj5MfPiwPnbPxliYPrKub8G
	 TxpJ0QMWG4qgJD4o7KNWtLPHIrVLiuOcLNt4Hdha56YvQmy9eLa9JB9pPql4l8hR80Yiz
	 JcwMjzScB9/T52chheqEa7vBx5gENcQ6N1txmvQzzk1gGbZvKl1dqDHAR2QjbHoLmBLjb
	 8MbSbxLTxr/dSZNBdHai+67o2IMx3wZYC/zfGwUG7IWLhc3ovRn5ymGWXCk9KnsV2mdUh
	 /TM9umMHU8/LMxnk9aNmBD7Z/rLnuHrmWi8NtlVZR/L7QoH+EOYc1Ww5eRfkT8zEoZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="o3ZjZQd/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.136
Received: from mail-oo2-f8.google.com (mail-oo2-f8.google.com [74.125.231.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35F82606A33D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 10:54:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35F82606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o3ZjZQd/
Received: by mail-oo2-f8.google.com with SMTP id 006d021491bc7-71733a926edso37214eaf.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 02:54:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796381647; cv=none;
        d=google.com; s=arc-20260327;
        b=VGocGA95GyQP10PDxylpO2W/+4Ro0tywn6YxWH7jEW+25i3YdvxKzOJR6NV/jL7RiM
         VO1j4XAj5KFt4KWyKBM4AaiK9L2reOdOyRlRnqjNIDpyiQCXaYDeXh8PRE6ZJ1Dq+iVf
         t+6y284SB4PoTbg1D3BUrPDUiCE0oN5lljvu28hcAMVOctuZlMJAN/PPbkXXEaoCoTTS
         dOOuH1bgPOUddKdm19OyWJ0LFL4ycEhaP/g02sbFI77TvnqSC/HPWnURGLDJXMGKNQUX
         spfgkihF3aOveXd7kI3kWQXfg9kk4Rghr5+BPoaXjDBOsoT8DKIR8AJXRtg6gAC9eMko
         USpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=IWKu1DSFSLa0Z3TTePfVJp3wWVrJ6ljxiAOlV4ppCB8=;
        fh=TC27PZGXsViBD6m4tFQXC/V6X35in2MU2lnNmnZeTns=;
        b=bdOjkhAYZl04Lc10CX24I2livnByMjB4FS0/qsQs1vlPTFp/Qq6IIREXgK2xS8HdTi
         4iHNofDXNpKHqO4ZYm7RjCQFdYFzmrksgL+4BDvlaiZHZ6D+tBsquwRlC9xQU1MmHeDP
         k1momnZ115lZyCkPDyZmDttN6XWVi4iqjPtz69zQi/W5qgyCbw61Jcp5wyzoAWWm0zq5
         oBHuyWnK//rv8SD3OMP2QzV4G+xeaHA+GCYPcvODMU+x73vpPs8Fj893wUGuWZQIgauu
         xDDTDE2j5DRXO/IdZDbhOe/KW5ipPnFJI1FE38tlGoHRpVGmE9UzIucNo2xO14yiGlo/
         WsPg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796381647; x=1796986447; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IWKu1DSFSLa0Z3TTePfVJp3wWVrJ6ljxiAOlV4ppCB8=;
        b=o3ZjZQd/W3LFMy458DSn0VAxLV2KfhOfA2Q6pRR3I9wcwn7IBi6YNQjIS3JEV8jLMm
         jBu/+RG+M1X7Yh8P4u5E8pWXnD4bZwOMF3YRgpBM535ZjYoj97KcCdARix7SwT3gs+uh
         dmzA5Xll3st8qA1isfDz+vKwUWHzmElnDxdfKC8BSAtgiyrnf2j2Sj3uRrt1GDGa3D9w
         uA8jNpvebZwqCR452beBuXtsyK/6XkoifVXjCbLEuYt+s/HlAvJKW+Qt4JN7GwgzHLba
         5bRcVmTSK9iQQ57kAkUmWzexzWHR3DJEEwrJZigxgA/yqzoiU7XrNmcIKLBDrFH5lPRl
         nMAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381647; x=1796986447;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IWKu1DSFSLa0Z3TTePfVJp3wWVrJ6ljxiAOlV4ppCB8=;
        b=RjkqpwakUGxP6I5Mv7Fcba6OHZJgJhnus0i1g/9fLNvAXDF3/rCF1IObQhqJQTOsv/
         aJ/QOAtlFgjAVdJ1/3LCtwz11EhNVAtJWQWNjT34UO+d3sSYxtVyoKjxipdjd1ifWl3z
         TTauoR5Pd1VR+Ul4PLWCoDVTWTk+onxTN15J5XMn+q4AQ/26BFvlmiLWqz4q2iYQ3Pem
         l1kVYk3jHHa7ctCqTQYTZ2oeK8B3dD8277gN1WNmx+XUZzUVDgmBWHqnlSaWkqdX5B4D
         zUOWhNw1mTKi4wkRkboyIcsKJbpCHb2V2YeQjkfmVnQzWnhCwa9WB0vVYMag0wyOEKXF
         79pw==
X-Forwarded-Encrypted: i=1; AL+hErHpK/mZCoYNN9wZuEE47UAUpePt3NlBtLQ5BFipCsSgrhr1sCovUIvAL4/ysrw15R/KJad6Q5/wycO4zY4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8qYAdLC5hqpMXPkuT4l219dCGxX+vReTgZz+5yFqlG1aIKuDPv
	KdUOxvJRTA+YYRSAje33OvX9/aAzOHed57xkCQl8tscYW5aX0gMXwU18VDKvuDddACaqL2HhT0b
	Mu4zR1va23YX/RVaPHDNavf6kWSS60cU=
X-Gm-Gg: AZFdTZdZzBJWbvfBFBzGTxlCB+oNjKlFdwYl5jRxBRJMl9ROTstmN6E1ZtqDKywK29n
	j0XtkddQ5qAA4QlDxTiUnfqvLyvXKhdfSY8nRuqTrmv7VtDtXZsom5ipWp3i3PYVVCN8ngguPnk
	wmvKuWf1blT4cUxVdNW/iX1K+YhiMjKQpwVNz0xHsJTM4ewZKlNfDwY2bIbZuMyDVcFPR5bVZ4m
	VF/vx/tj3NFT2UUrTKZ8glO0SBxdMua0xKhPL8yMjTDYqmGP1lzCCDq3Lj49ufp1E0gPU4oC7/d
	pYo+k0xpcUh1hA5SvpXd7Z+adrjqOKrzK8ZGHQT8hglStJ92u479ldO5DeL67oz/H+OOJUeqNbC
	Asl52R0ZdlvJ+kinncTr6kgVtX2kOla5bDbsVKbUI1r50V9Ebde3wF7Z6Kvom5IsJ+h9tN22QxS
	jKnvM6u63U1c74g+3zHOProF2rRBIfU7PAuRrN7ptu0twiR8gbAU2F
X-Received: by 2002:a05:6820:80e:b0:71a:fe11:aa36 with SMTP id
 006d021491bc7-71bf21c08f5mr1221183eaf.63.1796381647001; Fri, 04 Dec 2026
 02:54:07 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120083857.40170-1-dennylin0707@gmail.com>
In-Reply-To: <20261120083857.40170-1-dennylin0707@gmail.com>
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Fri, 4 Dec 2026 02:53:56 -0800
X-Gm-Features: Aa3M54pcBYAoTiThxVTfni4XkssUbc47aiux_bMLwc5cwGUqReqDmO5QAqcDv9M
Message-ID: <CAGEkeHc5GaxoUzQBRyQ=zieQ+___v0pbDRyTLhNn4x7hZq30LA@mail.gmail.com>
Subject: Re: [PATCH] f2fs: reject immutable and append-only files in atomic replace
To: jaegeuk@kernel.org, chao@kernel.org
Cc: daehojeong@google.com, linux-f2fs-devel@lists.sourceforge.net, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, Nov 20, 2026 at 12:38 AM Hungyu Lin <dennylin0707@gmail.com> wrote:
> F2FS_IOC_START_ATOMIC_REPLACE truncates the file when the atomic write
> starts, and the commit drops the old blocks. It only checks that the
> file is open for writing and that the caller owns it. It does not look
> at the inode flags.
>
> An append-only file can be opened for writing with O_APPEND, so the
> owner of such a file can remove the data that is already there, which
> ftruncate() and open() with O_TRUNC do not allow.

Chao, gentle ping. Could you take a look?

Thanks,
Hungyu
