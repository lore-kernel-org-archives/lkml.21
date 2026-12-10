Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796925100;
	b=qDdf7e8KK8nZJAXMe9p4Io9o2MzW30Skd5gjIT9fge7vm0u6hbg5qYUIGnOXI/8jSmIC
	 SlzpUGG8RitG0xDfCvwVwlmDuchX0iPgu9hov18E7ViZkyCtzGaciqoezafT+SqnI1gS7
	 D1bprQepvqDdiOpQrwBZj0om8etvTXJezkukU7IX4xdLDBVOCz/v7CjiHoNCZ4cxYG61A
	 sQ3hDFiZv92Bgx7n9eP7OI6ly8h+Pr+WN2QTS3wPGHOiz4lxQ8NixgrdThmzJ7L5+hkMH
	 jeZNabNlz/d+E44zeaxdbj7qNBjXPofhl50k4aYW7Nk6COaQNgyhuU0Qy8XEp+G1AbA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=D/J2KZY5RA9u65OZseML6eCIc1WkkJVGzmUYbIxXSVE=;
	b=YlPKReI8An3/pI0RuMFF8WYRPVNo2YCH6WWuGHPhT43vtSqLCA/tW/EVo1ysrjhzGh/2
	 2qjpEAHo94MD5K8IsdVZ99qdIenLMSQDP/7SsGcJUVphlj5EijjVHC+AnBxDB16q5xicG
	 zdG7oalYJ0LlM2L5LbzJyuAg3foqDzBSWhVY7u0uro5HY8zITZXe4Vx8ACuva8Q4kRnJ3
	 ahfK4dXFBaXRZxr8PGl8iR7myEZb5n1H6dEKMSrLCNkwvTLYJVC/83yaxxxNnoJTCCvs4
	 +6ME953edv81FSU7mjChK63Z3YpERzbyLNtuz7AaN3tpYsfbRxOK4VUkaQaQPnf7nSg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hCakoyNH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.50
