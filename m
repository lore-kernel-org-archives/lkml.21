Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796850492;
	b=zBKTkH/jeyPRbI+ig6N+XCqGYhVPeRqMSY5Q4zz0iHJHWSfAmQ0FLsltNGMta+2e9s4C
	 rzLB4jQkyLi+Or1I48FwDQIVA4nwp8t3pMt2eoLy0dWltsEkZS28b4hqfjL94bWGSRTTk
	 LmlQumdWV8kesE0qyPmEJSqE2elJ6Q7knU+Kb6Hk633nRffrjXMB0YFAQK9e22OpuxonZ
	 i9WD2YYjwguYvrR0raDzIjqGIf7HjNzdJ4wvTwaE/slTrsw+QROYY1a9Q251SlUwFlULv
	 rhl1FWVGY8iNYTa4iwEWyFFC03t5yzLFdPBOO96o6zfrDQpj2XKKkDeDdjcwWDuDATw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796850492;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sDkgoxDISV40S0vWuFwNdkbCBHOj19Tvx8BmXNnuKHQ=;
	b=ToKQ8iSNvBu+5NshelkVdqbLj3y8Dsbk11Fa+6u2kP9xJkHpdowI99+kF1CSdrw0KeFB
	 nOOXYYYQtZbLgF66PpLjUk/aj3qY9456xPpoik9NkQvxofSCCsUIOy/vzAuBYx+GZVB6i
	 1tylSaxMMnR1tWMVvJPgOpeX24WjwHh9Za+34dTfaV4z+tKmPBOQDa8jRyVTzgj/MpM1q
	 zq4AqJTXx/bbO5dptLwTGXVkVqQCt5/D+XeJgUapPfg/PBAWmk00uNitWZFsIvXNCCo23
	 PV/N46HJ6iG6AFCBEiyTJPw/Sk+I2oRXOn9JevniRL3Q1xZfq2Jq2FbetYAcVx9xrSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=diZrAv6A;
	arc=none smtp.remote-ip=209.85.160.42
