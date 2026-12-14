Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253650;
	b=1tu3tpcnu0dsYGs87hpjiEyIr3/jYKmgaJASaC+xNPR4tKCC24qSxSFcm5UfuNvdRlAz
	 qY+5aJ+utwnjYJfeXM+KnQpg4MT9Hl8BEoWfnKM5V+wBy8xyZ5ts5FeQS9n83N46P4nnW
	 UJocjkp9Ay2N6NQi8L7r6GlNvOENNysy2/2rR0V+4FGcbqJjGySu1gucEWBdnhbch98qT
	 edfsrQLE6qFxVY/9z/vcyzGer8RgO73rKDMm0CJYx7gJNCf6mSZWpAOVigWhv0/rf1PT5
	 6N0Zng2C3BVdPkzdpmYcU82xlVvs5/QTZwf7JPB534viW1dAaoKGfp+g18qyUsV/yRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253650;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:MIME-Version:Content-Type;
	bh=9mEsdsgHYZpIKNvlscYjYknRZ7WLhb/qwo/8IYDY5K8=;
	b=O9kbaCr6kLcdyOzjVPksEjNK/8zM0LYL0BK8tRAB6jr37YolpLeDOdUqLwLvjly0elN8
	 kuNWYIaJYQy2bxWjei6XGfYJFpZLxi7Bk2g7PNLh1Dg/3yXscTmL/gaao4pKmnuD+4TWX
	 EnyoljhsD2En/B9Cx5dYms1RL5GcpiezqUKhcXkc3+lhecv6v5IQIv36SWrN7nMmy1hW0
	 TsUECkc9i7TMKZn3Q3qkD3turwrlR/ktrHY2nMPEZPXFo1XMy7Q34N9ukCrNrQJxenP6W
	 ut3JjwoUbz2ZlZot80hAKDAJXFvjL7qZpRKFtztdFWX7KKMXwA+Rew5YVvQEAtpQjeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KFb4EZ9Y;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=jfQDlqM9;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AB19606A33B
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:07:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AB19606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KFb4EZ9Y;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=jfQDlqM9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797253648;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=9mEsdsgHYZpIKNvlscYjYknRZ7WLhb/qwo/8IYDY5K8=;
	b=KFb4EZ9YGse8rTnFW09r//2kWezbBJHQoSpzf2VB6r1NQtVUY0gT1biAWMQeZ7ucuRnGro
	5cLheaEnaPHAbqh3/etKmDOARNJQA4OtQQtZ7l/uBzPQKCSUQOz1riC4xf61LhY2RLl0EL
	vZ63MJv0/ulF8eel7xRPrr0Wsf6nKQk=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-151-LFKzY59pNVSuOO5QYAijwA-1; Mon, 14 Dec 2026 13:07:26 +0000
X-MC-Unique: LFKzY59pNVSuOO5QYAijwA-1
X-Mimecast-MFC-AGG-ID: LFKzY59pNVSuOO5QYAijwA_1797253645
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bd857721e3so4552775e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 05:07:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797253645; x=1797858445; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9mEsdsgHYZpIKNvlscYjYknRZ7WLhb/qwo/8IYDY5K8=;
        b=jfQDlqM9UOGasYjqA1Q9XpSHZLO905c46Cxfvl4I9CX69cXUTa06BqftI9NSFT4/6e
         qHsIt1WD9EDLylShLcqMTYlUc4yskp/hAayU5GtHHPuZNZtXn2DNAttp0jCsrxoPR7MA
         r8U7uc32bawKsSG29Chbp7gc/0QDJH14R+RLD7FxUfQETNMfBLuKWQSsJuMBk4p2ffM3
         9+QReRCHhf0zl+n4inpZW7syi8ZqWR2kdo7+pqPJYBCI73BJj7ogIs/bwUAb+/ZBNIcZ
         /5YAZ/9lUz0Dh0Ko2aUD5cQzr33x9nF12ewbm2mNRfbgN+ED8vS5CvOKI+MsRV/jlQkV
         bKSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253645; x=1797858445;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9mEsdsgHYZpIKNvlscYjYknRZ7WLhb/qwo/8IYDY5K8=;
        b=tlYfmH/03A7t9njPDyzYdNMHvw4wwG87VBFyRSC2rUm8c7fgDsotV4BWNAAC/irvAn
         Q02i3z1HSZzBoPR4niIUeaeWj2ZTWOcS766WnNREQ556jyEXXijkWnnEfmKum3VOUiR1
         VI82TfxU1CePd/5yfLJ5LuVrFMQS96MME70mq3taurW0k/1Z6q8Bm9j3kiWP4dl28Csa
         xqxokHrrfddveGfMx30zY6q/8Ek1KAv8QPGQw1SLfmGHvhcsHLPvEbbO8CzXGnnnLuW+
         x3PrjXvP4n7uM/C5HLhGW++aQO2bAU/+2Zh8//fsDwqwuqMcCi5xPFfJr0oYd6WCfWnt
         ugIg==
