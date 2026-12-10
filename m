Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938630;
	b=ZesCQP0Wzpnrn+lSQIoYdjpIS3dhzUXNNzwPs0okN8K91pcBPeqhWCYCheW4WGtQvz5o
	 7CvIi4dYxFymjHeQOwRNjsLe4MqV5QhzlpMF4hlEaR8I1/UkYd7C1dcPxoFqqsWYtPD5X
	 BOrEFyDl7Vjk64oHOtSVF1AcT/bMu0dbJXz7hcybUSJJcTnpONjZaZcRbuD9VvKQqX6LJ
	 2tR3BOCUlu/Pt/Uqod/IvVYBPIIeZoke6MQnBZQ3CSDW9PEJxbht1GhPMzLxLPdmjXOry
	 nxvVyWm/yaS++UpvMZZQA/34aj9UThBbB3QtnNGHWYMUqqnxN2Eh07wLQf4Shs/6hog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938630;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:From:To:Cc:Subject:References:In-Reply-To;
	bh=lMrYyVEx4yVTgTZ4gq3wdJfeoMWUJN8XkQBEMiRDFsk=;
	b=SX+XKvZFevn7N9AYjZoBiNch9mE9LgV6iBcRCK74GuM44JATLuFsQg7qGzt9lbz9warC
	 udlzKiHnwdU3raGNtpKm7Lbt3dkuc1zIcVfmnxQKqO6/quoUr19wz6mPfZIzhpfusFLL7
	 JFUpfh4UyOwvOXhQXYmH4x0aOn4Wn+mnZI1vp7efpF3x9TUbO0sBPwcT5SdDO1EHkSyDK
	 1eleBmii9Sdp33FcXmmltY5SxspM34puFy7rfPTQ+oHXUrPR3wBtgqPs7q1fGcmQnd3Bu
	 8lPZYyi+KL2JGGaMjI6PRuUQOeRRpznndxMcknFquAl/4ZjctM70u+bRB26VM+n9Smw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=VN35leJy;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6D6D606A331
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 21:37:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6D6D606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=VN35leJy
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-93f20b304c0so579085a.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:37:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796938629; x=1797543429; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lMrYyVEx4yVTgTZ4gq3wdJfeoMWUJN8XkQBEMiRDFsk=;
        b=VN35leJy9IW0Z+EtptOgOpnmw8BA8G2enQvf49p0xd0CiYPwt6I+HdcJbCIJg7Rv+B
         Uy/erAUtEM3ZmtOIXbWD3CFCukr52HNkpoQkKLm6lSbfrAM2tQhWot71NpbbQkrNruxh
         3dJHIaEZGSCW7QnHhLTycgdWtLGg2XiROXp6l2XS3DATnsUv0R7AnFapR11nFMrtaCtv
         WLTFKNnpFCo7xgsfnVOs0om9TebOKJOV77XB0fFevGdMX+xzsIE8ABvbOAtcUnVTHoaW
         l+EIZITUIEnHv62EwS7+vJZDxlEXEIDM9Y/99+eaaUT/26O/KwGUICmdid8YJyyPvI6S
         ylDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938629; x=1797543429;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lMrYyVEx4yVTgTZ4gq3wdJfeoMWUJN8XkQBEMiRDFsk=;
        b=Eb4RieOv78djEECYg3HlxYIT1DJ+3EEJxl9IchMr385W/MDKrjAOi7RBXypKDri4SW
         wI0vZ6Gq/7rfb+7/rAo9FeUSjw3E428ly75VMiZFenxa53WgdgZXMUwOntV4UovjJuYg
         rWXB7tsTfwVyAVhxJeeEpyQpjG3eINvJaNsZTM15vacB/V/9GQDgUva0xT9HXc/9qnj1
         5UGbdSfFl92SwxGOSKHIfl0Qq3yldbuT2Dj5ywKYNxIbvLr5e6EywNJ6/I+Bs+ljQxbD
         m4l5Qz9e+KQlQoRTXY958Y8QvkKtXKfftbk8ezBDNwGzbY8sM8wpqAI0jwHqIWx6ZQTF
         Cgyg==
X-Forwarded-Encrypted: i=1; AL+hErEFnOW8pRaeyG2O5TXfVyHoJSarx7ZMaQDnHm0DuQFR52Y2RfzmRkwos6tHXIRcT6yQ9HrA7iLoWjj8tzM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9aSjkv6Cn/FzWa96st8781UyDuYCSz4vN6KS0hN/tz+dXuAlTy
	HA5t3tglMQ5ienTlCwjFsqHc1gWauKSoZpdLbfg+8Wn+wVL0IWg7+VOoGj7KNQlsAw==
