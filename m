Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798269599;
	b=IdAi2rNG+X8bVvgCwfYgq7SLoGNabzXSAk1IPbjwGF3oYz8k+mbzSk1omAb/PwiePHl6
	 E93dGmDJRbqNY8bo+4Q72UtBtPnncIsMiSZ0tRFgosTbsx5Ld0PYpEeFa5cF2GhfLTn2p
	 4nqQza978JszSH7Sx9j6ukf/tLIZH0lPi+m6X3rCz/fYeep72GUy6EjcK7NtBPhhA0u1j
	 mIqSICvHqZGY0UYNsaHQVLap9dtUUeWtaDB+yS3zn+NeMTMKAPbLhWO/eilJIyF2cf8bc
	 sioFWYccDQOq4DhicL6sSOMjhIamsV6X6isf55++yzQ0S7j0smV+7BxUWKJZDXDQhCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798269599;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OpLmdeSbcn0Tw+CI02we1yLdizDUvBZc5rEmNA9lLGY=;
	b=A/eCZP9fk1WowUA8aHi0nmhtecb2slceViGuTAEIx7RGqVPOysYlS1m5G+acDXAMFTZe
	 RUIr/z1tt1s3pvg0asVdwILFsWW3BXMnlWX/ngk/zikc9zxKOu3IhwRsSYWv6IbtZrt2O
	 pYJ9VN4kECYru/MqJgRfncLkseDGq3xIhTjXHDhaJdZXg4266LQC+pBlzEIKXlwjFt0cb
	 kF2iYVDp5+WHeiW6e2jA65tPbr61mfa1ZzZjAAUMe92wKiM2xfzF+rx9kAKTPUK8EXW1G
	 lEzTDrxBfJ0q7RtmblirRgZt17+rCal2ATbIax4ng3fZd+7tJP4b23mG+LTPHYGmMNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F6+iSd5O;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F32D8606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 07:19:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F32D8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F6+iSd5O
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8e1cd45e26dso2536371b3a.0
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 23:19:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798269598; x=1798874398; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OpLmdeSbcn0Tw+CI02we1yLdizDUvBZc5rEmNA9lLGY=;
        b=F6+iSd5O4pWPsmUtDaQzEKkbmusdgrY954HuFhqwDoBO/6o5c/lVGvbT+r58Sl28Ap
         lC1D3cajCdphMKPBkXkri+0YBxdCgt6QeG8dYA0UPz+7uiz6Q1EhOJLVVLx3hLSBAYch
         yVNcwIuqyGCP6GrorEI0VToqrbKVBM47+FaxeL9QYht6J/jTX3NGtq7lYgrNBPMwQuf0
         Kn0gWdaWsTF69Ds5oNyr3Wn4iucj+bRgqLbcsmoWVmVNNv3YQQIkX1chef/B06JuDGXp
         k7KPBqf7hDQBbqtIxWPrLKQAx+RMil67tzBFPKrIYGlMnsXg7pmMQY7Z4yHQpzDgOHzo
         Z+Cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798269598; x=1798874398;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OpLmdeSbcn0Tw+CI02we1yLdizDUvBZc5rEmNA9lLGY=;
        b=fqRLsZmpY70r2BOaCA0XXb48RvkcQQYCnIICxgGU91glbfO0pqMhpyxGDSvCrxqYOQ
         S49cckPTPhA6kLD+DOtCz5N+C3+ZTxzE08n6zwP1wFnAiBsTWZzH9jXkf3EzWb0F6XFN
         IDjua6TXS+rs1z2QataiHTqgusu2VXYRypznpB2ho1JKAz1PvZFvv5Sn2QvfVvT14y0L
         Ugc/GQ/tuD71N6lIxKDgv++gpNKSreE20ETBpZTGPsLcvGqpbxTnkVHiNHDkn/qTwI5a
         8BRfoj9OLkXES5x1XGBLrmKrrneLDVb81U+IwlUez9w6raC/ruWTBMjZ0UPDNcIHmEsw
         EE5g==
X-Forwarded-Encrypted: i=1; AL+hErHlmv1gEnTC5+1wzKLeh3Pz9E3EP6e27mU444e21LyF1NjokLginbMH9f766jszY5iaM51AVWOTip/2QUU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVFcJvhR6m/qal4fQoe/LBUMyC4mnuvvu/oxd0tMNHxrPwJMa4
	a0g3q8RWInoCRIVUvWzp2LPyXI15ULkSinl6P6xo98kl9WAnxvaCphU=
