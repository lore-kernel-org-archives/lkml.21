Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797858522;
	b=bNr86TU6/csKXaDI5MxtUIBN3frLJqxG29iZZ/4Te+064Mucl9ViMxXTjoRF0bXQkkpd
	 4ctkeD8YuJH4/3p7PvEA+Pblur5oD71/9bn/QcXwNe1kmPA0HEtOkNEohJ8QS6KJ+Qo82
	 lHAK7KDOjjZD0RoPepp+qVHWCbKPdhBSaXzilQPM9hL6530wsTSAd7UBkeB260KFbMFJ6
	 rlzzMoj7yK+Ir+o+AM8U8Uy5g8QaCiEtgXfseDRjtmMbNlWr00bfOVnuMV8eYc60zuil0
	 aSyEZUzabraIPVsWwhqFtY9p2dua6Ct5qecHW3+cShEg0o8UIAabrZ0ZPeIb9cS/LIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858522;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=zSGNULJ2/NRJTpTVYtuXPQCezB9MDLEYs/byvdCu9JY=;
	b=ep4XHDrqLenWVYfwT1TwdIV0Y+yJv4OTPFvBIXcAT2qoax/VriQ6IRQFiqVMpongLwy5
	 2x3YhB1UAUc+ELbgQ6pTeeQo0Ys7L0i5qir9q/Wro+4NpCDNERNNk774Zlk+a5JZjryzr
	 8dKsZDXK3PJ5GLFjC6W8xhquUrfIAbrB632lCPvGO3gMDa1xdslEVmvtMykHjGHl1p68q
	 a7sMKt5tg32Udws5XkVhIaKUjwJPlyEWbgKTSDQljPyYQITNjAujCr5vL97dE/0Hdi1mu
	 7ny34MA+Mbo2GpRT3yBw6m4oe70V84rgw7iX40cuZmctT4szlMQD+q+HoDle2upJMZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=YCgtZABJ;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4B47606A335
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:08:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4B47606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=YCgtZABJ
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so25425495e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:08:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797858520; x=1798463320; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zSGNULJ2/NRJTpTVYtuXPQCezB9MDLEYs/byvdCu9JY=;
        b=YCgtZABJIWGLI39z2wIdMzBRL9VFOVZS1iUx+Yx+wdotQg2zMkGBO0Q72zQz3LM9wW
         /AdLotvW4NG5m2d8wZm+Y43+424rw6nxEmAZ1gj55+ukpgMq2zt6ZljyEEiJ/3FM+WsA
         f9ImtwJwFFh3UtwCJgoRZlOzXO8K+ez7msrFdDzHrWujZ8JCzvPwmPsBysdqw1RNY0Ph
         IRNT8mo74SmsJeX/beOswFSw353Z+6Tz0RRWBKe5E0v9bI21+jfVCcavw86p/DuUe6BS
         oyXjBEN53A0slLTjSBaYAA5teU6RdGMzsErSZP80x83DVkXP4po9KptQTPuplAXNNx0v
         weqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797858520; x=1798463320;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zSGNULJ2/NRJTpTVYtuXPQCezB9MDLEYs/byvdCu9JY=;
        b=JsQsP1MjbvUs+2I9sLiQNiVGNU56drfwWyBNhX856/u0qtdNfWEHX73dLkh7guAyvu
         oSCZpG4IGIafW4q1alc8mC/9inb/cYm5tkIcJuaTBMmKBaOGPwOgYRm20gs1zA8rSV57
         HoonMtJOridWtsBoS6s6VIsPVUSAYlW/mpW08vWV0Y1tvif1ALSvR2DGV7mu8Fv1K7F0
         3JE40YNRsEc4s/erfIO7lkFf5wie3FIpr+rz2r5WyhwMuiLXpp69wL5cgttnEoWGpbJm
         TJb2k4MZvAYsW6LcxFBL0kz7CD+NE0cwfXZ1HMQDpTC5PjMhFSTg58KwQDe0NbFnJFu4
         B2Sg==
X-Forwarded-Encrypted: i=1; AL+hErHJ8c4wUcm2zWXB/m7UwpYLScI8hajtNYUxJgHCgrGxvBnJTHhsDZ7uUvGUOE68fxvV1jCpbGG/Gsgfa4Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkz+hDjBlnSAXQ+eBf1rdudqonHLXT02QCiCJTz3y1Vr8/jMv4
	dYsUCR2dRC8+b4Lfab3ds/qgBUK0SzpgL2i/wz+bfo6f1a+8mjb6Vr2MCTRZCWlF4fo=
