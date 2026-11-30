Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796025671;
	b=H28LEMXeX/YvTqVazV6qgM5Pw/YT/JXdWudA/B728/pXhd2qzQOQYeCDC2Ae+7KqxaQL
	 p9XYWiewjF00lS0Oz0wbJFBij17vpedr47GcDC2zCyqqNu7bpzNfG8xdA7M0uUd/yJqB1
	 uEqA9En0XByr+cIyqX1b1XiVwBJH2mGhAPRMKwGvoQnsXcNkU9RjPyrTjEQk7MtKjCaBZ
	 EahYwfMkXYBNxwFRJC6r34BQ5NW1+gDRqMco0kS46SOrrvOrV1nzFx0Kzx4d0yMU0zbXH
	 kXkPmQz+BEygkS9TRZCj/H5Ts6EA+VYQwH4I3nnl8MNFHQtiMMpQER7rsH7aUWdTLUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025671;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=BC3/cguxOofAUOGj6HnJ+e2u92rc/r/ol4MeAvmd1ek=;
	b=kmwiR7U80zYly08FiRLgyKqvHZwH0OH3vg/YFwKYq3sRBIQXIPpbCotjuAgt1mcpI7B3
	 /5J1kPxQsMwvAssf29mGH9OubsBMVGMafIREh+L0pOelNnC3QtecWAqNkLpELahClC67I
	 eIEfGN9laBgCDqVo7r0r0SuOdFPXVR7QVRZIdtJjjs0bxH6Nuxoikne4WYi7ZOmyhkqjg
	 SpqseJmH0WmmsdT2T5a2gp+VzLd7wNWWN014mskPSfu2vUsnLxk7LwgAK129jkoCMLTSt
	 rPEv34WuIj6QxGdjDiQ5Ix+9399W2mQdFkTMQcwpL7azHl8r7XAPFJUbTXfwBWmyF4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OtCzI3Js;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D090606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:01:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D090606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OtCzI3Js
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b596afb4c5so11832339a12.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 00:01:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796025669; x=1796630469; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BC3/cguxOofAUOGj6HnJ+e2u92rc/r/ol4MeAvmd1ek=;
        b=OtCzI3Js/EO8ku2XMaFS904Y1ekW4SQBKIWn6YF6YnNtlea29DsZeMTgAYW1LsUuAn
         PRFhVyrFlzJcj/bBjcAxjFyP/oZgD2lZ9RvU27Oa3jsLIMMOsj87O97NgheayXuM52Y1
         Cnr+EkC3vgCnfGIlGDisiS/ZbWQq6C1XAxeWb8/FMRk99oKr+wQLYG8vfU+QgQXQWsjy
         PzlWSQ7+j0Zr1VujJNeepNYbn9UclriibV3enaYlzgm4a0oLwERKzxbIhsWtq39wLoPd
         AOg4MuHnYIvwtCNoUPD51ly0EKDpaad67LeuwnFCvDviFhxiJ5R6Bl94zYrgfNy64NTs
         996A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796025669; x=1796630469;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BC3/cguxOofAUOGj6HnJ+e2u92rc/r/ol4MeAvmd1ek=;
        b=Yw7P3zp2FOdKpH4TQcknz4x3m3i9VhsTohRQY/wRhE3bf9uoWuytznetUyAbnUYEHa
         N+CuuTcySa4DAnMFhP7PJk7oJ0E0UO2swXYQzHmZKfjQAggEx/bRIxeg8MphFRXpL/TB
         E0IPUDu4fslL4pAvNUrhIUqupkWRUfcnH1R+C3nz19s7H74vJxfkrjz5rtrb7m1/WUZV
         ygVAJuTfNcGkxQMz82jP9yCKCLaD1zaE9CyQhARY7oLc7ekNk1sK15+hcdY3QYlJZt/4
         SbwdcpZ5pmaQFLa5ci8YMmVPmTqm7C25u5DIIm5D5odyeMscCuhfonSU4WTuDNf7yDn+
         /8vw==
