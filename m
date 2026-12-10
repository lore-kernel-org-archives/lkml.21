Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937750;
	b=ppJ48gHLgUNyJKFyKwgn9DPiZ0V3QxkPwh1xzOOEVSMMblNHXuOei24BS9JoqNb3p5GY
	 3F2zUjNA29Ncny3jIEacS9vSXPMLnO0K6cn6ZYV19wSl8BP6ygaLR+WJV4fbtan1fboQs
	 JEBoDFG0twlO0FMeR7K33VoUKFXQ/hZqBn4HHJ0kn9b3UalHK1vZwGH0Ef7Jp0d7bWV2Z
	 LqmPQYjk/b7MAHLNbqtvAFol9egkHmEtv8FRBaaAlpc+C4rhjp+5Uo3PEnVCGvd51Dcki
	 FLFlGpw8RWjYOeIfy38onYEwxshnn2OA8WSyxIGQlI6gC6c/lKz74tx8JyXAc+3/Z4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937750;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=eeBopkY+BfdzpwuHGvtwgU4cMwy2WOh8blJXlPGMMms=;
	b=lPnz5Qchj4+bAPHRYuzr3VRJXUDok98VU8D+e4BMFRtZIyTGMDlw2/JeiVMby/Ytmptm
	 HOfo6DQRwwSm3vdIXdaGBfatWZSNPpxqpQxmxJKVeHgTAPrYq1E7iXgEBCf1Ee0Pje/Sf
	 McVYMLXANmrMAYVWniwn8MAABzo+cmZSNwqD9CIixVE4LM5gltUpD9FPxL3H3V8nku8u5
	 oPxM/RobAWJ52QXyOyfKzMX897vJabEIk2iJpzrjZjZ+xb/641GVPq5625WTMtVKnJbPK
	 8aPStWChbxAOrnJQOgYcuaPxRO1IUDTHT8M0Wrf93DWw2JyAE0OPPYu6P1KkP3GcUqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0xWoqMoE;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47478606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 21:22:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47478606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0xWoqMoE
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc20334795so463505e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:22:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796937749; x=1797542549; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=eeBopkY+BfdzpwuHGvtwgU4cMwy2WOh8blJXlPGMMms=;
        b=0xWoqMoERjN6GiS+ZyQtWYqsC+y84BTDPqYrlEl4+BQ+oHx6RuV9yO/REIVzEo1gdu
         1zJSnefunq0Y9RzFds0p9F5l+4cO9lbttaQvTtgSQdNgDcr9P8aLFpWGV0bnZ6oaPEUN
         1uKCbulxUaTeXPqFBgRgj2fn7gilWPgrE8z4v/t8Z+GiUUvFx/5TrrIW6dMb3s02n7jw
         8dqs8UiGqNfmalwG28GZO6T4uw6HqgX17+wGRYqhsznLY4UjKOtyDn0XkkwQYczp24Hp
         71bjyS86ViyZzqndkOdajAGxAhVOEvzslMsm/bNkKXUMloKGfwB+r8zuK0hdyY9WwZOw
         TfAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796937749; x=1797542549;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eeBopkY+BfdzpwuHGvtwgU4cMwy2WOh8blJXlPGMMms=;
        b=nql+gnnW/8hz6IcJIvU7By/nty+mOoU6mS+9TkYH6kxr1cMyMEEjfc81oUrw/WYbdB
         2D9cCKTUAQyVnhYeuzTlmVagdQkPPha/55lAnNSo1Y/U3phK/jOf3KtUSgqxc17IwN6p
         FGCThSMWbGk1wmkdlHIQ4ZLjyA3zL5nQ6mpU6m5KV9bdsGmG57SjWNsir3ACenwjnnN4
         t+HchsiplzdYEvBt64rnEsXMByqUU65+ura8+wVDvsfdjVFuCilV7yNva7PdH1GM1LHt
         TxPnqEcInIb2heYWMRZga3FJ4fOlqxWUWURM1AAB1/1DHs8ag6ZUfLFe6y4pYBTtZr/I
         K+fA==
X-Forwarded-Encrypted: i=1; AL+hErHuTsdg8W5VCXes98MawJbmqGoG+2GdnhUNC2xnXTDj+B7RLE9CzIyteVJ3e/ujq1LotHM16AWAvk38Yck=@vger.kernel.org
X-Gm-Message-State: APuU4Z8j0erBv3AQDIHq6lOG3aSHeoj/85NCCw1VqiQ/+gFHIOuEXJ3d
	b4jaS0VR6E5xVJt8Ych+XlxChfADyyZBwalzSb/AGobF7QOOZbpBu8FM
