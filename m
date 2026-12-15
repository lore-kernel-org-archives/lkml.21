Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797303337;
	b=0nFiMdZLG7G0B4L73dE8IWItBQisw247Ij87v9Xq5hoEiQ00jdCHN7qyFocyd//FTWV/
	 XGKZjXoBUaab82h3wWj4iadeQzwOKTEY/wgiU6fd3wM0rdDR9KRtwJw1Q+RTAN7iI/wBs
	 SGAUj5aIST8icSOVXRDAB9+SzTpQMnRqTvAu61D3eq4eM6etdjMxpi2IpKXXulVqQn3W7
	 fF96TIMFKggHePypht0qJbgg2ZMXDCvm93qIAGLpFFRY591rLXviFVJ9Ggkw3SMb20WIV
	 SRnyLnVlWqSUBi/tLECApl/Hj+KSP0Sy9oI/nA2kMPkdFbfXpXPg2Ayy1gzyivl+z6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797303337;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=go2tHpFUe/yhwHnVQUwQLtdx/NsunoIMQLOyczj24JE=;
	b=KYs+tgPKfHUyft5iVrR2W+3uJn7MI+h9dnWQJTYMfYELYc3o/T5ZhfqzdFL+rubi42o5
	 naOyogKRyaXRVGvkupaa5rzthacdFjNLkO8KxUbJl8QopAuKnLN/dU5FVzD+KE3Bbx+of
	 cmQy1PSCC2xCQSMMkU7gfood3DXpNYyCkBaWZShOLKzlREQdwS1anwLbe1TF8g0Aq3geg
	 EwABnEflGKHEkXZYOTYv68PEelD75en8Nu/CoGrg5dymB7qzm8ECDlIK7rPl4ZfGXw+IE
	 buGx3N6rE2FSrfGwtwhbVetGNnKBEaPBApgCESs0h5b3lrl1aBCjkTQmSxD4Oob/u6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=HDaYhFpv;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBF62606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:55:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBF62606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=HDaYhFpv
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1a2761c69fbso563456c88.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:55:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797303336; x=1797908136; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=go2tHpFUe/yhwHnVQUwQLtdx/NsunoIMQLOyczj24JE=;
        b=HDaYhFpv6Kte5Ef1OytePmIRDDaEGRfWB56F53ynxvqo5ogdYYx7zIHEm0Di1VOqyP
         XsBMdoiZnTTiKqvUnIU4sQy1qho1hUEV1CTVJ8bI+3ayKfn1jUdYkbkGuW6j/fnF27LB
         F1iFe2Zyf5PBfXgDGePNSXem6n+mOWoSQrKUdFJJ3BCY4A0DXkrcMhKtWQFZmduLJbNq
         2dRJH+erkYCrsuXscv/H1oQPFBQYQjI6trEzTLXCTxSS1n2C3/W6e7Z1djAaB8h1pl0F
         4OTZH4xVxTIVienf2871WLRMmTdZHDV9D8e04CwN9dD9EDdZrtMh8rKM0izulEIANTA6
         wNtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797303336; x=1797908136;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=go2tHpFUe/yhwHnVQUwQLtdx/NsunoIMQLOyczj24JE=;
        b=p2csHnUUPKlR+wMjm9E1oI3aOuJeONM5LcE65o++G76WSO4qPtjW4BBP7eNoZzqHk4
         163727qOr5xM95vlGPquXKbB1pDi7OQQmIygyD8xm7ZbETFboBaZxNfCZp/93ah3OkRd
         4kLWH/4XqhdJnZvWUtIhMww2sHma6HSxrqDv54amIbZhYqQu1iMTZL6KjcexLJ2IG706
         EOV60GjcxEJXuyQ8VcTH8hP6TGax5am1AZZlHwcXFnhw2E1fQkxrJs//OovsctQwzWs3
         laSUUV1485Nw15lL9TNnkjmWrbbBD+Pa/fbS3mEw0RiQ6mg3r3NmLS3qNZZknqn4SAr+
         4VFw==
