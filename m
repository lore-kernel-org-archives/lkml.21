Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798217346;
	b=extSJD54UOVEMtOhBzZvOFzp2EC8k4FcUKJy/L3xDsGJ7zuBXUCHDG5sqizD7UxkElDu
	 uz2o41aaibobXnHTJWnyM8S0bLZ9RXmhqOEVyb/1bm479iLczscMdqtbnLQyZgTwSK6Mk
	 7b0Zimv6x3kQZlSB+NqP7cumiS6ZX7ibe3ehx4sDXq2TTN3lBr4trE/0kDPkyExmcsDf/
	 uzoD5iwfCDiTfaxsgRVIfpX0TZx5rSeLNxloXrzw27vDzXti5zzGmw8aJcNkK4xCv57tz
	 oWRysixfdCWlZgza6fa/7BV9GjBsV5sw0kaF0EM0r8me85vtJNUqIrK3tHM83DcmzxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798217346;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=MEzA9+zqioXBFnhKzTsVqzBNAfqrZmOLdVJKfyXR2RQ=;
	b=q2cqooTlY/+Vo3qVxVlPlvj6vD6/0TCxx/fWuqD073Kqc7P/XGZLSLcD05ye/NdexGIy
	 eZFR+l4Z2mexxKpR9qWcJdotU4kJf/JTWnQahmYk99H2MPvYoFlVWCX57lICelCqj21Cr
	 69VdbRkE0bCu+0o/5ItHyBZ4ToIn1Na5gCS+11DsyKrypuPQiqNs1rg7arYav3slVar0O
	 dUUy/m0OWf4tlywBRa/23dMXxcPA599nxQIXXIVZvhYmQSJPjrRX2XCdEOH6C3Wq57LjQ
	 AbhCA5dTZLX0LXjTcGQcpO+Kvue6y5aA+3UtuRYwdAyXjg7g9fvL/8OeJdBvWlJRNnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hs5qofF+;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E277C606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 16:49:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E277C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hs5qofF+
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso2331452f8f.3
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 08:49:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798217344; x=1798822144; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MEzA9+zqioXBFnhKzTsVqzBNAfqrZmOLdVJKfyXR2RQ=;
        b=Hs5qofF+vhGhrOXJeCTS7d+akUpnT0OL3Tmx7xhIvHWRx737wTqaBX1oKALWA0EbrN
         UgArkwKh/1YRxynXZeKCL27+Wmh0L3bjnfY4EDQPNAJs2y+ZYrogbsc/tZ/O/0l6Ng0S
         A3j9NP6wCfhS+uzu3Qdm0IC6POgLSMLS2OCp4LO2V6iChUW85Vk/+hzYzYpdqcFniaBF
         Jp1TfcsTbJGWWfSxyOr6/FKfEgpvHYjMvOugF9nufq+YXZ0f5vp83aNYHzpAUPBVypUE
         3NQzmf24w0IUdMurZb8CTdM1lzELpFCKEG0vBn/apHc5WHtOQoAgYw/43N+VOr3/sZ2i
         s1aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798217344; x=1798822144;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MEzA9+zqioXBFnhKzTsVqzBNAfqrZmOLdVJKfyXR2RQ=;
        b=oIscSpjtKnSqwBYhwEUq5bcSQFGd/oX99aWlZaMqU3MOrqEmQtGLQVdlM4vdVm/gFQ
         /qPxshlOoOnR9b/WZPWBgVnMz3rBMyJHtdhwgaUYu6ndJ5LyBSqSrlCld1bY17jnfFVD
         dU5ppgX+UNnlh+MBARjx0JwYP6xRLH9ESlcoyH+ebZ4wGvOqWQFbzWhT+DO8ifIxYDzG
         UExhLtWhuGEq2iDyIN2o+HZzNrdug7E45dViiJGSQ0dUvy1IPnuzKM3m40P0YlpWYG6q
         wkAL31BsgVs+PrDoD7CSwvBbN8G92pb67rxl0cLYx7lpDhs+HFgAZ7BxC/kt5x6JEYPo
         it+w==
