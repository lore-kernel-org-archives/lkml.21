Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938629;
	b=YbF0Rr1ZfL7IEFSltTaeIx/WTglBOLWAqO1LVU2jjv+0efzlIJf9NCIJ1mRpypEQdvHE
	 YfOJjX+DWx6dFe5LJrKsP3C5jWLyYCl6pF6derecGmTKU7UqARQQo+w6nHLT32twYun8H
	 ALL606jB+J13HGHr7FQclUqnPTPKT7l4GJ+M4YfVwGIcG949IO7U/enUcXbSlWX/l4uCb
	 +LUDetE19cf+US3zTWyNPPhimbqXC13wEeU8dnS7Czv31K4HoHeuDF7IxnbKvUqbwR3kt
	 m1xBmdXPO7vHzVclv/JqvRNAn8+FL3x3EMJtc09xVBd3u97rAyg88GfMEJJuN4eJ1Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938629;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:From:To:Cc:Subject:References:In-Reply-To;
	bh=gYjX5i+yHsR41pmpIH4rICMVH6r5sVGZJ0nxOD7Pqs0=;
	b=4b6SykQNUo8tr7W+YqrcqSrBVuIAYuDYk/CzIlyH3yPsxOx4MyLDXUOO7v6fDAV6c97R
	 odx4LeaeFLmoz9KHsL5W0vbiEkejXJBzN3gdwC+qx4VExVis6Oox0sjeE57FQ7/bgEsF4
	 5xukfMaYpWNDL4Swq+rJYr3qQ1K0N+2xzrPha35MdXWkYta4hTszno2N7rmR1WsoqBnaB
	 3Z6vTUcjAJhEIPHN9cU15jZ9RQoaxy7/VGX5td9AcvlNHklkoXcZOMjciY/XSg7aogNOr
	 9qda5uUc5ZnktcCYjFP/f1+M+l/e2S0qtlXfr/MGGTKv7IFrRl5AsaqsjuGLm20bGOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=C5W76bQn;
	arc=none smtp.remote-ip=209.85.219.48
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6ADE606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 21:37:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6ADE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=C5W76bQn
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-92125687442so2672186d6.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:37:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796938628; x=1797543428; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gYjX5i+yHsR41pmpIH4rICMVH6r5sVGZJ0nxOD7Pqs0=;
        b=C5W76bQnxNmGdw4amY4IREmjLzOVFRWyo7JHrIA+EywznY7iD+8xMSVBhHWQIpRQRv
         a1KXVOLB1ibIKlg0VLFVJ3BITfwu3ofmCIRIqjGeCuJzvLmyPddgF5a8rfiv00uhh7Ym
         UEDpAW8+szNo4BxGCfYDD6dUr1WM0siKs8kJ4DK5j4FNDTm9ihga5hDmA8Ip4edsRO6/
         VqNhu5WpzFbrmGktjBtrCRb11arlIOT3UnXDuBbPZoa1AgJ0lX1XhqCBcIOBZ3NeID79
         lVLH4BGDUqbWxYJYvDXO+wEjMNQV/vSuQmS8yRHm4DTV1OHku09r1XIR3+coVCmPSUT9
         ZnrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938628; x=1797543428;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gYjX5i+yHsR41pmpIH4rICMVH6r5sVGZJ0nxOD7Pqs0=;
        b=NbFv8VRoskOTTPIgrjIXgwGTf8MpcVyHCMtHmoVnhH765ZXfrIIr5LwQhlpBWBsVDn
         Hcw90No4TzszqesFEHk63D9PtXclhDjEw8VcBjmgnIjI+Vgq42RMpMzG0vPb2u0680xr
         BAySJsoGg5Dl9yW+7NDGncx29JY6DC9MZQAvBuFQxiUHTk+lhkRL924kwfW1jdUwokmD
         gKZf3lZPTvZAF0+34uny3S1hINkztT4rlqRyyzplx+5cU+hA8EzVWXUVCNRoSY9qmvZa
         HiafX1fQ47aUgTMexXC+TsCZwEEtwTnjsRhons5OhBnnoZ3U62gw5tMEZuRTNHj2wCRl
         BAyg==
X-Forwarded-Encrypted: i=1; AL+hErGZqtwm1ebF3dhOEZ0gyQHsXhRBhp0PVz2cyge3OujRIZOmWn5MRGUTf/zofvPR8dvtPyDien3VViWpdek=@vger.kernel.org
X-Gm-Message-State: AB4q+uF48VEy0chNn9zmHXkB0B7ZPyFQFUQmawRdTQL0vvsuoc9o6X3P
	U7eDN7z/s9QoQv607q4zaryNkOQ+DxTjN1EgE2rWw+NzuSxHNgHjv9JZHGy7eB2G0w==
