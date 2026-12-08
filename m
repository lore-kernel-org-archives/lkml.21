Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721187;
	b=iRhZUcCv05MyhmD77mP6sLVSmaF3TDjzc/LAEcEi0veBsC2SnbhVWqw0772SKqO5zM6m
	 jVMePSj6Y8Ecvdfm1ydoWnaWJPgiqx2vRurAvXNakPkp1tmKMjJLGUnMua5OyUnQpkt3/
	 fTbsP7Q2rrSkwtzHFTsbxmrucxO+wmCFuIuQr9egKzJjU1TnPlYHxF9OQNneQEZ1GZi3L
	 1dgdMbXc76Dw2oDrFjA4Lk13qXWD0nGzG0rGxd40Ona7ub+K6xAR++eM9UPNhFchET/YQ
	 vlC86WGBQSfo6qtkZmuVnq+jvZhQXEEIKkJdRWh7W9Pfb/zWeTUEplSR66T7dim74Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721187;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=aWVUOtqyJf1ZOSH6G/kXJxmWgHVYsLma/X6M0LkugZw=;
	b=HFb/+pye4m4ajEm3iEQoXnHrVw6K04Aap4MM95URGudYw2tFRBOvaraOEjkMxhEkuvrW
	 FT12SOcjT6IVh0Q1pAMnuPWLdth3HOGM35b9SzpQltsJq0P1DNNJBoajuDVF+dbuFnCBj
	 UrLQxsFeuE2+HdaI+XVhmdm8uAy5JkeCSacqbJECtDnHP0YRzQX6ocD8lpFE+poHN/m1z
	 p59/BPlqWyuX+G5QJpPSSU925PssZfBb/rXcwnx2UuW6UituKXH3YPHSfi98wakh1aMsI
	 cZeAs96wpycOnmx4WKJ9AF+BtadcBfFYudrTiPluTEwXTkgWqdWBKfZsDC768djVaDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fu6eRzcb;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0064C606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 09:13:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0064C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fu6eRzcb
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4c84abcb549so3564012f8f.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 01:13:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796721185; x=1797325985; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aWVUOtqyJf1ZOSH6G/kXJxmWgHVYsLma/X6M0LkugZw=;
        b=fu6eRzcbiqTiJ+oMPan2s7TyK0KAb+hE+GEDg4eBTJEWNZTiK9WRnUAxvb3f+I6lyb
         FnofLuoJYgWbXTsJQ7BI8YxKGZpgYyXHR49KUHd5Lb9PhK0vIt8x01zir0P9DuIXGIYI
         //kikvmnQSUj8E9nygtLMS+MdfTVc3TH/TSizZvnVZ9DmJKf7/XATNZnzooirJ/Enyk2
         IhIokPAM2U89+ueR3WY/lE/K4vEjZxabePMD+muZ8VYnmW0DDQ/WOWn0+ODNJ8ogPDkS
         U6dx+N0kP9PZChzabS+uWja7Mcanp/lHKzuE0W3r7f62rFwWlj6bV33y2FMNtfA3EH+O
         APzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796721185; x=1797325985;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aWVUOtqyJf1ZOSH6G/kXJxmWgHVYsLma/X6M0LkugZw=;
        b=vgcswU99MmHjMv03Yt7oki0TArD9FfNg+jdw5peR/GubkXpTT4yHWy5ZcQ7Ie7fqwX
         dnt4Z+pkeZxICDW2s8N2fkfQqCLQTZaSj825F8IdoVO5hSREJC3sMBOzX0Fz7HnAsMO+
         Whl9l62cX4s8yJ845BlW6Z7zYSi8Co6ghaI6nqbPR8IhJ8e29nXTnEZfRl/Xq5lJiTTh
         TnnFnvSsjVWcURMzZEvq/Nu21KeEtI379MB/T1LBS7G1JWSfFWCB54nZuWfxll/Q/H/r
         F0oDhUoQL6SD79FJGvUMaQXwAPvOJySD7NEixj9hyV6ozcRNf4eVUkj/U2bXK2iJDuQI
         Kdtg==
