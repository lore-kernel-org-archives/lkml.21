Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798258680;
	b=N4EctA37glRE6KjWDKL2HyVs2i4RxUBoGjvOS5t0+bTsv+ABiRHY0Vmi189Y+Rp/44/j
	 wH/fhBz5G52N5NU7uWu2m8Js4WngMSbwsAWkDk5+q18BSTJnZsSeXLyksgDuzOad0pr1t
	 mJUuIEh97jLjGkKR1+l6hirK1KMs86Z3xYSKB7v5JG+jQgC79ZyjJJMKPgZSHk4+MFKOh
	 jiv1vIdb5x9bsI2DNDgl56SJoQ7v9YOh9axz6FxLY/d9LMeyWaDlG6acuoF56zqG0qLjv
	 n/C+4MC1sAMAEEO3JS+XQ11PgYIMYo2yzhcHu9LIprT6wkb4TOJ+l+aRVZZdhoVnP+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798258680;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=Xx8iPd9JkxDUPkJ2pJeZgxUWmETfRcroFlQHej9MRio=;
	b=AdEBQgGJ1QXdgJPPaSqgysgxMXlTkNehfWoYYSxmn/jw03YWmNmyVbmsMH3sidElK1hU
	 bHo/Fx84ybSNNnRQk96WS0C78UQFHI/xVm6kfifsEbIhuDFFb3KexlCMA4n4DFbJ4TCZa
	 Capxot/L0Ioeuca2NDbsELzoZqdd40vryociC6vVBUNgpOCHowCftzedTE4aUTpci998e
	 oOkgiPGESG/3kdmMUPBX0dy2JGT4/powTWiEqamxscsIjXjUDRKAvS53YKGQDE1y4dOtD
	 7MOBPYKhluW6mP83M5A/5IsbczshYmKTom6zb2EZSnc/XgdBMexlDJlB/2b/xbjgnTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.69
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38AB0606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 04:17:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38AB0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-86612d01617so4176005a34.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 20:17:59 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798258678; x=1798863478;
        h=content-type:cc:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Xx8iPd9JkxDUPkJ2pJeZgxUWmETfRcroFlQHej9MRio=;
        b=hCyIpeSqfqqekiLYrMsBuVkElr9p/TlNNp0x07GFTQo+x7diDJ0KBtlidB9WfvAGOJ
         xvHzPfTHYlI2nsn4GckJzmVUxw6EksuGA2qcufJ2oKaFHj1kyX6zw2flqdJutHFRzAIB
         MwsB7aSe3RifooPTp7162DKPGbe9m7Bh71CsHpca2jh2lCT3juLAbvksz0C7JmJbavK7
         xARQvufK2uL/7dake+pfJo40ne1S+BWEq8UUSGwdIHc+FfZyPD980IBfHgslJjwLP8R/
         GokYGme996kRdbVOV8OGUmU0d8s7imbdJY51oPDLWu6f8v2ox9kqZ9EdL586VG0KaHdE
         DvKA==
X-Forwarded-Encrypted: i=1; AL+hErGZe6ejGCva1drFzK2vDIvHguLWeGNVHbL9pacXT8r4/eTz4arQLJnqqof5NnO8jNAIT4Qg/oPIM4ZSRPo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQg8epl3DYhNGqemtiyBVk6wmZH+RVjYXp61rJtyOHHfkTrkj/
	R0cX8hb3FLQh5ejKt6IWXRnSCSbue2qB/PCsuhnI60bVxR/QQkK1ZN2Ey9lB21eym+jBGMOOiEg
	mNzFPbsj2DgILYN17/IX1cJHd0W9tfs3PMMNZgqAKkgpKXeo+09GfyDCjdzM=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:c126:b0:54c:d3dc:b544 with SMTP id
 5614622812f47-589a2d380fbmr11267257b6e.32.1798258678753; Fri, 25 Dec 2026
 20:17:58 -0800 (PST)
Date: Fri, 25 Dec 2026 20:17:58 -0800
In-Reply-To: <ay8_NbE3hkrEzOQv@elitemini>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2f3ff6.7f7ffe79.20474.0005.GAE@google.com>
Subject: Re: [syzbot] [media?] general protection fault in dmx_section_feed_release_filter
From: syzbot <syzbot+504c8fb32a90d697fc6a@syzkaller.appspotmail.com>
To: nogunix@gmail.com
Cc: nogunix@gmail.com, linux-kernel@vger.kernel.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

> #syz test

Patch testing via #syz test is temporarily disabled.
See https://github.com/google/syzkaller/issues/8122 for details.

>
> diff --git a/drivers/media/dvb-core/dmxdev.c b/drivers/media/dvb-core/dmxdev.c
> index 6a825d9bae43..1ccbaa1c233b 100644
> --- a/drivers/media/dvb-core/dmxdev.c
> +++ b/drivers/media/dvb-core/dmxdev.c
> @@ -652,12 +652,14 @@ static int dvb_dmxdev_start_feed(struct dmxdev *dmxdev,
>  	ret = tsfeed->set(tsfeed, feed->pid, ts_type, ts_pes, timeout);
>  	if (ret < 0) {
>  		dmxdev->demux->release_ts_feed(dmxdev->demux, tsfeed);
> +		feed->ts = NULL;
>  		return ret;
>  	}
>  
>  	ret = tsfeed->start_filtering(tsfeed);
>  	if (ret < 0) {
>  		dmxdev->demux->release_ts_feed(dmxdev->demux, tsfeed);
> +		feed->ts = NULL;
>  		return ret;
>  	}
