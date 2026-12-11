Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796972270;
	b=wLMuaBcoNppjznlTGf/rlRHQWWBEjJISvE3z3qcPns/vSpTilCbcsWbeVq6SyR+GnfCV
	 6LMt0vEhPA2PSozRdQJeo6F86kPbG4Rndw4zZV7TiQ0tqTiEfd4EQkX7/vvgW/H46l0cF
	 3xF4ArKt9qoJPpV/zSSmgt2vxt3knJb9Y8R6Nh1550IVguZvcojFwSpBAps97ad5oYD9A
	 w8gliPrkdMqeAm0SSeeDY7oWT/eZ5xshMmXb5IxkIN7j1it7a3r3rY1/IMm4Bbti/jJEJ
	 TIO0fa0aLTDGBSjs4l5pIcGGv9M3epDgAF4o346ymS8IkYHwL/2mGrrKZ/14/4vw/Qg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972270;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jF2bnZScYRY63FsK93RAQgNwe98pWNK8nrZh3QI5FqU=;
	b=RRBy5EM0woMd/portM7/fKx3RMmOi6dpDbwyuUsZJtbXL+kpJojIRJGHlAN6vrWTliC0
	 Ye0qzUURDFQzVg5UzMLKSakubbn99WU2W/KFuuGa1tAjNzGRMoNXuq++PsM3ZwrkOzL9U
	 iD4+WgJCY2kDa22+sZ0OXn4c2Ig5G6lTQbm4ViA1TSwYvg0NWGX2HyzgiuhUbX8BRv3uv
	 GXtShOaY2M2aOv/3EA86IvVAO94zSXeQ+Ot2WFHHYmIlTVcfDIBMaZgnCB8rCufd9M0Zp
	 o0rg37rXCCX0M7xXKK1C6y3yYX5kHSyNrPQe+tHSHzAMJoqFkiebGts28jHk1wFz8Dg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sZxhS6Hd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E91E5606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:57:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E91E5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sZxhS6Hd
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cded697ba49so259341a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 22:57:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796972269; cv=none;
        d=google.com; s=arc-20260327;
        b=ooJZF1ROUgZZ28lLC9IlT3pUDkgH0UaDvuVVuvVgvg44aveYFsrc3WPYVFe4xvU9Dt
         hC+NVUcH7AHzyhfCQVRQSF3XfhYh3gNAtsikmG4KPTDYgvuw1Jhi1PNuvR4QtN9rApiV
         PMqxCZfAjswAJ5MNzbzS0x4SaFCMNrb2jqTEciSmeVRMs/K4XreV2T5QESec5YuptF02
         fVmbAcSpSR1RcKmzhX3g0TwG3LbAc+kBusUxSkuuMsTunUjCSUxavWU4EepjK+HCeKbM
         srHVAGwSM1BFiLkWrS3H01XkhIme74KIJnVPgPh8FB7KP9cRhs7Z1lFG/+IM9NqSqZfx
         ixmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jF2bnZScYRY63FsK93RAQgNwe98pWNK8nrZh3QI5FqU=;
        fh=oJX4LXM11MGZtEvucKRwb/l21l19d4fq5Vj4cIvkMEo=;
        b=p76vJiAor7fIj7cs/r48INFufiunmrgaMPBZYyLd61G1LRThBxvP1/1GN/Wo4GywLA
         FA4nc3DszVLJty+dq41aac+xWbdusWl2Hoo0RqPT695m1P8rbmGF9CEPSYxYv88zuyGI
         OStlVygNinQNTEY7UGGM8nnXP7QML9t8KP3Tq6nzESahgwmqXESsret6qSkJnHQGlqFi
         DNTT0XkqR1hBnYvhSfMBKcTQYFjNaR2bTUQ32XhXDP04ZZwLv/V3xfwEOiuKXMHnAep4
         Sr1IRV6q0bNGQuuEPcvPM9tnC8LDk41g4UNd5XAsIM4Km/Sz5taNL5KFthrhONhnhDoy
         /uEA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796972269; x=1797577069; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jF2bnZScYRY63FsK93RAQgNwe98pWNK8nrZh3QI5FqU=;
        b=sZxhS6HdoQ8/hKthcTWIvXxonqVSJY+6VVFGOszBX2eKDsaoR8+Gg6kWiikjX/Ila3
         M1yCJXq7FU/rz5rFu37JJwZXD8IPEiwbvrb6MmFhisr6fhrf6HGCHjXBdoD3F+9fkAy7
         6usEeQGaIEiPVqpLKKy/qhe3MO66nrBB9q3qBrAryDtvLp3Jcos/MBUtM8AvnYuwJ3IK
         Xhw49fPftN+dsVrGc2LwlhWsavxQ2WfCyqCQ+oEbIjsnq+1GbTzAddsPeRNUtTCuynnu
         5KX7ekpORgp6UUC5586WcsU4w4LsEpM6kL3oGxSwiZDQp79XnENjqQItGCWfWGuve/ha
         ETrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796972269; x=1797577069;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jF2bnZScYRY63FsK93RAQgNwe98pWNK8nrZh3QI5FqU=;
        b=cJSyRDCmNzIlNOYMxqh2bi6JrbKRgWJtmXcoRtsRG9Y/mWdaovCGrJU9H9O2jZ998K
         vbWu8YxG0VcatTqRyygZW8GmG4FRcBbG4UQkNR7+Od1JuPxi5O3+06905rZZV79Nk1Xj
         dpg9/oQd3dDOsMX7wMPtc88YxKLb88pd3IkCatf1kbiNOyfH3YzqJ0HmZ6248ELBpdjn
         oAhm6UiyV47rDdOiw/mUcG1VQya4n2yxzjGI9CsqfVF+l1+1YrdzMBQAlJA47ZLGBypy
         y6CFjmavJWnoRyBP0Z/JWde856hdlR/Qaz0Qaz48UPtIH73OYwpZAPdyIoNtePrBWfXl
         wd8A==
