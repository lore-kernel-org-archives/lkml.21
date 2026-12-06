Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796565134;
	b=KswjBiFWYa3zBdd4QOJtaYYW90w5Fz3UsW+2TWMf+0Fv0ryFxKMTKveHiVTgD3dWkLcO
	 GZWOj0HlM3kBfvXejYiQXP4dl5xp5+VdUc5rZeaEDm7sMPDvuJmeus/TZ3zUpap7800W8
	 eOD3VpK6myqyoAxkrbgeJNJzg0XQc2BdsJBRtGnPUdCt5DCtAXblauks3nHEBB38/MobC
	 Vmvek4lkF+HEZirdnmFQ1Z4HvEV/3rrXgEKFfJN9xQaCWH0lqx3XeFcTbJFp7iTI0yHW8
	 qkuobCzAeQG3Z7XQsbbdf9m9MBsQXG2Ote4cI2MS37Hi6Bk/5vPjgSkSg4Q7atYn0hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796565134;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=5D6SHiixSRkUTGTYp+OVZPiqyP5C/J1QJJ43NXm8MLM=;
	b=z5DcxWY1REZ68+OmavXguzas9GiMW4c9Qf0HXsn9zcc85vDpdcJvcG1bnH5Pp3tK1h+O
	 eQk8vCU0ORd00aZvOkqoK/7pLf+aXwy4H/cAnUXWFEsILkW/GhklfZ440G3I6bLhWkIbo
	 ZjjafaYulzfQSnWePrlS//FsSLg4AfF9MnFMdxEb0LOrt4i9o/4OzEcHI6q8LrqRh76j5
	 VOacN0EwRKw8XSv2lVH93jZtYh/MZuLVHAy65dmryP/S19ZdPET2iR1EA+I3vAUe8f1Mx
	 PEjIVIN5HxLuSZgbpZiEA1df+O1Is86H+132oF+/MVlSyyEllKjAK+QbQPvLjGQgbsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Bju68uDJ;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81BB1606A322
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 13:52:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81BB1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Bju68uDJ
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c526cd606f0so241504766b.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 05:52:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796565133; x=1797169933; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5D6SHiixSRkUTGTYp+OVZPiqyP5C/J1QJJ43NXm8MLM=;
        b=Bju68uDJlkrLCQ5X6sc2oN/aEKZxBPaBliiJijuqn2svjGfm/yQpBdi2Bo0/9UV1EG
         SMA+IRMqiK+aMH94ZEx2Wz/k/ymY0kUSJAERT19x9pNu1BfvCzeqF16wsUs8fs/icq0p
         muaUVgql9+FJBeXHsunvp5JsHKx1qhadXsU7ROSaCeu6hW+78ITl1jGfCRqr9h/B4u5q
         3B20mPL3R3jRvuQPrw/AxhdoJn8z0S7NOYNklVgaE6CUfsSNJh1ULm5GKzQkaA9ofnRG
         r91A7YJsQlRzZrncE3fVbNdhMObIq9DDxpwHJDFp5EIh4ja9vEC1FEkyjUzD3YcDj6D7
         aWxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796565133; x=1797169933;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5D6SHiixSRkUTGTYp+OVZPiqyP5C/J1QJJ43NXm8MLM=;
        b=OZpQy9y65ZXxg81aTZJ/P8TDKOoNv5Ua2OzdjFK/xWlIn+7+yZUmvmmbpxdVLCELAC
         q+W81SDdM0AzNyE2tFkdegRmzBeNBUfc8gPONvw+M/RBYepjthHkg04VeUoAeRMO+3uB
         RhuOulElMZh1Duu1OpCfocXzrcFhq8bN/XjGN9KJRTM0aHNHimF3SR5cP6L1F6X7T57b
         Px5fGbYaF/DLR39/ZYpIGn5Pu67EdtPSw6vs1Rm0/L/s3JdbEYBtIo/8V8Bqi7cJ1Kwu
         Jffj2m9SCmvrKGucS3KUYYFkMZCEo6ulGhqLJVoTqwluYjLFE+Rz2/64q35LAYcTmJe8
         oMLg==
X-Forwarded-Encrypted: i=1; AL+hErGebyLHd4c5WYXotlzM+mXdsfGMdJzovCvgMKfSUFXR8zg8fp7r3f64UAblgG3dF46ZJTDCZIUhE7vURPc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8XDfGLJo8PDmFvyOcYlhdjJJbVWrqY9KwI1KOeXhr8UQ0KghfM
	ZLj6iFuQgDIqOwoEvhzRRpKG40NAyWYdw1SZExCnrIagjliQzIU7r3ul9W4j6C5hMQ==
