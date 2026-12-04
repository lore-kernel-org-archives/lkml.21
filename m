Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387939;
	b=kNT8oWFo/PnNUkFPN+dsp4l+4nahHtHtFgCpqhvzjtj9Xi/aIJW+exOSTSexTnSOYcwC
	 nY9CPMNE4Gq+YmBvxKeJgKbFZP2USS+kn/txNzhRjS8P9mn6LddvvHmbYNApHhhTiKBky
	 3ZiOvoBWVy/Hbh5VtjZZ8WGnUQDiHqPw9x6zoJ7Nnt+J6nVVA/1yOx7ban/3/5MYhwibZ
	 OLTAxs0c06hZsNuu+XvHtyNYk75ZrnhmKReibOYrvZIozG5g4nOJ5vojQNe1Rs0jk8XVm
	 cFeyEvAeslajaM5UDFkDlXkwv+72c29b2qOacJmplkBh7aM7aMz3G82TJELayIy3ZUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387939;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=KYMFnnYqi7QdTiD9BQcDYSe+jh+1yfPApAhtxyK/fTQ=;
	b=h3eiQWLCX/PO4hyQff7n1VXXoKF40GQF5ZpFzfgv4mCPRgZuvjN/rZUg0IR6FdvL6QtJ
	 wZCqX3lVPkLnaobthzHVxifIc6ItteWiMjnPN5bMB87f6vw852rQJaC/jRRjGl0WUOuC/
	 nHZ2i+x9k8azFiYRxHmzFN312t/PsRgNHCWE6G2fhuIVHQy7EncfXrltK5pNX8tEtOrsR
	 NGnMghFYUAZYnVdGe/B1yNllDKqf1sCZxpMNirQJgLY1G4363qfpNrepnaXMTIuLcvrKw
	 V/cufWa22sJy2K6+18evIRFUd5VWjhZn1+ESaZTMsv33YVo7XouCDTVwx+CDwaLKtIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OPNCuccP;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48929606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 12:38:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48929606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OPNCuccP
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8a06e79e152so459458b3a.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 04:38:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796387938; x=1796992738; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KYMFnnYqi7QdTiD9BQcDYSe+jh+1yfPApAhtxyK/fTQ=;
        b=OPNCuccPS+sq+VBNvvyP7OJzI0C5ia06jKyNOE8ivmFi4xgT0C8MyzHsTJnIt/inZa
         wO8EEaYAS/WxzYHmHCHl47auQ/XrKiQPx4m4JiR670fEb2r7746VdB7+UYuGvTUP5C3g
         ZkWTisJnqiyHTqs/iwAOmEcp32dTjILzYNJEBjLeDkhS/rfVKTwQy4/xG6zZEEx67WVY
         Zu6kNSs16p3DOYGjqHgD5pDcqzPpS6w+VGQHKPrn17jt3GWmCmL7riAwOz17/uRFxtTE
         LbG5iwPXD2FYpbBkcLOAkxR7bo0GJFmpeBXUXdxjSfddSFI1c9KjaOMSm3FhHc3Zmq1X
         J1ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796387938; x=1796992738;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KYMFnnYqi7QdTiD9BQcDYSe+jh+1yfPApAhtxyK/fTQ=;
        b=GZfukK2tPe3J4Mg+GUYQ9+MBUzdlPxYy2HgzQiclgcLvJGdyiTKQ+Tw878HgAH9Pi+
         3JTmlqqfJwvmH5YAVTdlnPw2DTbLCvmWr+tfxrhWSWNFMnmU7Vh3FjTAIoc0w2BB9CG5
         uM8xo6nduFU65+heWa1cxY2vlIIJ/JgR6ow6kFZSXQVx0t8Yg4DRmtpD8osFktD6WAR/
         kQsigkF8Dji6IdBUSxIvKDp2stsF2PJsLusvQvjjD086skj5NzPIp9jeL0w30uKUDkTk
         trM2CU0In9PEP3u7MTm7RntEx463koORNKFkVJCSLj5mT5iNzER7/GdLY5Fcjd/iiKb7
         fXNQ==
X-Forwarded-Encrypted: i=1; AL+hErG7UFW9igqKgd4Z8i+mSNT2gb5n8mGek9BQYzZHuCD8csWftIgDNAzQs0i3xoSD79G9GTgr0An3QgYNlSg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGkXo5mAFdTwc38vrVhXkn/+Gsm+j31rJkRNJJSqtbat1Ph427V
	E1FOUgURgkMYthpyWzScaA3auNhVY5+KUAzl0R7Url81YLcYmIOY8iRI
