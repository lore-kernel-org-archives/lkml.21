Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990317;
	b=t3jAplh00z2LJvDadbFec4i6doA5++uUTQteGsr+G1XQFAX3ZFLf5J1gTDRQOtyr4Jls
	 hhNDBgNkZGKdaKv3eCcpxLEg3HnQ5hyt/PBgzf9pRqB0hETMh0GYjw8W5JlpuZXs2H7+e
	 924M54iWNsXd5xBFjElz/PAI2pkN7940uEvWyXet79yYkMcqvr79KARpj/cufgQQcmgo1
	 QPsnJtheleN9SUrNpouxSCUkol97tzAZM+oaYHVGIdHnOOL5j5+vBSpB0oLpq/XMhhrnu
	 1AOObpcaSdWkPTet/Pjav5hhPSxErdXWcH0EErys4HXHNzbCKNHjFsSmQ40yLKCRx4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990317;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=XSjEbjffuB4KCGdQKUyq40CVP+V5CFY0oeJA0A1yOWc=;
	b=Gel+S8/x6w+2RKLtbWB839o/cYwN298F33TYxMsEn5zwPZ/IyleC2vyFM3K06fLo3AYa
	 bSN/3JU11aN1VjygOJqT56wGsH36UDMbh034LjxrTkrqfSvewE82rB/CRp87TAobeOD0a
	 7CRde6vYIpZNYK+B2PcmLJCFrb3g1HxN2+ziclypTrErjQDgnhH49C4dhGaHoJVihxZKc
	 vrPm9aVg6DPm0qx9UhoHa2+3nB8cgm1b7uvlQL1QXW4iTbGEOmbpqL5Z+yavToD5y1EPS
	 pQ0KwDFem4ukJ166If0UGBMHtWO1kvT/SMqW0TLKa/GLe+tz3s2EYnBCTdeUiNqcobw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9523606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:58:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9523606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4db3db8687fso1305009b6e.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 03:58:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796990316; x=1797595116;
        h=content-type:cc:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=XSjEbjffuB4KCGdQKUyq40CVP+V5CFY0oeJA0A1yOWc=;
        b=PlVVc09LZlr0tz0em9QGCUQo+FjKpyuRZeA1MPeMSuKFKOgdGPbwIAFgUIF9pGov/i
         lTj+5pJBBDW59PhKJSAM2KvZd4UwnB7AAoWUyfCngEUAI9BH3541Fi4P8qd+yjhmq83A
         LNlT99PdsEdU+nhWMcbiVAdTKfDKp7JYHyDjZ/MggK95TKb7NTXslsXPfghdpzEhuEBP
         qvVE8LW5Toq4zCXfzCwkAIVNehkiRi+wMApYuhQsEOOmhVJUxPyRfuSABozSxVN8m0Qz
         hku21hCye/O/ufRqqLYNr3+M5gcwfaeR5i7/PpNG9nznTTy7CmcytLT8nIdUolwiljLO
         Y2Rg==
X-Forwarded-Encrypted: i=1; AL+hErGR68fchI64Tc9AbvvcT9J+lAigKK9Qn0r9KfMYZGRslTVe5ZQTZlpPvMhTeizs1/9pbHMg4UQ2GRohjcU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9UQMHxuaVAGEmx+1DvPbiL+5U/bUdCIB+EFDxv1cN8S3mwVe7b
	PqQ0oGDse67nasRAZh1CE5f3CJTcfz9a/nH1NgnRToSHnlYZNq1CkJi7vPFiQk5eHWajQ3Bi3aj
	up3GDUXZVECOu9wci7YAjiQnlJtucNb3881sxXdpY9MI4/DfTqNdB8CbEPKM=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:c136:b0:573:7a6b:f32c with SMTP id
 5614622812f47-57fc630fa1dmr2768663b6e.50.1796990315678; Fri, 11 Dec 2026
 03:58:35 -0800 (PST)
Date: Fri, 11 Dec 2026 03:58:35 -0800
In-Reply-To: <CAEfrx+DpOZ64tJaB0TS8zZwZh2LNKG+ivoSAqzP4zdBG6ECTmA@mail.gmail.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b1be56b.66d32aa5.2571cb.0009.GAE@google.com>
Subject: Re: #syz test
From: syzbot <syzbot+88fa0dd41fb7ef4d9f47@syzkaller.appspotmail.com>
To: spannme41@gmail.com
Cc: spannme41@gmail.com, linux-kernel@vger.kernel.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

> #syz test: https://github.com/jordan-edgar2002/syz-passwd-poc.git main

Command #1:
Patch testing via #syz test is temporarily disabled.
See https://github.com/google/syzkaller/issues/8122 for details.

Command #2:
Patch testing via #syz test is temporarily disabled.
See https://github.com/google/syzkaller/issues/8122 for details.

