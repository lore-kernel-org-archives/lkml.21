Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798694735;
	b=GFOoKhojsOLoc8nr4G7J8JAtt/Y+beSmRlyqEzDK8r5BU1R5ELuM7mJIWUZRCLbA4BFn
	 BR3UirrvnzA8MyIrEJbyKBUnQ5r9MDndYm48dQsFu8UoK8Br+MJ+PN8v3710//qGY1VPd
	 lDXUN9yTxzz9HPlxB/37Djy4ib64hyeMbvwPf4UMC5ELpMO8jNwh7EkvfamVMhq7v3XcZ
	 0vwZsfP+xCyOvkPi3z70wzbR1WqwPV9/qBjGMhKydCXGhBpNTaqzNZFXacCvlvy6r477R
	 biOJvg1LifrPyv2+pDn3lPmg2Xc5WIojFWQlGWO805e63KI3vgqYl/HTudJEq1D/zIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798694735;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=KA53cKZNz+Os+/jfHrwlU1/4wtnB0rSwzbhquwsSy2M=;
	b=GP1foWfjJ5nT3U8B5qF0tgacH0ExHvaY2WoIeNgKTBvOAE4EevqFfrVu19rexyFgwo99
	 qJHuG8F7znLJchEG6kxznRzTHbktSxwtk3Wz7hzYQ90puQ0mfHqXiY1LIgXD45AWCvHoB
	 VFuKNI5b5kzLVtgiGM77/0hmNGxa5bRnWM1Q8C2YYMfpbsldXIWQ3hwgaI7tOuJSBSXHG
	 kiipT3UfftKi4+fzmXpe0UZf71oC0X/mb/8iSZFKWor0gCk3VhjfRXIixnb+XhDtAfYnW
	 49dfZ9iNq4NxsamElfdgpdob4qQkya1nS2vBmsHTHxLga8WV3Lol8pcrjRUD1+NemaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.71
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36996606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 05:25:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36996606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-868794c9fecso1909573a34.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 21:25:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798694734; x=1799299534;
        h=content-type:cc:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KA53cKZNz+Os+/jfHrwlU1/4wtnB0rSwzbhquwsSy2M=;
        b=1N5cWZgC+qpxun3VCaNJmZFic2w80PXWsnssZ7KFTSChvW0ErPwB13h2upCEADsSe6
         e16nNmqmATZnJveMck7t0mBm2BHVPQRVHHwWEVbi8ReXiueN1twsa/1F+Sg9XvdbTcW3
         8eFBm/BFATL4w05nq+JfHSIm6wq1RKi0K7v3fmN6qqQ4qiejJoT5kuKbHxOj2rTN1zZF
         yWdAjvktDeomZ3fVzsVhKPhwVj+k7Dxk2eSzFpLUo+D3+ftWHbXbzMpElfY9HGysoioD
         0OQOLvpDuHiAP/6Huh+5QbdrOxPPiOeJBiDh2XIsgALvcVF393lsVzbCAxl9RHCGCX3l
         fh9A==
X-Forwarded-Encrypted: i=1; AL+hErE+MNQjadYV0vX5HCy8yeUBaIwcydYNZ9I/WwlikSWT+NuLcHgZXyOweHhzNB/AyzANNYxDFe98gY96Oqs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEo+3u7a40a2Qf6dHlcxffkSBSuLSBP7Fb24Lfk8Mi+sAvaaSVa
	2HkMeSdJBjjvpJg0LI0UkN161hCJb3e6KnScQcu3ysE475Wz+oGufLGb6+07YL+xqniWFgXodZD
	WV7yMjgFJ5qQKXMb32OcLDhrRlKzH7WeFMKpualN7tCgmijGz1ZH/RHIPe2s=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:4f5f:b0:4e7:851c:23f5 with SMTP id
 5614622812f47-5899ebcf539mr22316630b6e.59.1798694733894; Wed, 30 Dec 2026
 21:25:33 -0800 (PST)
Date: Wed, 30 Dec 2026 21:25:33 -0800
In-Reply-To: <CAGC7YDJ9sqcVJpV1DS09BkJBsX9JXYN0ixo4apWyG67qpJFO-w@mail.gmail.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b35e74d.2bb10d91.2b21c9.0286.GAE@google.com>
Subject: Re: Fix recursive lock in dev_cache_fw_image()
From: syzbot <syzbot+e13826b05132a2315fc4@syzkaller.appspotmail.com>
To: ankitkhushwaha.linux@gmail.com
Cc: ankitkhushwaha.linux@gmail.com, syzkaller-bugs@googlegroups.com, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> #syz test: https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git

Patch testing via #syz test is temporarily disabled.
See https://github.com/google/syzkaller/issues/8122 for details.

> a79543c10b20