X-Forwarded-Encrypted: i=1; AL+hErGhGJsBzoCAj38B2GoYMS3WWHoCkM+qOYkw1358uL8ygPTUdB08VGJaosyzdCiBsiJVNsXqiCkXP60fWrg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9sI8D0lddkcXMykHAHp4jfj4+pr1tA7oUGUSwb1ez8aqetbwKo
	Jd5M3qh1lihzvuC102GlDla1nKRJXa9jM0sV0N8UxWcv8/yL7cAKBLDr
X-Gm-Gg: AZFdTZftuRV+jWxqr7z9ovq7vbwuiLFm+idHkliEyrA+nyaR2TjTBQ6z9LB9tNO2t8S
	rNfzzV5UuzCsDNhCK9lZ9sFM3HDAIdtDszNiB+SgDardJ2BcKm6O/0sQJwtFRod2Q7obOVfpU6J
	TidE99+qkWt3VhtQumgSdR+1mwsb0mZTYCBivWwj6ZXNEgtkSxdymC5LtH4SSWQYUbOMPNEKqcd
	3JuV4f1eOdtFrHxijUr6t2rZOXRGMfWtxXvEfCrwPL6hJgzGdiTNO3BdrZv1XADBdg2zr0bzyVV
	feE3SzLks1Iwc+vT3hyqcRL75ofxMU9urPQTCdIIazPB7JkWbnOL1eIrJiU7Wfy3eLqic4NBPUx
	yDLaXYmmwFX9B9mKK9G54LIgJ9H5kD3bPCN4ezoAdRIp16yNgYPIWUFh04jZEZxEZZZP4tyIZrZ
	dtekVcuzEFqU5OSyFCvh3tDZtzUDSnMZZk101csdZw3Tq2TzLs60ps0FH7/TfMDp5vnT9tlY2sX
	GBrO2Dhg6bvsAMq7yRh2Jm+nW/Q9a+1GRD9LV5fttrCdhr3q9EC1gcYoiu1psmvq2Y3Zn+GC+JM
	LnbnCE4fOsz30vjWETd1lLHU
X-Received: by 2002:a05:6402:1ed4:b0:6ba:7eb0:a289 with SMTP id 4fb4d7f45d1cf-6ba7eb0a426mr17319493a12.12.1796025667895;
        Mon, 30 Nov 2026 00:01:07 -0800 (PST)
Received: from owl5 ([2001:861:3201:3d10:2ed4:4d4f:5c90:9359])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6bb989eesm62476951f8f.50.2026.11.30.00.01.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:01:07 -0800 (PST)
Date: Mon, 30 Nov 2026 09:01:05 +0100
From: Gary Bisson <bisson.gary@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Matthias Brugger <matthias.bgg@gmail.com>, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH] arm64: defconfig: Enable MT7921S support
Message-ID: <aw0tQQ8YrTJzMAot@owl5>
References: <20260310-mtkdefconfig-v1-1-717eb3e6eea7@gmail.com>
 <177850089272.133673.2886390087848759794.b4-ty@collabora.com>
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
In-Reply-To: <177850089272.133673.2886390087848759794.b4-ty@collabora.com>

Hi Angelo,

On Mon, May 11, 2026 at 02:01:32PM +0200, AngeloGioacchino Del Regno wrote:
> On Tue, 10 Mar 2026 16:52:12 +0100, Gary Bisson wrote:
> > Enable MT7921S which is the SDIO variant of the MT7921, also called
> > Filogic 320 [1].
> > This driver is now used by Tungsten510/700 platforms which are now
> > included upstream.
> > 
> > [1] https://www.mediatek.com/products/broadband-wifi/mediatek-filogic-320
> > 
> > [...]
> 
> Applied to v7.1-next/defconfig, thanks!
> 
> [1/1] arm64: defconfig: Enable MT7921S support
>       commit: f86e8870547299cb6ee5b8c29d7e35d942b4bc39

Do you know what happened with that commit? I don't see it in master
yet.

Thanks,
Gary