X-Forwarded-Encrypted: i=1; AL+hErFVRUxB4laSZVhvNbxpV0EAQ6wgbfLKEqtJRx6XtWCYUE6M1p7B4rCPeRI3evBOSLA6PyC1P7wX8vL7Pzw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjMMsgpg79K5sYWirc2lQ6gZutRFYunHCcH6We8V+Ec/NBd3Em
	ab2M2bkt0SWzJ+kWBNHCxulofiowg2EJc0Y3ae3GQHMi5Kdr5JLz7C+c
X-Gm-Gg: AZFdTZc7zTmyC6OALMtcvULp7fatUAIwRtM9gxPH78yRXIK7PLjtByzR9Hq8h8Y5oQW
	LDYh6YDddPM+014ILXJir2sLeNF+4M1EM1mDSfdEx4vBzvtRgvLvEhgHA42JJEwjlK9lcvPrVSD
	6RxAVszTtyGDB7a7lYn4CeDk//x/ZA+4LYiM7az0OiOAmM575+yZ7zQwx1he4gGUBPmJ4kYzcEo
	b50q7bFfS29edJ69vui9ajrAN9zIpNUwkFXVNw6WfnrjG5FsJxv9xJ21+s3eEn0ZDJg7CULo4Gu
	+Hgkh0q1Qb7ZltWCiBo3nXDG5WgPRugftoTcuv6uN01HzAFhaDP3FivC6Hyhi+oos9wUELlZMJk
	GatRpiq55zUwpNCA4qhvQwh1B9OQ+KH0rJzNLCWGmJiCdGQmZ+u+5kVx4acfkmDkf/mBVNYLmaQ
	DLQJLiTdbEPwkDXx2kne9Caj8bVfPtTXmd3vwWlrvkKqktVNjlMWfdc0844rEeeSoWJP8kl+bch
	sozcTzUgjjgZIsEbrBSkBZX/7SC0cLV+YC1XiT79bCvFvbqkpDEJkRGEzJyBxvx1oFxHgZopYyh
	ua2qb2QkmMBjIDoGpUj34DHn22sgJoElqdBc6ZvWcZ6EOWtRLP/C3z/n9lbaF7kj
X-Received: by 2002:a05:6000:601:b0:48e:6812:5ef1 with SMTP id ffacd0b85a97d-4d1e9379dc3mr27361142f8f.25.1796721185166;
        Tue, 08 Dec 2026 01:13:05 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3c0sm30513919f8f.11.2026.12.08.01.13.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:13:04 -0800 (PST)
Date: Tue, 8 Dec 2026 09:13:03 +0000
From: David Laight <david.laight.linux@gmail.com>
To: "Geert Uytterhoeven" <geert@linux-m68k.org>
Cc: "Graeme Harker" <graeme.harker@gmail.com>, "Finn Thain"
 <fthain@linux-m68k.org>, linux-m68k@lists.linux-m68k.org,
 linux-kernel@vger.kernel.org, "Wolfram Sang"
 <wsa+renesas@sang-engineering.com>, linux-i2c@vger.kernel.org
Subject: Re: [PATCH] m68k: delay: Fix rounding of short udelay() and
 ndelay()
Message-ID: <20261208091303.7b0dd369@pumpkin>
In-Reply-To: <b7efd7a0-640f-4e41-9558-4e4a83cc0755@app.fastmail.com>
References: <20261207183029.02ba4658@pumpkin>
	<20261207193340.1754503-1-graeme.harker@gmail.com>
	<b7efd7a0-640f-4e41-9558-4e4a83cc0755@app.fastmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 08 Dec 2026 09:26:15 +0100
"Geert Uytterhoeven" <geert@linux-m68k.org> wrote:

> I2C:
> 
>     drivers/i2c/i2c-core-base.c:#define RECOVERY_NDELAY             5000
>     drivers/i2c/i2c-core-base.c:    ndelay(RECOVERY_NDELAY);
>     drivers/i2c/i2c-core-base.c:    ndelay(RECOVERY_NDELAY / 2);
>     drivers/i2c/i2c-core-base.c:                    ndelay(RECOVERY_NDELAY);
>     drivers/i2c/i2c-core-base.c:                    ndelay(RECOVERY_NDELAY / 2);
>     drivers/i2c/i2c-core-base.c:            ndelay(RECOVERY_NDELAY / 2);
> 
> 5000 is rather large here. As this is just used for recovery, I am
> wondering if using mdelay() and increasing to 6 ms would make sense.
> But most m68k machines do not have I2C.

Aren't you mixing us and ms here?

David
 