X-Gm-Gg: AZFdTZegBhquOydHF7MjC6YO6ocf5JetZeObILo7LWkRb1FJEyTcGyli1aE4kPCgDnE
	IVpRMtknhwW6etTh5yNR1rV6Z41zcWvaJFBVz/bz/t7Zpz0x/6HTDa++QlIwpg42YUSLKwRVjhb
	sxl4hJWZnLf50L8EJI5wohhMJiiorgkrHnTSGB5Nl/ElXixct01zKesVamuTriXOQSF52Ta6o6k
	+qimNPgBcMv2+HkReJzIppjgcUNYV2Ff9UbfAWq+gKAAui1cY8BPwGLzxa3rbnzow8wGUxXuRnJ
	eHQy3b7BJKZ2IknqnguMeoL/6JY119ifrp3zca4X5POV/wET0a1Q8kPYaXsCmL2CLZ4ZsPb0nuj
	I2AMcRmaLaFwe1Pt4Pr3dEgyA4LNSOT9zCRLBZVgHpOPv2P8GAzyEHMamKGsvSQRKIp7WLa3zzC
	0sKZSp7nZtU6J31ENj4xuUfqnCYe5YqjJWMruk+DVS3TI7BAoqCSX0vFXa0CC5PahwYbFQIHB+K
	JQ/qTjRzSkN6r8gKEq6H/O/DXBZLFoRk1zm2Qf4na6cC9uvnoj8Ww9cQnEqIRvgE2TN3JnsZkpB
	RUQ2TkuVilzpOauAZ5GwmJgBasznoPHaFfw0n6fRVKS3DpCXS8LDo7hyz/HqME8M2/nKNlJvyeN
	325EdXh2vFKH89ohaVp2lij8=
X-Received: by 2002:a05:600c:870e:b0:4bb:76d6:1f5d with SMTP id 5b1f17b1804b1-4bc279abd25mr11258475e9.2.1796937748465;
        Thu, 10 Dec 2026 13:22:28 -0800 (PST)
Received: from ?IPv6:2a07:7e87:399d:0:3f95:6cc9:d6ee:70ab? ([2a07:7e87:399d:0:3f95:6cc9:d6ee:70ab])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b1e59sm842733f8f.15.2026.12.10.13.22.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:22:28 -0800 (PST)
Message-ID: <a77fac79ebc2f48053d3863699f09d86cc30b9c9.camel@gmail.com>
Subject: Re: [PATCH RFC v2] Bluetooth: Add a default CE length for LE
 connection parameters
From: Andrea Mastellone <artu72@gmail.com>
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: cochcoder <cochcoder@proton.me>, Marcel Holtmann <marcel@holtmann.org>, 
	linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Thu, 10 Dec 2026 22:22:27 +0100
In-Reply-To: <CABBYNZJo7F=SzTMs+fpXVsHmwNksHbM8MtvO82wZJNG-VBVGSQ@mail.gmail.com>
References: <20261210-le-conn-ce-len-v2-1-a15b9d02a44d@gmail.com>
	 <I48gB0l0f3C0sd860r6CG0Siis5V0ZszVOUg4q0znwtbR7Pk-Buz9jPBGdQOhmwd4mZIQYupHO1CaQ-bhusVilz14kLx449Q7gbIQSwVMAA=@proton.me>
	 <82b4b3d1a0654f0443d416ca61d479408db8af98.camel@gmail.com>
	 <CABBYNZJo7F=SzTMs+fpXVsHmwNksHbM8MtvO82wZJNG-VBVGSQ@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45) 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Luiz,

On Thu, 2026-12-10 at 15:52 -0500, Luiz Augusto von Dentz wrote:
> I'm trying to grasp what setting the CE Length means, but without the
> controller scheduler's picture, I think this will be a trial and
error
> to figure out what works best with one set of devices. Then, someone
> changes either the controller or the device and we are back to square
> one, so we probably need to find some way to measure what would be
the
> optiomal CE_Length given the link conditions.

For ASHA, at least, I don't think it has to be trial and error, because
the traffic per connection event is fixed by the profile:

- Each link carries one audio SDU per 20 ms interval. The 167-byte ACL
  packet goes out as one LL PDU. With MIC and CRC, plus the
  peripheral's reply (empty, or with credits), one exchange takes about
  1.7-2.0 ms on LE 1M and about 1 ms on LE 2M. That is the lower bound
  for a CE length that carries one packet per event. The 3.75 ms I used
  also leaves room for one retransmission on 1M.

- Both links of a binaural set must be served in every interval, so the
  CE lengths of the set should add up to no more than the interval: at
  most 10 ms each for two links at 20 ms. Android's 7.5 ms fits.

So the profile can compute a sensible value from the interval, the PHY,
the data length and the number of links in the set. A per-peer setting
from userspace, as in Kyle's series, allows exactly that. A controller
that ignores the hint is no worse off than with today's 0.

The effect is also measurable from the host. With two links at the same
interval, the per-link rate of Number of Completed Packets shows when
the controller puts their events on top of each other: about 25/s
instead of 50/s here with CE length 0. My userspace tool already uses
that to detect the collision and re-send the update.

When I test Kyle's v5, I can measure 0, 3.75 and 7.5 ms on the AX210.
Kyle's MediaTek controller would give a second data point.

Thanks,

Andrea
