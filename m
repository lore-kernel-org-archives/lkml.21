Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798495872;
	b=Is8UnSGFgquQgpRDgDjakS5ltZZKVv5USEA0ZHO+6rQ6Nql87lbQFtdfMI32hV53WAnp
	 ZRjlE2/oD410R+vUsvQ/jhbYNDmjvylDUEKRn6L26rPN/zE5ukj8HPv/qoG+8Oinm9PMf
	 9vZY6IyybDcceo1PRGyW2onxd3PtyD+pkeKGRStKSu/y7eERO8AEIG/7nMs9SNIVugzUH
	 gMRJR6j6WsGttVGPqQl86wCs/zW2DNaaR0aBX2AI64WLLKxOSDusd59RuAtz5UisyUXL+
	 s1OcdTu61+n86XCs/BqJmKOUl/en8cWyDjv0GzcslKPW2ijDNWaHzkVv8LoL9XuWRWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798495872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=T1x+9CKXq9xMSyP90CEI6EK2bWhzA//C+06MtKLwVgs=;
	b=bqbYOUvUB2Fkf1Yhvk+20gSPr5Z0u/xzUaGLA3V3LOpQsQh/t6jU+Oc2RCES5SYfEBzb
	 lY5YF6kLhn+uMogpnG7yH6bhwts9/+QbCu6JdYb4ar4cKE5WjxHqzkNlTV9M9X9eIf9m7
	 j63N3BGB58isbGycGNSqsbkrn3sxbKy+RUQhcYF//LxA2KsgFd4SVyG74rfRPtHClLzaw
	 84xKYOPyaRhaDSJwi3JzVjQM+Mr8c+u7zAju2YEIpJfnYlNC3LZkQ3+oex6Q1HR1pzxyQ
	 r6ByqoV/2tYLvrufmZbLLcxlsDa0S/dUp6p5c8GST3vNy6m+/SDaJuVYbDTYPLLzoLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=gQ+7lufN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74CB5606A335
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 22:11:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74CB5606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=gQ+7lufN
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b9217a01f6so44236257b3.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 14:11:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798495871; cv=none;
        d=google.com; s=arc-20260327;
        b=bC1lHzJETOliAPSWpOargNeVDpNGA8qgGdpUV0/+iakKWm6j4bgninKNG1p9YIG1et
         gK3+pYUBls9BOiPTpwzIsoC3PVO3A7gfObqs/xzB6m6oSXjgBUF/JuW42tKgqSIooyBS
         EZfwcqpqSofDHX7G70/2KH/YMwD1TsaQJzLf5CB6wkxDzruPzjoIwwAKvuMpKUHCj7D6
         UaUOjVMAO6GF4EuwEQjSqpDW963qoel5eJus8WFW0x7mNhIot+mWVsSQhPJq1sNybOPJ
         ktJUDvqtmGztkQw7EpbB6pIz4/gn0AXIj7OHdUyjexTSnmddJQzsV+1utdwM+EmX1g+X
         vutg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=T1x+9CKXq9xMSyP90CEI6EK2bWhzA//C+06MtKLwVgs=;
        fh=AvO+NeVelGJae90Zmu0Pi78pEwbXCbVL4qL9qrA0QMo=;
        b=DT/6WX9FO3AyCeJ+FG4pwUj8BAAz/CFSYn/PrVdPYxvcHGpGCcTQ95WTSw2NJYUIB/
         9EdxKLMR3W1qksMO6kiPeCE7N3vWgIlUbxMhd8ojJ4c2rm0YwLC1TyNoO2fWNYRqH7E8
         9DE0F3cit5VcXMQU9c+EmRZGBogeuUNCEXR+T0zdANWEPK3USLs3IGvY6zyzUgTrcceH
         oHNzDbHNfLhbJ0HNhrD45JPIyoy6a67bNMTt4fhtPaRIMO2ZD+mbX7PempCANBIU+sWh
         /rT9bYdzsB6sQ/RtiH4tEw8ILg570R8beciajUJtmkT9o1goy+xuJ2VFBWNgoLyQ8JNE
         /V1Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798495871; x=1799100671; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T1x+9CKXq9xMSyP90CEI6EK2bWhzA//C+06MtKLwVgs=;
        b=gQ+7lufNJCJb209HOVXJPjkiGhilQ6JFC+O91hUDdNz+LY3j0VEciD9rqvwtnCwcZz
         HpBeRunfsKOJkDvcxhUglNikOCSuawcJ/2+HA39URdnwwQ4nBGNx8s4r4elP17H6wuHh
         kb+HQcRsGD+yivtbWxKkCprUqUe+PxuR2/IjLd5OZIrh0p4gCMFOjQVHuhyNcnaPumhl
         XpvsuDHLvP7gL4ipcCu+9gzg6lrt9pVfCqXnX9q2DogdzUoTJW2NFC9keeFOm8VxR7Kh
         SpZHCZu2Fv80jhFQ/1MyieaS3On8w5TO9C1yh8aHc8bi9ImWK2mznxYdLsvvBTEf2q8B
         49bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798495871; x=1799100671;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=T1x+9CKXq9xMSyP90CEI6EK2bWhzA//C+06MtKLwVgs=;
        b=IIrImK8rAh2vr3Sm1DlWi53WdAIW2jh46eEyXOmHUV8htMtEh8JJ0nxOaCiT0JATe8
         RBRqQXyONERv4jDtQ+Cf/tzuHApXX4hsiGy01Mihp/iArKfd/LL/Nb0sjFcTn0nQ6YwR
         R1FkB6FZ3mF9ses/EqqMtL1WsytL9MOyq/z+IMnlvg7fz4pNfLhRj4rk2CYqCAAsRkLo
         QkhWvNkLdk+/VOr7DGpMBKAWP/Im8DC9dxCFRPyt4KogxqNDCvLp8WEuVjjDsk+/89qs
         08pg62lK53t0VJgw/xpebvHXwTo65dOnkUd6zl0debjEWV6wHtuImlpeyeLZywzJdRt1
         +i8g==
