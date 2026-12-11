Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005151;
	b=vZoGWjyXfoeNjurUB6a85GwCv5R8GeCUpoZaZq+Ea0J9wGzzdV9MqRyPfmlxaI6VfbOS
	 H6ZWa/f3sQ2uE2MlfLrT/zC+DZ4xKEgawAhCIqcLu1lVsGaBEuPoATIjv196HdSpmiEtX
	 QLLs1Zc7XOlRE4svulGTvsO4j6cSGT8Mg5aOmfXWtjaM7gcg3ch42VlZMqqybbbh9qFav
	 zHjOIBPJtjbOVHxCmCmKWl7ya8UspREbBuXvtjhO/SK79qhgkfK48CSXG5aWRhizp1IXG
	 k5FoLos0S7ZJv71fSPxTmS7mbFgDGdSM6OHU4ItWzqyPe+QFWrDMIhORZCRSHJ4zemw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005151;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=J0RLIVO6VdKg8rTZTPJyu4tR43zc1W5VTDYGno4a8nk=;
	b=CjupP+QZuAfHkuduHUX5O4GW6TQVysKOSTkg4oQMNFVzBCvH9cQyChTf17L+fM89jZwh
	 5wS3zUhRxcVlLyeX7NtnCrLYTqUw1brsCSiPvG/WwIOnfk7RyKPN0fNMuPVanMITp3K91
	 6TuiW8PpuYtGNqBGDBnjpCNjCcqoqB18U99TlwQ7aqjFukRlT9crEiM8unUqd5tZwb6SE
	 jSmy9j8ipgtCEThcpGr8v0Hljx108HTWVjEG9bJ1+1Z2Pn+CzCj/UU3ExeLrHGHttWv3U
	 Fhc8yBucot2cqVg3DdJa8Guyv/6iWlltZCy7GZBbnSv2fR9DPt34B0XWbsQyrjwXBEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F5A1606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:05:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F5A1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4b597558c4cso1047737b6e.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:05:51 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005150; x=1797609950;
        h=content-type:cc:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=J0RLIVO6VdKg8rTZTPJyu4tR43zc1W5VTDYGno4a8nk=;
        b=Sd540RCXs0dU2ALFvr/SW431TVGaiy+9b/3SUq596wdvJRAjo3C+NIHJZ4OzNXWUfG
         Pe70zQt9jOhgU2MfUKhLDU0mLdwXZaJ61SDMI+hRvGLQrVed7vFppKrtkl6EDzGMIWR5
         gCIljS4gbEgZSksTSBDaqH86NwGMfV+BEtg0wb92S+gp3ouKKbvmXv5RJMQFB25uWEBV
         dDnlYVkMdC9mifaPiJms5UHlrGRI/xzn/EPr0U2mjo4Htv0c33SYAXdbmTlK2eOZ6rZB
         DunX+fSA0fehA+TAR/pA093BLb/nG8ngx+T0X+qto/nSdaBXKKhsyj1sD57eU/h4e8RM
         I+eQ==
X-Forwarded-Encrypted: i=1; AL+hErFE36eiLO0dOeM1j/FNb0SDoV49PcxIOCYP8Hm07+557C7tpeUcRaknwjVMxcvNZZQziqztXCBTXElD78E=@vger.kernel.org
X-Gm-Message-State: APuU4Z8CiTYNO1MIXEl4AL2YWTY8f/k98kL5IDWoAu/IsOFyFLmrQZFu
	+mY3CeDD9+Px8V28Gpzx2+zSHYrzoy59gv1bwS8XCqmVEh2i3fbdiE/KuQ8XEeacSaSmnIrO3u4
	YCrsMweWQ7D0hs9veGS9V48cCOHxXhM8bbnVuM4n266Z6iTNMZIAQ3bXkyq8=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:1581:b0:4f5:e12:b47c with SMTP id
 5614622812f47-57fc6287759mr3000912b6e.48.1797005150467; Fri, 11 Dec 2026
 08:05:50 -0800 (PST)
Date: Fri, 11 Dec 2026 08:05:50 -0800
In-Reply-To: <20261211160543.644065-1-nogunix@gmail.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b1c1f5e.66d32aa5.2571cb.000d.GAE@google.com>
Subject: Re: [syzbot] [media?] general protection fault in dmx_section_feed_release_filter
From: syzbot <syzbot+504c8fb32a90d697fc6a@syzkaller.appspotmail.com>
To: nogunix@gmail.com
Cc: nogunix@gmail.com, linux-kernel@vger.kernel.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

> #syz test: https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master

Patch testing via #syz test is temporarily disabled.
See https://github.com/google/syzkaller/issues/8122 for details.

>
> diff --git a/drivers/media/dvb-core/dmxdev.c b/drivers/media/dvb-core/dmxdev.c
> index 6a825d9bae43..9c4308c55779 100644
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
>  