X-Gm-Gg: AZFdTZffZb9ADMFn4LitiIreyjfmvQwphOY9+aoEL2I6GH6Q0C2cfbtLxYZJ95aHelg
	s+0gHozDaFvFmlqdhd2pJJJX/ZLv9HZx6hLQRFfsRQZb7sq8RmcCCn/cnF+8LIXyn8+pUw2+pXE
	CE/D5MuVylC59Z4ulRVXA+JsDCIRtpGbhcxVHQXSOogyJ4vM3a4Wu44g/hQTqHyE44Dk4LK4qnK
	mWhDua0/ek+8zlRVwjFkFvIHr+MQjkAegsIalGAV3R+pqtLxoe8q3K/5CTRVDCxePWQqkIeKy9L
	8vY1O0TNqwzJ6mY5Tkv2VBpu1zQa7JWJ4+xBnBJ3UzzlDBdVaNF8MQqw1TuKXizndO0c4odKTwV
	zTIFsVSVCRu1TXKrXK586iXr48KWFILw908Z+wnv4XQqFp4erQQ1ETqQ7Q3DTuhlo1HDuWSNPdi
	Srm/WzrnDhAaty/3tZTKj3pbN8JO+vpkmb9qsQiPHuCJaPcrDxkAW73wayVFSRBJl4H3t/Btc3K
	7HvJNijHZdR1jXTcN/Zbx8WnJhl1DnpfO0FaPKwRbUiOR8iQj60UT26w7SDVCCk4R74UybufVPq
	vMlEHr4WNgvitiZeP1bg87w+oZiNxxL1h7/nQSTkyfRwmpTw/0nkHSNkMJt15cjTZfQh/S4yl/9
	sl3O20LbDxgwKZAVHH794QStWTepsGQ==
X-Received: by 2002:a05:6214:ac3:b0:921:18e2:4c2 with SMTP id 6a1803df08f44-923e5704e34mr6771356d6.36.1796938627613;
        Thu, 10 Dec 2026 13:37:07 -0800 (PST)
Received: from localhost (pool-71-126-255-178.bstnma.fios.verizon.net. [71.126.255.178])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3f1198bsm4581756d6.38.2026.12.10.13.37.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:37:06 -0800 (PST)
Date: Thu, 10 Dec 2026 16:37:05 -0500
Message-ID: <c33bee8b712a08f8fc1c294f949d312e@paul-moore.com>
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
X-Mailer: pstg-pwork:20261209_2027/pstg-lib:20261209_1724/pstg-pwork:20261209_2027
From: Paul Moore <paul@paul-moore.com>
To: =?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>, =?UTF-8?q?G=C3=BCnther=20Noack?= <gnoack@google.com>
Cc: =?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>, Ada Smith <adasmithgt@gmail.com>, Hungyu Lin <dennylin0707@gmail.com>, James Morris <jmorris@namei.org>, Josef Bacik <josef@toxicpanda.com>, Serge Hallyn <serge@hallyn.com>, Serge Hallyn <sergeh@kernel.org>, kernel-team@cloudflare.com, linux-kernel@vger.kernel.org, linux-security-module@vger.kernel.org
Subject: Re: [PATCH v3 1/6] landlock: Factor out capability denial checks
References: <20261118145217.2551053-2-mic@digikod.net>
In-Reply-To: <20261118145217.2551053-2-mic@digikod.net>

On Nov 18, 2026 =?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net> wrote:
> 
> commoncap also makes capability decisions from LSM hooks other than
> capable, and the following commits add Landlock counterparts for them.
> Move the check and its denial logging from hook_capable() into
> check_cap() so that these hooks share it.
> 
> No functional change.
> 
> Cc: Günther Noack <gnoack@google.com>
> Acked-by: Serge Hallyn (AMD) <sergeh@kernel.org>
> Reviewed-by: Günther Noack <gnoack@google.com>
> Signed-off-by: Mickaël Salaün <mic@digikod.net>
> ---
> Changes since v2:
> https://patch.msgid.link/20261117101157.2520463-2-mic@digikod.net
> - Shorten the commit message.
> - Add Günther Noack's Reviewed-by.
> 
> Changes since v1:
> https://patch.msgid.link/20261110202436.2408244-2-mic@digikod.net
> - Add Serge Hallyn's Acked-by.
> ---
>  security/landlock/cap.c | 36 +++++++++++++++++++++++++++---------
>  1 file changed, 27 insertions(+), 9 deletions(-)

Reviewed-by: Paul Moore <paul@paul-moore.com>

--
paul-moore.com
