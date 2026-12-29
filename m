Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798551891;
	b=BpP7Z+OuAkbn/gNlMupP0cFwegDcEPx1QmlSYcJ3dd33abZYuazw3lj8tSAWo9jvXM83
	 jKFIQs/Qi6RyDaMLAvMGpVOerOOar3J8TNvbl6c0kSrS3hXASW5sq+gdwvXVc9TW/g8Ns
	 tt5hX9cKTey+f/56NGh6ss15PCIk46NK7s3MjxRFKvlwd00U7ikzk9mM9W9BWY3qczR65
	 7Gc0zgqyhHPI77spBKKYGKldp1ui3E0YWfnvS8MIudYclklPwc5CRuV3L5/8mYKz45cwX
	 ie+qvxFD013oQNp0fx/+QqFeekHFBZdfsZ5mbK7EbAcf4BgSbOTBGTLMlm8U3c1qyVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551891;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Message-ID:In-Reply-To:References:Subject:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=PhT63l6Ip3Mn/wgeW+Y52kgiOrQSgNQEiV1/vEC/lF8=;
	b=WfOqw8Q3VgxS5ns++4MW8pTlCU2nNbfa4ayP/pI7WcQKngk/pWg44D2E6HxyJkdOVymL
	 ZHQ0U3hscSMBTj/LnZLcOHUsh1YPKuj5E1zWrdIx3NrBYahuyO5NX07kv93w5InQQG0Kj
	 G5lq5MvkKyYJuUSi7BEhTBpkQ7T906NAp8Xq1ARiHM9l0ryTHLKggwnlQSHMhMBIWlrgd
	 YssfBRrOzkmyZWN8Ni23RV2pgc8xhgKEMHi59EDKnSbAA6dRurL/zfVuXPYlC4Kw9EMWE
	 HP1fuAse36FHFjskUK/5xitkFmYrmESyMz4xtwqrCaUjCP7BeB6EdfzhjwDFHNxcefQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z6Dzq3DF;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 303DB606A684
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 13:44:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 303DB606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z6Dzq3DF
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-3282db206d3so10356502eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 05:44:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798551890; x=1799156690; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:subject:references:in-reply-to:message-id:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PhT63l6Ip3Mn/wgeW+Y52kgiOrQSgNQEiV1/vEC/lF8=;
        b=z6Dzq3DFONruc9GCNp7YqljkmNYIrV9cA/a36J7TgVbC4c5Zz8SjpXXvj05/Ll1exD
         oDNdIYhRlyIS6B+RktM2g/HiKmaS9K4flZGdwAiDgNOsa3Fs5dqMz0fnDn5cF6NCmXt5
         bRRPjsgJQ64UrUQfUTNjK9bFGnDS9MlaQIvI3YAp1kteaIaqbfbf1Qjpw2OC2WCB6J3L
         jpdRdlYtFC+lzA0rqm+2qX+riOzz4/WqqA1AsDW9TXrhKEVY6+EmdtlZVuph1eHz+W+b
         QC5taQpV6j2SYjdE4TokJC+qEyfKaGhChdl7WVOQUFje/xDvS86SQsgFp8UOiMiF5sLK
         TRLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798551890; x=1799156690;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:subject:references:in-reply-to:message-id:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PhT63l6Ip3Mn/wgeW+Y52kgiOrQSgNQEiV1/vEC/lF8=;
        b=n2tB8MEGq29zXALFTHIiiWm93K3h+J1tB7h4cpJXR74yerHs8zpNw1HuHgjsMwKQH7
         QNapXrd15f5khGkQ/QY6m5bF/v9GSWk8IrnbF8tfz63Y1c+trw6xS8U4SunNVk3NBGsG
         Dk9nu1YNXgC1lPcct9y3sHgbybfLbwBM2xfw0SicyPtWprOo3TvaqejcwB88CsdjZxZ2
         MdJVvgelyJmkX5CaH5X1IwMlnKSrt9dURx/AqLxSQiHY6tFSXff4/+Yziy6lYpkKcOm+
         HrEsTZLtjWVhSzx8kxV5y5OVYqDOd7myyvmreGITS8sdC6VvIPhQ59OJJiEx+xIkj9Oz
         zYqw==
X-Forwarded-Encrypted: i=1; AL+hErEGxahUntxzBtDBWLwpbpNMTmSwMuHRsf3w3cFIXUr4eCqSYTgBvxapy+FX+AhzU0QunLA4mQIm3Ifxzw8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHsMdp4uJqpqc4shj3KMYhRooQxEe44iEz8e2ZaYAztTh4qYR4s
	UZg8ASE0bmxwECqzqUKSB9/CRvzVCC5l8lSzAfJC6LBcVX/0lR3q0aRf
