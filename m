Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796216694;
	b=TciHziUuRSQkvTf1Vcw2ZJEorQucKr/qCVPIDgu9velMGMe1hb0vZrfbOgdqezplzWlL
	 lbvXezSEOKJ97aWyXBvdIddy6nx71yrZ1yOiCX1pybFrMQDlUcAf4afg5HCkG1CSvDMOy
	 uOHLdqOXsgtNy2Ri209lvhkH0AfIb7PaQ4cRZtnc7zED/6HDZ/ROCI84zcp/CFIZ94UvG
	 1poRmhIkR+37zq2EDGoTygSL3TaGPME7gdHLKwLTRlKs0OMQD9Qy+995yT5E0Kd4yoIUf
	 MRXUus2XIVZwM1rVoYR0oZ1Th+F2zmfPtrsKsA1+pYFBLaA1u0htguOMAyxKulzeyAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796216694;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=EmEtkZ07f4ZCj7UhxJzhI4LgWG2Spwf+3JhMaWT93Tc=;
	b=tTZhugyQHqsa64YKj8zYSo3bDhTmUo99rqpoxuMJbL5gTl2TcsF6PjnDRrbSgV+Ctc0i
	 2cYzy8cT8553P5KxsT020DrXfhuRaD6whjV+JMbq3ALUGJL+6i8+ZWai+j3f/GtAgbCze
	 YQVIt7qLUak6aBrCdWz9IwBk0z6x48mi4PkWTO/dWwqjCepnDGAaU5Xp3SkHgNksnEE/7
	 yBDbcypAqnWviygduYyqv/zb7mml53YpJNr6P+JfVrCXR0nX9UqhyvtTA/kPinC/tCWBS
	 G2VFvA/snC/vFvoEuyHbquAXDN+3RmQasbkZcyxcq8H71Vt8Ly1BjQQWdZShcbMx26g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.160.70
Received: from mail-oa1-f70.google.com (mail-oa1-f70.google.com [209.85.160.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40B49606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 13:04:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40B49606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oa1-f70.google.com with SMTP id 586e51a60fabf-47d75bcf3ebso9967314fac.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 05:04:54 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796216693; x=1796821493;
        h=content-type:cc:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=EmEtkZ07f4ZCj7UhxJzhI4LgWG2Spwf+3JhMaWT93Tc=;
        b=pCNC0flanoX+7K6rSdDfzFcV6tlHTxs/6tUq714N1WWgwb+p3bMbdFzi2u2BJ2c3Gu
         rmmfF44yOydlu9eDMCbzWgMuxlcVJdynCsPLVGcKM4Uf/hJDEVmaP/LqCrEC7O04Yoil
         4rF9kAmw2bZSPk9MrGeCKlxSZr2xQUrW7g/R6KklcioZz/x/JNxqPip17LNXSsY0z1vy
         VPz8UoAw2uiKxG8unU7wF479ReG9ijKscWkB+hsxcxiJeSHnm4kBzv5d2DtN93wvqhfT
         C7OHOjWSYEJzEt6aVKOUZwsa0chWEVJLjP8Ob+AoLqP6CspiG+q2pQeHE8pSYyTgFOtr
         v1AA==
X-Forwarded-Encrypted: i=1; AL+hErG09OaPQ0liOJ5F7qCceDr9/5cEYI3CfMYCSAplB1sOtk5lqNXcu6/ct7NouoxBMrmFnuHaulhGCMXeFZs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9kM+MDu6omd3v3JvbtQvH6BpHJwGSUrdrA/3xjPptbSXVOJZD+
	Qhntwx96ubJbuL3I04g/6Voi+hzLRXEfzzZfXhLf19De4cbSGAC/fCIwisF8u8Ncg9Optszz2FL
	4FIwXC7kafffuYQ8U8EwImKrTqinPV0qdyZBQ/LYl81k/KhQVpd3kKzp2zE0=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6809:75f:10b0:57b:4eec:7e78 with SMTP id
 5614622812f47-57b4eec8345mr26590801b6e.40.1796216693248; Wed, 02 Dec 2026
 05:04:53 -0800 (PST)
Date: Wed, 02 Dec 2026 05:04:42 -0800
In-Reply-To: <CAFWAxQ99HMhD6MwikFZSGqrSbr5ywznSomSndmdcJuBFjfSj2w@mail.gmail.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b10176a.3ba11d86.1c9c77.0035.GAE@google.com>
Subject: Re: [syzbot] [f2fs?] kernel BUG in f2fs_put_super (6)
From: syzbot <syzbot+467d56faa7809a907f05@syzkaller.appspotmail.com>
To: m9.akhlaghpoor@gmail.com
Cc: m9.akhlaghpoor@gmail.com, linux-kernel@vger.kernel.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

> #syz test:

Patch testing via #syz test is temporarily disabled.
See https://github.com/google/syzkaller/issues/8122 for details.

> https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
> 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
