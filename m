Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798050035;
	b=rLwdw1ERFsclxr5+jxW2RJLoVy1vPpH/lumPEazNwd+r+Xi/4NpcnFG+29HfyCi0sbV1
	 wteHx4UuxRAMRUWjEmAW5y9MfEfHPE2Bxs3ASPiPMU8ZxqW77kRKCud9CPqL3Zb+E+aJt
	 huPfpFAar9At7OzWcnQ+MK6lXgCvNK6u3Ambypius07f9dq/QV6vgHOR/DrqlObU4eVwj
	 Fju9Yk67UAYlTPqOHJopBCgu9in8LLba+Fl5YKpUWmLQsmsy53F9DKXN30gPmEohulGG9
	 jpIzDnmEMyVnKkMhvjZdVhKUWBuXNnJlowI/jgNtEZHyTPfQ9TzfCNB3LiKU8zZc2aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798050035;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=+xvSKe6VP0FY8F1xs23cHDF6fROKSv79K24nqgZKQ1c=;
	b=Qv/0XI6X7ulWYwhrxTWcxifJf40r5SPVYMEbm0pK+C44Mo2Yse9h/2/WH1sook+LbRFr
	 s3fkU93i4U9L/dAI5qArMynMNBJKr5UDySjE1eXzyfcxROcd1lPRVfpIKao07/eisPZon
	 7qyVNtRFWaWEiNndq81T6aBGvtZ0+gIPYZme9In45bmWNKXz8T/CbtczLvQ8yORr1wkQD
	 GRu8k5GgeUUNG1F/xDXHQCRW7YnJtl5l2XhNBqBLGzAbbRanSDWw5BtPY5oE2dAOW1IN4
	 c7JpYjOU3DzBXn6yISOK7yTCOW6QiinVMbYiNgZRSvSi1WMuXJuUFggcZwi0R0gB6UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iA1DdYF9;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E28D2606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 18:20:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E28D2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iA1DdYF9
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38ab8092b33so3404674eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 10:20:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798050034; x=1798654834; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+xvSKe6VP0FY8F1xs23cHDF6fROKSv79K24nqgZKQ1c=;
        b=iA1DdYF98TGzu6+mvFwjPIXs47cSyLuyUllkI3emgEHTfJlcneNFs+dAQLOmKEvclM
         TM59TR9aag6jIhkkyxHi4r14weTfS21SsOoef2PicHWSDC+q3dEHAtHgCltjb0m3cHt2
         JYngg1rrbgLZBHh0oRkc3wllYj9T0Wf2Gp89oWVzsc5eeJGHubbieE9s7nWiLajFdY7d
         5oZ4IiNv/eCq0a1JoeMM5potDnMyErATF5iWH+x4PxkNRdmEIzf7Y9CihhErraDWP5jf
         waVnlWOHXMbSrSn+9cg2O2S+Z9F7FlPVfTmXGNRs5fTyPuaQdBSg0ofPQUl9Gb/6+csU
         Sl2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798050034; x=1798654834;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+xvSKe6VP0FY8F1xs23cHDF6fROKSv79K24nqgZKQ1c=;
        b=MRLbaOzIug5dsBamOZmgX9PAxgiGPaWprgKh4aOOR+e6jJWETzPU7Q55DXBJs/anZc
         d0V3G5VYUvky9CG6IB/Wl9CuSec1UNS3Tjl9JCaltjw8OENddtJf9R0imcvx5yFJ6Mt2
         jRofQuvrsp62xFD9dVi/Jz/KVfrAnWwM/ZmwfRfzZt9MtEv7hsNOb41Ccv1vKQRvVZS3
         jlUtEWbJr+D5CVzBp445WMt7nW7tN/1DQyhxSgketdK9ha0iRFrRMO74Myr7UDAZXXfu
         Vta7Vm/sYHyPFKPb8Htkv1qBZwXRL8z3OR8bZ0hPZE8cDVedzYMbClVI0i9sFLecwtBI
         gPFQ==
X-Forwarded-Encrypted: i=1; AL+hErF4LEEje6JMwQeNdir00Hoo/9qWPg6B/q38T4HZtQZAY7upL3Ybrut17BqDTpF+6QHw6W6a8fww049B9+8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEui/q+Y4edYqJhZ+vDd+dxLXmfv5dYFsUJq9i779eUlfmqDEq1
	KxdWUVEGwg7jV5OO591xUELBL47mAhtGprhLKCJ1SeZFUN85egvJDOFG