Received: from mail-oa1-f42.google.com (mail-oa1-f42.google.com [209.85.160.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DC7B606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 21:08:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DC7B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=diZrAv6A
Received: by mail-oa1-f42.google.com with SMTP id 586e51a60fabf-4b563403c7eso355265fac.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 13:08:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796850491; x=1797455291; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sDkgoxDISV40S0vWuFwNdkbCBHOj19Tvx8BmXNnuKHQ=;
        b=diZrAv6AS5F2kG+aWVFGImDfCeKv11iRYa+xrrf2uvYnxJP/mbP+/v02DHqv63doGY
         VhAdr0F7GE7WmE1OtNMc8TR7YVC4Vp5HIBiweHuhmZ8OkrfsIBE2/INim+LRvUYVslrQ
         yvLHHrnFYeRw8ai3Qn8gPCPP3O+C3c+HQf+DEdxkeMcSLUBTNsV950rkInGBKBnTnB8f
         ev0KIkUtxxtgNF59M0oZbCr45AoG1tzx+C0z1cOikoNIz6uNWtSBUx1ggGuy5375R4av
         PYF9Bvx7C9SNMyXSYZDVJHSr47vvXK5R9oS+1cZEJtO88ej5iyd2hPWfZ8jGy36eJDBG
         5cZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796850491; x=1797455291;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sDkgoxDISV40S0vWuFwNdkbCBHOj19Tvx8BmXNnuKHQ=;
        b=cYOEoHUOTC5Jh783oBOQD3pL5Thfge6lDE+wjqgVxy4IEdrk614EC3YlZqi6CX6Y79
         imPADZy9BjhZXtVY/N7lrXGUMQk07dZGdVoXYzuHezrdj7jmlI4+JlgRRjL3IHD8ybh4
         7OMiZRKT9Jd2Bmjk9564/6HL3yFZkie7uvjCzX4IZRE6p7xOYxBlZ3PDD5XMJYaubaeo
         nzuKSOwchtE/jvCCMBSoR1mJMuTuT3IzJZPFC2hjGYDHemfFzDjqtX3pP2sHljIsgx/Z
         L02rA6D2M+spXyDt6jXYDV3Py3rFt0CLXIO/1mVvQ93FHC59iaJwO92ie7KImtEARORN
         WYig==
X-Forwarded-Encrypted: i=1; AL+hErF3fcqIGpHTX9QB8CeT42KWhrXTRmgIM0UoaHsbOuZV8dOOi5zvPm3tfc0pP65bv8y6Sx+WtvDrmIRTLrM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHs0tgnHR4z3QUgs/gM5aU68cUnzwNSTUfZC9h5Eub1mlAvO+Us
	1M3kakoo6xN/v1IzWmQlWr/71jyUCnqBV1N4ZSyGX3gMzdNceISuM0kJ
X-Gm-Gg: AZFdTZfZXw94t8MjZmp441ge4bWhPjsme2DBWwmi4Seg/tKvOK4fgqVEgI4udH4SNqX
	GE9XmeAsKaX7vMEu+Zu1hlq0vjplxq6V3rAToiov81U5Jk0LC5J7tj+NF7rX1aAkalp8x1T9kcy
	Ecu+RoIioOyX5QHCv6DJb5qxJGXbD/fdCHIACHO9i8iV4OUB8ohs9wNudRnNgBfHZmi+pYUvyJT
	QJwmoj/GVEuUB8MIJOihFw47+ZaM88WHxTFDTn+L9LwzQyvUseCyg06oq5A5xK8emgfT/X7tN8P
	ayfArosE8kVllwGGo5z19UM8wru0I1AiHl8V94tI6nlvBDiBMqz7VyfoGa8wh3Z7QAUQ2V+r3DG
	Q1NaRtHztvr3Foi+TLNS27tIsvvxVvz14hZOSnRyLjwbygwuqCjHi5YAjDPS6+bqTcCP7xbcOP5
	n5YrjYQ6MihIz70PiD3kpTKFGDG6DYRiuScP5hEdhOiJzrmEmsP0RlNE5Di1qtmCDy3vn4udMw5
	f871e6T6rh7qFX/WXKR6fM/JBdaHvzNThjxdzBjeE6JIiPUn+uXQLDUSIQsVXQSfM7Hi9lUqZ6a
	KGWGhpow5P4z5kEY83ivtsZtuCnNqXUcnjGTGwFjQQU7ZH3qa+Uq/Ml+3+HFXGlM1Mn/5J0JOqJ
	l5bPbuO/nWg==
X-Received: by 2002:a05:6870:e311:b0:4bf:1877:9efc with SMTP id 586e51a60fabf-4f514c70718mr3028320fac.41.1796850491125;
        Wed, 09 Dec 2026 13:08:11 -0800 (PST)
Received: from localhost.localdomain ([72.12.197.23])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c1038851sm2753550fac.12.2026.12.09.13.08.09
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 13:08:10 -0800 (PST)
From: Aditya Tipre <tipreaditya@gmail.com>
To: louis.chauvet@bootlin.com
Cc: dri-devel@lists.freedesktop.org,
	oaroraetimis@gmail.com,
	hamohammed.sa@gmail.com,
	simona@ffwll.ch,
	melissa.srw@gmail.com,
	corbet@lwn.net,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	tipreaditya@gmail.com
Subject: Re: [PATCH v2] drm/vkms: Keep composition enabled for concurrent users
Date: Wed,  9 Dec 2026 16:07:38 -0500
Message-ID: <20261209210738.57957-1-tipreaditya@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261129210542.53757-1-tipreaditya@gmail.com>
References: <20261129210542.53757-1-tipreaditya@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi,

Just following up on v2. Are there any remaining concerns with the
composer reference-counting approach?

The IGT CRC/writeback regression test passes with this patch applied.

Thanks,
Aditya
