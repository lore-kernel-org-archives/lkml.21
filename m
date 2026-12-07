Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796603665;
	b=bX8k+mm6tq0QPN6epCr1U4mTmcOMum7D9ihmM6o38//zabFV+P0Eu0yQ6yMSkz6XI5xp
	 +i7xcthJ8S8QZqjrvGP66dgsy3p/4Ymzwysl60QzbqMAixKMqJ5PNoDGD9IrfHkbBOmWD
	 CEKoRTG8JGaTw2ITGfn55ixdeF39k2l/vU/7s2WmfsFwG+GM+LL5XyWuE8IM0xOcof0pl
	 82BkxVguymn9triwSteRAR6qWo64zgBck+qKYvkjJKvvY1AyjnjizheiNc6er00tIdo8+
	 60uhcqLO0jd+uVctKLUaT1g9ZEsl3Q9M57mBM6rH4x6UWsxyISWGdEb2YLA5wgXzeUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796603665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=3XwoNGitwKtWwHGtaOpHPBWJf5f2bZzkhV7cW0zjnIU=;
	b=0b1bEpqE9TqeM5aBYRJjSj/0WACwyNxjhhmHzMo0W/d+ZQkXaA9eHZKOA08JEd3xEeJF
	 /ecjerqYFwr/J97XbK4gALBpHSjcnFi53mTttyQTJKt/KpJPJ4O//Tp7W1VjEPtpVOa1d
	 gCGa5xaO5kNYU6Y0jfPq3wXOsGMrQekKoev4WVH3LFM9kYEK5k8d5JNg/abheYyYc8Bj0
	 j615B9AlhOulMLTaXOFoDpzHaRilpPDRwC9nC0uF3ZbNUkfOgMDmsDS9aHozFzs7j40u4
	 0fOe8lwdexs1ZB9wcChU8sfIUksR0cdUDBpAYZ6zAj9sYvIT83gOuUcY4ChwBr87bVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q1XE36cx;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55B15606A339
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 00:34:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55B15606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q1XE36cx
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4e778acdbc6so3267724b6e.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 16:34:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796603664; x=1797208464; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3XwoNGitwKtWwHGtaOpHPBWJf5f2bZzkhV7cW0zjnIU=;
        b=Q1XE36cxWtN7kwOwmWJgiijU9AFQQ7ScOlW6hbS3hcbtjvZj4nEbfVtyt3TvhP7sX+
         qietTpSJBMaCt8qsxYcsiIn0RrmzKk+cyh+/zxIyaBeIQXoci3ljH0YD4o5cHa3oSovy
         kogyb1ehmqPx1kjhKqQIquXSNmyJrAqxaOmc1ikNlnUGcNor5+ZK9Spc2dJ1050rrb03
         POhc71FgeXVnyYV5UJvCC4/EIN7PkTDPqP2wUHXZ9j4lRCzJ61091CQ2NwWdG7pEuA5D
         nom0zaeW+ZkaqV7f5u4LymBJNag6OxgbVoxDSPFlxAfLk9PBYxrtorSzznoDFH9EHAvQ
         dc1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796603664; x=1797208464;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3XwoNGitwKtWwHGtaOpHPBWJf5f2bZzkhV7cW0zjnIU=;
        b=ZVkxzL+4LZxGrHuiZIP6N8XtCri1SxBEbT+ztMzZ1Xjq8lxMijNW8Yr2QPOxZcyUpo
         vYyHHTOEiSfM33sfQoUwj01A/Kf1HtJ71Tapqd1vUEXifcmlH2QGfyZYj/wwcQbXjIQQ
         YNxsWgTbuIpC0PeiCNGRNaEuPFqifjUhpAcU0G1Wy6+V5hKSjlGIwFlMKLnY87SYxLnw
         qG3C9I/eOR4jQH/B7FgvhJPlOhsubaaMUo1kXQgbW/P5JjhYkmteLaoJp+0UELjWqf1e
         PhZPsg1Fg9UpWNxGN7vbNI5If2vwbiczKNzJC9i2a208P1pj695RNb/ZQAfSvTT93bH1
         UgvA==
X-Forwarded-Encrypted: i=1; AL+hErFsFAe2l9zXkNRgZ97aJUD0K4wIpsK7tVOkEAfX9TUS5kRpcYDekwCJ/wA/XESfZBu6J8hd/ZMsZqp+SWE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+DNXK/2IjHP1lVZfDHnpj0aLpLmzGp55WCwU8mPamJ7r1HYaxQ
	tU3KH+h6d4KeE2m828QKWJtFX3aP6C5h9y815+tNSlofBrgvCBenYRqtmbtRyQrWUrM6cNrIk+j
	zJJgekB9grw==
X-Received: from oikx18.prod.google.com ([2002:a05:6808:c052:b0:535:ea48:225c])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:1925:b0:573:8745:a983
 with SMTP id 5614622812f47-57f20602784mr9650480b6e.27.1796603664148; Sun, 06
 Dec 2026 16:34:24 -0800 (PST)
Date: Sun,  6 Dec 2026 16:34:18 -0800
In-Reply-To: <2026120735-outskirts-caloric-4743@gregkh>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261206172242.3911853-1-irogers@google.com> <20261206172242.3911853-2-irogers@google.com>
 <2026120735-outskirts-caloric-4743@gregkh>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207003418.550350-1-irogers@google.com>
Subject: Re: [PATCH 1/2] drm/amdgpu: Wait for xcp sysfs kobject release on fini
From: Ian Rogers <irogers@google.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Alex Deucher <alexander.deucher@amd.com>, 
	"=?UTF-8?q?Christian=20K=C3=B6nig?=" <christian.koenig@amd.com>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Danilo Krummrich <dakr@kernel.org>, amd-gfx@lists.freedesktop.org, 
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Greg,

Agreed on both the changelog style and avoiding untested completion-based
kobject teardown. I'm withdrawing this 2-patch series and will revisit a
cleaner approach after v7.5-rc1.

Thanks,
Ian