X-Forwarded-Encrypted: i=1; AL+hErH14AVqRxNtQGO3lIPOAvdpUDZLy+9nhtxQ/TQUR+FyH7109JljtpV5mT9BTK83jPUvDA42VaY/XoWLt3Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uFO89U5nUg+SO5G8/XjG4oznCd84MjQ8aZ+pTkGycq51MHH8KuL
	xFF1mVgpu14kdFPi7WATQl4gnqqkyrhNOlN28Oi2BOp/ZfcZjnIKMGA1
X-Gm-Gg: AZFdTZctMW5rZKc+8v6XIz+RQiS+7Jvgj/CS8O5ng2CdAsxlXFW9Oy1LBvqJTKHwEAr
	GHVLqveUTgLG+by+iUTE/hIDHYHNArPmsz/ZpAAKtw+AScQpILe8pGq3SF62Ayn94YrvSPQ0cxp
	HeLz91tPbIm/zhaTUpKgrkn7buhEdDHhznt35jXJps+xufcZyVoY5XJteZd/49ImsxalCqGwnLA
	9wWTDi4Gzi6K7tm0lKEOe1vUBGatjfTl5An993NGP/0KdQryX8ORURBvJK7l3+SQCB5zbup/D8L
	9HSCtbkGCPpmMpc9k9e1wYJH8HQFrRYt5kpB/jFJ8iDWoDB8+DAyk3YffJshpj7+76dRy/vuVeN
	4wcdDEaMalPxlYKybMB4NNxvxAgGUbTLLp0kUpmnFj50hg0PCcKmmkhoGbsAENhFHb6acspz+Lm
	uFWzwRdxqR/e3LN/dsXcZstv2NdM5I3jRi4nhuC+YavAEKSCHJN5tlCS9C5Bruxdbt5/Lwdh3E6
	CAulYfDxZrZJoNGiuiW+XiGsoJBpY0Y3KK5BvZi2OJ7+//PUkINH8Y4mZpG3H8Vj593XbgLHx8K
	OGsP1v3TbN3Fe9VYUVIVC2/zuTs3K3kQPf5ZGJucZAngLVOqAJ1kclLIVLeGLNLdy2DD16CXZYi
	rgU3rE1fRP7kMdrw=
X-Received: by 2002:a05:6000:186f:b0:4f1:492d:25e2 with SMTP id ffacd0b85a97d-4f1492d286amr15250763f8f.12.1798217344138;
        Fri, 25 Dec 2026 08:49:04 -0800 (PST)
Received: from mbp16.tendawifi.com (cm-93-156-217-70.telecable.es. [93.156.217.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0a61d2a20sm22874997f8f.7.2026.12.25.08.49.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 08:49:03 -0800 (PST)
From: =?UTF-8?q?Ignacio=20Gallegos=20S=C3=A1nchez?= <igallaecus@gmail.com>
To: srinivas.pandruvada@linux.intel.com
Cc: jic23@kernel.org,
	jikos@kernel.org,
	bentiss@kernel.org,
	dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	linux-iio@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/3] HID: hid-sensor-hub: Reject feature values that don't fit in the field
Date: Fri, 25 Dec 2026 17:48:30 +0100
Message-ID: <20261225164830.45959-1-igallaecus@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <3a22302a30f76ea9f03fc8b9098f332539c6cfe4.camel@linux.intel.com>
References: <20261222094123.30757-1-igallaecus@gmail.com> <20261222094123.30757-2-igallaecus@gmail.com> <3a22302a30f76ea9f03fc8b9098f332539c6cfe4.camel@linux.intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Fri, 25 Dec 2026 05:53:01 -0800, Srinivas Pandruvada wrote:
> Better to add
> include <linux/bits.h>

Will do in v2.

> The return error value can be consistent in both cases (-EINVAL)
> instead of -1 and -EINVAL.

Totally agree. The -1 comes from hid_set_field(), which returns it for
all its errors, so I would rather change it to return -EINVAL there, in
a separate patch, than convert the value in the sensor hub. What do you
think?

Thanks for the review,
Ignacio
