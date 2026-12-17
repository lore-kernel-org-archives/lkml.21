Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526596;
	b=mQYAI4FmY4YrOE1stFt7GVsAz4/842QktQOgphluqT62IerP0QNh3CCESMksagzmWzbv
	 dqgjVA7OwhfbanBwZZP55MLI14jHcvl4fwKzV2WOxR+pFurcTktODo3XF5yCBIPSHfA1w
	 sgtDId/UoyLqR+vbMZtuQOQNCZfRPTZ9Biy54MlunQpaC6J9q97TlP1CQi5cf0qjzMZ1j
	 rVOGjyiX1a8TpieXkvK2gPi5PvshJMQ/SQ9O3pNheaiJ70qmBhygR6SEffDe9s1Az3Qf3
	 W6vXDqQ2RHiDdF8JYPcU0V+lYat5GKSSRhvdUawNOc8MNK2GGgB9ubJTTOTjltT33rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QevYETZltSOZTjubG6e9LV/aXr0RQ+d1nQZD1YUSbEU=;
	b=3RbviT25p3bQ61n0yAhJa6mIH/rHptu6hiOstA5DkiOr4SJYOcXBU/0aHE9KdBqMh1M3
	 75lHSJAQWm205qLdHk2x1kOvE80v+9Ae6x3uM5+zeCUB7/HrcXfC40rVl4r6BrwtC5NSo
	 74/mqmW5DIDrnBhe5tesXsRzrNSB/cR8TJEEPDHeKSp1ip0pBrRRw7YSnc/PvQG4n+RbB
	 Wincyk6isd1aVe6o25tK6zRtb+j9655cDOsNwnsYJ0UdoX4Uz7SBdt3kLCW8yv19tY2Lt
	 r+SCDjNz2dFBZMQTFV61n4ybOw2pNV0heKLhzSwjY5rAArGYWJoCyHhqbRHdR+8S7tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eu2XEuz5;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E71A606A680
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:56:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E71A606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eu2XEuz5
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-33fb4680717so23116eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:56:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797526595; x=1798131395; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QevYETZltSOZTjubG6e9LV/aXr0RQ+d1nQZD1YUSbEU=;
        b=eu2XEuz5E7YTA8sf5Tg3TZu6IlbebtScCqpY9FXLO45yVogwUTHYeAnbnF/HXasmo8
         O0/IJ7X1x1MlWwVHMVWvlPpwH5pEZFo4aUJU4jgqyu25jI+4gRkTsvD/PytLdye6Z9uX
         Wv/i30N5zXtoB4CuRaiW6jvx3I06k7yCOYLzXssFtT9upw/fZHiJLcJ3FAM9M0kqpDQQ
         lihRXu28L39hhuHrxGQcS4G3v1foxJqYzFwN3Nylmkb3hpOBIMVLNw1uSkgHIjIimL/f
         f3iY8YjSRsHBE8j655gWQAvr3AFuV6UJ4Jn80TIo5/3iByiYIRHtzG1K1+OWJGPfeob0
         pqVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526595; x=1798131395;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QevYETZltSOZTjubG6e9LV/aXr0RQ+d1nQZD1YUSbEU=;
        b=zA/eTfaKWeQss6bRtQX7FLAF0nBWHLqbeNY8sp964iSBhhiwzIoP5bTev0IKw8OneT
         3OD/IiDalr2LW81qv57uhsuZ8o9APsexIQjz4v/zcsEcuh1f/Pt5dl0SJLUPXQ3ry/PZ
         aKiQzD6rO7mElat31TftNW/klgeOyKsG9lzCAEt5Efa/fqMve4IVbU+CpGmzPTw2ARfT
         jA+37YsBUKfDxfY1m0VGbzb5nxEZ1XjA5eouej6D57nOZ7sL78jxxnrrgGlr2SrCnrxx
         bkIPyvmLDzagd0U/RFn2lrFMfqxENsleugffr25LiDO3/8RHV4gPAjTSHBMlcrv3CAMO
         efZA==
X-Forwarded-Encrypted: i=1; AL+hErHikavk7HcgG/fSLoCM5hTGrgdvE4jITxqeXjX0+hlcT3VGxOk8WP3utrdu/mhhlw7hMa3CGNGC3QlXHLQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6IsJkJL1Yvqg9cyxxAgGIlzK8wpO+axLa0Y+4a9gqckRgfo13
	5zzfrm4YTKyOO+K6G9zifFq+8r7Nolot1sgjxdQa5fpVGz+XslJPMzd2
X-Gm-Gg: AZFdTZdOA/sqN9reBdBoa+vHrmHTIThxEf7pQ+jRPNbVKLp0A6mkAUA3yuNxQgAortu
	hTQzDuOiXVPJr/bE3uHPzLrdYF309oogTzrR4SidhF7KIl5zILbacPUTDW1hXay56EUIPEjfFzI
	52k4jjupzKFRXKpFuyb1RxWIvEIDOH8uZoK55RMoBn1dRj9ilM/7af9FiDXW91ooMVV6XZ0w+xY
	Fqh+QNMg9jSTNuz20WgqnlZaEUnqmGCWx7R92Wf+LJyXrUykERCgR1rtW4USullzK+xmOUXpNxO
	WoSCimf8BtcNGKjCDYvdA9AQwb7h365kvWcX0cd3qPeE1lxg0/dpGL0fUCAQV4vvtG5RERdLhSl
	UZk/7lMQo4lhMSADNsDjtvtGMGeocrGMGe5V6ayvtfQn3OqteO+d8aYtnaW/6gix85C1YdLh0uV
	/+hqsI0gzZs7qxJLREiSmfmF0gPvAlWycRTikS+XIeuiqy6LhCZ8+h+rZHBoPUEUY7seokxqFGC
	3Ixrj6XLRLtnQjaHnvtgFCVULGUv4M/bOCxvvM2zqcWNbLw0ACtieJOi24/kindNWn9VH+dds2+
	GA79c/P3+ID8xcmDPFZxZzZkLNn2NDt7nX5IY9ymbAtUkGnh7RZFtkHHJEw=
X-Received: by 2002:a05:7300:6d06:b0:38a:6aa7:1523 with SMTP id 5a478bee46e88-38a7259e581mr3535468eec.8.1797526594878;
        Thu, 17 Dec 2026 08:56:34 -0800 (PST)
Received: from [127.0.1.1] ([216.195.223.48])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419ffe03sm23551497eec.13.2026.12.17.08.56.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:56:34 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: Hans de Goede <hansg@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Ricardo Ribalda <ribalda@chromium.org>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>
Subject: Re: [PATCH] media: uvcvideo: Fix lock order inversion in uvc_ctrl_add_event()
Date: Fri, 18 Dec 2026 00:56:27 +0800
Message-Id: <20261217165627.3974530-1-xyangxi5@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261217164831.GF3225@killaraus.ideasonboard.com>
References: <20261217153434.3949054-1-xyangxi5@gmail.com> <20261217162948.GD3225@killaraus.ideasonboard.com> <20261217163748.3968953-1-xyangxi5@gmail.com> <20261217164831.GF3225@killaraus.ideasonboard.com>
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

On Thu, Dec 17, 2026 at 06:48:31PM +0200, Laurent Pinchart wrote:
> I don't take LLM-generated patches that have been tested in QEMU only.
> If I decide that this problem needs fixing, I may submit a patch (that
> may or may not be similar or identical to yours) without crediting you.

Fair enough. For what it's worth, the bug was found by static lock-order
analysis, not an LLM, and I used QEMU only because I don't have a UVC
camera that generates async control status events.

Handle the fix however you prefer.

Yangxi