X-Gm-Gg: AZFdTZfpoKAPjI9Zf04aVVqoPV5v9wEI0cYiqG2EtYenhxxOhuAi0BuiQUjdDWpRUDB
	ZLQVwtRsecZI22pWq4LnNw2JNZfmQJefdYrkiRi4l+q2D5cFTQP0VacHG4Vn4BMJeJvX1FJW+4q
	5HQCtj2iYdorvpMZGtKnwbqZuvriKKDga8dYPpBQQop2n8L23SvOyFplB9x+gQgATCxbSZSfM4H
	0eiawfjx23c1aGmxsPew0lW3PSdWnaDG19yKpFMwheajynI4yebVVEXd2mnZzkuRGZt+yF42OtJ
	bzf/6ynPOSaY2IaBgndpxWpVFihbjJwgehtlH54DMONYUqM+hdYNPPWn1qoPMMwi5Vlotf5nB+T
	wKimtqXqcGGDaVeimAc3wXPD8zU956a12BQ5xDDX26bPgGw+PKLHgf+c4vW5SJDK0FtwqV1SNfX
	BX3X7wNkCeqNo75n+PxmDgpmyPMJlrPeLarVvQf1cbhqFs2Zn8+tQre7MVJll48xaBW4r21Es4H
	xanbi8TBDirEzoWcgtL8bcELRS4vREJiw2Tn2l38lCWKeiMETFXpv0dBSAxzuR2pZr+oCJEyNq2
	PcbTXawIdB7i6p+8MoVl9oRCCHfL5VXTIiVqNnCCOrk630yVW3rDQ3UkUNQGuNBJJ4PY9Q13GSn
	FsqFSJsr1OKM7uhz0
X-Received: by 2002:a05:7300:5408:b0:387:3248:15d4 with SMTP id 5a478bee46e88-38b181e807bmr8244397eec.4.1798050033817;
        Wed, 23 Dec 2026 10:20:33 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:4f41:b0b6:750d:5ed9])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm43362151c88.7.2026.12.23.10.20.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 10:20:33 -0800 (PST)
Date: Wed, 23 Dec 2026 10:20:30 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Lee Jones <lee@kernel.org>
Cc: Elliot Tester <elliotctester@gmail.com>, 
	Marko Friedemann <mfr@bmx-chemnitz.de>, Oliver Schwartz <Oliver.Schwartz@gmx.de>, 
	Steven Toth <steve@toth.demon.co.uk>, Franz Lehner <franz@caos.at>, 
	Ivan Hawkes <blackhawk@ivanhawkes.com>, Dominic Cerquetti <binary1230@yahoo.com>, 
	Adam Buchbinder <adam.buchbinder@gmail.com>, Jan Kratochvil <honza@jikos.cz>, 
	Christoph Fritz <chf.fritz@googlemail.com>, Pavel Rojtberg <rojtberg@gmail.com>, 
	"Pierre-Loup A. Griffais" <pgriffais@valvesoftware.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v4 1/5] Input: xpad - flush presence work on
 xpad360w_start_input() failure
Message-ID: <aywQ6qp7P4hUbu4D@google.com>
References: <20261223152259.2165114-1-lee@kernel.org>
 <20261223152259.2165114-2-lee@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261223152259.2165114-2-lee@kernel.org>

On Wed, Dec 23, 2026 at 03:22:28PM +0000, Lee Jones wrote:
> xpad360w_start_input() submits xpad->irq_in before sending the presence
> inquiry.  If an incoming packet updates xpad->pad_present and schedules
> xpad->work before xpad_inquiry_pad_presence() fails, the error path
> kills the URB without waiting for xpad->work, allowing
> xpad_presence_work() to run after xpad_probe() frees xpad or leaving
> any input device registered by the worker torn down improperly.
> 
> Flush xpad->work synchronously after killing xpad->irq_in on error so
> xpad->pad_present stays synchronised with xpad->input_created during
> xpad_resume() failures (matching xpad360w_stop_input()), and run
> xpad_deinit_input() and xpad_stop_output() on probe failure in case
> xpad_presence_work() created the input device.
> 
> Fixes: 09c8b00ae3e1 ("Input: xpad - handle "present" and "gone" correctly")
> Closes: https://sashiko.dev/#/bug/linux-0c0def42-a340-45bb-860d-c99ba757f43b
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Applied, thank you.

-- 
Dmitry