X-Gm-Gg: AZFdTZdorwOiMklsbM6aJ0VMjj24s0WJqV66uXumSFsqOQPtb1oqb6JmOPvFfmQTjlA
	FYjuGVowSn/C3GGPSIRT09N88vpwVgJCI8Y19ajgW0sCt/+geyLeLyPObSYRxJY9FZMFjEDGaWv
	sFi7Z9FxSlxma4yfuPpFSJcV2LGKgDJfI2VU66eOzMzX8N81L5Nkh4UT/akvRildFXcHcRu0MHx
	m1TRYMlzgqbVslkgc3U+vrmwVJZrkqQ6oR6hcZxpheOAaoHGLL5Fr9mHHSXv5lp9hYzTtpSvFK9
	8VeZAuYyqcwJku48CNvj0ZLgjLW/EPqrYAu0nZSYwUQ1l7zYS1PJ529cRmiXOpZGExHrqKSVCWO
	PwL+9OR13tIAkiAD0TGqf4LD3AqQ/11z+hzHH2V3ID7xF3yErDreJQXW9zG5x1oulB9N8TbPuvD
	BHMPBF+pXW9ZBeAr8CgfakJXTCNncG3ytg2Ts1xGzspCkNq0/pRh/79pXqT35X86YZW/1+adpcV
	bKuLRA7Jud+QdpAZT42816J08EbP/ofyQreWtZsEIBOIq3TOXU44Y0HFu4EpD0/LT/nNvElCxK3
	P0bmZ9mUBffeNg7iuRXw3lKP8yHhpu7wXeBwu/7jE64q9R0nFZKLVgWopUpO9KYOmV0/LX595Pz
	uqukBQa4EUFB1jOoEzhTuSgY+RJK/cw==
X-Received: by 2002:a05:620a:469f:b0:949:bda2:194d with SMTP id af79cd13be357-94ae6e641b1mr56764185a.83.1796938628915;
        Thu, 10 Dec 2026 13:37:08 -0800 (PST)
Received: from localhost (pool-71-126-255-178.bstnma.fios.verizon.net. [71.126.255.178])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4c0200dsm61862585a.21.2026.12.10.13.37.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:37:08 -0800 (PST)
Date: Thu, 10 Dec 2026 16:37:07 -0500
Message-ID: <ca0cb8640baeb3c4e5be2dd50cc7a5e9@paul-moore.com>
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
Subject: Re: [PATCH v3 2/6] landlock: Mediate CAP_SYS_RAWIO for mappings below  mmap_min_addr
References: <20261118145217.2551053-3-mic@digikod.net>
In-Reply-To: <20261118145217.2551053-3-mic@digikod.net>

On Nov 18, 2026 =?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net> wrote:
> 
> commoncap's mmap_addr hook checks CAP_SYS_RAWIO for mappings below
> vm.mmap_min_addr with cap_capable(), which skips the capable hook, so a
> domain denying CAP_SYS_RAWIO cannot prevent these mappings.  Mapping the
> lowest pages helps to exploit kernel NULL pointer dereferences.
> 
> Add a Landlock mmap_addr hook that checks CAP_SYS_RAWIO against the
> domain under the same condition, as SELinux checks its own mmap_zero
> permission in this hook.  commoncap runs first, so the hook only sees
> mappings that commoncap allowed.  This also covers the x86 vm86(2) and
> vm86old(2) system calls.  Calling capable() from cap_mmap_addr() would
> instead expose this check to the capable hook of all LSMs.
> 
> Cc: Günther Noack <gnoack@google.com>
> Cc: Paul Moore <paul@paul-moore.com>
> Cc: Serge Hallyn <serge@hallyn.com>
> Acked-by: Serge Hallyn (AMD) <sergeh@kernel.org>
> Reviewed-by: Günther Noack <gnoack@google.com>
> Fixes: 97c8386f1d74 ("landlock: Enforce capability restrictions")
> Signed-off-by: Mickaël Salaün <mic@digikod.net>
> ---
> Changes since v2:
> https://patch.msgid.link/20261117101157.2520463-3-mic@digikod.net
> - Shorten the commit message (suggested by Günther Noack).
> - Add Günther Noack's Reviewed-by.
> 
> Changes since v1:
> https://patch.msgid.link/20261110202436.2408244-3-mic@digikod.net
> - Add Serge Hallyn's Acked-by.
> ---
>  security/landlock/cap.c | 22 ++++++++++++++++++++++
>  1 file changed, 22 insertions(+)

Reviewed-by: Paul Moore <paul@paul-moore.com>

--
paul-moore.com