X-Forwarded-Encrypted: i=1; AL+hErHOwbUJQ47w6c/k3CWopeI/p4o19kkrpRMeg0gLI2bMjjN4PB9nFw3jZUfJX8MXy9YSksSIgCBZP8ULMms=@vger.kernel.org
X-Gm-Message-State: APuU4Z+SSy8lVhRePNzY2q7QCGVuWzALo2bZ71p3/rSX+I0bIpyrlhqb
	/W2H9zMbh7FYsRMes58bsPIUebRSW4agZCMw6WsVKmNi0ScIxo6m2UsKg/W1d/sk7cA+JLe8EWM
	ny1U+6uU=
X-Gm-Gg: AZFdTZcGZtHTeFsA4EL4qdO6QnYm/AXHAPtHUqCjy5c2czhAA1K0eGOiFAz2aOSJ7CN
	Gbwic7f1Z+ySTcsuj/MMt4qd2uJHcgPgVuGmtUK89wUP73bpjLXUwTS0bTIuVcLpTA/Go1iNvTX
	0elPnB8qgGvhsPQOwmv3pshCxXccgjkKQUnHrg+HsMCUqdfCqEmn3iohCXtC460Lup0ThMVeKMg
	F1BBKBREmnjfTlC6bdy1OlnNLVs0QqgG1b4pyb0uJmKSHi4QUmdh/rKZFgzmFOpfarnwmAKwug5
	5ye641AfMHz3hjAq39w6uM8BrsHI0+PvgTZc0f2YS300WRTTR/30yA5MygjnJ6Xqpfh9X7IRKwe
	K26TNJiPcBdDK3fu5+vySriAgxI4Oh6a17+zo0hlKhR6h2Fr/vmeg53gQLexZnQNepGy4Mp6Xeu
	8YpLc5gAGkZSoa9suEbuL+Kzubmfr7dArSsBxLxl1xnCb8Ing5gBad66drUvTW0O0qr/nk2Dy17
	Mlb53gmIG1zv44aFZMeVaJWZPFzBEXmY0oz7ZRlpSnY9OUUEoX2hnQ2eW570sS6cIw7RVsAGyjh
	4vuhuqWN5w1o6+/EhVwHzGFr9X3h14OJAGIYN091miDjDbFMJgdot/kNmJxsWfGWurgGLla3O8N
	1nxuGDrP1AjTRjnOPfI9urGIvqGjtM17lteha0fOAkSUcajd8
X-Received: by 2002:a05:7022:103:b0:1b6:2eff:957 with SMTP id a92af1059eb24-1b783c3f90cmr792443c88.30.1797303335963;
        Mon, 14 Dec 2026 18:55:35 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841d92absm1117803c88.13.2026.12.14.18.55.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 18:55:35 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Ming Lei <tom.leiming@gmail.com>, Bin Luo <luob87709@gmail.com>
Cc: linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261214033358.494-1-luob87709@gmail.com>
References: <20261214033358.494-1-luob87709@gmail.com>
Subject: Re: [PATCH v2] ublk: prevent starting a device after deletion
 begins
Message-Id: <179730333507.1232817.13423618653215137793.b4-ty@b4>
Date: Mon, 14 Dec 2026 19:55:35 -0700
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2


On Mon, 14 Dec 2026 11:33:58 +0800, Bin Luo wrote:
> In ublk_ctrl_del_dev(), UB_STATE_DELETED is claimed atomically before
> calling ublk_remove(), which runs ublk_stop_dev() and then
> cdev_device_del(). When no server holds /dev/ublkcN open at the time
> ublk_stop_dev() runs, ublk_get_ch_file() returns NULL so
> UB_STATE_STOPPING is not set and nr_queue_ready waiters are not woken.
> 
> Before cdev_device_del() finishes unregistering the character device, a
> concurrent open() on /dev/ublkcN can succeed while pinning ub->cdev_dev
> via cdev_get(). After DEL_DEV_ASYNC returns 0 and removes /dev/ublkcN,
> that server can still submit FETCH requests and issue
> UBLK_U_CMD_START_DEV. Because ublk_ctrl_start_dev() checks
> UB_STATE_STOPPING but not UB_STATE_DELETED, it allocates and calls
> add_disk() for /dev/ublkbN on an already-deleted device.
> 
> [...]

Applied, thanks!

[1/1] ublk: prevent starting a device after deletion begins
      commit: f0d3edf210feb89bd99a8c27e64fb0e1a73ae1de

Best regards,
-- 
Jens Axboe