X-Forwarded-Encrypted: i=1; AL+hErFzBUwUVJlEeidO7PWVhAYguthCbtBbmN8ovna+HG6xC96nXRBfty786vFVQHoZ0IdcNt96B/f6V5/4Q6M=@vger.kernel.org
X-Gm-Message-State: AB4q+uEkX1YV3WOPS4q9ixVPfHBTkkNUDIEYZJR5lWc2KMAlsR5p3b/s
	xVB76IpZhneeo0F1ZYYWYDmqAq6KGX8yBf4tXZD1VLayOsVEZfqx1DUut/CSSiTG8vWk9Qp4j+6
	COC8K7GQ6kp5aixmFmfY06wMyCVC9wGSSEvxVCOZ3
X-Gm-Gg: AZFdTZddnWu52ehU7LCwCUDgnDeDF6ZCGAAxbsSBVSGL3esfW6qjGvAH1GOBZppo9BW
	EhXYEv8hgGjSY605bq3yIo8xV9j5Z9+oSODGDyUCtzdENr2w6lGVVUyhlYAhhRpyINzuJH7W0k/
	nZz6eUM6umrtWYp5WNyVnSkneHRHPnCanglPGqwoWg/Ai2R4uVEVZut3zhM/FzC9yqgm12i9U70
	sJDaqyTBCNQCpM0Fdo6crr2obWbG1VPwsmBiznUJ1K6RysD4PhpqEyep7vF+Bd3OdTGvrGPen2s
	TyOgXOIhT+NlwZ6SLBSN1jX1Q0mi1n7M7l2mQJjXSxnNGDRricPAHpLD6XMDtX7rwAePCVHgliI
	+4HStItmlSNeXaZ70YdBiWCXC35LDoMbfoEAHJCh3ko/D7sO7X1XyUToS+fVOKgpUs/LUbg+iOk
	71lGEzFwDhvvHAMvcVqRohd0AKkc+PD8K7eAyZq6cbRQMcWZ7bVpSQj6LxQfiKG+LLM5bPbYyFX
	rWbY+ctQdsja9jAeHv4BwdblW1YY496rkkodUM0MG5WuXRdebF9udOc1SjCOAioODIOa6+LiRQv
	74aqx2dMH1h++D7njQVvYOffdqn7zrmzHFgGQB7b2WaaV5SOCR1PwQB1jWMm30DHSITyeH9G+vV
	lk+IBre37boyVjnhxTvM0IWih4s/KhKMYXf/DnMHIG1tLduagV4qlcA==
X-Received: by 2002:a05:690c:11:b0:8b5:104f:a613 with SMTP id
 00721157ae682-8b919308fcfmr61487127b3.65.1798495871335; Mon, 28 Dec 2026
 14:11:11 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1798465182.git.julius@bairaktaris.de> <b995d4c4db66baf7cee2a124c4c988a9edac030a.1798465182.git.julius@bairaktaris.de>
 <5ad8421609574dbc307a713a24839e484fa0e6eb.camel@sipsolutions.net>
In-Reply-To: <5ad8421609574dbc307a713a24839e484fa0e6eb.camel@sipsolutions.net>
From: Julius Bairaktaris <julius@bairaktaris.de>
Date: Mon, 28 Dec 2026 23:10:35 +0100
X-Gm-Features: Aa3M54pbjvNIJblMkFNQDC1r7TgJLV54FcaweQaAFPff4xS8wItBcpaw79-7dOM
Message-ID: <CAC1t37LQYryaxwS16ht2FryfTt9dJHNiKVHosXbwroo=SzD=gQ@mail.gmail.com>
Subject: Re: [PATCH wireless-next v2 2/2] wifi: mac80211: fix debugfs
 use-after-free after interface removal
To: johannes@sipsolutions.net
Cc: benjamin.berg@intel.com, miriam.rachel.korenblit@intel.com, 
	greearb@candelatech.com, linux-wireless@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, 2026-12-28 at 22:17 +0100, Johannes Berg wrote:
> I'm not convinced poking into the details like that is a good idea.
>
> Maybe we need (another) lifetime review of the whole thing.

The alternative is to remove only the driver's files, which is all the
recreate is for.

Julius


Am Mo., 28. Dez. 2026 um 22:17 Uhr schrieb Johannes Berg
<johannes@sipsolutions.net>:
>
> On Mon, 2026-12-28 at 14:39 +0100, Julius Bairaktaris wrote:
> >  void ieee80211_debugfs_remove_netdev(struct ieee80211_sub_if_data *sdata)
> >  {
> > +     struct ieee80211_link_data *link;
> > +     struct link_sta_info *link_sta;
> > +     struct sta_info *sta;
> > +
> >       if (!sdata->vif.debugfs_dir)
> >               return;
> >
> > +     /* these are all below vif.debugfs_dir */
> > +     sdata->deflink.debugfs_dir = NULL;
> > +     for_each_link_data(sdata, link)
> > +             link->debugfs_dir = NULL;
> > +
> > +     list_for_each_entry(sta, &sdata->local->sta_list, list) {
> > +             /* it doesn't follow a station that moves to a VLAN */
> > +             if (IS_ERR_OR_NULL(sta->debugfs_dir) ||
> > +                 sta->debugfs_dir->d_parent != sdata->debugfs.subdir_stations)
> > +                     continue;
>
> I'm not convinced poking into the details like that is a good idea.
>
> Maybe we need (another) lifetime review of the whole thing.
>
> pw-bot: cr
