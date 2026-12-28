Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798484608;
	b=AxsKRmGY7q7JpxxZy619KBSvR1VQz7HYtDOg8s2wykRti5IW6h/HzLggBjXdwuUNhcoP
	 A+gewrG6akbHCEDAtckXxguwtnDUtlJO7qNs5VzjF4o49CxO+NNXld1PgFaAQqbOyHe36
	 zmJTLrGeSt6TMOw9q7JgKr2PqexQ+cPLpGB+OffGEAOzH4pG8xd/dlEqzxnQbNVZrxli9
	 GP+ccDTPklUBoqyZmekNa2GRX7UzazjrwizDvfkbCfjojgyoL5MYPtRsBDfrOnLp3J0Kk
	 oYpZkMJ3H4hg89FHJrFO2P7PKQEVbE2ryOgFbL8xtEKMZ7b30inHO4jOjHpt/6eiYzg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798484608;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=iARY1/aulZ1JIDMs66qn6QlLH+t3jl5Lu0PiblVBUj4=;
	b=rqAke3k0kcdC7rNC/eTk0kdTtQuT12q5SCme9z2gZ4ItbjrqEChpwYcmbgYmzoTUFv3W
	 F0U+wXz4TNriXpJWbmWcuVI5vkFIqEFxtuKaAn1Aa85+RiM7fqYEbz1XomYRFSFiE1CVr
	 OmP5tFgTvVphj4eUXXlclAN2VG353EXNeeZs10P/+037gfr4TluVVSeanjhIdx4xXevPY
	 6kweJfr9OV/bNlgREc6/Z+X4MbMhf2pDm8Yo6gZ8S6t4Q1Ip9ilNlSmx6zRx7Nl/eMqkY
	 BT6vYLbpfLn1EnPnUuBY0RbGYJkFgUi0+y57GQOOpeW6luB1IEFGc5q1Mh17W66IPLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=iQfGiIIj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21C5E606A685
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 19:03:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21C5E606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=iQfGiIIj
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6d27e65e629so8872261a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 11:03:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798484606; cv=none;
        d=google.com; s=arc-20260327;
        b=o+NdBIcAgYI6oZJ/fIAYChpJaaC3MnG6iV+j/vVW/pQ3vb3dlXL+12ewA8fgBEWldW
         5hFiM2fDwE+v6p/eXwyANC1xCxTi/DDQYHU8/A9DUvqMvnjXtbv9LKYg+Q40rTodWkWr
         q8RkQJRpIn6COYSoCOEvvv3sBDvUrFuaxANarzgiyj6PLa1YJnIi+FAIsJtYXw335hH0
         BFPojTuldfepnXD+HXRybtSS5oxVXcpdq4JZo1XktIEnPH2dDTheaz0oW/uGQe9Dpgwg
         vrUSowpVczVruXTcYAOfZE+zILpXE/3cPbJefMYMjSccfzYl3Fu70sQHaFx+ZHfbP21z
         ePMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=iARY1/aulZ1JIDMs66qn6QlLH+t3jl5Lu0PiblVBUj4=;
        fh=2MtqY9Odx2OLOCb83D3C7QjfLDb76NFttg5AMJLKR0Q=;
        b=F1cdgzLLD7T7hkyKEDiCW+3lP6qxtwCxbYfcEK8BVB5su4efR/32cEmTJXX4cd2pBY
         XspEZy6Dwg0f1MaZ+uju2RSp5gtW6l8LDMrgjX3nQGKPEgz57BwlBCuFvQ2vgIfEEaVw
         xmoeoyV3TaG2gV6z6e5AKIWb0hNJzaMWN/bdtsBXoQ8PpMV2YTsBtJd4nxBIUcoA5rWB
         Pi8VtgEN4wa/s1HQDjghy+Ja1QMRpiGN+fDakn1eHgxjs42VbKvTibmB5guudwyAgEjq
         tbQWl3icp7beac0ccXSJ/Ky8+8pCE9zbXGnGbDrlUK/gugUYpOcPq1EM7dO1VGI6mDol
         5g6g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1798484606; x=1799089406; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iARY1/aulZ1JIDMs66qn6QlLH+t3jl5Lu0PiblVBUj4=;
        b=iQfGiIIj4o7MvkTRy/3TpFc8QSk39pMG88nTXx8VBQpymej5wE4Eci+PrD6zQh1ukZ
         a2d0BAtotXqrPnq+fylCyzr9diFInDQNIIT7vU7GKbojo4U+TpLXmQJc4NoEtW0VXg4M
         69fSavhNRyee2vjmpDqKe9WleO7GjBjdoH09Y=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798484606; x=1799089406;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iARY1/aulZ1JIDMs66qn6QlLH+t3jl5Lu0PiblVBUj4=;
        b=12Z/4YyuxomfuDOKUMPk9eSXyqiwiMWaJzQOYLyKsnDsMznnWNE4LMyzz+j0qZkJcA
         ZoyW9/SVC9L9XKjrZKMBl96f4ZxPx1fjylKFzuL+lGxPZkwMtMPZ/TFQh3JU8jzV2Xs0
         3CtjfR019g4yEuVkBY6v7ecYCPVtnMwEkwxGXta/GOxFfU0TuKCXJd/dDKOVpnyPRmme
         OG2jgRNimshFd/jk2nOcumHJuKvJNEN1N2osDxUraTGbx4m6Hw3lfoVjWUq6SpmXtpPP
         vKbbTEcUJ4EXYw0bh7iI9PsUPUCi4jLQA0lVejziRuTsKeGkZ9AKCP8A8m5n2LvqTk1z
         MwUQ==
