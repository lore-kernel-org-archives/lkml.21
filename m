Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.193
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797593371;
	b=imuEutl6R/ibBCUO57ECuklTWlP73sPeMxpAYWt1oti4kFfUoa0i8NWFzcWcpJbh1gPH
	 DABsyAA4bHDCwOYMX0S0uRmE1Ohvix+qIobL2r5EQPKhRzQmy5uE6zomQuTSUxv20SXfE
	 vLSQ9jlN21qG0Z1LG1V1vFn6rDwcNAGmeDKaYFunWoxBIZ2Ak1Ow+FEdMP24OCYL4bl7o
	 tF4NkEkbqD47l2jfPHeenkiggq8ZVscAlYhuneeJzUrAdGp2z9Y+8M9NMgEVmwDpAhBzn
	 O8G4nRKSD7ASf+dTDybnUI5cGpVEfR1DrxR8FbllxAA7HIHd4/UREy2ZmjyaOj8ahYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593371;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=aGLeCYw+97n2JDCDmU7jN/H9zeyPJkl7eRucxCDkTR0=;
	b=l2gDob92rxqfBGxXvyWY1fAMtEJJmaxy/npmTMCVFoE/XPSi2Wg6OXh27bl9Geq3AOnH
	 WdmU8Aq1kLqfcW+6NEDfyy9AQUgmaj1IdGB9l68we5E7hQXQXaVS5eYcigtZFdLp7uylC
	 S5G7P+ZLj6vSeE4mQTOkQ194aVpQXryw9tUlrXJjTcHZZ7fYi1tmwRDOskQAfru9RpInO
	 XOuSbB6G/zkV4uw+gB8N7TZl+esg6aFRFoqGHpynbMK4OWagwxX1fcvuNun2MQrFRqInJ
	 rH16pnzHlQWYuly6va+702sLe7UkZ0DkBRN8Iwi3EB9nSBYbHkRDRm3mHeDzUYm5bDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ixsJ5TvA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.193
Received: from mail-oi2-f1.google.com (mail-oi2-f1.google.com [74.125.231.193])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8972D606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:29:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8972D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ixsJ5TvA
Received: by mail-oi2-f1.google.com with SMTP id 5614622812f47-539d2baa897so590042b6e.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:29:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797593370; cv=none;
        d=google.com; s=arc-20260327;
        b=h0BEtrFEPSFdkwqandMHP4tSEueQlnwzV2+O5SApSbYgTy4hD9+fp72TSTGaxd5Kdh
         Fy334mz06+X/NnWmNWSL5gApwHG64QtuhUP66x3pza2jKuMqPQ2CNRY94/aOfXFmqiJD
         3yhK96UF5OuxiMcyt6BJigh0uQ1P+ro9Hzdo0wnzB16ChjKXMbR3KO5Jygt/1mflh+87
         lnMrwgcELgnLV73lf4dz66v1VtfhOeyxrAWivlMoOgDnu94HZsCbtQg8kyydgPPjDxQq
         Sh9Wq6skTV5h6jrRRqblw7kc+QBgpg27JKgDHlv2LX1aGD+bOMz2GxTp+AOo0Y0Q8c3x
         LOzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=aGLeCYw+97n2JDCDmU7jN/H9zeyPJkl7eRucxCDkTR0=;
        fh=9IHgzGudg1cguo4rkx44ITpVq1Mtg01v3GwaGGdW1oc=;
        b=p6O9JeCpmXXeVHH2+aDk1LgVCItIVvbx6Nr2N1LFI/TViyAlSFfttD9ZHN+M5eUHsi
         MNp/rsZDgnXBDGSsukzXD8xdLPSU0XBms+zHGZBB/qzn/KUV+6Ez5089P6jY9PqSV8sM
         z5ffLTaUzmvn1BtL6udE8Brgo9CF1e6+JLSDUpgbDXXs4A0rM9My6Fs4ZH6f7f9kfSdX
         OP2av0psIRB/N08zJsG3S4f1czjrS7ZTrhoy4pZj7khBAsuO3Zas6SdFUpeFoBWKpwXB
         NnE4f//FKBltL5uAQuQuBOfkTixEbvumIbgszRfuG8p+VZG46+Hvhv9lB9ZFQbPNXiGd
         efOA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797593370; x=1798198170; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aGLeCYw+97n2JDCDmU7jN/H9zeyPJkl7eRucxCDkTR0=;
        b=ixsJ5TvAHq5CkPloXTJmcSsn7QrgjBRTr/pLkExGAc6R6+aFaLSC31d2f+RfpPHEbP
         ta9hb35AMBOoycD6LMpSAvfxt11CmxxbRiv8AztUxWF3UJd2eC3w/4dvG9fMR+zZotqf
         RVkYdU8V6SleMxMYviIV6tzwY0K8xSyeVIKObnvANVn4V6kNwax3fdXZ1ifGtDIM0ih4
         fngtk0XrlQzGt/OkzDDx7gW66jZmFHEzGO6wPKjwCbeuqcInUwrQNCMT03buaG44d9wk
         LtM/Rb+qbeZKWnF7Jh7M42pTw5vw/IAM10gNoraagNxYKkAEG1DfO4Jh3WKlXp8TkTOW
         gzkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593370; x=1798198170;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aGLeCYw+97n2JDCDmU7jN/H9zeyPJkl7eRucxCDkTR0=;
        b=ngkchtbtFM4vj6CZdZlkjyzUlBpaz3Rm3lwR6yHoY2a46dpyG8KA2J6OXTJpqRgKLp
         GhlW+Fhv/vJchjLSqhlksvqA4oMDMs9Oe6mA95/l42vMDAvgOLTHgItBTFFvB6KSM/bx
         X7Uza5c3U3DOHfv6tMpCT5sA9uvzK6xh3IC7rGFUVmsfDe5B5v0Libxu0ZNPwCGXwLOP
         s32ElnCmkLo3HnhSiUD/Fiyq3X30VZmIr5ZsrvCGkFlsAOCycT0q2pBUtVHml+dH9ATU
         KCNSIL0Y2mNjNh2gSjm1quxUQ8iAHHSvmXEaVXLXfEq5JmFPr5wT4JsGn6RabvGQc5lR
         VppA==
