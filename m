Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798372473;
	b=E7ewVCYp04APDBIF0W7a9icIwP4Vlb3S5/MeBnOSKF9fx7poJKmfQkxTIv1hwg+nmi9V
	 JR1HvFaSabyTgjheCic710q0/OgGXiebV6O8nBqoWC8dtsM5MB7Y/X+YnKQYX10s4LG1N
	 VqMBucaK/8ralrVNd+YenRDP8rkM+09Uer1K+0J9rJd4fvjR2k/P26uQyJJuGnYZhIgl1
	 Ph6njquO1oOTDvXjwaV5fYzn/geS8kuVvDXl4Viw63m5G8812q548IJZAqCkDczcOCaIK
	 5YpvIRGPrkvulqVDxznsPc9fcoZ+6v208msVr6TdaSutcyQlyn5np7vcNFb9Y29UrSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798372473;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=3vrR40/u7N7GxyUSd9+ntRfv+5YAOMmcdX/Yu4BNYjs=;
	b=x9IWsKTti/OhdZw+Ie52UjUvi/yT1Amz01/TPhyjUCjpNfc4cGIERLAYksdzRdA7iPDu
	 JiJ/SXQO9DjIKfvrgmc2vK2PqL8MRcE/zbjexIeJGo0Momk+YkOI4rHCqZYZJwv0IAd8+
	 IfS97/jBbAAeju9zwzge1nThAKSA56XyKpOxD/yehiY2Jdg4poS5YIR/iVDJhahQbA49v
	 +MOyixEyDUE0dhosWa+sdXR2VMVPoun6YBnNsdI3zC+zNpP/U2qThFtjQmwNbs+lZxdcc
	 VJHPLdEms2eyCO+q8DXGGGz+2tRLgGyzcEyRCfbD0ccQ1xX+D8PEgk5hxM2JCgZDbZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.161.70
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30CFF606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 11:54:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30CFF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-71dfacfe8b8so5099209eaf.1
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 03:54:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798372472; x=1798977272;
        h=content-type:cc:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3vrR40/u7N7GxyUSd9+ntRfv+5YAOMmcdX/Yu4BNYjs=;
        b=DMxP6/bpRt27o+CLT7rIhI6c7SJSnClciCuISlo4SqXL2yURr29OPAH7mWEuw1HsEg
         QiDFIZUmAxQqkX8MLjVbQUG8xOyeBnOcrbxsPG/6FRWvjKSRy4Bo2lJZdLfYMoFq7Ge2
         4dMzSa0TBPQU853OIOO6FT8eR0ZK+An26V6l5L5XUqYA5FFjALorP23Ldv/a2Ke6YP76
         FomDGU9D2XoH5w40gSuFoe4hVbo1HlZ03F7CyoLw4AZHKZUpkunel1hOUs70WFwx+LXf
         OZj2C8jgl3BqPdTOdtiXJwYR0dOER9nhgH4NV4/rPFNowBZURVDI27U5q1GH3/+sP0qL
         qlJA==
X-Forwarded-Encrypted: i=1; AL+hErEZUlJL0nur9S8jglY6X5EYiP25AB4svF0uP/ictVkyDZ5mttwgllUi4UX/hWv166oRhCs+0gx6xxGPWDU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRKiaXX8lgv//PSd9H7xhtaSeMEu3WVbtPghGAlZTKsMRlrvas
	KZFtfOl0UnyNl5pFuvkJopZ3rtgaHQ+PE+ZnbCO1D1mBtZDMQQrbWSzZaYBRD4UC5AJb0j2dEYo
	Cwx1vRFMquhK1Cxc7wOwgLeluG54smFwVKxdcjmRmDZr0zvo2MfyiLf1GWBs=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6820:2d81:20b0:71c:5c05:c746 with SMTP id
 006d021491bc7-7396eb44af3mr8330020eaf.67.1798372472175; Sun, 27 Dec 2026
 03:54:32 -0800 (PST)
Date: Sun, 27 Dec 2026 03:54:32 -0800
In-Reply-To: <CAP9-VDiujbVpmZCpH6OZhkd7Y9xPHEOtMCBBWB0ZxpT64uxjTQ@mail.gmail.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b30fc78.c835f8c0.2fdb71.0022.GAE@google.com>
Subject: Re: [syzbot] [net?] INFO: task hung in remove_one (2)
From: syzbot <syzbot+8fb4b0e16d738d3e9dd8@syzkaller.appspotmail.com>
To: industriessnic@gmail.com
Cc: industriessnic@gmail.com, syzkaller-bugs@googlegroups.com, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> #syz test

Patch testing via #syz test is temporarily disabled.
See https://github.com/google/syzkaller/issues/8122 for details.