X-Forwarded-Encrypted: i=1; AL+hErGY1R08rDSfnDvEtlUAc3v7RLBtB97S6/STDj4i42aUXr0N9fS6HqDeNwkeGLZXJnjfyy5IXrT6++uEiq0=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6sTdZT64hG0tC5XHohfl4QgwajZWesszfsVREnBF7jfxQUrRM
	CpTAFxK9nowM1oVAKi/WN5GbqOwdE08UDMuCuST4kHDzxtgv5F1/2nde2B3zWbtQgxFdcjoPlxZ
	Fy+CUkYycQs/pzjPJkj/REMDON5tIOYb5b717jHxE
X-Gm-Gg: AZFdTZcRR3Ec/DWKT1Tt7teoSy9D6L/UOUM9wkUro9eKXUocQUEwz7aijMWiOAeEnIO
	s7HVqItIhTl7m91Vs/2UMqFCxVJgGfQQbxNr6JMDAqqo5XJzOHLjk2Z5PxMuq3yMc6wQ+0CQrnl
	bHqp8PohrDLJ6wjAaD5PVVyrEQ4RwZhbUsG2aZwdSLNhXbmLSvt3//MxwgTVIVX/Dd8N7rWnw7a
	ZVfwprpsOM0cAtmDxY4gOmtXR438C1ouHQqlsFaF/0hsn/D86bZ6zS24kwKMjZY0SEsrQob08lh
	Yl7opwzEKna3/YMkqVaM8AN34B0VM9eOUfku1+3sOnJgZmsZFFs3aj78WGL98/Ij8bjPN/B+7+t
	82rlK4TXRTgEhuxbkerhl25MScopcR5BcnPUpp4mSuAeSoGFu0U0FeYzV/qnnbl00kiIde5GS
X-Received: by 2002:a05:6402:274e:b0:6d3:898c:3e5e with SMTP id
 4fb4d7f45d1cf-6d3898c7c97mr11884850a12.44.1798484606131; Mon, 28 Dec 2026
 11:03:26 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <tencent_6C12AC5A69314DAF5A28897FDC1AEEC3AA0A@qq.com> <tencent_676E2DF7C1541956F9B48EA6B52C08C45109@qq.com>
In-Reply-To: <tencent_676E2DF7C1541956F9B48EA6B52C08C45109@qq.com>
From: Victor Nogueira <victor@mojatatu.com>
Date: Mon, 28 Dec 2026 16:03:13 -0300
X-Gm-Features: Aa3M54oDGthKswigzlriYHXyw3R0T6_pvLcTL8oz7dxfitunju_RD3LqMp3vkWY
Message-ID: <CA+NMeC9Z3c7qZb85iAAVg3pkZSb8-V1kz9j4q+VJM58eVRAZNQ@mail.gmail.com>
Subject: Re: [PATCH net v3 2/2] selftests: tc-testing: add qfq reentrant
 qlen_notify tests
To: Hao Chen <pikaball@foxmail.com>
Cc: Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	netdev@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Jeremy Jean <Jeremy.Jean@oss.cyber.gouv.fr>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 11:28=E2=80=AFAM Hao Chen <pikaball@foxmail.com> wr=
ote:
>
> Add tdc regression tests to qfq.json for synchronous qfq_qlen_notify()
> reentrancy during qfq_dequeue():
>
> - 7e31: drop-on-peek in qfq_peek_skb() with one remaining aggregate.
> - 7e32: drop-on-peek in qfq_peek_skb() with multiple remaining
>   aggregates.
> - 7e33: nested qfq where inner agg_dequeue()'s qdisc_peek_len() drops a
>   trailing oversized packet.
>
> Signed-off-by: Hao Chen <pikaball@foxmail.com>

Reviewed-by: Victor Nogueira <victor@mojatatu.com>
