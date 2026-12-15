Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321303;
	b=QgGz2ebKxbePa9NsncjlvnMhDYLqs1dS0o/tOG/v+wDmy5rfaGiCDm6JkcTgFFKGpoQP
	 a4x/83XECji/E82bAz6OOj3InWB1KA/Us8xgdthoyNfpuezcMb5ACn6+yl5yDApCT5sRd
	 CenOb1gsMWFnGGzcNXA+2ZRT7uib2tOVBc8qKedv8Sd/CFkI3yaDeWqTLb5IXNXijW7jm
	 /ZDwwgjfDh8pxXdw97TyonJLxXLq/1hoiuKuztrOT2/hE6Fb/WRnJtsPuhlUVDnI6SRwU
	 QoCMOAx0FyueqJrXm8rVVk0rLCm+qTZB58hqX5RmlUgQYN4h4MJjSCNce4zHpLIuWZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321303;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=qtvVJWGccYFLRFH3pjPwrWXA5uHTJQRAocseiip9yWw=;
	b=BR1MeH+1P4lhs6WWWkS+pO8I6dmuVQPINlhJq28/YhvD/2J6wVy2oDxTqB3YEFS05z+f
	 CXUqtt9UcqMiEyfuCe9NrWK18NITMbiFN9qR2SXgRWgT0mYvHiVK/sVRbk1xU6r8YbMq6
	 3w3px66nK4K5rZrHWLgNmiDhUjvuFuxVxrhJkd6TcJ6nJ51zrT4OQJSdAhc+I+a7kGsi5
	 7PhnUBl53F8gqCXYjihTtK1escydtO+0khl4QMF9AJwGURJQiDOPxbfuhvLIj5WZ957bk
	 H0w505VTI798mnjIhN67R1Zl2K42cbOwn2ewCH6gjh0Jl1dYjZLUbO7K2iE2OSKm0IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=er7AgA3u;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9125606A326
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:55:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9125606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=er7AgA3u
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4e8d74d9b51so33964f8f.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 23:55:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797321301; x=1797926101; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qtvVJWGccYFLRFH3pjPwrWXA5uHTJQRAocseiip9yWw=;
        b=er7AgA3uPnGidqzbWOlJLCOkn2+xJochbyid0MBkvr7YJQwOxiLIr5exa/8LiJObc4
         DuWFwjr+QPXPp/f4z16/LyJYOZi5+naCQmZotKbRFX/IHR7rIKq1IFoIPIb9eL8i6yR4
         drcYFzSFNbIa1T2BFlI5EZXEggM1GGJNGjPJ8iDp5Bc2IC1Gi4NWlke/XUjnQH0iaL2U
         Fai2/BnOzO6py/0EFftuXSk4GJTutB+19oI5CzkdRquFz8i5awHI/C5/SE0vIHYF7cd4
         Hml3MZ6HHf18QgxUYS/55iTYUFpmDbwA19PMKV8VDBRew3bOu9SMa3PvGhOT9PghHJ5Q
         HjWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797321301; x=1797926101;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qtvVJWGccYFLRFH3pjPwrWXA5uHTJQRAocseiip9yWw=;
        b=KSLQlGXalv6UEwNQAsyi1slGN1AEXLIrAUkUxysfM+hwvNeNlNVVAyYoD98QVhmbg8
         vhKNR1/JGCaIxeeRZPR+H4jrUkEXDwBcGKRUgrmogKsi/NexhpZKMVBw1WBMglTScdpS
         RZ3342J/d4HZcz/zxbSSfBLrmOrueUpKEzp4X/neuGYh+0fOglA3nqpj66estQdMoPXt
         Y9xTmqSdkjWDzYR9IkUegHWzZXX9jvj0B17cNHfGTaefH0qWJOhMvg9aJiaQpjPcrTqX
         9DMSWnyiz0nlcs7XjIa02caEEDz1FcuV/HP8KzMV8kng0f7L4PwBihmJwy8SOPKqcMt6
         9pGg==
X-Forwarded-Encrypted: i=1; AL+hErHanm1SioraVYPRhbLSHSPZsPHyopwY+TpQvAUX9Nsso/aHwomqUIClgB/X9mexNlmmz3E280hgF3kvLBo=@vger.kernel.org
X-Gm-Message-State: AB4q+uETufVbq8p2Oy1cQmiMUZaLaW2fU36ckP8YUjxvfdUqsWvCilbV
	HxPZ9kH28C58+0vU7rmg/uHdQyZtzw/rQ2pERAIGyb5199JLrD72Uyk1