Received: from mail-oa1-f50.google.com (mail-oa1-f50.google.com [209.85.160.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75DD9606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:51:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75DD9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hCakoyNH
Received: by mail-oa1-f50.google.com with SMTP id 586e51a60fabf-4b51fa0610cso53279fac.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:51:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796925099; cv=none;
        d=google.com; s=arc-20260327;
        b=npk8r9ehPbjYmdHAK8qRKbzkBt0bSBSNtTK5uZCqNl+LvKh7axM1yNLJrWv0HK8NJe
         6KSXjvqPxiEjU9KA9MxInMftLHNLIm6HtcB56IqnHwlGSCS6+xRllkDWaKgstAd7DuP0
         NBbxoD4l0mtJLrJexK4ywtSCfOmNavvh579xd6KmW6LZb9yQhnfT82xS2aFaEcMyKqG+
         LpRk8RRCtxurVgZOTWe7oS8uPJubJ0efLbdE1kE9ptyyGROUfZ506BPYtx+/cvp5lder
         hivpliM4M72MfHc0whx6OrLy73P4J6nx/N742BWXALiVjJzAZxa2p+2uyxeDNafmpTmP
         48Vg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=D/J2KZY5RA9u65OZseML6eCIc1WkkJVGzmUYbIxXSVE=;
        fh=mwb8JgYxcmz2/q3rTTSIES+9FfBqK3eGQsqG8tn0bdA=;
        b=p+920rwINe3TKnwnjjaQS3Y4C2ZfEAj1lUsO3jr9lOhN+Jtaxxg8nCuPR6l1gMm8QY
         oQ7FylDLh5o1gQIIPPN6kWZUJZv0lcs6N83QN7QRc6aSs0D7NajFfyXyvD4NiBajy1Sw
         LAqTs7BznVTqvBHXVMWAi6SptU3dgLxkleeChCX5FbT2EJwdV1wmnbNNyQOtjvxsToHa
         r7LqCrNvxYxzh5tZeXBA+Xd0RZEaQecOecTYtUV+W1zITgiLP0IjjU30JeQP1/GfK+HT
         IeBPEHvZwD6n9rKb1/eflTUvUj9LrP9c1j5u9qNqX3C6FgpUxjt9uVsZ/YUc74/XwaOz
         Nozg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796925099; x=1797529899; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=D/J2KZY5RA9u65OZseML6eCIc1WkkJVGzmUYbIxXSVE=;
        b=hCakoyNHDXHxqxBtdxvM2fFrnqx5x7ma+Y4MAyRtsAxuPDXkaF6UA0NWJAka0GLOXQ
         B7gLOEMAcGu4U/DY5zI74R/AxBqOEtsActBZ6M03yvf6QPLaC81wm5l93UqBUo22GqhX
         IzusXmPXf3EV1GRYpoZ3eUp3EnCZe4IAkaE95FVsmgRbEv/bsc0zq8sARZ5bmYrieRlE
         jAaWwZkBsHY3wN8xBru0WKHYFVZJmXrlimcB3Oj0ARjryOHxgfle+EpllPkF0C5jbon7
         ydeyvBtpcno9Ve/7LN5wC6BN+i084RZBPV3J+EkefADBiV4ac/yNUPS/qen3Ykms/xdV
         MoBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925099; x=1797529899;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D/J2KZY5RA9u65OZseML6eCIc1WkkJVGzmUYbIxXSVE=;
        b=ZatkMtbltf6yx+I/dfrclGrQeBAMkmjlTpN7MRr/YNCONwbrx/XDHkPO2stAozYh8Y
         zlyrkfLSYNL5Sih/UjDubzOaTjDvo3if94Vxx0lQ52NSseiQJOrlInsVrii4ENcBvB/n
         7zCmsMrXR0b43pnDpVESn/IcIAcVFDJ0hGKN3+ari/sk494WaT8np0foJ4Q6DWuqRJbB
         ugc+dt1WOtptiwlWEiwsYi+q0P5io0OPK+r1JmDyxl0G0DutIVtiuvB97bRYK6f6zQif
         h+fFofL8F6/7Aiu47lGIwR4CFO0RX+7kO9M9/LWP0Ks1Y0noHmm2U9y49i0tsaWYqlFy
         lt2g==
X-Forwarded-Encrypted: i=1; AL+hErG+3H3UXZly4lZ1ucyhSYxEZNSntxHX/R8Dz24hCmaLxjpDjwgZ4lWj8f2Tg1y1Rm0tObmbws+KBwpU42U=@vger.kernel.org
X-Gm-Message-State: APuU4Z9pCON05iJmvwfzzfZszKV6voR0VsQoQka+h+nCKSFFjNvqA+vc
	9/usVxilBWFFNKgetU8frXVqNe/4flHql+ur82BMO/lwDgX+rWjzGY10dlyoGKZcwE5vCcER90t
	vQUlNjZ3e4x5SEuk4uFt1TUAVXymfu3A=
X-Gm-Gg: AZFdTZcXpcrLvqLHWdAhRk+Z8dSjvE2I902SfyUjrVgtXxiiQ2hP8wGo9+WsTl7wSUH
	BA+lZyYDJTQI5lP5qA66hy6zk8owZxDxQ+nhXWM5Zf/7+n1Z01vPdz3ZfUXwKESXF+bBa4ZWFYV
	+iYEI8oB09DTiEPE6vEfVJo0px+9VQu0MQ9Nfs+nKrc4o2bDW6M4OPGQaP0+ljDRsuLDsMTlnMi
	a096zwh7Qtm1mCvfIoypP9PdhOU+0a+oFL5Ff9bQrZEFTpIL3+ghWpDkzGOV1BTB3p7biU91ftJ
	O0Dqy1LWh03FJeSsphlhesA/gZma6wALFrO/oD1Bmea76jL92g2w4rFNnp41nRGLTLIfuJYv/7t
	S2udX9TYTdP+VsgmLYwngyM+xt+740OGWcLvseKIwrhSyF2A4l/mG
X-Received: by 2002:a05:6808:13d2:b0:4ea:fd9:6979 with SMTP id
 5614622812f47-57fc60f2f5cmr19315b6e.3.1796925099154; Thu, 10 Dec 2026
 09:51:39 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796594604.git.chris@chrisdown.name>
In-Reply-To: <cover.1796594604.git.chris@chrisdown.name>
From: Gustavo Luiz Duarte <gustavold@gmail.com>
Date: Thu, 10 Dec 2026 17:51:27 +0000
X-Gm-Features: Aa3M54qN45U8M4rYnEvqatgOsQp0trh8-484oJ2DYsDJBrhQk0dnT_xMbxMJICA
Message-ID: <CAGSyskUR+=gPYDjQUj8bUM68_D6Wzd4p9x7yoVCo1R323LEJpw@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] netconsole: give the console of each target a
 unique name
To: Chris Down <chris@chrisdown.name>
Cc: Breno Leitao <leitao@debian.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Shuah Khan <shuah@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, linux-kselftest@vger.kernel.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, pmladek@suse.com, 
	john.ogness@linutronix.de, printk@lists.linux.dev, kernel-team@meta.com, 
	Andy Shevchenko <andriy.shevchenko@intel.com>, sashiko-bot@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 6, 2026 at 5:17=E2=80=AFPM Chris Down <chris@chrisdown.name> wr=
ote:
>
> 0d97bae9abbe ("netconsole: register one console per target") calls the
> console of a target netcons_<target name>, but only 15 characters of
> that fit and a target made through configfs always has index 0, so
> targets whose names start with the same seven characters all register
> a console with the same name and index. At the moment that only means
> that /proc/consoles can't tell them apart, but with the per-console
> loglevel series [0] applied on top, the second such target fails to get
> its directory in /sys/class/console, and the replay trigger planned for
> netconsole [1] would go by the same names.
>
> Patch 1 gives a new target the lowest index which no other target with
> the same console name has. Two such targets then become, say,
> netcons_target_0 and netcons_target_1, and a target with a short name
> like foo is still netcons_foo0.

This looks like a lot of machinery just to name the console of a target,
and I wonder if we need the target name in the console name at all.

There is already a mismatch between the two: a console name is capped
at 15 characters while a target name is not, so the console name can
only ever carry a truncated hint of the target.

What if console names were a fixed prefix plus an ID instead? A single
IDA shared by all netconsole targets, configfs and cmdline alike, would
give us netcons_0, netcons_1, and so on. They would be unique by
construction, with no need to walk the target lists or take extra locks
when a target is created.

The target name would then stay a configfs concept and not leak into
the console and printk side. If users need to map a target to its
console, we could expose the ID, or the full console name, as a
read-only attribute in the target directory.

Gustavo