X-Gm-Gg: AZFdTZdTIeHY9osNX1+/mtWm6tVXF36kOWTliTW3pY9LepCFXK7+3eFrOTb2puLjwl4
	ez7Kbxm7c1thp7tf9jlWL+XyoTZjhze7j2g09eoT59me7nFGiXuml8ddv9xFXdqy7XcMPXaA8cI
	EK8JIsw8A8lnBNq2QVF63AdGKoEGdWCVv79gfYNghJgvfO7XmvHOYJO4YUenBUjGuE5YeKIkp2s
	pBKtuQLkmW/QZ8y9opt2HlMU7zWH9bUoVXsIDC30X+9UMDZ6hY2MFQOIO9hgAmi7RLKIw2UHZko
	yrE008XEOpDnPcDYm2Gsnru8hKk0y52tO+axOIRpS87Af+WUeWqH0isMCyB+yEVBNXTG+2mDS4F
	DAHb1o61Uz2KhUb35Bf++39/vx6lQ+hgSy60VMaI0pAZbSK7y1igN+YuWuIoqV8uhZN0YMKRMYI
	AwIfbBD5onNLKeLBgTPfjLf7B6lxwZNlkZjplByxguxP/mM3hnKvxv6Hwe/73ONQ15Q74rQIubB
	Czz03VFCS/6FtUBzBKSLFBIzLX1uUq0ov5DS4hDbfiApa55/Ov2D1zPQhCw5J1KPTd/8zcqkaf2
	gZlSux2+aLuJxZuqHoTNotGYmB1XEDBx6GQu1QoT6UleioprfzcYeDw0h0seufqM6YE0Pjw7fge
	eRDV7h5Q8e/DzyY9n5q7YCzIXoVa1q3TOW8AIlA8Muv+DGsqFSfmo03FCVnkYJDAgNzzltC7q
X-Received: by 2002:a05:7300:214b:b0:38a:4c47:feca with SMTP id 5a478bee46e88-38b2790fdcemr35936485eec.16.1798551890084;
        Tue, 29 Dec 2026 05:44:50 -0800 (PST)
Received: from ?IPv6:2800:a4:aa8:3400:9161:ad42:6c3a:f925? ([2800:a4:aa8:3400:9161:ad42:6c3a:f925])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38bfd67a38asm75749666eec.3.2026.12.29.05.44.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:44:49 -0800 (PST)
Date: Tue, 29 Dec 2026 10:44:45 -0300
From: David Diaz Fernandez <davidiazfz@gmail.com>
To: Kailang <kailang@realtek.com>
Cc: "=?utf-8?Q?tiwai=40suse.com?=" <tiwai@suse.com>, 
 "=?utf-8?Q?perex=40perex.cz?=" <perex@perex.cz>, 
 "=?utf-8?Q?linux-sound=40vger.kernel.org?="
 <linux-sound@vger.kernel.org>, 
 "=?utf-8?Q?linux-kernel=40vger.kernel.org?="
 <linux-kernel@vger.kernel.org>
Message-ID: <81C3D3F6-6EC5-4D2C-A606-01571E4A7C64@getmailspring.com>
In-Reply-To: <a75e47b8011a431099707a5f09f37a5a@realtek.com>
References: <a75e47b8011a431099707a5f09f37a5a@realtek.com>
Subject: Re: [BUG] ALSA: hda/realtek: No speaker output on HP Pavilion
 x360 14m-dh1xxx (ALC295, codec SSID 103c:866e)
X-Mailer: Mailspring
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
Content-Disposition: inline

Hi Kailang,

Thank you. 0x0d = 0xa023 works on this machine.

I tested it with COEF 0x07 left at its original value (0x0200):

  COEF 0x0d   Speakers
  0xa02f      silent     (original value)
  0xa023      work

The speakers also work after reloading snd_hda_intel with your verb in
the patch file. The headphones work and are clean, with no whine.

I can test a kernel patch for codec SSID 103c:866e.

Thanks,
David

On Dec 29 2026, at 4:02 am, Kailang <kailang@realtek.com> wrote:

> Hi David,
> 
> Could you test again with below verb?
> 
> [verb]
>  0x20 0x500 0x0d
>  0x20 0x400 0xa023
> 
> 0x0d : 0x3000  this value was wrong.
> 
> BR,
> Kailang