X-Gm-Gg: AZFdTZcE15G/t01W6QS5iPeQY+W72b67vfpG6d46t7FQw9tvIfOG+TzoyzG2NZJyIli
	UcMb2I5wzdGH3Bo53/OKRHWPpybZsNCZ1v9YEILijatwWfJ4cxYCPzHN/uf4YmUFzPARgF5kpd6
	w+YMt4JSQk3FAWc3dhXmsouxui27jOhs4kZjEN8KnSc6Cnwl97ZCI1UfkvJo6Yar5qggThiz/mO
	72z1+Ce7vlmFqU1zH15YxmVa5EU8qp/kr4chDHO+PLHzwQE4iMa/hZNgOR4q7VRFxRTUKpdmrVP
	TtgVcAnlopooEyiJSljM0aoZxfAQJuTvq3mMva1DrYCMnmHmCgSXCZS4Z90AkD9JngNep8s5WUL
	H/dTlJ7sQFUUJ8xY3yLbEKTmoZaExOqeLtjQK0fHMAnmsIXxdDirxuyBMCmUOl8sC77ZgU5ncn2
	SPUyPOxkfIFw9jw0OTyl6gjYdg5jeJWAo5rfjUkXuOqlUJ2aByZv6JEiLBwV0UA3HGZQ5mDliRO
	ub67RuFxMLF/5Ppf7Ml9Y69yQLyh6WsVQpqpZ7e8JdSv7mW6seqcNXIJCqpER0mFWu+c5ft9Fc+
	KAGK9PhlRQFnLneDcfNNcqK7dX1uhik9nfRSOhfodiRctNbuv9KFBLmOxNMTewhhLh808fPJ5ZF
	zb1U=
X-Received: by 2002:a05:6000:24c8:b0:4e0:37ef:334a with SMTP id ffacd0b85a97d-4e3e30bff91mr25207272f8f.3.1797321300964;
        Mon, 14 Dec 2026 23:55:00 -0800 (PST)
Received: from localhost.localdomain ([2a02:e0:5b02:1800:389a:990e:90c6:ae0e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95edc7070sm1841041f8f.42.2026.12.14.23.55.00
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 14 Dec 2026 23:55:00 -0800 (PST)
From: =?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
To: linux-media@vger.kernel.org
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Valery Borovsky <vebohr@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] media: rtl2832_sdr: power down on start_streaming() failure
Date: Tue, 15 Dec 2026 10:54:57 +0300
Message-ID: <20261215075457.35401-1-ahmetbilalyazicioglu@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261207072810.64517-1-ahmetbilalyazicioglu@gmail.com>
References: <20261207072810.64517-1-ahmetbilalyazicioglu@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, Dec 07, 2026 at 10:28:10AM +0300, Bilal Yazıcıoğlu wrote:
> Undo the power-up in the error path, in the same order as
> rtl2832_sdr_stop_streaming() does.

I now have the hardware and tested this patch on an RTL2832U stick
with an FC0013 tuner (0bda:2838), on 7.2.11. I built rtl2832_sdr as an
out-of-tree module, with and without the patch.

Normal path: three rounds of start, 100 buffers, stop on /dev/swradio0.
The patched and unpatched modules behave the same, with no warnings in
dmesg.

Error path: I made start_streaming() fail just before
rtl2832_sdr_submit_urbs(), using a test-only module parameter that is
not part of the patch. I added the same injection to both modules, and
enabled dynamic debug for rtl2832_sdr and rtl2832u_power_ctrl().

Without the patch, VIDIOC_STREAMON returns -EIO and power_ctrl(d, 1)
is never undone. A later VIDIOC_S_FREQUENCY on the ADC tuner still
programs the hardware, because POWER_ON stays set: rtl2832_sdr_set_adc()
gets past its POWER_ON check and prints "f_if=...".

With the patch, the error path calls power_ctrl(d, 0), and the same
VIDIOC_S_FREQUENCY stops at the POWER_ON check. In both cases a normal
start after the failure streams fine.

I used Claude Code to script and run the tests.

Thanks,
Bilal