X-Gm-Gg: AZFdTZckibyYX7gY/gqKRexG/MM+QZV3+xo5AkeNq6hWfw6k5dlSCZ4I93cIL7Km4OD
	t+lloNNVhHt+DoC/YguycEeRPR+C4qmuddneW7xHPtl/95bU9GWC7ATs1fzLKntmTvaqU2mZ1Ix
	VMDSVjGucSwxhu33TVCVmXm9x/H3d7ZjWnrg83PbqPtgsoZ4Rjqpb6F7Qcn5++MWzaZnGHPakU/
	vwiINOHN3VhdApDQ9ASXlZBDOdRhJ6bR2OaJ5O4PTBYr/TogBFZw9vacPTG9+pPkkCur3/JzpRC
	RBzE35FddqIunm3Jwi2NgWQUmobdZg1Ou63x2VuIfZNITs4tcYBCQSIcVHiXeW4OLtw7CiZMTZ1
	nAEGAwJcHTUgaa2pCp9eOONgRI4GlC3b5LdHE2r8ijBO07dbQxjkZRks4/vt2z0gvL2yshX9Osf
	EcOyI+xrSkdW5Qa8zjktffOR5s1HWJexn3Kx/eldqT+YbJFIhMfXc095LRjOSCguKb/fvihpsPA
	RM+Cfv9mqf/bV2l7sN9d/1JjbPIuQsJOCDv7tDLLnDqXCq71zcGdzSzN4zZeHvhxOCgicdqW/xo
	L6iUs3JDQEsABMYhPYBQby58x1rn3xkPSzPKSqCtaPhgON9bsIrzWzfI0y5Vd3BJ9WaO3VPA4uy
	Dw5lM1l2/5NsQ
X-Received: by 2002:a05:6a00:2b98:b0:8e1:3062:d2c2 with SMTP id d2e1a72fcca58-8f274d7998cmr9718579b3a.27.1798269598338;
        Fri, 25 Dec 2026 23:19:58 -0800 (PST)
Received: from MalHyuk.localdomain ([211.201.32.99])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462529c6sm16070648b3a.24.2026.12.25.23.19.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 23:19:57 -0800 (PST)
From: "JongHyuk Kim(MalHyuk)" <malhyuk97@gmail.com>
To: Guicai Ma <maguicai@kylinos.cn>
Cc: John Johansen <john.johansen@canonical.com>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	Paul Moore <paul@paul-moore.com>,
	James Morris <jmorris@namei.org>,
	"Serge E . Hallyn" <serge@hallyn.com>,
	apparmor@lists.ubuntu.com,
	linux-security-module@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] apparmor: fix use-after-free in find_attach() after the xattr check
Date: Sat, 26 Dec 2026 16:19:53 +0900
Message-ID: <20261226071953.2045968-1-malhyuk97@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261226023209.117129-1-maguicai@kylinos.cn>
References: <20261226023209.117129-1-maguicai@kylinos.cn>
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

On Fri, 25 Dec 2026 21:32:09 -0500, Guicai Ma wrote:
> This also applies to sub-namespaces: destroy_ns() removes them via
> __ns_list_release(&ns->sub_ns) without bumping their revisions

Right. The patch checks the list instead of the revision, so it should
cover sub-namespaces too. I only tested removing the namespace the task
was in.

> restart: does not reset candidate, candidate_len, candidate_xattrs or
> conflict.

Agreed, and with only my patch the new restart can end up using that
stale candidate. Weiming Shi's patch from November fixes this. It takes a
reference on the candidate and resets all four at restart:

https://lore.kernel.org/linux-security-module/20261107183514.1575928-2-bestswngs@gmail.com/

Both patches are needed. I tested them together with the three cases from
my changelog and KASAN was quiet, but none of those tests had an earlier
candidate when the walk restarted.

John, would you prefer the two as one series? I can resend mine on top of
Weiming's patch.

> If this moves to a counter under ns->lock, note that
> __replace_profile() calls list_splice_init_rcu(..., synchronize_rcu)
> while holding ns->lock

Thanks, I will keep that in mind. The current version does not take
ns->lock there.

Thanks,
JongHyuk