X-Gm-Gg: AZFdTZdnYZza1nOWnE1+dtsND1I8bamZLfTzSEIYaocJ/Zoif7IGn0bnZA1oTHczbFP
	8tx4k1NaH6ZOFJsMuj+cml8LOONU3zqyx/FZ/OgddLKr4ml0/Uz4JTVK9+yBg2rFO5Xd5mNVQhY
	FaE3lOEkoe5fd8/3/qmDwi2uVzUT5/hwRLPa4+X+4jtkfTpzHIczAJe5x1ZNM5p+5AOuBN4NORG
	oDqUsCPVr44WipxuqMceUvsBsz0yfY842Ks5A7ukJvgkgFoHBGipmwVp5a8vu9jidUMdFMLn7+b
	H96Q8dOYeHBNRgOrbX9QVaDIPSZMMutRNyvA62jDDm4AEy3Ac3ByXMEVaaV2XoE5OLmeL7oSArW
	/B7m0O/CJ9npY/jcFmQTWRbHn+GU+3Bmv+/27a+oV4lceKnldASFI26dEMvm1S8hpoDjr+R/6p4
	GRL7MPhsCTKA8JJUSjHIh+QZU6a/41eshB+4TNUhvjAb9ta1+pgg6Z5V59+bHKtEOPqcxgDcRQZ
	UgM5zxiOBzIiUXLLiYAxujT3Qjc49H2PHgcmaFs00VK76W1OqGZWh08pFF3n6nvcvTaN1+jbWkY
	EKeZL3sjvlJTrGnoBigdTSP/JWHCsNJY98Q523DnyrlxZb/FpUnDzV6JeYteh9Kfi+iYmKDEZtF
	uECoQO9/RodThFwi7G5G/k7zoqJqAcH/bD1pApKY/gS/C5MC3dTt1RL6aDJb3Tl6PY+GQWPKBKI
	7k7rt6gfdDIAvxvyjVik38BXibUwGahbWyeB8C1yTMthBmGIcYl+fqPw46H3xVIEhWCgxwuYDgv
	RoWU87XgeA1W/RJz8//EX/GcDVuzEKzDNjF9y//vNsbQ4xfk5ySR8/6uVXz7RjZDT6MVGgZ6sCD
	tZ0JSEzh4s8jNmWAvDQYmeaHeQYm6Iy/FajfEfYp3eKfU15/BptAmWTzezBIh/py
X-Received: by 2002:a17:907:3ea0:b0:c50:aa10:d888 with SMTP id a640c23a62f3a-c52624bf93fmr405566266b.40.1796565132916;
        Sun, 06 Dec 2026 05:52:12 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff98b.dip0.t-ipconnect.de. [84.175.249.139])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3b825csm338142166b.43.2026.12.06.05.52.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 05:52:12 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: lee@kernel.org
Cc: amitk@kernel.org,
	thara.gopinath@gmail.com,
	rafael@kernel.org,
	daniel.lezcano@kernel.org,
	rui.zhang@intel.com,
	lukasz.luba@arm.com,
	priyansh.jain@oss.qualcomm.com,
	lina.iyer@linaro.org,
	edubezval@gmail.com,
	quic_rjendra@quicinc.com,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 09/10] thermal/drivers/qcom/tsens: Drop __init from ops init callbacks
Date: Sun,  6 Dec 2026 14:52:10 +0100
Message-ID: <20261206135210.3803328-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203195529.3063246-10-lee@kernel.org>
References: <20261203195529.3063246-1-lee@kernel.org> <20261203195529.3063246-10-lee@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

On Wed, Dec 03, 2026, Lee Jones wrote:
> Drop __init from ops init callbacks

On an IPQ8074 board (Xiaomi AX3600), unbinding qcom-tsens and binding it
again through sysfs oopses at init_common+0x0 on 7.3.7. With this patch
backported to 7.3 (the eight callbacks that exist there; 04/10 and 05/10
are not needed on that tree), five unbind and bind cycles complete and
all thermal zones read sane temperatures after each bind, with nothing
in dmesg.

Tested-by: Julius Bairaktaris <julius@bairaktaris.de> # IPQ8074, backported to 7.3
