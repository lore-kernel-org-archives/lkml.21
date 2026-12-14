Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797232294;
	b=MP30EUvGDH7UOH5iZpMyLDVNTTheFog1VBnINp4q/Ab+h1g6r7T2/Abfh4Z10CoFTMiu
	 3nruTaAhAiG/jyo3J5kWWUcgOsqQXHVY/PJE4mESbeU97njFooFgaFgiDMaezmjAIiTqa
	 HENH9nPErFR+3cbkf9W8JlJYA3B9p5+0oWRBOyZvcYku01TsHn5fDmXrm+7nItQcIc/9Z
	 zam/ZG6GzFkVvhx3Gk4a56UTispDWKjMajHXvs8Hs+FVs9hLTmpDFBPt0PoWfqNSQaVJc
	 38X9VOg1jxMEoZXLh+nRPTH3tnhEpoc6sN1KmAdAMe0EbZiJJ0runB89PuqoroqeT7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232294;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=w0LQ0n1qQGWScRMubpnxVCXtt5wx66ksNIpEFDqpguk=;
	b=FdJ/f9Y99ulfzhn0aUAGAnAzOumlYYNlf6M3vpcqry9yNCx3ry4lFsYKgrfxHALFIsAY
	 zKjxjGX1GlZFzShhovTOV3L7pj33xPU7gA/t/+ew19lWjnMlSanSJzrVgssjFYjTtkk/G
	 ZUQL/g6v55KyCg8E0EVsZuZ8cwug4e3i/8PgHgjHJ/Y9X1S6InevgQheKxf+oXXprvKZi
	 /YpdBvdFMUl4h1W1QpDGpWtqgQMIAJboAf2/orAciBPf0giW8OW0q+nUbKMVsk3bfOl9n
	 Fx7KgeR2n4Nn1RuhBKAjP0GBhq9BEznkvqyA7SszzktGUqt8k5Jp4O8gK6OkuH501jw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="JdSh9PQ/";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=tndKleSY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 005EC606A32D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:11:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 005EC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JdSh9PQ/;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=tndKleSY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797232292;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=w0LQ0n1qQGWScRMubpnxVCXtt5wx66ksNIpEFDqpguk=;
	b=JdSh9PQ/NFUoW2TtsaHRyR0XoenP0IvzKV5HS8+QnwzkFA20NwojMMCaGaDY5XGJ2R7Loc
	3qN/PveJPLY/dvqZNLgXcIyaZ9GmnrmMjUJfmIXilPte4nXM+4sCxuXKGBHZMz63dCn9G0
	pypnD+m8Iw2YxIKyRpCZcjWOLQWKV+w=
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com
 [209.85.128.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-513-cniOam9AO32OvaUy4thnUw-1; Mon, 14 Dec 2026 07:11:31 +0000
X-MC-Unique: cniOam9AO32OvaUy4thnUw-1
X-Mimecast-MFC-AGG-ID: cniOam9AO32OvaUy4thnUw_1797232290
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b30ffeb2f5so48841337b3.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 23:11:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797232290; cv=none;
        d=google.com; s=arc-20260327;
        b=WzMeq/QR523FDefTrPLFOZJ6FuZyA5E31dvyT8Smq/IUVk4jwmgkobEixur3c2eRqZ
         yX7tRY5XGdSxK4+tLvGiHBbjy+bQYE0+tvI2R7JvwCY1x6IfIcaZhCNRZvnx0P7MMpsc
         MGPZQzbPkOQF7fvMS7/ymzOEfDsQE7e+o4FeBaWlFj4wRt/wmanQv7xBqcyeoknwDfte
         cHvBTbYErd5eSLDFxd/tp90cc/ZOzpDHWVCdbQlGJHDJsad/ZLFdzI9zpUN9ITlDZjQu
         FDz4v8xIKzkacL48sTumOxhp2u6tJ91KxggWYvsOUITCwD8i7xhDZyPSRZ/kqabF3RbR
         gp7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=w0LQ0n1qQGWScRMubpnxVCXtt5wx66ksNIpEFDqpguk=;
        fh=aVyYKEHwuX9M9kRsxj8g1FgeHRv5Z96Pd7NuQ+URGeg=;
        b=RhztQwF4W6AseNOX6uADN5fX8Ws2Fkkyt2JOhQN2wvBYz03uQi41ncepprgpFCVhQB
         4Gf+JL86IosHIfFn7eiZFBgc37K1tOAiE0GNuuWGoYJZG+zStTCqndK06KBpw5CY7OVC
         4eY10VSAXTnHMGxHaf4OEJrS1GeVxMlHLqU4N5RCsQZkaNiX28duagorJZaNxybHkpuM
         W413lNIutMV5Plj94QHxaWq5+Yj/N+c6MdZ726OsS5gBB2ksBXWY2cWt9qIoVG1cuFqV
         Tuqlkt+in0UYbzWIF33vQdV/GJXTmdhW862/zONnfvJTJx6jj0WBXz3yAVin0Bk+y2NG
         sHPw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797232290; x=1797837090; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=w0LQ0n1qQGWScRMubpnxVCXtt5wx66ksNIpEFDqpguk=;
        b=tndKleSYGF+vlpTZpLpa+VgZst176zrc/zTaecp8nqLDE6WrhFnT/7jzIkf73Iu10M
         aj+qmC9czeSWuhfXwmOicr5SHmd7wF6iVhmFLPMzg/LNImdzuEwLUGVf7o6j1ZDCY9c2
         eeSF4fhpb2LjY/YAIQAORU/sXcX+XFuQ5aHo69bp3YShQImxPXt8x0ezQW1DQi72+2Is
         z1nGEsUDZMfjVcxoBiUg63lbFhQRLYU9xeWwW/at3N8UpCTQRyO7WvS69hwqri9vQvmK
         wKRQfSlx7/55N+K/qHyn7sZWQxJ9dni4c8COZ+Imazq/vsTsIi5LZgIJD0jgXtmjwMsa
         3mEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797232290; x=1797837090;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w0LQ0n1qQGWScRMubpnxVCXtt5wx66ksNIpEFDqpguk=;
        b=eXpZ5J9mp1oUWcpyi8MxEqMQLbKrpz+vOGqbod+IAFEn5CfWAoYOVqA9A2lYLpotFI
         Rhh/0j9MygTSy5ZwYHtlEbN5YB86cIPCEZit+zo9SQVDedsetUuX1KbdHZAMce6hYYCb
         W4TblixJpIw7sUf+Y97ubHim84TdQ3x5m7iE6+FEOdYacv1vL28FhHlFRlrVlKfuWqhK
         F1fHUso/sL7iMwo9GqHojUJh8bYNgdzQ6AERDW646KJrarVsd3fOJc/9Rn9Wa+tswEWp
         WIYNNJlePRhNMHchsmIyA+FpqdWQl8ya6+YMhowYivB1DkygfvqSej5uJEZ0LPnkzio+
         znjA==
X-Forwarded-Encrypted: i=1; AL+hErFyz8ythkE49ySZfzrAvkmzGwBGqH/+4u4LDU+wJ2YD6Ilm6TnL5fiqAWYOZuxIcV0uwJhC0XbCFWefvA4=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9n9Hp/S7LprPw3htaoWDVrdbaB12qea3D0TPusabCPm8Eg37D
	GcrcDh+4FUCaHfirWxsJjDMNASAsRSH5tC/s2+ZoAF/U1mlaoNaL0R25S8emTZDxwcXcF+I2yG+
	Aawbg9nZynUcVh4W+t6PwIp+0HW5yjdhojUjsfJdHDKzmzXRWAC1snXIfkrRByN5r7+jKz+VFoj
	1726iWeqxYWaeGZIs3URsyRj6ITde0El5rhWVDF3p/
X-Gm-Gg: AZFdTZehJ86X2MFgBjJwa4LmFO1WkmTdRtNW2ihSl40awKTx3bOaG7DXIxzrqJNfIhR
	HaoPpoHiKNdwDlOE3tTZfA/i68ccNv56+7rwEu+88tbzrdWhV5sIpQDBmD9+pNObpWgFZgagCT/
	ChK0s+gImmmyDQdzN9Fhsk2J5qs0eksX+skWocTK+fvGo+uw4y8ecTnT614SFBaWfoIWg7bJXKz
	G9RUbkxvZ2A4tWpedEfbzQEUQy6n5YJQfpZ9FrFXrmPKzf/MM8wlvATuag=
X-Received: by 2002:a05:690c:6989:b0:8b7:5ae5:4ce9 with SMTP id 00721157ae682-8b77797c566mr26740517b3.67.1797232290338;
        Sun, 13 Dec 2026 23:11:30 -0800 (PST)
X-Received: by 2002:a05:690c:6989:b0:8b7:5ae5:4ce9 with SMTP id
 00721157ae682-8b77797c566mr26740187b3.67.1797232289734; Sun, 13 Dec 2026
 23:11:29 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211045934.3948-1-yanhaishuang@cmss.chinamobile.com>
 <20261211045934.3948-3-yanhaishuang@cmss.chinamobile.com> <CAJaqyWcGyM5kdX+CMGRTc8LLABMy7g=aSHupYc8nmrCNMyyKQQ@mail.gmail.com>
 <20261211110331.16382-1-yanhaishuang@cmss.chinamobile.com>
In-Reply-To: <20261211110331.16382-1-yanhaishuang@cmss.chinamobile.com>
From: Eugenio Perez Martin <eperezma@redhat.com>
Date: Mon, 14 Dec 2026 08:10:52 +0100
X-Gm-Features: Aa3M54rjqAPdRA5WyAOHbDW89AsCBwt81TMaQkZ_PLTn1zbd19P-oGfVzw7Y1d8
Message-ID: <CAJaqyWdOBtT8_u9-xbYTbXNgh1bRnL_wBrR=EZhx_qcSJmjL+Q@mail.gmail.com>
Subject: Re: [PATCH net 2/2] virtio_net: restore the VLAN filter table on resume
To: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
Cc: netdev@vger.kernel.org, "Michael S. Tsirkin" <mst@redhat.com>, 
	Jason Wang <jasowangio@gmail.com>, Xuan Zhuo <xuanzhuo@linux.alibaba.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	virtualization@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 12:04=E2=80=AFPM Haishuang Yan
<yanhaishuang@cmss.chinamobile.com> wrote:
>
> On Fri, Dec 11, 2026 at 08:57:19AM +0100, Eugenio Perez Martin wrote:
> > > +static int virtnet_restore_vid(struct net_device *vdev, int vid, voi=
d *arg)
> > > +{
> > > +       struct virtnet_info *vi =3D arg;
> > > +
> > > +       return virtnet_vlan_rx_add_vid(vi->dev, htons(ETH_P_8021Q), v=
id);
> > > +}
> > > +
> >
> > Why not call virtnet_vlan_rx_add_vid directly in virtnet_restore_up?
>
> The driver doesn't keep the VLAN IDs itself, so it has to walk the list
> in the 8021q core with vlan_for_each(). The callback has a different
> prototype, (dev, vid, arg) instead of (dev, proto, vid), and its dev is
> the VLAN device, not the virtio_net one, so it needs the small wrapper.
>

Oh I totally misread the code, now I see why the function is needed.
Thanks for explaining!

> > The code explains itself, I'd remove this comment.
>
> Will remove the comments in both patches in v2.
>
> > With that,
> >
> > Acked-by: Eugenio P=C3=A9rez <eperezma@redhat.com>
>
> Thanks for the review!
>
>
>