X-Forwarded-Encrypted: i=1; AL+hErHwFBX73US49v2mHkfYsGH7IvaN+H+BxoMqhfDQT/xKRQIbrEoNCPeIwvuxZKjC8tFjqxJbTxBmty6/Zyg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHE0zXuhpPLSDdygwSzHrMrahbDbEZTNkW2CBHm8B7Z4gUy9c9E
	L+sjCgM52aISxfdx9mnox7NE6AGM5tnyc7x8k3u9jgPy9cbmz4gWiaX6e4xdKlTNGo2DhA/MF7R
	7mvRUjuYJkrUXTe3/FFBUTHRUtQ7LxJk=
X-Gm-Gg: AZFdTZcLXcpKk/CQCSextp9YJ8EpyU4I7Y+DY3dkkg5Q5OW6DFPuk9aSlj+a0CK/ODF
	5xbnPns4P/b2NmAlBlpMS5zNn786t43Q3qesAVY4w7FhLA9kDwkK+LXUN407WYcGjzm+duDrJQP
	pO5pwYSsT1aJy8WE1ZdqIlJIKGCsdCxw1k8bEGU4TL+q3psWNaMIX1QmB5R9fHsU3buIn3jSdWo
	KnqWoLfFL8hNCBZZ+CzO1NViasIYijqMPxxNtLhjFxUdK3EoxQKgZwXqYGgYCoMVAVNKw4A7wvO
	RKYq8Yv4Xyshax4qu9T/4dPlmLmWgGN/7CL9LSFNshH6ilUFuOr/MugAW3jch1GGPnpaDJGJnhK
	FL6HiYyMCFOVqR4r4us9f8cm5BJj9KfHXNMr89X5www39zq5LOdkqxA50uuYiAZU7fPz1rfaqBT
	lKSiHW9G6YmGZBrUik+VBx/rUCt/6aCrM2FO/BZ7nDzhq3YAPG8PjRhIOJfvUdUaz/XlQsd0PR
X-Received: by 2002:a05:6808:1522:b0:572:d0fb:ae57 with SMTP id
 5614622812f47-583c00d8405mr1367402b6e.28.1797593370515; Fri, 18 Dec 2026
 03:29:30 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120085135.40368-1-dennylin0707@gmail.com>
In-Reply-To: <20261120085135.40368-1-dennylin0707@gmail.com>
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Fri, 18 Dec 2026 03:29:19 -0800
X-Gm-Features: Aa3M54pGdWdys9CELva5w9c73IXGg1sfTRkGrcFWxWUcrW2N9a7uo8BZWNbzFQQ
Message-ID: <CAGEkeHfD3Wh3ZacCKA0zWN2XD14MByV-KRQh0W343My7pLnvpw@mail.gmail.com>
Subject: Re: [PATCH v2] sched/psi: Check CAP_SYS_RESOURCE in the initial user namespace
To: hannes@cmpxchg.org
Cc: surenb@google.com, peterz@infradead.org, mingo@redhat.com, 
	juri.lelli@redhat.com, vincent.guittot@linaro.org, dietmar.eggemann@arm.com, 
	rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, 
	kprateek.nayak@amd.com, cerasuolodomenico@gmail.com, mic@digikod.net, 
	gnoack3000@gmail.com, didtldms2525@jnu.ac.kr, 
	linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 20, 2026 at 12:51 AM Hungyu Lin <dennylin0707@gmail.com> wrote:
> Unlike capable(), cap_raised() does not check against the initial user
> namespace and does not go through the LSM capable hook. A task that
> creates a user namespace has a full effective set inside it, so an
> unprivileged user gets privileged triggers on /proc/pressure/* and on
> delegated cgroup pressure files: windows that are not a multiple of 2s,
> served by the SCHED_FIFO psimon kthread, which the N*2s rule was meant
> to keep from unprivileged users. LSM policies that deny CAP_SYS_RESOURCE
> are not consulted either.

Johannes, Suren, gentle ping. This has Micka=C3=ABl's Reviewed-by, and it
still applies to next-20261217.

Could this be picked up?

Thanks,
Hungyu