X-Forwarded-Encrypted: i=1; AL+hErGqn4zENLntNZ87tEOj83vMlwDiezRPe+wBPmH/ojlkVL6l1l3fdCt+GGh+tp1dcktpbEOwZCDKN2rc+tE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/r4iwugbcPYoiI8noup/4g/q834xRm7jjYmLs1soRC3Pt9w/WK
	PEycNPlu1WgEf1AoWGTgni8NM7irmT60G5c4/D95rS9ISsT8VZ3t41cvPSmUfTAGYnAKScAObhd
	yJNDpODAcJgldqScYQx5S+lhWJassPaK5PjVacuc4zG6XkZQoID1LOYQ8fUebn67gWQ==
X-Gm-Gg: AZFdTZdZN4zaZZbzPXltF8nNY4IoUi0VHvqkPuqoK/by3e8RiJD3IaozTjiQj7MX6fK
	4eADilgKoVrnb2z9srvcnsxAGJLQ68ZkUwOA5teBLQ9gj4t6hR5zJsaU7+qrSLJRG1dR78iJqAX
	KKY7XsJdK0xwyCxZ/YVkeoBmYJj8UPP2tbdy8+MxTvs0wZAvDHUahou3oPUWuNa8KCU52wN5qb3
	XhagbB+S8XfHsTeQakxkpV8PyE/+rboUGS2GrJWqcuvz4qARHU71GENjmG0+Xa6W+jVx5iF6VYE
	L/1zBJiiqrkDPHu4w+2A0izCP7kMmjkH3sOm2j3AcnG/QiTpoJ9/RQbOjtOjXKWk6O49MXtlCBI
	Ft0edm+/LfxRHNpCLxH3DJG1Uc4JNcRCQMCGact/iEEOUCvGdqWbDjgFszTAB+2xd8fMrbqi25i
	0he+dQtBR5RyuwmodeA4A7avK38Bk95ckJRAbpNto=
X-Received: by 2002:a05:600c:83c5:b0:4bc:8888:bf00 with SMTP id 5b1f17b1804b1-4bc88d50b1dmr85819965e9.24.1797253644804;
        Mon, 14 Dec 2026 05:07:24 -0800 (PST)
X-Received: by 2002:a05:600c:83c5:b0:4bc:8888:bf00 with SMTP id 5b1f17b1804b1-4bc88d50b1dmr85819135e9.24.1797253644196;
        Mon, 14 Dec 2026 05:07:24 -0800 (PST)
Received: from localhost (62-151-111-63.jazzfree.ya.com. [62.151.111.63])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a70e0a7sm277720305e9.1.2026.12.14.05.07.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:07:23 -0800 (PST)
From: Javier Martinez Canillas <javierm@redhat.com>
To: Luca Ceresoli <luca.ceresoli@bootlin.com>, Phong LE <ple@baylibre.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Andrzej Hajda
 <andrzej.hajda@intel.com>, Robert Foss <rfoss@kernel.org>, Laurent
 Pinchart <Laurent.pinchart@ideasonboard.com>, Jonas Karlman
 <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, Maarten
 Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David
 Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Julien
 Chauveau <chauveau.julien@gmail.com>
Cc: Paul Cercueil <paul.cercueil@bootlin.com>, Nishanth Menon <nm@ti.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, Luca
 Ceresoli <luca.ceresoli@bootlin.com>
Subject: Re: [PATCH v3 1/4] drm/bridge: ite-it66121: check for read errors
 reading IDs
In-Reply-To: <20261210-drm-ite-it66121-log-probe-errors-v3-1-aa52866e5416@bootlin.com>
References: <20261210-drm-ite-it66121-log-probe-errors-v3-0-aa52866e5416@bootlin.com>
 <20261210-drm-ite-it66121-log-probe-errors-v3-1-aa52866e5416@bootlin.com>
Date: Mon, 14 Dec 2026 14:07:22 +0100
Message-ID: <xlv1ld5snh85.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Luca Ceresoli <luca.ceresoli@bootlin.com> writes:

Hello Luca,

> it66121_probe() calls regmap_read() four times to read the vendor and
> device ID registers, without error checking. This leads to silently
> continuing using invalid ID values when any of the reads fail (which has
> happened and is being fixed [0]).
>
> Adding error checking on all 4 regmap_read()s would be annoying, so switch
> to regmap_bulk_read().
>
> [0] https://lore.kernel.org/lkml/20261105-drm-ite-it66121-fix-reset-v2-1-02039d66af29@bootlin.com/
>
> Signed-off-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
>

Looks good to me now.

Acked-by: Javier Martinez Canillas <javierm@redhat.com>

-- 
Best regards,

Javier Martinez Canillas
Core Platforms
Red Hat