X-Gm-Gg: AZFdTZfbxgqDv0Nh+iBaGhmdGwsg5kJuLkJt22yLdgBc0qJqQ9yFKIYd/Gmqjp6nPky
	R5g323KjuoofRO3+BoZ0g+qtHiqvjM6QFo8pyoUnAMKnnsztFxC37Wrhdsb2fNBZ0vdotDWDbMQ
	s3C6+VYe7e55gyGkX3ikrX7zrrPXHQ3yIsWFQbdUt+G2Ec/IcTU3ovvGymR2ISb2r28Qx127Qkz
	Tpct29U/JwZC56iR3sb/hHN008OLALUekWe2qX57dMqs6myo0LVIDQbk/TRlT+wATFCliuyq3YK
	aStvyLAP9qlzVhA2Pu4wq6nUewOuVw38z4siQsNPEc9rZLPxlWZl+JuGk7TDsiV3aCnD6LFp0lk
	oQz3Ke3KqCxvsOwq4qot5rU4UK2Xa4dzYOXSx4rBnurVv/04YMRUMVUu7Y8pMcCIsHoly/qjR2Z
	N/1LvySli44Gb3Jfz30b/CC0L5ZipevPg/72RXAARrfL/VG7tWVnjqvp+0l0C3vOlZ98aQMa2Zl
	VJeomAeOBmQ1CnFxcgHFxKNVqcFQDOq4hu7LMMHrh7Xq9aeTBlAKdrEfwyXo10Yc8stjtfQHlTt
	X5LzIzcPekLZ08ZBDv4hKOiY
X-Received: by 2002:a17:90b:2749:b0:3b4:c66d:262e with SMTP id 98e67ed59e1d1-3b5e06723a4mr1343302a91.64.1796387938510;
        Fri, 04 Dec 2026 04:38:58 -0800 (PST)
Received: from duge-G3-3500 ([138.199.21.246])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d9893asm9183919a91.16.2026.12.04.04.38.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 04:38:58 -0800 (PST)
Date: Fri, 4 Dec 2026 20:38:29 +0800
From: Jiayu Du <duge1256@gmail.com>
To: Iker Pedrosa <ipedrosa@redhat.com>
Cc: srini@kernel.org, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, dlan@kernel.org, troy.mitchell@linux.spacemit.com, me@ziyao.cc, 
	aurelien@aurel32.net, pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, 
	alex@ghiti.fr, p.zabel@pengutronix.de, devicetree@vger.kernel.org, 
	linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 0/3] Add read-only SpacemiT K3 eFuse support
Message-ID: <5mpfpf72pgxpouinr2y77npdkudok3tdpdwtrsnq73fdi4hlg2@j5esbwqralqb>
References: <20261129144250.3212056-1-duge1256@gmail.com>
 <619edf4b-b708-4f11-b5e9-03668e3a0c54@redhat.com>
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
In-Reply-To: <619edf4b-b708-4f11-b5e9-03668e3a0c54@redhat.com>

Hi Iker,

On Fri, Dec 04, 2026 at 12:57:02PM +0100, Iker Pedrosa wrote:
> Hi Jiayu,
> 
> On 11/29/26 15:42, Jiayu Du wrote:
> > Tested on a SpacemiT K3 COM260 Kit. Both banks returned the same data
> > across repeated reads and five unbind/rebind cycles. Reads from the other
> > banks returned zeros. With the separate K3 thermal series applied, all
> > seven temperature channels resumed reporting after each rebind.
> 
> I'm working on SpacemiT K3 enablement on the K3 Pico-ITX and looking into
> the SoC thermal sensor support. Your cover letter mentions testing
> against "the separate K3 thermal series". I checked the archive, but didn't
> find it, so I wanted to ask if it is going to be posted upstream soon?
> 
> If there is a public branch or an earlier posting I missed, I'd be happy
> to test it on the K3 Pico-ITX alongside this series and provide a
> Tested-by. Otherwise, if nobody is actively upstreaming the K3 tsensor
> driver yet, I'd like to pick it up and coordinate so we don't duplicate
> work.

Thanks for offering to test this on the Pico-ITX!

I'm working on K3 thermal support, but haven't posted the
series yet. I've tested all seven temperature channels and
unbind/rebind on a COM260 Kit.

The downstream driver is at [1]. I've asked SpacemiT about the CFG
bits 25/26 sequence at [2] and am waiting for their reply.

In the meantime, I'd be happy to send the current patches as an RFC,
with that open question noted, so you can test them alongside the
eFuse series. It would be great to work on this together.

[1] https://github.com/spacemit-com/linux-6.18/blob/k3-br-v1.0.y/drivers/thermal/k3-thermal.c
[2] https://github.com/spacemit-com/linux-6.18/blob/k3-br-v1.0.y/drivers/thermal/k3-thermal.c#L242-L251

Best regards,
Jiayu Du