X-Forwarded-Encrypted: i=1; AL+hErELNFcE4p92iJrHZ6oELKFjkG7MycuwiDAplKE1yWL8R9l/VLbKXVKmcam1YbcGrc8iUYVqZvGNg7ARDtU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9x8z9U6venObFIeLju8qe+bFXoVayklnOFfaSFCCWN4rVNviry
	wVzfpGiZoeyuxPfRzFZiivI6FnAxMq0Du7Itx1xDr9psndCquMsZA6ktWVpbd6ozxhX2OWSqqFw
	k5iDUoHGBqeB5r/oWGuUJRARN3QGcKlo=
X-Gm-Gg: AZFdTZfAlmzO5IZPtkxo8g6O9bLqqmZfE1WcKxvD/z6j13McpoinwskogJoGTT1mB3J
	kvqDULQyJdLMWptQddcsdix9YXmVUkugps9e3CcuyIaNWWdMcBOl0sfOn9yYcM7AhNu5ua2yCOL
	QraS5iIhFTYUtTgUU+82JtKAtEYD5Q68DK57vbJCuBC5bMK+6lhn0Dm1kCiVdeB9jaRsMcAu1LT
	2N4JdTy8dHFXxL2Gb/+6sYTSGV6QWkuD3KuMRR1tiqnvbWdXp20q/pNmpCikibidRpO6/sQZlRf
	lieEh8MO3lZRWvJCU+oIJOJuRdofyrhrpHdcONSvgyc+G52BWnpOqsvqNjXrF7vHK/nC6YmFi97
	eJPsM1kFsm8hz2E3+t4BX2SXjt1VV08QNx54CrEIyh+aI3velHs1FS0KS+aIBi2iRLMfAAknn1k
	c0rn0u4l+rdy/AbWMnfnNgIJkI/0lhDCghRHawda46rTjTa1gihg==
X-Received: by 2002:a05:6372:45a7:b0:3e2:9025:5c50 with SMTP id
 adf61e73a8af0-41f32488a48mr1804471637.24.1796972269097; Thu, 10 Dec 2026
 22:57:49 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-kbug-l922-v1-1-bf12914249b2@gmail.com>
In-Reply-To: <20261207-kbug-l922-v1-1-bf12914249b2@gmail.com>
From: Manuel Lauss <manuel.lauss@gmail.com>
Date: Fri, 11 Dec 2026 07:57:13 +0100
X-Gm-Features: Aa3M54r_F2sSWbxFkCXVnbFeGOutNbspk1-y7BYKoasZezLN0TbEqdTuZfSK2cU
Message-ID: <CAOLZvyH7eXoL8GBJfu5C0gmsSGb+FmxzSJNBfW1eNNJSb0ViuQ@mail.gmail.com>
Subject: Re: [PATCH] MIPS: alchemy: Fix double free on devboard device
 registration failure
To: zzjas98@gmail.com
Cc: Thomas Bogendoerfer <tsbogend@alpha.franken.de>, linux-mips@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello,

On Mon, Dec 7, 2026 at 9:29=E2=80=AFPM Zijie Zhao via B4 Relay
<devnull+zzjas98.gmail.com@kernel.org> wrote:
> When platform_device_add() fails, db1x_register_pcmcia_socket() and
> db1x_register_norflash() call platform_device_put(), whose release
> callback frees the resource array and platform data attached to the
> device, and then fall through to kfree() the same buffers again.

Really?  platform_device_put() does a kfree() on the
platform_device.resource pointer?
What if this is an object on the stack, as it most of the times is?

It has been a lot of years since I initially wrote this code, so
things might have
changed in the kernel API,.   I've also never seen this path fail on any of=
 my
testboards.


Manuel