X-Gm-Gg: AZFdTZfvSvLlipg9GNpP5XhAuhlAMmyaxYOw+bGVXMj/MLb9Usjgu77gWgTOOzCszB5
	ZNDEQJSRAcTKUKU48ygKrlMb7g4i+1Ab/zJ2hmlJ4dbLx41KCq30Ylkf4TROMDwxn+AaTix8cCK
	GiLBgEpjan3DgHfn5G32Wk6hAoqUYqCqmGYQrraUD3oOc+p0a4m6OzSp1Cr5eXK6DlrCwV0bi3X
	nKbjBKmwA7OqOgKtJBPl+RgpGkXMbEWubUs0iaRL/45qy9sigXihRFOLLXz0RuNkXtoxyfuzdYW
	+UR5GMRRa0cjX1p7u4iRQnRfhwpGNUfQ9k8iLKvfEZE3R6e55KdfDXg3zDaUS5bLXQFwPgxTaCe
	+oEsYdCItAaaApGXmJG2NCQE7xZWT5C42ZjzZyZex4wceSnOvazTYA8TBuV1EqrwxDdjQuVecVX
	0WJyF/kai7lErnZPCg5K+7lxS29C4opjLQljW0g7I4Unz7MuKEWZX9QA6JdnSYMRafLCDHTqZDt
	tjlTbrxB11g4zMmjry2kkPXbvug3LqPUAxQ1Vgc4iUUsX8djttKZLuCwId8l1g+ZE1nqR0FYZnx
	fGkuZ0QMP0u+vex9ZcSYcYfMuL9cmDMo+gfLE0+coiv9fbz9fJzcf5ehKYiEBZJCLTwc/Ttofe5
	Tg6v6bz4paXR9r7TyTzVwln+WcEAI5QAnepbBOzdnlSrcaN6nB0jn+qy4TZ1jsrBze+P7UQH/3H
	HXDLiuy4I=
X-Received: by 2002:a05:600c:c088:b0:4bd:b54d:318e with SMTP id 5b1f17b1804b1-4bdb54d367amr88297365e9.21.1797858520054;
        Mon, 21 Dec 2026 05:08:40 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a4ff7f6sm46191985ad.32.2026.12.21.05.08.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 05:08:37 -0800 (PST)
Message-ID: <57c614be-21e0-4f39-abb3-1aa9942734c4@clyso.com>
Date: Mon, 21 Dec 2026 14:08:27 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] fscrypt: don't report errors as policy violation in
 permitted context check
To: Chao Yu <chao@kernel.org>, linux-fscrypt@vger.kernel.org,
 Eric Biggers <ebiggers@kernel.org>
Cc: Jaegeuk Kim <jaegeuk@kernel.org>, linux-ext4@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net, linux-mtd@lists.infradead.org,
 ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261218120533.2866891-3-chao@kernel.org>
 <20261218120533.2866891-4-chao@kernel.org>
 <b08c8359-0a79-4dae-ace4-34b1de4a9556@clyso.com>
 <953b151e-4168-4392-acf6-22c69fbe0063@kernel.org>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <953b151e-4168-4392-acf6-22c69fbe0063@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On Mon, Dec 21, 2026 at 08:15:07PM +0800, Chao Yu wrote:
 > Seems even w/o patch 2/2, previously, open() may return ENOBUFS when 
dentry
 > cache exists, then after patch 2/2, it becomes more consistent for 
all error
 > paths now.

Yes.  -ENOBUFS has been there since 2d332d5bc424 ("ceph: fscrypt_auth
handling for ceph"), it is not something this series adds.  2/2 only
lets it reach the first open(), link() and rename() too.

One small note: the cached open() gives -ENOBUFS for regular files
only.  ceph_open() calls fscrypt_file_open() only for S_ISREG, so a
cached open() of a directory with a broken context still succeeds.
That is the separate ceph issue from the end of my last mail.

 > For the log, we can return -EPERM from ceph_crypt_get_context() to 
keep caller
 > to print "Inconsistent encryption context" message, or maybe we can 
print more
 > details in below error path inside ceph_crypt_get_context()? Do you 
have any
 > suggestion on this? :)

I would do neither, and leave ceph_crypt_get_context() alone in this
series.

-EPERM from ->get_context() does not look right to me:

- ->get_context() is not only called for the permitted context check.
   Every fscrypt_get_encryption_info() caller gets its return value, so
   open() and truncate (through fscrypt_require_key()), readdir() and
   so on would fail with -EPERM, with no "Inconsistent encryption
   context" message there.

- After 2/2, -EPERM from fscrypt_check_permitted_context() means "the
   two policies differ".  If a filesystem returns -EPERM for a context
   it cannot read, the two cases are mixed again, only one level down,
   and link/rename map it back to -EXDEV.

The ceph case is the same question as the ext4 one in 2): the inode is
marked encrypted, but there is no context that can be read.  ext4
reports it as -ENODATA, ceph as -ENOBUFS.  The MDS stores fscrypt_auth
as an opaque blob and does not check it, so for ceph this is the
"somebody else wrote a bad context" case as well.  I think both should
get the same answer.  If Eric wants them to stay a policy violation,
the place for that is fscrypt_check_permitted_context(), which can map
the ->get_context() error for every filesystem, not ceph's
->get_context().  If the error is returned as is, as Eric suggested to
you before, that is fine for ceph too.

For the log, I don't think ceph needs more. 
fscrypt_get_encryption_info() already prints

   fscrypt (ceph, inode ...): Error -105 getting encryption context

which has the inode and the reason, and it is rate limited.  Losing the
"Inconsistent encryption context" line for this case is OK, since that
message is now for a real policy mismatch only.

-ENOBUFS itself is an odd errno to return to userspace, I agree, but
that is for ceph to sort out and not for a fix that goes to fs/crypto.
If we change it, I will send it as a separate ceph patch.


 > Either way, I'll update the commit message table to not imply only
 > transient errors will be propagated.

Thanks.  Maybe name the two cases there, a missing context (-ENODATA,
seen on ext4) and a context that ceph cannot parse (-ENOBUFS), so the
errno change is easy to find later.

Thanks,
- Xiubo
